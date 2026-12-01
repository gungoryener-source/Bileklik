part of 'panel.dart';

/// Bir zaman aralığı: [from] dahil, [to] hariç.
///
/// Hazır aralıklar (`days` = 1, 7, 30, 90) izlem sayfasındakiyle aynıdır:
/// 24 saat kayan pencere, diğerleri bugünü de içeren takvim günleri. Özel
/// aralık `from`/`to` (yyyy-aa-gg, yerel gün) ile verilir.
class _ChartRange {
  const _ChartRange(this.from, this.to, {this.days});

  final DateTime from, to;

  /// Hazır aralık ise gün sayısı; özel aralıkta null.
  final int? days;

  static const presets = [1, 7, 30, 90];

  /// Kısa aralıkta (en çok 7 gün) her okuma, uzunda günlük değer çizilir.
  /// İzlem, geniş grafik ve rapor aynı kuralı kullanır.
  bool get raw => to.difference(from) <= const Duration(days: 7, hours: 1);

  bool get hourly => to.difference(from) <= const Duration(hours: 36);

  static _ChartRange preset(int days, DateTime now) {
    if (days == 1) {
      return _ChartRange(now.subtract(const Duration(days: 1)), now, days: 1);
    }
    final l = now.toLocal();
    return _ChartRange(
      DateTime(l.year, l.month, l.day - (days - 1)),
      DateTime(l.year, l.month, l.day + 1),
      days: days,
    );
  }

  /// Rapor aralığı (gün başı – gün sonu) grafikte aynı günleri kapsar.
  static _ChartRange ofDays(DateTime fromDay, DateTime toDay) {
    final a = fromDay.toLocal(), b = toDay.toLocal();
    return _ChartRange(
      DateTime(a.year, a.month, a.day),
      DateTime(b.year, b.month, b.day + 1),
    );
  }

  /// Adresten: `from`+`to` geçerliyse özel aralık, yoksa `days`, o da
  /// yoksa [fallback] günlük hazır aralık. Geçersiz özel aralıkta null.
  static _ChartRange? parse(
    Map<String, String> qp,
    DateTime now, {
    int fallback = 7,
  }) {
    if (qp['from'] != null || qp['to'] != null) {
      final a = _PanelRecords._parseDay(qp['from']);
      final b = _PanelRecords._parseDay(qp['to']);
      if (a == null || b == null || a.isAfter(b)) return null;
      final r = _ChartRange.ofDays(a, b);
      if (r.to.difference(r.from).inDays > _PanelReport.maxDays) return null;
      return r;
    }
    final d = int.tryParse(qp['days'] ?? '');
    return preset(presets.contains(d) ? d! : fallback, now);
  }

  /// Son gün (dahil) — rapor ve tarih alanları için.
  DateTime get lastDay {
    final l = to.toLocal().subtract(const Duration(milliseconds: 1));
    return DateTime(l.year, l.month, l.day);
  }

  DateTime get firstDay {
    final l = from.toLocal();
    return DateTime(l.year, l.month, l.day);
  }

  /// Bu aralığın adres parametreleri (hazırsa `days`, değilse `from`/`to`).
  Map<String, String> get query => days != null
      ? {if (days != 7) 'days': '$days'}
      : {
          'from': _PanelRecords._ymd(firstDay),
          'to': _PanelRecords._ymd(lastDay),
        };

  /// Aynı günleri kapsayan rapor adresi parametreleri.
  String get reportQuery =>
      'from=${_PanelRecords._ymd(firstDay)}&to=${_PanelRecords._ymd(lastDay)}';
}

/// Grafiği çizilen tür: rapor türü (kodu, birimi) ve varsa izlem türü
/// (renk, eşik, tarama aralığı).
class _ChartMetric {
  const _ChartMetric(this.metric);

  final ReportMetric metric;

  Vital? get vital => Vital.byCode(metric.code);
  String get code => metric.code;
  String get name => metric.name;

  /// Gün içinde toplanır (adım, mesafe, kalori, uyku): günlük toplam sütunu.
  bool get summed =>
      metric.kind == MetricKind.total || metric.kind == MetricKind.sleep;

