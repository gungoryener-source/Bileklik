import 'dart:async';
import 'dart:math';

import 'fake_ecg.dart';
import 'fake_history.dart';
import 'protocol/commands.dart';
import 'protocol/ecg.dart';
import 'protocol/exercise.dart';
import 'protocol/history.dart';
import 'protocol/packet.dart';
import 'protocol/reminders.dart';
import 'protocol/settings.dart';
import 'transport.dart';

/// Bileklik elde yokken onun yerine geçen sahte cihaz.
///
/// Gelen komutlara V8 API PDF'indeki biçimde yanıt verir ve anlık mod açıkken
/// gerçekçi adım, nabız ve ısı değerleri üretir; SpO2 yalnızca elle ölçüm
/// sürerken gelir. Geçmiş komutlarına
/// son 7 günün kayıtlarıyla yanıt verir.
class FakeDevice implements DeviceTransport {
  FakeDevice({
    Random? random,
    this.realtimeInterval = const Duration(seconds: 2),
    this.exerciseInterval = const Duration(seconds: 1),
    this.ecgPacketInterval = const Duration(milliseconds: 60),
    this.spotInterval = const Duration(seconds: 1),
    this.scanDelay = const Duration(milliseconds: 1500),
    this.scanProblem,
    DateTime Function()? clock,
  }) : _random = random ?? Random(),
       _clock = clock ?? DateTime.now;

  final Random _random;
  final DateTime Function() _clock;
  final Duration realtimeInterval;

  /// Aramanın süresi; gerçek BLE taraması da birkaç saniye sürer.
  final Duration scanDelay;

  /// Verilirse arama bu nedenle yapılamaz (Bluetooth kapalı, izin yok…);
  /// ekranların bu durumları testte göstermesi için. Değiştirilebilir.
  ScanProblem? scanProblem;

  /// Egzersizde 0x18 paketlerinin aralığı; her paket 1 saniyelik ilerleme sayılır.
  final Duration exerciseInterval;
  final history = FakeHistory();

  /// Her EKG paketi 15 örnek taşır; 250 Hz için 60 ms'de bir gönderilir.
  final Duration ecgPacketInterval;
  static const ecgSamplesPerPacket = 15;
  bool _ecgRaw = false;
  Timer? _ecgTimer;
  int _ecgMode = 0;

  /// Elle nabız/SpO2 ölçümünde 0x09 paketlerinin aralığı; her paket bir
  /// saniye sayılır.
  final Duration spotInterval;

  /// Ölçümün ilk saniyelerinde sensör oturana kadar değer 0 gelir.
  static const spotWarmup = 5;
  int _spotMode = 0;
  int _spotTicks = 0;
  Timer? _spotTimer;
  bool _realtimeOn = false;

  _FakeExercise? _exercise;
  Timer? _exerciseTimer;

  final _state = StreamController<DeviceConnectionState>.broadcast();
  final _incoming = StreamController<List<int>>.broadcast();
  bool _connected = false;
  Timer? _realtimeTimer;
  Duration _clockOffset = Duration.zero;

  PersonalInfo _profile = const PersonalInfo(
    isMale: true,
    age: 35,
    heightCm: 175,
    weightKg: 75,
    stepLengthCm: 70,
  );
  int _battery = 82;
  int _steps = 3200;
  int _heartRate = 72;
  double _temperature = 34.6;
  int _spo2 = 97;

  /// Otomatik ölçüm ayarları; bileklik ilk açılışta hepsini kapalı tutar
  /// (gerçek cihazın fabrika ayarı gelince doğrulanacak).
  final autoMeasure = {
    for (final t in AutoMeasureType.values)
      t: AutoMeasureConfig(type: t, enabled: false),
  };

  /// Takma algılaması açık mı (0x86).
  bool wearDetection = false;

  /// Bileklikte kayıtlı hatırlatıcılar (0x23/0x57); ilk açılışta boş.
  /// Etiketler bileklikteki gibi ASCII'dir.
  final reminders = <Reminder>[];

