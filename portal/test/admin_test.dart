import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:bileklik_portal/portal.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

const _fast = PasswordHasher(iterations: 500);
const _key = 'yonetici-anahtari-0123456789';

/// Kayıt, e-posta teyidi ve yönetici doğrulaması için küçük portal.
class _Portal {
  _Portal({String? adminToken = _key}) {
    store.addAccount(
      const Account(id: 'pt-1', role: Role.patient, name: '-'),
      'patient',
    );
    api = PortalApi(
      store,
      clock: () => now,
      random: Random(7),
      passwords: _fast,
      mailer: mailer,
      adminToken: adminToken,
    );
  }

  final store = MemoryPortalStore();
  final mailer = MemoryMailer();
  var now = DateTime.utc(2026, 11, 29, 9);
  late final PortalApi api;

  Future<Response> send(
    String method,
    String path, {
    String? cookie,
    Map<String, String>? form,
    String? bearer,
  }) async => await api.handler(
    Request(
      method,
      Uri.parse('http://portal.test$path'),
      headers: {
        'accept-language': 'tr',
        'cookie': ?cookie,
        if (bearer != null) 'authorization': 'Bearer $bearer',
        if (form != null) 'content-type': 'application/x-www-form-urlencoded',
      },
      body: form == null
          ? null
          : [
              for (final e in form.entries)
                '${Uri.encodeQueryComponent(e.key)}='
                    '${Uri.encodeQueryComponent(e.value)}',
            ].join('&'),
    ),
  );

  Future<String> page(String path, String cookie) async =>
      (await send('GET', path, cookie: cookie)).readAsString();

  static String csrf(String html) =>
      RegExp(r'name="csrf" value="([0-9a-f]+)"').firstMatch(html)!.group(1)!;

  static String cookieOf(Response r) =>
      r.headers['set-cookie']!.split(';').first;

  Future<String> register({String email = 'ayse@klinik.test'}) async {
    final r = await send(
      'POST',
      '/panel/register',
      form: {
        'type': 'clinician',
        'name': 'Dr. Ayşe Kaya',
        'organization': 'Klinik',
        'license': 'TR-123',
        'email': email,
        'password': 'cok-gizli-sifre',
        'password2': 'cok-gizli-sifre',
        'terms': '1',
      },
    );
    expect(r.statusCode, 303);
    return cookieOf(r);
  }

  /// Yönetici girişi; çerezi döner.
  Future<String> adminLogin() async {
    final r = await send('POST', '/admin/login', form: {'token': _key});
    expect(r.statusCode, 303);
    final c = r.headers['set-cookie']!;
    expect(c, contains('Path=/admin'));
    expect(c, contains('HttpOnly'));
    return c.split(';').first;
  }
}

String _link(Mail m) =>
    RegExp(r'/panel/confirm-email\?t=[0-9a-f]+').firstMatch(m.text)!.group(0)!;

