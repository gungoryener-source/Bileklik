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