  /// Tüm gün nabız takibi (0x03/0x04); fabrika ayarı açık varsayıldı.
  bool allDayHeartRate = true;

  /// Parça parça gelen 0x23 yazımı.
  final _reminderWrite = <int>[];

  static const mac = [0xA1, 0xB2, 0xC3, 0xD4, 0xE5, 0xF6];

  @override
  String get name => 'JCV8 (demo)';

  @override
  Stream<DeviceConnectionState> get state => _state.stream;

  @override
  Stream<List<int>> get incoming => _incoming.stream;

  @override
  Future<List<DiscoveredDevice>> scan({bool all = false}) async {
    await Future<void>.delayed(scanDelay);
    if (scanProblem case final p?) throw ScanException(p);
    return [
      DiscoveredDevice(
        name: 'JCV8',
        address: [for (final b in mac) b.toRadixString(16).padLeft(2, '0')]
            .join(':')
            .toUpperCase(),
        rssi: -58,
      ),
    ];
  }

  @override
  int get maxWriteLength => 244;

  /// Sahte cihazda tek bileklik var; seçim bağlantıyı etkilemez.
  @override
  void select(DiscoveredDevice device) => _paired = true;

  bool _paired = false;

  @override
  bool get hasPairedDevice => _paired;

  @override
  String? get pairedId => _paired ? 'FAKE' : null;

  @override
  void forget() => _paired = false;

  @override
  Future<void> connect() async {
    _state.add(DeviceConnectionState.connecting);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (connectError case final e?) {
      _state.add(DeviceConnectionState.disconnected);
      throw e;
    }
    _connected = true;
    _state.add(DeviceConnectionState.connected);
  }

  @override
  Future<void> disconnect() async {
    _realtimeTimer?.cancel();
    _exerciseTimer?.cancel();
    _ecgTimer?.cancel();
    _spotTimer?.cancel();
    _spotMode = 0;
    _realtimeOn = false;
    _reminderWrite.clear();
    _connected = false;
    _state.add(DeviceConnectionState.disconnected);
  }

  @override
  Future<void> send(List<int> bytes) async {
    if (!_connected) throw StateError('Cihaz bağlı değil');
    // 0x23 hatırlatıcı listesi 16 bayt değildir ve birkaç yazıma bölünür;
    // `23 FF` gelince tamamlanır.
    if (bytes.isNotEmpty &&
        bytes.first == ReminderCmd.set &&
        bytes.length != Packet.length) {
      _reminderWrite.addAll(bytes);
      final n = _reminderWrite.length;
      if (n >= 2 &&
          _reminderWrite[n - 2] == ReminderCmd.set &&
          _reminderWrite[n - 1] == 0xFF) {
        final all = [..._reminderWrite];
        _reminderWrite.clear();
        scheduleMicrotask(() => _handleSetReminders(all));
      }
      return;
    }
    final Packet cmd;
    try {
      cmd = Packet.parse(bytes);
    } on FormatException {
      // Gerçek cihaz CRC hatasında komutun 7. bitini 1 yapıp boş yanıt döner.
      _reply(Packet.error(bytes.isEmpty ? 0 : bytes[0]).bytes);
      return;
    }
    if (ignoredCommands.contains(cmd.command)) return;
    scheduleMicrotask(() => _handle(cmd));
  }

  /// Yanıtsız bırakılan komutlar (ör. yazılımı o geçmiş türünü
  /// desteklemeyen bileklik). Testler için.
  final Set<int> ignoredCommands = {};

