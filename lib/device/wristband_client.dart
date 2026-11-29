import 'dart:async';
import 'dart:math';

import 'protocol/commands.dart';
import 'protocol/ecg.dart';
import 'protocol/exercise.dart';
import 'protocol/history.dart';
import 'protocol/packet.dart';
import 'protocol/reminders.dart';
import 'protocol/settings.dart';
import 'transport.dart';

class DeviceCommandException implements Exception {
  final int command;
  final String message;
  DeviceCommandException(this.command, this.message);

  @override
  String toString() =>
      'Komut 0x${command.toRadixString(16).padLeft(2, '0')}: $message';
}

/// Bileklik komutlarını gönderip yanıtlarını çözen katman.
///
/// Her komut için cihazın aynı komut koduyla döndüğü yanıtı bekler.
/// 0x09 anlık veri akışı ayrı bir yayın olarak sunulur.
class WristbandClient {
  WristbandClient(this.transport, {this.timeout = const Duration(seconds: 5)}) {
    _sub = transport.incoming.listen(_onData);
  }

  final DeviceTransport transport;
  final Duration timeout;
  late final StreamSubscription<List<int>> _sub;
  final _pending = <int, Completer<Packet>>{};
  final _realtime = StreamController<RealtimeData>.broadcast();

  Stream<RealtimeData> get realtime => _realtime.stream;

  final _ecg = StreamController<EcgPacket>.broadcast();

  /// 0x07 ile açılan ham EKG örnekleri.
  Stream<EcgPacket> get ecg => _ecg.stream;

  final _exercise = StreamController<ExerciseEvent>.broadcast();

  /// Egzersiz sürerken gelen 0x18 verileri ve uyarıları.
  Stream<ExerciseEvent> get exerciseEvents => _exercise.stream;

  final _wear = StreamController<WearEvent>.broadcast();

  /// Ölçüm sırasında gelen takma algılama bildirimleri (0x86).
  Stream<WearEvent> get wearEvents => _wear.stream;
  Completer<void>? _wearAck;

  /// Bileklikten herhangi bir paketin en son geldiği an. Bileklik bir
  /// şey gönderiyorsa bağlantı canlıdır; bazı komutların yanıtsız kalması
  /// "iletişim yok" demek değildir.
  DateTime? lastHeard;

  void _onData(List<int> raw) {
    if (raw.isEmpty) return;
    lastHeard = DateTime.now();
    // 0x86'nın 7. biti zaten 1; hata yanıtı sanılmasın diye önce bakılır.
    if (raw[0] == SettingsCmd.wearDetection) {
      final ack = _wearAck;
      if (ack != null && !ack.isCompleted) {
        _wearAck = null;
        ack.complete();
        return;
      }
      if (WearEvent.parse(raw) case final e?) _wear.add(e);
      return;
    }
    final command = raw[0] & 0x7F;
    if (command == ReminderCmd.set) {
      final ack = _remindersAck;
      if (ack == null || ack.isCompleted) return;
      if (raw[0] & Packet.errorBit != 0) {
        ack.completeError(
          DeviceCommandException(ReminderCmd.set, 'cihaz hata döndü'),
        );
      } else if (remindersSavedIn(raw)) {
        ack.complete();
      }
      return;
    }
    if (command == Cmd.realtime && raw.length > Packet.length) {
      _realtime.add(Decoders.realtime(raw));
      return;
    }
    if (EcgPacket.isData(raw)) {
      _ecg.add(EcgPacket.parse(raw));
      return;
    }
    if (command == ExerciseCmd.live && raw.length > 3) {
      _exercise.add(ExerciseEvent.parse(raw));
      return;
    }
    final history = _history;
    if (history != null && history.command == command) {
      history.add(raw);
      return;
    }
    final completer = _pending.remove(command);
    if (completer == null) return;
    try {
      final packet = Packet.parse(raw);
      if (packet.isError) {
        completer.completeError(
          DeviceCommandException(command, 'cihaz hata döndü'),
        );
      } else {
        completer.complete(packet);
      }
    } on FormatException catch (e) {
      completer.completeError(DeviceCommandException(command, e.message));
    }
  }

  Future<Packet> _request(Packet packet) {
    final completer = Completer<Packet>();
    _pending[packet.command]?.completeError(
      DeviceCommandException(packet.command, 'yeni istekle değiştirildi'),
    );
    _pending[packet.command] = completer;
    transport.send(packet.bytes);
    return completer.future.timeout(
      timeout,
      onTimeout: () {
        _pending.remove(packet.command);
        throw DeviceCommandException(packet.command, 'yanıt gelmedi');
      },
    );
  }

