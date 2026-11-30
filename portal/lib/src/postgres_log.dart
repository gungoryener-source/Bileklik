import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:postgres/postgres.dart';

import 'event_log.dart';

/// Şifreli olay satırlarını PostgreSQL'de tutar (`DATABASE_URL`).
///
/// Ücretsiz katmanlı barındırılan bir veritabanı (ör. Neon) için yazıldı:
/// sunucu uyuyup uyanınca ya da yeni sürüm yayınlanınca durum buradan geri
/// gelir. Tabloda yalnızca sıra numarası ve şifreli satır vardır; veritabanı
/// sağlayıcısı hasta verisini, adları ya da oturum anahtarlarını göremez
/// (anahtar `PORTAL_KEY` yalnızca portal sunucusunda).
///
/// - Yazımlar sıraya alınır, art arda gelen satırlar tek sorguda (en çok
///   [batchSize]) yazılır.
/// - Bağlantı koparsa (Neon boştayken uyur) yeniden bağlanır ve aynı işi
///   tekrar dener; sıra numarası sabit olduğu için iki kez yazılmaz.
/// - Silinen veri yalnızca ilgili satırlar silinerek çıkarılır, tek işlemde
///   (transaction); yarıda kalırsa eski hal korunur.
class PostgresEventLog implements EventLog {
  PostgresEventLog(
    this.endpoint, {
    this.sslMode = SslMode.verifyFull,
    this.table = 'portal_events',
    this.batchSize = 500,
    Duration retryDelay = const Duration(seconds: 1),
    this.maxRetryDelay = const Duration(seconds: 30),
    void Function(String)? log,
  }) : _retryDelay = retryDelay,
       _log = log ?? ((m) => stderr.writeln(m)) {
    if (!RegExp(r'^[a-z_][a-z0-9_]*$').hasMatch(table)) {
      throw ArgumentError.value(table, 'table');
    }
  }

  /// `postgres://kullanıcı:şifre@sunucu:5432/veritabanı?sslmode=require`
  /// biçimindeki adresten. `sslmode=disable` yalnızca yerel deneme içindir;
  /// verilmezse sertifikası doğrulanan şifreli bağlantı kurulur (yerel
  /// adreste şifresiz).
  factory PostgresEventLog.fromUrl(
    String url, {
    String table = 'portal_events',
    Duration retryDelay = const Duration(seconds: 1),
    void Function(String)? log,
  }) {
    final (endpoint, ssl) = parseDatabaseUrl(url);
    return PostgresEventLog(
      endpoint,
      sslMode: ssl,
      table: table,
      retryDelay: retryDelay,
      log: log,
    );
  }

  final Endpoint endpoint;
  final SslMode sslMode;
  final String table;
  final int batchSize;
  final Duration _retryDelay;
  final Duration maxRetryDelay;
  final void Function(String) _log;

  Connection? _conn;
  int _nextSeq = 1;
  bool _closed = false;

  /// Tablonun (sıradaki işler yazılınca olacak) hali: satırlar ve sıra
  /// numaraları. Satırlar depodakiyle aynı nesnelerdir, ek bellek tutmaz.
  final _rows = <String>[];
  final _seqs = <int>[];

  /// Sıradaki işler: `(int, String)` ekleme, [_Change] silme + ekleme.
  final _queue = Queue<Object>();
  Future<void>? _running;

  /// Bekleyen (henüz veritabanına yazılmamış) iş sayısı.
  int get pending => _queue.length;

  Future<Connection> _connection() async {
    final c = _conn;
    if (c != null && c.isOpen) return c;
    final opened = await Connection.open(
      endpoint,
      settings: ConnectionSettings(
        sslMode: sslMode,
        connectTimeout: const Duration(seconds: 30),
        queryTimeout: const Duration(seconds: 60),
        applicationName: 'bileklik-portal',
      ),
    );
    _conn = opened;
    return opened;
  }

