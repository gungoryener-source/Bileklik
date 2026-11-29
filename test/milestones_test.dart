import 'dart:async';
import 'dart:math';

import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/data/models.dart';
import 'package:bileklik/data/wear_days.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/device/protocol/history.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/screens/home_screen.dart';
import 'package:bileklik/ui/screens/milestones_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// [wake] gününden önceki gece 23:00'te başlayan, [minutes] dakikalık uyku.
SleepSession _night(DateTime wake, int minutes, {int awake = 0}) =>
    SleepSession(DateTime(wake.year, wake.month, wake.day - 1, 23), [
      for (var i = 0; i < minutes; i++)
        i < awake ? SleepStage.awake : SleepStage.light,
    ]);

void main() {
  final now = DateTime(2026, 11, 28, 12);

  group('geçerli gün', () {
    test('4 saatlik ana uyku 1 gün; kısa uyku ve şekerleme sayılmaz', () {
      final store = MemoryHealthStore()
        ..addSleep([
          _night(DateTime(2026, 11, 28), 300), // sayılır
          _night(DateTime(2026, 11, 27), 239), // 4 saatin altı
          _night(DateTime(2026, 11, 26), 260, awake: 30), // uyanık düşülür
          _night(DateTime(2026, 11, 25), 240), // tam sınır
          // Öğleden sonra uzun "şekerleme" değil: 3 saatten kısa ve gündüz.
          SleepSession(
            DateTime(2026, 11, 24, 13),
            List.filled(170, SleepStage.light),
          ),
          _night(DateTime(2026, 10, 30), 420), // geçen ay
          _night(DateTime(2025, 12, 31), 420), // geçen yıl
        ]);
      final w = WearDays.of(store, now);
      expect(w.isValid(DateTime(2026, 11, 28)), isTrue);
      expect(w.isValid(DateTime(2026, 11, 27)), isFalse);
      expect(w.isValid(DateTime(2026, 11, 26)), isFalse);
      expect(w.isValid(DateTime(2026, 11, 25)), isTrue);
      expect(w.isValid(DateTime(2026, 11, 24)), isFalse);
      expect(w.total, 4);
      expect(w.thisMonth, 2);
      expect(w.thisYear, 3);
      // Kaçırılan gün toplamı silmez, yalnızca seriyi böler.
      expect(w.currentRun, 1);
      expect(w.reached, 3);
      expect(w.next, 7);
      expect(w.progressToNext, closeTo(4 / 7, 1e-9));
    });

    test('bugün henüz yoksa seri dünden sayılır; hiç veri yoksa sıfır', () {
      final store = MemoryHealthStore()
        ..addSleep([
          for (var i = 1; i <= 8; i++) _night(DateTime(2026, 11, 28 - i), 420),
        ]);
      final w = WearDays.of(store, now);
      expect(w.currentRun, 8);
      expect(w.total, 8);
      expect(w.reached, 7);
      expect(w.next, 14);

      final empty = WearDays.of(MemoryHealthStore(), now);
      expect(empty.total, 0);
      expect(empty.reached, isNull);
      expect(empty.next, 3);
    });

    test('bütün eşikler açılınca sıradaki yok', () {
      final store = MemoryHealthStore()
        ..addSleep([
          for (var i = 0; i < 1000; i++)
            _night(DateTime(2026, 11, 28 - i), 300),
        ]);
      final w = WearDays.of(store, now);
      expect(w.total, 1000);
      expect(w.reached, 1000);
      expect(w.next, isNull);
      expect(w.progressToNext, 1);
    });
  });

  for (final lang in ['tr', 'en', 'ar', 'de']) {
    testWidgets('$lang: kilometre taşları dar ekran ve büyük yazıda taşmaz', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2160); // 360 x 720 dp
      tester.view.devicePixelRatio = 3;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      final store = MemoryHealthStore()
        ..addSleep([
          for (final d in [28, 27, 26, 24, 20, 3])
            _night(DateTime(2026, 11, d), 400),
        ]);
      final device = FakeDevice(random: Random(3));
      final controller = DeviceController(device, store: store);
      await tester.pumpWidget(
        BileklikApp(
          controller: controller,
          settings: AppSettings.memory(language: lang),
        ),
      );
      await tester.pumpAndSettle();
      unawaited(
        tester
            .state<NavigatorState>(find.byType(Navigator).first)
            .push(
              MaterialPageRoute<void>(
                builder: (_) => MilestonesScreen(now: now),
              ),
            ),
      );
      await tester.pumpAndSettle();
      expect(find.text('6'), findsWidgets);
      expect(tester.takeException(), isNull);
      final list = find.byType(Scrollable).last;
      for (var i = 0; i < 12; i++) {
        await tester.drag(list, const Offset(0, -300));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      device.dispose();
    });
  }

  testWidgets('takvimde sayılan gün okunur; önceki aya geçilir', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final store = MemoryHealthStore()
      ..addSleep([
        _night(DateTime(2026, 11, 27), 400),
        _night(DateTime(2026, 10, 5), 400),
      ]);
    final device = FakeDevice(random: Random(3));
    final controller = DeviceController(device, store: store);
    await tester.pumpWidget(BileklikApp(controller: controller));
    await tester.pumpAndSettle();
    unawaited(
      tester
          .state<NavigatorState>(find.byType(Navigator).first)
          .push(
            MaterialPageRoute<void>(builder: (_) => MilestonesScreen(now: now)),
          ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Kasım 2026'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'27 Kasım, sayıldı')), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp(r'26 Kasım, sayılmadı')),
      findsOneWidget,
    );
    expect(
      find.text('Geçerli gün: 2. “İlk adım” rozetine 1 gün kaldı.'),
      findsOneWidget,
    );
    // Bu ay son ay: ileri gidilmez.
    final next = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.chevron_right),
    );
    expect(next.onPressed, isNull);
    await tester.tap(find.byTooltip('Önceki ay'));
    await tester.pumpAndSettle();
    expect(find.text('Ekim 2026'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'5 Ekim, sayıldı')), findsOneWidget);
    device.dispose();
  });

  testWidgets('Ana Sayfa üst çubuğu: seri rozeti, tartı ve eşleştirme', (
    tester,
  ) async {
    final n = DateTime.now();
    HomeScreen.clock = () => DateTime(n.year, n.month, n.day, 12);
    addTearDown(() => HomeScreen.clock = DateTime.now);
    tester.view.physicalSize = const Size(1080, 2340); // 360 dp
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final today = DateTime(n.year, n.month, n.day);
    final store = MemoryHealthStore()
      ..addSleep([
        for (var i = 0; i < 4; i++)
          _night(DateTime(today.year, today.month, today.day - i), 400),
      ]);
    final device = FakeDevice(random: Random(3));
    final controller = DeviceController(device, store: store);
    await tester.pumpWidget(BileklikApp(controller: controller));
    await tester.pumpAndSettle();

    // Seri rozeti geçerli gün sayısını gösterir ve Kilometre taşlarını açar.
    await tester.tap(find.bySemanticsLabel(RegExp('4 geçerli gün')));
    await tester.pumpAndSettle();
    expect(find.text('Kilometre taşları'), findsOneWidget);
    expect(find.text('Takılan gün'), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();

    // Tartı simgesi elle kilo girişini açar.
    await tester.tap(find.byTooltip('Kilo ve vücut ölçümü ekle'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsWidgets);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    // Eşleşmiş bileklik yokken çip eşleştirme girişini, oradan aramayı açar.
    expect(find.byTooltip('Bileklik eşleştir'), findsOneWidget);
    await tester.tap(find.byTooltip('Bileklik eşleştir'));
    await tester.pumpAndSettle();
    expect(find.text('Bileklik eşleştirme'), findsOneWidget);
    await tester.tap(find.text('Aramayı başlat'));
    await tester.pumpAndSettle();
    expect(find.text('Bileklik eşleştirme'), findsOneWidget);
    expect(find.byTooltip('QR kodu tara'), findsWidgets);
    expect(find.text('1 cihaz bulundu'), findsOneWidget);
    await tester.tap(find.text('Bağlan'));
    await tester.pumpAndSettle();
    expect(controller.isConnected, isTrue);
    // Bağlıyken çip bileklik ayrıntılarını açar.
    expect(find.byTooltip('Bileklik ayrıntıları'), findsOneWidget);
    await controller.disconnect();
    device.dispose();
  });
}
