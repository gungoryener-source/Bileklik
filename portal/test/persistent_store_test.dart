import 'dart:io';
import 'dart:math';

import 'package:bileklik_portal/portal.dart';
import 'package:postgres/postgres.dart';
import 'package:test/test.dart';

final _key = List<int>.generate(32, (i) => (i * 13 + 5) % 256);
final _t0 = DateTime.utc(2026, 11, 30, 9);

/// Portalın kalıcı olması gereken her türden bir örnek yazar.
void _fill(PortalStore s) {
  s
    ..addAccount(
      const Account(
        id: 'dr-1',
        role: Role.clinician,
        name: 'Dr. Ayşe Kaya',
        email: 'ayse@ornek.test',
        licenseNo: 'TR-123',
        verified: false,
        emailConfirmed: false,
      ),
      'doktor-anahtar',
    )
    ..setPassword('dr-1', 'pbkdf2\$ozet')
    ..addAccount(
      const Account(id: 'hasta-1', role: Role.patient, name: 'Hasta'),
      'hasta-anahtar',
    )
    ..addAccount(
      const Account(id: 'aile-1', role: Role.family, name: 'Elif'),
      'aile-anahtar',
    )
    ..setRecovery('hasta-1', 'kurtarma-ozet')
    // Yönetici doğruladı, sonra askıya aldı.
    ..updateAccount(
      const Account(
        id: 'dr-1',
        role: Role.clinician,
        name: 'Dr. Ayşe Kaya',
        email: 'ayse@ornek.test',
        licenseNo: 'TR-123',
        verified: true,
        emailConfirmed: true,
        suspended: true,
      ),
    )
    ..addInvite(
      Invite(
        code: 'KOD123',
        actorId: 'dr-1',
        purpose: 'Ritim takibi',
        requested: {ShareScope.heartRate, ShareScope.ecg},
        duration: const Duration(days: 30),
        expires: _t0.add(const Duration(hours: 24)),
      ),
    )
    ..putRecord(
      PatientRecord(
        id: 'kayit-1',
        ownerId: 'dr-1',
        name: 'Mehmet Yılmaz',
        givenName: 'Mehmet',
        familyName: 'Yılmaz',
        created: _t0,
        inviteCode: 'KOD123',
        patientId: 'hasta-1',
      ),
    )
    ..addConsent(
      Consent(
        id: 'riza-1',
        patientId: 'hasta-1',
        actorId: 'dr-1',
        scopes: {ShareScope.heartRate},
        requested: {ShareScope.heartRate, ShareScope.ecg},
        start: _t0,
        end: _t0.add(const Duration(days: 30)),
        purpose: 'Ritim takibi',
      ),
    )
    ..addObservation(
      StoredObservation(
        patientId: 'hasta-1',
        identifier: 'heartRate-1',
        code: '8867-4',
        effective: _t0,
        resource: const {
          'valueQuantity': {'value': 71},
        },
      ),
    )
    ..addAudit(
      AuditEntry(
        id: 'audit-1',
        time: _t0,
        actorId: 'dr-1',
        patientId: 'hasta-1',
        action: AuditAction.read,
        success: true,
        description: 'Okudu',
      ),
    )
    ..addGroup(
      CareGroupRecord(
        id: 'grup-1',
        name: 'Yılmaz ailesi',
        ownerId: 'hasta-1',
        code: 'AILE77',
        created: _t0,
      ),
    )
    ..putMember(
      GroupMember(
        id: 'uye-1',
        groupId: 'grup-1',
        name: 'Elif',
        accountId: 'aile-1',
        joined: _t0,
        scopes: {ShareScope.sleep},
        consentAt: _t0,
        alerts: true,
      ),
    );
}

/// [_fill] ile yazılanların hepsi geri geldi mi?
void _expectFilled(PortalStore s) {
  final dr = s.accountByToken('doktor-anahtar')!;
  expect(dr.id, 'dr-1');
  expect(dr.verified, isTrue);
  expect(dr.emailConfirmed, isTrue);
  expect(dr.suspended, isTrue);
  expect(s.accountByEmail('AYSE@ornek.test')?.id, 'dr-1');
  expect(s.passwordOf('dr-1'), 'pbkdf2\$ozet');
  expect(s.accountByToken('aile-anahtar')!.role, Role.family);
  expect(s.accountByRecovery('kurtarma-ozet')!.id, 'hasta-1');
  final invite = s.invite('KOD123')!;
  expect(invite.requested, {ShareScope.heartRate, ShareScope.ecg});
  expect(invite.expires, _t0.add(const Duration(hours: 24)));
  expect(s.record('kayit-1')!.familyName, 'Yılmaz');
  expect(s.consentsForPatient('hasta-1').single.scopes, {ShareScope.heartRate});
  expect(s.observations('hasta-1').single.identifier, 'heartRate-1');
  expect(s.auditForPatient('hasta-1').single.action, AuditAction.read);
  expect(s.groupByCode('AILE77')!.name, 'Yılmaz ailesi');
  final m = s.membershipsOf('aile-1').single;
  expect(m.scopes, {ShareScope.sleep});
  expect(m.alerts, isTrue);
}

