import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/ecg_analysis.dart';
import '../data/health_store.dart';
import '../data/sync_service.dart';
import '../data/models.dart';
import '../device/device_log.dart';
import '../device/protocol/commands.dart';
import '../device/protocol/ecg.dart';
import '../device/protocol/exercise.dart';
import '../device/protocol/reminders.dart';
import '../device/protocol/settings.dart';
import '../device/transport.dart';
import '../device/wristband_client.dart';

/// Kullanıcıya gösterilen hata türleri.
enum DeviceIssue {
  /// Bileklik başka bir egzersizde ya da ölçümde.
  busy,

  /// EKG sırasında sinyal gelmedi.
  noEcgSignal,

  /// Elle nabız/SpO2 ölçümünde değer gelmedi.
  noSpotSignal,

  /// Bağlantı ya da komut hatası; ayrıntı `error` içinde.
  failed,

  /// Henüz bir bileklik eşleştirilmedi; önce aranmalı.
  notPaired,
}

/// Ekranların bileklik durumunu dinlediği tek nokta.
///
/// Hangi cihaz katmanının (sahte ya da gerçek) kullanılacağı dışarıdan verilir.
class DeviceController extends ChangeNotifier {
  DeviceController(
    this._transport, {
    HealthStore? store,
    this.wearDetection = true,
    this.autoReconnect = false,
    this.reconnectDelays = const [
      Duration(seconds: 3),
      Duration(seconds: 10),
      Duration(seconds: 30),
      Duration(seconds: 60),
    ],
    this.isDemo = false,
    DeviceLog? log,
    Duration commandTimeout = const Duration(seconds: 5),
  }) : _client = WristbandClient(_transport, timeout: commandTimeout),
       log = log ?? DeviceLog(),
       store = store ?? MemoryHealthStore() {
    _sync = SyncService(_client, this.store);
    _stateSub = _transport.state.listen((s) {
      final was = connection;
      connection = s;
      if (s == DeviceConnectionState.connected) _reconnectAttempt = 0;
      if (s == DeviceConnectionState.disconnected &&
          was != DeviceConnectionState.disconnected) {
        _scheduleReconnect();
      }
      notifyListeners();
    });
    _realtimeSub = _client.realtime.listen((d) {
      live = d;
      lastUpdate = DateTime.now();
      if (_syncIssue) error = null;
      if (spot case final s?) {
        _onSpot(s, d);
      } else {
        notifyListeners();
      }
    });
    _exerciseSub = _client.exerciseEvents.listen(_onExercise);
    _ecgSub = _client.ecg.listen(_onEcg);
    _wearSub = _client.wearEvents.listen(_onWear);
  }

  final DeviceTransport _transport;
  final WristbandClient _client;
  late final SyncService _sync;

  /// Bileklikten çekilen geçmiş ölçümler.
  final HealthStore store;
  late final StreamSubscription<DeviceConnectionState> _stateSub;
  late final StreamSubscription<RealtimeData> _realtimeSub;
  late final StreamSubscription<ExerciseEvent> _exerciseSub;
  late final StreamSubscription<EcgPacket> _ecgSub;
  late final StreamSubscription<WearEvent> _wearSub;

  DeviceConnectionState connection = DeviceConnectionState.disconnected;
  RealtimeData? live;
  BatteryStatus? battery;
  PersonalInfo? profile;
  DateTime? lastUpdate;

  /// Son hatanın teknik ayrıntısı (kayıt ve hata ayıklama için).
  String? get error => _error;
  String? _error;
  set error(String? v) {
    _error = v;
    issue = v == null ? null : DeviceIssue.failed;
    _syncIssue = false;
  }

  /// Gösterilen "iletişim kurulamadı" uyarısı senkrondan mı geldi. Öyleyse
  /// bileklikten anlık veri gelir gelmez kalkar; uyarı eskimiş olur.
  bool _syncIssue = false;

  /// Son hatanın türü; ekran bunu kullanıcının dilinde gösterir.
  DeviceIssue? issue;
  bool syncing = false;
  DateTime? lastSync;

  /// Devam eden egzersiz; yoksa null.
  ActiveExercise? exercise;