  /// Grafiği olan türler (liste türleri — egzersiz, EKG — hariç).
  static final all = [
    for (final m in ReportMetric.values)
      if (m.kind != MetricKind.list) _ChartMetric(m),
  ];

  static _ChartMetric? byName(String? name) =>
      all.where((m) => m.name == name).firstOrNull;

  static _ChartMetric? byCode(String code) =>
      all.where((m) => m.code == code).firstOrNull;
}

/// Bir grafiğin parçaları: SVG, açıklama, özet sayılar.
typedef _ChartParts = ({
  String svg,
  String legend,
  String stats,
  int count,
  bool empty,
});

/// İzlem sayfası, geniş grafik sayfası ve rapor (ekranda ve yazdırmada)
/// aynı veriden aynı grafiği bu tek yerde üretir.
extension _PanelChart on PanelApi {
  static String _h(String s) => PanelApi._h(s);

  String _chartLabel(PanelText t, _ChartMetric m) =>
      t.codeLabels[m.code] ?? m.name;

  /// Değer, eksende ve ipucunda.
  String _chartFmt(PanelText t, MonitorText mt, _ChartMetric m, double x) {
    if (m.metric == ReportMetric.sleep) return t.duration(x.round());
    if (m.metric == ReportMetric.spo2) return _PanelUi.pct(mt, x);
    final decimal =
        const {'cel', 'kg', 'km', 'kgm2'}.contains(m.metric.unit) ||
        m.metric == ReportMetric.bodyFat;
    return decimal
        ? t.number((x * 10).round() / 10)
        : t.number(x.roundToDouble());
  }

  /// Değer birimiyle (geçmiş tablosu).
  String _chartValue(
    PanelText t,
    ClinicText c,
    MonitorText mt,
    _ChartMetric m,
    double a,
    double? b,
  ) {
    if (m.vital case final v?) {
      return _PanelUi.vitalValue(t, c, mt, v, a, b);
    }
    final u = m.metric.unit == 'pct' ? '%' : c['u.${m.metric.unit}'];
    return '${_chartFmt(t, mt, m, a)} $u';
  }

  int _chartFlag(_ChartMetric m, double a, [double? b]) =>
      m.vital == null ? 0 : flagOf(m.vital!, a, b);

  /// Okuma: değer (tansiyonda sistolik) ve ikinci değer (diyastolik).
  static (double?, double?) _chartRead(_ChartMetric m, StoredObservation o) {
    if (m.metric == ReportMetric.bloodPressure) {
      return (
        _PanelMonitor._comp(o.resource, '8480-6'),
        _PanelMonitor._comp(o.resource, '8462-4'),
      );
    }
    return (
      ((o.resource['valueQuantity'] as Map?)?['value'] as num?)?.toDouble(),
      null,
    );
  }

  /// [items] içinden bu türün aralıktaki okumaları, eskiden yeniye.
  static List<StoredObservation> _chartObs(
    _ChartMetric m,
    Iterable<StoredObservation> items,
    _ChartRange range,
  ) => [
    for (final o in items)
      if (o.code == m.code &&
          !o.effective.isBefore(range.from) &&
          o.effective.isBefore(range.to))
        o,
  ]..sort((a, b) => a.effective.compareTo(b.effective));

