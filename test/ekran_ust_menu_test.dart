import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/screens/home_screen.dart';
import 'package:bileklik/ui/screens/milestones_screen.dart';
import 'package:bileklik/ui/screens/pairing_screen.dart';
import 'package:bileklik/ui/widgets/cam/cam.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Ana Sayfa üst çubuğunun açtığı ekranların görüntüleri: yalnızca
/// `EKRAN=1` ile çalışır (bkz. ekran_goruntusu_test.dart).
///
/// ```sh
/// EKRAN=1 flutter test --update-goldens test/ekran_ust_menu_test.dart
/// ```
final _enabled = Platform.environment['EKRAN'] == '1';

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

Future<void> _shot(WidgetTester tester, String name) async {
  await tester.pumpAndSettle();
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('ekran/ust-menu/$name.png'),
  );
}

void _push(WidgetTester tester, Widget screen) => unawaited(
  tester
      .state<NavigatorState>(find.byType(Navigator).first)
      .push(MaterialPageRoute<void>(builder: (_) => screen)),
);

void main() {
  setUpAll(() async {
    if (_enabled) await _loadFonts();
  });
  setUp(() {
    final n = DateTime.now();
    HomeScreen.clock = () => DateTime(n.year, n.month, n.day, 12);
  });
  tearDown(() => HomeScreen.clock = DateTime.now);

  for (final lang in ['tr', 'ar']) {
    testWidgets('üst menü ekranları $lang', skip: !_enabled, (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final device = FakeDevice(
        random: Random(7),
        realtimeInterval: const Duration(minutes: 30),
      );
      final controller = DeviceController(device, store: MemoryHealthStore());
      await tester.pumpWidget(
        BileklikApp(
          controller: controller,
          settings: AppSettings.memory(language: lang),
        ),
      );
      // Bağlantı sahte saatle (runAsync bu ortamda takılıyor).
      unawaited(controller.connect());
      await tester.pumpAndSettle();
      await _shot(tester, 'ana-ust-$lang');
      _push(tester, const MilestonesScreen());
      await _shot(tester, 'kilometre-1-$lang');
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -620));
      await _shot(tester, 'kilometre-2-$lang');
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -700));
      await _shot(tester, 'kilometre-3-$lang');
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -900));
      await _shot(tester, 'kilometre-4-$lang');
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();
      unawaited(controller.disconnect());
      await tester.pumpAndSettle();
      _push(tester, const PairingIntroScreen());
      await _shot(tester, 'eslestirme-1-$lang');
      await tester.tap(find.byType(GlowButton));
      await _shot(tester, 'eslestirme-2-$lang');
      device.dispose();
    });
  }
}