  /// En son biten egzersiz; özet ekranı bunu gösterir.
  Workout? lastWorkout;

  /// Süren EKG ölçümü; yoksa null.
  EcgSession? ecg;

  /// En son tamamlanan EKG kaydı.
  EcgRecording? lastEcg;

  String get deviceName => _transport.name;
  bool get isConnected => connection == DeviceConnectionState.connected;

  /// Bağlantı tanılama ekranındaki "Demo kipi" anahtarının tercih adı. Açıksa
  /// telefonda da sahte bileklik kullanılır; uygulama yeniden açılınca
  /// geçerli olur.
  static const demoModeKey = 'demo_mode';

  /// Bileklik trafiğinin kaydı (Bağlantı tanılama ekranı).
  final DeviceLog log;

  /// Sahte bileklikle mi çalışılıyor (demo kipi).
  final bool isDemo;

  /// Bağlantı kendiliğinden koparsa yeniden bağlanılsın mı. Telefonda
  /// açık; testlerde kapalı.
  final bool autoReconnect;

  /// Art arda başarısız denemeler arasındaki bekleme; son değer tekrarlanır.
  final List<Duration> reconnectDelays;

  bool get hasPairedDevice => _transport.hasPairedDevice;
  String? get pairedId => _transport.pairedId;
  int get maxWriteLength => _transport.maxWriteLength;

  /// Kullanıcı "Bağlantıyı kes" dediyse kendiliğinden bağlanılmaz.
  bool _userDisconnected = false;
  bool _connecting = false;
  Timer? _reconnectTimer;
  int _reconnectAttempt = 0;
  bool _disposed = false;

  /// Bir sonraki otomatik deneme zamanı; bekleyen yoksa null.
  DateTime? nextReconnect;

  /// Uygulama açılınca: eşleştirilmiş bileklik varsa bağlanır.
  Future<void> start() async {
    if (hasPairedDevice && !isConnected) await connect();
  }

  /// Uygulama öne gelince: kopmuşsa beklemeden yeniden dener.
  void onResumed() {
    if (!autoReconnect || _userDisconnected || !hasPairedDevice) return;
    if (isConnected || _connecting) return;
    _reconnectTimer?.cancel();
    _reconnectAttempt = 0;
    unawaited(connect());
  }

  void _scheduleReconnect() {
    if (!autoReconnect || _userDisconnected || _disposed) return;
    if (!hasPairedDevice || _connecting) return;
    if (_reconnectTimer?.isActive ?? false) return;
    final delays = reconnectDelays;
    final wait = delays[min(_reconnectAttempt, delays.length - 1)];
    _reconnectAttempt++;
    nextReconnect = DateTime.now().add(wait);
    log.event(
      'yeniden bağlanma ${wait.inSeconds} sn sonra '
      '(deneme $_reconnectAttempt)',
    );
    _reconnectTimer = Timer(wait, () {
      nextReconnect = null;
      if (!isConnected && !_connecting) unawaited(connect());
    });
  }

  Future<void> connect() async {
    if (_connecting || _disposed) return;
    _connecting = true;
    _userDisconnected = false;
    _reconnectTimer?.cancel();
    nextReconnect = null;
    error = null;
    try {
      await _transport.connect();
      // Bağlantı kurulduktan sonraki ilk komutlar birbirinden bağımsızdır:
      // biri yanıtsız kalırsa (ör. gerçek cihazda belgeden farklı bir
      // yanıt) bağlantı kesilmez, kayda yazılır ve diğerleri denenir.
      await _step('saat (0x01)', () => _client.syncTime(DateTime.now()));
      await _step('pil (0x13)', () async {
        battery = await _client.getBattery();
      });
      await _step('kişisel bilgi (0x42)', () async {
        profile = await _client.getPersonalInfo();
      });
      await _step('anlık veri (0x09)', _client.startRealtime);
    } on DeviceNotPairedException catch (e) {
      error = e.toString();
      issue = DeviceIssue.notPaired;
    } catch (e) {
      error = e.toString();
    }
    _connecting = false;
    if (_disposed) return;
    notifyListeners();
    if (!isConnected) {
      // Bağlantı hiç kurulamadıysa durum değişmemiş olabilir; yine dene.
      if (issue != DeviceIssue.notPaired) _scheduleReconnect();
      return;
    }
    await _loadDeviceSettings();
    if (isConnected) await sync();
  }