  void _handle(Packet cmd) {
    final d = cmd.payload;
    if (cmd.bytes[0] == SettingsCmd.wearDetection) {
      wearDetection = d[0] == 1;
      _replyWear(0, 0);
      return;
    }
    switch (cmd.command) {
      case SettingsCmd.setAutoMeasure:
        final type = AutoMeasureType.byCode(d[8]);
        final ok =
            type != null &&
            fromBcd(d[1]) < 24 &&
            fromBcd(d[2]) < 60 &&
            fromBcd(d[3]) < 24 &&
            fromBcd(d[4]) < 60;
        if (!ok) {
          _reply(Packet.error(SettingsCmd.setAutoMeasure).bytes);
          return;
        }
        autoMeasure[type] = AutoMeasureConfig.fromBytes(d);
        _reply(Packet.build(SettingsCmd.setAutoMeasure).bytes);
      case SettingsCmd.getAutoMeasure:
        final type = AutoMeasureType.byCode(d[0]);
        if (type == null) {
          _reply(Packet.error(SettingsCmd.getAutoMeasure).bytes);
          return;
        }
        _reply(
          Packet.build(
            SettingsCmd.getAutoMeasure,
            autoMeasure[type]!.toBytes(),
          ).bytes,
        );
      case ReminderCmd.get:
        if (d[0] == ReminderCmd.deleteAll) {
          reminders.clear();
          _reply(Packet.build(ReminderCmd.get, [ReminderCmd.deleteAll]).bytes);
          return;
        }
        // Gerçek cihaz kayıtları birkaç bildirime bölebilir; sahte cihaz
        // tek seferde gönderir. Kapalı kaydın tür baytı 0'dır.
        _reply([
          for (var i = 0; i < reminders.length; i++)
            ...encodeStoredReminder(reminders[i], index: i, readId: i),
          ReminderCmd.get,
          0xFF,
        ]);
      case Cmd.setTime:
        final deviceTime = DateTime(
          2000 + fromBcd(d[0]),
          fromBcd(d[1]),
          fromBcd(d[2]),
          fromBcd(d[3]),
          fromBcd(d[4]),
          fromBcd(d[5]),
        );
        _clockOffset = deviceTime.difference(_clock());
        _reply(Packet.build(Cmd.setTime, [0xF4]).bytes);
      case Cmd.getTime:
        final t = _clock().add(_clockOffset);
        _reply(
          Packet.build(Cmd.getTime, [
            toBcd(t.year % 100),
            toBcd(t.month),
            toBcd(t.day),
            toBcd(t.hour),
            toBcd(t.minute),
            toBcd(t.second),
            t.weekday,
            0xF4,
          ]).bytes,
        );
      case Cmd.setPersonalInfo:
        _profile = PersonalInfo(
          isMale: d[0] == 1,
          age: d[1],
          heightCm: d[2],
          weightKg: d[3],
          stepLengthCm: _profile.stepLengthCm,
        );
        _reply(Packet.build(Cmd.setPersonalInfo).bytes);
      case Cmd.getPersonalInfo:
        _reply(
          Packet.build(Cmd.getPersonalInfo, [
            _profile.isMale ? 1 : 0,
            _profile.age,
            _profile.heightCm,
            _profile.weightKg,
            _profile.stepLengthCm ?? 0,
            ...mac,
          ]).bytes,
        );
      case Cmd.batteryLevel:
        _reply(Packet.build(Cmd.batteryLevel, [_battery, 0, 0x0F, 0xA0]).bytes);
      case SettingsCmd.setBasic:
        allDayHeartRate = d[13] == AllDayHeartRate.on;
        _reply(Packet.build(SettingsCmd.setBasic).bytes);
      case SettingsCmd.getBasic:
        _reply(
          Packet.build(SettingsCmd.getBasic, [
            ...List.filled(13, 0),
            allDayHeartRate ? AllDayHeartRate.on : AllDayHeartRate.off,
          ]).bytes,
        );
      case Cmd.firmwareVersion:
        // 1.0.2.5, derleme 2026-07-31.
        _reply(
          Packet.build(Cmd.firmwareVersion, [
            0x01,
            0x00,
            0x02,
            0x05,
            0x26,
            0x07,
            0x31,
          ]).bytes,
        );
      case ExerciseCmd.control:
        _handleExercise(d);
      case EcgCmd.raw:
        _ecgRaw = d[0] == 1;
        _reply(Packet.build(EcgCmd.raw, [d[0]]).bytes);
      case EcgCmd.measure:
        _handleMeasure(d);
      case Cmd.realtime:
        _realtimeOn = d[0] == 1;
        if (_realtimeOn) {
          _emitRealtime();
          if (_spotMode == 0) _startRealtimeTimer();
        } else {
          _realtimeTimer?.cancel();
          _reply(Packet.build(Cmd.realtime).bytes);
        }
      default:
        if (HistoryKind.byCommand(cmd.command) != null) {
          history.respond(cmd, _clock().add(_clockOffset)).forEach(_reply);
        } else {
          _reply(Packet.error(cmd.command).bytes);
        }
    }
  }

