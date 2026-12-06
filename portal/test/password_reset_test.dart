import 'dart:math';

import 'package:bileklik_portal/portal.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

const _fast = PasswordHasher(iterations: 500);
const _key = 'yonetici-anahtari-0123456789';
const _email = 'ayse@klinik.test';
const _oldPass = 'eski-sifre-1234';
const _newPass = 'yeni-sifre-5678';

/// "Şifremi unuttum" için küçük portal: bir hekim, bir aile hesabı.
class _Portal {
  _Portal({Mailer? mailer, String? fixedResetCode})
    : mailer = mailer ?? MemoryMailer() {
    api = PortalApi(
      store,
      clock: () => now,
      random: Random(11),
      passwords: _fast,
      mailer: this.mailer,
      adminToken: _key,
      fixedResetCode: fixedResetCode,
    );
  }

  final store = MemoryPortalStore();
  final Mailer mailer;
  var now = DateTime.utc(2026, 12, 6, 9);
  late final PortalApi api;

  MemoryMailer get memory => mailer as MemoryMailer;

  Future<void> seed() async {
    store
      ..addAccount(
        const Account(
          id: 'dr-1',
          role: Role.clinician,
          name: 'Dr. Ayşe Kaya',
          email: _email,
          emailConfirmed: false,
        ),
        'doctor-token',
      )
      ..setPassword('dr-1', await _fast.hash(_oldPass, random: Random(1)))
      ..addAccount(
        const Account(
          id: 'fam-1',
          role: Role.family,
          name: 'Elif',
          email: 'elif@aile.test',
        ),
        'family-token',
      )
      ..setPassword('fam-1', await _fast.hash(_oldPass, random: Random(2)))
      ..addAccount(
        const Account(
          id: 'pt-1',
          role: Role.patient,
          name: '-',
          email: 'hasta@ornek.test',
        ),
        'patient-token',
      );
  }

