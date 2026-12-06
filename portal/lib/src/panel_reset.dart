part of 'panel.dart';

/// "Şifremi unuttum": hekim, araştırmacı ve aile hesabı şifresini e-postaya
/// giden 6 haneli kodla sıfırlar.
///
/// - Hesap varlığı sızdırılmaz: kayıtlı olsun olmasın her e-postaya aynı
///   sayfa ve aynı durum kodu döner.
/// - Kod [EmailCodes] kurallarıyla: 15 dakika geçerli, 5 yanlış denemede
///   düşer, aynı adrese 30 saniyede bir gönderilir. Ayrıca aynı adrese
///   saatte en çok [_PanelReset.maxRequestsPerHour] istek (e-posta
///   bombardımanına karşı).
/// - Şifre değişince hesabın açık oturumları kapanır, hatalı giriş sayacı
///   sıfırlanır ve hesaba "şifreniz değişti" e-postası gider.
/// - Portal e-posta gönderemiyorsa ([LogMailer]) kod sunucu günlüğüne düşer
///   ve yönetici sayfasında hesabın sayfasında görünür.
///   `PORTAL_FIXED_RESET_CODE` (6 hane) verilirse kod sabittir ve sayfada
///   gösterilir: yalnızca deneme portalı için, açıkken adresi bilen herkes
///   şifreyi değiştirebilir.
extension _PanelReset on PanelApi {
  static const maxRequestsPerHour = 5;

  static bool _canReset(Account a) =>
      a.role == Role.clinician ||
      a.role == Role.researcher ||
      a.role == Role.family;

  /// Kod e-postayla gitmiyor; kullanıcıya nereden alacağı söylenir.
  bool get _noRealMail => mailer is LogMailer;

  Response _forgotPage(
    Request r, {
    String email = '',
    String? error,
    int status = 200,
  }) {
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    final family = r.url.queryParameters['as'] == 'family';
    final q = r.url.queryParameters['email'];
    if (email.isEmpty && q != null && q.length <= 120) email = q;
    return _html(
      status,
      _resetShell(t, c['forgotTitle'], '''
<p class="muted">${PanelApi._h(c['forgotIntro'])}</p>
${error == null ? '' : '<p class="error" role="alert">${PanelApi._h(error)}</p>'}
<form method="post" action="/panel/forgot" class="card">
${family ? '<input type="hidden" name="as" value="family">' : ''}
<label>${PanelApi._h(c['email'])}<input type="email" name="email" value="${PanelApi._h(email)}" autocomplete="username" required maxlength="120" dir="ltr"></label>
<button type="submit" class="wide">${PanelApi._h(c['forgotSend'])}</button>
</form>
<p class="small"><a href="${family ? '/panel/family' : '/panel'}">${PanelApi._h(c['forgotBack'])}</a></p>
'''),
    );
  }

  /// İkinci adım: kod ve yeni şifre.
  Response _resetCodePage(
    Request r, {
    required String email,
    required bool family,
    String? error,
    int status = 200,
  }) {
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    final fixed = this.fixedResetCode;
    final hint = fixed != null
        ? c.f('forgotDemoHint', {'code': fixed})
        : _noRealMail
        ? c['forgotNoMailHint']
        : null;
    final again =
        '/panel/forgot?email=${Uri.encodeQueryComponent(email)}'
        '${family ? '&amp;as=family' : ''}';
    return _html(
      status,
      _resetShell(t, c['forgotSentTitle'], '''
<p class="muted">${PanelApi._h(c.f('forgotSent', {'email': email}))}</p>
${hint == null ? '' : '<p class="faint small">${PanelApi._h(hint)}</p>'}
${error == null ? '' : '<p class="error" role="alert">${PanelApi._h(error)}</p>'}
<form method="post" action="/panel/forgot/reset" class="card">
<input type="hidden" name="email" value="${PanelApi._h(email)}">
${family ? '<input type="hidden" name="as" value="family">' : ''}
<label>${PanelApi._h(c['forgotCode'])}<input name="code" inputmode="numeric" autocomplete="one-time-code" pattern="[0-9 ]{6,7}" maxlength="7" required dir="ltr" class="code-input"></label>
<label>${PanelApi._h(c['newPassword'])}<input type="password" name="password" required minlength="${PasswordHasher.minLength}" autocomplete="new-password"><span class="faint small">${PanelApi._h(c['passwordHint'])}</span></label>
<label>${PanelApi._h(c['password2'])}<input type="password" name="password2" required minlength="${PasswordHasher.minLength}" autocomplete="new-password"></label>
<button type="submit" class="wide">${PanelApi._h(c['forgotSave'])}</button>
</form>
<p class="small"><a href="$again">${PanelApi._h(c['forgotResend'])}</a></p>
<p class="small"><a href="${family ? '/panel/family' : '/panel'}">${PanelApi._h(c['forgotBack'])}</a></p>
'''),
    );
  }