  /// 0x23 uzun yazma: kayıtlar uç uca, sonda `23 FF`. Bozuk kayıtta ya da
  /// sınır aşılınca hiçbirini almaz ve hata döner.
  void _handleSetReminders(List<int> bytes) {
    final chunk = splitRecords(ReminderCmd.set, reminderRecordLength, bytes);
    final List<Reminder> next;
    try {
      if (!chunk.ended || chunk.records.length > Reminder.maxCount) {
        throw const FormatException('Eksik ya da fazla kayıt');
      }
      next = [for (final r in chunk.records) decodeReminder(r)];
    } on FormatException {
      _reply(Packet.error(ReminderCmd.set).bytes);
      return;
    }
    reminders
      ..clear()
      ..addAll(next);
    // `23 R1 23 R2 … 23 EE`: her kayıt için sıra no, sonda kaydediliyor.
    _reply([
      for (var i = 0; i < next.length; i++) ...[ReminderCmd.set, i],
      ReminderCmd.set,
      ReminderCmd.saved,
    ]);
  }

  void _startRealtimeTimer() {
    _realtimeTimer?.cancel();
    _realtimeTimer = Timer.periodic(realtimeInterval, (_) => _emitRealtime());
  }

  void _emitRealtime() {
    _steps += _random.nextInt(25);
    _heartRate = (_heartRate + _random.nextInt(7) - 3).clamp(58, 110);
    _temperature = ((_temperature + (_random.nextDouble() - 0.5) * 0.2).clamp(
      33.5,
      36.0,
    ));
    _spo2 = (_spo2 + _random.nextInt(3) - 1).clamp(94, 99);
    if (_random.nextInt(30) == 0 && _battery > 5) _battery--;

    final calories = (_steps * 0.04 * 100).round(); // kcal x 100
    final distance = (_steps * (_profile.stepLengthCm ?? 70) / 1000)
        .round(); // km x 100
    final temp = (_temperature * 10).round();
    final raw = List<int>.filled(32, 0);
    raw[0] = Cmd.realtime;
    _writeLE(raw, 1, _steps, 4);
    _writeLE(raw, 5, calories, 4);
    _writeLE(raw, 9, distance, 4);
    final warming = _spotMode != 0 && _spotTicks <= spotWarmup;
    raw[21] = warming && _spotMode == MeasureMode.heartRate.code
        ? 0
        : _heartRate;
    _writeLE(raw, 22, temp, 2);
    // SpO2 yalnızca 0x28 03 ölçümü sürerken dolar (PDF, 0x09 S1 alanı).
    raw[24] = _spotMode == MeasureMode.spo2.code && !warming ? _spo2 : 0;
    _reply(raw);
  }

  static void _writeLE(List<int> out, int offset, int value, int count) {
    for (var i = 0; i < count; i++) {
      out[offset + i] = (value >> (8 * i)) & 0xFF;
    }
  }

  void _reply(List<int> bytes) {
    if (_connected) _incoming.add(List.unmodifiable(bytes));
  }

