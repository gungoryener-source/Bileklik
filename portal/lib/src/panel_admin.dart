part of 'panel.dart';

/// Portal yönetimi (`/admin`): kendi kaydolan hekim ve araştırma kurumu
/// hesaplarını doğrulama.
///
/// - Yalnızca sunucuya `PORTAL_ADMIN_TOKEN` verilince açılır; yoksa sayfa
///   bunu söyler (503), işlemler 404.
/// - Giriş anahtarla; oturum çerezi `Path=/admin`, 8 saat. 15 dakikada 5
///   hatalı denemeden sonra giriş geçici olarak kapanır.
/// - Doğrulanmamış hesap hasta daveti ve kod üretemez; doğrulama geri
///   alınınca da yenisini üretemez, var olan rızalar sürer.
extension _PanelAdmin on PanelApi {
  static const cookie = 'bk_admin';

  String _adminCookie(String value, {Duration? maxAge}) => [
    '$cookie=$value',
    'Path=/admin',
    'HttpOnly',
    'SameSite=Strict',
    if (secureCookie) 'Secure',
    'Max-Age=${(maxAge ?? PanelApi.sessionLength).inSeconds}',
  ].join('; ');

  _Session? _adminSession(Request r) {
    final id = PanelApi._cookies(r)[cookie];
    final s = id == null ? null : _adminSessions[id];
    if (s == null) return null;
    if (!_now().isBefore(s.expires)) {
      _adminSessions.remove(id);
      return null;
    }
    return s;
  }

  /// Sabit sürede karşılaştırma: anahtar uzunluğu dışında bir şey sızmaz.
  static bool _same(String a, String b) {
    final x = utf8.encode(a), y = utf8.encode(b);
    var diff = x.length ^ y.length;
    for (var i = 0; i < x.length && i < y.length; i++) {
      diff |= x[i] ^ y[i];
    }
    return diff == 0;
  }

  Response _adminDocument(PanelText t, String body, {int status = 200}) {
    final c = ClinicText.of(t.lang);
    return _html(
      status,
      PanelApi._document(t, c['adminTitle'], '''
<main class="admin">
<div class="row" style="justify-content:space-between;align-items:center"><span>${PanelApi._brand()}</span>${PanelApi._languages(t)}</div>
$body
</main>
'''),
    );
  }

  Response _adminLoginPage(Request r, {String? error, int status = 200}) {
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    return _adminDocument(t, status: status, '''
<div class="page-head"><div class="titles"><h1>${PanelApi._h(c['adminTitle'])}</h1><p class="muted">${PanelApi._h(c['adminLoginIntro'])}</p></div></div>
${error == null ? '' : '<p class="error" role="alert">${PanelApi._h(error)}</p>'}
<form method="post" action="/admin/login" class="panel"><div class="panel-body">
<label>${PanelApi._h(c['adminKey'])}<input type="password" name="token" required autocomplete="current-password" dir="ltr"></label>
<p><button type="submit">${PanelApi._h(c['adminSignIn'])}</button></p>
</div></form>
''');
  }

