part of 'panel.dart';

/// Portal yönetimi (`/admin`): tüm hesaplar (hekim ve kurum, hasta, aile)
/// ve gruplar; doğrulama, düzenleme, askıya alma ve silme.
///
/// - Silme geri alınamaz; onay sayfası neyin silineceğini yazar ve onay
///   sözcüğü (SİL / DELETE / حذف / LÖSCHEN) ister. Erişim kayıtları kalır.
/// - Askıya alınan hesap panele ve API'ye giremez; verisi ve rızaları durur.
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

  /// Yönetici sayfası sekmeleri.
  static const _tabs = ['clinicians', 'patients', 'family', 'groups'];

  static String _tabOf(String? v) => _tabs.contains(v) ? v! : _tabs.first;

  /// Hesabın listede ve başlıklarda görünen adı. Hasta hesabı takma
  /// kimliklidir; adı tutulmaz, kimliğin sonu gösterilir.
  static String _label(ClinicText c, Account a) => a.role == Role.patient
      ? c.f('adminPatientLabel', {
          'id': a.id.length > 8 ? a.id.substring(a.id.length - 8) : a.id,
        })
      : a.name;

  static bool _matches(Account a, String q) {
    if (q.isEmpty) return true;
    final hay = [
      a.id,
      a.name,
      ?a.email,
      ?a.organization,
      ?a.specialty,
      ?a.licenseNo,
    ].join(' ').toLowerCase();
    return hay.contains(q.toLowerCase());
  }

  String _csrfField(_Session s) =>
      '<input type="hidden" name="csrf" value="${PanelApi._h(s.csrf)}">';

  /// Düğmeli küçük form (POST, CSRF ve dönülecek sekme).
  String _actionForm(
    _Session s,
    String action,
    String label, {
    String cls = '',
    String tab = '',
  }) =>
      '<form method="post" action="${PanelApi._h(action)}" class="inline">'
      '${_csrfField(s)}'
      '${tab.isEmpty ? '' : '<input type="hidden" name="tab" value="${PanelApi._h(tab)}">'}'
      '<button type="submit" class="small $cls">${PanelApi._h(label)}</button></form>';

  String _statusBadges(ClinicText c, Account a) => [
    if (a.suspended)
      '<span class="badge alert">${PanelApi._h(c['adminStatusSuspended'])}</span>'
    else
      '<span class="badge on">${PanelApi._h(c['adminStatusActive'])}</span>',
    if ((a.role == Role.clinician || a.role == Role.researcher) && !a.verified)
      '<span class="badge wait">${PanelApi._h(c['adminStatusUnverified'])}</span>',
  ].join(' ');

  Response _adminHome(Request r, {String? notice, String? tab}) {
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
    const h = PanelApi._h;
    final current = _tabOf(tab ?? r.url.queryParameters['tab']);
    final q = (r.url.queryParameters['q'] ?? '').trim();
    final accounts = store.accounts();
    final now = _now();
    List<Account> ofRoles(Set<Role> roles) => [
      for (final a in accounts)
        if (roles.contains(a.role) && _matches(a, q)) a,
    ]..sort((a, b) => _label(c, a).compareTo(_label(c, b)));
    final clinicians = ofRoles({Role.clinician, Role.researcher});
    final patients = ofRoles({Role.patient});
    final family = ofRoles({Role.family});
    final groups = [
      for (final g in store.groups())
        if (q.isEmpty || g.name.toLowerCase().contains(q.toLowerCase())) g,
    ]..sort((a, b) => a.name.compareTo(b.name));
    final counts = {
      'clinicians': clinicians.length,
      'patients': patients.length,
      'family': family.length,
      'groups': groups.length,
    };
    const tabKeys = {
      'clinicians': 'adminTabClinicians',
      'patients': 'adminTabPatients',
      'family': 'adminTabFamily',
      'groups': 'adminTabGroups',
    };
    String link(String tab) =>
        '/admin?tab=$tab${q.isEmpty ? '' : '&q=${Uri.encodeQueryComponent(q)}'}'
        '&lang=${t.lang}';
    final tabs = [
      for (final k in _tabs)
        k == current
            ? '<span aria-current="page">${h(c[tabKeys[k]!])} <span class="count">${counts[k]}</span></span>'
            : '<a href="${h(link(k))}">${h(c[tabKeys[k]!])} <span class="count">${counts[k]}</span></a>',
    ].join();
    int activeConsents(Iterable<Consent> list) =>
        list.where((x) => x.activeAt(now)).length;
    String manage(Account a) =>
        '<a class="button secondary small" href="/admin/accounts/${h(Uri.encodeComponent(a.id))}?lang=${t.lang}">${h(c['adminManage'])}</a>';
    String suspendForm(Account a) => _actionForm(
      s,
      '/admin/accounts/${Uri.encodeComponent(a.id)}/${a.suspended ? 'unsuspend' : 'suspend'}',
      c[a.suspended ? 'adminUnsuspend' : 'adminSuspend'],
      cls: 'secondary',
      tab: current,
    );
    String table(List<String> heads, List<String> rows) => rows.isEmpty
        ? '<p class="muted panel-body">${h(c['adminNone'])}</p>'
        : '<div class="table-wrap" tabindex="0"><table class="cards">'
              '<thead><tr>${[for (final x in heads) '<th>${h(x)}</th>'].join()}</tr></thead>'
              '<tbody>${rows.join()}</tbody></table></div>';
    String cell(String label, String html, {String cls = ''}) =>
        '<td data-l="${h(label)}"${cls.isEmpty ? '' : ' class="$cls"'}>$html</td>';
    String actions(String html) =>
        '<td class="c-wide"><div class="row actions-row">$html</div></td>';

    final String body;
    switch (current) {
      case 'clinicians':
        body = table(
          [
            c['adminColAccount'],
            c['licenseNo'],
            c['adminColEmail'],
            c['adminColStatus'],
            c['adminColAction'],
          ],
          [
            for (final a in clinicians)
              '<tr>'
                  '<td class="c-wide"><strong>${h(a.name)}</strong><br><span class="muted small">${h([a.role == Role.researcher ? c['typeResearcher'] : c['typeClinician'], ?a.specialty, ?a.organization].join(' · '))}</span></td>'
                  '${cell(c['licenseNo'], '<span dir="ltr">${h(a.licenseNo ?? '—')}</span>')}'
                  '${cell(c['adminColEmail'], a.email == null ? '—' : '<span dir="ltr">${h(a.email!)}</span><br>${a.emailConfirmed ? '<span class="badge on">${h(c['emailConfirmedBadge'])}</span>' : '<span class="badge wait">${h(c['emailNotConfirmed'])}</span>'}')}'
                  '${cell(c['adminColStatus'], _statusBadges(c, a))}'
                  '${actions('${_actionForm(s, '/admin/clinicians/${Uri.encodeComponent(a.id)}/${a.verified ? 'revoke' : 'verify'}', c[a.verified ? 'adminRevoke' : 'adminVerify'], cls: a.verified ? 'secondary' : '', tab: current)}${suspendForm(a)}${manage(a)}')}'
                  '</tr>',
          ],
        );
      case 'patients':
        body =
            '<p class="muted small panel-body">${h(c['adminPatientNote'])}</p>'
            '${table([c['adminColAccount'], c['adminColConsents'], c['adminColData'], c['adminColGroups'], c['adminColStatus'], c['adminColAction']], [for (final a in patients) '<tr>'
                  '<td class="c-wide"><strong>${h(_label(c, a))}</strong><br><span class="muted small" dir="ltr">${h(a.id)}</span></td>'
                  '${cell(c['adminColConsents'], '${activeConsents(store.consentsForPatient(a.id))}', cls: 'num')}'
                  '${cell(c['adminColData'], '${store.observations(a.id).length}', cls: 'num')}'
                  '${cell(c['adminColGroups'], '${store.membershipsOf(a.id).length}', cls: 'num')}'
                  '${cell(c['adminColStatus'], _statusBadges(c, a))}'
                  '${actions('${suspendForm(a)}${manage(a)}')}'
                  '</tr>'])}';
      case 'family':
        body = table(
          [
            c['adminColAccount'],
            c['adminColConsents'],
            c['adminColGroups'],
            c['adminColStatus'],
            c['adminColAction'],
          ],
          [
            for (final a in family)
              '<tr>'
                  '<td class="c-wide"><strong>${h(a.name)}</strong><br><span class="muted small" dir="ltr">${h(a.email ?? a.id)}</span></td>'
                  '${cell(c['adminColConsents'], '${activeConsents(store.consentsForActor(a.id))}', cls: 'num')}'
                  '${cell(c['adminColGroups'], '${store.membershipsOf(a.id).length}', cls: 'num')}'
                  '${cell(c['adminColStatus'], _statusBadges(c, a))}'
                  '${actions('${suspendForm(a)}${manage(a)}')}'
                  '</tr>',
          ],
        );
      default:
        body = table(
          [
            c['adminColGroup'],
            c['adminColOwner'],
            c['adminColMembers'],
            c['adminColAction'],
          ],
          [
            for (final g in groups)
              '<tr>'
                  '<td class="c-wide"><strong>${h(g.name)}</strong></td>'
                  '${cell(c['adminColOwner'], switch (store.account(g.ownerId)) {
                    final Account o => '<a href="/admin/accounts/${h(Uri.encodeComponent(o.id))}?lang=${t.lang}">${h(_label(c, o))}</a>',
                    null => '—',
                  })}'
                  '${cell(c['adminColMembers'], '${store.members(g.id).length}', cls: 'num')}'
                  '${actions('<a class="button secondary small" href="/admin/groups/${h(Uri.encodeComponent(g.id))}/delete?lang=${t.lang}">${h(c['adminDelete'])}</a>')}'
                  '</tr>',
          ],
        );
    }
    return _adminDocument(t, '''
<div class="page-head"><div class="titles"><h1>${h(c['adminTitle'])}</h1><p class="muted">${h(c['adminIntro'])}</p></div>
<div class="actions"><form method="post" action="/admin/logout">${_csrfField(s)}<button type="submit" class="secondary">${h(c['adminSignOut'])}</button></form></div></div>
${notice == null ? '' : '<p class="notice" role="status">${h(notice)}</p>'}
<section class="panel">
<form method="get" action="/admin" class="panel-body row admin-search" role="search"><input type="hidden" name="tab" value="${h(current)}"><input type="hidden" name="lang" value="${h(t.lang)}"><input type="search" name="q" value="${h(q)}" placeholder="${h(c['adminSearchHint'])}" aria-label="${h(c['adminSearch'])}"><button type="submit" class="secondary">${h(c['adminSearch'])}</button></form>
<nav class="tabs" aria-label="${h(c['adminTitle'])}">$tabs</nav>
$body
${current == 'clinicians' ? '<p class="muted small panel-body">${h(c['adminRevokeNote'])}</p>' : ''}
<p class="muted small panel-body">${h(c['adminSuspendNote'])}</p>
</section>
''');
  }

  /// POST işlemlerinin ortak denetimi: yönetici açık, oturum ve CSRF
  /// geçerli. Sorun varsa [Response], yoksa oturum ve form döner.
  Future<Object> _adminPost(Request r) async {
    if (adminToken == null) return Response.notFound('Not found');
    final s = _adminSession(r);
    if (s == null) return _adminLoginPage(r, status: 401);
    final form = await PanelApi._form(r);
    if (form['csrf']?.firstOrNull != s.csrf) {
      final t = PanelApi._t(r);
      return _adminDocument(
        t,
        '<p class="error">${PanelApi._h(t.formExpired)}</p>',
        status: 403,
      );
    }
    return (s, form);
  }

  Response _adminMissing(Request r) {
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    return _adminDocument(
      t,
      '<p class="error">${PanelApi._h(t.error)}</p>'
      '<p><a href="/admin">${PanelApi._h(c['adminBack'])}</a></p>',
      status: 404,
    );
  }

  /// GET sayfalarının ortak denetimi; sorun yoksa null.
  Response? _adminGate(Request r) {
    if (adminToken == null) return _adminHome(r);
    if (_adminSession(r) == null) return _adminLoginPage(r, status: 401);
    return null;
  }

  /// Hesabın silinmesinin neleri etkileyeceği (onay sayfasında yazılır).
  List<String> _deleteImpact(ClinicText c, Account a) {
    final now = _now();
    final owned = [
      for (final g in store.groups())
        if (g.ownerId == a.id) g,
    ];
    final memberships = store
        .membershipsOf(a.id)
        .where((m) => owned.every((g) => g.id != m.groupId))
        .length;
    int active(Iterable<Consent> list) =>
        list.where((x) => x.activeAt(now)).length;
    return [
      c['adminDeleteAccount'],
      if (a.role == Role.patient)
        c.f('adminDeletePatientData', {
          'count': store.observations(a.id).length,
          'consents': active(store.consentsForPatient(a.id)),
        })
      else
        c.f('adminDeleteConsentsActor', {
          'count': active(store.consentsForActor(a.id)),
        }),
      if (a.role == Role.clinician || a.role == Role.researcher)
        c.f('adminDeleteRecords', {'count': store.recordsOf(a.id).length}),
      if (owned.isNotEmpty || memberships > 0)
        c.f('adminDeleteGroups', {
          'count': owned.length,
          'members': memberships,
        }),
      c['adminDeleteAudit'],
    ];
  }

  /// E-posta gönderilemeyen portalda hesabın bekleyen "Şifremi unuttum"
  /// kodu; yönetici hekime güvenli bir yoldan iletir.
  String _adminResetCode(ClinicText c, String accountId) {
    final v = _shownResetCode(accountId);
    if (v == null) return '';
    final (code, until) = v;
    final u = until.toUtc();
    final hm =
        '${u.hour.toString().padLeft(2, '0')}:${u.minute.toString().padLeft(2, '0')}';
    return '<section class="panel"><div class="panel-head"><h2>'
        '${PanelApi._h(c['adminResetCode'])}</h2></div><div class="panel-body">'
        '<p class="reset-code" dir="ltr">${PanelApi._h(code)}</p>'
        '<p class="muted small">${PanelApi._h(c.f('adminResetCodeNote', {'time': hm}))}</p>'
        '</div></section>';
  }

  /// Hesap yönetimi: bilgiler, düzenleme, doğrulama, askıya alma ve silme
  /// bağlantısı.
  Response _adminAccount(Request r, String id, {String? error}) {
    final gate = _adminGate(r);
    if (gate != null) return gate;
    final s = _adminSession(r)!;
    final a = store.account(id);
    if (a == null) return _adminMissing(r);
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    const h = PanelApi._h;
    final enc = Uri.encodeComponent(a.id);
    final staff = a.role == Role.clinician || a.role == Role.researcher;
    String field(
      String name,
      String label,
      String? value, {
      bool required = false,
      String type = 'text',
      bool ltr = false,
    }) =>
        '<label>${h(label)}<input type="$type" name="$name" '
        'value="${h(value ?? '')}"${required ? ' required' : ''}'
        '${ltr ? ' dir="ltr"' : ''} maxlength="160"></label>';
    final edit = a.role == Role.patient
        ? '<p class="muted panel-body">${h(c['adminPatientNote'])}</p>'
        : '<form method="post" action="/admin/accounts/$enc/edit" class="panel-body">'
              '${_csrfField(s)}'
              '${field('name', c['fullName'], a.name, required: true)}'
              '${staff ? field('organization', c['organization'], a.organization) : ''}'
              '${staff ? field('specialty', c['specialty'], a.specialty) : ''}'
              '${staff ? field('license', c['licenseNo'], a.licenseNo, ltr: true) : ''}'
              '${a.email != null ? field('email', c['adminColEmail'], a.email, type: 'email', required: true, ltr: true) : ''}'
              '<p><button type="submit">${h(c['adminSave'])}</button></p>'
              '</form>';
    final roleLabel = switch (a.role) {
      Role.clinician => c['typeClinician'],
      Role.researcher => c['typeResearcher'],
      Role.patient => c['adminTabPatients'],
      Role.family => c['adminTabFamily'],
    };
    final backTab = switch (a.role) {
      Role.patient => 'patients',
      Role.family => 'family',
      _ => 'clinicians',
    };
    return _adminDocument(t, '''
<p><a href="/admin?tab=$backTab&amp;lang=${t.lang}">${h(c['adminBack'])}</a></p>
<div class="page-head"><div class="titles"><h1>${h(_label(c, a))}</h1><p class="muted">${h(roleLabel)} · <span dir="ltr">${h(a.id)}</span></p><p>${_statusBadges(c, a)}</p></div></div>
${error == null ? '' : '<p class="error" role="alert">${h(error)}</p>'}
<section class="panel"><div class="panel-head"><h2>${h(c['adminEditTitle'])}</h2></div>$edit</section>
<section class="panel"><div class="panel-body">
<div class="row actions-row">
${staff ? _actionForm(s, '/admin/clinicians/$enc/${a.verified ? 'revoke' : 'verify'}', c[a.verified ? 'adminRevoke' : 'adminVerify'], cls: a.verified ? 'secondary' : '', tab: backTab) : ''}
${_actionForm(s, '/admin/accounts/$enc/${a.suspended ? 'unsuspend' : 'suspend'}', c[a.suspended ? 'adminUnsuspend' : 'adminSuspend'], cls: 'secondary', tab: backTab)}
<a class="button small danger" href="/admin/accounts/$enc/delete?lang=${t.lang}">${h(c['adminDelete'])}</a>
</div>
<p class="muted small">${h(c['adminSuspendNote'])}</p>
</div></section>
${_adminResetCode(c, a.id)}
''');
  }

  Future<Response> _adminEdit(Request r, String id) async {
    final g = await _adminPost(r);
    if (g is Response) return g;
    final (_, form) = g as (_Session, Map<String, List<String>>);
    final a = store.account(id);
    if (a == null || a.role == Role.patient) return _adminMissing(r);
    final c = ClinicText.of(PanelApi._t(r).lang);
    String? v(String k) => form[k]?.firstOrNull?.trim();
    final name = v('name') ?? '';
    if (name.isEmpty) {
      return _adminAccount(r, id, error: c['adminNameRequired']);
    }
    String? email;
    if (a.email != null) {
      email = (v('email') ?? '').toLowerCase();
      final other = store.accountByEmail(email);
      if (!email.contains('@') || (other != null && other.id != a.id)) {
        return _adminAccount(r, id, error: c['adminEmailTaken']);
      }
    }
    final staff = a.role == Role.clinician || a.role == Role.researcher;
    final updated = a.copyWith(
      name: name,
      organization: staff ? v('organization') ?? '' : null,
      specialty: staff ? v('specialty') ?? '' : null,
      licenseNo: staff ? v('license') ?? '' : null,
      email: email,
      // Yönetici e-postayı değiştirdiyse yeni adres için teyit beklenmez.
      emailConfirmed: email != null && email != a.email ? true : null,
    );
    store.updateAccount(updated);
    return _adminHome(
      r,
      tab: staff ? 'clinicians' : 'family',
      notice: c.f('adminSavedNotice', {'name': updated.name}),
    );
  }

  Future<Response> _adminSuspend(Request r, String id, bool on) async {
    final g = await _adminPost(r);
    if (g is Response) return g;
    final (_, form) = g as (_Session, Map<String, List<String>>);
    final a = store.account(id);
    if (a == null) return _adminMissing(r);
    final c = ClinicText.of(PanelApi._t(r).lang);
    store.updateAccount(a.copyWith(suspended: on));
    // Açık panel oturumları hemen kapanır.
    if (on) _sessions.removeWhere((_, x) => x.accountId == id);
    return _adminHome(
      r,
      tab: form['tab']?.firstOrNull,
      notice: c.f(on ? 'adminSuspendedNotice' : 'adminUnsuspendedNotice', {
        'name': _label(c, a),
      }),
    );
  }

  /// Onay sözcüğü: büyük/küçük harf ve Türkçe İ/ı farkı gözetilmez.
  static String _fold(String v) => v
      .trim()
      .replaceAll('İ', 'i')
      .replaceAll('I', 'i')
      .replaceAll('ı', 'i')
      .toLowerCase();

  String _confirmPage(
    Request r, {
    required String title,
    required List<String> impact,
    required String action,
    required String back,
    String? error,
  }) {
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    const h = PanelApi._h;
    final s = _adminSession(r)!;
    final word = c['adminDeleteWord'];
    return '''
<p><a href="${h(back)}">${h(c['adminBack'])}</a></p>
<div class="page-head"><div class="titles"><h1>${h(title)}</h1></div></div>
${error == null ? '' : '<p class="error" role="alert">${h(error)}</p>'}
<section class="panel"><div class="panel-body">
<p><strong>${h(c['adminDeleteIntro'])}</strong></p>
<ul>${[for (final x in impact) '<li>${h(x)}</li>'].join()}</ul>
<form method="post" action="${h(action)}">${_csrfField(s)}
<label>${h(c.f('adminDeleteType', {'word': word}))}<input type="text" name="confirm" required autocomplete="off"></label>
<p><button type="submit" class="danger">${h(c['adminDeleteConfirm'])}</button></p>
</form>
</div></section>''';
  }

  Response _adminDeletePage(Request r, String id, {String? error}) {
    final gate = _adminGate(r);
    if (gate != null) return gate;
    final a = store.account(id);
    if (a == null) return _adminMissing(r);
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    final enc = Uri.encodeComponent(a.id);
    return _adminDocument(
      t,
      status: error == null ? 200 : 400,
      _confirmPage(
        r,
        title: c.f('adminDeleteTitle', {'name': _label(c, a)}),
        impact: _deleteImpact(c, a),
        action: '/admin/accounts/$enc/delete',
        back: '/admin/accounts/$enc?lang=${t.lang}',
        error: error,
      ),
    );
  }

  /// Hesabı siler. Hasta için unutulma hakkıyla aynı: ölçümler ve uyarılar
  /// silinir, verdiği rızalar sona erer. Hekim, kurum ve aile için onlara
  /// verilmiş rızalar sona erer; hekimin kayıtları ve davet kodları silinir.
  /// Sahibi olduğu gruplar silinir, diğer gruplardaki üyelikleri kalkar.
  /// Erişim kayıtları yasal saklama nedeniyle kalır.
  Future<Response> _adminDelete(Request r, String id) async {
    final g = await _adminPost(r);
    if (g is Response) return g;
    final (_, form) = g as (_Session, Map<String, List<String>>);
    final a = store.account(id);
    if (a == null) return _adminMissing(r);
    final c = ClinicText.of(PanelApi._t(r).lang);
    if (_fold(form['confirm']?.firstOrNull ?? '') !=
        _fold(c['adminDeleteWord'])) {
      return _adminDeletePage(r, id, error: c['adminDeleteWrong']);
    }
    final now = _now();
    for (final x in [
      ...store.consentsForPatient(id),
      ...store.consentsForActor(id),
    ]) {
      store.revokeConsent(x.id, now);
    }
    for (final grp in store.groups().where((x) => x.ownerId == id).toList()) {
      store.deleteGroup(grp.id);
    }
    for (final m in store.membershipsOf(id)) {
      store.removeMember(m.id);
    }
    var count = 0;
    if (a.role == Role.patient) {
      count = store.deleteObservations(id);
      store.deleteAlertsFor(id);
    }
    store.deleteAccount(id);
    _sessions.removeWhere((_, x) => x.accountId == id);
    if (a.role == Role.patient) {
      store.addAudit(
        AuditEntry(
          id: store.nextId('audit'),
          time: now,
          actorId: 'admin',
          patientId: id,
          action: AuditAction.delete,
          success: true,
          description: 'Yönetici hesabı sildi: $count ölçüm silindi',
        ),
      );
    }
    return _adminHome(
      r,
      tab: switch (a.role) {
        Role.patient => 'patients',
        Role.family => 'family',
        _ => 'clinicians',
      },
      notice: c.f('adminDeletedNotice', {'name': _label(c, a)}),
    );
  }

  Response _adminGroupDeletePage(Request r, String id, {String? error}) {
    final gate = _adminGate(r);
    if (gate != null) return gate;
    final grp = store.group(id);
    if (grp == null) return _adminMissing(r);
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    return _adminDocument(
      t,
      status: error == null ? 200 : 400,
      _confirmPage(
        r,
        title: c.f('adminDeleteGroupTitle', {'name': grp.name}),
        impact: [
          c.f('adminDeleteGroupBody', {'count': store.members(id).length}),
        ],
        action: '/admin/groups/${Uri.encodeComponent(id)}/delete',
        back: '/admin?tab=groups&lang=${t.lang}',
        error: error,
      ),
    );
  }

  Future<Response> _adminGroupDelete(Request r, String id) async {
    final g = await _adminPost(r);
    if (g is Response) return g;
    final (_, form) = g as (_Session, Map<String, List<String>>);
    final grp = store.group(id);
    if (grp == null) return _adminMissing(r);
    final c = ClinicText.of(PanelApi._t(r).lang);
    if (_fold(form['confirm']?.firstOrNull ?? '') !=
        _fold(c['adminDeleteWord'])) {
      return _adminGroupDeletePage(r, id, error: c['adminDeleteWrong']);
    }
    store.deleteGroup(id);
    return _adminHome(
      r,
      tab: 'groups',
      notice: c.f('adminGroupDeletedNotice', {'name': grp.name}),
    );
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
      tab: form['tab']?.firstOrNull,
      notice: c.f(verify ? 'adminVerifiedNotice' : 'adminRevokedNotice', {
        'name': a.name,
      }),
    );
  }
}