  /// 0x01: saati yazar. Yanıtın ilk baytı bilekliğin bir seferde aldığı en
  /// büyük paket boyudur (ör. F4 = 244).
  Future<void> syncTime(DateTime now) async {
    final p = await _request(Commands.setTime(now));
    final max = p.payload.isEmpty ? 0 : p.payload[0];
    if (max >= Packet.length) _deviceMaxPacket = max;
  }

  Future<DateTime> getTime() async =>
      Decoders.time(await _request(Commands.getTime()));

  Future<void> setPersonalInfo(PersonalInfo info) =>
      _request(Commands.setPersonalInfo(info));

  Future<PersonalInfo> getPersonalInfo() async =>
      Decoders.personalInfo(await _request(Commands.getPersonalInfo()));

  Future<BatteryStatus> getBattery() async =>
      Decoders.battery(await _request(Commands.batteryLevel()));

  Future<void> startRealtime() => transport.send(Commands.realtime(true).bytes);

  Future<void> stopRealtime() => _request(Commands.realtime(false));

  /// 0x19: egzersizi başlatır, duraklatır, sürdürür ya da bitirir.
  Future<ExerciseControlResult> controlExercise(
    ExerciseAction action, [
    SportType type = SportType.run,
  ]) async => ExerciseControlResult.parse(
    await _request(exerciseControl(action, type)),
  );

  /// EKG ölçümünü başlatır: önce ham veri akışı, sonra 0x28 04 01.
  Future<void> startEcg({int seconds = 30}) async {
    await _request(ecgRawSwitch(true));
    await _request(measurement(MeasureMode.ecg, start: true, seconds: seconds));
  }

  Future<void> stopEcg() async {
    await _request(measurement(MeasureMode.ecg, start: false));
    await _request(ecgRawSwitch(false));
  }

  /// 0x28 02/03: elle nabız ya da SpO2 ölçümünü başlatır. Ölçülen değer
  /// saniyede bir 0x09 anlık verisiyle gelir; anlık mod açık olmalı.
  Future<void> startSpot(MeasureMode mode, {int seconds = 30}) =>
      _request(measurement(mode, start: true, seconds: seconds));

  Future<void> stopSpot(MeasureMode mode) =>
      _request(measurement(mode, start: false));

  /// 0x2A: bir türün otomatik ölçüm ayarını yazar.
  Future<void> setAutoMeasure(AutoMeasureConfig config) =>
      _request(setAutoMeasureCommand(config));

  /// 0x2B: bir türün otomatik ölçüm ayarını okur.
  Future<AutoMeasureConfig> getAutoMeasure(AutoMeasureType type) async =>
      decodeAutoMeasure(await _request(getAutoMeasureCommand(type)), type);

  /// 0x86: takma algılamasını açar ya da kapatır. Onay paketinin gövdesi
  /// PDF'te yok; gelen ilk 0x86 paketi onay sayılır (gerçek cihazda
  /// doğrulanacak).
  Future<void> setWearDetection(bool enabled) async {
    final ack = Completer<void>();
    _wearAck = ack;
    await transport.send(wearDetectionCommand(enabled));
    await ack.future.timeout(
      timeout,
      onTimeout: () {
        if (_wearAck == ack) _wearAck = null;
        throw DeviceCommandException(
          SettingsCmd.wearDetection,
          'yanıt gelmedi',
        );
      },
    );
  }

  /// 0x04: tüm gün nabız takibi açık mı.
  Future<bool> getAllDayHeartRate() async =>
      decodeAllDayHeartRate(await _request(getBasicSettingsCommand()));

  /// 0x03: tüm gün nabız takibini açar ya da kapatır.
  Future<void> setAllDayHeartRate(bool enabled) =>
      _request(setAllDayHeartRateCommand(enabled));

  /// 0x27: bilekliğin yazılım sürümü.
  Future<FirmwareInfo> getFirmware() async =>
      FirmwareInfo.parse(await _request(Commands.firmwareVersion()));

  /// 0x57: bileklikteki hatırlatıcıları okur. Kayıtlar geçmiş verisi gibi
  /// uç uca gelir ve `57 FF` ile biter.
  Future<List<StoredReminder>> getReminders() => _exclusive(() async {
    final collector = _HistoryCollector(ReminderCmd.get, reminderRecordLength);
    _history = collector;
    try {
      await transport.send(getRemindersCommand().bytes);
      final records = await collector.wait(timeout);
      return [for (final r in records) decodeStoredReminder(r)];
    } finally {
      _history = null;
    }
  });

  /// Bilekliğin bir seferde aldığı en büyük paket; 0x01 yanıtı söyler
  /// (belgede varsayılan F4 = 244).
  int _deviceMaxPacket = 244;

  Completer<void>? _remindersAck;