  /// Bağlanınca çalışan bir adım; hata bağlantıyı düşürmez, kayda yazılır.
  Future<void> _step(String what, Future<void> Function() run) async {
    try {
      await run();
    } catch (e) {
      log.error('$what başarısız: $e');
    }
  }

  /// Bileklikteki otomatik ölçüm ayarları; bağlanınca okunur.
  Map<AutoMeasureType, AutoMeasureConfig> autoMeasure = const {};

  /// Otomatik ölçüm ayarları okunamadı ya da yazılamadı.
  bool settingsFailed = false;

  /// Takma algılaması (0x86). Bileklik bu ayarı okuma komutu sunmadığı
  /// için tercih uygulamada saklanır ve her bağlantıda yeniden yazılır.
  bool wearDetection;

  Future<void> _loadDeviceSettings() async {
    settingsFailed = false;
    try {
      autoMeasure = {
        for (final t in AutoMeasureType.values)
          t: await _client.getAutoMeasure(t),
      };
    } catch (_) {
      autoMeasure = const {};
      settingsFailed = true;
    }
    try {
      await _client.setWearDetection(wearDetection);
    } catch (_) {
      settingsFailed = true;
    }
    try {
      allDayHeartRate = await _client.getAllDayHeartRate();
    } catch (_) {
      allDayHeartRate = null;
    }
    try {
      firmware = await _client.getFirmware();
    } catch (_) {
      firmware = null;
    }
    remindersFailed = false;
    try {
      final stored = await _client.getReminders();
      // Bileklik sıraya (0-4) göre tutar; bilinen tam etiket ve kapalı
      // kaydın türü son yazılan listeden gelir.
      reminders = List.unmodifiable([
        for (final r in stored)
          r.toReminder(
            known: r.index < _written.length ? _written[r.index] : null,
          ),
      ]);
    } catch (_) {
      reminders = null;
      remindersFailed = true;
    }
    notifyListeners();
  }

  /// Bileklikteki hatırlatıcılar; bağlanınca okunur, okunamadıysa null.
  List<Reminder>? reminders;

  /// Tüm gün nabız takibi (0x04); okunamadıysa null.
  bool? allDayHeartRate;

  /// Bilekliğin yazılım sürümü (0x27); okunamadıysa null.
  FirmwareInfo? firmware;

  /// Tüm gün nabız takibini açar ya da kapatır; olmazsa eski hal kalır.
  Future<bool> setAllDayHeartRate(bool enabled) async {
    final before = allDayHeartRate;
    if (!isConnected) return false;
    allDayHeartRate = enabled;
    notifyListeners();
    try {
      await _client.setAllDayHeartRate(enabled);
      return true;
    } catch (_) {
      allDayHeartRate = before;
      notifyListeners();
      return false;
    }
  }

  /// Bu oturumda bilekliğe en son yazılan liste. Bileklik etiketi ASCII
  /// tutar ve kapalı kaydın türünü saklamaz; geri okurken bu liste eşlenir.
  List<Reminder> _written = const [];

  /// Hatırlatıcılar okunamadı.
  bool remindersFailed = false;

  /// Hatırlatıcı listesinin tamamını bilekliğe yazar (0x23 eskilerin yerine
  /// geçer). Bileklik kabul etmezse eski liste kalır ve false döner.
  Future<bool> saveReminders(List<Reminder> next) async {
    final before = reminders;
    if (!isConnected || before == null) return false;
    if (next.length > Reminder.maxCount) return false;
    reminders = List.unmodifiable(next);
    notifyListeners();
    try {
      await _client.setReminders(next);
      _written = List.unmodifiable(next);
      return true;
    } catch (_) {
      reminders = before;
      notifyListeners();
      return false;
    }
  }

  /// Bağlantıyı bozmadan ayarları yeniden okur (ayar ekranındaki "Tekrar dene").
  Future<void> reloadDeviceSettings() async {
    if (isConnected) await _loadDeviceSettings();
  }

