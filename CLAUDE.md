# Bileklik: Claude için proje notları

JCV8 ekransız ECG bileklik için Flutter ile iOS ve Android sağlık uygulaması.
Telefonda gerçek BLE (`BleTransport`) ve gerçek Health Connect / Apple Health
kullanılır. Bileklik elde değilken `flutter run --dart-define=DEMO=true` ile
sahte bileklik (`FakeDevice`) ve sahte sağlık platformu açılır; web ve testler
her zaman sahte olanları kullanır. Ayrıntılı plan ve
ekran analizi: https://claude.ai/code/artifact/dc42487d-5b8e-412b-8e67-b0ae96220721

## Dil

- Kod yorumları, commit mesajları ve PR açıklamaları Türkçe.
- Kod adları (sınıf, değişken, dosya) İngilizce.
- Uygulama dört dilde: Türkçe (kaynak), İngilizce, Arapça (sağdan sola), Almanca.
  Ekrana yazılan her metin `lib/l10n/app_<dil>.arb` dosyalarına anahtar olarak
  eklenir ve `context.l10n.anahtar` ile okunur; koda Türkçe metin yazılmaz.
  Dört dosyaya birlikte ekleyin, sonra `flutter gen-l10n`.
- Cümleyi parçalardan birleştirmeyin; yer tutuculu tek anahtar kullanın
  (`{value}` gibi). Yüzde işareti dile göre yer değiştirir (%97 / 97% / 97٪).
- Kenar boşluğu ve hizalamada `EdgeInsetsDirectional`, `AlignmentDirectional`,
  `start`/`end` kullanın; Arapçada ekran aynalanır.

## Komutlar

```sh
flutter pub get
flutter analyze   # uyarısız geçmeli; CI aynısını çalıştırır
flutter test
```

Yalnızca değiştirdiğiniz dosyaları `dart format` ile biçimlendirin; tüm depoyu
biçimlendirmek ilgisiz farklar üretir.

## Mimari

```
UI (lib/ui)  ->  DeviceController (lib/state)  ->  WristbandClient  ->  DeviceTransport
                         |                                                 |-- BleTransport (telefon)
                         v                                                 |-- FakeDevice (demo, web, test)
                 HealthStore + SyncService (lib/data)
```

- `DeviceTransport` ham baytları taşır. `BleTransport` (flutter_blue_plus,
  `License.nonprofit`; ticari kullanımda ücretli lisans gerekir) ve `FakeDevice`
  aynı arayüzü uygular. Arama hataları `ScanException(ScanProblem)` olarak gelir;
  eşleştirilen bileklik telefonda saklanır.
- Sağlık platformu: `PluginHealthPlatform` (`health` eklentisi) gerçek,
  `FakeHealthPlatform` sahte. Uygulama yalnızca yazar.
- Kamerayla QR okuma `QrScanScreen` (mobile_scanner); testlerde
  `QrScanScreen.scannerOverride` ile kameranın yerine sahte okuyucu verilir.
- `WristbandClient` komutu gönderir, aynı komut koduyla gelen yanıtı bekler.
  Geçmiş komutları `fetchHistory` ile sayfa sayfa çekilir.
