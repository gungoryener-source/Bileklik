import 'dart:math';

import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/data/models.dart';
import 'package:bileklik/data/sync_service.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/device/protocol/history.dart';
import 'package:bileklik/device/wristband_client.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 10, 19, 15, 0);
  late FakeDevice device;
  late WristbandClient client;

  setUp(() async {
    device = FakeDevice(random: Random(1), clock: () => now);
    client = WristbandClient(device);
    await device.connect();
  });

  tearDown(() async {
    await device.disconnect();
    await client.dispose();
    device.dispose();
  });

  test('tüm sayfalar çekilir', () async {
    final rows = await client.fetchHistory(HistoryKind.heartRateDetail);
    expect(
      rows.length,
      device.history.records(HistoryKind.heartRateDetail, now).length,
    );
  });

  test('senkron depoyu doldurur, ikinci senkron tekrar eklemez', () async {
    final store = MemoryHealthStore();
    final sync = SyncService(client, store);
    await sync.syncAll();

    final week = now.subtract(const Duration(days: 7));
    int count(MetricType t) => store.measurements(t, week, now).length;
    // Kilo gibi elle girilen türler bileklikten gelmez.
    for (final t in MetricType.values.where((t) => !t.isManual)) {
      expect(count(t), greaterThan(0), reason: t.name);
    }
    expect(store.sleepBetween(week, now), isNotEmpty);
    expect(store.latest(MetricType.spo2)!.time, DateTime(2026, 10, 19, 14));

    final before = {for (final t in MetricType.values) t: count(t)};
    final sleepBefore = store.sleepBetween(week, now).length;
    await sync.syncAll();
    for (final t in MetricType.values) {
      expect(count(t), before[t], reason: t.name);
    }
    expect(store.sleepBetween(week, now).length, sleepBefore);
  });

  group('bir tür yanıtsız kalınca', () {
    const short = Duration(milliseconds: 80);

    test('diğer türler yine çekilir, yanıtsız tür sonuçta görünür', () async {
      final quick = WristbandClient(device, timeout: short);
      device.ignoredCommands.add(HistoryKind.heartRateSingle.command);
      final store = MemoryHealthStore();
      final result = await SyncService(quick, store).syncAll();
      expect(result.failed.keys, ['tek nabız (0x55)']);
      final week = now.subtract(const Duration(days: 7));
      expect(store.measurements(MetricType.steps, week, now), isNotEmpty);
      expect(store.sleepBetween(week, now), isNotEmpty);
      await quick.dispose();
    });

    test('hiçbir tür gelmezse senkron başarısız sayılır', () async {
      final quick = WristbandClient(device, timeout: short);
      device.ignoredCommands.addAll([
        for (final k in HistoryKind.values) k.command,
      ]);
      await expectLater(
        SyncService(quick, MemoryHealthStore()).syncAll(),
        throwsA(isA<SyncFailedException>()),
      );
      await quick.dispose();
    });
  });

  test('aynı anda iki geçmiş isteği sırayla yanıtlanır', () async {
    final both = await Future.wait([
      client.fetchHistory(HistoryKind.heartRateDetail),
      client.fetchHistory(HistoryKind.exercise),
      client.getReminders().then((_) => const <List<int>>[]),
    ]);
    expect(
      both[0].length,
      device.history.records(HistoryKind.heartRateDetail, now).length,
    );
    expect(
      both[1].length,
      device.history.records(HistoryKind.exercise, now).length,
    );
  });

  group('denetleyici', () {
    late DeviceController c;

    setUp(() async {
      await device.disconnect();
      device = FakeDevice(
        random: Random(1),
        clock: () => now,
        realtimeInterval: const Duration(milliseconds: 20),
      );
      c = DeviceController(
        device,
        commandTimeout: const Duration(milliseconds: 80),
      );
    });

    tearDown(() async {
      await c.disconnect();
      c.dispose();
    });

    test('anlık veri gelirken geçmiş alınamazsa uyarı çıkmaz', () async {
      device.ignoredCommands.addAll([
        for (final k in HistoryKind.values) k.command,
      ]);
      await c.connect();
      expect(c.isConnected, isTrue);
      expect(c.live, isNotNull);
      expect(c.issue, isNull);
      expect(
        c.log.entries.map((e) => e.text).join('\n'),
        contains('senkron başarısız'),
      );
    });

    test('tek türün yanıtsız kalması uyarı göstermez', () async {
      device.ignoredCommands.add(HistoryKind.spo2.command);
      await c.connect();
      expect(c.issue, isNull);
      expect(c.lastSync, isNotNull);
    });
  });
}
