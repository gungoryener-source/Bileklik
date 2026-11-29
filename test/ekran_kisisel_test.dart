import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/data/models.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/screens/email_account_screen.dart';
import 'package:bileklik/ui/screens/personal_info_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Kişisel bilgiler, "Hesabı sil" ve "Çıkış yap" görüntüleri: yalnızca
/// `EKRAN=1` ile çalışır (bkz. ekran_goruntusu_test.dart).
///
/// ```sh
/// EKRAN=1 flutter test --update-goldens test/ekran_kisisel_test.dart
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
    matchesGoldenFile('ekran/kisisel/$name.png'),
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

  for (final lang in ['tr', 'ar']) {
    testWidgets('kişisel bilgiler $lang', skip: !_enabled, (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final store = MemoryHealthStore()
        ..addMeasurements([
          Measurement(MetricType.weight, DateTime(2026, 11, 20, 8), 78.6),
        ]);
      final controller = DeviceController(
        FakeDevice(random: Random(7)),
        store: store,
      );
      final settings = AppSettings.memory(language: lang);
      await tester.pumpWidget(
        BileklikApp(controller: controller, settings: settings),
      );
      await tester.pumpAndSettle();

      _push(tester, const PersonalInfoScreen());
      await _shot(tester, 'bos-$lang');

      await settings.setNickname(lang == 'ar' ? 'سارة' : 'Yener');
      await settings.setBirthDate(DateTime(1980, 10, 10));
      await settings.setSex(lang == 'ar' ? Sex.female : Sex.male);
      await settings.setHeight(172);
      await _shot(tester, 'dolu-$lang');

      await tester.tap(find.byIcon(Icons.logout));
      await _shot(tester, 'cikis-$lang');
      await tester.tap(find.byType(TextButton));
      await tester.pumpAndSettle();

      await tester.tap(find.text(lang == 'ar' ? 'حذف الحساب' : 'Hesabı sil'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextField),
        lang == 'ar' ? 'حذف' : 'SİL',
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      FocusManager.instance.primaryFocus?.unfocus();
      await _shot(tester, 'hesap-sil-$lang');
    });
  }

  testWidgets('e-posta ekranları tr', skip: !_enabled, (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final settings = AppSettings.memory(languageChosen: false);
    await tester.pumpWidget(
      BileklikApp(
        controller: DeviceController(
          FakeDevice(random: Random(7)),
          store: MemoryHealthStore(),
        ),
        settings: settings,
      ),
    );
    await _shot(tester, 'ilk-acilis-giris');
    await settings.setLanguage('tr');
    await tester.pumpAndSettle();
    _push(tester, const EmailAccountScreen());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'yener@example.com');
    await tester.tap(find.text('Kod gönder'));
    await tester.pump(const Duration(seconds: 1));
    await tester.enterText(find.byType(TextField), '123456');
    FocusManager.instance.primaryFocus?.unfocus();
    await _shot(tester, 'eposta-kod');
    await tester.tap(find.text('Doğrula'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 5));
    await _shot(tester, 'eposta-bagli');
  });
}