- `HealthStore` arayüzdür: telefonda `SqliteHealthStore.openEncrypted`
  (SQLCipher; anahtar `SecretStore`'da, yani Keychain/Keystore), web ve testte
  `MemoryHealthStore`. Testlerde FFI fabrikası şifrelemez, anahtar akışı aynıdır.
- Gizli değerler (veritabanı anahtarı, portal oturum anahtarı) yalnızca
  `SecretStore` içinde; `SharedPreferences`'a yazılmaz. Android yedeklemesi
  kapalıdır, sağlık verisi telefondan yedekle çıkmaz.
- Ekranlar `DeviceScope.of(context)` ile denetleyiciye, `.store` ile ölçümlere erişir.
- Telefonda taşıyıcı `LoggingTransport` ile sarılır; her paket `DeviceLog`'a
  (bellekte) yazılır ve `DiagnosticsScreen`'de görünür. Denetleyici
  `autoReconnect` açıkken eşleştirilmiş bilekliğe açılışta bağlanır, kopunca
  yeniden dener. Telefonda demo kipi `DeviceController.demoModeKey`
  tercihiyle de açılır (tanılama ekranındaki anahtar).
- Android yayın imzası `android/app/build.gradle.kts` başındaki açıklamada;
  APK `.github/workflows/android.yml` ile GitHub sürümü olarak çıkar.
- iOS `.github/workflows/ios.yml` ile macOS makinesinde derlenir: simülatörde
  açılış denemesi ve imzasız telefon derlemesi; imza gizli değerleri varsa
  TestFlight'a yükler. Adımlar ve V8 iOS SDK karşılaştırması `docs/ios-canli.md`.
- FHIR R4: `FhirExporter` (`lib/data/fhir.dart`) depodaki kayıtları Bundle'a
  çevirir (Observation + LOINC/UCUM, EKG için SampledData). Hasta kaynağı takma
  kimliklidir (`AppSettings.patientId`), ad ya da TC kimlik yazılmaz.

- EKG raporu (`EcgScreen`) aylara göre kayıtları ve `EcgFindings`
  (`lib/data/ecg_analysis.dart`) bulgularını gösterir: ritim, yüksek/düşük
  kalp hızı, AF belirtisi. Ön değerlendirmedir, tanı değildir; eşikler
  gerçek kayıtlarla ayarlanacak.
- Gece olayları `NightEvent` (`lib/data/day_summary.dart`): uyku sırasında
  düşük HRV, yüksek/düşük nabız ve SpO2 düşüşü Ana Sayfa zaman çizelgesinde
  uyanma ve uykuya dalmayla birlikte saat sırasıyla görünür. Eşikler tarama
  değeridir, gerçek kayıtlarla ayarlanacak.
- HRV ayrıntısı ve VO2 Max `lib/data/hrv_analysis.dart` (0x63 PPI'dan);
  enerji skoru, haftalık rapor ve rozetler `lib/data/progress.dart`. Rozetler
  saklanmaz, her açılışta geçmişten hesaplanır. Adım hedefi `dailyStepGoal`.
- Biyolojik yaş raporu, uyku, nabız ve adım verisinin eksiksiz olduğu 21 gün
  üst üste toplanınca açılır (`BioAgeCollection`, `lib/data/insights.dart`);
  o zamana kadar `BiologicalAgeScreen` veri toplama ilerlemesini gösterir.
- Uyku ayrıntısı `SleepAnalysis` (`lib/data/sleep_analysis.dart`): skor,
  örüntü (yatakta kalma, verimlilik, dalma süresi, uyku borcu), evre payları
  ve ideal aralıklar, uyku sırasında nabız/SpO2/HRV, şekerlemeler. Günlük
  toparlanma `DayRecovery` (`lib/data/recovery.dart`): HRV ve dinlenik nabzın
  14 günlük olağana göre durumu, uyku skoru ve stres; Ana Sayfa'daki
  "Günlük toparlanma" göstergesi `RecoveryScreen`'i açar. Olmayan veri gizlenir.
- Ana Sayfa görünümü `HomeSky` (`lib/ui/theme.dart`) renkleriyle: gökyüzü
  degradesi ve dağ (`lib/ui/widgets/home/sky.dart`), enerji kristali
  (`energy_gem.dart`) ve gezinme çubuğundaki yuvarlak AI düğmesi. Görseller
  kodla çizilir; üreticinin resim, logo ya da marka adı kullanılmaz. Üst
  çubuktaki alev rozeti takılan gün sayısıdır (`WearDays`, `lib/data/wear_days.dart`:
  en az 4 saat ana uyku = 1 geçerli gün; kaçırılan gün toplamı silmez) ve
  `MilestonesScreen`'i açar; tartı simgesi elle kilo girişi (`addBodyEntry`),
  bileklik çipi eşleşme yoksa `PairingIntroScreen`, bağlıyken `DeviceScreen`.
  Gün serisi `dataStreak`, antrenman planı `showTrainingPlan` (`training_plan.dart`,
  toparlanma düzeyine göre yoğunluk ve nabız bölgesi).
- Tüm ekranlar aynı gökyüzü paletini kullanır: `AppColors.cam` zemini
  (lacivert-mavi-gece degradesi) ve koyu yarı saydam cam kartlar `HomeSky`
  ile uyumludur. Renk değişikliği tokenlarda yapılır, ekrana sabit renk
  yazılmaz; `test/theme_test.dart` kontrastı denetler. Dağ silueti
  `CamBackground` içinde ekranın altında sabittir (kısılmış renklerle);
  kartlar yarı saydamdır, dağ kartların içinden görünür.
- Gece görünümü: 22:00-05:00 arası bugün açıksa Ana Sayfa'da enerji kristali
  yerine yıldızlı sakinleşme çağrısı çıkar (`isWindDownTime`, saat
  `HomeScreen.clock`; testler sabit saat verir). "Daha fazla bilgi"
  `BedtimeScreen`'i açar: haftalık yatma saati grafiği `BedtimeWeek`
  (`lib/data/bedtime.dart`; akşamın ilk uyku oturumu, şekerleme sayılmaz,
  ideal 23:00 ±30 dk, şimdilik sabit).
- Ayrıntılı ölçüm verileri (`MeasurementListScreen`): metrik ayrıntı
  ekranındaki "Ayrıntılı ölçüm verileri" satırı seçili dönemin tek tek
  ölçümlerini tek cam kartta, en yenisi üstte listeler ("79 atım/dakika
  12:45"); tansiyon aynı zamanlı sistolik/diastolik çiftidir, çok günlü
  dönemde gün başlıkları çıkar. Toplanan türlerde (adım, kalori, mesafe) yok.
- Günlük yük `DayStrain` (`lib/data/strain.dart`), 0–21: uyanıkken nabzın
  dinlenik nabız üstündeki payı (TRIMP benzeri), egzersizler ve adımlar;
  ideal aralık toparlanma skoruna göre. Ana Sayfa "Günlük yük" göstergesi
  `StrainScreen`'i açar. Toparlanma ve yük ekranları ortak parçaları
  (`lib/ui/widgets/score_dial.dart`: halka, açıklama, AI kartı, eğilim)
  paylaşır.
- Egzersiz raporu `WorkoutReport` (`lib/data/workout_report.dart`):
  egzersiz yükü (günlük yükle aynı TRIMP, 0–21), MET (kalori / kilo × saat),
  günün toparlanması, nabız aralığı ve bölgeler; `WorkoutDetailScreen`
  gösterir. Egzersiz bitince bileklik geçmişe kayıt yazmadıysa ya da
  senkron sürüyorsa egzersiz son anlık veriden kaydedilir
  (`ActiveExercise.toWorkout`); bitir komutu süre sınırlıdır.
- Egzersiz sekmesi (`ExerciseScreen`): toplam süre/sayı, Koşu/Bisiklet/
  Yürüyüş/Daha fazla, GPS/iç mekan seçici, süre hedefi ve GO; kayıtlar
  `WorkoutRecordsScreen`. Harita şimdilik kapalı (`CamMap.enabled = false`,
  `lib/ui/widgets/cam_map.dart`): Egzersiz'de harita yerine seçilen spor
  türünün simgesi, konum paylaşımında yalnızca liste görünür.
  google_maps_flutter paketi kaldırıldı, anahtar gerekmez. Yeniden açma ve
  Google Haritalar'a dönüş adımları `docs/harita.md`.
- Konum paylaşımı (`LocationScreen`, `lib/data/location_share.dart`):
  varsayılan kapalı, kişi/grup seçilerek açılır (`CommunityService.
  setLocationShare`), ayar bellekte (yeniden açılışta kapalı). Açıkken
  `LocationReporter` uygulama açıkken 5 dk'da bir konumu gönderir ve her
  sekmenin üstünde `LocationSharingBanner` görünür. Telefonda
  `PhoneLocationSource` (geolocator), web/testte sahte. Portal karşılığı
  henüz yok; sahte sunucuda Elif ve Ahmet konum paylaşır.
- Sağlık asistanı Vita (`AssistantScreen`, gezinme çubuğundaki AI
  düğmesi): `AssistantFacts` (`lib/data/assistant.dart`) günün özet
  sayılarını toplar. Portal ve yapay zeka rızası varsa soru portalın
  `POST /assistant` ucuna gider (`portal/lib/src/assistant.dart`, Claude API
  aracısı; `ANTHROPIC_API_KEY` yalnızca sunucuda). Yoksa ya da sunucuya
  ulaşılamazsa `offlineReply` (`lib/ui/assistant_replies.dart`) dört dilde
  anahtar sözcüklerle yanıtlar. Teşhis ve ilaç yok; acil belirtide önce 112.

- Kişisel bilgiler (`PersonalInfoScreen`, Profil menüsünün ilk satırı):
  profil resmi (image_picker, 512 px, tercihlerde base64), takma ad, doğum
  tarihi, cinsiyet, boy `AppSettings` içinde telefonda durur; bileklik
  bağlıyken yaş/cinsiyet/boy/kilo 0x02 ile yazılır. Kilo satırı
  `addBodyEntry`'yi açar. "Çıkış yap" Ana Sayfa'nın sağ üstünde ve Profil
  sekmesinin en altındadır (`confirmSignOut`; soru sormaz). E-posta bağlı
  değilse hesap telefonda kalır, yalnızca giriş ekranına dönülür
  (`AppSettings.leave`). E-posta bağlıyken gerçek çıkış (`signOut`,
  `lib/state/account_actions.dart`): portal anahtarı, kurtarma kodu, takma
  kimlik ve e-posta telefondan kalkar (`AppSettings.signedOutEmail` işareti
  kalır), ölçümler ve kişisel bilgiler silinmez. Android'de çıkıştan sonra
  uygulama kapanır (`SystemNavigator.pop`; iOS ve web'de kapanmaz). Çıkıştayken `PortalClient`
  hesap açmaz, `PortalUploader` göndermez. İlk açılışta aynı e-postayla
  giriş kaldığı yerden sürer (`finishSignIn`); başka hesaba giriş ya da
  "Yeni hesap aç" (onay ister, `startNewAccount`) önceki kişinin
  telefondaki verilerini siler. Dil seçilmemişken (ilk kurulum, çıkış,
  hesap silme) önce amblemli giriş ekranı `WelcomeScreen` gelir: "Başla" /
  "Hesabım var" ya da çıkıştan sonra "Giriş yap" / "Yeni hesap aç"; her yol
  önce dil seçimine (`LanguageScreen(next: LanguageNext…)`), sonra e-postaya
  ya da "Sizi tanıyalım"a gider; ayrı "çıkış yaptınız" kartı yoktur. Amblem `BrandMark`
  (`lib/ui/widgets/cam/brand_mark.dart`, site favicon'uyla aynı çizim);
  Android/iOS simgeleri ve web favicon'u ondan
  `AMBLEM=1 flutter test test/ekran_amblem_test.dart` ile üretilir. "Hesabı sil" (`deleteAccount`) dilin
  onay sözcüğünü (SİL/DELETE/حذف/LÖSCHEN) ister, önce portalda
  `DELETE /patients/<id>` (ulaşılamazsa telefonda hiçbir şey silinmez), sonra
  rızalar, gruplar, eşleşme, ölçümler ve tercihler silinir.
  İlk açılışta dil seçiminden sonra `ProfileSetupScreen` ("Sizi tanıyalım")
  takma ad, doğum tarihi, cinsiyet, boy ve kiloyu sorar; hepsi isteğe bağlı,
  "Şimdi değil" ile geçilir. Aynı depoya yazar (kilo `saveBodyEntry`).
  `AppSettings.profileAsked` bir kez sorulduğunu tutar; eski sürümden gelene
  sorulmaz, hesap silinince / yeni hesapta / başka hesaba girişte yeniden
  sorulur, aynı hesaba dönüşte sorulmaz.
  E-postayla kayıt (`EmailAccountScreen`, `lib/data/email_account.dart`):
  şifresiz, adrese giden 6 haneli kodla teyit (`POST /patients/email`,
  `/patients/email/verify`); yeni telefonda ilk açılıştaki "Hesabım var"
  bağlantısı `EmailLoginScreen` ile kodla girer (`/login/email`, kurtarma
  koduyla girişteki gibi anahtar değişir). Kodlar portal belleğinde
  (`EmailCodes`), 15 dk, 5 deneme, 30 sn'de bir; portal yoksa sahte servis
  (kod 123456, ekranda yazar).

## Portal (`portal/`)

Uygulama `--dart-define=PORTAL_URL=https://…/` verilirse portala bağlanır
(`lib/data/portal.dart`): ilk istekte takma kimlikle hesap açar, davet ve
rızaları ve aile gruplarını portaldan alır (`PortalCommunityService`),
yalnızca süren rızalardaki ve gruplarla paylaşılan türleri yükler. Adres
verilmezse `FakeConnectionServer` kullanılır. Telefon sürümleri adresi `PORTAL_URL`
GitHub depo değişkeninden alır (`android.yml`, `ios.yml`). Topluluk ekranları
açıkken 15 sn'de bir yenilenir (`CommunityAutoRefresh`); gruplarda görünen ad
`CommunityService.displayName`. Sunucu anahtarı tanımazsa (bellekteki test
portalı sıfırlandı) istemci hesabı bir kez yeniden açar. İki telefonla deneme
ve Render adımları `docs/topluluk-canli.md`. Hekim portalında hasta kaydı için
üretilen kod (24 saat, tek kullanımlık, QR karesiyle; araştırma kodu 30 gün
ortak) telefonda girilince kayıt bilekliğe bağlanır; hatalı kod hesap başına
dakikada 10 (`ConnectionThrottled`). Kendi kaydolan hekim yönetici
`/admin` sayfasından (`PORTAL_ADMIN_TOKEN`) doğrulayana kadar davet ya da kod
üretemez; `/admin` ayrıca tüm hesapları ve grupları listeler, askıya alır,
düzenler ve onayla siler (rızalar biter, erişim kayıtları kalır); e-posta teyidi bağlantıyla (`Mailer`, Resend ya da sunucu günlüğü).
Adımlar `docs/hekim-canli.md`. Portal verisi `DATABASE_URL` verilince
PostgreSQL'e (ücretsiz Neon) şifreli olay satırları olarak yazılır
(`PostgresEventLog`, `portal/lib/src/postgres_log.dart`; `PORTAL_KEY` gerekir),
yoksa `PORTAL_DATA` dosyası ya da bellek; adımlar `docs/portal-veritabani.md`. Aile üyesi tarayıcıdan `/panel/family` ile kaydolur, telefondaki grup koduyla gruba katılır ve yalnızca üyelerin o grupla paylaştığı türleri ve izin verilen son 24 saatin acil uyarılarını salt okunur görür (`panel_family.dart`, `GroupJoin`). Uygulama testleri gerçek portal
API'sini bellekte, `MockClient` üzerinden çalıştırır (`test/portal_test.dart`).

Ayrı bir Dart paketi (shelf): FHIR Bundle alır, takipçilere yalnızca rızadaki
türleri gösterir, her erişimi `AuditEvent` olarak kaydeder. Hekim paneli genel
bakış, hasta listesi (süzgeç/sıralama/sayfalama) ve hasta izlem sayfasıyla
çalışır; durum ve sinyaller `MonitorBoard` (`portal/lib/src/monitor.dart`),
tasarım sistemi `panel_style.dart`, metinler `MonitorText`. Her durumun
dayanağı ekranda yazılır; deneme verisi etiketlenir. Hekim panelinin, gizlilik
ve geliştirici sayfalarının görünümü ile tanıtım sitesi (`website/`) uygulamanın
koyu Cam tasarımını izler; renkler `AppColors.cam`/`HomeSky` ile aynı tutulur,
yazdırma (PDF rapor) açık zeminde kalır. Ayrıntı `website/README.md`.
Site ve portal da dört dilde: ilk dil bağlanılan ülkeye göre (portalda CDN
ülke başlığı ya da saat dilimi, sitede saat dilimi), elle seçim her zaman
önce gelir (`PortalLocale`, `website/i18n.js`; tablolar aynı tutulur). Sitede
Türkçe metin değişirse `website/i18n/<dil>.js` sözlükleri de güncellenir. Kökteki
`flutter analyze` bu klasörü taramaz; CI'da ayrı işte `dart analyze
--fatal-infos` ve `dart test` çalışır. Ayrıntılar `portal/README.md`.

## Protokol kuralları (V8 API PDF)

Kaynak V8 API V1.2 ve V8 SDK belgeleri; üreticinin gizli belgeleri olduğu
için depoya eklenmez. Belgeyle karşılaştırma ve açık kalanlar:
`docs/protokol-dogrulama.md`.

- Paket 16 bayt: komut + 14 bayt veri + CRC (ilk 15 baytın toplamı & 0xFF).
- Hata yanıtında komutun 7. biti 1 olur.
- Saat alanları BCD, sayılar küçük sonlu onaltılık.
- `0x09` anlık veri 32 bayttır ve CRC taşımaz.
- Geçmiş kayıt uzunlukları `HistoryKind` içinde. Veri sonu `[komut, 0xFF]`.
- 0x23 hatırlatıcı listesi 16 bayt değildir; bilekliğin paket boyuna (0x01
  yanıtı) göre bölünür, onayı `23 … 23 EE`. Bileklik en çok 5 hatırlatıcı
  ve ASCII etiket tutar.
- Yeni bir komut eklerken PDF'teki örnek paketi teste koyun (bkz. `test/protocol_test.dart`).
- PDF'te belirsiz kalan noktaları kodda "gerçek cihazda doğrulanacak" diye işaretleyin.

## Yeni özellik eklerken

1. Komut gerekiyorsa: `lib/device/protocol/` altına kodlayıcı/çözücü, PDF örneğiyle test.
2. Sahte cihaz o komuta gerçekçi yanıt versin (`fake_device.dart` / `fake_history.dart`).
3. Veri saklanacaksa `MetricType` ve `SyncService`'e ekleyin.
4. Ekranı `lib/ui/screens/` altına yazın. Renkler temadan gelir: nötr renkler `context.colors` (`AppColors` ThemeExtension), veri renkleri `DataColors` ve `MetricLook`. Sabit renk yazmayın. Uygulama yalnızca koyu (Cam) temada çalışır; Cam bileşenlerini (`lib/ui/widgets/cam/`) kullanın, kurallar `docs/flutter-mobile-design.md` içinde.
   Tasarım bize ait; referans uygulamanın görselleri kopyalanmaz.
5. Ekran için `test/` altına widget testi ekleyin.

## Gizlilik metni

Gizlilik politikası üç yerde aynı tutulur: uygulama (`privacy…` ARB
anahtarları, `PrivacyScreen`), portal (`portal/lib/src/privacy_page.dart`,
`/gizlilik`) ve `docs/gizlilik-politikasi.md`. Veri işleyişini değiştiren bir
iş (yeni veri türü, yeni paylaşım) bu metni de günceller. Yeni ARB anahtarı
eklenince çeviri tablosu `dart run tool/ceviri_tablosu.dart` ile yenilenir.

## Kararlar

- Kilo ve vücut kompozisyonu kullanıcıdan alınır, akıllı tartı yok.
- Veriler ileride kendi portalımıza FHIR R4 Observation olarak aktarılacak; aile ve
  hekimler veriyi yetki (Consent) ile görecek. KVKK'ya uygun tasarlayın.
- Tansiyon değeri tahminidir; ekranda bunu belirtin.

## Tasarım skill'leri

Arayüz işi yaparken `.claude/skills/` altındaki skill'leri kullan. Ana skill `flutter-mobile-design`; kodu her zaman Flutter (Dart) ile yaz.

- Her arayüz işinde: `flutter-mobile-design`.
- Görsel yön, tipografi, renk: `frontend-design`.
- Detay cilası ve hareket felsefesi: `emil-design-eng`, `apple-design`.
- Hareket kararları (gerekli mi, süre, eğri): `animate`.
- Uç durum düşüncesi (uzun metin, boş veri, büyük sayı): `break-ui`.
- Birden fazla tasarım seçeneği istenirse: `prototype`.

Not: `mobile-native`, `apple-design`, `animate`, `break-ui` ve `prototype` web (HTML/CSS/JS) için yazıldı. Bunlardan yalnızca tasarım ilkelerini al; CSS, meta etiketi veya tarayıcı önerilerini kullanma, Flutter karşılığını yaz.

## Mobil tasarım kuralları (özet)

- Mobil öncelikli tasarla; küçük (yaklaşık 360 dp) ve büyük telefonu birlikte düşün.
- Dokunma hedefleri en az 48x48 dp.
- `SafeArea` kullan; çentik ve alt çubuğa uy.
- Sağlık verisi ekranlarında sayılar büyük ve okunaklı olsun; veri yoksa boş durum göster.
- Tema yalnızca koyu (Cam); tek `ThemeData` (`buildTheme()`) üzerinden yönet, açık tema yok.
- Hareketi azalt ayarına (`disableAnimations`) saygı göster.
- Teslimden önce `flutter analyze` çalıştır ve uç durumları dene.
