import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/wear_days.dart';
import '../../l10n/l10n.dart';
import '../app_shell.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';

/// Rozetin adı (eşik gün sayısına göre).
String milestoneName(int days) {
  final l = currentL10n;
  return switch (days) {
    3 => l.milestoneBadge3,
    7 => l.milestoneBadge7,
    14 => l.milestoneBadge14,
    21 => l.milestoneBadge21,
    30 => l.milestoneBadge30,
    60 => l.milestoneBadge60,
    75 => l.milestoneBadge75,
    100 => l.milestoneBadge100,
    180 => l.milestoneBadge180,
    365 => l.milestoneBadge365,
    500 => l.milestoneBadge500,
    _ => l.milestoneBadge1000,
  };
}

/// Kilometre taşları: takılan gün sayısı, bu ay/bu yıl, sıradaki rozete
/// ilerleme, takma takvimi, rozetler ve takma kuralları. Ana Sayfa'daki
/// seri rozetinden açılır. Geçerli gün kuralı [WearDays] içinde.
class MilestonesScreen extends StatefulWidget {
  const MilestonesScreen({super.key, this.now});

  /// Testler için "şimdi".
  final DateTime? now;

  @override
  State<MilestonesScreen> createState() => _MilestonesScreenState();
}

class _MilestonesScreenState extends State<MilestonesScreen> {
  DateTime get _now => widget.now ?? DateTime.now();
  late DateTime _month = DateTime(_now.year, _now.month);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final store = DeviceScope.of(context).store;
    return CamScaffold(
      appBar: AppBar(title: Text(l.milestonesTitle)),
      body: SafeArea(
        top: false,
        child: ListenableBuilder(
          listenable: store,
          builder: (context, _) {
            final wear = WearDays.of(store, _now);
            const gap = SizedBox(height: CamSpace.gap);
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: [
                _Hero(wear: wear),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _CountTile(
                        value: wear.thisMonth,
                        label: l.milestonesThisMonth,
                      ),
                    ),
                    const SizedBox(width: CamSpace.gap),
                    Expanded(
                      child: _CountTile(
                        value: wear.thisYear,
                        label: l.milestonesThisYear,
                      ),
                    ),
                  ],
                ),
                gap,
                _NextCard(wear: wear),
                const SizedBox(height: 24),
                _SectionTitle(l.milestonesCalendar),
                _CalendarCard(
                  wear: wear,
                  month: _month,
                  canForward: _month.isBefore(DateTime(_now.year, _now.month)),
                  onShift: (by) {
                    HapticFeedback.selectionClick();
                    setState(
                      () => _month = DateTime(_month.year, _month.month + by),
                    );
                  },
                ),
                const SizedBox(height: 24),
                _SectionTitle(l.milestonesBadges),
                _BadgeGrid(wear: wear),
                const SizedBox(height: 24),
                _SectionTitle(l.milestonesRules),
                const _RulesCard(),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 10),
    child: Semantics(
      header: true,
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    ),
  );
}

