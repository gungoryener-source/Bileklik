import 'aggregate.dart';
import 'health_store.dart';
import 'sleep_analysis.dart';

/// Bilekliğin takıldığı geçerli günler ve kilometre taşları.
///
/// Kural: bir gece en az [minSleepMinutes] dakika ana uyku (şekerleme
/// sayılmaz, uyanık dakikalar düşülür) ölçüldüyse uyanılan gün 1 geçerli
/// gündür. Kaçırılan gün sayılmaz ama toplamı silmez; rozetler toplam
/// geçerli gün sayısıyla açılır. Gece nabzı ve HRV toparlanmayı ve
/// biyolojik yaşı beslediği için ölçüt uykudur.
///
/// Saklanmaz; her açılışta depodaki uyku kayıtlarından hesaplanır.
class WearDays {
  WearDays._(this.days, this.today);

  /// En az 4 saat ana uyku.
  static const minSleepMinutes = 240;

  /// Rozet eşikleri (geçerli gün).
  static const milestones = [
    3,
    7,
    14,
    21,
    30,
    60,
    75,
    100,
    180,
    365,
    500,
    1000,
  ];

  /// [now] gününe kadar (dahil) geçerli günler; en çok [maxDays] geriye.
  factory WearDays.of(HealthStore store, DateTime now, {int maxDays = 1100}) {
    final today = DateTime(now.year, now.month, now.day);
    // Uyku akşam 18:00'den başlayıp uyanılan güne yazılır; bir gün önceden
    // başla ki ilk gecenin kaydı da gelsin.
    final from = DateTime(today.year, today.month, today.day - maxDays - 1, 18);
    final to = DateTime(today.year, today.month, today.day + 1);
    final days = <DateTime>{};
    for (final night in NightSleep.group(store.sleepBetween(from, to))) {
      if (night.day.isAfter(today)) continue;
      final main = [
        for (final s in night.sessions)
          if (!SleepAnalysis.isNap(s)) s,
      ];
      if (main.isEmpty) continue;
      if (NightSleep(night.day, main).asleepMinutes >= minSleepMinutes) {
        days.add(night.day);
      }
    }
    return WearDays._(days, today);
  }

  /// Geçerli günler (gün başı, yerel saat).
  final Set<DateTime> days;
  final DateTime today;

  bool isValid(DateTime day) =>
      days.contains(DateTime(day.year, day.month, day.day));

  /// Toplam geçerli gün.
  int get total => days.length;

  int get thisMonth =>
      days.where((d) => d.year == today.year && d.month == today.month).length;

  int get thisYear => days.where((d) => d.year == today.year).length;

  /// Üst üste geçerli gün; bugün henüz geçerli değilse dünden sayılır.
  int get currentRun {
    var cursor = isValid(today)
        ? today
        : DateTime(today.year, today.month, today.day - 1);
    var n = 0;
    while (isValid(cursor)) {
      n++;
      cursor = DateTime(cursor.year, cursor.month, cursor.day - 1);
    }
    return n;
  }

  /// Açılmış en yüksek eşik; hiçbiri yoksa null.
  int? get reached {
    int? best;
    for (final m in milestones) {
      if (total >= m) best = m;
    }
    return best;
  }

  /// Sıradaki eşik; hepsi açıldıysa null.
  int? get next {
    for (final m in milestones) {
      if (total < m) return m;
    }
    return null;
  }

  /// Sıradaki eşiğe ilerleme, 0..1 (hepsi açıksa 1).
  double get progressToNext {
    final n = next;
    return n == null ? 1 : total / n;
  }
}
