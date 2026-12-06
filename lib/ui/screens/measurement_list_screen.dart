import 'package:flutter/material.dart';

import '../../data/models.dart';
import '../../l10n/l10n.dart';
import '../app_shell.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';

/// Bir dönemdeki tek tek ölçümler, en yenisi üstte: "79 atım/dakika  12:45".
///
/// Nabız, kan oksijeni, tansiyon, ısı, HRV, stres ve solunum için ortak
/// liste. Tansiyonda [secondary] (diastolik) aynı zamanlı sistolikle
/// eşleşip "120/80" olarak yazılır. Dönem birden çok günü kapsıyorsa
/// günler kart içinde başlıkla ayrılır.
class MeasurementListScreen extends StatelessWidget {
  const MeasurementListScreen({
    super.key,
    required this.type,
    required this.start,
    required this.end,
    this.secondary,
    this.rangeText,
  });

  final MetricType type;
  final MetricType? secondary;
  final DateTime start;
  final DateTime end;

  /// Liste üstündeki dönem yazısı (ör. "6 Aralık"); verilmezse yazılmaz.
  final String? rangeText;

  @override
  Widget build(BuildContext context) {
    final store = DeviceScope.of(context).store;
    final l = context.l10n;
    return CamScaffold(
      appBar: AppBar(
        centerTitle: true,
        // Dar ekranda ve büyük yazıda kesilmek yerine küçülür.
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(l.measurementListTitle),
        ),
      ),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final readings = readingsFor(
            store.measurements(type, start, end),
            secondary == null
                ? null
                : store.measurements(secondary!, start, end),
          );
          final rows = _rows(readings, multiDay: _multiDay);
          return SafeArea(
            top: false,
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      [
                        type.label,
                        ?rangeText,
                        if (readings.isNotEmpty)
                          l.measurementListCount(readings.length),
                      ].join(' · '),
                      style: TextStyle(color: context.colors.muted),
                    ),
                  ),
                ),
                if (readings.isEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverToBoxAdapter(child: _Empty(type: type)),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    sliver: _GlassSliver(
                      sliver: SliverPadding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        sliver: SliverList.builder(
                          itemCount: rows.length,
                          itemBuilder: (context, i) => switch (rows[i]) {
                            _DayRow(:final day) => _DayHeader(
                              day: day,
                              first: i == 0,
                            ),
                            _ReadingRow(:final reading, :final divider) =>
                              _ReadingTile(
                                type: type,
                                reading: reading,
                                divider: divider,
                              ),
                          },
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  bool get _multiDay => end.difference(start) > const Duration(hours: 25);

  /// Ölçümleri en yenisi önce sıralar; [second] varsa aynı zamanlı olanı ekler.
  static List<Reading> readingsFor(
    List<Measurement> items,
    List<Measurement>? second,
  ) {
    final pair = {for (final m in second ?? const <Measurement>[]) m.time: m};
    final list = [
      for (final m in items)
        Reading(m.time, m.value, second == null ? null : pair[m.time]?.value),
    ]..sort((a, b) => b.time.compareTo(a.time));
    return list;
  }

  static List<_Row> _rows(List<Reading> readings, {required bool multiDay}) {
    final rows = <_Row>[];
    DateTime? day;
    for (var i = 0; i < readings.length; i++) {
      final r = readings[i];
      final d = DateTime(r.time.year, r.time.month, r.time.day);
      if (multiDay && d != day) {
        rows.add(_DayRow(d));
        day = d;
      }
      final next = i + 1 < readings.length ? readings[i + 1].time : null;
      // Son satırda ve gün değişmeden önce ayraç çizilmez.
      final sameDayNext =
          next != null &&
          (!multiDay ||
              (next.year == d.year &&
                  next.month == d.month &&
                  next.day == d.day));
      rows.add(_ReadingRow(r, divider: sameDayNext));
    }
    return rows;
  }
}

/// Listede bir satır: zaman, değer ve tansiyonda ikinci değer.
class Reading {
  const Reading(this.time, this.value, [this.second]);
  final DateTime time;
  final double value;
  final double? second;
}

sealed class _Row {
  const _Row();
}

class _DayRow extends _Row {
  const _DayRow(this.day);
  final DateTime day;
}

class _ReadingRow extends _Row {
  const _ReadingRow(this.reading, {required this.divider});
  final Reading reading;
  final bool divider;
}

/// Listedeki uzun birim; ekranda yer olduğu için "bpm" yerine "atım/dakika".
String listUnit(MetricType type) => switch (type) {
  MetricType.heartRate => currentL10n.unitBeatsPerMinute,
  MetricType.respiratoryRate => currentL10n.unitBreathsPerMinute,
  MetricType.stress => '',
  _ => type.unit,
};

/// Tek kart görünümü: liste uzun olsa da kaydırılan tek bir cam yüzey.
class _GlassSliver extends StatelessWidget {
  const _GlassSliver({required this.sliver});
  final Widget sliver;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DecoratedSliver(
      decoration: BoxDecoration(
        color: c.glassBase,
        borderRadius: BorderRadius.circular(CamRadius.card),
        border: Border.all(color: c.glassBorder),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [c.glassSheenStart, c.glassSheenEnd],
        ),
      ),
      sliver: sliver,
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.day, required this.first});
  final DateTime day;
  final bool first;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Padding(
      padding: EdgeInsetsDirectional.fromSTEB(20, first ? 10 : 18, 20, 2),
      child: Text(
        '${weekdayLong(day.weekday)}, ${dayMonth(day)}',
        style: TextStyle(
          color: context.colors.muted,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class _ReadingTile extends StatelessWidget {
  const _ReadingTile({
    required this.type,
    required this.reading,
    required this.divider,
  });

  final MetricType type;
  final Reading reading;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final second = reading.second;
    final value = second == null
        ? type.format(reading.value)
        : '${type.format(reading.value)}/${type.format(second)}';
    final unit = listUnit(type);
    final time = hhmm(reading.time);
    const tabular = [FontFeature.tabularFigures()];
    return MergeSemantics(
      child: Semantics(
        label: [value, if (unit.isNotEmpty) unit, time].join(' '),
        excludeSemantics: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 64),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      // Büyük yazıda ve uzun birimde ("Atemzüge/Min.") küçülerek sığar.
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            // Sayılar Arapçada da soldan sağa ("120/80").
                            Text(
                              ltr(value),
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w600,
                                color: c.text,
                                fontFeatures: tabular,
                              ),
                            ),
                            if (unit.isNotEmpty) ...[
                              const SizedBox(width: 8),
                              Text(
                                unit,
                                style: TextStyle(fontSize: 15, color: c.muted),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 15,
                        color: c.muted,
                        fontFeatures: tabular,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (divider)
              Divider(
                height: 1,
                thickness: 1,
                indent: 20,
                endIndent: 20,
                color: c.glassBorder,
              ),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.type});
  final MetricType type;

  @override
  Widget build(BuildContext context) => GlassCard(
    child: Row(
      children: [
        Icon(type.icon, color: type.color),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            context.l10n.measurementListEmpty,
            style: TextStyle(color: context.colors.muted),
          ),
        ),
      ],
    ),
  );
}