void main() {
  group('günlük üzerinden (bellekte)', () {
    test('portalın tüm verisi yeniden açılınca geri gelir', () async {
      final log = MemoryEventLog();
      final store = await EncryptedPortalStore.openLog(log, _key);
      _fill(store);
      await store.flush();
      // Satırlar şifreli: ad, kod ya da anahtar açık metin olarak yok.
      final raw = log.lines.join('\n');
      for (final secret in ['Ayşe', 'KOD123', 'doktor-anahtar', '8867-4']) {
        expect(raw, isNot(contains(secret)), reason: secret);
      }
      _expectFilled(await EncryptedPortalStore.openLog(log, _key));
    });

    test('silinenler günlükten de çıkar', () async {
      final log = MemoryEventLog();
      final store = await EncryptedPortalStore.openLog(log, _key);
      _fill(store);
      store
        ..removeInvite('KOD123')
        ..deleteObservations('hasta-1')
        ..deleteGroup('grup-1');
      await store.flush();
      final again = await EncryptedPortalStore.openLog(log, _key);
      expect(again.invite('KOD123'), isNull);
      expect(again.observations('hasta-1'), isEmpty);
      expect(again.group('grup-1'), isNull);
      expect(again.membershipsOf('aile-1'), isEmpty);
      expect(again.eventCount, store.eventCount);
    });

    test('API ile kurulan hasta ve hekim bağlantısı kalıcıdır', () async {
      final log = MemoryEventLog();
      final store = await EncryptedPortalStore.openLog(log, _key);
      final api = PortalApi(store, clock: () => _t0, random: Random(3));
      await seedDemo(api);
      await store.flush();
      final again = await EncryptedPortalStore.openLog(log, _key);
      expect(again.accountByToken(DemoTokens.doctor), isNotNull);
      expect(again.accounts().length, store.accounts().length);
      expect(again.groups().length, store.groups().length);
    });
  });

  group('PORTAL_KEY', () {
    test('base64 32 bayt olduğu gibi, başka metin özetle', () {
      final generated = EncryptedPortalStore.newKey();
      expect(EncryptedPortalStore.keyFrom(generated), hasLength(32));
      expect(
        EncryptedPortalStore.keyFrom(' $generated\n'),
        EncryptedPortalStore.keyFrom(generated),
      );
      final phrase = EncryptedPortalStore.keyFrom('benim gizli sözüm');
      expect(phrase, hasLength(32));
      expect(phrase, EncryptedPortalStore.keyFrom('benim gizli sözüm'));
      expect(() => EncryptedPortalStore.keyFrom('  '), throwsArgumentError);
    });
  });

  group('DATABASE_URL', () {
    test('Neon adresi ayrıştırılır, sertifika doğrulanır', () {
      final (e, ssl) = parseDatabaseUrl(
        'postgresql://neondb_owner:p%40ss:w@ep-x-123.eu-central-1.aws.neon.tech'
        '/neondb?sslmode=require&channel_binding=require',
      );
      expect(e.host, 'ep-x-123.eu-central-1.aws.neon.tech');
      expect(e.port, 5432);
      expect(e.database, 'neondb');
      expect(e.username, 'neondb_owner');
      expect(e.password, 'p@ss:w');
      expect(ssl, SslMode.verifyFull);
    });

    test('ssl belirtilmezse uzak sunucuda açık, yerelde kapalı', () {
      expect(
        parseDatabaseUrl('postgres://u:p@db.ornek.test/x').$2,
        SslMode.verifyFull,
      );
      expect(
        parseDatabaseUrl('postgres://u:p@db.ornek.test/x?sslmode=no-verify').$2,
        SslMode.require,
      );
      expect(parseDatabaseUrl('postgres://u:p@localhost:5433/x').$1.port, 5433);
      expect(
        parseDatabaseUrl('postgres://u:p@localhost/x').$2,
        SslMode.disable,
      );
      expect(() => parseDatabaseUrl('mysql://u:p@h/x'), throwsFormatException);
    });
  });

  // Gerçek PostgreSQL ile: TEST_DATABASE_URL verilirse çalışır (CI'da
  // postgres hizmeti açılır).
  final url = Platform.environment['TEST_DATABASE_URL'];
  group('PostgreSQL', () {
    var n = 0;
    late String table;
    setUp(() => table = 'test_events_${pid}_${n++}');
    tearDown(() async {
      final (e, ssl) = parseDatabaseUrl(url!);
      final c = await Connection.open(
        e,
        settings: ConnectionSettings(sslMode: ssl),
      );
      await c.execute('DROP TABLE IF EXISTS $table');
      await c.close();
    });

    PostgresEventLog open() => PostgresEventLog.fromUrl(url!, table: table);

    test('yeniden açılınca tüm durum geri gelir; silme kalıcıdır', () async {
      final log = open();
      final store = await EncryptedPortalStore.openLog(log, _key);
      _fill(store);
      await store.close();

      final log2 = open();
      final again = await EncryptedPortalStore.openLog(log2, _key);
      _expectFilled(again);

      // Baştan yazma (silme) sonrası eklenenler de sırayla gelir.
      again
        ..deleteObservations('hasta-1')
        ..addObservation(
          StoredObservation(
            patientId: 'hasta-1',
            identifier: 'heartRate-2',
            code: '8867-4',
            effective: _t0,
            resource: const {},
          ),
        );
      await again.close();
      final third = await EncryptedPortalStore.openLog(open(), _key);
      expect(third.observations('hasta-1').map((o) => o.identifier), [
        'heartRate-2',
      ]);
      expect(third.eventCount, again.eventCount);
    });

    test('silmede yalnızca çıkan satırlar silinir, sıra korunur', () async {
      final log = open();
      expect(await log.readAll(), isEmpty);
      for (final l in ['a', 'b', 'c', 'd']) {
        log.append(l);
      }
      // 'b' çıktı, 'e' eklendi: a, c, d tabloda kalır.
      log.replaceAll(['a', 'c', 'd', 'e']);
      // Sırası değişen liste de doğru yazılır.
      log.replaceAll(['d', 'a', 'e']);
      await log.close();
      final again = open();
      expect(await again.readAll(), ['d', 'a', 'e']);
      final (e, ssl) = parseDatabaseUrl(url!);
      final c = await Connection.open(
        e,
        settings: ConnectionSettings(sslMode: ssl),
      );
      final seqs = await c.execute('SELECT seq FROM $table ORDER BY seq');
      await c.close();
      // 'd' ilk yazıldığı satırda (4) kaldı; a ve e sona yeniden yazıldı.
      expect([for (final r in seqs) r[0]], [4, 6, 7]);
      await again.close();
    });

    test('çok sayıda ölçüm toplu yazılır', () async {
      final store = await EncryptedPortalStore.openLog(open(), _key);
      for (var i = 0; i < 1200; i++) {
        store.addObservation(
          StoredObservation(
            patientId: 'p',
            identifier: 'hr-$i',
            code: '8867-4',
            effective: _t0.add(Duration(minutes: i)),
            resource: const {},
          ),
        );
      }
      await store.close();
      final again = await EncryptedPortalStore.openLog(open(), _key);
      expect(again.observations('p'), hasLength(1200));
    });

    test('bağlantı koparsa yeniden bağlanıp yazar', () async {
      final messages = <String>[];
      final log = PostgresEventLog.fromUrl(
        url!,
        table: table,
        retryDelay: const Duration(milliseconds: 50),
        log: messages.add,
      );
      final store = await EncryptedPortalStore.openLog(log, _key);
      store.addFeedback(
        FeedbackEntry(
          id: 'f1',
          time: _t0,
          category: FeedbackCategory.idea,
          message: 'bir',
        ),
      );
      await store.flush();
      // Neon uyuyunca olduğu gibi: sunucu bağlantıyı keser.
      final (e, ssl) = parseDatabaseUrl(url);
      final admin = await Connection.open(
        e,
        settings: ConnectionSettings(sslMode: ssl),
      );
      await admin.execute(
        "SELECT pg_terminate_backend(pid) FROM pg_stat_activity "
        "WHERE application_name = 'bileklik-portal' AND pid <> pg_backend_pid()",
      );
      await admin.close();
      store.addFeedback(
        FeedbackEntry(
          id: 'f2',
          time: _t0,
          category: FeedbackCategory.idea,
          message: 'iki',
        ),
      );
      await store.close();
      final again = await EncryptedPortalStore.openLog(open(), _key);
      expect(again.feedback().map((f) => f.message), ['bir', 'iki']);
    });

    test('yanlış anahtarla açılmaz', () async {
      final store = await EncryptedPortalStore.openLog(open(), _key);
      _fill(store);
      await store.close();
      await expectLater(
        EncryptedPortalStore.openLog(open(), List.filled(32, 9)),
        throwsStateError,
      );
    });
  }, skip: url == null ? 'TEST_DATABASE_URL yok' : false);
}
