import 'dart:convert';
import 'dart:io';

import 'package:bileklik_portal/portal.dart';

/// Resend (https://resend.com) üzerinden e-posta gönderir. Anahtar yalnızca
/// sunucunun ortam değişkeninde (`RESEND_API_KEY`); gönderen adres
/// (`PORTAL_MAIL_FROM`) Resend'de doğrulanmış alan adından olmalıdır.
class ResendMailer implements Mailer {
  ResendMailer(this.apiKey, this.from);

  final String apiKey;
  final String from;

  @override
  Future<bool> send(Mail mail) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final req = await client.postUrl(
        Uri.parse('https://api.resend.com/emails'),
      );
      req.headers
        ..set(HttpHeaders.authorizationHeader, 'Bearer $apiKey')
        ..contentType = ContentType.json;
      req.write(
        jsonEncode({
          'from': from,
          'to': [mail.to],
          'subject': mail.subject,
          'text': mail.text,
        }),
      );
      final res = await req.close().timeout(const Duration(seconds: 15));
      await res.drain<void>();
      if (res.statusCode >= 300) {
        stderr.writeln('E-posta gönderilemedi: HTTP ${res.statusCode}');
        return false;
      }
      return true;
    } catch (e) {
      stderr.writeln('E-posta gönderilemedi: $e');
      return false;
    } finally {
      client.close();
    }
  }
}