  Future<Response> send(
    String method,
    String path, {
    String? cookie,
    Map<String, String>? form,
    String lang = 'tr',
  }) async => await api.handler(
    Request(
      method,
      Uri.parse('http://portal.test$path'),
      headers: {
        'accept-language': lang,
        'cookie': ?cookie,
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

  Future<Response> forgot(
    String email, {
    Map<String, String> extra = const {},
  }) => send('POST', '/panel/forgot', form: {'email': email, ...extra});

  Future<Response> reset(
    String email,
    String code, {
    String password = _newPass,
    String? password2,
    Map<String, String> extra = const {},
  }) => send(
    'POST',
    '/panel/forgot/reset',
    form: {
      'email': email,
      'code': code,
      'password': password,
      'password2': password2 ?? password,
      ...extra,
    },
  );

  Future<Response> login(String email, String password) => send(
    'POST',
    '/panel/login',
    form: {'email': email, 'password': password},
  );

  static String cookieOf(Response r) =>
      r.headers['set-cookie']!.split(';').first;
}

String _code(Mail m) => RegExp(r'\b(\d{6})\b').firstMatch(m.text)!.group(1)!;

void main() {
  test('giriş sayfalarında "Şifremi unuttum" bağlantısı var', () async {
    final p = _Portal();
    final clinic = await (await p.send('GET', '/panel')).readAsString();
    expect(clinic, contains('href="/panel/forgot"'));
    expect(clinic, contains('Şifremi unuttum'));
    final family = await (await p.send('GET', '/panel/family')).readAsString();
    expect(family, contains('href="/panel/forgot?as=family"'));
    for (final (lang, text) in [
      ('en', 'Forgot password?'),
      ('ar', 'نسيت كلمة المرور؟'),
      ('de', 'Passwort vergessen?'),
    ]) {
      final html = await (await p.send(
        'GET',
        '/panel',
        lang: lang,
      )).readAsString();
      expect(html, contains(text), reason: lang);
    }
    final page = await p.send('GET', '/panel/forgot?email=a%40b.test');
    expect(page.statusCode, 200);
    final html = await page.readAsString();
    expect(html, contains('Şifrenizi sıfırlayın'));
    expect(html, contains('value="a@b.test"'));
  });

  test('kodla şifre değişir; eski şifre ve eski oturum geçmez', () async {
    final p = _Portal();
    await p.seed();
    final before = await p.login(_email, _oldPass);
    expect(before.statusCode, 303);
    final oldCookie = _Portal.cookieOf(before);

    final r = await p.forgot(' Ayse@Klinik.test ');
    expect(r.statusCode, 200);
    final html = await r.readAsString();
    expect(html, contains('E-postanızı kontrol edin'));
    expect(html, contains('ayse@klinik.test bir hesaba kayıtlıysa'));
    final mail = p.memory.sent.single;
    expect(mail.to, _email);
    expect(mail.subject, 'Bileklik Klinik şifre sıfırlama kodu');
    expect(mail.text, contains('Dr. Ayşe Kaya'));

    final done = await p.reset(_email, _code(mail));
    expect(done.statusCode, 303);
    expect(done.headers['location'], '/panel?reset=1&lang=tr');
    final login = await (await p.send(
      'GET',
      done.headers['location']!,
    )).readAsString();
    expect(login, contains('Şifreniz değişti'));

    // Bildirim e-postası gider.
    expect(p.memory.sent.last.subject, 'Bileklik Klinik şifreniz değişti');
    // Açık oturum kapandı.
    final again = await p.send('GET', '/panel', cookie: oldCookie);
    expect(await again.readAsString(), contains('Şifremi unuttum'));
    expect((await p.login(_email, _oldPass)).statusCode, 401);
    expect((await p.login(_email, _newPass)).statusCode, 303);
    // Gerçek e-postayla gelen kod adresi de teyit eder.
    expect(p.store.account('dr-1')!.emailConfirmed, isTrue);
    // Kod tek kullanımlık.
    expect(
      (await p.reset(
        _email,
        _code(mail),
        password: 'baska-sifre-999',
      )).statusCode,
      400,
    );
  });

  test(
    'kayıtsız e-posta ve hasta hesabı aynı yanıtı alır, e-posta gitmez',
    () async {
      final p = _Portal();
      await p.seed();
      final known = await p.forgot(_email);
      final unknown = await p.forgot('yok@klinik.test');
      final patient = await p.forgot('hasta@ornek.test');
      expect(unknown.statusCode, known.statusCode);
      expect(patient.statusCode, known.statusCode);
      String strip(String html, String email) => html
          .replaceAll(email, 'X')
          .replaceAll(Uri.encodeQueryComponent(email), 'X');
      expect(
        strip(await unknown.readAsString(), 'yok@klinik.test'),
        strip(await known.readAsString(), _email),
      );
      expect(
        strip(await patient.readAsString(), 'hasta@ornek.test'),
        strip(await (await p.forgot(_email)).readAsString(), _email),
      );
      expect(p.memory.sent.map((m) => m.to), [_email]);
      // Kayıtsız adrese uydurma kod geçmez.
      final bad = await p.reset('yok@klinik.test', '123456');
      expect(bad.statusCode, 400);
      expect(await bad.readAsString(), contains('Kod hatalı'));
    },
  );

  test('yanlış kod 5 denemede düşer; şifre hatası hak harcamaz', () async {
    final p = _Portal();
    await p.seed();
    await p.forgot(_email);
    final code = _code(p.memory.sent.single);
    final wrong = code == '000000' ? '111111' : '000000';

    final short = await p.reset(_email, code, password: 'kisa');
    expect(short.statusCode, 400);
    expect(await short.readAsString(), contains('en az 10'));
    final mismatch = await p.reset(_email, code, password2: 'baska-sifre-1');
    expect(await mismatch.readAsString(), contains('aynı değil'));

    for (var i = 0; i < 5; i++) {
      expect((await p.reset(_email, wrong)).statusCode, 400);
    }
    // Doğru kod artık geçmez.
    expect((await p.reset(_email, code)).statusCode, 400);
    expect((await p.login(_email, _oldPass)).statusCode, 303);
  });

  test('kod 15 dakika geçerli', () async {
    final p = _Portal();
    await p.seed();
    await p.forgot(_email);
    final code = _code(p.memory.sent.single);
    p.now = p.now.add(const Duration(minutes: 15));
    expect((await p.reset(_email, code)).statusCode, 400);
  });

  test('istek sınırı: 30 saniyede bir, saatte en çok 5', () async {
    final p = _Portal();
    await p.seed();
    await p.forgot(_email);
    await p.forgot(_email);
    expect(p.memory.sent, hasLength(1));
    for (var i = 0; i < 10; i++) {
      p.now = p.now.add(const Duration(minutes: 1));
      await p.forgot(_email);
    }
    // İlk istek + 30 sn içindeki (sayıldı ama gönderilmedi) + 3 = 5 istek.
    expect(p.memory.sent, hasLength(4));
    p.now = p.now.add(const Duration(hours: 1));
    await p.forgot(_email);
    expect(p.memory.sent, hasLength(5));
  });

  test('aile hesabı da sıfırlar ve aile girişine döner', () async {
    final p = _Portal();
    await p.seed();
    final r = await p.forgot('elif@aile.test', extra: {'as': 'family'});
    expect(await r.readAsString(), contains('name="as" value="family"'));
    final done = await p.reset(
      'elif@aile.test',
      _code(p.memory.sent.single),
      extra: {'as': 'family'},
    );
    expect(done.headers['location'], '/panel/family?reset=1&lang=tr');
    final page = await (await p.send(
      'GET',
      done.headers['location']!,
    )).readAsString();
    expect(page, contains('Şifreniz değişti'));
    expect((await p.login('elif@aile.test', _newPass)).statusCode, 303);
  });

  test('e-posta gönderilemezken kod yönetici sayfasında görünür', () async {
    final p = _Portal(mailer: const LogMailer());
    await p.seed();
    final page = await (await p.forgot(_email)).readAsString();
    expect(page, contains('portal yöneticisinden'));
    expect(page, isNot(contains('kod 123456')));
    final admin = _Portal.cookieOf(
      await p.send('POST', '/admin/login', form: {'token': _key}),
    );
    final html = await (await p.send(
      'GET',
      '/admin/accounts/dr-1',
      cookie: admin,
    )).readAsString();
    expect(html, contains('Şifre sıfırlama kodu'));
    final code = RegExp(
      r'class="reset-code" dir="ltr">(\d{6})<',
    ).firstMatch(html)!.group(1)!;
    expect((await p.reset(_email, code)).statusCode, 303);
    // Kullanılınca yönetici sayfasından kalkar; teyit sayılmaz.
    final after = await (await p.send(
      'GET',
      '/admin/accounts/dr-1',
      cookie: admin,
    )).readAsString();
    expect(after, isNot(contains('Şifre sıfırlama kodu')));
    expect(p.store.account('dr-1')!.emailConfirmed, isFalse);
  });

  test('sabit kod (deneme) sayfada yazar ve çalışır', () async {
    final p = _Portal(mailer: const LogMailer(), fixedResetCode: '123456');
    await p.seed();
    final page = await (await p.forgot(_email)).readAsString();
    expect(
      page,
      contains('Deneme portalı: e-posta gönderilmiyor, kod 123456.'),
    );
    expect((await p.reset(_email, '123 456')).statusCode, 303);
    expect(p.store.account('dr-1')!.emailConfirmed, isFalse);
  });

  test('fixedResetCode: varsayılan kapalı, Resend varken hiç açılmaz', () {
    const log = LogMailer();
    expect(fixedResetCode(log, {}), isNull);
    expect(
      fixedResetCode(log, {'PORTAL_FIXED_RESET_CODE': '123456'}),
      '123456',
    );
    expect(fixedResetCode(log, {'PORTAL_FIXED_RESET_CODE': 'evet'}), isNull);
    expect(
      fixedResetCode(MemoryMailer(), {'PORTAL_FIXED_RESET_CODE': '123456'}),
      isNull,
    );
  });
}
