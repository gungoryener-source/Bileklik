import 'dart:io';

/// [EncryptedPortalStore]'un şifreli satırlarını sakladığı yer: dosya
/// ([FileEventLog]) ya da veritabanı (`PostgresEventLog`).
///
/// Satırlar zaten AES-256-GCM ile şifrelenmiştir; günlük yalnızca sırayı
/// korur. [append] ve [replaceAll] sıraya alınır ve hemen döner; yazımın
/// bitmesi [flush] ile beklenir. Sıra korunur: önce verilen iş önce yazılır.
abstract class EventLog {
  /// Açılışta tüm satırlar, yazıldıkları sırayla.
  Future<List<String>> readAll();

  /// Satırı sona ekler.
  void append(String line);

  /// Günlüğü [lines] ile baştan yazar (silinen veri günlükte kalmaz).
  void replaceAll(List<String> lines);

  /// Sıradaki yazımlar bitince tamamlanır.
  Future<void> flush();

  /// Bekleyen yazımları bitirir ve bağlantıyı kapatır.
  Future<void> close();
}

/// Tek dosya: her satır bir olay. Baştan yazma geçici dosya + yeniden adla.
class FileEventLog implements EventLog {
  FileEventLog(this.file);

  final File file;
  Future<void> _pending = Future.value();

  @override
  Future<List<String>> readAll() async => await file.exists()
      ? [
          for (final l in await file.readAsLines())
            if (l.trim().isNotEmpty) l,
        ]
      : const [];

  void _then(Future<void> Function() op) =>
      _pending = _pending.then((_) => op());

  @override
  void append(String line) => _then(() async {
    await file.parent.create(recursive: true);
    await file.writeAsString('$line\n', mode: FileMode.append, flush: true);
  });

  @override
  void replaceAll(List<String> lines) => _then(() async {
    await file.parent.create(recursive: true);
    final tmp = File('${file.path}.tmp');
    await tmp.writeAsString(
      lines.isEmpty ? '' : '${lines.join('\n')}\n',
      flush: true,
    );
    await tmp.rename(file.path);
  });

  @override
  Future<void> flush() => _pending;

  @override
  Future<void> close() => _pending;
}

/// Bellekte günlük (testler): yazılanı [lines] içinde tutar.
class MemoryEventLog implements EventLog {
  final lines = <String>[];

  @override
  Future<List<String>> readAll() async => [...lines];

  @override
  void append(String line) => lines.add(line);

  @override
  void replaceAll(List<String> l) => lines
    ..clear()
    ..addAll(l);

  @override
  Future<void> flush() async {}

  @override
  Future<void> close() async {}
}