  Future<void> _drop() async {
    final c = _conn;
    _conn = null;
    try {
      await c?.close();
    } catch (_) {}
  }

  /// [op]'u başarılı olana kadar dener (bekleme her seferde ikiye katlanır,
  /// en çok [maxRetryDelay]). [attempts] verilirse o kadar denemeden sonra
  /// hatayı fırlatır.
  Future<T> _retry<T>(
    Future<T> Function(Connection c) op, {
    int? attempts,
  }) async {
    var delay = _retryDelay;
    for (var i = 1; ; i++) {
      try {
        return await op(await _connection());
      } catch (e) {
        await _drop();
        if (attempts != null && i >= attempts) rethrow;
        _log('Veritabanına yazılamadı ($i. deneme), yeniden denenecek: $e');
        await Future<void>.delayed(delay);
        delay = delay * 2 > maxRetryDelay ? maxRetryDelay : delay * 2;
      }
    }
  }

  /// Tabloyu gerekirse kurar ve satırları okur. Açılışta veritabanına
  /// ulaşılamazsa birkaç kez dener, sonra hata verir: boş depoyla açılıp
  /// sonradan gelen yazımlarla veriyi karıştırmaz.
  @override
  Future<List<String>> readAll() => _retry((s) async {
    await s.execute(
      'CREATE TABLE IF NOT EXISTS $table ('
      'seq BIGINT PRIMARY KEY, line TEXT NOT NULL)',
    );
    final rows = await s.execute('SELECT seq, line FROM $table ORDER BY seq');
    _rows
      ..clear()
      ..addAll([for (final r in rows) r[1]! as String]);
    _seqs
      ..clear()
      ..addAll([for (final r in rows) r[0]! as int]);
    _nextSeq = rows.isEmpty ? 1 : _seqs.last + 1;
    return [..._rows];
  }, attempts: 6);

  @override
  void append(String line) {
    final seq = _nextSeq++;
    _rows.add(line);
    _seqs.add(seq);
    _queue.add((seq, line));
    _kick();
  }

  /// Tablo baştan yazılmaz: satırlar şifreli halleriyle saklandığı için
  /// yeni liste eskinin bir alt dizisi ve sona eklenenlerdir. Yalnızca
  /// çıkan satırlar silinir, yeniler sona eklenir (tek işlemde). Sıra
  /// bozulursa (eşleşmeyen satırdan sonrası) silinip sona yeniden yazılır;
  /// sonuç her durumda [lines] ile aynıdır.
  @override
  void replaceAll(List<String> lines) {
    final deletes = <int>[];
    final keptRows = <String>[];
    final keptSeqs = <int>[];
    var i = 0;
    var j = 0;
    for (; j < lines.length; j++) {
      while (i < _rows.length && _rows[i] != lines[j]) {
        deletes.add(_seqs[i++]);
      }
      if (i == _rows.length) break;
      keptRows.add(_rows[i]);
      keptSeqs.add(_seqs[i++]);
    }
    for (; i < _rows.length; i++) {
      deletes.add(_seqs[i]);
    }
    final added = lines.sublist(j);
    final start = _nextSeq;
    _nextSeq += added.length;
    _rows
      ..clear()
      ..addAll(keptRows)
      ..addAll(added);
    _seqs
      ..clear()
      ..addAll(keptSeqs)
      ..addAll([for (var k = 0; k < added.length; k++) start + k]);
    if (deletes.isEmpty && added.isEmpty) return;
    _queue.add(_Change(deletes, start, added));
    _kick();
  }

  void _kick() {
    if (_running != null) return;
    _running = _drain().then((_) {
      _running = null;
      if (_queue.isNotEmpty) _kick();
    });
  }

