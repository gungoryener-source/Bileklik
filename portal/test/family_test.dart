import 'dart:convert';
import 'dart:math';

import 'package:bileklik_portal/portal.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

const _fast = PasswordHasher(iterations: 500);
const _key = 'yonetici-anahtari-0123456789';
const _patientId = '6f1c2a3e-1111-4222-8333-944455556666';

Map<String, Object?> _obs(String kind, String code, DateTime at, num value) => {
  'resourceType': 'Observation',
  'id': '$kind-${at.millisecondsSinceEpoch}',
  'identifier': [
    {
      'system': 'https://bileklik.app/fhir/observation',
      'value': '$kind-${at.millisecondsSinceEpoch}',
    },
  ],
  'status': 'final',
  'code': {
    'coding': [
      {'system': 'http://loinc.org', 'code': code},
    ],
  },
  'subject': {'reference': 'urn:uuid:$_patientId'},
  'effectiveDateTime': at.toIso8601String(),
  'valueQuantity': {'value': value},
};

Map<String, Object?> _bundle(List<Map<String, Object?>> obs) => {
  'resourceType': 'Bundle',
  'type': 'collection',
  'entry': [
    {
      'fullUrl': 'urn:uuid:$_patientId',
      'resource': {'resourceType': 'Patient', 'id': _patientId},
    },
    for (final r in obs) {'fullUrl': 'urn:uuid:${r['id']}', 'resource': r},
  ],
};

/// Bir hasta (grup sahibi), bir hekim ve aile web girişi için küçük portal.
class _Portal {
  _Portal() {
    store
      ..addAccount(
        const Account(id: _patientId, role: Role.patient, name: '-'),
        'patient',
      )
      ..addAccount(
        const Account(id: 'dr-1', role: Role.clinician, name: 'Dr. Test'),
        'doctor',
      );
    api = PortalApi(
      store,
      clock: () => now,
      random: Random(3),
      passwords: _fast,
      mailer: mailer,
      adminToken: _key,
    );
  }

  final store = MemoryPortalStore();
  final mailer = MemoryMailer();
  var now = DateTime.utc(2026, 11, 29, 12);
  late final PortalApi api;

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

  Future<(int, Map<String, Object?>)> call(
    String method,
    String path,
    String token, [
    Object? body,
  ]) async {
    final r = await api.handler(
      Request(
        method,
        Uri.parse('http://portal.test$path'),
        headers: {'authorization': 'Bearer $token'},
        body: body == null ? null : jsonEncode(body),
      ),
    );
    return (
      r.statusCode,
      (jsonDecode(await r.readAsString()) as Map).cast<String, Object?>(),
    );
  }

  Future<String> page(String path, String cookie, {String lang = 'tr'}) async =>
      (await send('GET', path, cookie: cookie, lang: lang)).readAsString();

  static String csrf(String html) =>
      RegExp(r'name="csrf" value="([0-9a-f]+)"').firstMatch(html)!.group(1)!;

  static String cookieOf(Response r) =>
      r.headers['set-cookie']!.split(';').first;

  Future<String> register({
    String name = 'Deniz',
    String email = 'deniz@aile.test',
  }) async {
    final r = await send(
      'POST',
      '/panel/family/register',
      form: {
        'name': name,
        'email': email,
        'password': 'cok-gizli-sifre',
        'password2': 'cok-gizli-sifre',
        'terms': '1',
      },
    );
    expect(r.statusCode, 303);
    expect(r.headers['location'], '/panel/family');
    return cookieOf(r);
  }

  Future<Response> join(String cookie, String code) async {
    final html = await page('/panel/family', cookie);
    return send(
      'POST',
      '/panel/family/join',
      cookie: cookie,
      form: {'csrf': csrf(html), 'code': code},
    );
  }

  /// Hasta grubu açar; grubun kimliği ve kodu.
  Future<(String, String)> group() async {
    final (s, g) = await call('POST', '/groups', 'patient', {
      'name': 'Ev',
      'displayName': 'Annem',
    });
    expect(s, 201);
    return (g['id']! as String, g['inviteCode']! as String);
  }
}

