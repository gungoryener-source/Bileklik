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
            k == 'toPanel',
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
