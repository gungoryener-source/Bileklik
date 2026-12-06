import 'dart:convert';

import 'connections.dart';
import 'portal.dart';

/// E-posta başka bir hesaba bağlı.
class EmailInUse implements Exception {
  const EmailInUse();
}

/// Aynı adrese kısa sürede ikinci kod istendi.
class EmailTooSoon implements Exception {
  const EmailTooSoon();
}

/// Adres biçimi geçersiz.
class EmailInvalid implements Exception {
  const EmailInvalid();
}

bool isValidEmail(String e) {
  final t = e.trim();
  return t.length <= 254 && RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(t);
}

/// Hesaba e-posta bağlama ve başka telefonda e-postayla giriş. Şifre yok:
/// adrese giden 6 haneli kodla teyit edilir ve girilir.
///
/// Portal adresi varsa [PortalEmailAccountService], yoksa (web demosu,
/// testler) [FakeEmailAccountService].
abstract class EmailAccountService {
  /// Demo: ekranda kodun ne olduğu söylenir.
  String? get demoCode => null;

  /// Hesaba bağlamak için [email] adresine kod gönderir.
  Future<void> requestLink(String email, {String? lang});

  /// Kod doğruysa bağlanan adresi döner ve saklar; yanlışsa null.
  Future<String?> confirmLink(String code);

  Future<void> unlink();

  /// Başka telefonda giriş kodu ister. Adres kayıtlı olmasa da hata vermez.
  Future<void> requestLogin(String email, {String? lang});

  /// Kod doğruysa hesap bu telefona geçer; yanlışsa false.
  Future<bool> login(String email, String code);
}

class PortalEmailAccountService extends EmailAccountService {
  PortalEmailAccountService(this.client, {this.onLoggedIn});

  final PortalClient client;

  /// Hesap değişince bağlantıları ve grupları yenilemek için.
  final Future<void> Function()? onLoggedIn;

  PortalCredentials get _c => client.credentials;

  /// Test portalı e-posta gönderemezken kodu yanıtta söyler (geçici sabit
  /// kod); ekranda gösterilir.
  String? _demoCode;

  @override
  String? get demoCode => _demoCode;

  void _readDemoCode(String body) {
    try {
      final c = (jsonDecode(body) as Map)['demoCode'];
      _demoCode = c is String ? c : null;
    } on FormatException {
      _demoCode = null;
    }
  }

  @override
  Future<void> requestLink(String email, {String? lang}) async {
    final r = await client.request(
      'POST',
      '/patients/email',
      body: {'email': email.trim(), 'lang': ?lang},
      ok: const {202, 400, 409, 429},
    );
    switch (r.statusCode) {
      case 400:
        throw const EmailInvalid();
      case 409:
        throw const EmailInUse();
      case 429:
        throw const EmailTooSoon();
    }
    _readDemoCode(r.body);
  }

  @override
  Future<String?> confirmLink(String code) async {
    final r = await client.request(
      'POST',
      '/patients/email/verify',
      body: {'code': code.trim()},
      ok: const {200, 400, 409},
    );
    if (r.statusCode == 409) throw const EmailInUse();
    if (r.statusCode != 200) return null;
    final email = (jsonDecode(r.body) as Map)['email'] as String;
    await _c.setAccountEmail(email);
    return email;
  }

  @override
  Future<void> unlink() async {
    await client.request('DELETE', '/patients/email');
    await _c.setAccountEmail(null);
  }

  @override
  Future<void> requestLogin(String email, {String? lang}) async {
    final r = await client.request(
      'POST',
      '/login/email',
      auth: false,
      body: {'email': email.trim(), 'lang': ?lang},
      ok: const {202, 400},
    );
    if (r.statusCode == 400) throw const EmailInvalid();
    _readDemoCode(r.body);
  }

  /// Kurtarma koduyla girişte olduğu gibi: bu telefonda açılmış (boş) hesap
  /// varsa önce silinir; takma kimlik, anahtar ve kurtarma kodu bu telefona
  /// geçer.
  @override
  Future<bool> login(String email, String code) async {
    final r = await client.request(
      'POST',
      '/login/email/verify',
      auth: false,
      body: {'email': email.trim(), 'code': code.trim()},
      ok: const {200, 404, 429},
    );
    if (r.statusCode != 200) return false;
    final json = jsonDecode(r.body) as Map;
    final id = json['patientId'] as String;
    if (_c.portalToken != null && _c.patientId != id) {
      try {
        await client.request(
          'DELETE',
          '/patients/${Uri.encodeComponent(_c.patientId)}',
          ok: const {200, 404},
          retryUnauthorized: false,
        );
      } on ConnectionUnavailable {
        // Boş hesabın silinememesi girişi durdurmaz.
      }
    }
    await _c.setPatientId(id);
    await _c.setPortalToken(json['token'] as String);
    await _c.setRecoveryCode(json['recoveryCode'] as String?);
    await _c.setAccountEmail(json['email'] as String?);
    await onLoggedIn?.call();
    return true;
  }
}

/// Portal yokken (web demosu, testler): kod her zaman [code].
class FakeEmailAccountService extends EmailAccountService {
  FakeEmailAccountService(
    this.credentials, {
    this.code = '123456',
    this.latency = const Duration(milliseconds: 400),
  });

  final PortalCredentials credentials;
  final String code;
  final Duration latency;
  String? _pending;

  /// Bu adresler "başka hesapta" sayılır (deneme için).
  static const takenEmails = {'dolu@example.com'};

  @override
  String get demoCode => code;

  Future<void> _wait() =>
      latency == Duration.zero ? Future.value() : Future.delayed(latency);

  @override
  Future<void> requestLink(String email, {String? lang}) async {
    await _wait();
    final e = email.trim().toLowerCase();
    if (!isValidEmail(e)) throw const EmailInvalid();
    if (takenEmails.contains(e)) throw const EmailInUse();
    _pending = e;
  }

  @override
  Future<String?> confirmLink(String code) async {
    await _wait();
    final e = _pending;
    if (e == null || code.trim() != this.code) return null;
    _pending = null;
    await credentials.setAccountEmail(e);
    return e;
  }

  @override
  Future<void> unlink() async {
    await _wait();
    await credentials.setAccountEmail(null);
  }

  @override
  Future<void> requestLogin(String email, {String? lang}) async {
    await _wait();
    if (!isValidEmail(email)) throw const EmailInvalid();
  }

  @override
  Future<bool> login(String email, String code) async {
    await _wait();
    if (code.trim() != this.code) return false;
    await credentials.setAccountEmail(email.trim().toLowerCase());
    return true;
  }
}
