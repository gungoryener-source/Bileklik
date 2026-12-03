import 'dart:io';
import 'dart:math';

import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/screens/profile_setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// İlk açılıştaki "Sizi tanıyalım" sayfasının görüntüleri: yalnızca
/// `EKRAN=1` ile çalışır (bkz. ekran_goruntusu_test.dart).
///
/// ```sh
/// EKRAN=1 flutter test --update-goldens test/ekran_ilk_bilgiler_test.dart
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
    matchesGoldenFile('ekran/ilk-bilgiler/$name.png'),
  );
}

Future<void> _open(WidgetTester tester, String lang) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    BileklikApp(
      controller: DeviceController(
        FakeDevice(random: Random(7)),
        store: MemoryHealthStore(),
      ),
      settings: AppSettings.memory(language: lang, profileAsked: false),
    ),
  );
  await tester.pumpAndSettle();
  expect(find.byType(ProfileSetupScreen), findsOneWidget);
}

Future<void> _fill(WidgetTester tester, String name) async {
  final fields = find.byType(TextFormField);
  await tester.enterText(fields.at(0), name);
  await tester.enterText(fields.at(1), '178');
  await tester.enterText(fields.at(2), '81.4');
  await tester.tap(
    find
        .descendant(
          of: find.byType(SegmentedButton<Sex>),
          matching: find.byType(Text),
        )
        .last,
  );
  FocusManager.instance.primaryFocus?.unfocus();
}

void main() {
  setUpAll(_loadFonts);

  for (final lang in ['tr', 'ar', 'en', 'de']) {
    testWidgets('bos-$lang', skip: !_enabled, (tester) async {
      await _open(tester, lang);
      await _shot(tester, 'bos-$lang');
    });
  }

  for (final lang in ['tr', 'ar']) {
    testWidgets('dolu-$lang', skip: !_enabled, (tester) async {
      await _open(tester, lang);
      await _fill(tester, lang == 'ar' ? 'يونس' : 'Yener');
      await tester.tap(find.byType(OutlinedButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text('1990'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('15').first);
      await tester.pumpAndSettle();
      await _shot(tester, 'tarih-$lang');
      await tester.tap(find.byType(TextButton).last);
      await tester.pumpAndSettle();
      await _shot(tester, 'dolu-$lang');
    });
  }

  testWidgets('hata-tr', skip: !_enabled, (tester) async {
    await _open(tester, 'tr');
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(1), '30');
    await tester.enterText(fields.at(2), '900');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.tap(find.text('Kaydet ve başla'));
    await _shot(tester, 'hata-tr');
  });
}