  void _handleExercise(List<int> d) {
    final now = _clock().add(_clockOffset);
    final ex = _exercise;
    List<int> time(DateTime t) => [
      toBcd(t.year % 100),
      toBcd(t.month),
      toBcd(t.day),
      toBcd(t.hour),
      toBcd(t.minute),
      toBcd(t.second),
    ];
    void ok(bool success, DateTime t, {bool started = false}) => _reply(
      Packet.build(ExerciseCmd.control, [
        success ? 1 : 0,
        if (!started) 0,
        ...time(t),
      ]).bytes,
    );

    switch (d[0]) {
      case 1: // başlat
        if (ex != null) return ok(false, ex.start, started: true);
        final type = SportType.byCode(d[1]) ?? SportType.run;
        _exercise = _FakeExercise(type, now, _heartRate);
        _exerciseTimer?.cancel();
        _exerciseTimer = Timer.periodic(exerciseInterval, (_) => _tick());
        ok(true, now, started: true);
      case 2: // duraklat
        ex?.paused = true;
        ok(ex != null, ex?.start ?? now);
      case 3: // devam
        ex?.paused = false;
        ok(ex != null, ex?.start ?? now);
      case 4: // bitir
        if (ex != null) _finishExercise(ex);
        ok(ex != null, ex?.start ?? now);
      default: // durum sorgusu
        ok(ex != null, ex?.start ?? now);
    }
  }

  void _tick() {
    final ex = _exercise;
    if (ex == null || ex.paused) return;
    ex.seconds++;
    final (cadence, kmh, kcalPerMin) = switch (ex.type) {
      SportType.run => (2.7, 10.0, 10.5),
      SportType.cycling => (0.0, 18.0, 8.0),
      SportType.walk || SportType.hiking => (1.8, 5.2, 4.5),
      SportType.yoga => (0.0, 0.0, 3.0),
      _ => (1.5, 4.0, 7.0),
    };
    ex.steps += (cadence + _random.nextDouble() - 0.5).round().clamp(0, 5);
    ex.km += kmh / 3600;
    ex.calories += kcalPerMin / 60;
    final target = 90 + (cadence * 20).round() + (kmh * 2).round();
    ex.heartRate =
        (ex.heartRate +
                (ex.heartRate < target ? 2 : 0) +
                _random.nextInt(3) -
                1)
            .clamp(60, 185);
    ex.hrSum += ex.heartRate;

    final raw = List<int>.filled(21, 0);
    raw[0] = ExerciseCmd.live;
    raw[1] = ex.heartRate;
    _writeLE(raw, 2, ex.steps, 4);
    raw.setAll(6, FakeHistory.float32LE(ex.calories));
    _writeLE(raw, 10, ex.seconds, 4);
    raw.setAll(14, FakeHistory.float32LE(ex.km));
    _reply(raw);
  }

  void _finishExercise(_FakeExercise ex) {
    _exerciseTimer?.cancel();
    _exercise = null;
    if (ex.seconds == 0) return;
    history.addExercise(
      ex.start,
      ex.type,
      seconds: ex.seconds,
      steps: ex.steps,
      heartRate: ex.hrSum ~/ ex.seconds,
      calories: ex.calories,
      km: ex.km,
    );
  }

  /// Gerçek cihazın hareketsizlik uyarısını taklit eder (18 AA 01 / 18 AA 02).
  void simulateInactivity(int level) =>
      _reply(Packet.build(ExerciseCmd.live, [0xAA, level]).bytes);

  /// Gerçek cihazın 30 dakika hareketsizlikten sonra egzersizi bitirmesi (18 FF 02).
  void simulateAutoEnd() {
    final ex = _exercise;
    if (ex != null) _finishExercise(ex);
    _reply(Packet.build(ExerciseCmd.live, [0xFF, 2]).bytes);
  }

