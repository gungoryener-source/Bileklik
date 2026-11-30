import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';

import 'event_log.dart';
import 'model.dart';
import 'store.dart';

/// Oturum anahtarının saklanan özeti (SHA-256). Anahtarın kendisi diske
/// yazılmaz; dosya çalınsa bile anahtarla giriş yapılamaz.
String tokenHash(String token) =>
    crypto.sha256.convert(utf8.encode(token)).toString();

/// Kalıcı ve şifreli depo.
///
/// Her değişiklik bir olay olarak dosyaya eklenir; her satır AES-256-GCM ile
/// ayrı şifrelenir (rastgele 12 baytlık nonce + şifreli metin + 16 baytlık
/// doğrulama etiketi, base64). Açılışta tüm satırlar çözülüp durum bellekte
/// yeniden kurulur; okumalar bellekten yapılır.
///
/// - Anahtar dosyada değil, ortam değişkeninde durur (`PORTAL_KEY`).
/// - Oturum anahtarlarının yalnızca SHA-256 özeti saklanır.
/// - Hasta verisini silince (unutulma hakkı) dosya, o hastanın ölçümleri
///   olmadan baştan yazılır; silinen veri şifreli halde bile diskte kalmaz.
/// - Yanlış anahtar ya da bozuk satır açılışta hata verir; sessizce veri
///   kaybedilmez.
///
/// Satırlar dosyada ([open], `PORTAL_DATA`) ya da veritabanında
/// ([openLog] + `PostgresEventLog`, `DATABASE_URL`) durur; ikisinde de aynı
/// şifreli satırlar yazılır.
class EncryptedPortalStore implements PortalStore {
  EncryptedPortalStore._(this._log, this._key, {Random? random})
    : _random = random ?? Random.secure();

  final EventLog _log;
  final SecretKey _key;
  final Random _random;
  final _mem = MemoryPortalStore();

  /// Dosyadaki olaylar (çözülmüş). Yeniden yazmada kullanılır.
  final _events = <Map<String, Object?>>[];

  /// Olayın şifreli satırı. Baştan yazmada yeniden şifrelenmez; veritabanı
  /// yalnızca çıkan satırları siler.
  final _lineOf = Expando<String>();

  Future<void> _pending = Future.value();

  static final _cipher = AesGcm.with256bits();
  static const _aad = [0x62, 0x6B, 0x2D, 0x70, 0x31]; // "bk-p1"

  /// Yeni 32 baytlık anahtar, base64 (`dart run bin/server.dart --new-key`).
  static String newKey() {
    final r = Random.secure();
    return base64.encode(List.generate(32, (_) => r.nextInt(256)));
  }

  /// `PORTAL_KEY` değerinden 32 baytlık anahtar. Base64 ile 32 bayt
  /// veriyorsa olduğu gibi (`--new-key`, Render'ın "Generate" değeri),
  /// değilse metnin SHA-256 özeti kullanılır. Boş değer kabul edilmez.
  static List<int> keyFrom(String value) {
    final v = value.trim();
    if (v.isEmpty) throw ArgumentError.value(value, 'PORTAL_KEY', 'boş');
    try {
      final raw = base64.decode(v);
      if (raw.length == 32) return raw;
    } on FormatException {
      // Base64 değil: özet kullanılır.
    }
    return crypto.sha256.convert(utf8.encode(v)).bytes;
  }

  /// [file] yoksa boş depo açılır. [key] 32 bayt olmalı.
  static Future<EncryptedPortalStore> open(
    File file,
    List<int> key, {
    Random? random,
  }) => openLog(FileEventLog(file), key, random: random);

  /// Satırları [log]'dan okur ve sonrakileri ona yazar.
  static Future<EncryptedPortalStore> openLog(
    EventLog log,
    List<int> key, {
    Random? random,
  }) async {
    if (key.length != 32) {
      throw ArgumentError.value(key.length, 'key', '32 bayt olmalı');
    }
    final store = EncryptedPortalStore._(log, SecretKey(key), random: random);
    final lines = await log.readAll();
    for (var i = 0; i < lines.length; i++) {
      if (lines[i].trim().isEmpty) continue;
      final Map<String, Object?> event;
      try {
        event = await store._decrypt(lines[i]);
      } catch (e) {
        throw StateError(
          'Portal deposu çözülemedi (satır ${i + 1}): anahtar yanlış ya da '
          'kayıt bozuk',
        );
      }
      store._apply(event);
      store._events.add(event);
      store._lineOf[event] = lines[i];
    }
    return store;
  }