/// Işınlar önünde büyük rozet, takılan gün sayısı ve kısa çağrı.
class _Hero extends StatelessWidget {
  const _Hero({required this.wear});
  final WearDays wear;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final reached = wear.reached;
    final tier = reached == null ? 0 : _tierOf(reached);
    return Column(
      children: [
        ExcludeSemantics(
          child: SizedBox(
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _RaysPainter(_palettes[tier].glow),
                  ),
                ),
                MilestoneBadge(tier: tier, unlocked: true, size: 132),
              ],
            ),
          ),
        ),
        Semantics(
          label: l.homeStreakSemantics(wear.total),
          excludeSemantics: true,
          child: Column(
            children: [
              Text(
                '${wear.total}',
                style: const TextStyle(
                  fontSize: 64,
                  height: 1.05,
                  fontWeight: FontWeight.w800,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(child: Divider(color: colors.glassBorder)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Text(
                      l.milestonesDaysWorn,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Expanded(child: Divider(color: colors.glassBorder)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          wear.total == 0 ? l.milestonesStart : l.milestonesKeepGoing,
          textAlign: TextAlign.center,
          style: TextStyle(color: colors.muted),
        ),
        if (wear.currentRun >= 2) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: HomeSky.pill,
              borderRadius: BorderRadius.circular(CamRadius.chip),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.local_fire_department,
                  size: 16,
                  color: CamArt.flame[2],
                ),
                const SizedBox(width: 6),
                Text(
                  l.milestonesRun(wear.currentRun),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _CountTile extends StatelessWidget {
  const _CountTile({required this.value, required this.label});
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '$label: $value',
    excludeSemantics: true,
    child: GlassCard(
      radius: CamRadius.tile,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Column(
        children: [
          Text(
            '$value',
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: HomeSky.green,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: context.colors.muted),
          ),
        ],
      ),
    ),
  );
}

/// Sıradaki rozete kalan gün ve degrade ilerleme çubuğu.
class _NextCard extends StatelessWidget {
  const _NextCard({required this.wear});
  final WearDays wear;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final next = wear.next;
    return GlassCard(
      tint: LinearGradient(
        begin: AlignmentDirectional.topStart,
        end: AlignmentDirectional.bottomEnd,
        colors: [colors.heroTintStart, colors.heroTintEnd],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            next == null
                ? l.milestonesAllDone
                : l.milestonesProgress(
                    wear.total,
                    next - wear.total,
                    milestoneName(next),
                  ),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          if (next != null) ...[
            const SizedBox(height: 6),
            Text(
              l.milestonesProgressHint,
              style: TextStyle(color: colors.muted),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: GlowProgressBar(
                  progress: wear.progressToNext,
                  palette: CamArt.orbLime,
                  height: 10,
                ),
              ),
              if (next != null) ...[
                const SizedBox(width: 12),
                Text(
                  ltr('${wear.total} / $next'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Ay takvimi: sayılan günlerde turuncu alev, sayılmayanlarda soluk alev;
/// gelecekteki günlerde alev yok.
class _CalendarCard extends StatelessWidget {
  const _CalendarCard({
    required this.wear,
    required this.month,
    required this.canForward,
    required this.onShift,
  });

  final WearDays wear;
  final DateTime month;
  final bool canForward;
  final ValueChanged<int> onShift;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    // Haftanın ilk günü dile göre (0 = pazar).
    final first = MaterialLocalizations.of(context).firstDayOfWeekIndex;
    final firstWeekday = first == 0 ? 7 : first;
    final lead = (month.weekday - firstWeekday) % 7;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final cells = <DateTime?>[
      for (var i = 0; i < lead; i++) null,
      for (var d = 1; d <= daysInMonth; d++)
        DateTime(month.year, month.month, d),
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final weekdays = [
      for (var i = 0; i < 7; i++) (firstWeekday - 1 + i) % 7 + 1,
    ];
    return GlassCard(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: l.milestonesPrevMonth,
                onPressed: () => onShift(-1),
                icon: const Icon(Icons.chevron_left),
              ),
              Flexible(
                child: Text(
                  monthYear(month),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                tooltip: l.milestonesNextMonth,
                onPressed: canForward ? () => onShift(1) : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ExcludeSemantics(
            child: Row(
              children: [
                for (final w in weekdays)
                  Expanded(
                    child: Text(
                      weekdayShort(w),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                      style: TextStyle(color: colors.muted, fontSize: 13),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          for (var r = 0; r < cells.length ~/ 7; r++)
            Row(
              children: [
                for (final d in cells.sublist(r * 7, r * 7 + 7))
                  Expanded(
                    child: d == null
                        ? const SizedBox.shrink()
                        : _DayCell(
                            day: d,
                            valid: wear.isValid(d),
                            future: d.isAfter(wear.today),
                            today: d == wear.today,
                          ),
                  ),
              ],
            ),
          const SizedBox(height: 10),
          ExcludeSemantics(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 20,
              runSpacing: 6,
              children: [
                _Legend(color: CamArt.flame[2], text: l.milestonesValid),
                _Legend(color: colors.muted, text: l.milestonesInvalid),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.valid,
    required this.future,
    required this.today,
  });

  final DateTime day;
  final bool valid;
  final bool future;
  final bool today;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final date = dayMonth(day);
    return Semantics(
      label: future
          ? date
          : valid
          ? l.milestonesDayValid(date)
          : l.milestonesDayInvalid(date),
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_fire_department,
              size: 20,
              color: future
                  ? Colors.transparent
                  : valid
                  ? CamArt.flame[2]
                  : colors.muted.withValues(alpha: 0.45),
            ),
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                border: Border.all(
                  color: today ? colors.accent : Colors.transparent,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${day.day}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: future ? colors.muted.withValues(alpha: 0.5) : null,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.text});
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.local_fire_department, size: 18, color: color),
      const SizedBox(width: 4),
      Text(text, style: TextStyle(color: color)),
    ],
  );
}

class _BadgeGrid extends StatelessWidget {
  const _BadgeGrid({required this.wear});
  final WearDays wear;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final width = MediaQuery.sizeOf(context).width;
    // Dar ekranda ve büyük yazıda iki sütun.
    final cols = width < 340 || MediaQuery.textScalerOf(context).scale(1) > 1.3
        ? 2
        : 3;
    final items = WearDays.milestones;
    return LayoutBuilder(
      builder: (context, box) {
        final w = (box.maxWidth - (cols - 1) * 10) / cols;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final days in items)
              SizedBox(
                width: w,
                child: _BadgeTile(
                  days: days,
                  unlocked: wear.total >= days,
                  current: wear.reached == days,
                  label: wear.total >= days
                      ? l.milestonesBadgeOpen(milestoneName(days), days)
                      : l.milestonesBadgeLocked(milestoneName(days), days),
                  muted: colors.muted,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({
    required this.days,
    required this.unlocked,
    required this.current,
    required this.label,
    required this.muted,
  });

  final int days;
  final bool unlocked;
  final bool current;
  final String label;
  final Color muted;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final tile = Container(
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 12),
      decoration: BoxDecoration(
        color: unlocked ? colors.glassBase : HomeSky.inner,
        borderRadius: BorderRadius.circular(CamRadius.tile),
        border: Border.all(
          color: current ? HomeSky.green : colors.glassBorder,
          width: current ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          MilestoneBadge(tier: _tierOf(days), unlocked: unlocked, size: 60),
          const SizedBox(height: 10),
          Text(
            milestoneName(days),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: unlocked ? null : muted,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            l.milestonesBadgeDays(days),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: unlocked ? HomeSky.green : muted,
            ),
          ),
        ],
      ),
    );
    return Semantics(label: label, excludeSemantics: true, child: tile);
  }
}

class _RulesCard extends StatelessWidget {
  const _RulesCard();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final rules = [l.milestonesRule1, l.milestonesRule2, l.milestonesRule3];
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.milestonesRuleLead,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          for (var i = 0; i < rules.length; i++) ...[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 22,
                  child: Text(
                    '${i + 1}.',
                    style: TextStyle(color: colors.muted),
                  ),
                ),
                Expanded(
                  child: Text(rules[i], style: TextStyle(color: colors.muted)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Rozet çizimi
// ---------------------------------------------------------------------------

/// Eşiğe göre dört kademe: 3-14 beşgen, 21-60 altıgen, 75-180 yedigen,
/// 365+ sekizgen; renk kademeyle yeşilden mora, sonra kehribara döner.
int _tierOf(int days) => switch (days) {
  < 21 => 0,
  < 75 => 1,
  < 365 => 2,
  _ => 3,
};

const _palettes = [
  CamArt.orbLime,
  CamArt.orbCyan,
  CamArt.orbViolet,
  CamArt.orbAmber,
];

/// Kodla çizilmiş rozet: köşeleri yuvarlak çokgen, içinde halka ve alev.
/// Kilitliyken yalnızca soluk çizgi.
class MilestoneBadge extends StatelessWidget {
  const MilestoneBadge({
    super.key,
    required this.tier,
    required this.unlocked,
    this.size = 64,
  });

  final int tier;
  final bool unlocked;
  final double size;

  @override
  Widget build(BuildContext context) {
    final palette = _palettes[tier.clamp(0, 3)];
    final muted = context.colors.muted;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _BadgePainter(
          sides: 5 + tier.clamp(0, 3),
          palette: palette,
          unlocked: unlocked,
          muted: muted,
        ),
        child: Center(
          child: Icon(
            Icons.local_fire_department,
            size: size * 0.36,
            color: unlocked ? CamArt.flame[1] : muted.withValues(alpha: 0.5),
            shadows: unlocked
                ? [Shadow(color: CamArt.flameGlow, blurRadius: size * 0.12)]
                : null,
          ),
        ),
      ),
    );
  }
}

class _BadgePainter extends CustomPainter {
  _BadgePainter({
    required this.sides,
    required this.palette,
    required this.unlocked,
    required this.muted,
  });

  final int sides;
  final OrbPalette palette;
  final bool unlocked;
  final Color muted;

  Path _polygon(Offset c, double r) {
    final path = Path();
    for (var i = 0; i < sides; i++) {
      final a = -pi / 2 + i * 2 * pi / sides;
      final p = c + Offset(cos(a), sin(a)) * r;
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    return path..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 * 0.92;
    final outer = _polygon(c, r);
    final join = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = r * 0.14;
    if (!unlocked) {
      canvas.drawPath(
        outer,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = 1.5
          ..color = muted.withValues(alpha: 0.5),
      );
      canvas.drawCircle(
        c,
        r * 0.55,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = muted.withValues(alpha: 0.35),
      );
      return;
    }
    final rect = Rect.fromCircle(center: c, radius: r);
    // Parıltı.
    canvas.drawCircle(
      c,
      r * 0.9,
      Paint()
        ..color = palette.glow
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.25),
    );
    // Metal çerçeve: yuvarlak köşe için kalın çizgi + dolgu.
    final frame = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: palette.colors,
      ).createShader(rect);
    canvas.drawPath(outer, frame);
    canvas.drawPath(outer, join..shader = frame.shader);
    // İç yüz: koyu, ışık sol üstten.
    final inner = _polygon(c, r * 0.78);
    canvas.drawPath(
      inner,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.4),
          radius: 1.1,
          colors: [palette.colors.last, HomeSky.bottom],
        ).createShader(rect),
    );
    // İnce halka ve parlaklık.
    canvas.drawCircle(
      c,
      r * 0.52,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = max(1, r * 0.03)
        ..color = palette.colors.first.withValues(alpha: 0.7),
    );
    canvas.drawPath(
      outer,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = max(1, r * 0.03)
        ..color = CamArt.softHighlight,
    );
  }

  @override
  bool shouldRepaint(_BadgePainter old) =>
      old.sides != sides ||
      old.palette != palette ||
      old.unlocked != unlocked ||
      old.muted != muted;
}

/// Rozetin arkasındaki yumuşak ışınlar (durağan).
class _RaysPainter extends CustomPainter {
  _RaysPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.height * 0.62;
    const n = 18;
    final shader = RadialGradient(colors: [color, color.withValues(alpha: 0)])
        .createShader(Rect.fromCircle(center: c, radius: r));
    final paint = Paint()..shader = shader;
    for (var i = 0; i < n; i++) {
      final a = i * 2 * pi / n;
      const w = pi / n / 2.2;
      final path = Path()
        ..moveTo(c.dx, c.dy)
        ..lineTo(c.dx + cos(a - w) * r, c.dy + sin(a - w) * r)
        ..lineTo(c.dx + cos(a + w) * r, c.dy + sin(a + w) * r)
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_RaysPainter old) => old.color != color;
}
