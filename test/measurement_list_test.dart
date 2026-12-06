import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/data/models.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/format.dart';
import 'package:bileklik/ui/screens/measurement_list_screen.dart';
import 'package:bileklik/ui/screens/metric_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Ayrıntılı ölçüm verileri listesi. `EKRAN=1` ile ayrıca
/// `test/ekran/olcum-listesi/` altına ekran görüntüleri yazar:
///
/// ```sh
/// EKRAN=1 flutter test --update-goldens test/measurement_list_test.dart
/// ```
final _shots = Platform.environment['EKRAN'] == '1';

final _today = () {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day);
}();

/// Görüntüdeki gibi 12:45'ten geriye nabız değerleri.
const _pulse = [
  (12, 45, 79),
  (12, 42, 70),
  (12, 40, 78),
  (12, 30, 67),
  (12, 20, 75),
  (12, 10, 69),
  (12, 2, 75),
  (12, 0, 77),
  (11, 50, 52),
  (11, 40, 97),
  (11, 30, 79),
  (11, 20, 69),
  (11, 10, 72),
  (11, 0, 74),
];

MemoryHealthStore _store() {
  final at = _today;
  return MemoryHealthStore()..addMeasurements([
    // Eski önce eklenir; liste yine de en yenisini üstte göstermeli.
    for (final (h, m, v) in _pulse.reversed)
      Measurement(
        MetricType.heartRate,
        at.add(Duration(hours: h, minutes: m)),
        v.toDouble(),
      ),
    for (final (h, s, d) in [(8, 118, 76), (13, 124, 81)]) ...[
      Measurement(
        MetricType.systolic,
        at.add(Duration(hours: h)),
        s.toDouble(),
      ),
      Measurement(
        MetricType.diastolic,
        at.add(Duration(hours: h)),
        d.toDouble(),
      ),
    ],
    // Dünden bir ölçüm: haftalık görünümde gün başlığı çıkmalı.
    Measurement(
      MetricType.heartRate,
      at.subtract(const Duration(hours: 2)),
      64,
    ),
  ]);
}

Future<ByteData> _bytes(String path) async =>
    ByteData.sublistView(await File(path).readAsBytes());

Future<void> _loadFonts() async {
  final manrope = FontLoader('Manrope');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    manrope.addFont(_bytes('assets/fonts/Manrope-$w.ttf'));
  }
  await manrope.load();
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons = File(
      '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (icons.existsSync()) {
      await (FontLoader('MaterialIcons')..addFont(_bytes(icons.path))).load();
    }
  }
  final arabic = File('build/NotoSansArabic.ttf');
  if (arabic.existsSync()) {
    await (FontLoader('Noto Sans Arabic')..addFont(_bytes(arabic.path))).load();
  }
}

Future<DeviceController> _app(
  WidgetTester tester, {
  String lang = 'tr',
  Size size = const Size(1170, 2532),
  MemoryHealthStore? store,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final device = FakeDevice(random: Random(1));
  addTearDown(device.dispose);
  final controller = DeviceController(device, store: store ?? _store());
  await tester.pumpWidget(
    BileklikApp(
      controller: controller,
      settings: AppSettings.memory(language: lang),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

void _push(WidgetTester tester, Widget screen) => unawaited(
  tester
      .state<NavigatorState>(find.byType(Navigator).first)
      .push(MaterialPageRoute<void>(builder: (_) => screen)),
);

Future<void> _shot(WidgetTester tester, String name) async {
  await tester.pumpAndSettle();
  if (!_shots) return;
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('ekran/olcum-listesi/$name.png'),
  );
}

MeasurementListScreen _day(MetricType type, {MetricType? secondary}) =>
    MeasurementListScreen(
      type: type,
      secondary: secondary,
      start: _today,
      end: _today.add(const Duration(days: 1)),
      rangeText: dayMonth(_today),
    );

void main() {
  setUpAll(() async {
    if (_shots) await _loadFonts();
  });

  test('en yenisi önce, tansiyon aynı zamanlı eşlenir', () {
    final t = DateTime(2026, 12, 6, 12);
    final list = MeasurementListScreen.readingsFor(
      [
        Measurement(MetricType.systolic, t, 120),
        Measurement(MetricType.systolic, t.add(const Duration(hours: 1)), 130),
      ],
      [Measurement(MetricType.diastolic, t, 80)],
    );
    expect(list.map((r) => r.value), [130, 120]);
    expect(list.map((r) => r.second), [null, 80]);
  });

  testWidgets('nabız listesi: değer, birim ve saat; en yenisi üstte', (
    tester,
  ) async {
    await _app(tester);
    _push(tester, _day(MetricType.heartRate));
    await _shot(tester, 'nabiz-tr');
    expect(find.text('Ayrıntılı Ölçüm Verileri'), findsOneWidget);
    expect(find.textContaining('14 ölçüm'), findsOneWidget);
    final first = tester.getTopLeft(find.text(ltr('79')).first);
    final second = tester.getTopLeft(find.text(ltr('70')));
    expect(first.dy, lessThan(second.dy));
    expect(find.text('12:45'), findsOneWidget);
    expect(find.text('atım/dakika'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tansiyon "118/76 mmHg" olarak eşlenir', (tester) async {
    await _app(tester);
    _push(tester, _day(MetricType.systolic, secondary: MetricType.diastolic));
    await _shot(tester, 'tansiyon-tr');
    expect(find.text(ltr('124/81')), findsOneWidget);
    expect(find.text(ltr('118/76')), findsOneWidget);
    expect(find.text('mmHg'), findsNWidgets(2));
  });

  testWidgets('veri yoksa boş durum', (tester) async {
    await _app(tester, store: MemoryHealthStore());
    _push(tester, _day(MetricType.spo2));
    await _shot(tester, 'bos-tr');
    expect(find.textContaining('Bu dönem için ölçüm yok'), findsOneWidget);
  });

  testWidgets('hafta görünümünde gün başlıkları', (tester) async {
    await _app(tester);
    _push(
      tester,
      MeasurementListScreen(
        type: MetricType.heartRate,
        start: _today.subtract(const Duration(days: 3)),
        end: _today.add(const Duration(days: 1)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('15 ölçüm'), findsOneWidget);
    expect(find.text(ltr('64')), findsNothing); // dünkü, aşağıda
    await tester.scrollUntilVisible(
      find.text(ltr('64')),
      400,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text(ltr('64')), findsOneWidget);
  });

  testWidgets('ayrıntı ekranından açılır', (tester) async {
    await _app(tester);
    _push(tester, const MetricDetailScreen(type: MetricType.heartRate));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Ayrıntılı ölçüm verileri'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Ayrıntılı ölçüm verileri'));
    await tester.pumpAndSettle();
    expect(find.text('Ayrıntılı Ölçüm Verileri'), findsOneWidget);
  });

  for (final lang in ['en', 'ar', 'de']) {
    testWidgets('nabız listesi $lang', (tester) async {
      await _app(tester, lang: lang);
      _push(tester, _day(MetricType.heartRate));
      await _shot(tester, 'nabiz-$lang');
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('küçük ekran ve büyük yazıda taşmaz', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _app(tester, lang: 'de', size: const Size(960, 1920));
    _push(tester, _day(MetricType.respiratoryRate));
    await tester.pumpAndSettle();
    _push(tester, _day(MetricType.heartRate));
    await _shot(tester, 'kucuk-buyuk-yazi-de');
    expect(tester.takeException(), isNull);
  });
}
