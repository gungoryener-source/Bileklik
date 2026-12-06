part of 'panel.dart';

/// Aile üyesi için tarayıcı girişi (`/panel/family`).
///
/// - Kayıt `/panel/family/register`: ad, e-posta, şifre; [Role.family]
///   hesabı açılır ve `/admin` "Aile" sekmesinde görünür. Giriş hekimlerle
///   aynı oturum düzeniyle (`/panel/login`, `as=family`).
/// - Aile hesabı telefondaki gruba aynı kodla katılır ([GroupJoin]): grup
///   kodu ya da sahibin verdiği kişiye özel kod. Katılan hiçbir şey
///   paylaşmaz.
/// - Görünüm salt okunurdur: her üyenin yalnızca o grupla paylaştığı
///   türlerin son değerleri ve üye izin verdiyse son 24 saatin acil
///   uyarıları ([AlertEngine.detect], hekim uyarılarıyla aynı kurallar).
///   Her gösterim erişim kaydına (AuditEvent) geçer.
/// - Aile oturumu hekim sayfalarını açamaz; hekim oturumu aile sayfasını
///   açamaz ([PanelApi.handler] yönlendirir).
extension _PanelFamily on PanelApi {
  static String _h(String s) => PanelApi._h(s);

  /// Görünümde değerlerin bakıldığı geçmiş.
  static const dataWindow = Duration(days: 7);

  /// Acil uyarıların bakıldığı geçmiş (telefondaki grup ekranıyla aynı).
  static const alertWindow = Duration(hours: 24);

  /// Hatalı kod sınırı; telefondaki katılmayla aynı (`PortalApi`).
  static const joinFailuresPerMinute = 10;

  static FamilyText _f(Request r) => FamilyText.of(PanelApi._t(r).lang);

  Response _familyLoginPage(
    Request r, {
    String? error,
    String email = '',
    int status = 200,
  }) {
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    final f = FamilyText.of(t.lang);
    final m = MonitorText.of(t.lang);
    final reset = error == null && r.url.queryParameters['reset'] == '1';
    final forgot =
        '/panel/forgot?as=family'
        '${email.isEmpty ? '' : '&amp;email=${Uri.encodeQueryComponent(email)}'}';
    return _html(
      status,
      PanelApi._document(t, f['loginTitle'], """
<div class="auth family-auth">
<section class="auth-hero">
${PanelApi._brand(large: true, sub: f['brandSub'])}
<h1>${_h(f['loginHeadline'])}</h1>
<p>${_h(f['loginTagline'])}</p>
<ul>
<li>${_h(f['loginPoint1'])}</li>
<li>${_h(f['loginPoint2'])}</li>
<li>${_h(f['loginPoint3'])}</li>
</ul>
</section>
<main class="narrow">
<div>${PanelApi._languages(t)}</div>
<h2>${_h(f['loginTitle'])}</h2>
<p class="muted small" style="margin-top:0">${_h(f['loginSub'])}</p>
${reset ? '<p class="notice" role="status">${_h(c['forgotDone'])}</p>' : ''}
${error == null ? '' : '<p class="error" role="alert">${_h(error)}</p>'}
<form method="post" action="/panel/login" class="card">
<input type="hidden" name="as" value="family">
<label>${_h(c['email'])}<input type="email" name="email" value="${_h(email)}" autocomplete="username" required maxlength="120" dir="ltr"></label>
<label>${_h(c['password'])}<input type="password" name="password" autocomplete="current-password" required></label>
<p class="forgot small"><a href="$forgot">${_h(c['forgotLink'])}</a></p>
<button type="submit" class="wide">${_h(f['signIn'])}</button>
</form>
<p class="small">${_h(f['noAccount'])} <a href="/panel/family/register">${_h(f['register'])}</a></p>
<p class="small"><a href="/panel">${_h(f['clinicianLogin'])}</a></p>
<p class="faint tiny" style="margin-top:24px"><a href="/gizlilik" style="color:inherit">${_h(m['privacy'])}</a></p>
</main>
</div>
"""),
    );
  }