  /// Bir türün otomatik ölçüm ayarını bilekliğe yazar. Bileklik kabul
  /// etmezse eski ayar kalır ve false döner.
  Future<bool> saveAutoMeasure(AutoMeasureConfig config) async {
    if (!isConnected) return false;
    final before = autoMeasure;
    autoMeasure = {...autoMeasure, config.type: config};
    notifyListeners();
    try {
      await _client.setAutoMeasure(config);
      settingsFailed = false;
      return true;
    } catch (_) {
      autoMeasure = before;
      notifyListeners();
      return false;
    }
  }

  /// Takma algılamasını açar ya da kapatır; bağlı değilse bir sonraki
  /// bağlantıda yazılır.
  Future<bool> setWearDetection(bool enabled) async {
    wearDetection = enabled;
    notifyListeners();
    if (!isConnected) return true;
    try {
      await _client.setWearDetection(enabled);
      return true;
    } catch (_) {
      wearDetection = !enabled;
      notifyListeners();
      return false;
    }
  }

  void _onWear(WearEvent e) {
    final s = spot;
    if (s == null) return;
    switch (e) {
      case WearChanged(:final worn):
        s.offWrist = !worn;
      case WearMotion():
        s.motionTick = s.ticks;
      case WearMeasureStarted() || WearAck():
        return;
    }
    notifyListeners();
  }

  /// Bileklikten son birkaç saniyede anlık veri ya da herhangi bir paket
  /// (pil, saat, geçmiş kaydı…) geldi mi. Geliyorsa
  /// bileklik konuşuyordur; geçmiş kayıtlarının alınamaması "iletişim
  /// kurulamadı" diye gösterilmez, yalnızca tanılama kaydına yazılır.
  /// [since] verilirse o andan beri gelen her paket de sayılır (uzun süren
  /// bir eşitlemenin başından beri).
  bool _heardRecently({DateTime? since}) {
    final now = DateTime.now();
    bool recent(DateTime? t) =>
        t != null &&
        (now.difference(t) < liveGrace || (since != null && t.isAfter(since)));
    return recent(lastUpdate) || recent(_client.lastHeard);
  }

  /// Anlık verinin "bileklik konuşuyor" sayıldığı süre.
  static const liveGrace = Duration(seconds: 15);

  /// Bileklikteki geçmiş verileri depoya çeker (yalnızca yeni kayıtlar).
  Future<void> sync() async {
    if (!isConnected || syncing) return;
    syncing = true;
    final started = DateTime.now();
    error = null;
    notifyListeners();
    try {
      final result = await _sync.syncAll();
      lastSync = DateTime.now();
      for (final f in result.failed.entries) {
        log.error('senkron ${f.key} başarısız: ${f.value}');
      }
    } catch (e) {
      log.error('$e');
      // Senkron sırasında bağlantı koptuysa bağlantı durumu bunu zaten
      // gösterir; "iletişim kurulamadı" yalnızca bağlıyken ve bileklik
      // hiçbir isteğe yanıt vermediyse çıkar.
      if (isConnected && !_heardRecently(since: started)) {
        error = e.toString();
        _syncIssue = true;
      }
    }
    syncing = false;
    notifyListeners();
  }

  /// Arama sürüyor mu.
  bool scanning = false;

  /// Son aramada bulunan bileklikler.
  List<DiscoveredDevice> found = const [];

  /// Son aramanın yapılamama nedeni (Bluetooth kapalı, izin yok…); arama
  /// yapıldıysa null.
  ScanProblem? scanProblem;

  /// Yakındaki bileklikleri arar.
  Future<List<DiscoveredDevice>> scan({bool all = false}) async {
    if (scanning) return found;
    scanning = true;
    error = null;
    scanProblem = null;
    notifyListeners();
    try {
      found = await _transport.scan(all: all);
    } on ScanException catch (e) {
      scanProblem = e.problem;
      found = const [];
    } catch (e) {
      error = e.toString();
      found = const [];
    }
    scanning = false;
    notifyListeners();
    return found;
  }

