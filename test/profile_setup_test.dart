import 'dart:math';

import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/data/models.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/app_shell.dart';
import 'package:bileklik/ui/screens/language_screen.dart';
import 'package:bileklik/ui/screens/profile_setup_screen.dart';
import 'package:bileklik/ui/screens/welcome_screen.dart';
import 'package:bileklik/ui/widgets/cam/cam.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<DeviceController> _pump(
  WidgetTester tester,
  AppSettings settings, {
  Size size = const Size(1080, 2340),
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 3;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  final controller = DeviceController(
    FakeDevice(random: Random(3)),
    store: MemoryHealthStore(),
  );
  await tester.pumpWidget(
    BileklikApp(controller: controller, settings: settings),
  );
  await tester.pumpAndSettle();
  return controller;
}

Finder _field(String label) => find.widgetWithText(TextFormField, label);

void main() {
  testWidgets('ilk açılış: dil, sonra kişisel bilgiler; girilenler '
      'Kişisel bilgilerle aynı yere yazılır', (tester) async {
    final settings = AppSettings.memory(languageChosen: false);
    final c = await _pump(tester, settings);
    // Amblemli giriş ekranı, "Başla", sonra dil.
    expect(find.byType(WelcomeScreen), findsOneWidget);
    await tester.tap(find.text('Başla'));
    await tester.pumpAndSettle();
    expect(find.byType(LanguageScreen), findsOneWidget);
    await tester.tap(find.text('Türkçe'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Devam'), 200);
    await tester.tap(find.text('Devam'));
    await tester.pumpAndSettle();

    expect(find.byType(ProfileSetupScreen), findsOneWidget);
    expect(find.text('Sizi tanıyalım'), findsOneWidget);
    await tester.enterText(_field('Takma ad'), '  Yener ');
    await tester.tap(find.text('Erkek'));
    await tester.enterText(_field('Boy'), '178');
    await tester.enterText(_field('Kilo'), '81,4');
    await tester.tap(find.text('Tarih seç'));
    await tester.pumpAndSettle();
    // Yıl görünümünde gelir: bir yıl, sonra gün seçilir.
    await tester.tap(find.text('1990'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('15'));
    await tester.tap(find.text('Tamam'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Kaydet ve başla'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kaydet ve başla'));
    await tester.pumpAndSettle();

    expect(find.byType(ProfileSetupScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
    expect(settings.profileAsked, isTrue);
    expect(settings.nickname, 'Yener');
    expect(settings.sex, Sex.male);
    expect(settings.heightCm, 178);
    expect(settings.birthDate?.year, 1990);
    expect(settings.birthDate?.day, 15);
    // Kilo Vücut geçmişine düşer; VKİ de hesaplanır.
    expect(c.store.latest(MetricType.weight)?.value, 81.4);
    expect(c.store.latest(MetricType.bmi)?.value, 25.7);
  });

  testWidgets('"Şimdi değil" hiçbir şey yazmadan geçer, bir daha sorulmaz', (
    tester,
  ) async {
    final settings = AppSettings.memory(profileAsked: false);
    final c = await _pump(tester, settings);
    expect(find.byType(ProfileSetupScreen), findsOneWidget);
    await tester.ensureVisible(find.text('Şimdi değil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Şimdi değil'));
    await tester.pumpAndSettle();
    expect(find.byType(AppShell), findsOneWidget);
    expect(settings.profileAsked, isTrue);
    expect(settings.nickname, isNull);
    expect(settings.heightCm, isNull);
    expect(c.store.latest(MetricType.weight), isNull);
  });

  testWidgets('aralık dışı boy ve kilo kaydedilmez', (tester) async {
    final settings = AppSettings.memory(profileAsked: false);
    await _pump(tester, settings);
    await tester.enterText(_field('Boy'), '30');
    await tester.enterText(_field('Kilo'), '900');
    await tester.ensureVisible(find.text('Kaydet ve başla'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kaydet ve başla'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileSetupScreen), findsOneWidget);
    expect(find.text('80 ile 250 arasında olmalı'), findsOneWidget);
    expect(find.text('20 ile 300 arasında olmalı'), findsOneWidget);
    expect(settings.profileAsked, isFalse);
    expect(settings.heightCm, isNull);
  });

  test(
    'eski sürümden gelen kullanıcıya sorulmaz, yeni kuruluma sorulur',
    () async {
      SharedPreferences.setMockInitialValues({'language_chosen': true});
      expect((await AppSettings.load()).profileAsked, isTrue);
      SharedPreferences.setMockInitialValues({});
      expect((await AppSettings.load()).profileAsked, isFalse);
      SharedPreferences.setMockInitialValues({
        'language_chosen': true,
        'profile_setup_asked': false,
      });
      final s = await AppSettings.load();
      expect(s.profileAsked, isFalse);
      await s.setProfileAsked();
      expect((await AppSettings.load()).profileAsked, isTrue);
      // Hesap silinince yeniden sorulur.
      await s.eraseAll();
      expect(s.profileAsked, isFalse);
      expect((await AppSettings.load()).profileAsked, isFalse);
    },
  );

  for (final lang in ['tr', 'ar', 'de', 'en']) {
    testWidgets('$lang: 320 dp ve büyük yazıda taşmaz', (tester) async {
      final settings = AppSettings.memory(language: lang, profileAsked: false);
      await _pump(
        tester,
        settings,
        size: const Size(960, 1920),
        textScale: 1.6,
      );
      expect(find.byType(ProfileSetupScreen), findsOneWidget);
      // Hata metinleri de sığmalı.
      final fields = find.byType(TextFormField);
      expect(fields, findsNWidgets(3));
      await tester.enterText(fields.at(1), '30');
      await tester.enterText(fields.at(2), '900');
      await tester.ensureVisible(find.byType(GlowButton));
      await tester.pumpAndSettle();
      // Kaydet: aralık hataları görünür.
      await tester.tap(find.byType(GlowButton), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