  Response _familyRegisterPage(
    Request r, {
    Map<String, List<String>> form = const {},
    String? error,
    int status = 200,
  }) {
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    final f = FamilyText.of(t.lang);
    String v(String k) => _h(form[k]?.firstOrNull ?? '');
    return _html(
      status,
      PanelApi._document(t, f['registerTitle'], '''
<main class="narrow solo">
<div class="row" style="justify-content:space-between;align-items:center"><a href="/panel/family" style="text-decoration:none">${PanelApi._brand(sub: f['brandSub'])}</a>${PanelApi._languages(t)}</div>
<h1>${_h(f['registerTitle'])}</h1>
<p class="muted">${_h(f['registerIntro'])}</p>
${error == null ? '' : '<p class="error" role="alert">${_h(error)}</p>'}
<form method="post" action="/panel/family/register" class="card">
<label>${_h(f['name'])}<input name="name" value="${v('name')}" required maxlength="40" autocomplete="given-name"><span class="muted small">${_h(f['nameHint'])}</span></label>
<label>${_h(c['email'])}<input type="email" name="email" value="${v('email')}" required maxlength="120" autocomplete="username" dir="ltr"></label>
<label>${_h(c['password'])}<input type="password" name="password" required minlength="${PasswordHasher.minLength}" autocomplete="new-password"><span class="muted small">${_h(c['passwordHint'])}</span></label>
<label>${_h(c['password2'])}<input type="password" name="password2" required minlength="${PasswordHasher.minLength}" autocomplete="new-password"></label>
<label class="check"><input type="checkbox" name="terms" value="1" required> ${_h(f['terms'])} <a href="/gizlilik">↗</a></label>
<p><button type="submit">${_h(f['create'])}</button></p>
</form>
<p><a href="/panel/family">${_h(f['haveAccount'])}</a></p>
</main>
'''),
    );
  }

  Future<Response> _familyRegister(Request r) async {
    final c = PanelApi._c(r);
    final f = _f(r);
    final form = await PanelApi._form(r);
    final name = (form['name']?.firstOrNull ?? '').trim();
    final email = (form['email']?.firstOrNull ?? '').trim().toLowerCase();
    final password = form['password']?.firstOrNull ?? '';
    final error = name.isEmpty || name.length > 40
        ? f['errName']
        : !_PanelAccount._emailPattern.hasMatch(email) || email.length > 120
        ? c['errEmail']
        : password.length < PasswordHasher.minLength || password.length > 200
        ? c['errPassword']
        : password != form['password2']?.firstOrNull
        ? c['errPasswordMatch']
        : form['terms']?.firstOrNull != '1'
        ? c['errTerms']
        : store.accountByEmail(email) != null
        ? c['errEmailTaken']
        : null;
    if (error != null) {
      return _familyRegisterPage(r, form: form, error: error, status: 400);
    }
    final account = Account(
      id: store.nextId('fam'),
      role: Role.family,
      name: name,
      email: email,
      emailConfirmed: false,
    );
    // API anahtarı kullanılmaz; rastgele ve kimseye verilmeyen bir anahtar.
    store.addAccount(account, _randomHex(32));
    store.setPassword(
      account.id,
      await passwords.hash(password, random: _random),
    );
    await _sendConfirm(r, account);
    return Response(
      303,
      headers: {
        'location': '/panel/family',
        'set-cookie': _startSession(account),
      },
    );
  }