  /// Bekleyen yazımlar (şifreleme ve dosya/veritabanı) bitince tamamlanır.
  Future<void> flush() => _pending.then((_) => _log.flush());

  /// Bekleyenleri yazar ve bağlantıyı kapatır (sunucu kapanırken).
  Future<void> close() => _pending.then((_) => _log.close());

  /// Dosyadaki olay sayısı (yeniden yazmadan sonra azalır).
  int get eventCount => _events.length;

  Future<String> _encrypt(Map<String, Object?> event) async {
    final nonce = List.generate(12, (_) => _random.nextInt(256));
    final box = await _cipher.encrypt(
      utf8.encode(jsonEncode(event)),
      secretKey: _key,
      nonce: nonce,
      aad: _aad,
    );
    return base64.encode(box.concatenation());
  }

  Future<Map<String, Object?>> _decrypt(String line) async {
    final box = SecretBox.fromConcatenation(
      base64.decode(line.trim()),
      nonceLength: 12,
      macLength: 16,
    );
    final clear = await _cipher.decrypt(box, secretKey: _key, aad: _aad);
    return (jsonDecode(utf8.decode(clear)) as Map).cast<String, Object?>();
  }

  /// Olayı belleğe uygular ve dosyaya ekler.
  void _record(Map<String, Object?> event) {
    _apply(event);
    _events.add(event);
    _pending = _pending.then((_) async {
      _log.append(_lineOf[event] ??= await _encrypt(event));
    });
  }

  /// Günlüğü bellekteki olaylardan baştan yazar (dosyada geçici dosya +
  /// yeniden ad, veritabanında tek işlem).
  void _rewrite() {
    final snapshot = [..._events];
    _pending = _pending.then((_) async {
      _log.replaceAll([
        for (final e in snapshot) _lineOf[e] ??= await _encrypt(e),
      ]);
    });
  }

  // ------------------------------------------------------------- olaylar

  static String _time(DateTime t) => t.toUtc().toIso8601String();
  static DateTime _parse(Object? t) => DateTime.parse(t! as String);
  static Set<ShareScope> _scopes(Object? raw) => {
    for (final s in raw! as List) ?ShareScope.byName(s as String),
  };

  static Account _account(Map<String, Object?> e) => Account(
    id: e['id']! as String,
    role: Role.values.byName(e['role']! as String),
    name: e['name']! as String,
    organization: e['org'] as String?,
    email: e['email'] as String?,
    specialty: e['specialty'] as String?,
    licenseNo: e['licenseNo'] as String?,
    // Eski kayıtlarda alan yok: yöneticinin açtığı hesap, doğrulanmış.
    verified: e['verified'] as bool? ?? true,
    emailConfirmed: e['emailConfirmed'] as bool? ?? true,
    suspended: e['suspended'] as bool? ?? false,
  );

  static Map<String, Object?> _accountJson(Account a) => {
    'id': a.id,
    'role': a.role.name,
    'name': a.name,
    'org': a.organization,
    'email': a.email,
    'specialty': a.specialty,
    'licenseNo': a.licenseNo,
    'verified': a.verified,
    'emailConfirmed': a.emailConfirmed,
    'suspended': a.suspended,
  };