  /// 0x23: hatırlatıcı listesini bilekliğe yazar; boş listede 0x57 99 ile
  /// hepsini siler. Liste bilekliğin ve telefonun paket boyuna göre bölünür;
  /// bileklik `23 R1 23 R2 … 23 EE` ile onaylar.
  Future<void> setReminders(List<Reminder> reminders) async {
    if (reminders.isEmpty) {
      await _request(deleteRemindersCommand());
      return;
    }
    final maxPacket = min(_deviceMaxPacket, transport.maxWriteLength);
    final ack = Completer<void>();
    final previous = _remindersAck;
    if (previous != null && !previous.isCompleted) {
      previous.completeError(
        DeviceCommandException(ReminderCmd.set, 'yeni istekle değiştirildi'),
      );
    }
    _remindersAck = ack;
    for (final part in setRemindersCommand(reminders, maxPacket: maxPacket)) {
      await transport.send(part);
    }
    try {
      await ack.future.timeout(
        timeout,
        onTimeout: () {
          throw DeviceCommandException(ReminderCmd.set, 'yanıt gelmedi');
        },
      );
    } finally {
      if (_remindersAck == ack) _remindersAck = null;
    }
  }

  _HistoryCollector? _history;

  /// Bir geçmiş türünün [since] sonrasındaki tüm kayıtlarını çeker.
  ///
  /// Cihaz her istekte en fazla [pageSize] kayıt döner; tam sayfa gelirse
  /// "devam" moduyla sonraki sayfa istenir.
  Future<List<List<int>>> fetchHistory(
    HistoryKind kind, {
    DateTime? since,
    int pageSize = 50,
  }) => _exclusive(() async {
    final all = <List<int>>[];
    var mode = HistoryMode.read;
    try {
      while (true) {
        final collector = _HistoryCollector(kind.command, kind.recordLength);
        _history = collector;
        await transport.send(historyRequest(kind, mode, since: since).bytes);
        final page = await collector.wait(timeout);
        all.addAll(page);
        if (kind == HistoryKind.dailyTotals || page.length < pageSize) break;
        mode = HistoryMode.next;
      }
    } finally {
      _history = null;
    }
    return all;
  });

  /// Geçmiş ve hatırlatıcı okumaları aynı yanıt toplayıcıyı kullanır; aynı
  /// anda ikisi istenirse (ör. senkron sürerken egzersiz biter) ikincisi
  /// hata vermek yerine sırasını bekler.
  ///
  /// Kuyruk, o an çalışan okumanın bitişini bekleyen tamamlayıcılardır;
  /// boşta saklanan bir Future tutulmaz (test bölgesinde oluşturulan hazır
  /// bir Future, başka bir bölgede beklenince hiç tamamlanmayabilir).
  bool _historyBusy = false;
  final _historyWaiters = <Completer<void>>[];

  Future<T> _exclusive<T>(Future<T> Function() run) async {
    if (_historyBusy) {
      final turn = Completer<void>();
      _historyWaiters.add(turn);
      await turn.future;
    }
    _historyBusy = true;
    try {
      return await run();
    } finally {
      if (_historyWaiters.isEmpty) {
        _historyBusy = false;
      } else {
        _historyWaiters.removeAt(0).complete();
      }
    }
  }

  Future<void> dispose() async {
    await _sub.cancel();
    await _realtime.close();
    await _exercise.close();
    await _ecg.close();
    await _wear.close();
  }
}

class _HistoryCollector {
  _HistoryCollector(this.command, this.recordLength);

  final int command;
  final int recordLength;
  final _records = <List<int>>[];
  final _done = Completer<List<List<int>>>();

  /// Kayıtlar bitene kadar bekler. Süre her paket gelişinde yeniden
  /// başlar: bileklik uzun bir geçmişi parça parça gönderirken toplam süre
  /// [idle]'ı aşsa da veri aktıkça zaman aşımı olmaz.
  Future<List<List<int>>> wait(Duration idle) {
    _idle = idle;
    _restartTimer();
    return _done.future.whenComplete(() => _timer?.cancel());
  }

  Duration? _idle;
  Timer? _timer;

  void _restartTimer() {
    final idle = _idle;
    if (idle == null || _done.isCompleted) return;
    _timer?.cancel();
    _timer = Timer(idle, () {
      if (_done.isCompleted) return;
      _done.completeError(DeviceCommandException(command, 'yanıt gelmedi'));
    });
  }

  void add(List<int> raw) {
    if (_done.isCompleted) return;
    if (raw[0] & Packet.errorBit != 0) {
      _done.completeError(DeviceCommandException(command, 'cihaz hata döndü'));
      return;
    }
    final chunk = splitRecords(command, recordLength, raw);
    _records.addAll(chunk.records);
    if (chunk.ended) {
      _done.complete(_records);
    } else {
      _restartTimer();
    }
  }
}