  /// Aramada seçilen bilekliğe bağlanır.
  Future<void> connectTo(DiscoveredDevice device) {
    _transport.select(device);
    return connect();
  }

  /// Süren elle nabız/SpO2 ölçümü; yoksa null.
  SpotSession? spot;

  /// En son tamamlanan elle ölçüm.
  Measurement? lastSpot;

  /// Tanılama: baytları olduğu gibi gönderir; yanıt [log]'da görünür.
  Future<void> sendRaw(List<int> bytes) => _transport.send(bytes);

  /// Eşleştirmeyi unutur: bağlantı kesilir, açılışta bağlanılmaz.
  Future<void> forgetDevice() async {
    await disconnect();
    _transport.forget();
    found = const [];
    notifyListeners();
  }

  Future<void> disconnect() async {
    _userDisconnected = true;
    _reconnectTimer?.cancel();
    nextReconnect = null;
    spot?.watchdog?.cancel();
    await _transport.disconnect();
    live = null;
    autoMeasure = const {};
    reminders = null;
    allDayHeartRate = null;
    firmware = null;
    exercise = null;
    ecg = null;
    spot = null;
    notifyListeners();
  }

  Future<void> saveProfile(PersonalInfo info) async {
    error = null;
    try {
      await _client.setPersonalInfo(info);
      profile = await _client.getPersonalInfo();
    } catch (e) {
      error = e.toString();
    }
    notifyListeners();
  }