  String _resetShell(PanelText t, String title, String body) =>
      PanelApi._document(t, title, '''
<main class="narrow solo">
<div class="row" style="justify-content:space-between;align-items:center"><a href="/panel" style="text-decoration:none">${PanelApi._brand()}</a>${PanelApi._languages(t)}</div>
<h1>${PanelApi._h(title)}</h1>
$body
</main>
''');

  /// `POST /panel/forgot`: kayıtlı ve uygun hesap varsa kod gönderir. Yanıt
  /// her durumda aynı.
  Future<Response> _forgot(Request r) async {
    final c = PanelApi._c(r);
    final form = await PanelApi._form(r);
    final email = EmailCodes.normalize(form['email']?.firstOrNull ?? '');
    final family = form['as']?.firstOrNull == 'family';
    if (email.length > 120 || !_PanelAccount._emailPattern.hasMatch(email)) {
      return _forgotPage(r, email: email, error: c['errEmail'], status: 400);
    }
    final now = _now();
    final recent = _resetRequests.putIfAbsent(email, () => [])
      ..removeWhere((t) => now.difference(t) >= const Duration(hours: 1));
    final account = store.accountByEmail(email);
    if (recent.length < maxRequestsPerHour) {
      recent.add(now);
      if (account != null && _canReset(account)) {
        final code = _resetCodes.issue(
          email,
          email: email,
          accountId: account.id,
        );
        if (code != null) {
          if (_noRealMail) {
            _resetShown[account.id] = (code, now.add(EmailCodes.validity));
          }
          await mailer.send(
            Mail(
              to: email,
              subject: c['resetMailSubject'],
              text: c.f('resetMailBody', {'name': account.name, 'code': code}),
            ),
          );
        }
      }
    }
    return _resetCodePage(r, email: email, family: family);
  }

  /// `POST /panel/forgot/reset`: kod doğruysa şifreyi değiştirir.
  Future<Response> _resetPassword(Request r) async {
    final c = PanelApi._c(r);
    final form = await PanelApi._form(r);
    final email = EmailCodes.normalize(form['email']?.firstOrNull ?? '');
    final family = form['as']?.firstOrNull == 'family';
    final password = form['password']?.firstOrNull ?? '';
    final code = (form['code']?.firstOrNull ?? '').replaceAll(' ', '');
    Response fail(String error) => _resetCodePage(
      r,
      email: email,
      family: family,
      error: error,
      status: 400,
    );
    if (email.isEmpty || email.length > 120) {
      return _forgotPage(r, error: c['errEmail'], status: 400);
    }
    // Şifre hataları kodun deneme hakkını harcamaz.
    if (password.length < PasswordHasher.minLength || password.length > 200) {
      return fail(c['errPassword']);
    }
    if (password != form['password2']?.firstOrNull) {
      return fail(c['errPasswordMatch']);
    }
    final hit = RegExp(r'^\d{6}$').hasMatch(code)
        ? _resetCodes.check(email, code)
        : null;
    final account = hit?.accountId == null
        ? null
        : store.account(hit!.accountId!);
    // Kod bu e-postaya verildikten sonra hesabın adresi değiştiyse geçmez.
    if (account == null || account.email != email || !_canReset(account)) {
      return fail(c['forgotBadCode']);
    }
    _resetShown.remove(account.id);
    store.setPassword(
      account.id,
      await passwords.hash(password, random: _random),
    );
    _loginFailures.remove(email);
    _sessions.removeWhere((_, s) => s.accountId == account.id);
    // Kod gerçekten e-postaya gittiyse adres de teyit edilmiş olur.
    if (!_noRealMail &&
        this.fixedResetCode == null &&
        !account.emailConfirmed) {
      store.updateAccount(account.copyWith(emailConfirmed: true));
    }
    await mailer.send(
      Mail(
        to: email,
        subject: c['resetDoneMailSubject'],
        text: c.f('resetDoneMailBody', {'name': account.name}),
      ),
    );
    final lang = PanelApi._t(r).lang;
    return Response(
      303,
      headers: {
        'location': '${family ? '/panel/family' : '/panel'}?reset=1&lang=$lang',
      },
    );
  }

  /// Yönetici sayfası için: e-posta gönderilemeyen portalda hesabın geçerli
  /// sıfırlama kodu.
  (String, DateTime)? _shownResetCode(String accountId) {
    final v = _resetShown[accountId];
    if (v == null) return null;
    if (!_now().isBefore(v.$2)) {
      _resetShown.remove(accountId);
      return null;
    }
    return v;
  }
}