  /// `GET /panel/family`: girişsizse aile girişi, aile hesabıyla görünüm.
  Response _familyHome(
    Request r, {
    String? notice,
    String? error,
    String code = '',
    int status = 200,
  }) {
    final auth = _auth(r);
    if (auth == null) return _familyLoginPage(r);
    final (s, me) = auth;
    final t = PanelApi._t(r);
    final c = ClinicText.of(t.lang);
    final f = FamilyText.of(t.lang);
    final now = _now();
    final groups = [
      for (final m in store.membershipsOf(me.id)) ?store.group(m.groupId),
    ]..sort((a, b) => a.created.compareTo(b.created));

    final sections = StringBuffer();
    for (final g in groups) {
      sections.write(_familyGroup(t, c, f, s, me, g, now));
    }
    final joinCard =
        '''
<section class="panel" aria-labelledby="join-h">
<div class="panel-head"><h2 id="join-h">${_PanelUi.icon('plus', size: 18)} ${_h(f['joinTitle'])}</h2><p class="hint">${_h(f['joinIntro'])}</p></div>
<form method="post" action="/panel/family/join" class="panel-body row">
<input type="hidden" name="csrf" value="${_h(s.csrf)}">
<label>${_h(f['code'])}<input name="code" value="${_h(code)}" required maxlength="16" autocomplete="off" autocapitalize="characters" spellcheck="false" dir="ltr" class="code-input"></label>
<button type="submit">${_h(f['join'])}</button>
</form>
</section>''';
    final body =
        '''
<header class="fam-top">
<a href="/panel/family" style="text-decoration:none">${PanelApi._brand(sub: f['brandSub'])}</a>
<div class="fam-tools">
<details class="pop"><summary title="${_h(MonitorText.of(t.lang)['language'])}">${_PanelUi.icon('globe', size: 16)} ${_h(PortalLocale.names[t.lang] ?? t.lang)}</summary><div class="pop-body">${PanelApi._languages(t)}</div></details>
<span class="fam-who"><span class="avatar" aria-hidden="true">${_h(PanelApi._initials(me.name))}</span><strong>${_h(me.name)}</strong></span>
<form method="post" action="/panel/logout"><input type="hidden" name="csrf" value="${_h(s.csrf)}"><button class="secondary small" type="submit">${_h(t.signOut)}</button></form>
</div>
</header>
<div class="page-head"><div class="titles"><div class="eyebrow">${_h(f['readOnly'])}</div><h1>${_h(f['homeTitle'])}</h1><p class="sub">${_h(f['homeIntro'])}</p></div></div>
${me.emailConfirmed || me.email == null ? '' : '<p class="warn" role="status">${_h(c.f('emailUnconfirmed', {'email': me.email!}))}</p>'}
${notice == null ? '' : '<p class="notice" role="status">${_h(notice)}</p>'}
${error == null ? '' : '<p class="error" role="alert">${_h(error)}</p>'}
${groups.isEmpty ? '<section class="panel">${_PanelUi.empty('patients', f['noGroupsTitle'], f['noGroupsBody'])}</section>' : sections}
$joinCard
<p class="faint small fam-foot">${_h(f['disclaimer'])} · <a href="/gizlilik" style="color:inherit">${_h(MonitorText.of(t.lang)['privacy'])}</a></p>
''';
    return _html(
      status,
      PanelApi._document(
        t,
        f['homeTitle'],
        '<main class="family">$body</main>',
      ),
    );
  }

  /// Bir grubun bölümü: başlık, ayrılma ve diğer üyelerin kartları.
  String _familyGroup(
    PanelText t,
    ClinicText c,
    FamilyText f,
    _Session s,
    Account me,
    CareGroupRecord g,
    DateTime now,
  ) {
    final members =
        [
          for (final m in store.members(g.id))
            if (!m.pending && m.accountId != me.id) m,
        ]..sort((a, b) {
          if (a.accountId == g.ownerId) return -1;
          if (b.accountId == g.ownerId) return 1;
          return (a.joined ?? g.created).compareTo(b.joined ?? g.created);
        });
    final cards = [
      for (final m in members) _familyMember(t, c, f, me, g, m, now),
    ].join();
    final gid = _h(Uri.encodeComponent(g.id));
    return '''
<section class="panel fam-group" aria-labelledby="g-$gid">
<div class="panel-head"><h2 id="g-$gid">${_h(g.name)}</h2><span class="tag">${_h(f.f('memberCount', {'n': members.length + 1}))}</span>
<details class="modal">
<summary class="button secondary small" role="button">${_h(f['leave'])}</summary>
<div class="dialog" role="dialog" aria-modal="true" aria-labelledby="lv-$gid">
<button type="button" class="dlg-x" data-close aria-label="${_h(f['cancel'])}">${_PanelUi.icon('x', size: 18)}</button>
<h2 id="lv-$gid">${_h(f.f('leaveTitle', {'group': g.name}))}</h2>
<p class="muted">${_h(f['leaveBody'])}</p>
<form method="post" action="/panel/family/groups/$gid/leave">
<input type="hidden" name="csrf" value="${_h(s.csrf)}">
<div class="actions-row"><button type="submit" class="danger">${_h(f['leave'])}</button><button type="button" class="secondary" data-close>${_h(f['cancel'])}</button></div>
</form>
</div>
</details>
</div>
${members.isEmpty ? _PanelUi.empty('patients', f['noOtherMembers'], f['noGroupsBody']).replaceFirst('<p>${_h(f['noGroupsBody'])}</p>', '') : '<div class="fam-members">$cards</div>'}
</section>''';
  }

