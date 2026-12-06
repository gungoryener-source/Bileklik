import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart' as crypto;

import 'mailer.dart';

/// Hastanın uygulamadan e-postayla kaydı ve girişi için tek kullanımlık
/// kodlar.
///
/// Şifre yok: e-posta adresi teyit edilince hesaba bağlanır; başka bir
/// telefonda o adrese giden 6 haneli kodla hesaba girilir. Kodlar bellekte
/// tutulur (sunucu yeniden başlarsa yenisi istenir), 15 dakika geçerlidir,
/// 5 yanlış denemede düşer, aynı adrese 30 saniyede bir gönderilir.
class EmailCodes {
  EmailCodes({required this.now, required this.random, this.fixedCode});

  final DateTime Function() now;
  final Random random;

  /// Verilirse her kod budur (gerçek e-posta gönderilemeyen test portalı
  /// için geçici). Süre, deneme hakkı ve gönderim aralığı kuralları aynen
  /// geçerli; ama adresi bilen herkes hesaba girebilir.
  final String? fixedCode;

  static const validity = Duration(minutes: 15);
  static const resendAfter = Duration(seconds: 30);
  static const maxTries = 5;

  final _codes = <String, _Code>{};

  static bool validEmail(String e) =>
      e.length <= 254 && RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(e);

  static String normalize(String e) => e.trim().toLowerCase();

  static String _hash(String code) =>
      crypto.sha256.convert(utf8.encode(code)).toString();

  /// [key] için yeni kod üretir; son gönderimden bu yana [resendAfter]
  /// geçmediyse null (çok sık istek).
  String? issue(String key, {required String email, String? accountId}) {
    final t = now();
    final old = _codes[key];
    if (old != null && t.difference(old.sentAt) < resendAfter) return null;
    final code =
        fixedCode ?? List.generate(6, (_) => random.nextInt(10)).join();
    _codes[key] = _Code(
      hash: _hash(code),
      email: email,
      accountId: accountId,
      sentAt: t,
    );
    return code;
  }

  /// Kod doğruysa kaydı verir ve siler. Yanlışsa deneme sayılır; süresi
  /// dolduysa ya da deneme hakkı bittiyse kod düşer.
  ({String email, String? accountId})? check(String key, String code) {
    final c = _codes[key];
    if (c == null) return null;
    if (now().difference(c.sentAt) >= validity) {
      _codes.remove(key);
      return null;
    }
    if (_hash(code.trim()) != c.hash) {
      if (++c.tries >= maxTries) _codes.remove(key);
      return null;
    }
    _codes.remove(key);
    return (email: c.email, accountId: c.accountId);
  }

  void forget(String key) => _codes.remove(key);
}

class _Code {
  _Code({
    required this.hash,
    required this.email,
    required this.accountId,
    required this.sentAt,
  });

  final String hash;
  final String email;
  final String? accountId;
  final DateTime sentAt;
  int tries = 0;
}

/// Kod e-postasının metni; dil uygulamanın dilidir (tr, en, ar, de).
Mail emailCodeMail({
  required String to,
  required String code,
  required bool login,
  String? lang,
}) {
  final t = switch (lang) {
    'en' => (
      login ? 'Your Bileklik sign-in code' : 'Confirm your email for Bileklik',
      login
          ? 'Your code to sign in to your Bileklik account: $code'
          : 'Your code to confirm this email for your Bileklik account: $code',
      'The code is valid for 15 minutes. If you did not request it, ignore this email; nobody can use your account without the code.',
    ),
    'ar' => (
      login
          ? 'رمز تسجيل الدخول إلى Bileklik'
          : 'تأكيد بريدك الإلكتروني في Bileklik',
      login
          ? 'رمز تسجيل الدخول إلى حسابك في Bileklik: $code'
          : 'رمز تأكيد هذا البريد لحسابك في Bileklik: $code',
      'الرمز صالح لمدة 15 دقيقة. إذا لم تطلبه فتجاهل هذه الرسالة؛ لا يمكن لأحد استخدام حسابك دون الرمز.',
    ),
    'de' => (
      login ? 'Ihr Bileklik-Anmeldecode' : 'E-Mail für Bileklik bestätigen',
      login
          ? 'Ihr Code zur Anmeldung bei Ihrem Bileklik-Konto: $code'
          : 'Ihr Code zur Bestätigung dieser E-Mail für Ihr Bileklik-Konto: $code',
      'Der Code ist 15 Minuten gültig. Wenn Sie ihn nicht angefordert haben, ignorieren Sie diese E-Mail; ohne den Code kann niemand Ihr Konto nutzen.',
    ),
    _ => (
      login ? 'Bileklik giriş kodunuz' : 'Bileklik için e-postanızı doğrulayın',
      login
          ? 'Bileklik hesabınıza giriş kodunuz: $code'
          : 'Bu e-postayı Bileklik hesabınıza bağlamak için kodunuz: $code',
      'Kod 15 dakika geçerlidir. Bu isteği siz yapmadıysanız bu e-postayı yok sayın; kod olmadan kimse hesabınızı kullanamaz.',
    ),
  };
  return Mail(to: to, subject: t.$1, text: '${t.$2}\n\n${t.$3}');
}
