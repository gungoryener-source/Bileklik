import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:bileklik/data/community.dart';
import 'package:bileklik/data/connections.dart';
import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/data/models.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/screens/email_account_screen.dart';
import 'package:bileklik/ui/screens/language_screen.dart';
import 'package:bileklik/ui/screens/personal_info_screen.dart';
import 'package:bileklik/ui/screens/profile_setup_screen.dart';
import 'package:bileklik/ui/screens/welcome_screen.dart';
import 'package:bileklik/ui/widgets/cam/cam.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// 1x1 PNG.
final _png = Uint8List.fromList([
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, //
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0D, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0xF8, 0xCF, 0xC0, 0xF0,
  0x1F, 0x00, 0x05, 0x00, 0x01, 0xFF, 0x89, 0x99, 0x3D, 0x1D, 0x00, 0x00,
  0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

class _App {
  _App(this.controller, this.settings, this.connections, this.community);
  final DeviceController controller;
  final AppSettings settings;
  final FakeConnectionServer connections;
  final FakeCommunityServer community;
}

Future<_App> _open(
  WidgetTester tester, {
  String language = 'tr',
  Size size = const Size(1080, 2340),
  double textScale = 1,
  AppSettings? settings,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 3;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  final store = MemoryHealthStore()
    ..addMeasurements([
      Measurement(MetricType.heartRate, DateTime(2026, 11, 1, 9), 72),
      Measurement(MetricType.weight, DateTime(2026, 11, 1, 8), 81.4),
    ]);
  final app = _App(
    DeviceController(
      FakeDevice(
        random: Random(5),
        realtimeInterval: const Duration(seconds: 30),
      ),
      store: store,
    ),
    settings ?? AppSettings.memory(language: language),
    FakeConnectionServer(latency: const Duration(milliseconds: 10)),
    FakeCommunityServer(
      latency: const Duration(milliseconds: 10),
      acceptDelay: null,
      random: Random(1),
    ),
  );
  await tester.pumpWidget(
    BileklikApp(
      controller: app.controller,
      settings: app.settings,
      connections: app.connections,
      community: app.community,
    ),
  );
  await tester.pumpAndSettle();
  final tabs = find.descendant(
    of: find.byType(GlassNavBar),
    matching: find.byType(Pressable),
  );
  await tester.tap(tabs.at(3));
  await tester.pumpAndSettle();
  await tester.tap(find.byType(ProfileAvatar).first);
  await tester.pumpAndSettle();
  expect(find.byType(PersonalInfoScreen), findsOneWidget);
  return app;
}

/// Profil'in en altındaki Çıkış yap; soru sorulmaz. Kişisel bilgilerde
/// çıkış yok.
Future<void> _signOut(WidgetTester tester) async {
  await _scrollTo(tester, find.text('Hesabı sil'));
  expect(find.text('Çıkış yap'), findsNothing);
  tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  await tester.pumpAndSettle();
  await tester.scrollUntilVisible(find.text('Çıkış yap'), 200);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Çıkış yap'));
  await tester.pumpAndSettle();
  expect(find.byType(AlertDialog), findsNothing);
}

/// Çıkıştan sonraki giriş ekranında "Giriş yap": önce dil, sonra sahte
/// servise (kod 123456) e-postayla giriş.
Future<void> _emailLogin(
  WidgetTester tester, {
  required String expectEmail,
  String? email,
}) async {
  expect(find.byType(WelcomeScreen), findsOneWidget);
  await tester.tap(find.widgetWithText(GlowButton, 'Giriş yap'));
  await tester.pumpAndSettle();
  // Önce dil seçilir; e-posta ekranı doğrudan gelmez.
  expect(find.byType(LanguageScreen), findsOneWidget);
  expect(find.byType(EmailLoginScreen), findsNothing);
  await tester.scrollUntilVisible(find.text('Devam'), 200);
  await tester.tap(find.text('Devam'));
  await tester.pumpAndSettle();
  expect(find.byType(EmailLoginScreen), findsOneWidget);
  // Çıkış yapılan adres hazır gelir.
  expect(find.widgetWithText(TextField, expectEmail), findsOneWidget);
  if (email != null) await tester.enterText(find.byType(TextField), email);
  await tester.tap(find.text('Kod gönder'));
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField), '123456');
  await tester.pump();
  await tester.tap(find.widgetWithText(GlowButton, 'Giriş yap'));
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

Future<void> _scrollTo(WidgetTester tester, Finder f) async {
  await tester.scrollUntilVisible(
    f,
    200,
    scrollable: find
        .descendant(
          of: find.byType(PersonalInfoScreen),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.pumpAndSettle();
}

void main() {
  tearDown(() {
    PersonalInfoScreen.photoPickerOverride = null;
    PersonalInfoScreen.closeAppOverride = null;
  });

  testWidgets('boş alanlar "Ekle" der; bilgiler girilir ve profilde görünür', (
    tester,
  ) async {
    PersonalInfoScreen.photoPickerOverride = (_) async => _png;
    final app = await _open(tester);
    final s = app.settings;

    // Kilo elle girilen son ölçümden gelir; diğerleri boş.
    expect(find.text('81.4 kg'), findsOneWidget);
    expect(find.text('Ekle'), findsNWidgets(5));
    expect(find.text('Yalnızca bu telefonda'), findsOneWidget);
    expect(find.textContaining('geri alınamaz'), findsOneWidget);

    await tester.tap(find.text('Profil resmini değiştir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Galeriden seç'));
    await tester.pumpAndSettle();
    expect(s.photo, _png);

    await tester.tap(find.text('Takma ad'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '  Yener  ');
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(s.nickname, 'Yener');
    expect(find.text('Yener'), findsOneWidget);

    await tester.tap(find.text('Cinsiyet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Erkek'));
    await tester.pumpAndSettle();
    expect(s.sex, Sex.male);

    await tester.tap(find.text('Boy'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '300');
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(find.text('80 ile 250 arasında olmalı'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '172');
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(s.heightCm, 172);
    expect(find.text('172 cm'), findsOneWidget);

    await s.setBirthDate(DateTime(1980, 10, 10));
    await tester.pumpAndSettle();
    expect(find.text('10 Ekim 1980'), findsOneWidget);
    // Yalnızca e-posta boş kalır.
    expect(find.text('Ekle'), findsOneWidget);

    // Profil menüsü resmi, takma adı ve özeti gösterir.
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();
    expect(find.text('Yener'), findsOneWidget);
    final age = ageOn(DateTime(1980, 10, 10), DateTime.now());
    expect(find.text('$age yaş · 172 cm · 81 kg'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ProfileAvatar),
        matching: find.byType(Image),
      ),
      findsOneWidget,
    );
  });

  testWidgets('bileklik bağlıyken cinsiyet ve boy bilekliğe yazılır', (
    tester,
  ) async {
    final app = await _open(tester);
    final c = app.controller;
    // Bağlantı sahte saatle (runAsync bu ortamda takılıyor).
    unawaited(c.connect());
    for (var i = 0; i < 20 && c.profile == null; i++) {
      await tester.pump(const Duration(milliseconds: 500));
    }
    await tester.pumpAndSettle();
    expect(c.profile, isNotNull);

    await tester.tap(find.text('Cinsiyet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kadın'));
    await tester.pumpAndSettle();
    expect(c.profile!.isMale, isFalse);

    await tester.tap(find.text('Boy'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '166');
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(c.profile!.heightCm, 166);
    expect(c.profile!.weightKg, 81);

    unawaited(c.disconnect());
    await tester.pumpAndSettle();
  });

  testWidgets('Ana Sayfa sağ üstteki çıkış: e-posta yoksa soru sormadan '
      'çıkar, hesap telefonda kalır', (tester) async {
    final app = await _open(tester);
    final s = app.settings;
    await s.setPortalToken('anahtar');
    final id = s.patientId;
    var closed = 0;
    PersonalInfoScreen.closeAppOverride = () async => closed++;
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();
    final tabs = find.descendant(
      of: find.byType(GlassNavBar),
      matching: find.byType(Pressable),
    );
    await tester.tap(tabs.at(0));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Çıkış yap'));
    await tester.pumpAndSettle();
    // E-posta uyarısı ya da onay yok; Android'de uygulama kapanır.
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(EmailAccountScreen), findsNothing);
    expect(closed, 1);
    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(s.languageChosen, isFalse);
    // Hesap silinmedi: aynı kimlik ve anahtar; "Başla" ile sürer.
    expect(s.signedOut, isFalse);
    expect(s.signedOutEmail, isNull);
    expect(s.patientId, id);
    expect(s.portalToken, 'anahtar');
  });

  testWidgets('Çıkış yap: hesap bağı kesilir, "Devam" eski hesaba dönmez, '
      'yeni hesap önceki verileri siler', (tester) async {
    final app = await _open(tester);
    final s = app.settings;
    await s.setNickname('Yener');
    await s.setAccountEmail('yener@example.com');
    await s.setPortalToken('eski-anahtar');
    await s.setRecoveryCode('KURTARMA');
    final oldId = s.patientId;

    var closed = 0;
    PersonalInfoScreen.closeAppOverride = () async => closed++;
    await _signOut(tester);
    // Android'de (testlerin varsayılan platformu) uygulama kapanır; açılınca
    // amblemli giriş ekranı gelir, e-posta ekranı değil.
    expect(closed, 1);
    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.byType(BrandMark), findsOneWidget);
    expect(find.byType(EmailLoginScreen), findsNothing);
    expect(find.byType(PersonalInfoScreen), findsNothing);
    expect(s.languageChosen, isFalse);
    // Oturum ve kimlik telefondan kalktı; veriler duruyor.
    expect(s.portalToken, isNull);
    expect(s.recoveryCode, isNull);
    expect(s.accountEmail, isNull);
    expect(s.signedOut, isTrue);
    expect(s.signedOutEmail, 'yener@example.com');
    expect(s.nickname, 'Yener');
    expect(app.controller.store.latest(MetricType.heartRate), isNotNull);
    // Ayrı "çıkış yaptınız" kartı yok.
    expect(find.textContaining('hesabından çıkış yaptınız'), findsNothing);

    // "Yeni hesap aç": önce dil, sonra onay; sessizce eski hesaba dönmez.
    await tester.tap(find.widgetWithText(TextButton, 'Yeni hesap aç'));
    await tester.pumpAndSettle();
    expect(find.byType(LanguageScreen), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Devam'), 200);
    await tester.tap(find.text('Devam'));
    await tester.pumpAndSettle();
    expect(find.text('Yeni hesap açılsın mı?'), findsOneWidget);
    await tester.tap(find.text('Vazgeç'));
    await tester.pumpAndSettle();
    expect(find.byType(LanguageScreen), findsOneWidget);
    expect(s.languageChosen, isFalse);

    await tester.tap(find.text('Devam'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Yeni hesap aç'));
    await tester.pumpAndSettle();
    expect(find.byType(LanguageScreen), findsNothing);
    expect(find.byType(WelcomeScreen), findsNothing);
    expect(s.languageChosen, isTrue);
    expect(s.signedOutEmail, isNull);
    expect(s.signedOut, isFalse);
    expect(s.nickname, isNull);
    expect(s.accountEmail, isNull);
    expect(s.patientId, isNot(oldId));
    expect(app.controller.store.latest(MetricType.heartRate), isNull);
    // Telefondaki yeni kişiye bilgileri yeniden sorulur.
    expect(s.profileAsked, isFalse);
    expect(find.byType(ProfileSetupScreen), findsOneWidget);
  });

  for (final lang in ['tr', 'ar', 'de']) {
    testWidgets('$lang: çıkış sonrası ilk açılış ekranı küçük ekranda, büyük '
        'yazıda taşmaz', (tester) async {
      final settings = AppSettings.memory(language: lang);
      await settings.setAccountEmail(
        'cok.uzun.bir.eposta.adresi.ornegi@ornek-kurum-adi.example.com',
      );
      await settings.signOut();
      // 360 x 640 dp.
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 3;
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(
        BileklikApp(
          controller: DeviceController(
            FakeDevice(random: Random(5)),
            store: MemoryHealthStore(),
          ),
          settings: settings,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(WelcomeScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
      // Dil seçimi de taşmaz.
      await tester.ensureVisible(find.byType(GlowButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(GlowButton));
      await tester.pumpAndSettle();
      expect(find.byType(LanguageScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Çıkıştan sonra aynı e-postayla giriş: kaldığı yerden sürer', (
    tester,
  ) async {
    final app = await _open(tester);
    final s = app.settings;
    await s.setNickname('Yener');
    await s.setAccountEmail('yener@example.com');
    final oldId = s.patientId;

    await _signOut(tester);
    await _emailLogin(tester, expectEmail: 'yener@example.com');

    expect(find.byType(LanguageScreen), findsNothing);
    expect(find.text('Hesabınız bu telefona alındı.'), findsOneWidget);
    expect(s.languageChosen, isTrue);
    expect(s.signedOutEmail, isNull);
    expect(s.accountEmail, 'yener@example.com');
    expect(s.patientId, oldId);
    expect(s.nickname, 'Yener');
    // Aynı hesaba dönüşte bilgiler yeniden sorulmaz.
    expect(find.byType(ProfileSetupScreen), findsNothing);
    expect(app.controller.store.latest(MetricType.heartRate), isNotNull);
  });

  testWidgets('Çıkıştan sonra başka hesaba giriş: önceki veriler silinir', (
    tester,
  ) async {
    final app = await _open(tester);
    final s = app.settings;
    await s.setNickname('Yener');
    await s.setAccountEmail('yener@example.com');
    final oldId = s.patientId;

    await _signOut(tester);
    await _emailLogin(
      tester,
      expectEmail: 'yener@example.com',
      email: 'baska@example.com',
    );

    expect(s.languageChosen, isTrue);
    expect(s.accountEmail, 'baska@example.com');
    expect(s.patientId, isNot(oldId));
    expect(s.nickname, isNull);
    expect(app.controller.store.latest(MetricType.heartRate), isNull);
    expect(find.byType(ProfileSetupScreen), findsOneWidget);
    expect(
      find.textContaining('önceki hesabın bu telefondaki verileri silindi'),
      findsOneWidget,
    );
  });

  testWidgets('Hesabı sil: onay sözcüğü yazılmadan silinmez; sonra her şey '
      'silinir', (tester) async {
    final app = await _open(tester);
    final c = app.controller;
    await app.settings.setNickname('Yener');
    await app.settings.setHeight(172);
    // Sahte sunucunun gecikmesi sahte saatle geçer.
    Future<T> later<T>(Future<T> f) async {
      await tester.pump(const Duration(seconds: 1));
      return f;
    }

    final offer = await later(
      app.connections.lookup(FakeConnectionServer.doctorCode),
    );
    await later(app.connections.connect(offer!, {ShareScope.heartRate}));
    await later(app.community.createGroup('Aile'));
    expect(app.connections.connections, isNotEmpty);
    expect([
      ...app.community.myGroups,
      ...app.community.joinedGroups,
    ], isNotEmpty);

    await _scrollTo(tester, find.text('Hesabı sil'));
    await tester.tap(find.text('Hesabı sil'));
    await tester.pumpAndSettle();
    expect(find.text('Hesabınız silinsin mi?'), findsOneWidget);
    final button = find.widgetWithText(FilledButton, 'Kalıcı olarak sil');
    expect(tester.widget<FilledButton>(button).onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'SIL');
    await tester.pump();
    // Noktasız I da kabul edilir (klavyede İ olmayabilir).
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);
    await tester.enterText(find.byType(TextField), 'silme');
    await tester.pump();
    expect(tester.widget<FilledButton>(button).onPressed, isNull);

    // Vazgeçince hiçbir şey silinmez.
    await tester.tap(find.text('Vazgeç'));
    await tester.pumpAndSettle();
    expect(app.settings.nickname, 'Yener');

    await tester.tap(find.text('Hesabı sil'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'sil');
    await tester.pump();
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(c.store.latest(MetricType.heartRate), isNull);
    expect(c.store.latest(MetricType.weight), isNull);
    expect(app.settings.nickname, isNull);
    expect(app.settings.heightCm, isNull);
    expect(app.settings.languageChosen, isFalse);
    expect(app.connections.connections, isEmpty);
    expect(app.community.myGroups, isEmpty);
    expect(app.community.joinedGroups, isEmpty);
    expect(c.hasPairedDevice, isFalse);
  });

  for (final (lang, word, deleteLabel) in [
    ('en', 'DELETE', 'Delete account'),
    ('ar', 'حذف', 'حذف الحساب'),
    ('de', 'LÖSCHEN', 'Konto löschen'),
  ]) {
    testWidgets(
      '$lang: küçük ekranda, büyük yazıda taşmaz; onay sözcüğü $word',
      (tester) async {
        await _open(
          tester,
          language: lang,
          size: const Size(960, 1920),
          textScale: 1.3,
        );
        await AppSettingsTestHook.longName(tester);
        expect(tester.takeException(), isNull);
        await _scrollTo(tester, find.text(deleteLabel));
        expect(tester.takeException(), isNull);

        // Onay sözcüğü dile göre; küçük harfle de olur.
        await tester.tap(find.text(deleteLabel));
        await tester.pumpAndSettle();
        final button = find.byType(FilledButton);
        expect(tester.widget<FilledButton>(button).onPressed, isNull);
        await tester.enterText(find.byType(TextField), word.toLowerCase());
        await tester.pump();
        expect(tester.widget<FilledButton>(button).onPressed, isNotNull);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('e-postayla kayıt: kod gönderilir, doğrulanır, kaldırılır', (
    tester,
  ) async {
    final app = await _open(tester);
    await tester.tap(find.text('E-posta'));
    await tester.pumpAndSettle();
    expect(find.text('E-postayla kayıt'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'yanlis');
    await tester.tap(find.text('Kod gönder'));
    await tester.pumpAndSettle();
    expect(find.text('Geçerli bir e-posta adresi yazın.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'dolu@example.com');
    await tester.tap(find.text('Kod gönder'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Bu e-posta başka bir hesaba bağlı.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'yener@example.com');
    await tester.tap(find.text('Kod gönder'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.textContaining('yener@example.com adresine'), findsOneWidget);
    expect(find.textContaining('kod 123456'), findsOneWidget);
    final verify = find.widgetWithText(GlowButton, 'Doğrula');
    expect(tester.widget<GlowButton>(verify).onTap, isNull);

    await tester.enterText(find.byType(TextField), '111111');
    await tester.pump();
    await tester.tap(verify);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Kod yanlış ya da süresi doldu.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    await tester.tap(verify);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(app.settings.accountEmail, 'yener@example.com');
    expect(find.text('Doğrulandı'), findsOneWidget);

    // Kişisel bilgilerde görünür.
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();
    expect(find.text('yener@example.com'), findsOneWidget);

    await tester.tap(find.text('yener@example.com'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('E-postayı kaldır'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'E-postayı kaldır'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(app.settings.accountEmail, isNull);
    expect(find.text('Kod gönder'), findsOneWidget);
  });

  testWidgets('ilk açılışta e-postayla giriş', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final settings = AppSettings.memory(languageChosen: false);
    await tester.pumpWidget(
      BileklikApp(
        controller: DeviceController(
          FakeDevice(random: Random(5)),
          store: MemoryHealthStore(),
        ),
        settings: settings,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(WelcomeScreen), findsOneWidget);
    await tester.tap(find.text('Hesabım var: e-postayla giriş yap'));
    await tester.pumpAndSettle();
    // Önce dil: İngilizce seçilince e-posta ekranı da İngilizce gelir.
    expect(find.byType(LanguageScreen), findsOneWidget);
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Continue'), 200);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in with email'), findsOneWidget);
    expect(settings.languageChosen, isFalse);
    // Vazgeçip geri dönülürse giriş ekranı kalır.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Türkçe'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Devam'), 200);
    await tester.tap(find.text('Devam'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'yener@example.com');
    await tester.tap(find.text('Kod gönder'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.textContaining('Bu adres bir hesaba bağlıysa'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    await tester.tap(find.widgetWithText(GlowButton, 'Giriş yap'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    // Giriş yapılınca seçilen dil kaydedilir, uygulama açılır.
    expect(find.byType(LanguageScreen), findsNothing);
    expect(settings.languageChosen, isTrue);
    expect(find.text('Hesabınız bu telefona alındı.'), findsOneWidget);
    expect(settings.accountEmail, 'yener@example.com');
  });
}

/// Uç durum yardımcıları.
abstract final class AppSettingsTestHook {
  static AppSettings settingsOf(BuildContext context) =>
      (context.findAncestorWidgetOfExactType<BileklikApp>()!).settings;

  /// Çok uzun takma ad satırı taşırmaz.
  static Future<void> longName(WidgetTester tester) async {
    final s = settingsOf(tester.element(find.byType(PersonalInfoScreen)));
    await s.setNickname('Muhammed Abdurrahman Bin Abdülaziz Al-Saud Ölçer');
    await s.setHeight(250);
    await s.setBirthDate(DateTime(1906, 12, 31));
    await tester.pumpAndSettle();
  }
}