  void _apply(Map<String, Object?> e) {
    switch (e['t']) {
      case 'account':
        _mem.addAccount(_account(e), e['tokenHash']! as String);
      case 'accountUpd':
        _mem.updateAccount(_account(e));
      case 'password':
        _mem.setPassword(e['id']! as String, e['hash']! as String);
      case 'alert':
        _mem.putAlert(Alert.fromJson(e));
      case 'care':
        _mem.putCare(CareEntry.fromJson(e));
      case 'record':
        _mem.putRecord(
          PatientRecord(
            id: e['id']! as String,
            ownerId: e['ownerId']! as String,
            name: e['name']! as String,
            givenName: e['given'] as String?,
            familyName: e['family'] as String?,
            created: _parse(e['created']),
            birthDate: e['birthDate'] == null ? null : _parse(e['birthDate']),
            sex: switch (e['sex']) {
              final String s => Sex.values.asNameMap()[s],
              _ => null,
            },
            fileNo: e['fileNo'] as String?,
            phone: e['phone'] as String?,
            notes: e['notes'] as String?,
            patientId: e['patientId'] as String?,
            inviteCode: e['inviteCode'] as String?,
          ),
        );
      case 'obs':
        _mem.addObservation(
          StoredObservation(
            patientId: e['patientId']! as String,
            identifier: e['identifier']! as String,
            code: e['code']! as String,
            effective: _parse(e['effective']),
            resource: (e['resource']! as Map).cast<String, Object?>(),
          ),
        );
      case 'consent':
        _mem.addConsent(
          Consent(
            id: e['id']! as String,
            patientId: e['patientId']! as String,
            actorId: e['actorId']! as String,
            scopes: _scopes(e['scopes']),
            requested: _scopes(e['requested']),
            start: _parse(e['start']),
            end: _parse(e['end']),
            purpose: e['purpose'] as String?,
            inviteCode: e['inviteCode'] as String?,
          ),
        );
      case 'revoke':
        _mem.revokeConsent(e['id']! as String, _parse(e['at']));
      case 'invite':
        _mem.addInvite(
          Invite(
            code: e['code']! as String,
            actorId: e['actorId']! as String,
            purpose: e['purpose']! as String,
            requested: _scopes(e['requested']),
            duration: Duration(seconds: e['seconds']! as int),
            expires: _parse(e['expires']),
          ),
        );
      case 'inviteDel':
        _mem.removeInvite(e['code']! as String);
      case 'audit':
        _mem.addAudit(
          AuditEntry(
            id: e['id']! as String,
            time: _parse(e['time']),
            actorId: e['actorId']! as String,
            patientId: e['patientId']! as String,
            action: AuditAction.values.byName(e['action']! as String),
            success: e['success']! as bool,
            description: e['description']! as String,
          ),
        );
      case 'token':
        _mem.replaceToken(e['id']! as String, e['tokenHash']! as String);
      case 'recovery':
        _mem.setRecovery(e['id']! as String, e['hash']! as String);
      case 'group':
        _mem.addGroup(
          CareGroupRecord(
            id: e['id']! as String,
            name: e['name']! as String,
            ownerId: e['ownerId']! as String,
            code: e['code']! as String,
            created: _parse(e['created']),
          ),
        );
      case 'member':
        _mem.putMember(
          GroupMember(
            id: e['id']! as String,
            groupId: e['groupId']! as String,
            name: e['name']! as String,
            accountId: e['accountId'] as String?,
            inviteCode: e['inviteCode'] as String?,
            joined: e['joined'] == null ? null : _parse(e['joined']),
            scopes: _scopes(e['scopes']),
            consentAt: e['consentAt'] == null ? null : _parse(e['consentAt']),
            alerts: e['alerts'] == true,
          ),
        );
      case 'feedback':
        _mem.addFeedback(
          FeedbackEntry(
            id: e['id']! as String,
            time: _parse(e['time']),
            category: FeedbackCategory.values.byName(e['category']! as String),
            message: e['message']! as String,
            appVersion: e['appVersion'] as String?,
            platform: e['platform'] as String?,
            locale: e['locale'] as String?,
          ),
        );
      case 'inquiry':
        _mem.addInquiry(Inquiry.fromJson(e));
      default:
        throw FormatException('Bilinmeyen olay: ${e['t']}');
    }
  }

  // ---------------------------------------------------------- PortalStore

  @override
  void addAccount(Account a, String token) => _record({
    't': 'account',
    ..._accountJson(a),
    'tokenHash': tokenHash(token),
  });

  @override
  Account? accountByEmail(String email) => _mem.accountByEmail(email);

  @override
  List<Account> clinicians() => _mem.clinicians();

  @override
  List<Account> accounts() => _mem.accounts();

  /// Hesabın ve ona ait olanların olayları dosyadan da çıkar (baştan
  /// yazılır); silinen hesap şifreli halde bile diskte kalmaz.
  @override
  void deleteAccount(String id) {
    if (_mem.account(id) == null) return;
    final records = {for (final r in _mem.recordsOf(id)) r.id};
    _mem.deleteAccount(id);
    _events.removeWhere(
      (e) => switch (e['t']) {
        'account' ||
        'accountUpd' ||
        'password' ||
        'token' ||
        'recovery' => e['id'] == id,
        'invite' => e['actorId'] == id,
        'record' => e['ownerId'] == id,
        'care' => e['ownerId'] == id || records.contains(e['recordId']),
        'alert' => e['ownerId'] == id,
        _ => false,
      },
    );
    _rewrite();
  }

  @override
  List<CareGroupRecord> groups() => _mem.groups();