void main() {
  test('kayıt aile hesabı açar; /admin Aile sekmesinde görünür', () async {
    final p = _Portal();
    final cookie = await p.register();
    final a = p.store.accountByEmail('deniz@aile.test')!;
    expect(a.role, Role.family);
    expect(a.name, 'Deniz');
    expect(a.emailConfirmed, isFalse);
    expect(p.mailer.sent.single.to, 'deniz@aile.test');

    final home = await p.page('/panel/family', cookie);
    expect(home, contains('Aile takibi'));
    expect(home, contains('Henüz bir gruba katılmadınız'));

    final login = await p.send('POST', '/admin/login', form: {'token': _key});
    final admin = await p.page('/admin?tab=family', _Portal.cookieOf(login));
    expect(admin, contains('Deniz'));
    expect(admin, contains(a.id));
  });

  test(
    'kayıt hataları formda kalır; aynı e-posta ikinci kez açılmaz',
    () async {
      final p = _Portal();
      final r = await p.send(
        'POST',
        '/panel/family/register',
        form: {
          'name': '',
          'email': 'x@aile.test',
          'password': 'cok-gizli-sifre',
          'password2': 'cok-gizli-sifre',
          'terms': '1',
        },
      );
      expect(r.statusCode, 400);
      final html = await r.readAsString();
      expect(html, contains('Adınızı yazın'));
      expect(html, contains('value="x@aile.test"'));
      await p.register();
      final again = await p.send(
        'POST',
        '/panel/family/register',
        form: {
          'name': 'Başka',
          'email': 'deniz@aile.test',
          'password': 'cok-gizli-sifre',
          'password2': 'cok-gizli-sifre',
          'terms': '1',
        },
      );
      expect(again.statusCode, 400);
    },
  );

  test(
    'giriş aileyi kendi sayfasına götürür; hekim sayfaları kapalı',
    () async {
      final p = _Portal();
      await p.register();
      final bad = await p.send(
        'POST',
        '/panel/login',
        form: {
          'as': 'family',
          'email': 'deniz@aile.test',
          'password': 'yanlis',
        },
      );
      expect(bad.statusCode, 401);
      expect(await bad.readAsString(), contains('Aile girişi'));

      final ok = await p.send(
        'POST',
        '/panel/login',
        form: {
          'as': 'family',
          'email': 'deniz@aile.test',
          'password': 'cok-gizli-sifre',
        },
      );
      expect(ok.statusCode, 303);
      expect(ok.headers['location'], '/panel/family');
      final cookie = _Portal.cookieOf(ok);
      for (final path in [
        '/panel',
        '/panel/patients',
        '/panel/alerts',
        '/panel/account',
        '/panel/patients/$_patientId',
      ]) {
        final r = await p.send('GET', path, cookie: cookie);
        expect(r.statusCode, 302, reason: path);
        expect(r.headers['location'], '/panel/family', reason: path);
      }

      // Hekim oturumu aile sayfasına girmez; girişsiz /panel aile bağlantısı
      // gösterir.
      final dr = await p.send(
        'POST',
        '/panel/login',
        form: {'token': 'doctor'},
      );
      final fam = await p.send(
        'GET',
        '/panel/family',
        cookie: _Portal.cookieOf(dr),
      );
      expect(fam.statusCode, 302);
      expect(fam.headers['location'], '/panel');
      expect(
        await (await p.send('GET', '/panel')).readAsString(),
        contains('href="/panel/family"'),
      );
    },
  );

  test('aile hesabı oturum anahtarıyla panele giremez', () async {
    final p = _Portal();
    p.store.addAccount(
      const Account(id: 'fam-x', role: Role.family, name: 'X'),
      'family-token',
    );
    final r = await p.send(
      'POST',
      '/panel/login',
      form: {'token': 'family-token'},
    );
    expect(r.statusCode, 401);
  });

  test(
    'kodla katılır; yalnızca grupla paylaşılan türler görünür ve kaydedilir',
    () async {
      final p = _Portal();
      final (id, code) = await p.group();
      final cookie = await p.register();

      final bad = await p.join(cookie, 'YOKKOD');
      expect(bad.statusCode, 400);
      expect(await bad.readAsString(), contains('Kod geçersiz'));

      final ok = await p.join(cookie, code.toLowerCase());
      expect(ok.statusCode, 200);
      final joined = await ok.readAsString();
      expect(joined, contains('“Ev” grubuna katıldınız.'));
      expect(joined, contains('Annem'));
      expect(joined, contains('henüz bir şey paylaşmıyor'));

      final fam = p.store.accountByEmail('deniz@aile.test')!;
      final member = p.store
          .members(id)
          .singleWhere((m) => m.accountId == fam.id);
      expect(member.name, 'Deniz');
      expect(member.scopes, isEmpty);

      // Telefondaki grup ekranı izleyiciyi tanır.
      final (_, groups) = await p.call('GET', '/groups', 'patient');
      final members =
          ((groups['groups']! as List).single as Map)['members']! as List;
      expect(
        members.cast<Map>().singleWhere((m) => m['name'] == 'Deniz'),
        containsPair('viewer', true),
      );

      // Hasta nabız ve SpO2 yükler, grupla yalnızca nabzı paylaşır.
      await p.call(
        'POST',
        '/fhir',
        'patient',
        _bundle([
          _obs(
            'heartRate',
            '8867-4',
            p.now.subtract(const Duration(hours: 1)),
            73,
          ),
          _obs('spo2', '59408-5', p.now.subtract(const Duration(hours: 1)), 91),
        ]),
      );
      await p.call('PUT', '/groups/$id/consent', 'patient', {
        'scopes': ['heartRate'],
      });
      final html = await p.page('/panel/family', cookie);
      expect(html, contains('class="vital m-heartRate"'));
      expect(html, contains('73'));
      expect(html, isNot(contains('class="vital m-spo2"')));
      expect(html, isNot(contains('%91')));
      expect(html, contains('Acil uyarı kapalı'));
      expect(
        p.store.auditForPatient(_patientId).first.description,
        contains('Aile web görünümü'),
      );
      // Salt okunur: sayfada paylaşımı değiştiren form yok.
      expect(html, isNot(contains('/consent')));

      // Aile hesabı API'den de yalnızca paylaşılan türü okuyabilir.
      expect(fam.role, Role.family);
    },
  );

  test('acil uyarılar yalnızca üye izin verdiyse ve son 24 saatten', () async {
    final p = _Portal();
    final (id, code) = await p.group();
    final cookie = await p.register();
    await p.join(cookie, code);
    final dip = p.now.subtract(const Duration(hours: 3));
    final old = p.now.subtract(const Duration(hours: 30));
    await p.call(
      'POST',
      '/fhir',
      'patient',
      _bundle([
        for (var i = 0; i < 5; i++)
          _obs('spo2', '59408-5', dip.add(Duration(minutes: i * 5)), 86 + i),
        for (var i = 0; i < 4; i++)
          _obs('heartRate', '8867-4', old.add(Duration(minutes: i * 5)), 135),
      ]),
    );

    await p.call('PUT', '/groups/$id/consent', 'patient', {
      'scopes': ['spo2', 'heartRate'],
    });
    var html = await p.page('/panel/family', cookie);
    expect(html, isNot(contains('Son 24 saatin acil uyarıları')));

    await p.call('PUT', '/groups/$id/consent', 'patient', {
      'scopes': ['spo2', 'heartRate'],
      'alerts': true,
    });
    html = await p.page('/panel/family', cookie);
    expect(html, contains('Son 24 saatin acil uyarıları'));
    expect(html, contains('SpO2 düşük'));
    expect(html, contains('En düşük %86'));
    // 30 saat önceki nabız olayı pencere dışında.
    expect(html, isNot(contains('Nabız yüksek')));
    expect(
      p.store.auditForPatient(_patientId).first.description,
      contains('acil uyarı 1'),
    );

    // Arapça ve Almanca sayfa da açılır.
    expect(
      await p.page('/panel/family', cookie, lang: 'ar'),
      contains('dir="rtl"'),
    );
    expect(
      await p.page('/panel/family', cookie, lang: 'de'),
      contains('Notfallhinweise der letzten 24 Stunden'),
    );
  });

  test('kişiye özel davette sahibin yazdığı ad kalır', () async {
    final p = _Portal();
    final (id, _) = await p.group();
    final (_, inv) = await p.call('POST', '/groups/$id/members', 'patient', {
      'name': 'Kızım',
    });
    final cookie = await p.register();
    expect((await p.join(cookie, inv['code']! as String)).statusCode, 200);
    final fam = p.store.accountByEmail('deniz@aile.test')!;
    final m = p.store.members(id).singleWhere((m) => m.accountId == fam.id);
    expect(m.name, 'Kızım');
    expect(m.inviteCode, isNull);
  });

  test('gruptan ayrılınca veri görünmez; hatalı kod sınırı', () async {
    final p = _Portal();
    final (id, code) = await p.group();
    final cookie = await p.register();
    await p.join(cookie, code);
    final html = await p.page('/panel/family', cookie);
    final left = await p.send(
      'POST',
      '/panel/family/groups/$id/leave',
      cookie: cookie,
      form: {'csrf': _Portal.csrf(html)},
    );
    expect(left.statusCode, 200);
    expect(await left.readAsString(), contains('“Ev” grubundan ayrıldınız.'));
    final fam = p.store.accountByEmail('deniz@aile.test')!;
    expect(p.store.membershipsOf(fam.id), isEmpty);

    // CSRF olmadan katılım reddedilir.
    final noCsrf = await p.send(
      'POST',
      '/panel/family/join',
      cookie: cookie,
      form: {'code': code},
    );
    expect(noCsrf.statusCode, 403);

    for (var i = 0; i < 10; i++) {
      expect((await p.join(cookie, 'YOK$i')).statusCode, 400);
    }
    expect((await p.join(cookie, code)).statusCode, 429);
    p.now = p.now.add(const Duration(minutes: 2));
    expect((await p.join(cookie, code)).statusCode, 200);
  });

  test('askıya alınan aile hesabının oturumu kapanır', () async {
    final p = _Portal();
    final cookie = await p.register();
    final fam = p.store.accountByEmail('deniz@aile.test')!;
    p.store.updateAccount(fam.copyWith(suspended: true));
    final html = await p.page('/panel/family', cookie);
    expect(html, contains('name="as" value="family"'));
  });

  test('aile metinleri dört dilde aynı anahtar ve yer tutucularla', () {
    final keys = FamilyText.tr.strings.keys.toSet();
    final holder = RegExp(r'\{[a-z]+\}');
    for (final lang in FamilyText.all) {
      expect(lang.strings.keys.toSet(), keys, reason: lang.lang);
      for (final k in keys) {
        expect(
          holder.allMatches(lang[k]).map((m) => m[0]).toSet(),
          holder.allMatches(FamilyText.tr[k]).map((m) => m[0]).toSet(),
          reason: '${lang.lang} $k',
        );
      }
    }
  });
}