  /// Üye kartı: paylaşılan türler, acil uyarılar ve son değerler. Yalnızca
  /// üyenin bu grupla paylaştığı türlerin kodları okunur.
  String _familyMember(
    PanelText t,
    ClinicText c,
    FamilyText f,
    Account me,
    CareGroupRecord g,
    GroupMember m,
    DateTime now,
  ) {
    final mt = MonitorText.of(t.lang);
    final patientId = m.accountId!;
    final name = m.name.isEmpty ? f['unnamed'] : m.name;
    final owner = m.accountId == g.ownerId;
    final scopes = [
      for (final sc in ShareScope.values)
        if (m.scopes.contains(sc)) sc,
    ];
    final head =
        '<div class="fam-head"><span class="avatar${m.name.isEmpty ? ' anon' : ''}" aria-hidden="true">${_h(m.name.isEmpty ? '?' : PanelApi._initials(m.name))}</span>'
        '<div class="fam-name"><strong>${_h(name)}</strong>'
        '<span class="muted small">${owner ? '${_h(f['owner'])} · ' : ''}${scopes.isEmpty ? '' : '${_h(f['sharedTypes'])}: ${_h(PanelApi._scopes(t, scopes))}'}</span></div>'
        '${scopes.isEmpty
            ? ''
            : m.alerts
            ? '<span class="badge on">${_h(f['alertsOn'])}</span>'
            : '<span class="badge">${_h(f['alertsOff'])}</span>'}</div>';
    if (scopes.isEmpty) {
      return '<article class="fam-member">$head<p class="muted small fam-none">${_h(f['noShares'])}</p></article>';
    }
    final codes = {for (final sc in scopes) ...sc.codes};

    // Acil uyarılar: yalnızca üye izin verdiyse.
    final alerts = StringBuffer();
    var episodes = const <AlertEpisode>[];
    if (m.alerts) {
      episodes = [..._engine.detect(patientId, codes, now, since: alertWindow)]
        ..sort((a, b) => b.end.compareTo(a.end));
      if (episodes.isEmpty) {
        alerts.write(
          '<p class="fam-ok small">${_PanelUi.icon('check', size: 16)} ${_h(f['alertsNone'])}</p>',
        );
      } else {
        final rows = [
          for (final e in episodes)
            '<li class="c-${e.kind.severity == AlertSeverity.critical ? 'critical' : 'attention'}"><span>'
                '<span class="what">${_h(c['alert_${e.kind.name}'])}</span>'
                '<span class="why">${_h(_episodeValue(t, c, e))} · ${_h(_episodeWhen(t, e))}</span></span>'
                '<span class="badge ${e.kind.severity == AlertSeverity.critical ? 'alert' : 'wait'}">${_h(c[e.kind.severity == AlertSeverity.critical ? 'severityCritical' : 'severityWarning'])}</span></li>',
        ].join();
        alerts.write(
          '<div class="fam-alerts" role="group" aria-label="${_h(f['alertsTitle'])}"><h3>${_PanelUi.icon('alerts', size: 16)} ${_h(f['alertsTitle'])}</h3><ul class="signals">$rows</ul></div>',
        );
      }
    }

    // Son değerler (son 7 gün).
    final items = store.observations(
      patientId,
      codes: codes,
      from: now.subtract(dataWindow),
      to: now.add(const Duration(minutes: 1)),
    );
    final summary = MonitorBoard.summarize(items, now);
    final cards = StringBuffer();
    for (final v in Vital.values) {
      final x = summary[v];
      if (x == null) continue;
      final (num, unit) = _PanelUi.vitalParts(t, c, mt, v, x.latest, x.latest2);
      final fl = flagOf(v, x.latest, x.latest2);
      cards.write(
        '<div class="vital m-${v.name}">'
        '<span class="vh"><span class="dot"></span><span class="lbl">${_h(_PanelUi.vitalLabel(t, v))}</span>'
        '${fl == 0 ? '' : '<span class="status ${fl == 2 ? 'st-critical' : 'st-attention'}">${_h(mt[fl == 2 ? 'flagCrit' : 'flagOut'])}</span>'}</span>'
        '<span class="vv">${_h(num)}${unit.isEmpty ? '' : '<small>${_h(unit)}</small>'}</span>'
        '<span class="vf"><span>${_PanelUi.ago(mt, t, x.latestAt, now)}</span>${_PanelUi.spark(x.daily, label: mt.f('sparkAria', {'metric': _PanelUi.vitalLabel(t, v)}))}</span>'
        '</div>',
      );
    }
    // Kartı olmayan türler (EKG, vücut ölçüleri gibi) adıyla yazılır.
    final carded = {
      for (final v in summary.keys)
        for (final sc in scopes)
          if (sc.codes.contains(v.code)) sc,
    };
    final rest = [
      for (final sc in scopes)
        if (!carded.contains(sc) && items.any((o) => sc.codes.contains(o.code)))
          sc,
    ];