  @override
  void updateAccount(Account a) {
    if (_mem.account(a.id) == null) return;
    _record({'t': 'accountUpd', ..._accountJson(a)});
  }

  /// [passwordHash] zaten tuzlu PBKDF2 özetidir; olduğu gibi yazılır.
  @override
  void setPassword(String accountId, String passwordHash) =>
      _record({'t': 'password', 'id': accountId, 'hash': passwordHash});

  @override
  String? passwordOf(String accountId) => _mem.passwordOf(accountId);

  /// Kaydın önceki halleri dosyadan çıkarılır; düzeltilen ya da silinen
  /// kimlik bilgisi şifreli halde bile kalmaz.
  @override
  void putRecord(PatientRecord r) {
    final existed = _mem.record(r.id) != null;
    if (existed) {
      _events.removeWhere((e) => e['t'] == 'record' && e['id'] == r.id);
    }
    final event = {
      't': 'record',
      'id': r.id,
      'ownerId': r.ownerId,
      'name': r.name,
      'given': r.givenName,
      'family': r.familyName,
      'created': _time(r.created),
      'birthDate': r.birthDate == null ? null : _time(r.birthDate!),
      'sex': r.sex?.name,
      'fileNo': r.fileNo,
      'phone': r.phone,
      'notes': r.notes,
      'patientId': r.patientId,
      'inviteCode': r.inviteCode,
    };
    if (existed) {
      _apply(event);
      _events.add(event);
      _rewrite();
    } else {
      _record(event);
    }
  }

  @override
  PatientRecord? record(String id) => _mem.record(id);

  /// Uyarının her hali olay olarak eklenir; son hali geçerlidir.
  @override
  void putCare(CareEntry e) => _record({'t': 'care', ...e.toJson()});

  @override
  CareEntry? care(String id) => _mem.care(id);

  @override
  List<CareEntry> careOf(String recordId) => _mem.careOf(recordId);

  @override
  List<CareEntry> openTasksOf(String ownerId) => _mem.openTasksOf(ownerId);

  @override
  void putAlert(Alert a) => _record({'t': 'alert', ...a.toJson()});

  @override
  Alert? alert(String id) => _mem.alert(id);

  @override
  List<Alert> alertsOf(String ownerId) => _mem.alertsOf(ownerId);

  /// Uyarılar ölçüm değeri taşır; hasta verisini silince dosyadan da çıkar.
  @override
  void deleteAlertsFor(String patientId) {
    _mem.deleteAlertsFor(patientId);
    _events.removeWhere(
      (e) => e['t'] == 'alert' && e['patientId'] == patientId,
    );
    _rewrite();
  }

  @override
  List<PatientRecord> recordsOf(String ownerId) => _mem.recordsOf(ownerId);

  @override
  void deleteRecord(String id) {
    if (_mem.record(id) == null) return;
    _mem.deleteRecord(id);
    _events.removeWhere(
      (e) =>
          (e['t'] == 'record' && e['id'] == id) ||
          (e['t'] == 'care' && e['recordId'] == id),
    );
    _rewrite();
  }

  @override
  Account? accountByToken(String token) =>
      token.isEmpty ? null : _mem.accountByToken(tokenHash(token));

  @override
  Account? account(String id) => _mem.account(id);

  @override
  void replaceToken(String accountId, String token) {
    if (_mem.account(accountId) == null) return;
    _record({'t': 'token', 'id': accountId, 'tokenHash': tokenHash(token)});
  }

  /// [recoveryHash] zaten özettir; olduğu gibi yazılır.
  @override
  void setRecovery(String accountId, String recoveryHash) =>
      _record({'t': 'recovery', 'id': accountId, 'hash': recoveryHash});

  @override
  Account? accountByRecovery(String recoveryHash) =>
      _mem.accountByRecovery(recoveryHash);

  @override
  bool addObservation(StoredObservation o) {
    final exists = _mem
        .observations(o.patientId)
        .any((x) => x.identifier == o.identifier);
    if (exists) return false;
    _record({
      't': 'obs',
      'patientId': o.patientId,
      'identifier': o.identifier,
      'code': o.code,
      'effective': _time(o.effective),
      'resource': o.resource,
    });
    return true;
  }

  @override
  List<StoredObservation> observations(
    String patientId, {
    Set<String>? codes,
    DateTime? from,
    DateTime? to,
  }) => _mem.observations(patientId, codes: codes, from: from, to: to);