void main() {
  group('e-posta teyidi', () {
    test(
      'kayıtta bağlantı gider; açılınca teyit olur, ikinci kez geçmez',
      () async {
        final p = _Portal();
        final cookie = await p.register();
        final me = p.store.accountByEmail('ayse@klinik.test')!;
        expect(me.emailConfirmed, isFalse);
        expect(p.mailer.sent, hasLength(1));
        final mail = p.mailer.sent.single;
        expect(mail.to, 'ayse@klinik.test');
        expect(
          mail.text,
          contains('http://portal.test/panel/confirm-email?t='),
        );
        expect(mail.text, contains('Dr. Ayşe Kaya'));
        expect(
          await p.page('/panel', cookie),
          contains('E-posta adresiniz teyit edilmedi'),
        );

        final ok = await p.send('GET', _link(mail));
        expect(ok.statusCode, 200);
        expect(
          await ok.readAsString(),
          contains('E-posta adresiniz teyit edildi'),
        );
        expect(p.store.account(me.id)!.emailConfirmed, isTrue);
        expect(
          p.store.account(me.id)!.verified,
          isFalse,
          reason: 'yönetici ayrı',
        );
        expect(
          await p.page('/panel', cookie),
          isNot(contains('E-posta adresiniz teyit edilmedi')),
        );
        expect((await p.send('GET', _link(mail))).statusCode, 400);
        expect(
          (await p.send('GET', '/panel/confirm-email?t=yanlis')).statusCode,
          400,
        );
      },
    );

    test('süresi dolan bağlantı geçmez; yeniden gönderilen geçer', () async {
      final p = _Portal();
      await p.register();
      final first = p.mailer.sent.single;
      p.now = p.now.add(const Duration(hours: 49));
      expect((await p.send('GET', _link(first))).statusCode, 400);
      // Oturum da doldu; yeniden giriş.
      final cookie = _Portal.cookieOf(
        await p.send(
          'POST',
          '/panel/login',
          form: {'email': 'ayse@klinik.test', 'password': 'cok-gizli-sifre'},
        ),
      );

      final html = await p.page('/panel/account', cookie);
      expect(html, contains('Teyit bağlantısını yeniden gönder'));
      final noCsrf = await p.send(
        'POST',
        '/panel/account/confirm-email',
        cookie: cookie,
        form: {'csrf': 'x'},
      );
      expect(noCsrf.statusCode, 403);
      final again = await p.send(
        'POST',
        '/panel/account/confirm-email',
        cookie: cookie,
        form: {'csrf': _Portal.csrf(html)},
      );
      expect(await again.readAsString(), contains('Teyit bağlantısı'));
      expect(p.mailer.sent, hasLength(2));
      expect((await p.send('GET', _link(p.mailer.sent.last))).statusCode, 200);
      expect(
        p.store.accountByEmail('ayse@klinik.test')!.emailConfirmed,
        isTrue,
      );
    });
  });

  group('yönetici sayfası', () {
    test('anahtar yoksa ya da kısaysa kapalı', () async {
      for (final token in [null, 'kisa']) {
        final p = _Portal(adminToken: token);
        final r = await p.send('GET', '/admin');
        expect(r.statusCode, 503);
        expect(await r.readAsString(), contains('PORTAL_ADMIN_TOKEN'));
        final login = await p.send(
          'POST',
          '/admin/login',
          form: {'token': 'kisa'},
        );
        expect(login.headers['set-cookie'], isNull);
      }
    });

    test('yanlış anahtar reddedilir; 5 denemeden sonra kilit', () async {
      final p = _Portal();
      final login = await p.send('GET', '/admin');
      expect(login.statusCode, 401);
      expect(login.headers['content-type'], contains('text/html'));
      // Sondaki eğik çizgi JSON hatasına düşmez, /admin'e gider.
      final slash = await p.send('GET', '/admin/');
      expect(slash.statusCode, 302);
      expect(slash.headers['location'], '/admin');
      for (var i = 0; i < 5; i++) {
        final r = await p.send(
          'POST',
          '/admin/login',
          form: {'token': 'yanlis'},
        );
        expect(r.statusCode, 401);
      }
      final locked = await p.send(
        'POST',
        '/admin/login',
        form: {'token': _key},
      );
      expect(locked.statusCode, 429);
    });

    test(
      'bekleyen hekim doğrulanır, davet açılır; geri alınınca kapanır',
      () async {
        final p = _Portal();
        final doctor = await p.register();
        final me = p.store.accountByEmail('ayse@klinik.test')!;

        // Doğrulanmadan API ve panel davet üretmez.
        final apiInvite = await p.api.handler(
          Request(
            'POST',
            Uri.parse('http://portal.test/invites'),
            headers: {'cookie': doctor},
          ),
        );
        expect(apiInvite.statusCode, isNot(201));
        final panel = await p.page('/panel', doctor);
        expect(panel, contains('davet ve hasta kodu üretemezsiniz'));
        final blocked = await p.send(
          'POST',
          '/panel/invites',
          cookie: doctor,
          form: {
            'csrf': _Portal.csrf(panel),
            'given': 'Elif',
            'purpose': 'Takip',
            'scope': 'heartRate',
            'days': '30',
          },
        );
        expect(blocked.statusCode, 403);

        final admin = await p.adminLogin();
        var html = await p.page('/admin', admin);
        expect(html, contains('Dr. Ayşe Kaya'));
        expect(html, contains('TR-123'));
        expect(html, contains('E-posta teyit edilmedi'));
        expect(
          html,
          contains('/admin/clinicians/${Uri.encodeComponent(me.id)}/verify'),
        );

        // Hekim oturumu yönetici sayfasını açmaz; CSRF olmadan işlem olmaz.
        expect((await p.send('GET', '/admin', cookie: doctor)).statusCode, 401);
        final noCsrf = await p.send(
          'POST',
          '/admin/clinicians/${me.id}/verify',
          cookie: admin,
          form: {'csrf': 'x'},
        );
        expect(noCsrf.statusCode, 403);
        expect(p.store.account(me.id)!.verified, isFalse);

        final ok = await p.send(
          'POST',
          '/admin/clinicians/${me.id}/verify',
          cookie: admin,
          form: {'csrf': _Portal.csrf(html)},
        );
        expect(await ok.readAsString(), contains('Dr. Ayşe Kaya doğrulandı.'));
        expect(p.store.account(me.id)!.verified, isTrue);

        final panel2 = await p.page('/panel', doctor);
        expect(panel2, isNot(contains('davet ve hasta kodu üretemezsiniz')));
        final made = await p.send(
          'POST',
          '/panel/invites',
          cookie: doctor,
          form: {
            'csrf': _Portal.csrf(panel2),
            'given': 'Elif',
            'purpose': 'Takip',
            'scope': 'heartRate',
            'days': '30',
          },
        );
        expect(made.statusCode, isNot(403));

        html = await p.page('/admin', admin);
        await p.send(
          'POST',
          '/admin/clinicians/${me.id}/revoke',
          cookie: admin,
          form: {'csrf': _Portal.csrf(html)},
        );
        expect(p.store.account(me.id)!.verified, isFalse);

        // Çıkış: çerez silinir, oturum kapanır.
        final out = await p.send(
          'POST',
          '/admin/logout',
          cookie: admin,
          form: {'csrf': _Portal.csrf(html)},
        );
        expect(out.headers['set-cookie'], contains('Max-Age=0'));
        expect((await p.send('GET', '/admin', cookie: admin)).statusCode, 401);
      },
    );

    test('yönetici sayfası dört dilde', () async {
      final p = _Portal();
      for (final lang in ['tr', 'en', 'ar', 'de']) {
        final r = await p.send('GET', '/admin?lang=$lang');
        final html = await r.readAsString();
        expect(html, contains('<html lang="$lang"'));
        expect(html, contains(ClinicText.of(lang)['adminTitle']), reason: lang);
      }
    });
  });

  group('üye yönetimi', () {
    /// Hekim (doğrulanmış), hasta pt-1'in rızası ve ölçümü, aile hesabı ve
    /// hastanın grubu.
    Future<(_Portal, String, Account)> setup() async {
      final p = _Portal();
      final doctor = await p.register();
      final me = p.store.accountByEmail('ayse@klinik.test')!;
      p.store
        ..updateAccount(me.copyWith(verified: true))
        ..addAccount(
          const Account(id: 'fam-1', role: Role.family, name: 'Elif Abla'),
          'family',
        )
        ..addConsent(
          Consent(
            id: 'cs-1',
            patientId: 'pt-1',
            actorId: me.id,
            scopes: {ShareScope.heartRate},
            start: p.now.subtract(const Duration(days: 1)),
            end: p.now.add(const Duration(days: 30)),
          ),
        )
        ..addObservation(
          StoredObservation(
            patientId: 'pt-1',
            identifier: 'o1',
            code: '8867-4',
            effective: p.now,
            resource: const {'resourceType': 'Observation'},
          ),
        )
        ..addGroup(
          CareGroupRecord(
            id: 'g-1',
            name: 'Aile',
            ownerId: 'pt-1',
            code: 'ABC123',
            created: p.now,
          ),
        )
        ..putMember(
          const GroupMember(
            id: 'm-1',
            groupId: 'g-1',
            name: 'Elif',
            accountId: 'fam-1',
          ),
        )
        ..putRecord(
          PatientRecord(
            id: 'rec-1',
            ownerId: me.id,
            name: 'Zeynep',
            created: p.now,
            patientId: 'pt-1',
          ),
        );
      return (p, doctor, me);
    }

    test(
      'tüm hesaplar ve gruplar sekmelerde listelenir; arama süzer',
      () async {
        final (p, _, _) = await setup();
        final admin = await p.adminLogin();
        var html = await p.page('/admin', admin);
        expect(html, contains('Dr. Ayşe Kaya'));
        html = await p.page('/admin?tab=patients', admin);
        expect(html, contains('Hasta pt-1'));
        expect(html, contains('takma kimliklidir'));
        html = await p.page('/admin?tab=family', admin);
        expect(html, contains('Elif Abla'));
        html = await p.page('/admin?tab=groups', admin);
        expect(html, contains('Aile'));
        expect(html, contains('/admin/groups/g-1/delete'));
        html = await p.page('/admin?tab=clinicians&q=yok-boyle', admin);
        expect(html, isNot(contains('Dr. Ayşe Kaya')));
        html = await p.page('/admin?tab=clinicians&q=klinik.test', admin);
        expect(html, contains('Dr. Ayşe Kaya'));
        // Oturumsuz yönetim sayfaları açılmaz.
        expect((await p.send('GET', '/admin/accounts/pt-1')).statusCode, 401);
      },
    );

    test(
      'askıya alınan hekim panele, hasta API\'ye giremez; geri açılır',
      () async {
        final (p, doctor, me) = await setup();
        expect(
          await p.page('/panel', doctor),
          isNot(contains('name="password"')),
        );
        final admin = await p.adminLogin();
        final html = await p.page('/admin', admin);
        final csrf = _Portal.csrf(html);
        var r = await p.send(
          'POST',
          '/admin/accounts/${me.id}/suspend',
          cookie: admin,
          form: {'csrf': csrf, 'tab': 'clinicians'},
        );
        expect(await r.readAsString(), contains('askıya alındı'));
        expect(p.store.account(me.id)!.suspended, isTrue);
        // Açık oturum kapandı; şifreyle giriş de reddedilir.
        expect(await p.page('/panel', doctor), contains('name="password"'));
        r = await p.send(
          'POST',
          '/panel/login',
          form: {'email': 'ayse@klinik.test', 'password': 'cok-gizli-sifre'},
        );
        expect(r.statusCode, 403);
        expect(await r.readAsString(), contains('askıya alındı'));

        await p.send(
          'POST',
          '/admin/accounts/pt-1/suspend',
          cookie: admin,
          form: {'csrf': csrf},
        );
        r = await p.send('GET', '/Consent', bearer: 'patient');
        expect(r.statusCode, 403);
        expect(await r.readAsString(), contains('askıya alındı'));

        await p.send(
          'POST',
          '/admin/accounts/pt-1/unsuspend',
          cookie: admin,
          form: {'csrf': csrf},
        );
        r = await p.send('GET', '/Consent', bearer: 'patient');
        expect(r.statusCode, isNot(403));
        // Veri ve rıza askıdan etkilenmedi.
        expect(p.store.observations('pt-1'), hasLength(1));
        expect(p.store.consent('cs-1')!.activeAt(p.now), isTrue);
      },
    );

    test('hesap düzenlenir; başka hesabın e-postası alınamaz', () async {
      final (p, _, me) = await setup();
      final admin = await p.adminLogin();
      var html = await p.page('/admin/accounts/${me.id}', admin);
      expect(html, contains('value="TR-123"'));
      final csrf = _Portal.csrf(html);
      p.store.addAccount(
        const Account(
          id: 'dr-2',
          role: Role.clinician,
          name: 'Dr. B',
          email: 'b@klinik.test',
        ),
        'dr2',
      );
      var r = await p.send(
        'POST',
        '/admin/accounts/${me.id}/edit',
        cookie: admin,
        form: {
          'csrf': csrf,
          'name': 'Dr. Ayşe Yılmaz',
          'email': 'b@klinik.test',
        },
      );
      expect(await r.readAsString(), contains('başka bir hesapta'));
      expect(p.store.account(me.id)!.name, 'Dr. Ayşe Kaya');
      r = await p.send(
        'POST',
        '/admin/accounts/${me.id}/edit',
        cookie: admin,
        form: {
          'csrf': csrf,
          'name': 'Dr. Ayşe Yılmaz',
          'organization': '',
          'specialty': 'Kardiyoloji',
          'license': 'TR-999',
          'email': 'yeni@klinik.test',
        },
      );
      html = await r.readAsString();
      expect(html, contains('Dr. Ayşe Yılmaz kaydedildi.'));
      final a = p.store.account(me.id)!;
      expect(a.organization, isNull);
      expect(a.specialty, 'Kardiyoloji');
      expect(a.licenseNo, 'TR-999');
      expect(a.email, 'yeni@klinik.test');
      expect(a.emailConfirmed, isTrue);
    });

    test(
      'hekim silinir: onay sözcüğü gerekir, rızalar biter, kayıtlar gider',
      () async {
        final (p, doctor, me) = await setup();
        final admin = await p.adminLogin();
        final page = await p.page('/admin/accounts/${me.id}/delete', admin);
        expect(page, contains('1 süren rıza sona erer'));
        expect(page, contains('1 hasta kaydı'));
        expect(page, contains('Erişim kayıtları'));
        final csrf = _Portal.csrf(page);
        var r = await p.send(
          'POST',
          '/admin/accounts/${me.id}/delete',
          cookie: admin,
          form: {'csrf': csrf, 'confirm': 'evet'},
        );
        expect(r.statusCode, 400);
        expect(p.store.account(me.id), isNotNull);
        r = await p.send(
          'POST',
          '/admin/accounts/${me.id}/delete',
          cookie: admin,
          form: {'csrf': csrf, 'confirm': 'sil'},
        );
        expect(await r.readAsString(), contains('Dr. Ayşe Kaya silindi.'));
        expect(p.store.account(me.id), isNull);
        expect(p.store.accountByEmail('ayse@klinik.test'), isNull);
        expect(p.store.record('rec-1'), isNull);
        expect(p.store.consent('cs-1')!.activeAt(p.now), isFalse);
        // Hastanın verisi kalır; hekimin oturumu kapanır.
        expect(p.store.observations('pt-1'), hasLength(1));
        expect(await p.page('/panel', doctor), contains('name="password"'));
      },
    );

    test(
      'hasta silinir: ölçümler ve grupları gider, erişim kaydı kalır',
      () async {
        final (p, _, _) = await setup();
        final admin = await p.adminLogin();
        final page = await p.page('/admin/accounts/pt-1/delete', admin);
        expect(page, contains('1 ölçüm'));
        expect(page, contains('1 grup silinir'));
        final r = await p.send(
          'POST',
          '/admin/accounts/pt-1/delete',
          cookie: admin,
          form: {'csrf': _Portal.csrf(page), 'confirm': 'SİL'},
        );
        expect(r.statusCode, 200);
        expect(p.store.account('pt-1'), isNull);
        expect(p.store.accountByToken('patient'), isNull);
        expect(p.store.observations('pt-1'), isEmpty);
        expect(p.store.group('g-1'), isNull);
        expect(p.store.membershipsOf('fam-1'), isEmpty);
        expect(p.store.consent('cs-1')!.activeAt(p.now), isFalse);
        expect(
          p.store.auditForPatient('pt-1').map((e) => e.action),
          contains(AuditAction.delete),
        );
        // Aile hesabı silinmez.
        expect(p.store.account('fam-1'), isNotNull);
      },
    );

    test('grup onayla silinir, üyelerin hesabı kalır', () async {
      final (p, _, _) = await setup();
      final admin = await p.adminLogin();
      final page = await p.page('/admin/groups/g-1/delete?lang=en', admin);
      expect(page, contains('Type DELETE to confirm'));
      final r = await p.send(
        'POST',
        '/admin/groups/g-1/delete?lang=en',
        cookie: admin,
        form: {'csrf': _Portal.csrf(page), 'confirm': 'delete'},
      );
      expect(await r.readAsString(), contains('Group Aile deleted.'));
      expect(p.store.group('g-1'), isNull);
      expect(p.store.account('fam-1'), isNotNull);
    });

    test('şifreli depoda silinen hesap dosyadan da çıkar', () async {
      final dir = await Directory.systemTemp.createTemp('admin');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/p.log');
      final key = base64.decode(EncryptedPortalStore.newKey());
      final s = await EncryptedPortalStore.open(file, key);
      s
        ..addAccount(
          const Account(
            id: 'dr',
            role: Role.clinician,
            name: 'Dr',
            email: 'dr@x.test',
          ),
          'tok',
        )
        ..setPassword('dr', 'hash')
        ..putRecord(
          PatientRecord(
            id: 'r',
            ownerId: 'dr',
            name: 'A',
            created: DateTime.utc(2026),
          ),
        )
        ..updateAccount(s.account('dr')!.copyWith(suspended: true));
      await s.flush();
      var again = await EncryptedPortalStore.open(file, key);
      expect(again.account('dr')!.suspended, isTrue);
      again.deleteAccount('dr');
      await again.flush();
      again = await EncryptedPortalStore.open(file, key);
      expect(again.account('dr'), isNull);
      expect(again.accountByToken('tok'), isNull);
      expect(again.passwordOf('dr'), isNull);
      expect(again.record('r'), isNull);
      expect(again.eventCount, 0);
    });
  });

  test('yeni metinler dört dilde, aynı yer tutucularla', () {
    final ph = RegExp(r'\{(\w+)\}');
    final tr = ClinicText.tr.strings;
    for (final lang in ['en', 'ar', 'de']) {
      final t = ClinicText.of(lang).strings;
      for (final k in tr.keys.where(
        (k) =>
            k.startsWith('admin') ||
            k.startsWith('confirm') ||
            k.startsWith('email') ||
            k == 'inviteBlocked' ||
            k == 'resendConfirm' ||
            k == 'toPanel' ||
            k == 'accountSuspended',
      )) {
        expect(t.containsKey(k), isTrue, reason: '$lang.$k');
        expect(
          {for (final m in ph.allMatches(t[k]!)) m.group(1)},
          {for (final m in ph.allMatches(tr[k]!)) m.group(1)},
          reason: '$lang.$k',
        );
      }
    }
  });
}