    _audit(
      me.id,
      patientId,
      true,
      'Aile web görünümü: ${g.id} (${scopes.map((s) => s.name).join(', ')})'
      '${episodes.isEmpty ? '' : ', acil uyarı ${episodes.length}'}',
    );
    return '''
<article class="fam-member${episodes.any((e) => e.kind.severity == AlertSeverity.critical) ? ' alert-edge' : ''}">
$head
$alerts
${cards.isEmpty && rest.isEmpty ? '<p class="muted small fam-none">${_h(f['noData'])}</p>' : '<div class="vitals">$cards</div>'}
${rest.isEmpty ? '' : '<p class="muted small">${_h(f.f('otherShared', {'list': PanelApi._scopes(t, rest)}))}</p>'}
</article>''';
  }

  String _episodeValue(PanelText t, ClinicText c, AlertEpisode e) {
    String n(double v) => v.round().toString();
    return switch (e.kind) {
      AlertKind.spo2Low => c.f('alertValueSpo2', {'v': n(e.value)}),
      AlertKind.heartRateHigh => c.f('alertValueHrMax', {'v': n(e.value)}),
      AlertKind.heartRateLow => c.f('alertValueHrMin', {'v': n(e.value)}),
      AlertKind.bloodPressureCrisis => c.f('alertValueBp', {
        's': n(e.value),
        'd': n(e.value2 ?? 0),
      }),
      AlertKind.fever => c.f('alertValueTemp', {
        'v': t.number((e.value * 10).round() / 10),
      }),
      AlertKind.noData => c.f('alertValueNoData', {
        't': PanelApi._dateTime(t, e.start),
      }),
    };
  }

  String _episodeWhen(PanelText t, AlertEpisode e) {
    final start = PanelApi._dateTime(t, e.start);
    if (!e.end.isAfter(e.start)) return start;
    final end = e.end.toLocal();
    return '$start – ${PanelApi._two(end.hour)}:${PanelApi._two(end.minute)}';
  }

  /// Hatalı kod denemeleri: hesap başına dakikada [joinFailuresPerMinute].
  bool _joinThrottled(String accountId) {
    final now = _now();
    final list = _familyJoinFailures[accountId];
    if (list == null) return false;
    list.removeWhere((x) => now.difference(x) >= const Duration(minutes: 1));
    return list.length >= _PanelFamily.joinFailuresPerMinute;
  }

  Future<Response> _familyJoin(Request r) async {
    final auth = _auth(r);
    if (auth == null) return _familyLoginPage(r, status: 401);
    final (s, me) = auth;
    final f = _f(r);
    final form = await PanelApi._form(r);
    if (form['csrf']?.firstOrNull != s.csrf) {
      return _familyHome(r, error: PanelApi._t(r).formExpired, status: 403);
    }
    final code = (form['code']?.firstOrNull ?? '').trim();
    if (_joinThrottled(me.id)) {
      return _familyHome(r, error: f['throttled'], code: code, status: 429);
    }
    final before = {for (final m in store.membershipsOf(me.id)) m.groupId};
    final g = GroupJoin.join(
      store,
      accountId: me.id,
      code: code,
      displayName: me.name,
      now: _now(),
    );
    // 404 olursa Cascade isteği API'ye geçirir; hatalı kod 400 döner.
    if (g == null) {
      _familyJoinFailures.putIfAbsent(me.id, () => []).add(_now());
      return _familyHome(r, error: f['badCode'], code: code, status: 400);
    }
    _familyJoinFailures.remove(me.id);
    return _familyHome(
      r,
      notice: f.f(before.contains(g.id) ? 'alreadyMember' : 'joined', {
        'group': g.name,
      }),
    );
  }

  Future<Response> _familyLeave(Request r, String id) async {
    final auth = _auth(r);
    if (auth == null) return _familyLoginPage(r, status: 401);
    final (s, me) = auth;
    final f = _f(r);
    final form = await PanelApi._form(r);
    if (form['csrf']?.firstOrNull != s.csrf) {
      return _familyHome(r, error: PanelApi._t(r).formExpired, status: 403);
    }
    final g = store.group(id);
    final mine = g == null
        ? null
        : store.members(g.id).where((m) => m.accountId == me.id).firstOrNull;
    if (g == null || mine == null) {
      // 404 olursa Cascade isteği API'ye geçirir; 400 döner.
      return _familyHome(r, error: PanelApi._t(r).error, status: 400);
    }
    store.removeMember(mine.id);
    return _familyHome(r, notice: f.f('left', {'group': g.name}));
  }
}