  /// Grafik: kısa aralıkta her okuma, uzunda günlük ortalama ve en düşük–en
  /// yüksek bandı; toplanan türlerde günlük toplam sütunu. Tarama aralığı,
  /// eşik çizgileri ve eşik dışı noktalar her yerde aynı.
  _ChartParts _metricChart(
    PanelText t,
    ClinicText c,
    MonitorText mt,
    _ChartMetric m,
    Iterable<StoredObservation> items,
    _ChartRange range, {
    bool wide = false,
  }) {
    final obs = _chartObs(m, items, range);
    final summed = m.summed;
    final daily = !range.raw || summed;
    final s1 = <(DateTime, double, double?, double?)>[];
    final s2 = <(DateTime, double, double?, double?)>[];
    final values = <double>[];
    var outCount = 0;
    var readings = 0;
    if (!daily) {
      for (final o in obs) {
        final (a, b) = _chartRead(m, o);
        if (a == null) continue;
        s1.add((o.effective, a, null, null));
        if (b != null) s2.add((o.effective, b, null, null));
        values.add(a);
        readings++;
        if (_chartFlag(m, a, b) > 0) outCount++;
      }
    } else {
      final byDay = <DateTime, List<(double, double?)>>{};
      for (final o in obs) {
        final (a, b) = _chartRead(m, o);
        if (a == null) continue;
        final l = o.effective.toLocal();
        byDay.putIfAbsent(DateTime(l.year, l.month, l.day), () => []).add((
          a,
          b,
        ));
        readings++;
        if (!summed) values.add(a);
        if (_chartFlag(m, a, b) > 0) outCount++;
      }
      for (final d in byDay.keys.toList()..sort()) {
        final l = byDay[d]!;
        final at = d.add(const Duration(hours: 12));
        final xs = [for (final e in l) e.$1];
        if (summed) {
          final sum = xs.reduce((a, b) => a + b);
          s1.add((at, sum, null, null));
          values.add(sum);
          continue;
        }
        s1.add((
          at,
          xs.reduce((a, b) => a + b) / xs.length,
          xs.reduce(min),
          xs.reduce(max),
        ));
        final ys = [for (final e in l) ?e.$2];
        if (ys.isNotEmpty) {
          s2.add((
            at,
            ys.reduce((a, b) => a + b) / ys.length,
            ys.reduce(min),
            ys.reduce(max),
          ));
        }
      }
    }

    // Eksen çizgileri: saatlik aralıkta 2–3 saatte bir, yoksa okunur gün
    // adımlarıyla (dar grafikte ~8, genişte ~14 çizgi).
    final ticks = <DateTime>[];
    if (range.hourly) {
      final step = wide ? 2 : 3;
      final f = range.from.toLocal();
      var tk = DateTime(f.year, f.month, f.day, f.hour - f.hour % step + step);
      while (tk.isBefore(range.to)) {
        ticks.add(tk);
        tk = tk.add(Duration(hours: step));
      }
    } else {
      final spanDays = range.to.difference(range.from).inHours / 24;
      final want = spanDays / (wide ? 14 : 8);
      final step = const [
        1,
        2,
        3,
        5,
        7,
        10,
        14,
        15,
        30,
        60,
        90,
      ].firstWhere((s) => s >= want, orElse: () => 180);
      final f = range.from.toLocal();
      for (
        var d = DateTime(f.year, f.month, f.day);
        d.isBefore(range.to);
        d = DateTime(d.year, d.month, d.day + step)
      ) {
        if (d.isBefore(range.from)) continue;
        ticks.add(daily ? d.add(const Duration(hours: 12)) : d);
      }
    }
    final longSpan = range.to.difference(range.from).inDays > 200;
    String tick(DateTime d) => range.hourly
        ? '${PanelApi._two(d.hour)}:00'
        : longSpan
        ? '${PanelApi._two(d.month)}.${d.year % 100}'
        : '${PanelApi._two(d.day)}.${PanelApi._two(d.month)}';
    String fmt(double x) => _chartFmt(t, mt, m, x);
    final label = _chartLabel(t, m);
    final v = m.vital;
    final ref = v == null ? null : _PanelUi.refRange(v);
    final bp = m.metric == ReportMetric.bloodPressure;
    final cls = 'm-${m.name}';
    final svg = s1.isEmpty
        ? _PanelUi.empty('data', mt['noDataRange'], mt['noDataRangeBody'])
        : '<div class="chart-scroll${wide ? ' wide' : ''}" tabindex="0" role="region" aria-label="${_h(label)}">${timeChart(
            series: [s1, if (s2.isNotEmpty) s2],
            classes: [cls, '$cls second'],
            from: range.from,
            to: range.to,
            fmt: fmt,
            when: (d) => daily ? PanelApi._date(t, d) : PanelApi._dateTime(t, d),
            tick: tick,
            ticks: ticks,
            label: mt.f('chartAria', {'metric': label}),
            flag: v == null ? null : (si, x) => bp ? (si == 0 ? flagOf(v, x, 0) : flagOf(v, 0, x)) : flagOf(v, x),
            ref: ref,
            refLines: bp ? [MonitorBoard.systolicHigh, MonitorBoard.diastolicHigh] : const [],
            bars: summed,
            gap: daily ? const Duration(days: 2) : Duration(hours: v == Vital.heartRate ? 6 : 13),
            floor: v == Vital.spo2 ? 80 : null,
            w: wide ? 1200 : 860,
            h: wide ? 440 : 260,
          )}</div>';
    final legend = s1.isEmpty
        ? ''
        : [
            '<li class="$cls"><span class="sw"></span>${_h(summed
                ? mt['legendTotal']
                : daily
                ? mt['legendMean']
                : label)}</li>',
            if (daily && !summed)
              '<li class="$cls"><span class="sw box"></span>${_h(mt['legendRange'])}</li>',
            if (bp)
              '<li style="color:var(--pressure)"><span class="sw" style="opacity:.6"></span>${_h(mt['legendDia'])}</li>',
            if (ref != null || bp)
              '<li><span class="sw ref"></span>${_h(mt['legendRef'])}</li>',
            if (outCount > 0)
              '<li><span class="sw out"></span>${_h(mt['legendOut'])}</li>',
          ].join();
    String stat(String k, String v) =>
        '<div><dt>${_h(k)}</dt><dd>${_h(v)}</dd></div>';
    final stats = values.isEmpty
        ? ''
        : '<dl class="chart-stats">'
              '${stat(summed ? mt['statMinDay'] : mt['statMin'], fmt(values.reduce(min)))}'
              '${stat(summed ? mt['statMeanDay'] : mt['statMean'], fmt(values.reduce((a, b) => a + b) / values.length))}'
              '${stat(summed ? mt['statMaxDay'] : mt['statMax'], fmt(values.reduce(max)))}'
              '${stat(mt['statCount'], '$readings')}'
              '${v == null ? '' : stat(mt['statOut'], '$outCount')}'
              '</dl>';
    return (
      svg: svg,
      legend: legend.isEmpty ? '' : '<ul class="chart-legend">$legend</ul>',
      stats: stats,
      count: readings,
      empty: s1.isEmpty,
    );
  }

  /// Aralık seçici: hazır aralıklar ve özel tarih formu. [href] aralığın
  /// adres parametrelerinden bağlantı üretir.
  String _rangePicker(
    ClinicText c,
    MonitorText mt,
    _ChartRange range,
    String action,
    String Function(Map<String, String>) href, {
    Map<String, String> keep = const {},
  }) {
    final seg = [
      for (final d in _ChartRange.presets)
        d == range.days
            ? '<span aria-current="true">${_h(mt['range$d'])}</span>'
            : '<a href="${_h(href({if (d != 7) 'days': '$d'}))}">${_h(mt['range$d'])}</a>',
      if (range.days == null)
        '<span aria-current="true">${_h(mt['rangeCustom'])}</span>',
    ].join();
    final hidden = [
      for (final e in keep.entries)
        '<input type="hidden" name="${_h(e.key)}" value="${_h(e.value)}">',
    ].join();
    return '''
<div class="range-pick">
<nav class="seg" aria-label="${_h(mt['rangeLabel'])}">$seg</nav>
<form method="get" action="${_h(action)}" class="range-form">$hidden
<label>${_h(c['fromDate'])}<input type="date" name="from" value="${_PanelRecords._ymd(range.firstDay)}" dir="ltr" required></label>
<label>${_h(c['toDate'])}<input type="date" name="to" value="${_PanelRecords._ymd(range.lastDay)}" dir="ltr" required></label>
<button type="submit" class="secondary">${_h(c['apply'])}</button>
</form>
</div>''';
  }

  /// Tek bir ölçümün geniş grafik sayfası:
  /// `/panel/patients/<id>/chart/<tür>?days=` ya da `?from=&to=`.
  ///
  /// Aynı aralık için izlemdeki ve rapordaki grafikle aynı çizimi büyük
  /// gösterir; altında okumaların tamamı. "Yazdır / PDF" yalnızca bu
  /// grafiği açık zeminde basar.
  Response _chartPage(Request r, String id, String metricName) {
    final t = PanelApi._t(r);
    final c = PanelApi._c(r);
    final mt = PanelApi._m(r);
    final access = _reportAccess(r, id);
    if (access is Response) return access;
    final (s, me, consent) = access as (_Session, Account, Consent);
    final m = _ChartMetric.byName(metricName);
    final enc = _h(Uri.encodeComponent(id));
    if (m == null || !consent.codes.contains(m.code)) {
      _audit(me.id, id, false, 'Panel: rızada olmayan grafik denemesi');
      return _html(
        403,
        _page(t, me, s, t.noAccess, '<p>${_h(t.noAccessBody)}</p>'),
      );
    }
    final now = _now();
    final qp = r.url.queryParameters;
    final range = _ChartRange.parse(qp, now);
    final base = '/panel/patients/$enc/chart/${m.name}';
    if (range == null) {
      return _html(
        400,
        _page(
          t,
          me,
          s,
          c['errRange'],
          '<p class="error">${_h(c['errRange'])}</p><p><a href="$base">${_h(mt['wideView'])}</a></p>',
        ),
      );
    }
    final items = store.observations(
      id,
      codes: {m.code},
      from: range.from,
      to: range.to,
    );
    _engine.scan(now, patientId: id, ownerId: me.id);
    final snap = _snapshotFor(me, now, patientId: id)!;
    final label = _chartLabel(t, m);
    final parts = _metricChart(t, c, mt, m, items, range, wide: true);
    _audit(
      me.id,
      id,
      true,
      'Panel: $label grafiği görüntülendi ${_PanelRecords._ymd(range.firstDay)}–${_PanelRecords._ymd(range.lastDay)} (${parts.count} ölçüm)',
    );

    String href(Map<String, String> q, {String? metric}) {
      final path = '/panel/patients/$enc/chart/${metric ?? m.name}';
      return q.isEmpty ? path : '$path?${Uri(queryParameters: q).query}';
    }

    // Diğer türler: rızada olan ve son 90 günde verisi olanlar.
    final recent = store.observations(
      id,
      codes: consent.codes,
      from: now.subtract(const Duration(days: 90)),
    );
    final have = {for (final o in recent) o.code};
    final metricSeg = [
      for (final x in _ChartMetric.all)
        if (consent.codes.contains(x.code) && (have.contains(x.code) || x == m))
          x.name == m.name
              ? '<span aria-current="true"><span class="dot m-${x.name}"></span>${_h(_chartLabel(t, x))}</span>'
              : '<a href="${_h(href(range.query, metric: x.name))}"><span class="dot m-${x.name}"></span>${_h(_chartLabel(t, x))}</a>',
    ].join();

    final name = snap.record?.name ?? '${t.patient} ${PanelApi._shortId(id)}';
    final rangeText =
        '${PanelApi._date(t, range.firstDay)} – ${PanelApi._date(t, range.lastDay)}';
    final monitorHref = m.vital == null
        ? '/panel/patients/$enc'
        : '/panel/patients/$enc?${Uri(queryParameters: {'m': m.vital!.name, if (range.days != null && range.days != 7) 'days': '${range.days}'}).query}';
    final reportHref =
        '/panel/patients/$enc/report?${range.reportQuery}&s=${m.metric.scope.name}';
    final body = StringBuffer()
      ..write(
        _patientHeader(
          t,
          c,
          mt,
          snap,
          now,
          'monitor',
          reportQuery: '${range.reportQuery}&s=${m.metric.scope.name}',
        ),
      )
      ..write('''
<section class="panel chart-page mt" aria-labelledby="wide-h">
<div class="print-only print-head"><b>${_h(name)}</b> · ${_h(label)} · ${_h(rangeText)}<br><span class="small">${_h(c['generated'])}: ${_h(PanelApi._dateTime(t, now))} · ${_h(c['preparedBy'])}: ${_h(me.name)}</span></div>
<div class="panel-head">
<h2 id="wide-h"><span class="dot m-${m.name}"></span>${_h(label)} <span class="faint small" style="font-weight:600">${_h(rangeText)}</span></h2>
<div class="actions noprint">
<a class="button ghost small" href="${_h(monitorHref)}">${_h(mt['backToMonitor'])}</a>
<a class="button secondary small" href="${_h(reportHref)}">${_PanelUi.icon('report', size: 16)} ${_h(c['createReport'])}</a>
<button type="button" id="print" class="small">${_h(c['print'])}</button>
</div>
</div>
<div class="toolbar noprint">${_rangePicker(c, mt, range, base, href)}</div>
<div class="toolbar noprint" style="padding-block:8px"><nav class="seg seg-wrap" aria-label="${_h(mt['metricLabel'])}">$metricSeg</nav></div>
<div class="panel-body m-${m.name}">
${parts.svg}
${parts.legend}
${m.metric == ReportMetric.bloodPressure ? '<p class="faint small" style="margin-bottom:0">${_h(mt['bpEstimateNote'])}</p>' : ''}
<p class="faint small" style="margin-bottom:0">${_h(mt['chartRule'])}</p>
</div>
${parts.stats}
</section>''')
      ..write(_chartHistory(t, c, mt, m, items, range, qp, href))
      ..write('<p class="faint small mt">${_h(t.disclaimer)}</p>')
      ..write('<script>$_printScript</script>');
    return _html(
      200,
      _page(
        t,
        me,
        s,
        '$label · $name',
        body.toString(),
        bare: true,
        active: '/panel/patients',
        query: {...qp}..remove('lang'),
        crumbs: [
          ('/panel/patients', mt['navPatients']),
          ('/panel/patients/$enc', snap.record?.name ?? PanelApi._shortId(id)),
          (null, label),
        ],
      ),
      printScript: true,
    );
  }

  /// Aralıktaki okumaların tablosu (yeniden eskiye, sayfalı). Yazdırmada
  /// açıksa basılır.
  String _chartHistory(
    PanelText t,
    ClinicText c,
    MonitorText mt,
    _ChartMetric m,
    List<StoredObservation> items,
    _ChartRange range,
    Map<String, String> qp,
    String Function(Map<String, String>) href,
  ) {
    final obs = _chartObs(m, items, range).reversed.toList();
    if (obs.isEmpty) return '';
    const per = 25;
    final pages = max(1, (obs.length / per).ceil());
    final page = (int.tryParse(qp['hp'] ?? '') ?? 1).clamp(1, pages);
    final rows = StringBuffer();
    for (final o in obs.skip((page - 1) * per).take(per)) {
      final (a, b) = _chartRead(m, o);
      final fl = a == null ? 0 : _chartFlag(m, a, b);
      rows.write(
        '<tr><td class="nowrap">${_h(PanelApi._dateTime(t, o.effective))}</td>'
        '<td class="num">${a == null ? '—' : _h(_chartValue(t, c, mt, m, a, b))}</td>'
        '<td>${fl == 0 ? '<span class="faint small">${_h(m.vital == null ? '' : mt['inRange'])}</span>' : '<span class="status ${fl == 2 ? 'st-critical' : 'st-attention'}">${_h(mt[fl == 2 ? 'flagCrit' : 'flagOut'])}</span>'}</td></tr>',
      );
    }
    return '''
<section class="panel" aria-labelledby="hist-h">
<details class="daily"${qp.containsKey('hp') ? ' open' : ''}>
<summary class="panel-head" style="border-bottom:0"><h2 id="hist-h">${_h(mt['historyTitle'])}</h2><span class="faint small">${_h(mt.f('historyCount', {'n': obs.length}))}</span></summary>
<div class="table-wrap" tabindex="0"><table class="compact">
<thead><tr><th>${_h(t.colTime)}</th><th class="num">${_h(t.colValue)}</th><th>${_h(mt['colFlag'])}</th></tr></thead>
<tbody>$rows</tbody></table></div>
${_PanelUi.pager(mt, page, pages, obs.length, per, (p) => _h(href({...range.query, if (p > 1) 'hp': '$p'})))}
</details>
</section>''';
  }
}
