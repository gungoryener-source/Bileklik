import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'data/assistant.dart';
import 'data/billing.dart';
import 'data/community.dart';
import 'data/connections.dart';
import 'data/email_account.dart';
import 'data/feedback.dart';
import 'data/health_platform.dart';
import 'data/health_store.dart';
import 'data/location_share.dart';
import 'data/plugin_health_platform.dart';
import 'data/portal.dart';
import 'data/secrets.dart';
import 'data/sqlite_health_store.dart';
import 'device/ble_transport.dart';
import 'device/device_log.dart';
import 'device/fake_device.dart';
import 'l10n/l10n.dart';
import 'state/app_settings.dart';
import 'state/device_controller.dart';
import 'ui/app_shell.dart';
import 'ui/format.dart';
import 'ui/screens/privacy_screen.dart';
import 'ui/screens/profile_setup_screen.dart';
import 'ui/screens/welcome_screen.dart';
import 'ui/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Uygulama sistem çubuklarının altına uzanır; çubuklar saydam.
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(camSystemOverlay);
  LicenseRegistry.addLicense(_fontLicense);
  // Açılıştaki bir adım (güvenli depo, şifreli veritabanı…) hata verir ya da
  // takılırsa uygulama açılış ekranında kalmasın; hatayı gösteren ekran açılır.
  try {
    runApp(await _start().timeout(const Duration(seconds: 20)));
  } catch (e, s) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: e, stack: s, library: 'bileklik'),
    );
    runApp(StartupErrorApp(error: e, stack: s));
  }
}

Future<Widget> _start() async {
  // Web demosu portala bağlı değilse saklanacak gizli değer yok. Portala
  // bağlıysa oturum anahtarı sayfa yenilenince kaybolmasın diye tarayıcının
  // deposunda (flutter_secure_storage web, WebCrypto ile) tutulur.
  final SecretStore secrets = kIsWeb && _portalUrl.isEmpty
      ? MemorySecretStore()
      : DeviceSecretStore();
  final settings = await AppSettings.load(secrets: secrets);
  final prefs = await SharedPreferences.getInstance();
  final real =
      _usesRealDevices &&
      !(prefs.getBool(DeviceController.demoModeKey) ?? false);
  // Telefon konumu yalnızca konum paylaşımı açıkken istenir.
  if (_isPhone) LocationSource.instance = PhoneLocationSource();
  final log = DeviceLog();
  final controller = DeviceController(
    LoggingTransport(real ? BleTransport(prefs: prefs) : FakeDevice(), log),
    store: await _openStore(secrets),
    wearDetection: settings.wearDetection,
    autoReconnect: real,
    isDemo: !real,
    log: log,
  );
  log.event(
    'uygulama açıldı: ${real ? 'gerçek bileklik' : 'demo (sahte bileklik)'}',
  );
  // Tarayıcı demosunda sahte bileklik hemen bağlanır; veriler ilk ekranda
  // görünsün. Telefonda eşleştirilmiş bileklik varsa ona bağlanılır, yoksa
  // kullanıcı eşleştirir; bağlantı koparsa kendiliğinden yeniden denenir.
  if (kIsWeb) {
    // Çıkış yapılmışsa sahte bileklik hesaba girilince bağlanır.
    if (settings.signedOutEmail == null) unawaited(controller.connect());
  } else if (real) {
    // Çıkış yapılmışsa bilekliğe hesaba yeniden girilince bağlanılır.
    if (settings.signedOutEmail == null) unawaited(controller.start());
    _lifecycle = AppLifecycleListener(onResume: controller.onResumed);
  }
  final portal = _portal(settings, controller);
  return BileklikApp(
    controller: controller,
    settings: settings,
    healthExport: _healthExport(controller),
    connections: portal?.connections,
    community: portal?.community,
    feedback: portal?.feedback,
    account: portal?.account,
    email: portal?.email,
  );
}