  Response _adminHome(Request r, {String? notice}) {
    if (adminToken == null) {
      // Kapalıyken API'nin "oturum anahtarı gerekli" JSON'u yerine ne
      // yapılacağını söyleyen sayfa. 404 dönerse Cascade isteği API'ye
      // geçirir; bu yüzden 503.
      final t = PanelApi._t(r);
      final c = ClinicText.of(t.lang);
      return _adminDocument(t, status: 503, '''
<div class="page-head"><div class="titles"><h1>${PanelApi._h(c['adminOffTitle'])}</h1><p class="muted">${PanelApi._h(c['adminOffBody'])}</p></div></div>
''');
    }
    final s = _adminSession(r);
    if (s == null) return _adminLoginPage(r, status: 401);
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    final all = store.clinicians().where((a) => a.email != null).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
    final pending = [
      for (final a in all)
        if (!a.verified) a,
    ];
    final verified = [
      for (final a in all)
        if (a.verified) a,
    ];
    String badge(bool on, String yes, String no) => on
        ? '<span class="badge on">${PanelApi._h(yes)}</span>'
        : '<span class="badge wait">${PanelApi._h(no)}</span>';
    String rows(List<Account> list, bool verify) => list.isEmpty
        ? '<p class="muted panel-body">${PanelApi._h(c['adminNone'])}</p>'
        : '''
<div class="table-wrap" tabindex="0"><table class="cards">
<thead><tr><th>${PanelApi._h(c['adminColAccount'])}</th><th>${PanelApi._h(c['licenseNo'])}</th><th>${PanelApi._h(c['adminColEmail'])}</th><th>${PanelApi._h(c['adminColAction'])}</th></tr></thead>
<tbody>
${[
            for (final a in list) '''
<tr>
<td class="c-wide"><strong>${PanelApi._h(a.name)}</strong><br><span class="muted small">${PanelApi._h([a.role == Role.researcher ? c['typeResearcher'] : c['typeClinician'], ?a.specialty, ?a.organization].join(' · '))}</span></td>
<td data-l="${PanelApi._h(c['licenseNo'])}" dir="ltr">${PanelApi._h(a.licenseNo ?? '—')}</td>
<td data-l="${PanelApi._h(c['adminColEmail'])}"><span dir="ltr">${PanelApi._h(a.email!)}</span><br>${badge(a.emailConfirmed, c['emailConfirmedBadge'], c['emailNotConfirmed'])}</td>
<td class="c-wide"><form method="post" action="/admin/clinicians/${PanelApi._h(Uri.encodeComponent(a.id))}/${verify ? 'verify' : 'revoke'}"><input type="hidden" name="csrf" value="${PanelApi._h(s.csrf)}"><button type="submit" class="${verify ? '' : 'secondary '}small">${PanelApi._h(verify ? c['adminVerify'] : c['adminRevoke'])}</button></form></td>
</tr>''',
          ].join()}
</tbody></table></div>''';
    return _adminDocument(t, '''
<div class="page-head"><div class="titles"><h1>${PanelApi._h(c['adminTitle'])}</h1><p class="muted">${PanelApi._h(c['adminIntro'])}</p></div>
<div class="actions"><form method="post" action="/admin/logout"><input type="hidden" name="csrf" value="${PanelApi._h(s.csrf)}"><button type="submit" class="secondary">${PanelApi._h(c['adminSignOut'])}</button></form></div></div>
${notice == null ? '' : '<p class="notice" role="status">${PanelApi._h(notice)}</p>'}
<section class="panel"><div class="panel-head"><h2>${PanelApi._h(c['adminPending'])} <span class="count">${pending.length}</span></h2></div>${rows(pending, true)}</section>
<section class="panel"><div class="panel-head"><h2>${PanelApi._h(c['adminVerified'])} <span class="count">${verified.length}</span></h2></div>${rows(verified, false)}<p class="muted small panel-body">${PanelApi._h(c['adminRevokeNote'])}</p></section>
''');
  }

  Future<Response> _adminLogin(Request r) async {
    final token = adminToken;
    if (token == null) return Response.notFound('Not found');
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    const key = '\u0000admin';
    if (_throttled(key)) {
      return _adminLoginPage(r, error: c['tooManyAttempts'], status: 429);
    }
    final form = await PanelApi._form(r);
    if (!_same(form['token']?.firstOrNull?.trim() ?? '', token)) {
      _loginFailures.putIfAbsent(key, () => []).add(_now());
      return _adminLoginPage(r, error: c['adminBadKey'], status: 401);
    }
    final id = _randomHex(32);
    _adminSessions[id] = _Session(
      'admin',
      _randomHex(16),
      _now().add(PanelApi.sessionLength),
    );
    return Response(
      303,
      headers: {'location': '/admin', 'set-cookie': _adminCookie(id)},
    );
  }

  Future<Response> _adminLogout(Request r) async {
    if (adminToken == null) return Response.notFound('Not found');
    final s = _adminSession(r);
    final form = await PanelApi._form(r);
    if (s != null && form['csrf']?.firstOrNull == s.csrf) {
      _adminSessions.removeWhere((_, v) => identical(v, s));
    }
    return Response(
      303,
      headers: {
        'location': '/admin',
        'set-cookie': _adminCookie('', maxAge: Duration.zero),
      },
    );
  }

  /// Hesabı doğrular ([verify] true) ya da doğrulamayı geri alır.
  Future<Response> _adminSetVerified(Request r, String id, bool verify) async {
    if (adminToken == null) return Response.notFound('Not found');
    final s = _adminSession(r);
    if (s == null) return _adminLoginPage(r, status: 401);
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    final form = await PanelApi._form(r);
    if (form['csrf']?.firstOrNull != s.csrf) {
      return _adminDocument(
        t,
        '<p class="error">${PanelApi._h(t.formExpired)}</p>',
        status: 403,
      );
    }
    final a = store.account(id);
    if (a == null || (a.role != Role.clinician && a.role != Role.researcher)) {
      return _adminDocument(
        t,
        '<p class="error">${PanelApi._h(t.error)}</p>',
        status: 404,
      );
    }
    store.updateAccount(a.copyWith(verified: verify));
    return _adminHome(
      r,
      notice: c.f(verify ? 'adminVerifiedNotice' : 'adminRevokedNotice', {
        'name': a.name,
      }),
    );
  }
}
