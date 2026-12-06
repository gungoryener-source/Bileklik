import 'dart:io';
import 'dart:math';

import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/screens/welcome_screen.dart';
import 'package:bileklik/ui/widgets/cam/cam.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Amblemli giriş ekranı ve çıkıştan sonraki giriş akışının görüntüleri:
/// yalnızca `EKRAN=1` ile çalışır (bkz. ekran_goruntusu_test.dart).
///
/// ```sh
/// EKRAN=1 flutter test --update-goldens test/ekran_giris_test.dart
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
    matchesGoldenFile('ekran/giris/$name.png'),
  );
}

Future<AppSettings> _open(
  WidgetTester tester,
  String lang, {
  bool signedOut = true,
  Size size = const Size(1170, 2532),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final settings = AppSettings.memory(language: lang, languageChosen: false);
  if (signedOut) {
    await settings.setAccountEmail('yener@example.com');
    await settings.signOut();
  }
  await tester.pumpWidget(
    BileklikApp(
      controller: DeviceController(
        FakeDevice(random: Random(7)),
        store: MemoryHealthStore(),
      ),
      settings: settings,
    ),
  );
  await tester.pumpAndSettle();
  expect(find.byType(WelcomeScreen), findsOneWidget);
  return settings;
}

void main() {
  setUpAll(_loadFonts);

  for (final lang in ['tr', 'ar', 'en', 'de']) {
    testWidgets('cikis-$lang', skip: !_enabled, (tester) async {
      await _open(tester, lang);
      await _shot(tester, '1-cikis-sonrasi-$lang');
    });
  }

  testWidgets('akis-tr', skip: !_enabled, (tester) async {
    await _open(tester, 'tr');
    await tester.tap(find.text('Giriş yap'));
    await _shot(tester, '2-dil-secimi-tr');
    await tester.tap(find.text('Deutsch'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Weiter'));
    await _shot(tester, '3-eposta-de');
  });

  testWidgets('ilk-kurulum-tr', skip: !_enabled, (tester) async {
    await _open(tester, 'tr', signedOut: false);
    await _shot(tester, '0-ilk-kurulum-tr');
  });

  testWidgets('kucuk-ekran-ar', skip: !_enabled, (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _open(tester, 'ar', size: const Size(1080, 1920));
    await _shot(tester, '4-kucuk-ekran-ar');
  });

  for (final lang in ['tr', 'ar']) {
    testWidgets('profil-cikis-$lang', skip: !_enabled, (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final settings = AppSettings.memory(language: lang);
      await settings.setAccountEmail('yener@example.com');
      await tester.pumpWidget(
        BileklikApp(
          controller: DeviceController(
            FakeDevice(random: Random(7)),
            store: MemoryHealthStore(),
          ),
          settings: settings,
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find
            .descendant(
              of: find.byType(GlassNavBar),
              matching: find.byType(Pressable),
            )
            .at(3),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.byIcon(Icons.logout), 300);
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -600));
      await _shot(tester, '5-profil-cikis-$lang');
      await tester.tap(find.byIcon(Icons.logout));
      await _shot(tester, '6-cikis-onayi-$lang');
    });
  }
}