/// Açılış başarısız olunca gösterilen ekran: hata metni kopyalanıp bize
/// gönderilebilir.
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({super.key, required this.error, this.stack});

  final Object error;
  final StackTrace? stack;

  @override
  Widget build(BuildContext context) {
    final details = '$error\n\n${stack ?? ''}';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          final l = context.l10n;
          return Scaffold(
            body: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Text(
                    l.startupFailedTitle,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  Text(l.startupFailedBody),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () =>
                        Clipboard.setData(ClipboardData(text: details)),
                    icon: const Icon(Icons.copy),
                    label: Text(l.startupFailedCopy),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: SelectableText(
                      details,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Portal adresi: `--dart-define=PORTAL_URL=https://portal.example/`; web
/// sürümü portalın kendisinden sunuluyorsa `PORTAL_URL=same-origin`.
/// Verilmezse hekim bağlantıları sahte sunucuyla çalışır.
const _portalUrl = String.fromEnvironment('PORTAL_URL');

/// Portal adresi varsa gerçek servisler ve yükleyici; yoksa null.
({
  ConnectionService connections,
  CommunityService community,
  FeedbackService feedback,
  PortalAccountService account,
  EmailAccountService email,
})?
_portal(AppSettings settings, DeviceController controller) {
  if (_portalUrl.isEmpty) return null;
  // `same-origin`: uygulama portalın kendi adresinden sunuluyor (test
  // portalı); istekler aynı sunucuya gider.
  final base = _portalUrl == 'same-origin'
      ? Uri.base.resolve('/')
      : Uri.parse(_portalUrl.endsWith('/') ? _portalUrl : '$_portalUrl/');
  final client = PortalClient(
    baseUrl: base,
    httpClient: http.Client(),
    credentials: settings,
  );
  final service = PortalConnectionService(client);
  final community = PortalCommunityService(client);
  // Sağlık asistanı sunucudaki dil modelini (anahtar sunucuda) kullanır.
  PortalAssistantService.instance = PortalAssistantService(client);
  // Uygulama açık kaldıkça yeni ölçümleri yükler.
  PortalUploader.instance = PortalUploader(
    client: client,
    connections: service,
    community: community,
    store: controller.store,
  );
  unawaited(service.refresh().catchError((Object _) {}));
  unawaited(community.refresh().catchError((Object _) {}));
  return (
    community: community,
    connections: service,
    feedback: PortalFeedbackService(client),
    email: PortalEmailAccountService(
      client,
      onLoggedIn: () async {
        await service.refresh();
        await community.refresh();
      },
    ),
    // Hesap geri yüklenince bağlantılar yeni hesaptan gelir.
    account: PortalAccountService(
      client,
      onRecovered: () async {
        await service.refresh();
        await community.refresh();
      },
    ),
  );
}

/// Demo kipi: `flutter run --dart-define=DEMO=true` sahte bileklik ve sahte
/// sağlık platformuyla çalışır (bileklik elde yokken). Web'de her zaman demo.
const _demo = bool.fromEnvironment('DEMO');

bool get _usesRealDevices => !_demo && _isPhone;

bool get _isPhone =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// Uygulama öne gelince kopmuş bilekliğe yeniden bağlanmak için.
// ignore: unused_element
AppLifecycleListener? _lifecycle;

/// Telefonda Health Connect / Apple Health'e gerçekten yazar; demoda null
/// (BileklikApp sahte platformu kullanır).
HealthExportService? _healthExport(DeviceController controller) =>
    // Demo kipinde sahte ölçümler Health Connect'e yazılmasın.
    !controller.isDemo
    ? HealthExportService(PluginHealthPlatform(), controller.store)
    : null;

/// Manrope yazı tipinin lisansı "Lisanslar" sayfasında görünsün.
Stream<LicenseEntry> _fontLicense() async* {
  final text = await rootBundle.loadString('assets/fonts/Manrope-OFL.txt');
  yield LicenseEntryWithLineBreaks(const ['Manrope'], text);
}

/// Telefonda şifreli SQLite (SQLCipher); web demosunda (sqflite web'de yok)
/// ya da veritabanı açılamazsa bellek. Açılamama durumu raporlanır, uygulama
/// yine açılır.
Future<HealthStore> _openStore(SecretStore secrets) async {
  if (kIsWeb) return MemoryHealthStore();
  try {
    return await SqliteHealthStore.openEncrypted(
      secrets,
      onKeyLost: () => FlutterError.reportError(
        FlutterErrorDetails(
          exception: StateError(
            'veritabanı anahtarı yok; dosya yeniden kuruldu',
          ),
          library: 'bileklik',
        ),
      ),
    );
  } catch (e, s) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: e, stack: s, library: 'bileklik'),
    );
    return MemoryHealthStore();
  }
}

class BileklikApp extends StatelessWidget {
  BileklikApp({
    super.key,
    required this.controller,
    AppSettings? settings,
    CommunityService? community,
    ConnectionService? connections,
    HealthExportService? healthExport,
    FeedbackService? feedback,
    BillingService? billing,
    EmailAccountService? email,
    this.account,
  }) : settings = settings ?? AppSettings.memory(),
       // Mağaza bağlanana kadar sahte ödeme.
       billing = billing ?? FakeBillingService(),
       _emailAccount = email,
       feedback = feedback ?? FakeFeedbackService(),
       // Portal adresi verilmezse sahte sunucular.
       community = community ?? FakeCommunityServer(),
       connections = connections ?? FakeConnectionServer(),
       healthExport =
           healthExport ??
           HealthExportService(
             FakeHealthPlatform(
               kind: defaultTargetPlatform == TargetPlatform.iOS
                   ? HealthPlatformKind.appleHealth
                   : HealthPlatformKind.healthConnect,
             ),
             controller.store,
           );

  final DeviceController controller;
  final AppSettings settings;
  final CommunityService community;
  final ConnectionService connections;
  final HealthExportService healthExport;
  final FeedbackService feedback;
  final BillingService billing;

  /// Portal hesabı (kurtarma kodu); yalnızca portal adresi verildiyse.
  final PortalAccountService? account;

  final EmailAccountService? _emailAccount;

  /// E-postayla kayıt ve giriş; portal yoksa sahte (kod ekranda yazar).
  late final EmailAccountService emailAccount =
      _emailAccount ?? FakeEmailAccountService(settings);

  static final _theme = buildTheme();

  @override
  Widget build(BuildContext context) {
    return SettingsScope(
      settings: settings,
      child: DeviceScope(
        controller: controller,
        child: CommunityScope(
          service: community,
          child: ConnectionScope(
            service: connections,
            child: HealthExportScope(
              service: healthExport,
              child: FeedbackScope(
                service: feedback,
                child: AccountScope(
                  service: account,
                  child: EmailAccountScope(
                    service: emailAccount,
                    child: BillingScope(
                      service: billing,
                      child: ListenableBuilder(
                        listenable: settings,
                        builder: (context, _) => MaterialApp(
                          onGenerateTitle: (context) => context.l10n.appTitle,
                          debugShowCheckedModeBanner: false,
                          localizationsDelegates: const [
                            AppLocalizations.delegate,
                            GlobalMaterialLocalizations.delegate,
                            GlobalWidgetsLocalizations.delegate,
                            GlobalCupertinoLocalizations.delegate,
                          ],
                          // Telefonun dili desteklenmiyorsa listenin ilki (İngilizce) seçilir.
                          supportedLocales: const [
                            Locale('en'),
                            Locale('tr'),
                            Locale('ar'),
                            Locale('de'),
                          ],
                          // null: telefonun dili.
                          locale: settings.locale,
                          builder: (context, child) => LocaleSync(
                            child: DisplaySync(
                              clock: settings.clock,
                              units: settings.units,
                              child: child!,
                            ),
                          ),
                          // Tek tema: koyu Cam.
                          theme: _theme,
                          // Android'de Health Connect "neden" bağlantısı bu sayfayı
                          // açar (MainActivity.getInitialRoute).
                          routes: {
                            PrivacyScreen.routeName: (_) =>
                                const PrivacyScreen(),
                          },
                          // İlk açılışta giriş ekranından dil seçilir, sonra kişisel bilgiler
                          // sorulur (atlanabilir); ikisi de Profil'den değişir.
                          home: !settings.languageChosen
                              ? const WelcomeScreen()
                              : !settings.profileAsked
                              ? const ProfileSetupScreen()
                              : const AppShell(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
