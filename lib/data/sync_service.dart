import '../device/protocol/exercise.dart';
import '../device/protocol/history.dart';
import '../device/wristband_client.dart';
import 'health_store.dart';
import 'models.dart';

/// Bir senkronun sonucu: çekilemeyen türler ve nedenleri.
class SyncResult {
  const SyncResult(this.failed);

  final Map<String, Object> failed;
}

/// Hiçbir tür çekilemedi; bileklik yanıt vermiyor.
class SyncFailedException implements Exception {
  SyncFailedException(this.failed);

  final Map<String, Object> failed;

  @override
  String toString() =>
      'senkron başarısız: ${failed.entries.map((e) => '${e.key}: ${e.value}').join('; ')}';
}

/// Bileklikteki geçmiş verileri çekip depoya yazar.
///
/// Her tür için depodaki son kaydın zamanını gönderir; cihaz yalnızca daha
/// yeni kayıtları döner (artan senkron).
class SyncService {
  SyncService(this.client, this.store);

  final WristbandClient client;
  final HealthStore store;

  /// Tüm türleri sırayla çeker. Her tür bağımsızdır: biri yanıtsız kalırsa
  /// (ör. bilekliğin yazılımı o türü desteklemiyor ya da kayıt uzun sürdü)
  /// diğerleri yine çekilir. Başarısız türler [SyncResult.failed] içinde
  /// döner; hiçbiri çekilemediyse bileklikle iletişim yok demektir ve
  /// [SyncFailedException] fırlatılır.
  Future<SyncResult> syncAll() async {
    final failed = <String, Object>{};
    var ok = 0;
    Future<void> step(String name, Future<void> Function() run) async {
      try {
        await run();
        ok++;
      } catch (e) {
        failed[name] = e;
      }
    }

    await step('adım (0x51)', _steps);
    await step('nabız (0x52)', _heartRate);
    await step(
      'tek nabız (0x55)',
      () => _single(HistoryKind.heartRateSingle, MetricType.heartRate),
    );
    await step('SpO2 (0x66)', () => _single(HistoryKind.spo2, MetricType.spo2));
    await step('HRV (0x56)', _hrv);
    await step('ısı (0x62)', _temperature);
    await step('uyku (0x53)', _sleep);
    await step('egzersiz (0x5C)', workouts);
    // Eski yazılımlı bileklik 0x63'ü desteklemeyebilir; PPI olmaması
    // senkronu başarısız saymaz.
    try {
      await _ppi();
    } catch (_) {}
    if (ok == 0 && failed.isNotEmpty) {
      throw SyncFailedException(failed);
    }
    return SyncResult(failed);
  }

  /// Atımdan atıma aralıklar: her aralık, atımın bittiği anla saklanır.
  /// Kayıt zamanı ölçümün kaydedildiği an olduğu için son atım o ana denk
  /// gelir, öncekiler geriye doğru yerleşir. Böylece depodaki son PPI zamanı
  /// bileklikteki bir kaydın zamanıyla birebir aynıdır; artan senkron bunu
  /// ister (SDK: başlangıç tarihi cihazdaki bir kayıtla eşleşmeli).
  Future<void> _ppi() async {
    final rows = await client.fetchHistory(
      HistoryKind.ppi,
      since: store.lastTime(MetricType.ppi),
    );
    final out = <Measurement>[];
    for (final g in PpiGroup.assemble(rows.map(PpiRecord.parse))) {
      var t = g.savedAt;
      for (final ms in g.intervalsMs.reversed) {
        out.add(Measurement(MetricType.ppi, t, ms.toDouble()));
        t = t.subtract(Duration(milliseconds: ms));
      }
    }
    store.addMeasurements(out);
  }

  /// Yalnızca egzersiz kayıtlarını çeker; egzersiz bitince kullanılır.
  Future<void> workouts() async {
    final rows = await client.fetchHistory(
      HistoryKind.exercise,
      since: store.lastWorkoutStart(),
    );
    store.addWorkouts(rows.map(ExerciseRecord.parse).map(Workout.fromRecord));
  }

  Future<void> _steps() async {
    final rows = await client.fetchHistory(
      HistoryKind.stepDetail,
      since: store.lastTime(MetricType.steps),
    );
    store.addMeasurements([
      for (final r in rows.map(StepDetailRecord.parse)) ...[
        Measurement(MetricType.steps, r.time, r.steps.toDouble()),
        if (r.calories > 0)
          Measurement(MetricType.calories, r.time, r.calories),
        if (r.distanceKm > 0)
          Measurement(MetricType.distance, r.time, r.distanceKm),
      ],
    ]);
  }

  Future<void> _heartRate() async {
    final rows = await client.fetchHistory(
      HistoryKind.heartRateDetail,
      since: store.lastTime(MetricType.heartRate),
    );
    store.addMeasurements([
      for (final r in rows.map(HeartRateDetailRecord.parse))
        if (r.average case final avg?)
          Measurement(MetricType.heartRate, r.time, avg.roundToDouble()),
    ]);
  }

  Future<void> _single(HistoryKind kind, MetricType type) async {
    final rows = await client.fetchHistory(kind, since: store.lastTime(type));
    store.addMeasurements([
      for (final r in rows.map(SingleValueRecord.parse))
        if (r.value > 0) Measurement(type, r.time, r.value.toDouble()),
    ]);
  }

  Future<void> _hrv() async {
    final rows = await client.fetchHistory(
      HistoryKind.hrv,
      since: store.lastTime(MetricType.hrv),
    );
    final out = <Measurement>[];
    for (final r in rows.map(HrvRecord.parse)) {
      void add(MetricType t, int v) {
        if (v > 0) out.add(Measurement(t, r.time, v.toDouble()));
      }

      add(MetricType.hrv, r.hrv);
      add(MetricType.stress, r.stress);
      add(MetricType.respiratoryRate, r.respiratoryRate);
      add(MetricType.systolic, r.systolic);
      add(MetricType.diastolic, r.diastolic);
    }
    store.addMeasurements(out);
  }

  Future<void> _temperature() async {
    final rows = await client.fetchHistory(
      HistoryKind.temperature,
      since: store.lastTime(MetricType.temperature),
    );
    store.addMeasurements(
      rows
          .map(TemperatureRecord.parse)
          .map((r) => Measurement(MetricType.temperature, r.time, r.celsius)),
    );
  }

  Future<void> _sleep() async {
    final rows = await client.fetchHistory(
      HistoryKind.sleep,
      since: store.lastSleepStart(),
    );
    store.addSleep(
      rows
          .map(SleepRecord.parse)
          .where((r) => r.minutes.isNotEmpty)
          .map((r) => SleepSession(r.start, r.minutes)),
    );
  }
}