  /// Elle girilen kilo ve boyu bilekliğin kişisel bilgilerine (0x02) yazar;
  /// bileklik kalori ve mesafeyi bunlarla hesaplar. Bağlı değilse ya da
  /// yazılamazsa sessizce false döner (ölçüm telefonda yine saklanır).
  Future<bool> updateBodyInfo({double? weightKg, int? heightCm}) async {
    final p = profile;
    if (!isConnected || p == null) return false;
    final next = PersonalInfo(
      isMale: p.isMale,
      age: p.age,
      heightCm: heightCm ?? p.heightCm,
      // Bileklik tam sayı kilogram tutar (tek bayt).
      weightKg: (weightKg?.round() ?? p.weightKg).clamp(1, 255),
      stepLengthCm: p.stepLengthCm,
      mac: p.mac,
    );
    try {
      await _client.setPersonalInfo(next);
      profile = await _client.getPersonalInfo();
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Egzersizi başlatır. Bileklik başka bir modda ise false döner.
  Future<bool> startExercise(SportType type) async {
    error = null;
    try {
      final r = await _client.controlExercise(ExerciseAction.start, type);
      if (!r.ok) {
        error = 'device busy';
        issue = DeviceIssue.busy;
      } else {
        exercise = ActiveExercise(type, r.startedAt ?? DateTime.now());
      }
    } catch (e) {
      error = e.toString();
    }
    notifyListeners();
    return exercise != null;
  }

  Future<void> pauseExercise() => _setPaused(true);
  Future<void> resumeExercise() => _setPaused(false);

  Future<void> _setPaused(bool paused) async {
    final ex = exercise;
    if (ex == null) return;
    try {
      await _client.controlExercise(
        paused ? ExerciseAction.pause : ExerciseAction.resume,
        ex.type,
      );
      ex.paused = paused;
    } catch (e) {
      error = e.toString();
    }
    notifyListeners();
  }

  /// Kullanıcı hareketsizlik uyarısında "devam et" dedi.
  void dismissExercisePrompt() {
    exercise?.prompt = null;
    notifyListeners();
  }

  Future<void> stopExercise() async {
    final ex = exercise;
    if (ex == null) return;
    // Bileklik yanıt vermezse "Bitir" takılı kalmasın.
    try {
      await _client
          .controlExercise(ExerciseAction.end, ex.type)
          .timeout(exerciseTimeout);
    } catch (e) {
      error = e.toString();
    }
    await _finishExercise(ex);
  }

  /// Egzersizi bitirirken bileklikten yanıt ve geçmiş için en uzun bekleme.
  static const exerciseTimeout = Duration(seconds: 8);

  Future<void> _finishExercise(ActiveExercise ex) async {
    // "Bitir" ile bilekliğin bitti bildirimi üst üste gelebilir.
    if (ex.finishing) return;
    ex.finishing = true;
    exercise = null;
    lastWorkout = null;
    notifyListeners();
    // Bileklik biten egzersizi 0x5C geçmişine yazar; oradan çekiyoruz.
    // Senkron sürüyorsa ya da kayıt gelmezse egzersiz, süren ölçümlerden
    // kaydedilir; özet ekranı hiçbir durumda beklemede kalmaz.
    if (!syncing) {
      try {
        await _sync.workouts().timeout(exerciseTimeout * 2);
      } catch (e) {
        error = e.toString();
      }
    }
    var w = store
        .workoutsBetween(
          ex.startedAt.subtract(const Duration(minutes: 1)),
          DateTime.now().add(const Duration(days: 1)),
        )
        .firstOrNull;
    if (w == null) {
      w = ex.toWorkout(DateTime.now());
      store.addWorkouts([w]);
    }
    lastWorkout = w;
    notifyListeners();
  }

  void _onExercise(ExerciseEvent e) {
    final ex = exercise;
    if (ex == null) return;
    switch (e) {
      case ExerciseLive():
        ex.live = e;
        if (e.heartRate > 0) ex.heartRates.add(e.heartRate);
      case ExerciseInactive():
        ex.prompt = e;
      case ExerciseEnded():
        ex.endedByDevice = true;
        unawaited(_finishExercise(ex));
        return;
    }
    notifyListeners();
  }

  /// EKG ölçümünü başlatır. Bileklik [seconds] boyunca ham veri gönderir.
  /// EKG ölçümünü başlatır.
  ///
  /// Bileklik parmak elektroda değince veri göndermeye başlar (üreticinin
  /// uygulaması bu süreye "kalibrasyon" diyor). Sayaç ilk örnek gelince
  /// başlar; [waitForSignal] içinde hiç veri gelmezse ölçüm "sinyal yok"
  /// ile biter. [invert]: bileklik sağ bilekteyse dalga ters çıkar
  /// (I. derivasyon), çizim ve kayıt için çevrilir (gerçek cihazda
  /// doğrulanacak).
  Future<bool> startEcg({
    int seconds = 30,
    bool invert = false,
    Duration waitForSignal = const Duration(seconds: 60),
  }) async {
    if (ecg != null) return true;
    error = null;
    lastEcg = null;
    final session = EcgSession(DateTime.now(), seconds, invert: invert);
    ecg = session;
    notifyListeners();
    try {
      await _client.startEcg(seconds: seconds);
      session.watchdog = Timer(waitForSignal, () {
        if (ecg == session && session.samples.isEmpty) {
          log.error('EKG: ${waitForSignal.inSeconds} sn içinde veri gelmedi');
          _completeEcg(session);
        }
      });
    } catch (e) {
      error = e.toString();
      ecg = null;
      notifyListeners();
      return false;
    }
    return true;
  }

  Future<void> cancelEcg() async {
    final session = ecg;
    if (session == null) return;
    session.watchdog?.cancel();
    ecg = null;
    notifyListeners();
    try {
      await _client.stopEcg();
    } catch (_) {}
  }

  void _onEcg(EcgPacket p) {
    final session = ecg;
    if (session == null) return;
    final now = DateTime.now();
    if (session.firstSample == null) {
      session.firstSample = now;
      log.event('EKG: ilk veri geldi (${p.samples.length} örnek/paket)');
    }
    session.samples.addAll(
      session.invert ? [for (final v in p.samples) -v] : p.samples,
    );
    session.updateRate(now);
    // Paketler kesilirse (parmak kalktı, ölçüm bitti) beklemeden bitir.
    session.watchdog?.cancel();
    session.watchdog = Timer(const Duration(seconds: 5), () {
      if (ecg == session) _completeEcg(session);
    });
    if (session.samples.length >= session.target) {
      _completeEcg(session);
    } else {
      notifyListeners();
    }
  }

  Future<void> _completeEcg(EcgSession session) async {
    session.watchdog?.cancel();
    ecg = null;
    final samples = session.samples.length > session.target
        ? session.samples.sublist(0, session.target)
        : session.samples;
    final rate = session.rate;
    if (samples.isNotEmpty) {
      log.event('EKG bitti: ${samples.length} örnek, $rate Hz');
    }
    if (samples.length >= rate * 5) {
      final s = EcgSummary.analyze(samples, rate);
      final r = EcgRecording(
        start: session.firstSample ?? session.start,
        sampleRate: rate,
        samples: List.unmodifiable(samples),
        averageHeartRate: s.averageHeartRate,
        minHeartRate: s.minHeartRate,
        maxHeartRate: s.maxHeartRate,
        sdnn: s.sdnn,
        beats: s.peaks.length,
      );
      store.addEcg(r);
      lastEcg = r;
    } else {
      error = 'no ECG signal';
      issue = DeviceIssue.noEcgSignal;
    }
    notifyListeners();
    try {
      await _client.stopEcg();
    } catch (_) {}
  }

  /// Elle nabız ya da SpO2 ölçümü başlatır ([type] heartRate ya da spo2).
  /// Bileklik [seconds] boyunca saniyede bir değer gönderir; EKG ya da
  /// egzersiz sürüyorsa başlamaz.
  Future<bool> startSpot(MetricType type, {int seconds = 30}) async {
    if (spot != null) return true;
    error = null;
    if (ecg != null || exercise != null) {
      issue = DeviceIssue.busy;
      notifyListeners();
      return false;
    }
    lastSpot = null;
    final session = SpotSession(type, DateTime.now(), seconds);
    spot = session;
    notifyListeners();
    try {
      await _client.startSpot(session.mode, seconds: seconds);
      // Bitiş paketi PDF'te yok; süre ve 10 sn pay sonunda kendimiz bitiririz
      // (gerçek cihazda doğrulanacak).
      session.watchdog = Timer(Duration(seconds: seconds + 10), () {
        if (spot == session) _completeSpot(session);
      });
    } catch (e) {
      error = e.toString();
      spot = null;
      notifyListeners();
      return false;
    }
    return true;
  }

  Future<void> cancelSpot() async {
    final session = spot;
    if (session == null) return;
    session.watchdog?.cancel();
    spot = null;
    notifyListeners();
    try {
      await _client.stopSpot(session.mode);
    } catch (_) {}
  }

  void _onSpot(SpotSession session, RealtimeData d) {
    session.ticks++;
    final v = session.type == MetricType.spo2 ? d.spo2 : d.heartRate;
    if (v > 0) session.readings.add(v);
    if (session.ticks >= session.seconds) {
      _completeSpot(session);
    } else {
      notifyListeners();
    }
  }

  Future<void> _completeSpot(SpotSession session) async {
    session.watchdog?.cancel();
    spot = null;
    final value = session.result;
    if (value != null) {
      final m = Measurement(session.type, DateTime.now(), value.toDouble());
      store.addMeasurements([m]);
      lastSpot = m;
    } else {
      error = 'no reading';
      issue = DeviceIssue.noSpotSignal;
    }
    notifyListeners();
    try {
      await _client.stopSpot(session.mode);
    } catch (_) {}
  }

  @override
  void dispose() {
    _disposed = true;
    _reconnectTimer?.cancel();
    spot?.watchdog?.cancel();
    ecg?.watchdog?.cancel();
    _ecgSub.cancel();
    _wearSub.cancel();
    _stateSub.cancel();
    _realtimeSub.cancel();
    _exerciseSub.cancel();
    _client.dispose();
    super.dispose();
  }
}

/// Bileklikte süren egzersizin uygulamadaki görünümü.
class ActiveExercise {
  ActiveExercise(this.type, this.startedAt);

  final SportType type;
  final DateTime startedAt;
  bool paused = false;
  bool endedByDevice = false;
  ExerciseLive? live;

  /// Kullanıcının seçtiği süre hedefi (dakika); yoksa null.
  int? goalMinutes;
  final heartRates = <int>[];

  /// Bilekliğin "uzun süredir hareketsizsiniz" uyarısı; kullanıcı yanıtlayınca null olur.
  ExerciseInactive? prompt;

  Duration get elapsed => Duration(seconds: live?.durationSeconds ?? 0);

  int? get averageHeartRate => heartRates.isEmpty
      ? null
      : (heartRates.reduce((a, b) => a + b) / heartRates.length).round();

  /// Bitirme bir kez işlenir.
  bool finishing = false;

  /// Bileklik geçmişe kayıt yazmadıysa egzersiz, son anlık veriden
  /// kaydedilir. Anlık veri hiç gelmediyse süre başlangıçtan [now]'a kadar.
  Workout toWorkout(DateTime now) {
    final l = live;
    final seconds = l != null && l.durationSeconds > 0
        ? l.durationSeconds
        : now.difference(startedAt).inSeconds;
    final km = l?.distanceKm ?? 0;
    return Workout(
      type: type,
      start: startedAt,
      duration: Duration(seconds: seconds),
      steps: l?.steps ?? 0,
      distanceKm: km,
      calories: l?.calories ?? 0,
      averageHeartRate: averageHeartRate ?? 0,
      pace: km > 0.01 ? Duration(seconds: (seconds / km).round()) : null,
    );
  }
}

/// Süren EKG ölçümü.
class EcgSession {
  EcgSession(this.start, this.seconds, {this.invert = false});

  final DateTime start;
  final int seconds;
  final bool invert;
  final samples = <int>[];
  Timer? watchdog;

  /// İlk örneğin geldiği an; o zamana kadar bileklik "kalibrasyon" yapar.
  DateTime? firstSample;

  /// Örnekleme hızı. Belgede yok; 250 Hz ile başlanır, 3 sn veri gelince
  /// gelen örnek sayısından ölçülüp yaygın bir değere yuvarlanır.
  int rate = ecgSampleRate;

  bool get waiting => firstSample == null;
  int get target => seconds * rate;
  double get progress => (samples.length / target).clamp(0, 1);
  Duration get remaining =>
      Duration(seconds: (seconds - samples.length ~/ rate).clamp(0, seconds));

  static const _commonRates = [100, 125, 128, 200, 250, 256, 300, 500, 512];

  void updateRate(DateTime now) {
    final first = firstSample;
    if (first == null) return;
    final ms = now.difference(first).inMilliseconds;
    if (ms < 3000) return;
    rate = snapSampleRate(samples.length * 1000 / ms);
  }

  /// Ölçülen hızı en yakın yaygın değere yuvarlar (%15 içindeyse).
  static int snapSampleRate(double measured) {
    var best = _commonRates.first;
    for (final r in _commonRates) {
      if ((r - measured).abs() < (best - measured).abs()) best = r;
    }
    return (best - measured).abs() <= best * 0.15
        ? best
        : measured.round().clamp(50, 2000);
  }
}

/// Süren elle nabız ya da SpO2 ölçümü. Bileklik saniyede bir anlık veri
/// gönderir; her paket bir saniye sayılır.
class SpotSession {
  SpotSession(this.type, this.start, this.seconds);

  final MetricType type;
  final DateTime start;
  final int seconds;
  int ticks = 0;

  /// Sıfır olmayan okumalar; sensör oturana kadar 0 gelir.
  final readings = <int>[];
  Timer? watchdog;

  MeasureMode get mode =>
      type == MetricType.spo2 ? MeasureMode.spo2 : MeasureMode.heartRate;

  double get progress => (ticks / seconds).clamp(0, 1);
  Duration get remaining => Duration(seconds: max(0, seconds - ticks));

  /// Bileklik çıkarılmış görünüyor (0x86 02 00).
  bool offWrist = false;

  /// Hareket uyarısının geldiği saniye; birkaç saniye ekranda kalır.
  int? motionTick;
  bool get moving => motionTick != null && ticks - motionTick! < 5;

  /// En son okunan değer; ekranda canlı gösterilir.
  int? get latest => readings.isEmpty ? null : readings.last;

  /// Son 10 okumanın ortancası; tek tük sıçramalar sonucu bozmaz.
  int? get result {
    if (readings.isEmpty) return null;
    final last = readings.sublist(max(0, readings.length - 10))..sort();
    return last[last.length ~/ 2];
  }
}
