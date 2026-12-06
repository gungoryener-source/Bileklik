/// Portalın gönderdiği e-postalar (şimdilik yalnızca e-posta teyidi).
///
/// Sunucu `RESEND_API_KEY` ve `PORTAL_MAIL_FROM` verilirse gerçek e-posta
/// gönderir (`bin/resend_mailer.dart`). Verilmezse [LogMailer] bağlantıyı
/// sunucu günlüğüne yazar; yönetici sayfası da teyit bekleyen hesabı
/// gösterir. Testler [MemoryMailer] kullanır.
library;

class Mail {
  const Mail({required this.to, required this.subject, required this.text});

  final String to;
  final String subject;
  final String text;
}

abstract interface class Mailer {
  /// Gönderildiyse true. Hata fırlatmaz; gönderilemezse false döner.
  Future<bool> send(Mail mail);
}

/// E-posta göndermez, iletiyi sunucu günlüğüne yazar (geliştirme ve test
/// portalı için).
class LogMailer implements Mailer {
  const LogMailer();

  @override
  Future<bool> send(Mail mail) async {
    // ignore: avoid_print
    print('[e-posta] ${mail.to} · ${mail.subject}\n${mail.text}');
    return true;
  }
}

/// Gönderilen iletileri bellekte tutar (testler).
class MemoryMailer implements Mailer {
  final sent = <Mail>[];

  @override
  Future<bool> send(Mail mail) async {
    sent.add(mail);
    return true;
  }
}

/// Geçici sabit e-posta kodu (`123456`): yalnızca gerçek e-posta
/// gönderilmiyorken ([LogMailer]) açık. `RESEND_API_KEY` +
/// `PORTAL_MAIL_FROM` verilince kendiliğinden kapanır.
/// `PORTAL_FIXED_EMAIL_CODE=off` ile elle kapatılır; altı haneli başka bir
/// değer verilirse o kullanılır.
///
/// Uyarı: açıkken e-posta adresini bilen herkes o hastanın hesabına
/// girebilir. Yalnızca deneme portalı için.
String? fixedEmailCode(Mailer mailer, Map<String, String> env) {
  if (mailer is! LogMailer) return null;
  final v = env['PORTAL_FIXED_EMAIL_CODE']?.trim();
  if (v == null || v.isEmpty) return '123456';
  if (RegExp(r'^\d{6}$').hasMatch(v)) return v;
  return null;
}

/// Hekim panelinin "Şifremi unuttum" kodu için geçici sabit değer
/// (`PORTAL_FIXED_RESET_CODE`, 6 hane). Varsayılan kapalı: hekim hesabı
/// hastaların sağlık verisini açtığı için e-posta kodundan farklı olarak
/// kendiliğinden açılmaz. Yalnızca gerçek e-posta gönderilmiyorken
/// ([LogMailer]) geçerli; Resend verilince kendiliğinden kapanır.
///
/// Uyarı: açıkken hekimin e-posta adresini bilen herkes şifresini
/// değiştirip panele girebilir. Yalnızca deneme portalı için.
String? fixedResetCode(Mailer mailer, Map<String, String> env) {
  if (mailer is! LogMailer) return null;
  final v = env['PORTAL_FIXED_RESET_CODE']?.trim() ?? '';
  return RegExp(r'^\d{6}$').hasMatch(v) ? v : null;
}