  Future<void> _drain() async {
    while (_queue.isNotEmpty) {
      final head = _queue.first;
      if (head is _Change) {
        await _retry((c) => c.runTx((tx) => _apply(tx, head)));
        _queue.removeFirst();
        continue;
      }
      final seqs = <int>[];
      final lines = <String>[];
      for (final item in _queue) {
        if (item is! (int, String) || lines.length >= batchSize) break;
        seqs.add(item.$1);
        lines.add(item.$2);
      }
      await _retry((c) => _insert(c, seqs, lines));
      for (var k = 0; k < lines.length; k++) {
        _queue.removeFirst();
      }
    }
  }

  /// Yeniden denemede aynı sıra numaraları gelir; ilk deneme yazıldıysa
  /// (yanıt yolda kaybolduysa) satırlar ikinci kez eklenmez.
  Future<void> _insert(Session s, List<int> seqs, List<String> lines) =>
      s.execute(
        Sql.named(
          'INSERT INTO $table (seq, line) '
          'SELECT * FROM unnest(@seqs::bigint[], @lines::text[]) '
          'ON CONFLICT (seq) DO NOTHING',
        ),
        parameters: {
          'seqs': TypedValue(Type.bigIntegerArray, seqs),
          'lines': TypedValue(Type.textArray, lines),
        },
      );

  Future<void> _apply(Session tx, _Change ch) async {
    for (var k = 0; k < ch.deletes.length; k += 5000) {
      final end = k + 5000 < ch.deletes.length ? k + 5000 : ch.deletes.length;
      await tx.execute(
        Sql.named('DELETE FROM $table WHERE seq = ANY(@seqs::bigint[])'),
        parameters: {
          'seqs': TypedValue(Type.bigIntegerArray, ch.deletes.sublist(k, end)),
        },
      );
    }
    for (var k = 0; k < ch.added.length; k += 1000) {
      final end = k + 1000 < ch.added.length ? k + 1000 : ch.added.length;
      await _insert(tx, [
        for (var n = k; n < end; n++) ch.start + n,
      ], ch.added.sublist(k, end));
    }
  }

  @override
  Future<void> flush() async {
    while (_running != null) {
      await _running;
    }
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await flush();
    await _drop();
  }
}

/// Silinecek sıra numaraları ve [start]'tan başlayarak sona eklenecekler.
class _Change {
  _Change(this.deletes, this.start, this.added);
  final List<int> deletes;
  final int start;
  final List<String> added;
}

/// `DATABASE_URL` adresini bağlantı bilgisine çevirir.
(Endpoint, SslMode) parseDatabaseUrl(String url) {
  final u = Uri.parse(url.trim());
  if (u.scheme != 'postgres' && u.scheme != 'postgresql') {
    throw const FormatException(
      'DATABASE_URL postgres:// ya da postgresql:// ile başlamalı',
    );
  }
  final info = u.userInfo;
  final colon = info.indexOf(':');
  final user = Uri.decodeComponent(colon < 0 ? info : info.substring(0, colon));
  final pass = colon < 0
      ? null
      : Uri.decodeComponent(info.substring(colon + 1));
  final db = u.pathSegments.where((s) => s.isNotEmpty).firstOrNull;
  final local = u.host == 'localhost' || u.host == '127.0.0.1';
  // Sağlık verisi taşındığı için uzak sunucuda sertifika her zaman
  // doğrulanır (`sslmode=require` dahil; Neon'un sertifikası herkesçe
  // güvenilen bir kökten). Kendi imzalı sertifikalı bir sunucu için
  // `sslmode=no-verify`.
  final ssl = switch (u.queryParameters['sslmode']) {
    'disable' => SslMode.disable,
    'no-verify' => SslMode.require,
    null when local => SslMode.disable,
    _ => SslMode.verifyFull,
  };
  return (
    Endpoint(
      host: u.host,
      port: u.hasPort ? u.port : 5432,
      database: db == null ? 'postgres' : Uri.decodeComponent(db),
      username: user.isEmpty ? null : user,
      password: pass,
    ),
    ssl,
  );
}