  void _handleMeasure(List<int> d) {
    if (d[0] == 0x80) {
      _reply(Packet.build(EcgCmd.measure, [0x80, _ecgMode]).bytes);
      return;
    }
    if (d[0] == MeasureMode.heartRate.code || d[0] == MeasureMode.spo2.code) {
      _handleSpot(d);
      return;
    }
    _ecgTimer?.cancel();
    final start = d[1] == 1;
    _ecgMode = start ? d[0] : 0;
    _reply(Packet.build(EcgCmd.measure, [d[0]]).bytes);
    if (!start || d[0] != MeasureMode.ecg.code || !_ecgRaw || ecgSilent) {
      return;
    }

    final seconds = max(30, d[3] | (d[4] << 8));
    final synth = EcgSynth(
      sampleRate: ecgSampleRate,
      heartRate: _heartRate.toDouble(),
      random: _random,
    );
    var sent = 0;
    var seq = 0;
    _ecgTimer = Timer.periodic(ecgPacketInterval, (t) {
      final raw = <int>[EcgCmd.raw, seq++ & 0xFF];
      for (var i = 0; i < ecgSamplesPerPacket; i++) {
        final v = synth.next() & 0xFFFFFF;
        raw.addAll([v & 0xFF, (v >> 8) & 0xFF, (v >> 16) & 0xFF]);
      }
      _reply(raw);
      sent += ecgSamplesPerPacket;
      if (sent >= seconds * ecgSampleRate) {
        t.cancel();
        _ecgMode = 0;
      }
    });
  }

  /// Elle nabız/SpO2: süre boyunca saniyede bir anlık veri gönderir, sonra
  /// normal anlık akışa döner. Süre 30 sn'den azsa cihaz 30 sn ölçer.
  void _handleSpot(List<int> d) {
    _spotTimer?.cancel();
    _reply(Packet.build(EcgCmd.measure, [d[0]]).bytes);
    if (d[1] != 1) {
      _endSpot();
      return;
    }
    _spotMode = d[0];
    _spotTicks = 0;
    _realtimeTimer?.cancel();
    if (wearDetection) {
      // Ölçüm başında "çıkarılmış" varsayımı, ardından takılı bilgisi.
      _replyWear(1, 0);
      _replyWear(2, 1);
    }
    final seconds = max(30, d[3] | (d[4] << 8));
    _spotTimer = Timer.periodic(spotInterval, (t) {
      _spotTicks++;
      if (_realtimeOn) _emitRealtime();
      if (_spotTicks >= seconds) _endSpot();
    });
  }

  void _replyWear(int kind, int state) {
    final bytes = List<int>.filled(Packet.length, 0);
    bytes[0] = SettingsCmd.wearDetection;
    bytes[1] = kind;
    bytes[2] = state;
    bytes[15] = Packet.crc(bytes);
    _reply(bytes);
  }

  /// Ölçüm sırasında bilekliğin çıkarılması ya da yeniden takılması.
  void simulateWorn(bool worn) {
    if (wearDetection) _replyWear(2, worn ? 1 : 0);
  }

  /// Ölçüm sırasında hareket algılandı uyarısı (0x86 03).
  void simulateMotion() {
    if (wearDetection) _replyWear(3, 0);
  }

  void _endSpot() {
    _spotTimer?.cancel();
    _spotMode = 0;
    if (_realtimeOn && _connected) _startRealtimeTimer();
  }

  /// Bileklik uzaklaştı ya da kapandı: bağlantı kendiliğinden kopar.
  void simulateDropout() {
    _realtimeTimer?.cancel();
    _realtimeOn = false;
    _connected = false;
    _state.add(DeviceConnectionState.disconnected);
  }

  /// Doğruysa EKG başlatılır ama veri gelmez (parmak elektrotta değil).
  bool ecgSilent = false;

  /// Sonraki [connect] çağrıları bu hatayla başarısız olur (null: başarılı).
  Object? connectError;

  void dispose() {
    _spotTimer?.cancel();
    _realtimeTimer?.cancel();
    _exerciseTimer?.cancel();
    _ecgTimer?.cancel();
    _state.close();
    _incoming.close();
  }
}

class _FakeExercise {
  _FakeExercise(this.type, this.start, this.heartRate);

  final SportType type;
  final DateTime start;
  bool paused = false;
  int seconds = 0;
  int steps = 0;
  double km = 0;
  double calories = 0;
  int heartRate;
  int hrSum = 0;
}