  /// Ölçümler bellekten ve dosyadan silinir: dosya, bu hastanın ölçüm
  /// olayları olmadan baştan yazılır.
  @override
  int deleteObservations(String patientId) {
    final count = _mem.deleteObservations(patientId);
    _events.removeWhere((e) => e['t'] == 'obs' && e['patientId'] == patientId);
    _rewrite();
    return count;
  }

  @override
  void addConsent(Consent c) => _record({
    't': 'consent',
    'id': c.id,
    'patientId': c.patientId,
    'actorId': c.actorId,
    'scopes': [for (final s in c.scopes) s.name],
    'requested': [for (final s in c.requested) s.name],
    'start': _time(c.start),
    'end': _time(c.end),
    'purpose': c.purpose,
    'inviteCode': c.inviteCode,
  });

  @override
  void revokeConsent(String id, DateTime at) {
    final c = _mem.consent(id);
    if (c == null || c.revokedAt != null) return;
    _record({'t': 'revoke', 'id': id, 'at': _time(at)});
  }

  @override
  Consent? consent(String id) => _mem.consent(id);

  @override
  List<Consent> consentsForPatient(String patientId) =>
      _mem.consentsForPatient(patientId);

  @override
  List<Consent> consentsForActor(String actorId) =>
      _mem.consentsForActor(actorId);

  @override
  void addInvite(Invite i) => _record({
    't': 'invite',
    'code': i.code,
    'actorId': i.actorId,
    'purpose': i.purpose,
    'requested': [for (final s in i.requested) s.name],
    'seconds': i.duration.inSeconds,
    'expires': _time(i.expires),
  });

  @override
  Invite? invite(String code) => _mem.invite(code);

  @override
  void removeInvite(String code) {
    if (_mem.invite(code) == null) return;
    _record({'t': 'inviteDel', 'code': code});
  }

  @override
  void addAudit(AuditEntry e) => _record({
    't': 'audit',
    'id': e.id,
    'time': _time(e.time),
    'actorId': e.actorId,
    'patientId': e.patientId,
    'action': e.action.name,
    'success': e.success,
    'description': e.description,
  });

  @override
  List<AuditEntry> auditForPatient(String patientId) =>
      _mem.auditForPatient(patientId);

  @override
  void addGroup(CareGroupRecord g) => _record({
    't': 'group',
    'id': g.id,
    'name': g.name,
    'ownerId': g.ownerId,
    'code': g.code,
    'created': _time(g.created),
  });

  @override
  CareGroupRecord? group(String id) => _mem.group(id);

  @override
  CareGroupRecord? groupByCode(String code) => _mem.groupByCode(code);

  /// Grup silinince adı ve üyelikleri dosyadan da çıkar (baştan yazılır).
  @override
  void deleteGroup(String id) {
    _mem.deleteGroup(id);
    _events.removeWhere(
      (e) =>
          (e['t'] == 'group' && e['id'] == id) ||
          (e['t'] == 'member' && e['groupId'] == id),
    );
    _rewrite();
  }

  @override
  void putMember(GroupMember m) => _record({
    't': 'member',
    'id': m.id,
    'groupId': m.groupId,
    'name': m.name,
    'accountId': m.accountId,
    'inviteCode': m.inviteCode,
    'joined': m.joined == null ? null : _time(m.joined!),
    'scopes': [for (final s in m.scopes) s.name],
    'consentAt': m.consentAt == null ? null : _time(m.consentAt!),
    'alerts': m.alerts,
  });

  @override
  void removeMember(String memberId) {
    _mem.removeMember(memberId);
    _events.removeWhere((e) => e['t'] == 'member' && e['id'] == memberId);
    _rewrite();
  }

  @override
  List<GroupMember> members(String groupId) => _mem.members(groupId);

  @override
  GroupMember? memberByInvite(String code) => _mem.memberByInvite(code);

  @override
  List<GroupMember> membershipsOf(String accountId) =>
      _mem.membershipsOf(accountId);

  @override
  void addFeedback(FeedbackEntry f) =>
      _record({'t': 'feedback', ...f.toJson()});

  @override
  List<FeedbackEntry> feedback() => _mem.feedback();

  @override
  void addInquiry(Inquiry i) => _record({'t': 'inquiry', ...i.toJson()});

  @override
  List<Inquiry> inquiries() => _mem.inquiries();

  /// Yeniden başlatmada çakışmasın diye sıra numarası yerine rastgele.
  @override
  String nextId(String prefix) {
    final hex = List.generate(
      8,
      (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    return '$prefix-$hex';
  }
}
