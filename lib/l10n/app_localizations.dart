import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @aboutDescription.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik, JCV8 EKG bilekliğinizin ölçümlerini telefonunuzda gösterir.'**
  String get aboutDescription;

  /// No description provided for @aboutLicenses.
  ///
  /// In tr, this message translates to:
  /// **'Açık kaynak lisansları'**
  String get aboutLicenses;

  /// No description provided for @aboutMedical.
  ///
  /// In tr, this message translates to:
  /// **'Bu uygulama tıbbi cihaz değildir; teşhis ve tedavi için hekiminize danışın. Tansiyon değerleri tahminidir.'**
  String get aboutMedical;

  /// No description provided for @aboutPrivacy.
  ///
  /// In tr, this message translates to:
  /// **'Ölçümleriniz yalnızca bu telefonda tutulur. Paylaşım geldiğinde kimin neyi göreceğine siz karar vereceksiniz (KVKK).'**
  String get aboutPrivacy;

  /// No description provided for @aboutVersion.
  ///
  /// In tr, this message translates to:
  /// **'Sürüm {version}'**
  String aboutVersion(Object version);

  /// No description provided for @accountCodeCopied.
  ///
  /// In tr, this message translates to:
  /// **'Kurtarma kodu kopyalandı'**
  String get accountCodeCopied;

  /// No description provided for @accountCopy.
  ///
  /// In tr, this message translates to:
  /// **'Kopyala'**
  String get accountCopy;

  /// No description provided for @accountEraseButton.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get accountEraseButton;

  /// No description provided for @accountEraseConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Portaldaki veriler silinsin mi?'**
  String get accountEraseConfirmTitle;

  /// No description provided for @accountEraseInfo.
  ///
  /// In tr, this message translates to:
  /// **'Portala yüklenen tüm ölçümleriniz silinir ve tüm paylaşımlarınız biter. Telefondaki veriler kalır. Erişim kayıtları yasal yükümlülük nedeniyle tutulur.'**
  String get accountEraseInfo;

  /// No description provided for @accountEraseTitle.
  ///
  /// In tr, this message translates to:
  /// **'Portaldaki verilerimi sil'**
  String get accountEraseTitle;

  /// No description provided for @accountErased.
  ///
  /// In tr, this message translates to:
  /// **'Portaldaki {count} ölçüm silindi.'**
  String accountErased(int count);

  /// No description provided for @accountMenuSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Kurtarma kodu, hesabı geri yükleme'**
  String get accountMenuSubtitle;

  /// No description provided for @accountRecoveryInfo.
  ///
  /// In tr, this message translates to:
  /// **'Telefonu değiştirirseniz ya da uygulamayı silerseniz hekim ve kurum bağlantılarınızı bu kodla geri alırsınız. Kodu güvenli bir yere yazın, kimseyle paylaşmayın.'**
  String get accountRecoveryInfo;

  /// No description provided for @accountRecoveryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kurtarma kodu'**
  String get accountRecoveryTitle;

  /// No description provided for @accountRenew.
  ///
  /// In tr, this message translates to:
  /// **'Yeni kod oluştur'**
  String get accountRenew;

  /// No description provided for @accountRenewConfirmBody.
  ///
  /// In tr, this message translates to:
  /// **'Eski kod artık çalışmaz.'**
  String get accountRenewConfirmBody;

  /// No description provided for @accountRenewConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni kod oluşturulsun mu?'**
  String get accountRenewConfirmTitle;

  /// No description provided for @accountRestoreButton.
  ///
  /// In tr, this message translates to:
  /// **'Geri yükle'**
  String get accountRestoreButton;

  /// No description provided for @accountRestoreConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Hesap geri yüklensin mi?'**
  String get accountRestoreConfirm;

  /// No description provided for @accountRestoreField.
  ///
  /// In tr, this message translates to:
  /// **'Kurtarma kodu'**
  String get accountRestoreField;

  /// No description provided for @accountRestoreInfo.
  ///
  /// In tr, this message translates to:
  /// **'Eski telefonunuzdaki kurtarma kodunu girin. Bu telefondaki portal hesabının yerine eski hesabınız gelir.'**
  String get accountRestoreInfo;

  /// No description provided for @accountRestoreInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Kod geçersiz ya da daha önce kullanılmış.'**
  String get accountRestoreInvalid;

  /// No description provided for @accountRestoreTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabımı geri yükle'**
  String get accountRestoreTitle;

  /// No description provided for @accountRestored.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınız geri yüklendi.'**
  String get accountRestored;

  /// No description provided for @accountTitle.
  ///
  /// In tr, this message translates to:
  /// **'Portal hesabı'**
  String get accountTitle;

  /// No description provided for @achFirstEcg.
  ///
  /// In tr, this message translates to:
  /// **'İlk EKG'**
  String get achFirstEcg;

  /// No description provided for @achFirstEcgText.
  ///
  /// In tr, this message translates to:
  /// **'İlk EKG kaydınızı aldınız.'**
  String get achFirstEcgText;

  /// No description provided for @achFirstSync.
  ///
  /// In tr, this message translates to:
  /// **'İlk adım'**
  String get achFirstSync;

  /// No description provided for @achFirstSyncText.
  ///
  /// In tr, this message translates to:
  /// **'Bileklikten ilk ölçümler geldi.'**
  String get achFirstSyncText;

  /// No description provided for @achGoalStreak7.
  ///
  /// In tr, this message translates to:
  /// **'Bir hafta durmadan'**
  String get achGoalStreak7;

  /// No description provided for @achGoalStreak7Text.
  ///
  /// In tr, this message translates to:
  /// **'7 gün art arda adım hedefi.'**
  String get achGoalStreak7Text;

  /// No description provided for @achMarathonWeek.
  ///
  /// In tr, this message translates to:
  /// **'Maraton haftası'**
  String get achMarathonWeek;

  /// No description provided for @achMarathonWeekText.
  ///
  /// In tr, this message translates to:
  /// **'Bir haftada 42,2 km.'**
  String get achMarathonWeekText;

  /// No description provided for @achSleepStreak7.
  ///
  /// In tr, this message translates to:
  /// **'Düzenli uyku'**
  String get achSleepStreak7;

  /// No description provided for @achSleepStreak7Text.
  ///
  /// In tr, this message translates to:
  /// **'7 gece art arda en az 7 saat uyku.'**
  String get achSleepStreak7Text;

  /// No description provided for @achSteps10k.
  ///
  /// In tr, this message translates to:
  /// **'10.000 adım'**
  String get achSteps10k;

  /// No description provided for @achSteps10kText.
  ///
  /// In tr, this message translates to:
  /// **'Bir günde 10.000 adım.'**
  String get achSteps10kText;

  /// No description provided for @achSteps20k.
  ///
  /// In tr, this message translates to:
  /// **'20.000 adım'**
  String get achSteps20k;

  /// No description provided for @achSteps20kText.
  ///
  /// In tr, this message translates to:
  /// **'Bir günde 20.000 adım.'**
  String get achSteps20kText;

  /// No description provided for @achWear30.
  ///
  /// In tr, this message translates to:
  /// **'Sadık bileklik'**
  String get achWear30;

  /// No description provided for @achWear30Text.
  ///
  /// In tr, this message translates to:
  /// **'30 farklı günde bilekliği taktınız.'**
  String get achWear30Text;

  /// No description provided for @achWorkouts10.
  ///
  /// In tr, this message translates to:
  /// **'10 egzersiz'**
  String get achWorkouts10;

  /// No description provided for @achWorkouts10Text.
  ///
  /// In tr, this message translates to:
  /// **'Toplam 10 egzersiz kaydı.'**
  String get achWorkouts10Text;

  /// No description provided for @achievementEarned.
  ///
  /// In tr, this message translates to:
  /// **'{date} tarihinde kazanıldı'**
  String achievementEarned(Object date);

  /// No description provided for @achievementProgress.
  ///
  /// In tr, this message translates to:
  /// **'İlerleme'**
  String get achievementProgress;

  /// No description provided for @achievementsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Rozetler'**
  String get achievementsTitle;

  /// No description provided for @actionCancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get actionCancel;

  /// No description provided for @actionClose.
  ///
  /// In tr, this message translates to:
  /// **'Kapat'**
  String get actionClose;

  /// No description provided for @allDayHeartRateFailed.
  ///
  /// In tr, this message translates to:
  /// **'Ayar bilekliğe yazılamadı. Tekrar deneyin.'**
  String get allDayHeartRateFailed;

  /// No description provided for @allDayHeartRateSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Kapalıyken bileklik gün boyu nabız kaydetmez.'**
  String get allDayHeartRateSubtitle;

  /// No description provided for @allDayHeartRateTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tüm gün nabız takibi'**
  String get allDayHeartRateTitle;

  /// No description provided for @appTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik'**
  String get appTitle;

  /// No description provided for @autoMeasureAllDay.
  ///
  /// In tr, this message translates to:
  /// **'Tüm gün'**
  String get autoMeasureAllDay;

  /// No description provided for @autoMeasureConnect.
  ///
  /// In tr, this message translates to:
  /// **'Bağlan'**
  String get autoMeasureConnect;

  /// No description provided for @autoMeasureDays.
  ///
  /// In tr, this message translates to:
  /// **'Günler'**
  String get autoMeasureDays;

  /// No description provided for @autoMeasureEnd.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş'**
  String get autoMeasureEnd;

  /// No description provided for @autoMeasureEveryDay.
  ///
  /// In tr, this message translates to:
  /// **'Her gün'**
  String get autoMeasureEveryDay;

  /// No description provided for @autoMeasureEveryHours.
  ///
  /// In tr, this message translates to:
  /// **'{hours} saatte bir'**
  String autoMeasureEveryHours(int hours);

  /// No description provided for @autoMeasureEveryMinutes.
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dakikada bir'**
  String autoMeasureEveryMinutes(int minutes);

  /// No description provided for @autoMeasureHours.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm saatleri'**
  String get autoMeasureHours;

  /// No description provided for @autoMeasureInterval.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm aralığı'**
  String get autoMeasureInterval;

  /// No description provided for @autoMeasureIntro.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik seçtiğiniz saatlerde kendiliğinden ölçer. Her ölçüm 1 dakika sürer; aralık kısaldıkça pil daha çabuk biter.'**
  String get autoMeasureIntro;

  /// No description provided for @autoMeasureLoadFailed.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik ayarları okunamadı.'**
  String get autoMeasureLoadFailed;

  /// No description provided for @autoMeasureNextDay.
  ///
  /// In tr, this message translates to:
  /// **'{time} (ertesi gün)'**
  String autoMeasureNextDay(String time);

  /// No description provided for @autoMeasureNoDays.
  ///
  /// In tr, this message translates to:
  /// **'En az bir gün seçili kalmalı.'**
  String get autoMeasureNoDays;

  /// No description provided for @autoMeasureNotConnected.
  ///
  /// In tr, this message translates to:
  /// **'Ayarları görmek ve değiştirmek için bilekliği bağlayın.'**
  String get autoMeasureNotConnected;

  /// No description provided for @autoMeasureOff.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get autoMeasureOff;

  /// No description provided for @autoMeasureRetry.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar dene'**
  String get autoMeasureRetry;

  /// No description provided for @autoMeasureSameTime.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç ve bitiş aynı olamaz.'**
  String get autoMeasureSameTime;

  /// No description provided for @autoMeasureSaveFailed.
  ///
  /// In tr, this message translates to:
  /// **'Ayar bilekliğe yazılamadı. Tekrar deneyin.'**
  String get autoMeasureSaveFailed;

  /// No description provided for @autoMeasureSleepNote.
  ///
  /// In tr, this message translates to:
  /// **'Uykudayken bileklik nabzı 5 dakikada bir ölçer.'**
  String get autoMeasureSleepNote;

  /// No description provided for @autoMeasureStart.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç'**
  String get autoMeasureStart;

  /// No description provided for @autoMeasureTitle.
  ///
  /// In tr, this message translates to:
  /// **'Otomatik ölçüm'**
  String get autoMeasureTitle;

  /// No description provided for @autoMeasureTurnOn.
  ///
  /// In tr, this message translates to:
  /// **'{name} otomatik ölçümü'**
  String autoMeasureTurnOn(String name);

  /// No description provided for @bandAnxious.
  ///
  /// In tr, this message translates to:
  /// **'Kaygılı'**
  String get bandAnxious;

  /// No description provided for @bandCalm.
  ///
  /// In tr, this message translates to:
  /// **'Sakin'**
  String get bandCalm;

  /// No description provided for @bandGood.
  ///
  /// In tr, this message translates to:
  /// **'İyi'**
  String get bandGood;

  /// No description provided for @bandGreat.
  ///
  /// In tr, this message translates to:
  /// **'Harika'**
  String get bandGreat;

  /// No description provided for @bandLow.
  ///
  /// In tr, this message translates to:
  /// **'Düşük'**
  String get bandLow;

  /// No description provided for @bandMild.
  ///
  /// In tr, this message translates to:
  /// **'Hafif'**
  String get bandMild;

  /// No description provided for @bandNormal.
  ///
  /// In tr, this message translates to:
  /// **'Normal'**
  String get bandNormal;

  /// No description provided for @bandTense.
  ///
  /// In tr, this message translates to:
  /// **'Gergin'**
  String get bandTense;

  /// No description provided for @bmiNormal.
  ///
  /// In tr, this message translates to:
  /// **'Normal'**
  String get bmiNormal;

  /// No description provided for @bmiObese.
  ///
  /// In tr, this message translates to:
  /// **'Obez'**
  String get bmiObese;

  /// No description provided for @bmiOver.
  ///
  /// In tr, this message translates to:
  /// **'Fazla kilolu'**
  String get bmiOver;

  /// No description provided for @bmiUnder.
  ///
  /// In tr, this message translates to:
  /// **'Zayıf'**
  String get bmiUnder;

  /// No description provided for @bodyAdd.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm ekle'**
  String get bodyAdd;

  /// No description provided for @bodyBmiNeedsHeight.
  ///
  /// In tr, this message translates to:
  /// **'VKİ için boyunuzu girin.'**
  String get bodyBmiNeedsHeight;

  /// No description provided for @bodyBmiNote.
  ///
  /// In tr, this message translates to:
  /// **'VKİ yetişkinler için genel bir göstergedir; kas oranı yüksek kişilerde, gebelikte ve çocuklarda yanıltıcı olabilir.'**
  String get bodyBmiNote;

  /// No description provided for @bodyChange.
  ///
  /// In tr, this message translates to:
  /// **'Önceki ölçüme göre {change}'**
  String bodyChange(String change);

  /// No description provided for @bodyChartEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönemde ölçüm yok.'**
  String get bodyChartEmpty;

  /// No description provided for @bodyDate.
  ///
  /// In tr, this message translates to:
  /// **'Tarih'**
  String get bodyDate;

  /// No description provided for @bodyDelete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get bodyDelete;

  /// No description provided for @bodyDeleteBody.
  ///
  /// In tr, this message translates to:
  /// **'{date} tarihli ölçüm bu telefondan silinir.'**
  String bodyDeleteBody(String date);

  /// No description provided for @bodyDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm silinsin mi?'**
  String get bodyDeleteTitle;

  /// No description provided for @bodyEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Tartıldığınızda kilonuzu buraya girin; değişimi grafikte izleyin.'**
  String get bodyEmpty;

  /// No description provided for @bodyHeight.
  ///
  /// In tr, this message translates to:
  /// **'Boy'**
  String get bodyHeight;

  /// No description provided for @bodyHistory.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş'**
  String get bodyHistory;

  /// No description provided for @bodyMuscleTooHigh.
  ///
  /// In tr, this message translates to:
  /// **'Kas kütlesi kilodan büyük olamaz'**
  String get bodyMuscleTooHigh;

  /// No description provided for @bodyNoChange.
  ///
  /// In tr, this message translates to:
  /// **'Önceki ölçümle aynı'**
  String get bodyNoChange;

  /// No description provided for @bodyNote.
  ///
  /// In tr, this message translates to:
  /// **'Ölçümler yalnızca bu telefonda saklanır. Bileklik bağlıysa kilonuz kalori hesabı için bilekliğe de yazılır.'**
  String get bodyNote;

  /// No description provided for @bodyOptional.
  ///
  /// In tr, this message translates to:
  /// **'{name} (isteğe bağlı)'**
  String bodyOptional(String name);

  /// No description provided for @bodyRange3Months.
  ///
  /// In tr, this message translates to:
  /// **'3 ay'**
  String get bodyRange3Months;

  /// No description provided for @bodyRangeError.
  ///
  /// In tr, this message translates to:
  /// **'{min} ile {max} arasında olmalı'**
  String bodyRangeError(String min, String max);

  /// No description provided for @bodyRangeMonth.
  ///
  /// In tr, this message translates to:
  /// **'1 ay'**
  String get bodyRangeMonth;

  /// No description provided for @bodyRangeYear.
  ///
  /// In tr, this message translates to:
  /// **'1 yıl'**
  String get bodyRangeYear;

  /// No description provided for @bodySave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get bodySave;

  /// No description provided for @bodySheetTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni ölçüm'**
  String get bodySheetTitle;

  /// No description provided for @bodyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kilo ve vücut'**
  String get bodyTitle;

  /// No description provided for @bodyToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get bodyToday;

  /// No description provided for @clock12.
  ///
  /// In tr, this message translates to:
  /// **'12 saat (ÖÖ/ÖS)'**
  String get clock12;

  /// No description provided for @clock24.
  ///
  /// In tr, this message translates to:
  /// **'24 saat'**
  String get clock24;

  /// No description provided for @clockSystem.
  ///
  /// In tr, this message translates to:
  /// **'Dile göre'**
  String get clockSystem;

  /// No description provided for @clockTitle.
  ///
  /// In tr, this message translates to:
  /// **'Saat biçimi'**
  String get clockTitle;

  /// No description provided for @comingSoon.
  ///
  /// In tr, this message translates to:
  /// **'Yakında'**
  String get comingSoon;

  /// No description provided for @communityAccept.
  ///
  /// In tr, this message translates to:
  /// **'Katıl'**
  String get communityAccept;

  /// No description provided for @communityAlertsBody.
  ///
  /// In tr, this message translates to:
  /// **'Paylaştığınız nabız, SpO2, tansiyon ya da vücut ısısında uzun süren bir düşüş veya yükselme olursa grup üyeleri uygulamada uyarı görür. Uyarı tanı değildir.'**
  String get communityAlertsBody;

  /// No description provided for @communityAlertsNeedScope.
  ///
  /// In tr, this message translates to:
  /// **'Önce nabız, SpO2, tansiyon ya da vücut ısısını paylaşın.'**
  String get communityAlertsNeedScope;

  /// No description provided for @communityAlertsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Acil durumda grubu uyar'**
  String get communityAlertsTitle;

  /// No description provided for @communityAnswered.
  ///
  /// In tr, this message translates to:
  /// **'Yanıtlandı'**
  String get communityAnswered;

  /// No description provided for @communityCodeCopied.
  ///
  /// In tr, this message translates to:
  /// **'Kod kopyalandı'**
  String get communityCodeCopied;

  /// No description provided for @communityCodeInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Bu kodla bir grup bulunamadı.'**
  String get communityCodeInvalid;

  /// No description provided for @communityCodeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Grup kodu'**
  String get communityCodeLabel;

  /// No description provided for @communityConsentSince.
  ///
  /// In tr, this message translates to:
  /// **'İzin tarihi: {date}'**
  String communityConsentSince(Object date);

  /// No description provided for @communityCopyCode.
  ///
  /// In tr, this message translates to:
  /// **'Kodu kopyala'**
  String get communityCopyCode;

  /// No description provided for @communityDisplayName.
  ///
  /// In tr, this message translates to:
  /// **'Görünen adınız'**
  String get communityDisplayName;

  /// No description provided for @communityDisplayNameEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz yazılmadı'**
  String get communityDisplayNameEmpty;

  /// No description provided for @communityDisplayNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn. Ayşe'**
  String get communityDisplayNameHint;

  /// No description provided for @communityDisplayNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Adınız'**
  String get communityDisplayNameLabel;

  /// No description provided for @communityDisplayNameNote.
  ///
  /// In tr, this message translates to:
  /// **'Yalnızca gruplarınızdaki kişiler görür. İstediğiniz zaman değiştirebilirsiniz.'**
  String get communityDisplayNameNote;

  /// No description provided for @communityOffline.
  ///
  /// In tr, this message translates to:
  /// **'Sunucuya ulaşılamadı. Gruplar ve davetler internet bağlantısı gelince güncellenir.'**
  String get communityOffline;

  /// No description provided for @communityShareCode.
  ///
  /// In tr, this message translates to:
  /// **'Paylaş'**
  String get communityShareCode;

  /// No description provided for @communityShareCodeText.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik sağlık grubuma katıl: uygulamada Profil > Sağlık topluluğu > Kodla katıl bölümüne {code} kodunu gir.'**
  String communityShareCodeText(Object code);

  /// No description provided for @communityCreate.
  ///
  /// In tr, this message translates to:
  /// **'Oluştur'**
  String get communityCreate;

  /// No description provided for @communityCreateGroup.
  ///
  /// In tr, this message translates to:
  /// **'Yeni grup oluştur'**
  String get communityCreateGroup;

  /// No description provided for @communityDecline.
  ///
  /// In tr, this message translates to:
  /// **'Reddet'**
  String get communityDecline;

  /// No description provided for @communityDelete.
  ///
  /// In tr, this message translates to:
  /// **'Grubu sil'**
  String get communityDelete;

  /// No description provided for @communityDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'\"{group}\" silinir ve gruptaki tüm paylaşımlar sona erer.'**
  String communityDeleteConfirm(Object group);

  /// No description provided for @communityGroupName.
  ///
  /// In tr, this message translates to:
  /// **'Grup adı'**
  String get communityGroupName;

  /// No description provided for @communityGroupNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn. Ailem'**
  String get communityGroupNameHint;

  /// No description provided for @communityInvite.
  ///
  /// In tr, this message translates to:
  /// **'Üye davet et'**
  String get communityInvite;

  /// No description provided for @communityInviteCodeBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu kodu {name} ile paylaşın. Uygulamada Sağlık topluluğu > Kodla katıl ile gruba katılabilir.'**
  String communityInviteCodeBody(Object name);

  /// No description provided for @communityInviteCodeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodu'**
  String get communityInviteCodeTitle;

  /// No description provided for @communityInviteName.
  ///
  /// In tr, this message translates to:
  /// **'Davet edilecek kişinin adı'**
  String get communityInviteName;

  /// No description provided for @communityInviteSend.
  ///
  /// In tr, this message translates to:
  /// **'Davet et'**
  String get communityInviteSend;

  /// No description provided for @communityJoinWithCode.
  ///
  /// In tr, this message translates to:
  /// **'Kodla katıl'**
  String get communityJoinWithCode;

  /// No description provided for @communityJoinedEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bir davetle ya da grup koduyla katılabilirsiniz.'**
  String get communityJoinedEmpty;

  /// No description provided for @communityJoinedGroups.
  ///
  /// In tr, this message translates to:
  /// **'Katıldığım gruplar'**
  String get communityJoinedGroups;

  /// No description provided for @communityJoinedMessage.
  ///
  /// In tr, this message translates to:
  /// **'\"{group}\" grubuna katıldınız.'**
  String communityJoinedMessage(Object group);

  /// No description provided for @communityLeave.
  ///
  /// In tr, this message translates to:
  /// **'Gruptan ayrıl'**
  String get communityLeave;

  /// No description provided for @communityLeaveConfirm.
  ///
  /// In tr, this message translates to:
  /// **'\"{group}\" grubundan ayrılınca paylaştığınız veriler üyelere artık görünmez.'**
  String communityLeaveConfirm(Object group);

  /// No description provided for @communityMemberCount.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, =1{1 üye} other{{count} üye}}'**
  String communityMemberCount(num count);

  /// No description provided for @communityMembers.
  ///
  /// In tr, this message translates to:
  /// **'Üyeler'**
  String get communityMembers;

  /// No description provided for @communityMessages.
  ///
  /// In tr, this message translates to:
  /// **'Mesajlar'**
  String get communityMessages;

  /// No description provided for @communityMessagesEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz mesaj yok.'**
  String get communityMessagesEmpty;

  /// No description provided for @communityMsgInvite.
  ///
  /// In tr, this message translates to:
  /// **'{name} sizi \"{group}\" grubuna davet etti.'**
  String communityMsgInvite(Object name, Object group);

  /// No description provided for @communityMsgJoined.
  ///
  /// In tr, this message translates to:
  /// **'{name}, \"{group}\" grubuna katıldı.'**
  String communityMsgJoined(Object name, Object group);

  /// No description provided for @communityMyGroups.
  ///
  /// In tr, this message translates to:
  /// **'Gruplarım'**
  String get communityMyGroups;

  /// No description provided for @communityMyGroupsEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz bir grubunuz yok. Bir grup oluşturup ailenizi davet edin.'**
  String get communityMyGroupsEmpty;

  /// No description provided for @communityMyShareNote.
  ///
  /// In tr, this message translates to:
  /// **'Yalnızca bu grubun üyeleri görür. Siz açmadıkça hiçbir veri paylaşılmaz.'**
  String get communityMyShareNote;

  /// No description provided for @communityMyShareTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bu grupla paylaştıklarınız'**
  String get communityMyShareTitle;

  /// No description provided for @communityOwner.
  ///
  /// In tr, this message translates to:
  /// **'Grup sahibi'**
  String get communityOwner;

  /// No description provided for @communityOwnerName.
  ///
  /// In tr, this message translates to:
  /// **'Grup sahibi: {name}'**
  String communityOwnerName(Object name);

  /// No description provided for @communityPending.
  ///
  /// In tr, this message translates to:
  /// **'Davet bekleniyor'**
  String get communityPending;

  /// No description provided for @communityPrivacyNote.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık verileriniz yalnızca seçtiğiniz gruplarla ve seçtiğiniz türlerde paylaşılır. İzninizi istediğiniz an geri alabilirsiniz.'**
  String get communityPrivacyNote;

  /// No description provided for @communityRemoveMember.
  ///
  /// In tr, this message translates to:
  /// **'Gruptan çıkar'**
  String get communityRemoveMember;

  /// No description provided for @communityShares.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşıyor: {types}'**
  String communityShares(Object types);

  /// No description provided for @communitySharesNothing.
  ///
  /// In tr, this message translates to:
  /// **'Henüz bir şey paylaşmıyor'**
  String get communitySharesNothing;

  /// No description provided for @communityUnnamedMember.
  ///
  /// In tr, this message translates to:
  /// **'Bir üye'**
  String get communityUnnamedMember;

  /// No description provided for @communityYou.
  ///
  /// In tr, this message translates to:
  /// **'Siz'**
  String get communityYou;

  /// No description provided for @connActive.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantılarım'**
  String get connActive;

  /// No description provided for @connAgree.
  ///
  /// In tr, this message translates to:
  /// **'Bu bilgileri okudum. Seçtiğim verilerin yukarıdaki amaçla {name} ile paylaşılmasına açıkça rıza veriyorum.'**
  String connAgree(Object name);

  /// No description provided for @connCodeInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Bu kod geçersiz, kullanılmış ya da süresi dolmuş. Hekiminizden yeni kod isteyin.'**
  String get connCodeInvalid;

  /// No description provided for @connTooManyTries.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla hatalı kod denendi. Bir dakika bekleyip yeniden deneyin.'**
  String get connTooManyTries;

  /// No description provided for @connDemoServer.
  ///
  /// In tr, this message translates to:
  /// **'Bu uygulama sürümü portala bağlı değil (demo). Hekim portalının verdiği kodlar burada çalışmaz; yalnızca örnek kod DRK482 çalışır.'**
  String get connDemoServer;

  /// No description provided for @connDemoCode.
  ///
  /// In tr, this message translates to:
  /// **'Demo sürümü: bu kod tanınmıyor. Hekim portalının kodu için portala bağlı uygulama sürümü gerekir.'**
  String get connDemoCode;

  /// No description provided for @connServer.
  ///
  /// In tr, this message translates to:
  /// **'Sunucu: {server}'**
  String connServer(String server);

  /// No description provided for @connServerRestarted.
  ///
  /// In tr, this message translates to:
  /// **'Kod bulunamadı. Test sunucusu {minutes} dakika önce yeniden başladı; kod bundan önce üretildiyse silinmiştir. Portalda yeni kod üretin.'**
  String connServerRestarted(int minutes);

  /// No description provided for @connUploadTitle.
  ///
  /// In tr, this message translates to:
  /// **'Portala gönderim'**
  String get connUploadTitle;

  /// No description provided for @connUploadNever.
  ///
  /// In tr, this message translates to:
  /// **'Henüz gönderilmedi. Telefonda paylaşılacak ölçüm yoksa gönderilecek bir şey de olmaz; bileklik bağlanıp veri çekince kendiliğinden gider.'**
  String get connUploadNever;

  /// No description provided for @connUploadDone.
  ///
  /// In tr, this message translates to:
  /// **'Son gönderim {time}: {count, plural, =0{yeni ölçüm yok} =1{1 ölçüm} other{{count} ölçüm}}'**
  String connUploadDone(String time, int count);

  /// No description provided for @connUploadFailed.
  ///
  /// In tr, this message translates to:
  /// **'Son gönderim yapılamadı. İnternet bağlantınızı kontrol edip yeniden deneyin.'**
  String get connUploadFailed;

  /// No description provided for @connUploadBusy.
  ///
  /// In tr, this message translates to:
  /// **'Gönderiliyor…'**
  String get connUploadBusy;

  /// No description provided for @connUploadNow.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi gönder'**
  String get connUploadNow;

  /// No description provided for @connConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Onayla ve bağlan'**
  String get connConfirm;

  /// No description provided for @connConnected.
  ///
  /// In tr, this message translates to:
  /// **'{name} ile bağlantı kuruldu.'**
  String connConnected(Object name);

  /// No description provided for @connConsentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Açık rıza'**
  String get connConsentTitle;

  /// No description provided for @connDisconnect.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantıyı kaldır'**
  String get connDisconnect;

  /// No description provided for @connDisconnectConfirm.
  ///
  /// In tr, this message translates to:
  /// **'{name} artık yeni verilerinizi göremez. Daha önce paylaşılanların silinmesini kurumdan isteyebilirsiniz.'**
  String connDisconnectConfirm(Object name);

  /// No description provided for @connDuration.
  ///
  /// In tr, this message translates to:
  /// **'Süre'**
  String get connDuration;

  /// No description provided for @connDurationText.
  ///
  /// In tr, this message translates to:
  /// **'{date} tarihine kadar ({days} gün). Süre bitince paylaşım kendiliğinden durur; daha önce de kaldırabilirsiniz.'**
  String connDurationText(Object date, Object days);

  /// No description provided for @connEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz bir bağlantınız yok.'**
  String get connEmpty;

  /// No description provided for @connEnterCode.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodu gir'**
  String get connEnterCode;

  /// No description provided for @connIntro.
  ///
  /// In tr, this message translates to:
  /// **'Hekiminiz ya da katıldığınız bir araştırma size davet kodu verir. Kodu girince kimin, hangi verileri, ne kadar süre istediğini görür ve siz karar verirsiniz.'**
  String get connIntro;

  /// No description provided for @connKindClinician.
  ///
  /// In tr, this message translates to:
  /// **'Hekim'**
  String get connKindClinician;

  /// No description provided for @connKindResearch.
  ///
  /// In tr, this message translates to:
  /// **'Araştırma kurumu'**
  String get connKindResearch;

  /// No description provided for @connPurpose.
  ///
  /// In tr, this message translates to:
  /// **'Amaç'**
  String get connPurpose;

  /// No description provided for @connQrInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Bu QR kodu bir davet kodu içermiyor.'**
  String get connQrInvalid;

  /// No description provided for @connRequested.
  ///
  /// In tr, this message translates to:
  /// **'İstenen veriler'**
  String get connRequested;

  /// No description provided for @connRequestedNote.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşmak istediklerinizi seçin. Seçmedikleriniz paylaşılmaz.'**
  String get connRequestedNote;

  /// No description provided for @connRights.
  ///
  /// In tr, this message translates to:
  /// **'Verileriniz KVKK kapsamında işlenir. Verilerinize erişme, düzeltilmesini ya da silinmesini isteme hakkınız vardır.'**
  String get connRights;

  /// No description provided for @connScan.
  ///
  /// In tr, this message translates to:
  /// **'QR kodu tara'**
  String get connScan;

  /// No description provided for @connScanHint.
  ///
  /// In tr, this message translates to:
  /// **'Hekiminizin ya da araştırma kurumunun verdiği QR kodunu çerçevenin içine getirin.'**
  String get connScanHint;

  /// No description provided for @connSelectAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümünü seç'**
  String get connSelectAll;

  /// No description provided for @connServerError.
  ///
  /// In tr, this message translates to:
  /// **'Sunucuya ulaşılamadı. İnternet bağlantınızı kontrol edip tekrar deneyin.'**
  String get connServerError;

  /// No description provided for @connShared.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşılan veriler'**
  String get connShared;

  /// No description provided for @connSharedCount.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, =1{1 veri türü} other{{count} veri türü}}'**
  String connSharedCount(num count);

  /// No description provided for @connSince.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç: {date}'**
  String connSince(Object date);

  /// No description provided for @connUntil.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş: {date}'**
  String connUntil(Object date);

  /// No description provided for @continueButton.
  ///
  /// In tr, this message translates to:
  /// **'Devam'**
  String get continueButton;

  /// No description provided for @deviceAddress.
  ///
  /// In tr, this message translates to:
  /// **'Adres'**
  String get deviceAddress;

  /// No description provided for @deviceBattery.
  ///
  /// In tr, this message translates to:
  /// **'Pil'**
  String get deviceBattery;

  /// No description provided for @deviceBatteryValue.
  ///
  /// In tr, this message translates to:
  /// **'%{value}'**
  String deviceBatteryValue(Object value);

  /// No description provided for @deviceConnected.
  ///
  /// In tr, this message translates to:
  /// **'Bağlı'**
  String get deviceConnected;

  /// No description provided for @deviceDisconnect.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantıyı kes'**
  String get deviceDisconnect;

  /// No description provided for @deviceDisconnected.
  ///
  /// In tr, this message translates to:
  /// **'Bağlı değil'**
  String get deviceDisconnected;

  /// No description provided for @deviceFirmware.
  ///
  /// In tr, this message translates to:
  /// **'Yazılım sürümü'**
  String get deviceFirmware;

  /// No description provided for @deviceLastSync.
  ///
  /// In tr, this message translates to:
  /// **'Son eşitleme'**
  String get deviceLastSync;

  /// No description provided for @devicePairNew.
  ///
  /// In tr, this message translates to:
  /// **'Başka bileklik eşleştir'**
  String get devicePairNew;

  /// No description provided for @deviceSectionSettings.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik ayarları'**
  String get deviceSectionSettings;

  /// No description provided for @deviceStatus.
  ///
  /// In tr, this message translates to:
  /// **'Durum'**
  String get deviceStatus;

  /// No description provided for @durationHours.
  ///
  /// In tr, this message translates to:
  /// **'{h} sa'**
  String durationHours(Object h);

  /// No description provided for @durationHoursMinutes.
  ///
  /// In tr, this message translates to:
  /// **'{h} sa {m} dk'**
  String durationHoursMinutes(Object h, Object m);

  /// No description provided for @durationMinutes.
  ///
  /// In tr, this message translates to:
  /// **'{m} dk'**
  String durationMinutes(Object m);

  /// No description provided for @ecgAverageBpm.
  ///
  /// In tr, this message translates to:
  /// **'{bpm} bpm ortalama'**
  String ecgAverageBpm(Object bpm);

  /// No description provided for @ecgAverageHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama nabız'**
  String get ecgAverageHeartRate;

  /// No description provided for @ecgBeats.
  ///
  /// In tr, this message translates to:
  /// **'Atım sayısı'**
  String get ecgBeats;

  /// No description provided for @ecgBpm.
  ///
  /// In tr, this message translates to:
  /// **'bpm'**
  String get ecgBpm;

  /// No description provided for @ecgCancel.
  ///
  /// In tr, this message translates to:
  /// **'Ölçümü iptal et'**
  String get ecgCancel;

  /// No description provided for @ecgConnectFirst.
  ///
  /// In tr, this message translates to:
  /// **'Önce Ana Sayfa\'dan bilekliği bağlayın.'**
  String get ecgConnectFirst;

  /// No description provided for @ecgDetailTitle.
  ///
  /// In tr, this message translates to:
  /// **'EKG · {date} {time}'**
  String ecgDetailTitle(Object date, Object time);

  /// No description provided for @ecgDisclaimer.
  ///
  /// In tr, this message translates to:
  /// **'Bu ölçüm tıbbi tanı yerine geçmez. Göğüs ağrısı, nefes darlığı ya da bayılma hissi varsa hemen 112\'yi arayın.'**
  String get ecgDisclaimer;

  /// No description provided for @ecgHowToSteps.
  ///
  /// In tr, this message translates to:
  /// **'1. Bilekliği bileğinize sıkıca takın.\n2. Oturun, kolunuzu masaya koyun.\n3. Diğer elinizin parmağını bilekliğin üstündeki elektroda hafifçe dokundurun.\n4. 30 saniye boyunca hareket etmeyin ve konuşmayın.'**
  String get ecgHowToSteps;

  /// No description provided for @ecgHowToTitle.
  ///
  /// In tr, this message translates to:
  /// **'Nasıl ölçülür'**
  String get ecgHowToTitle;

  /// No description provided for @ecgKeepStill.
  ///
  /// In tr, this message translates to:
  /// **'Parmağınızı elektrottan kaldırmayın ve hareket etmeyin.'**
  String get ecgKeepStill;

  /// No description provided for @ecgMeasuringTitle.
  ///
  /// In tr, this message translates to:
  /// **'EKG ölçülüyor'**
  String get ecgMeasuringTitle;

  /// No description provided for @ecgMs.
  ///
  /// In tr, this message translates to:
  /// **'ms'**
  String get ecgMs;

  /// No description provided for @ecgNoHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Nabız hesaplanamadı'**
  String get ecgNoHeartRate;

  /// No description provided for @ecgNoRecords.
  ///
  /// In tr, this message translates to:
  /// **'Henüz EKG kaydı yok.'**
  String get ecgNoRecords;

  /// No description provided for @ecgRange.
  ///
  /// In tr, this message translates to:
  /// **'Aralık'**
  String get ecgRange;

  /// No description provided for @ecgRangeValue.
  ///
  /// In tr, this message translates to:
  /// **'{min}-{max}'**
  String ecgRangeValue(Object min, Object max);

  /// No description provided for @ecgRecordHeader.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt ({seconds} sn, satır başına {perRow} sn)'**
  String ecgRecordHeader(Object seconds, Object perRow);

  /// No description provided for @ecgRecordSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'{when} · {seconds} sn'**
  String ecgRecordSubtitle(Object when, Object seconds);

  /// No description provided for @ecgRecordsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlar'**
  String get ecgRecordsTitle;

  /// No description provided for @ecgSdnn.
  ///
  /// In tr, this message translates to:
  /// **'Değişkenlik (SDNN)'**
  String get ecgSdnn;

  /// No description provided for @ecgSecondsLeft.
  ///
  /// In tr, this message translates to:
  /// **'{seconds} sn'**
  String ecgSecondsLeft(Object seconds);

  /// No description provided for @ecgStartButton.
  ///
  /// In tr, this message translates to:
  /// **'30 saniyelik ölçüm başlat'**
  String get ecgStartButton;

  /// No description provided for @ecgTitle.
  ///
  /// In tr, this message translates to:
  /// **'EKG'**
  String get ecgTitle;

  /// No description provided for @energyDayTitle.
  ///
  /// In tr, this message translates to:
  /// **'{date} enerjisi'**
  String energyDayTitle(Object date);

  /// No description provided for @energyDrain.
  ///
  /// In tr, this message translates to:
  /// **'Gün içi harcama'**
  String get energyDrain;

  /// No description provided for @energyEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Enerji için gece uykusu ya da HRV ölçümü gerekiyor.'**
  String get energyEmpty;

  /// No description provided for @energyHigh.
  ///
  /// In tr, this message translates to:
  /// **'Enerjiniz yüksek'**
  String get energyHigh;

  /// No description provided for @energyLow.
  ///
  /// In tr, this message translates to:
  /// **'Enerjiniz düşük; dinlenmeye zaman ayırın'**
  String get energyLow;

  /// No description provided for @energyMedium.
  ///
  /// In tr, this message translates to:
  /// **'Enerjiniz orta düzeyde'**
  String get energyMedium;

  /// No description provided for @energyNote.
  ///
  /// In tr, this message translates to:
  /// **'Gece uykusunun süresi ve derinliği ile HRV\'nin son iki haftaya göre durumu enerjiyi doldurur; adım ve stres gün içinde azaltır. Uygulamanın kendi tahminidir, tıbbi bir ölçüm değildir.'**
  String get energyNote;

  /// No description provided for @energyRecovery.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanma'**
  String get energyRecovery;

  /// No description provided for @energySemantics.
  ///
  /// In tr, this message translates to:
  /// **'Enerji {score}/100, {level}'**
  String energySemantics(Object score, Object level);

  /// No description provided for @energySleep.
  ///
  /// In tr, this message translates to:
  /// **'Uyku'**
  String get energySleep;

  /// No description provided for @energyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Enerji'**
  String get energyTitle;

  /// No description provided for @exerciseConnectFirst.
  ///
  /// In tr, this message translates to:
  /// **'Önce Ana Sayfa\'dan bilekliği bağlayın.'**
  String get exerciseConnectFirst;

  /// No description provided for @exerciseConnectHint.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş egzersizleri görmek için bilekliği bağlayın.'**
  String get exerciseConnectHint;

  /// No description provided for @exerciseCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} egzersiz'**
  String exerciseCount(int count);

  /// No description provided for @exerciseEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz egzersiz kaydı yok.'**
  String get exerciseEmpty;

  /// No description provided for @exerciseInProgress.
  ///
  /// In tr, this message translates to:
  /// **'{sport} sürüyor'**
  String exerciseInProgress(Object sport);

  /// No description provided for @exerciseLast30Days.
  ///
  /// In tr, this message translates to:
  /// **'Son 30 gün'**
  String get exerciseLast30Days;

  /// No description provided for @exercisePausedAt.
  ///
  /// In tr, this message translates to:
  /// **'Duraklatıldı · {time}'**
  String exercisePausedAt(Object time);

  /// No description provided for @exerciseStart.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz başlat'**
  String get exerciseStart;

  /// No description provided for @exerciseThisWeek.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta'**
  String get exerciseThisWeek;

  /// No description provided for @exportEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönemde dışa aktarılacak kayıt yok.'**
  String get exportEmpty;

  /// No description provided for @exportFailed.
  ///
  /// In tr, this message translates to:
  /// **'Dosya hazırlanamadı. Tekrar deneyin.'**
  String get exportFailed;

  /// No description provided for @exportIncludeEcg.
  ///
  /// In tr, this message translates to:
  /// **'EKG kayıtlarını ekle'**
  String get exportIncludeEcg;

  /// No description provided for @exportIncludeEcgNote.
  ///
  /// In tr, this message translates to:
  /// **'Ham EKG verisi dosyayı büyütür.'**
  String get exportIncludeEcgNote;

  /// No description provided for @exportIntro.
  ///
  /// In tr, this message translates to:
  /// **'Ölçümleriniz sağlık sistemlerinin ortak biçimi olan FHIR R4 dosyası olarak hazırlanır. Dosyayı hekiminize gönderebilir ya da bu biçimi okuyan bir uygulamada açabilirsiniz.'**
  String get exportIntro;

  /// No description provided for @exportPeriod.
  ///
  /// In tr, this message translates to:
  /// **'Dönem'**
  String get exportPeriod;

  /// No description provided for @exportPrivacy.
  ///
  /// In tr, this message translates to:
  /// **'Dosya sağlık verisi içerir. Yalnızca güvendiğiniz kişi ve kurumlarla paylaşın. Dosyada adınız yok; yalnızca bu telefona özel bir takma kimlik var.'**
  String get exportPrivacy;

  /// No description provided for @exportRecordCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} kayıt'**
  String exportRecordCount(int count);

  /// No description provided for @exportShare.
  ///
  /// In tr, this message translates to:
  /// **'Dosyayı paylaş'**
  String get exportShare;

  /// No description provided for @exportTitle.
  ///
  /// In tr, this message translates to:
  /// **'Verilerimi dışa aktar'**
  String get exportTitle;

  /// No description provided for @familyAlertBloodPressure.
  ///
  /// In tr, this message translates to:
  /// **'{name}: tansiyon çok yüksek ({systolic}/{diastolic}, tahmini)'**
  String familyAlertBloodPressure(
    String name,
    String systolic,
    String diastolic,
  );

  /// No description provided for @familyAlertFever.
  ///
  /// In tr, this message translates to:
  /// **'{name}: ateş ({value})'**
  String familyAlertFever(String name, String value);

  /// No description provided for @familyAlertHeartRateHigh.
  ///
  /// In tr, this message translates to:
  /// **'{name}: nabız yüksek (en yüksek {value} bpm)'**
  String familyAlertHeartRateHigh(String name, String value);

  /// No description provided for @familyAlertHeartRateLow.
  ///
  /// In tr, this message translates to:
  /// **'{name}: nabız düşük (en düşük {value} bpm)'**
  String familyAlertHeartRateLow(String name, String value);

  /// No description provided for @familyAlertNote.
  ///
  /// In tr, this message translates to:
  /// **'Otomatik uyarıdır, tanı değildir. Kişiye ulaşamıyorsanız ve durum acilse 112\'yi arayın.'**
  String get familyAlertNote;

  /// No description provided for @familyAlertSpo2Low.
  ///
  /// In tr, this message translates to:
  /// **'{name}: SpO2 düşük (en düşük %{value})'**
  String familyAlertSpo2Low(String name, String value);

  /// No description provided for @familyAlertTime.
  ///
  /// In tr, this message translates to:
  /// **'{start} – {end}'**
  String familyAlertTime(String start, String end);

  /// No description provided for @familyAlertTitle.
  ///
  /// In tr, this message translates to:
  /// **'Aile uyarısı'**
  String get familyAlertTitle;

  /// No description provided for @feedbackDetailsValue.
  ///
  /// In tr, this message translates to:
  /// **'Sürüm {version} · {platform}'**
  String feedbackDetailsValue(String version, String platform);

  /// No description provided for @feedbackIncludeDetails.
  ///
  /// In tr, this message translates to:
  /// **'Sürüm ve cihaz bilgisini ekle'**
  String get feedbackIncludeDetails;

  /// No description provided for @feedbackIntro.
  ///
  /// In tr, this message translates to:
  /// **'Bir hata mı buldunuz, bir öneriniz mi var? Yazın, ekibe iletelim.'**
  String get feedbackIntro;

  /// No description provided for @feedbackMessageHint.
  ///
  /// In tr, this message translates to:
  /// **'Ne oldu, ne bekliyordunuz?'**
  String get feedbackMessageHint;

  /// No description provided for @feedbackMessageLabel.
  ///
  /// In tr, this message translates to:
  /// **'Mesajınız'**
  String get feedbackMessageLabel;

  /// No description provided for @feedbackPrivacy.
  ///
  /// In tr, this message translates to:
  /// **'Adınız, kimliğiniz ve sağlık verileriniz gönderilmez. Kişisel bilgi yazmayın.'**
  String get feedbackPrivacy;

  /// No description provided for @feedbackSend.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get feedbackSend;

  /// No description provided for @feedbackThanks.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler, geri bildiriminiz alındı.'**
  String get feedbackThanks;

  /// No description provided for @feedbackTopicBug.
  ///
  /// In tr, this message translates to:
  /// **'Hata'**
  String get feedbackTopicBug;

  /// No description provided for @feedbackTopicIdea.
  ///
  /// In tr, this message translates to:
  /// **'Öneri'**
  String get feedbackTopicIdea;

  /// No description provided for @feedbackTopicOther.
  ///
  /// In tr, this message translates to:
  /// **'Diğer'**
  String get feedbackTopicOther;

  /// No description provided for @healthBloodPressure.
  ///
  /// In tr, this message translates to:
  /// **'Tansiyon'**
  String get healthBloodPressure;

  /// Tansiyon kartı alt yazısı; değerin tahmini olduğunu belirtir.
  ///
  /// In tr, this message translates to:
  /// **'Tahmini · {details}'**
  String healthBloodPressureSubtitle(Object details);

  /// No description provided for @healthConnectHint.
  ///
  /// In tr, this message translates to:
  /// **'Verileri görmek için Ana Sayfa\'dan bilekliği bağlayın.'**
  String get healthConnectHint;

  /// No description provided for @healthEcg.
  ///
  /// In tr, this message translates to:
  /// **'EKG'**
  String get healthEcg;

  /// No description provided for @healthEcgLast.
  ///
  /// In tr, this message translates to:
  /// **'Son ölçüm · {time}'**
  String healthEcgLast(Object time);

  /// No description provided for @healthEcgPrompt.
  ///
  /// In tr, this message translates to:
  /// **'30 saniyelik ölçüm yapın'**
  String get healthEcgPrompt;

  /// No description provided for @healthLastSync.
  ///
  /// In tr, this message translates to:
  /// **'Son güncelleme {time}'**
  String healthLastSync(Object time);

  /// No description provided for @healthNoMeasurement.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm yok'**
  String get healthNoMeasurement;

  /// No description provided for @healthNoRecord.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt yok'**
  String get healthNoRecord;

  /// No description provided for @healthSleep.
  ///
  /// In tr, this message translates to:
  /// **'Uyku'**
  String get healthSleep;

  /// No description provided for @healthSleepLastNight.
  ///
  /// In tr, this message translates to:
  /// **'Dün gece · {start} - {end}'**
  String healthSleepLastNight(Object start, Object end);

  /// No description provided for @healthStepsToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün · hedef {goal}'**
  String healthStepsToday(Object goal);

  /// No description provided for @healthSyncTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Bileklikten güncelle'**
  String get healthSyncTooltip;

  /// No description provided for @healthSyncing.
  ///
  /// In tr, this message translates to:
  /// **'Bileklikten veriler alınıyor…'**
  String get healthSyncing;

  /// No description provided for @healthWeightBmi.
  ///
  /// In tr, this message translates to:
  /// **'VKİ {bmi} · {when}'**
  String healthWeightBmi(String bmi, String when);

  /// No description provided for @healthWeightPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Kilonuzu girin'**
  String get healthWeightPrompt;

  /// No description provided for @homeActiveGoal.
  ///
  /// In tr, this message translates to:
  /// **'Hedef {minutes} dk'**
  String homeActiveGoal(Object minutes);

  /// No description provided for @homeActiveTime.
  ///
  /// In tr, this message translates to:
  /// **'Aktif süre'**
  String get homeActiveTime;

  /// No description provided for @homeAverageStress.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama stres'**
  String get homeAverageStress;

  /// No description provided for @homeAverageStressBand.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama stres · {band}'**
  String homeAverageStressBand(Object band);

  /// No description provided for @homeAverageValue.
  ///
  /// In tr, this message translates to:
  /// **'Ort. {value}'**
  String homeAverageValue(Object value);

  /// No description provided for @homeBalance.
  ///
  /// In tr, this message translates to:
  /// **'Denge'**
  String get homeBalance;

  /// No description provided for @homeBloodOxygen.
  ///
  /// In tr, this message translates to:
  /// **'Kan oksijeni'**
  String get homeBloodOxygen;

  /// No description provided for @homeBpm.
  ///
  /// In tr, this message translates to:
  /// **'{value} bpm'**
  String homeBpm(Object value);

  /// No description provided for @homeCalories.
  ///
  /// In tr, this message translates to:
  /// **'Kalori'**
  String get homeCalories;

  /// No description provided for @homeChartNoData.
  ///
  /// In tr, this message translates to:
  /// **'{title}: ölçüm yok'**
  String homeChartNoData(Object title);

  /// No description provided for @homeChartSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{title}: en düşük {min}, en yüksek {max} {unit}'**
  String homeChartSemantics(Object title, Object min, Object max, Object unit);

  /// No description provided for @homeConnectTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliğe bağlan'**
  String get homeConnectTooltip;

  /// No description provided for @homeConnected.
  ///
  /// In tr, this message translates to:
  /// **'Bağlı'**
  String get homeConnected;

  /// No description provided for @homeConnectedBattery.
  ///
  /// In tr, this message translates to:
  /// **'Bağlı · %{percent}'**
  String homeConnectedBattery(Object percent);

  /// No description provided for @homeConnecting.
  ///
  /// In tr, this message translates to:
  /// **'Bağlanıyor…'**
  String get homeConnecting;

  /// No description provided for @homeDaySummary.
  ///
  /// In tr, this message translates to:
  /// **'Günün özeti'**
  String get homeDaySummary;

  /// No description provided for @homeDeepSleep.
  ///
  /// In tr, this message translates to:
  /// **'Derin uyku {duration}'**
  String homeDeepSleep(Object duration);

  /// No description provided for @homeDisconnectTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantıyı kes'**
  String get homeDisconnectTooltip;

  /// No description provided for @homeEcg.
  ///
  /// In tr, this message translates to:
  /// **'EKG'**
  String get homeEcg;

  /// No description provided for @homeEcgSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'{bpm} bpm · {seconds} sn'**
  String homeEcgSubtitle(Object bpm, Object seconds);

  /// No description provided for @homeEcgSubtitleNoHr.
  ///
  /// In tr, this message translates to:
  /// **'{seconds} sn'**
  String homeEcgSubtitleNoHr(Object seconds);

  /// No description provided for @homeGoodAfternoon.
  ///
  /// In tr, this message translates to:
  /// **'İyi günler'**
  String get homeGoodAfternoon;

  /// No description provided for @homeGoodEvening.
  ///
  /// In tr, this message translates to:
  /// **'İyi akşamlar'**
  String get homeGoodEvening;

  /// No description provided for @homeGoodMorning.
  ///
  /// In tr, this message translates to:
  /// **'Günaydın'**
  String get homeGoodMorning;

  /// No description provided for @homeHeartRateHint.
  ///
  /// In tr, this message translates to:
  /// **'Kalp atış hızınızı görmek için bilekliği gün boyu takın.'**
  String get homeHeartRateHint;

  /// No description provided for @homeHeartRateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kalp atış hızı'**
  String get homeHeartRateLabel;

  /// No description provided for @homeHeroEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Nabzınızı görmek için bilekliği bağlayın.'**
  String get homeHeroEmpty;

  /// No description provided for @homeHeroSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Nabız {value} bpm'**
  String homeHeroSemantics(Object value);

  /// No description provided for @homeHourlyStressSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Saatlik stres sütunları'**
  String get homeHourlyStressSemantics;

  /// No description provided for @homeHrvLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kalp atış hızı değişkenliği'**
  String get homeHrvLabel;

  /// No description provided for @homeKcal.
  ///
  /// In tr, this message translates to:
  /// **'kcal'**
  String get homeKcal;

  /// No description provided for @homeKm.
  ///
  /// In tr, this message translates to:
  /// **'{value} km'**
  String homeKm(Object value);

  /// No description provided for @homeLastMeasured.
  ///
  /// In tr, this message translates to:
  /// **'Son ölçüm {time}'**
  String homeLastMeasured(Object time);

  /// No description provided for @homeListSeparator.
  ///
  /// In tr, this message translates to:
  /// **', '**
  String get homeListSeparator;

  /// No description provided for @homeLive.
  ///
  /// In tr, this message translates to:
  /// **'Canlı'**
  String get homeLive;

  /// No description provided for @homeMeasureNow.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi ölç'**
  String get homeMeasureNow;

  /// No description provided for @homeMs.
  ///
  /// In tr, this message translates to:
  /// **'{value} ms'**
  String homeMs(Object value);

  /// No description provided for @homeNextDay.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki gün'**
  String get homeNextDay;

  /// No description provided for @homeNoRecord.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt yok'**
  String get homeNoRecord;

  /// No description provided for @homeNoSleepLastNight.
  ///
  /// In tr, this message translates to:
  /// **'Dün gece uyku ölçülmedi'**
  String get homeNoSleepLastNight;

  /// No description provided for @homeNoSleepPastHint.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliğin takılı olduğu günlerin özeti burada görünür.'**
  String get homeNoSleepPastHint;

  /// No description provided for @homeNoSleepStages.
  ///
  /// In tr, this message translates to:
  /// **'Uyku evresi yok'**
  String get homeNoSleepStages;

  /// No description provided for @homeNoSleepThisDay.
  ///
  /// In tr, this message translates to:
  /// **'Bu gün için uyku kaydı yok'**
  String get homeNoSleepThisDay;

  /// No description provided for @homeNoSleepTonightHint.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliği bu gece takın; sabah uyku ve toparlanma özetiniz burada olacak.'**
  String get homeNoSleepTonightHint;

  /// No description provided for @homeNotConnected.
  ///
  /// In tr, this message translates to:
  /// **'Bağlı değil'**
  String get homeNotConnected;

  /// No description provided for @homePercent.
  ///
  /// In tr, this message translates to:
  /// **'%{value}'**
  String homePercent(Object value);

  /// No description provided for @homePickDay.
  ///
  /// In tr, this message translates to:
  /// **'Gün seçin'**
  String get homePickDay;

  /// No description provided for @homePrevDay.
  ///
  /// In tr, this message translates to:
  /// **'Önceki gün'**
  String get homePrevDay;

  /// No description provided for @homeQuickActions.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı işlemler'**
  String get homeQuickActions;

  /// No description provided for @homeQuickHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Nabız ölç'**
  String get homeQuickHeartRate;

  /// No description provided for @homeQuickSync.
  ///
  /// In tr, this message translates to:
  /// **'Senkronize'**
  String get homeQuickSync;

  /// No description provided for @homeRange.
  ///
  /// In tr, this message translates to:
  /// **'{min}-{max}'**
  String homeRange(Object min, Object max);

  /// No description provided for @homeRecovery.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanma'**
  String get homeRecovery;

  /// No description provided for @homeRestingHr.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenik nabız {value} bpm'**
  String homeRestingHr(Object value);

  /// No description provided for @homeSleep.
  ///
  /// In tr, this message translates to:
  /// **'Uyku'**
  String get homeSleep;

  /// No description provided for @homeSleepStageItem.
  ///
  /// In tr, this message translates to:
  /// **'{stage} {duration}'**
  String homeSleepStageItem(Object stage, Object duration);

  /// No description provided for @homeSleepStagesSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Uyku evreleri: {stages}'**
  String homeSleepStagesSemantics(Object stages);

  /// No description provided for @homeSleptHrvBandSummary.
  ///
  /// In tr, this message translates to:
  /// **'{duration} uyudunuz, gece HRV ortalamanız {hrv} ms ({band}).'**
  String homeSleptHrvBandSummary(Object duration, Object hrv, Object band);

  /// No description provided for @homeSleptHrvSummary.
  ///
  /// In tr, this message translates to:
  /// **'{duration} uyudunuz, gece HRV ortalamanız {hrv} ms.'**
  String homeSleptHrvSummary(Object duration, Object hrv);

  /// No description provided for @homeSleptSummary.
  ///
  /// In tr, this message translates to:
  /// **'{duration} uyudunuz.'**
  String homeSleptSummary(Object duration);

  /// No description provided for @homeSpo2Hint.
  ///
  /// In tr, this message translates to:
  /// **'Kan oksijeninizi görmek için bilekliği gün boyu takın.'**
  String get homeSpo2Hint;

  /// No description provided for @homeStartWorkout.
  ///
  /// In tr, this message translates to:
  /// **'Egzersize başla'**
  String get homeStartWorkout;

  /// No description provided for @homeStepGoal.
  ///
  /// In tr, this message translates to:
  /// **'Hedef {goal} adım'**
  String homeStepGoal(Object goal);

  /// No description provided for @homeStepGoalProgress.
  ///
  /// In tr, this message translates to:
  /// **'%{percent} · hedef {goal}'**
  String homeStepGoalProgress(Object percent, Object goal);

  /// No description provided for @homeStepGoalSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Adım hedefi: {steps} / {goal}, yüzde {percent}'**
  String homeStepGoalSemantics(Object steps, Object goal, Object percent);

  /// No description provided for @homeSteps.
  ///
  /// In tr, this message translates to:
  /// **'Adım'**
  String get homeSteps;

  /// No description provided for @homeStressHint.
  ///
  /// In tr, this message translates to:
  /// **'Stres ve HRV, bileklik takılıyken gün içinde ölçülür.'**
  String get homeStressHint;

  /// No description provided for @homeStressLevel.
  ///
  /// In tr, this message translates to:
  /// **'Stres düzeyi'**
  String get homeStressLevel;

  /// No description provided for @homeStressLoad.
  ///
  /// In tr, this message translates to:
  /// **'Stres yükü'**
  String get homeStressLoad;

  /// No description provided for @homeSyncing.
  ///
  /// In tr, this message translates to:
  /// **'Senkronize ediliyor…'**
  String get homeSyncing;

  /// No description provided for @homeTimeline.
  ///
  /// In tr, this message translates to:
  /// **'Zaman çizelgesi'**
  String get homeTimeline;

  /// No description provided for @homeTimelineEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz, EKG ve uyku kayıtlarınız burada saat sırasıyla görünür.'**
  String get homeTimelineEmpty;

  /// No description provided for @homeTimelineSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Günün kayıtları'**
  String get homeTimelineSubtitle;

  /// No description provided for @homeToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get homeToday;

  /// No description provided for @homeWeekdayDate.
  ///
  /// In tr, this message translates to:
  /// **'{weekday}, {date}'**
  String homeWeekdayDate(Object weekday, Object date);

  /// No description provided for @homeWokeUp.
  ///
  /// In tr, this message translates to:
  /// **'Uyandınız'**
  String get homeWokeUp;

  /// No description provided for @homeWokeUpSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'{duration} uyku · {time} yatış'**
  String homeWokeUpSubtitle(Object duration, Object time);

  /// No description provided for @homeWorkoutSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'{duration} · {kcal} kcal'**
  String homeWorkoutSubtitle(Object duration, Object kcal);

  /// No description provided for @homeYesterday.
  ///
  /// In tr, this message translates to:
  /// **'Dün'**
  String get homeYesterday;

  /// No description provided for @hpActivity.
  ///
  /// In tr, this message translates to:
  /// **'Adım, mesafe ve kalori'**
  String get hpActivity;

  /// No description provided for @hpAuto.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik eşitlendikçe yeni veriler kendiliğinden aktarılır.'**
  String get hpAuto;

  /// No description provided for @hpBody.
  ///
  /// In tr, this message translates to:
  /// **'Kilo, yağ oranı ve VKİ'**
  String get hpBody;

  /// No description provided for @hpChooseTypes.
  ///
  /// In tr, this message translates to:
  /// **'Aktarılacak veriler'**
  String get hpChooseTypes;

  /// No description provided for @hpConnect.
  ///
  /// In tr, this message translates to:
  /// **'{platform} ile bağlan'**
  String hpConnect(Object platform);

  /// No description provided for @hpConnected.
  ///
  /// In tr, this message translates to:
  /// **'Bağlı'**
  String get hpConnected;

  /// No description provided for @hpDenied.
  ///
  /// In tr, this message translates to:
  /// **'İzin verilmedi. {platform} ayarlarından izin verebilirsiniz.'**
  String hpDenied(Object platform);

  /// No description provided for @hpDisconnect.
  ///
  /// In tr, this message translates to:
  /// **'Aktarımı durdur'**
  String get hpDisconnect;

  /// No description provided for @hpDisconnectNote.
  ///
  /// In tr, this message translates to:
  /// **'Daha önce yazılan veriler {platform} içinde kalır; silmek için {platform} ayarlarını kullanın.'**
  String hpDisconnectNote(Object platform);

  /// No description provided for @hpExportNow.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi aktar'**
  String get hpExportNow;

  /// No description provided for @hpExported.
  ///
  /// In tr, this message translates to:
  /// **'{records} aktarıldı'**
  String hpExported(Object records);

  /// No description provided for @hpHrv.
  ///
  /// In tr, this message translates to:
  /// **'Kalp atış hızı değişkenliği (HRV)'**
  String get hpHrv;

  /// No description provided for @hpIntro.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik verileriniz {platform} uygulamasına yazılır; telefonunuzdaki diğer sağlık uygulamaları da görebilir. Hangi türlerin aktarılacağını siz seçersiniz.'**
  String hpIntro(Object platform);

  /// No description provided for @hpLastExport.
  ///
  /// In tr, this message translates to:
  /// **'Son aktarım: {time} · {records}'**
  String hpLastExport(Object time, Object records);

  /// No description provided for @hpNever.
  ///
  /// In tr, this message translates to:
  /// **'Henüz aktarılmadı'**
  String get hpNever;

  /// No description provided for @hpNotExported.
  ///
  /// In tr, this message translates to:
  /// **'Tansiyon tahmini olduğu için aktarılmaz. EKG kayıtlarını sağlık platformları dışarıdan kabul etmez.'**
  String get hpNotExported;

  /// No description provided for @hpNothingNew.
  ///
  /// In tr, this message translates to:
  /// **'Aktarılacak yeni kayıt yok'**
  String get hpNothingNew;

  /// No description provided for @hpPermissionNote.
  ///
  /// In tr, this message translates to:
  /// **'Devam edince {platform} izin penceresi açılır; orada da tek tek seçebilirsiniz.'**
  String hpPermissionNote(Object platform);

  /// No description provided for @hpRecords.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, =0{kayıt yok} other{{count} kayıt}}'**
  String hpRecords(num count);

  /// No description provided for @hpTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık uygulaması'**
  String get hpTitle;

  /// No description provided for @hpFailed.
  ///
  /// In tr, this message translates to:
  /// **'{platform} aktarımı tamamlanamadı. Kalan kayıtlar bir sonraki aktarımda yeniden denenecek.'**
  String hpFailed(Object platform);

  /// No description provided for @hpUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'{platform} bu telefonda yok. Google Play\'den yükleyebilirsiniz.'**
  String hpUnavailable(Object platform);

  /// No description provided for @hpWorkouts.
  ///
  /// In tr, this message translates to:
  /// **'Egzersizler'**
  String get hpWorkouts;

  /// No description provided for @hrvBeats.
  ///
  /// In tr, this message translates to:
  /// **'Atım'**
  String get hrvBeats;

  /// No description provided for @hrvDetailEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Son bir haftada gece atım aralığı ölçümü yok. Bilekliği uyurken takın.'**
  String get hrvDetailEmpty;

  /// No description provided for @hrvDetailNight.
  ///
  /// In tr, this message translates to:
  /// **'{date} sabahına kadarki gece'**
  String hrvDetailNight(Object date);

  /// No description provided for @hrvDetailNote.
  ///
  /// In tr, this message translates to:
  /// **'Gece ölçülen atım aralıklarından hesaplanır. RMSSD kısa süreli, SDNN genel değişkenliği gösterir; kendi eğiliminizle karşılaştırın.'**
  String get hrvDetailNote;

  /// No description provided for @hrvDetailTitle.
  ///
  /// In tr, this message translates to:
  /// **'Gece HRV ayrıntısı'**
  String get hrvDetailTitle;

  /// No description provided for @hrvMeanHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama nabız'**
  String get hrvMeanHeartRate;

  /// No description provided for @hrvPnn50.
  ///
  /// In tr, this message translates to:
  /// **'pNN50'**
  String get hrvPnn50;

  /// No description provided for @hrvRmssd.
  ///
  /// In tr, this message translates to:
  /// **'RMSSD'**
  String get hrvRmssd;

  /// No description provided for @hrvSdnn.
  ///
  /// In tr, this message translates to:
  /// **'SDNN'**
  String get hrvSdnn;

  /// No description provided for @issueBusy.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik şu an başka bir egzersizde ya da ölçümde.'**
  String get issueBusy;

  /// No description provided for @issueFailed.
  ///
  /// In tr, this message translates to:
  /// **'Bileklikle iletişim kurulamadı. Yakında ve açık olduğundan emin olun.'**
  String get issueFailed;

  /// No description provided for @issueNoEcgSignal.
  ///
  /// In tr, this message translates to:
  /// **'EKG verisi alınamadı. Bilekliği takıp parmağınızı elektroda dokundurun.'**
  String get issueNoEcgSignal;

  /// No description provided for @issueNoSpotSignal.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm alınamadı. Bilekliği biraz sıkılaştırıp tekrar deneyin.'**
  String get issueNoSpotSignal;

  /// No description provided for @issueNotPaired.
  ///
  /// In tr, this message translates to:
  /// **'Önce Profil > Cihaz bölümünden bilekliğinizi eşleştirin.'**
  String get issueNotPaired;

  /// No description provided for @languagePickHint.
  ///
  /// In tr, this message translates to:
  /// **'Daha sonra Profil ekranından değiştirebilirsiniz.'**
  String get languagePickHint;

  /// No description provided for @languagePickTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dilinizi seçin'**
  String get languagePickTitle;

  /// No description provided for @languageSystem.
  ///
  /// In tr, this message translates to:
  /// **'Telefonun dili'**
  String get languageSystem;

  /// No description provided for @languageTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dil'**
  String get languageTitle;

  /// No description provided for @liveCancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get liveCancel;

  /// No description provided for @liveConfirmBody.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz kaydedilip özet gösterilecek.'**
  String get liveConfirmBody;

  /// No description provided for @liveConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Egzersizi bitir'**
  String get liveConfirmTitle;

  /// No description provided for @liveContinue.
  ///
  /// In tr, this message translates to:
  /// **'Devam et'**
  String get liveContinue;

  /// No description provided for @liveFinish.
  ///
  /// In tr, this message translates to:
  /// **'Bitir'**
  String get liveFinish;

  /// No description provided for @liveInactiveBody.
  ///
  /// In tr, this message translates to:
  /// **'Son {minutes} dakikada {steps} adımdan az attınız. Egzersizi bitirmek ister misiniz?'**
  String liveInactiveBody(int minutes, int steps);

  /// No description provided for @liveInactiveTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hareketsiz görünüyorsunuz'**
  String get liveInactiveTitle;

  /// No description provided for @livePause.
  ///
  /// In tr, this message translates to:
  /// **'Duraklat'**
  String get livePause;

  /// No description provided for @livePaused.
  ///
  /// In tr, this message translates to:
  /// **'Duraklatıldı'**
  String get livePaused;

  /// No description provided for @measureEcg.
  ///
  /// In tr, this message translates to:
  /// **'EKG'**
  String get measureEcg;

  /// No description provided for @measureEcgHint.
  ///
  /// In tr, this message translates to:
  /// **'Parmağınızı elektroda dokundurarak'**
  String get measureEcgHint;

  /// No description provided for @measureHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Nabız'**
  String get measureHeartRate;

  /// No description provided for @measureSheetTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ne ölçmek istersiniz?'**
  String get measureSheetTitle;

  /// No description provided for @measureSpo2.
  ///
  /// In tr, this message translates to:
  /// **'Kan oksijeni (SpO2)'**
  String get measureSpo2;

  /// No description provided for @measureTakes.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşık {seconds} saniye sürer'**
  String measureTakes(Object seconds);

  /// No description provided for @metricBmi.
  ///
  /// In tr, this message translates to:
  /// **'VKİ'**
  String get metricBmi;

  /// No description provided for @metricBodyFat.
  ///
  /// In tr, this message translates to:
  /// **'Vücut yağ oranı'**
  String get metricBodyFat;

  /// No description provided for @metricCalories.
  ///
  /// In tr, this message translates to:
  /// **'Kalori'**
  String get metricCalories;

  /// No description provided for @measurementListTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ayrıntılı Ölçüm Verileri'**
  String get measurementListTitle;

  /// No description provided for @measurementListOpen.
  ///
  /// In tr, this message translates to:
  /// **'Ayrıntılı ölçüm verileri'**
  String get measurementListOpen;

  /// No description provided for @measurementListCount.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, =1{1 ölçüm} other{{count} ölçüm}}'**
  String measurementListCount(int count);

  /// No description provided for @measurementListEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönem için ölçüm yok. Bilekliği takın; ölçümler geldikçe burada en yenisi üstte listelenir.'**
  String get measurementListEmpty;

  /// No description provided for @metricDetailAbove.
  ///
  /// In tr, this message translates to:
  /// **'> {value}'**
  String metricDetailAbove(Object value);

  /// No description provided for @metricDetailBands.
  ///
  /// In tr, this message translates to:
  /// **'Aralıklar'**
  String get metricDetailBands;

  /// Tansiyonun tahmini olduğu notu; her dilde bu anlam korunmalı.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik tansiyonu tahmini olarak hesaplar. Tanı ve tedavi için onaylı bir tansiyon aleti kullanın.'**
  String get metricDetailBpEstimate;

  /// No description provided for @metricDetailDailyAverage.
  ///
  /// In tr, this message translates to:
  /// **'Günlük ortalama'**
  String get metricDetailDailyAverage;

  /// No description provided for @metricDetailNext.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki'**
  String get metricDetailNext;

  /// No description provided for @metricDetailNoData.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönem için kayıt yok'**
  String get metricDetailNoData;

  /// No description provided for @metricDetailPrevious.
  ///
  /// In tr, this message translates to:
  /// **'Önceki'**
  String get metricDetailPrevious;

  /// No description provided for @metricDetailTotal.
  ///
  /// In tr, this message translates to:
  /// **'Toplam'**
  String get metricDetailTotal;

  /// No description provided for @metricDetailWeekRange.
  ///
  /// In tr, this message translates to:
  /// **'{start} - {end}'**
  String metricDetailWeekRange(Object start, Object end);

  /// No description provided for @metricDiastolic.
  ///
  /// In tr, this message translates to:
  /// **'Tansiyon (küçük)'**
  String get metricDiastolic;

  /// No description provided for @metricDistance.
  ///
  /// In tr, this message translates to:
  /// **'Mesafe'**
  String get metricDistance;

  /// No description provided for @metricHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Kalp Atış Hızı'**
  String get metricHeartRate;

  /// No description provided for @metricHrv.
  ///
  /// In tr, this message translates to:
  /// **'Kalp Atış Hızı Değişkenliği'**
  String get metricHrv;

  /// No description provided for @metricMuscleMass.
  ///
  /// In tr, this message translates to:
  /// **'Kas kütlesi'**
  String get metricMuscleMass;

  /// No description provided for @metricPpi.
  ///
  /// In tr, this message translates to:
  /// **'Atım aralığı'**
  String get metricPpi;

  /// No description provided for @metricRespiratoryRate.
  ///
  /// In tr, this message translates to:
  /// **'Solunum Hızı'**
  String get metricRespiratoryRate;

  /// No description provided for @metricSpo2.
  ///
  /// In tr, this message translates to:
  /// **'Kan Oksijen Doygunluğu'**
  String get metricSpo2;

  /// No description provided for @metricSteps.
  ///
  /// In tr, this message translates to:
  /// **'Adım'**
  String get metricSteps;

  /// No description provided for @metricStress.
  ///
  /// In tr, this message translates to:
  /// **'Stres'**
  String get metricStress;

  /// No description provided for @metricSystolic.
  ///
  /// In tr, this message translates to:
  /// **'Tansiyon (büyük)'**
  String get metricSystolic;

  /// No description provided for @metricTemperature.
  ///
  /// In tr, this message translates to:
  /// **'Vücut Isısı'**
  String get metricTemperature;

  /// No description provided for @metricWeight.
  ///
  /// In tr, this message translates to:
  /// **'Kilo'**
  String get metricWeight;

  /// No description provided for @navExercise.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz'**
  String get navExercise;

  /// No description provided for @navHealth.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık'**
  String get navHealth;

  /// No description provided for @navHome.
  ///
  /// In tr, this message translates to:
  /// **'Ana Sayfa'**
  String get navHome;

  /// No description provided for @navProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @navSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Ana menü'**
  String get navSemantics;

  /// No description provided for @noValue.
  ///
  /// In tr, this message translates to:
  /// **'--'**
  String get noValue;

  /// No description provided for @pairBluetoothDenied.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik aramak için Bluetooth izni gerekiyor. Telefonun ayarlarından bu uygulamaya izin verip tekrar deneyin.'**
  String get pairBluetoothDenied;

  /// No description provided for @pairBluetoothOff.
  ///
  /// In tr, this message translates to:
  /// **'Bluetooth kapalı. Telefonun Bluetooth\'unu açıp tekrar deneyin.'**
  String get pairBluetoothOff;

  /// No description provided for @pairBluetoothUnsupported.
  ///
  /// In tr, this message translates to:
  /// **'Bu cihaz bilekliğin kullandığı Bluetooth Low Energy\'yi desteklemiyor.'**
  String get pairBluetoothUnsupported;

  /// No description provided for @pairCode.
  ///
  /// In tr, this message translates to:
  /// **'Adresle eşleştir'**
  String get pairCode;

  /// No description provided for @pairCodeHint.
  ///
  /// In tr, this message translates to:
  /// **'Kutudaki ya da bilekliğin arkasındaki QR kodunun altında yazan adresi girin.'**
  String get pairCodeHint;

  /// No description provided for @pairCodeInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Adres 12 karakterdir, ör. A1:B2:C3:D4:E5:F6'**
  String get pairCodeInvalid;

  /// No description provided for @pairCodeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Cihaz adresi'**
  String get pairCodeLabel;

  /// No description provided for @pairCodeNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Bu adreste bir bileklik bulunamadı.'**
  String get pairCodeNotFound;

  /// No description provided for @pairConnect.
  ///
  /// In tr, this message translates to:
  /// **'Bağlan'**
  String get pairConnect;

  /// No description provided for @pairConnected.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik bağlandı.'**
  String get pairConnected;

  /// No description provided for @pairFound.
  ///
  /// In tr, this message translates to:
  /// **'Bulunan bileklikler'**
  String get pairFound;

  /// No description provided for @pairNoneFound.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik bulunamadı. Şarjlı ve yakında olduğundan emin olup tekrar deneyin.'**
  String get pairNoneFound;

  /// No description provided for @pairNote.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliği şarj edin ve telefonun yakınında tutun. Bluetooth açık olmalı.'**
  String get pairNote;

  /// No description provided for @pairQr.
  ///
  /// In tr, this message translates to:
  /// **'QR kodu tara'**
  String get pairQr;

  /// No description provided for @pairQrHint.
  ///
  /// In tr, this message translates to:
  /// **'Kutudaki ya da bilekliğin arkasındaki QR kodunu çerçevenin içine getirin.'**
  String get pairQrHint;

  /// No description provided for @pairQrInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Bu QR kodunda bileklik adresi yok.'**
  String get pairQrInvalid;

  /// No description provided for @pairScan.
  ///
  /// In tr, this message translates to:
  /// **'Aramayı başlat'**
  String get pairScan;

  /// No description provided for @pairScanning.
  ///
  /// In tr, this message translates to:
  /// **'Aranıyor…'**
  String get pairScanning;

  /// No description provided for @pairSignal.
  ///
  /// In tr, this message translates to:
  /// **'Sinyal {rssi}'**
  String pairSignal(Object rssi);

  /// No description provided for @pairSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliğinizi bağlayın, ölçümleriniz telefonunuza gelsin.'**
  String get pairSubtitle;

  /// No description provided for @pairTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik eşleştirme'**
  String get pairTitle;

  /// No description provided for @periodDay.
  ///
  /// In tr, this message translates to:
  /// **'Gün'**
  String get periodDay;

  /// No description provided for @periodMonth.
  ///
  /// In tr, this message translates to:
  /// **'Ay'**
  String get periodMonth;

  /// No description provided for @periodWeek.
  ///
  /// In tr, this message translates to:
  /// **'Hafta'**
  String get periodWeek;

  /// No description provided for @personalInfoTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kişisel bilgiler'**
  String get personalInfoTitle;

  /// No description provided for @privacyAuditBody.
  ///
  /// In tr, this message translates to:
  /// **'Portalda verinize yapılan her erişim, reddedilen denemeler dahil, kaydedilir. Kimin ne zaman baktığını uygulamadan görebilirsiniz.'**
  String get privacyAuditBody;

  /// No description provided for @privacyAuditTitle.
  ///
  /// In tr, this message translates to:
  /// **'Erişim kayıtları'**
  String get privacyAuditTitle;

  /// No description provided for @privacyContactBody.
  ///
  /// In tr, this message translates to:
  /// **'Veri sorumlusunun unvanı, adresi ve başvuru yolu yayından önce burada yer alacak. Uygulama içinden Profil > Geri bildirim ile de bize yazabilirsiniz.'**
  String get privacyContactBody;

  /// No description provided for @privacyContactTitle.
  ///
  /// In tr, this message translates to:
  /// **'İletişim'**
  String get privacyContactTitle;

  /// No description provided for @privacyDataBody.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliğin ölçtükleri: nabız, kalp atış hızı değişkenliği (HRV), kandaki oksijen (SpO2), EKG, uyku, adım, egzersiz, vücut ısısı, stres ve tahmini tansiyon. Sizin girdikleriniz: yaş, boy, kilo, cinsiyet, vücut kompozisyonu ve hatırlatıcılar. Bilekliğin Bluetooth adresi. Adınız, TC kimlik numaranız ya da telefonunuz istenmez; portalda rastgele bir takma kimlikle tanınırsınız. E-posta adresinizi yalnızca isterseniz, hesabınıza başka telefondan girebilmek için verirsiniz; adres şifreli saklanır, yalnızca doğrulama ve giriş kodu göndermek için kullanılır ve sağlık verinizi görenlere gösterilmez. Tanıtım sitesindeki iş birliği formunu doldurursanız adınız, kurumunuz, e-postanız ve mesajınız yalnızca size dönmek için şifreli saklanır; sağlık verisiyle birleştirilmez. Ön kayıt formunda yalnızca e-postanız alınır ve uygulama mağazalara çıktığında tek bir duyuru için kullanılır.'**
  String get privacyDataBody;

  /// No description provided for @privacyDataTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hangi verileri işliyoruz?'**
  String get privacyDataTitle;

  /// No description provided for @privacyDraft.
  ///
  /// In tr, this message translates to:
  /// **'Taslak: Bu metin hukuk incelemesinden geçmedi. Veri sorumlusunun unvanı, adresi ve saklama süreleri yayından önce eklenecek.'**
  String get privacyDraft;

  /// No description provided for @privacyIntro.
  ///
  /// In tr, this message translates to:
  /// **'Bu metin, Bileklik uygulamasının ve portalının kişisel verilerinizi nasıl işlediğini 6698 sayılı Kişisel Verilerin Korunması Kanunu (KVKK) kapsamında anlatır.'**
  String get privacyIntro;

  /// No description provided for @privacyLegalBody.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık verileri özel nitelikli kişisel veridir ve açık rızanızla işlenir (KVKK madde 6). Her paylaşım için ayrı rıza alınır: kiminle, hangi türlerin, ne kadar süreyle paylaşılacağını siz seçersiniz ve rızanızı istediğiniz an geri alırsınız.'**
  String get privacyLegalBody;

  /// No description provided for @privacyLegalTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hukuki sebep'**
  String get privacyLegalTitle;

  /// No description provided for @privacyPurposeBody.
  ///
  /// In tr, this message translates to:
  /// **'Ölçümlerinizi size göstermek; sizin seçtiğiniz hekim, araştırma kurumu ve aile üyeleriyle paylaşmak; isterseniz Apple Sağlık ya da Health Connect\'e yazmak. Verileriniz reklam için kullanılmaz ve satılmaz.'**
  String get privacyPurposeBody;

  /// No description provided for @privacyPurposeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Neden işliyoruz?'**
  String get privacyPurposeTitle;

  /// No description provided for @privacyRetentionBody.
  ///
  /// In tr, this message translates to:
  /// **'Telefondaki veriler uygulamayı silene kadar kalır. Portaldaki ölçümler siz silene kadar kalır; paylaşım rızası bitince takipçi artık göremez. Erişim kayıtları yasal saklama yükümlülüğü nedeniyle silmeden sonra da tutulur.'**
  String get privacyRetentionBody;

  /// No description provided for @privacyRetentionTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ne kadar süre saklanır?'**
  String get privacyRetentionTitle;

  /// No description provided for @privacyRightsBody.
  ///
  /// In tr, this message translates to:
  /// **'KVKK madde 11 kapsamında verilerinizin işlenip işlenmediğini öğrenebilir, düzeltilmesini ya da silinmesini isteyebilir, rızanızı geri alabilirsiniz. Uygulamadan: paylaşımları Profil > Hekim ve araştırma kurumu ile Profil > Sağlık topluluğu bölümlerinden kaldırabilir, portaldaki verilerinizi Profil > Portal hesabı\'ndan silebilir, tüm verinizi Profil > Verilerimi dışa aktar ile FHIR dosyası olarak alabilirsiniz. Hesabınızı tamamen silmek için Profil > Kişisel bilgiler > Hesabı sil: telefondaki tüm veriler ve portaldaki hesabınız silinir, paylaşımlarınız biter.'**
  String get privacyRightsBody;

  /// No description provided for @privacyRightsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Haklarınız'**
  String get privacyRightsTitle;

  /// No description provided for @privacySharingBody.
  ///
  /// In tr, this message translates to:
  /// **'Yalnızca rıza verdiğiniz hekim, araştırma kurumu ya da aile grubu üyeleri, yalnızca seçtiğiniz türleri ve rıza süresince görür. Kilo ve vücut kompozisyonu gibi elle girdiğiniz değerler yalnızca “Vücut ölçüleri”ni ayrıca seçerseniz paylaşılır. Apple Sağlık ya da Health Connect\'e yalnızca seçtiğiniz türler yazılır; uygulama oradan veri okumaz. Geri bildirimler kimliğinize bağlanmaz. Hekiminize, paylaştığınız türlerde belirgin bir değişiklik olduğunda (örneğin SpO2 uzun süre düşükse ya da bir gündür veri gelmiyorsa) portal otomatik uyarı gösterir; bu uyarılar tanı değildir ve portaldaki verinizi silince onlar da silinir. Bir aile grubu için \"Acil durumda grubu uyar\"ı ayrıca açarsanız, o grupla paylaştığınız türlerdeki aynı uyarılar grup üyelerine de gösterilir. Gruplarda görünen adınızı siz yazarsınız; yalnızca o grupların üyeleri görür.'**
  String get privacySharingBody;

  /// No description provided for @privacySharingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kimlerle paylaşılır?'**
  String get privacySharingTitle;

  /// No description provided for @privacyStorageBody.
  ///
  /// In tr, this message translates to:
  /// **'Ölçümler telefonunuzda şifreli bir veritabanında durur; anahtarı telefonun güvenli bölgesindedir (iOS Keychain, Android Keystore). Bu veriler telefon yedeğine girmez. Portala yalnızca paylaşmayı seçtiğiniz türler gider ve orada da şifreli saklanır. Takma adınız, doğum tarihiniz ve profil resminiz yalnızca telefonda kalır; doğum tarihinizden hesaplanan yaş bilekliğe yazılır.'**
  String get privacyStorageBody;

  /// No description provided for @privacyStorageTitle.
  ///
  /// In tr, this message translates to:
  /// **'Veriler nerede durur?'**
  String get privacyStorageTitle;

  /// No description provided for @privacyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik politikası'**
  String get privacyTitle;

  /// No description provided for @profileAge.
  ///
  /// In tr, this message translates to:
  /// **'Yaş'**
  String get profileAge;

  /// No description provided for @profileConnectFirst.
  ///
  /// In tr, this message translates to:
  /// **'Bilgileri kaydetmek için önce bilekliği bağlayın.'**
  String get profileConnectFirst;

  /// No description provided for @profileDevice.
  ///
  /// In tr, this message translates to:
  /// **'Cihaz: {mac}'**
  String profileDevice(Object mac);

  /// No description provided for @profileFemale.
  ///
  /// In tr, this message translates to:
  /// **'Kadın'**
  String get profileFemale;

  /// No description provided for @profileHeight.
  ///
  /// In tr, this message translates to:
  /// **'Boy'**
  String get profileHeight;

  /// No description provided for @profileMale.
  ///
  /// In tr, this message translates to:
  /// **'Erkek'**
  String get profileMale;

  /// No description provided for @profileMenuAbout.
  ///
  /// In tr, this message translates to:
  /// **'Hakkında'**
  String get profileMenuAbout;

  /// No description provided for @profileMenuCommunity.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık topluluğu'**
  String get profileMenuCommunity;

  /// No description provided for @profileMenuCommunitySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Aile grupları ve paylaşım izinleri'**
  String get profileMenuCommunitySubtitle;

  /// No description provided for @profileMenuDevice.
  ///
  /// In tr, this message translates to:
  /// **'Cihaz'**
  String get profileMenuDevice;

  /// No description provided for @profileMenuDeviceConnected.
  ///
  /// In tr, this message translates to:
  /// **'Bağlı · pil %{battery}'**
  String profileMenuDeviceConnected(Object battery);

  /// No description provided for @profileMenuDeviceNone.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik bağlı değil'**
  String get profileMenuDeviceNone;

  /// No description provided for @profileMenuExport.
  ///
  /// In tr, this message translates to:
  /// **'Verilerimi dışa aktar'**
  String get profileMenuExport;

  /// No description provided for @profileMenuExportSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Hekiminize ya da başka bir uygulamaya FHIR dosyası'**
  String get profileMenuExportSubtitle;

  /// No description provided for @profileMenuFeedback.
  ///
  /// In tr, this message translates to:
  /// **'Geri bildirim'**
  String get profileMenuFeedback;

  /// No description provided for @profileMenuGeneral.
  ///
  /// In tr, this message translates to:
  /// **'Genel ayarlar'**
  String get profileMenuGeneral;

  /// No description provided for @profileMenuGeneralSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Dil, saat biçimi, birimler'**
  String get profileMenuGeneralSubtitle;

  /// No description provided for @profileMenuPersonalEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Yaş, boy ve kilonuzu girin'**
  String get profileMenuPersonalEmpty;

  /// No description provided for @profileMenuPersonalSummary.
  ///
  /// In tr, this message translates to:
  /// **'{age} yaş · {height} cm · {weight} kg'**
  String profileMenuPersonalSummary(Object age, Object height, Object weight);

  /// No description provided for @profileMenuResearch.
  ///
  /// In tr, this message translates to:
  /// **'Hekim ve araştırma kurumu'**
  String get profileMenuResearch;

  /// No description provided for @profileMenuResearchSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Davet koduyla veri paylaşımı'**
  String get profileMenuResearchSubtitle;

  /// No description provided for @profileMenuThirdParty.
  ///
  /// In tr, this message translates to:
  /// **'Health Connect ve Apple Health'**
  String get profileMenuThirdParty;

  /// No description provided for @profileMenuThirdPartySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Verileri telefonun sağlık uygulamasına aktar'**
  String get profileMenuThirdPartySubtitle;

  /// No description provided for @profileMenuVersion.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama sürümü'**
  String get profileMenuVersion;

  /// No description provided for @profileRangeError.
  ///
  /// In tr, this message translates to:
  /// **'{min} ile {max} arasında olmalı'**
  String profileRangeError(Object min, Object max);

  /// No description provided for @profileSave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get profileSave;

  /// No description provided for @profileSaved.
  ///
  /// In tr, this message translates to:
  /// **'Bilgiler bilekliğe kaydedildi'**
  String get profileSaved;

  /// No description provided for @profileSectionApp.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama'**
  String get profileSectionApp;

  /// No description provided for @profileSectionSettings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get profileSectionSettings;

  /// No description provided for @profileSectionSharing.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşım ve bağlantılar'**
  String get profileSectionSharing;

  /// No description provided for @profileTitle.
  ///
  /// In tr, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileUnitCm.
  ///
  /// In tr, this message translates to:
  /// **'cm'**
  String get profileUnitCm;

  /// No description provided for @profileUnitKg.
  ///
  /// In tr, this message translates to:
  /// **'kg'**
  String get profileUnitKg;

  /// No description provided for @profileUnitYears.
  ///
  /// In tr, this message translates to:
  /// **'yıl'**
  String get profileUnitYears;

  /// No description provided for @profileWeight.
  ///
  /// In tr, this message translates to:
  /// **'Kilo'**
  String get profileWeight;

  /// No description provided for @progressTitle.
  ///
  /// In tr, this message translates to:
  /// **'İlerleme'**
  String get progressTitle;

  /// No description provided for @qrCameraDenied.
  ///
  /// In tr, this message translates to:
  /// **'Kamera izni verilmedi. Telefonun ayarlarından izin verin ya da kodu elle girin.'**
  String get qrCameraDenied;

  /// No description provided for @qrCameraUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Kamera açılamadı. Kodu elle girebilirsiniz.'**
  String get qrCameraUnavailable;

  /// No description provided for @qrManual.
  ///
  /// In tr, this message translates to:
  /// **'Kodu elle gir'**
  String get qrManual;

  /// No description provided for @reminderAddMedication.
  ///
  /// In tr, this message translates to:
  /// **'İlaç saati ekle'**
  String get reminderAddMedication;

  /// No description provided for @reminderAddWater.
  ///
  /// In tr, this message translates to:
  /// **'Su saati ekle'**
  String get reminderAddWater;

  /// No description provided for @reminderAlarm.
  ///
  /// In tr, this message translates to:
  /// **'Çalar saat'**
  String get reminderAlarm;

  /// No description provided for @reminderCount.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, =0{Hatırlatıcı yok} =1{1 hatırlatıcı} other{{count} hatırlatıcı}}'**
  String reminderCount(int count);

  /// No description provided for @reminderDelete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get reminderDelete;

  /// No description provided for @reminderDuplicate.
  ///
  /// In tr, this message translates to:
  /// **'Bu saatte aynı türde bir hatırlatıcı zaten var.'**
  String get reminderDuplicate;

  /// No description provided for @reminderEdit.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatıcıyı düzenle'**
  String get reminderEdit;

  /// No description provided for @reminderEmptyMedication.
  ///
  /// In tr, this message translates to:
  /// **'İlaç saatlerinizi ekleyin; bileklik o saatte titrer.'**
  String get reminderEmptyMedication;

  /// No description provided for @reminderEmptyWater.
  ///
  /// In tr, this message translates to:
  /// **'Gün içinde su içmeyi hatırlatması için saat ekleyin.'**
  String get reminderEmptyWater;

  /// No description provided for @reminderLabel.
  ///
  /// In tr, this message translates to:
  /// **'İlaç adı (isteğe bağlı)'**
  String get reminderLabel;

  /// No description provided for @reminderLabelHint.
  ///
  /// In tr, this message translates to:
  /// **'ör. Sabah ilacı'**
  String get reminderLabelHint;

  /// No description provided for @reminderLabelNote.
  ///
  /// In tr, this message translates to:
  /// **'Bileklikte Latin harfleriyle saklanır (ş → s gibi).'**
  String get reminderLabelNote;

  /// No description provided for @reminderMedication.
  ///
  /// In tr, this message translates to:
  /// **'İlaç'**
  String get reminderMedication;

  /// No description provided for @reminderNewMedication.
  ///
  /// In tr, this message translates to:
  /// **'Yeni ilaç hatırlatıcısı'**
  String get reminderNewMedication;

  /// No description provided for @reminderNewWater.
  ///
  /// In tr, this message translates to:
  /// **'Yeni su hatırlatıcısı'**
  String get reminderNewWater;

  /// No description provided for @reminderSave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get reminderSave;

  /// No description provided for @reminderTime.
  ///
  /// In tr, this message translates to:
  /// **'Saat'**
  String get reminderTime;

  /// No description provided for @reminderWater.
  ///
  /// In tr, this message translates to:
  /// **'Su'**
  String get reminderWater;

  /// No description provided for @reminderWeekdays.
  ///
  /// In tr, this message translates to:
  /// **'Hafta içi'**
  String get reminderWeekdays;

  /// No description provided for @reminderWeekend.
  ///
  /// In tr, this message translates to:
  /// **'Hafta sonu'**
  String get reminderWeekend;

  /// No description provided for @remindersFull.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik en fazla {max} hatırlatıcı tutabilir.'**
  String remindersFull(int max);

  /// No description provided for @remindersIntro.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatma saati gelince bileklik titrer; telefona bildirim gelmez.'**
  String get remindersIntro;

  /// No description provided for @remindersLoadFailed.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatıcılar bileklikten okunamadı.'**
  String get remindersLoadFailed;

  /// No description provided for @remindersNotConnected.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatıcıları görmek ve değiştirmek için bilekliği bağlayın.'**
  String get remindersNotConnected;

  /// No description provided for @remindersSaveFailed.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatıcı bilekliğe yazılamadı. Tekrar deneyin.'**
  String get remindersSaveFailed;

  /// No description provided for @remindersTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatıcılar'**
  String get remindersTitle;

  /// No description provided for @reportAverageSteps.
  ///
  /// In tr, this message translates to:
  /// **'Günlük ortalama adım'**
  String get reportAverageSteps;

  /// No description provided for @reportDown.
  ///
  /// In tr, this message translates to:
  /// **'Azaldı'**
  String get reportDown;

  /// No description provided for @reportEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta için veri yok.'**
  String get reportEmpty;

  /// No description provided for @reportGoalDays.
  ///
  /// In tr, this message translates to:
  /// **'Hedefe ulaşılan gün'**
  String get reportGoalDays;

  /// No description provided for @reportHrv.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama HRV'**
  String get reportHrv;

  /// No description provided for @reportSleep.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama uyku'**
  String get reportSleep;

  /// No description provided for @reportSteps.
  ///
  /// In tr, this message translates to:
  /// **'Toplam adım'**
  String get reportSteps;

  /// No description provided for @reportStress.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama stres'**
  String get reportStress;

  /// No description provided for @reportUp.
  ///
  /// In tr, this message translates to:
  /// **'Arttı'**
  String get reportUp;

  /// No description provided for @reportVsPrevious.
  ///
  /// In tr, this message translates to:
  /// **'Oklar önceki haftaya göre değişimi gösterir.'**
  String get reportVsPrevious;

  /// No description provided for @reportWorkouts.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz'**
  String get reportWorkouts;

  /// No description provided for @reportWorkoutsValue.
  ///
  /// In tr, this message translates to:
  /// **'{count} kez · {time}'**
  String reportWorkoutsValue(Object count, Object time);

  /// No description provided for @shareActivity.
  ///
  /// In tr, this message translates to:
  /// **'Aktivite ve adım'**
  String get shareActivity;

  /// No description provided for @shareBloodPressure.
  ///
  /// In tr, this message translates to:
  /// **'Tansiyon (tahmini)'**
  String get shareBloodPressure;

  /// No description provided for @shareEcg.
  ///
  /// In tr, this message translates to:
  /// **'EKG kayıtları'**
  String get shareEcg;

  /// No description provided for @shareHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Nabız'**
  String get shareHeartRate;

  /// No description provided for @shareSleep.
  ///
  /// In tr, this message translates to:
  /// **'Uyku'**
  String get shareSleep;

  /// No description provided for @shareSpo2.
  ///
  /// In tr, this message translates to:
  /// **'Kan oksijeni (SpO2)'**
  String get shareSpo2;

  /// No description provided for @shareStress.
  ///
  /// In tr, this message translates to:
  /// **'Stres ve HRV'**
  String get shareStress;

  /// No description provided for @shareTemperature.
  ///
  /// In tr, this message translates to:
  /// **'Vücut ısısı'**
  String get shareTemperature;

  /// No description provided for @shareRespiration.
  ///
  /// In tr, this message translates to:
  /// **'Solunum hızı'**
  String get shareRespiration;

  /// No description provided for @shareBody.
  ///
  /// In tr, this message translates to:
  /// **'Vücut ölçüleri (kilo, VKİ)'**
  String get shareBody;

  /// No description provided for @connUnverified.
  ///
  /// In tr, this message translates to:
  /// **'Bu hekim hesabı henüz portal tarafından doğrulanmadı. Kişiyi tanıyorsanız ve kodu kendisinden aldıysanız devam edin.'**
  String get connUnverified;

  /// No description provided for @sleepAwake.
  ///
  /// In tr, this message translates to:
  /// **'Uyanık'**
  String get sleepAwake;

  /// No description provided for @sleepDeep.
  ///
  /// In tr, this message translates to:
  /// **'Derin'**
  String get sleepDeep;

  /// No description provided for @sleepDuration.
  ///
  /// In tr, this message translates to:
  /// **'Uyku süresi'**
  String get sleepDuration;

  /// No description provided for @sleepEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz uyku kaydı yok'**
  String get sleepEmpty;

  /// No description provided for @sleepLast7Nights.
  ///
  /// In tr, this message translates to:
  /// **'Son 7 gece'**
  String get sleepLast7Nights;

  /// No description provided for @sleepLight.
  ///
  /// In tr, this message translates to:
  /// **'Hafif'**
  String get sleepLight;

  /// No description provided for @sleepNextNight.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki gece'**
  String get sleepNextNight;

  /// No description provided for @sleepPercent.
  ///
  /// In tr, this message translates to:
  /// **'%{value}'**
  String sleepPercent(Object value);

  /// No description provided for @sleepPreviousNight.
  ///
  /// In tr, this message translates to:
  /// **'Önceki gece'**
  String get sleepPreviousNight;

  /// No description provided for @sleepRem.
  ///
  /// In tr, this message translates to:
  /// **'REM'**
  String get sleepRem;

  /// No description provided for @sleepTimeRange.
  ///
  /// In tr, this message translates to:
  /// **'{start} - {end}'**
  String sleepTimeRange(Object start, Object end);

  /// No description provided for @sleepTitle.
  ///
  /// In tr, this message translates to:
  /// **'Uyku'**
  String get sleepTitle;

  /// No description provided for @sleepWeekBarHint.
  ///
  /// In tr, this message translates to:
  /// **'{day}: {duration}'**
  String sleepWeekBarHint(Object day, Object duration);

  /// No description provided for @sportAerobics.
  ///
  /// In tr, this message translates to:
  /// **'Aerobik'**
  String get sportAerobics;

  /// No description provided for @sportBadminton.
  ///
  /// In tr, this message translates to:
  /// **'Badminton'**
  String get sportBadminton;

  /// No description provided for @sportBasketball.
  ///
  /// In tr, this message translates to:
  /// **'Basketbol'**
  String get sportBasketball;

  /// No description provided for @sportCricket.
  ///
  /// In tr, this message translates to:
  /// **'Kriket'**
  String get sportCricket;

  /// No description provided for @sportCycling.
  ///
  /// In tr, this message translates to:
  /// **'Bisiklet'**
  String get sportCycling;

  /// No description provided for @sportDance.
  ///
  /// In tr, this message translates to:
  /// **'Dans'**
  String get sportDance;

  /// No description provided for @sportFootball.
  ///
  /// In tr, this message translates to:
  /// **'Futbol'**
  String get sportFootball;

  /// No description provided for @sportHiking.
  ///
  /// In tr, this message translates to:
  /// **'Doğa yürüyüşü'**
  String get sportHiking;

  /// No description provided for @sportMeditation.
  ///
  /// In tr, this message translates to:
  /// **'Meditasyon'**
  String get sportMeditation;

  /// No description provided for @sportPingPong.
  ///
  /// In tr, this message translates to:
  /// **'Masa tenisi'**
  String get sportPingPong;

  /// No description provided for @sportRopeJump.
  ///
  /// In tr, this message translates to:
  /// **'İp atlama'**
  String get sportRopeJump;

  /// No description provided for @sportRun.
  ///
  /// In tr, this message translates to:
  /// **'Koşu'**
  String get sportRun;

  /// No description provided for @sportSitUps.
  ///
  /// In tr, this message translates to:
  /// **'Mekik'**
  String get sportSitUps;

  /// No description provided for @sportTennis.
  ///
  /// In tr, this message translates to:
  /// **'Tenis'**
  String get sportTennis;

  /// No description provided for @sportUnknown.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz'**
  String get sportUnknown;

  /// No description provided for @sportVolleyball.
  ///
  /// In tr, this message translates to:
  /// **'Voleybol'**
  String get sportVolleyball;

  /// No description provided for @sportWalk.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüş'**
  String get sportWalk;

  /// No description provided for @sportWorkout.
  ///
  /// In tr, this message translates to:
  /// **'Antrenman'**
  String get sportWorkout;

  /// No description provided for @sportYoga.
  ///
  /// In tr, this message translates to:
  /// **'Yoga'**
  String get sportYoga;

  /// No description provided for @spotAgain.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar ölç'**
  String get spotAgain;

  /// No description provided for @spotDone.
  ///
  /// In tr, this message translates to:
  /// **'Bitti'**
  String get spotDone;

  /// No description provided for @spotKeepStill.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliği bileğinize oturtun, kolunuzu bir yere dayayıp hareket etmeyin.'**
  String get spotKeepStill;

  /// No description provided for @spotLowSpo2.
  ///
  /// In tr, this message translates to:
  /// **'Değer düşük. Dinlenip tekrar ölçün; düşük kalırsa hekiminize danışın.'**
  String get spotLowSpo2;

  /// No description provided for @spotMeasuring.
  ///
  /// In tr, this message translates to:
  /// **'Ölçülüyor…'**
  String get spotMeasuring;

  /// No description provided for @spotMoving.
  ///
  /// In tr, this message translates to:
  /// **'Hareket algılandı. Kolunuzu sabit tutun.'**
  String get spotMoving;

  /// No description provided for @spotNote.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik ölçümü tıbbi cihaz yerine geçmez.'**
  String get spotNote;

  /// No description provided for @spotOffWrist.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik bileğinizde görünmüyor. Takıp sıkıca oturtun.'**
  String get spotOffWrist;

  /// No description provided for @spotSaved.
  ///
  /// In tr, this message translates to:
  /// **'{time} ölçümü kaydedildi'**
  String spotSaved(Object time);

  /// No description provided for @statAverage.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama'**
  String get statAverage;

  /// No description provided for @statAvgHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama nabız'**
  String get statAvgHeartRate;

  /// No description provided for @statDuration.
  ///
  /// In tr, this message translates to:
  /// **'Süre'**
  String get statDuration;

  /// No description provided for @statMax.
  ///
  /// In tr, this message translates to:
  /// **'En yüksek'**
  String get statMax;

  /// No description provided for @statMin.
  ///
  /// In tr, this message translates to:
  /// **'En düşük'**
  String get statMin;

  /// No description provided for @statPace.
  ///
  /// In tr, this message translates to:
  /// **'Tempo'**
  String get statPace;

  /// Yüzde değeri; dile göre % işaretinin yeri değişir.
  ///
  /// In tr, this message translates to:
  /// **'%{value}'**
  String statPercent(Object value);

  /// No description provided for @unitBeatsPerMinute.
  ///
  /// In tr, this message translates to:
  /// **'atım/dakika'**
  String get unitBeatsPerMinute;

  /// No description provided for @unitBreathsPerMinute.
  ///
  /// In tr, this message translates to:
  /// **'nefes/dakika'**
  String get unitBreathsPerMinute;

  /// No description provided for @unitPerMinute.
  ///
  /// In tr, this message translates to:
  /// **'/dk'**
  String get unitPerMinute;

  /// No description provided for @unitSteps.
  ///
  /// In tr, this message translates to:
  /// **'adım'**
  String get unitSteps;

  /// No description provided for @unitsImperial.
  ///
  /// In tr, this message translates to:
  /// **'ABD (mil, °F)'**
  String get unitsImperial;

  /// No description provided for @unitsMetric.
  ///
  /// In tr, this message translates to:
  /// **'Metrik (km, °C)'**
  String get unitsMetric;

  /// No description provided for @unitsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Birimler'**
  String get unitsTitle;

  /// No description provided for @vo2MaxBasis.
  ///
  /// In tr, this message translates to:
  /// **'{age} yaş ve dinlenik nabız {resting} ile'**
  String vo2MaxBasis(Object age, Object resting);

  /// No description provided for @vo2MaxNeedsAge.
  ///
  /// In tr, this message translates to:
  /// **'Tahmin için yaşınız gerekiyor. Bilekliği bağlayıp Profil > Kişisel bilgiler\'den girin.'**
  String get vo2MaxNeedsAge;

  /// No description provided for @vo2MaxNeedsData.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenik nabzı hesaplamak için birkaç günlük nabız ya da gece ölçümü gerekiyor.'**
  String get vo2MaxNeedsData;

  /// No description provided for @vo2MaxNote.
  ///
  /// In tr, this message translates to:
  /// **'Yaştan beklenen en yüksek nabız ile dinlenik nabzın oranından tahmin edilir; laboratuvar ölçümü değildir. Kondisyonunuzun eğilimini izlemek için kullanın.'**
  String get vo2MaxNote;

  /// No description provided for @vo2MaxTitle.
  ///
  /// In tr, this message translates to:
  /// **'VO2 Max tahmini'**
  String get vo2MaxTitle;

  /// No description provided for @vo2MaxValue.
  ///
  /// In tr, this message translates to:
  /// **'{value} ml/kg/dk'**
  String vo2MaxValue(Object value);

  /// No description provided for @wearDetectionFailed.
  ///
  /// In tr, this message translates to:
  /// **'Takma algılama ayarı bilekliğe yazılamadı.'**
  String get wearDetectionFailed;

  /// No description provided for @wearDetectionSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm sırasında bileklik çıkarılırsa ya da kolunuz hareket ederse uyarır.'**
  String get wearDetectionSubtitle;

  /// No description provided for @wearDetectionTitle.
  ///
  /// In tr, this message translates to:
  /// **'Takma algılama'**
  String get wearDetectionTitle;

  /// No description provided for @weeklyReportTitle.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık rapor'**
  String get weeklyReportTitle;

  /// No description provided for @workoutCongrats.
  ///
  /// In tr, this message translates to:
  /// **'Tebrikler, egzersiz kaydedildi'**
  String get workoutCongrats;

  /// No description provided for @workoutTimeRange.
  ///
  /// In tr, this message translates to:
  /// **'{day} · {start} - {end}'**
  String workoutTimeRange(Object day, Object start, Object end);

  /// No description provided for @zonesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Nabız bölgeleri'**
  String get zonesTitle;

  /// No description provided for @zoneWarmUp.
  ///
  /// In tr, this message translates to:
  /// **'Isınma'**
  String get zoneWarmUp;

  /// No description provided for @zoneFatBurn.
  ///
  /// In tr, this message translates to:
  /// **'Yağ yakma'**
  String get zoneFatBurn;

  /// No description provided for @zoneAerobic.
  ///
  /// In tr, this message translates to:
  /// **'Aerobik'**
  String get zoneAerobic;

  /// No description provided for @zoneAnaerobic.
  ///
  /// In tr, this message translates to:
  /// **'Anaerobik'**
  String get zoneAnaerobic;

  /// No description provided for @zoneMaximum.
  ///
  /// In tr, this message translates to:
  /// **'Azami'**
  String get zoneMaximum;

  /// No description provided for @zonesNeedsAge.
  ///
  /// In tr, this message translates to:
  /// **'Bölgeler için Kişisel bilgiler\'e yaşınızı girin.'**
  String get zonesNeedsAge;

  /// No description provided for @zonesEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönemde ısınma bölgesinin üstünde nabız yok.'**
  String get zonesEmpty;

  /// No description provided for @zonesNote.
  ///
  /// In tr, this message translates to:
  /// **'Azami nabzınız yaşınızdan tahmin edildi: {max} (208 − 0,7 × yaş). Bölgeler bu değerin yüzdesidir.'**
  String zonesNote(String max);

  /// No description provided for @zoneSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{zone}, {range}: {time}'**
  String zoneSemantics(String zone, String range, String time);

  /// No description provided for @tempDevTitle.
  ///
  /// In tr, this message translates to:
  /// **'Olağan ısınıza göre'**
  String get tempDevTitle;

  /// No description provided for @tempDevBaseline.
  ///
  /// In tr, this message translates to:
  /// **'Olağan ısınız {value}: ölçümlü ilk {days} gününüzün ortalaması ({from} – {to}).'**
  String tempDevBaseline(String value, int days, String from, String to);

  /// No description provided for @tempDevNeedsData.
  ///
  /// In tr, this message translates to:
  /// **'Olağan ısınızın belirlenmesi için en az {days} gün ölçüm gerekiyor.'**
  String tempDevNeedsData(int days);

  /// No description provided for @tempDevAverage.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönemin farkı: {value}'**
  String tempDevAverage(String value);

  /// No description provided for @tempDevNote.
  ///
  /// In tr, this message translates to:
  /// **'Bilekten ölçülen ısı vücut içi ısıdan farklıdır; yalnızca değişimi izlemek içindir.'**
  String get tempDevNote;

  /// No description provided for @bioAgeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaş'**
  String get bioAgeTitle;

  /// No description provided for @bioAgeChronological.
  ///
  /// In tr, this message translates to:
  /// **'Takvim yaşınız {age}'**
  String bioAgeChronological(int age);

  /// No description provided for @bioAgeYounger.
  ///
  /// In tr, this message translates to:
  /// **'{years} yaş daha genç'**
  String bioAgeYounger(int years);

  /// No description provided for @bioAgeOlder.
  ///
  /// In tr, this message translates to:
  /// **'{years} yaş daha büyük'**
  String bioAgeOlder(int years);

  /// No description provided for @bioAgeSame.
  ///
  /// In tr, this message translates to:
  /// **'Takvim yaşınızla aynı'**
  String get bioAgeSame;

  /// No description provided for @bioAgeNeedsAge.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaş için Kişisel bilgiler\'e yaşınızı girin (18–90).'**
  String get bioAgeNeedsAge;

  /// No description provided for @bioAgeNeedsData.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaş için son 21 günde en az {days} gün nabız ve adım ya da uyku verisi gerekiyor.'**
  String bioAgeNeedsData(int days);

  /// No description provided for @bioAgeRestingHr.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenik nabız'**
  String get bioAgeRestingHr;

  /// No description provided for @bioAgeSteps.
  ///
  /// In tr, this message translates to:
  /// **'Günlük adım'**
  String get bioAgeSteps;

  /// No description provided for @bioAgeSleep.
  ///
  /// In tr, this message translates to:
  /// **'Gece uykusu'**
  String get bioAgeSleep;

  /// No description provided for @bioAgeBmi.
  ///
  /// In tr, this message translates to:
  /// **'Vücut kitle indeksi'**
  String get bioAgeBmi;

  /// No description provided for @bioAgeYears.
  ///
  /// In tr, this message translates to:
  /// **'{value} yaş'**
  String bioAgeYears(String value);

  /// No description provided for @bioAgeTrend.
  ///
  /// In tr, this message translates to:
  /// **'Son 8 hafta'**
  String get bioAgeTrend;

  /// No description provided for @bioAgeNote.
  ///
  /// In tr, this message translates to:
  /// **'Son 21 günün dinlenik nabzı, adımı, uykusu ve VKİ\'sinden uygulamanın kendi tahminidir; tıbbi bir ölçüm değildir.'**
  String get bioAgeNote;

  /// No description provided for @bioAgeSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaş {age}, {difference}'**
  String bioAgeSemantics(int age, String difference);

  /// No description provided for @radarTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık Radarı'**
  String get radarTitle;

  /// No description provided for @radarCollecting.
  ///
  /// In tr, this message translates to:
  /// **'Olağan değerleriniz öğreniliyor: {nights}/{needed} gece.'**
  String radarCollecting(int nights, int needed);

  /// No description provided for @radarNoTonight.
  ///
  /// In tr, this message translates to:
  /// **'Son gecenin verisi yok. Radar için bilekliği gece de takın.'**
  String get radarNoTonight;

  /// No description provided for @radarAllClear.
  ///
  /// In tr, this message translates to:
  /// **'Son gece olağan aralığınızdaydı.'**
  String get radarAllClear;

  /// No description provided for @radarWatch.
  ///
  /// In tr, this message translates to:
  /// **'Son gece bir değer olağanınızdan saptı.'**
  String get radarWatch;

  /// No description provided for @radarStrong.
  ///
  /// In tr, this message translates to:
  /// **'Birkaç değer birlikte saptı. Bugün dinlenmeye zaman ayırın; kendinizi iyi hissetmiyorsanız bir hekime danışın.'**
  String get radarStrong;

  /// No description provided for @radarHeartRateUp.
  ///
  /// In tr, this message translates to:
  /// **'Gece nabzı {value}, olağan {base}'**
  String radarHeartRateUp(String value, String base);

  /// No description provided for @radarHrvDown.
  ///
  /// In tr, this message translates to:
  /// **'Gece HRV\'si {value}, olağan {base}'**
  String radarHrvDown(String value, String base);

  /// No description provided for @radarTemperatureUp.
  ///
  /// In tr, this message translates to:
  /// **'Gece ısısı {value}, olağan {base}'**
  String radarTemperatureUp(String value, String base);

  /// No description provided for @radarSpo2Down.
  ///
  /// In tr, this message translates to:
  /// **'Gece oksijeni {value}, olağan {base}'**
  String radarSpo2Down(String value, String base);

  /// No description provided for @radarNote.
  ///
  /// In tr, this message translates to:
  /// **'Her gece son 14 gecenizle karşılaştırılır. Tanı koymaz. Göğüs ağrısı, nefes darlığı ya da bayılma hissinde acil yardım numarasını arayın.'**
  String get radarNote;

  /// No description provided for @aiReportTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka raporu'**
  String get aiReportTitle;

  /// No description provided for @aiReportCardText.
  ///
  /// In tr, this message translates to:
  /// **'Haftanızı yorumlayan kişisel rapor ve öneriler.'**
  String get aiReportCardText;

  /// No description provided for @aiDemoBadge.
  ///
  /// In tr, this message translates to:
  /// **'Demo'**
  String get aiDemoBadge;

  /// No description provided for @aiDemoNote.
  ///
  /// In tr, this message translates to:
  /// **'Bu bir örnek rapordur: yapay zeka henüz bağlı değil, metni uygulamadaki kurallar yazdı. Verileriniz telefondan çıkmadı.'**
  String get aiDemoNote;

  /// No description provided for @aiConsentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka analizi için izin'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentIntro.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık raporu bir yapay zeka modeli yazar. Bunun için haftanızın özeti sunucumuza, oradan da yapay zeka sağlayıcısına gönderilir.'**
  String get aiConsentIntro;

  /// No description provided for @aiConsentSentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Gönderilenler'**
  String get aiConsentSentTitle;

  /// No description provided for @aiConsentSent.
  ///
  /// In tr, this message translates to:
  /// **'Yaş aralığı ve cinsiyet; haftalık adım, uyku, nabız, HRV, stres ve egzersiz ortalamaları; Sağlık Radarı işaretleri.'**
  String get aiConsentSent;

  /// No description provided for @aiConsentNotSentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Gönderilmeyenler'**
  String get aiConsentNotSentTitle;

  /// No description provided for @aiConsentNotSent.
  ///
  /// In tr, this message translates to:
  /// **'Adınız, iletişim bilgileriniz, bileklik adresi, ham EKG kayıtları ve tek tek ölçümler.'**
  String get aiConsentNotSent;

  /// No description provided for @aiConsentAbroad.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka sağlayıcısı yurt dışındadır (ABD), bu yüzden özet yurt dışına aktarılır. Sağlayıcı bu veriyi model eğitmek için kullanmaz.'**
  String get aiConsentAbroad;

  /// No description provided for @aiConsentLimits.
  ///
  /// In tr, this message translates to:
  /// **'Rapor tanı koymaz, ilaç önermez ve hekim muayenesinin yerini tutmaz.'**
  String get aiConsentLimits;

  /// No description provided for @aiConsentRevoke.
  ///
  /// In tr, this message translates to:
  /// **'İzni istediğiniz an bu ekrandan geri alabilirsiniz. Geri alınca yeni rapor yazılmaz.'**
  String get aiConsentRevoke;

  /// No description provided for @aiConsentCheck.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık özetimin yapay zeka analizi için yurt dışına aktarılmasına açık rıza veriyorum.'**
  String get aiConsentCheck;

  /// No description provided for @aiConsentAccept.
  ///
  /// In tr, this message translates to:
  /// **'İzin ver'**
  String get aiConsentAccept;

  /// No description provided for @aiConsentDecline.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi değil'**
  String get aiConsentDecline;

  /// No description provided for @aiGenerate.
  ///
  /// In tr, this message translates to:
  /// **'Raporu oluştur'**
  String get aiGenerate;

  /// No description provided for @aiRegenerate.
  ///
  /// In tr, this message translates to:
  /// **'Yeniden oluştur'**
  String get aiRegenerate;

  /// No description provided for @aiGenerating.
  ///
  /// In tr, this message translates to:
  /// **'Rapor hazırlanıyor…'**
  String get aiGenerating;

  /// No description provided for @aiWeek.
  ///
  /// In tr, this message translates to:
  /// **'{start} – {end} haftası'**
  String aiWeek(String start, String end);

  /// No description provided for @aiEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta rapor için yeterli veri yok. Bilekliği birkaç gün takıp eşitleyin.'**
  String get aiEmpty;

  /// No description provided for @aiSummaryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Özet'**
  String get aiSummaryTitle;

  /// No description provided for @aiWinsTitle.
  ///
  /// In tr, this message translates to:
  /// **'İyi gidenler'**
  String get aiWinsTitle;

  /// No description provided for @aiWatchTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dikkat edilecekler'**
  String get aiWatchTitle;

  /// No description provided for @aiTipsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Öneriler'**
  String get aiTipsTitle;

  /// No description provided for @aiNothing.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta öne çıkan bir şey yok.'**
  String get aiNothing;

  /// No description provided for @aiDisclaimer.
  ///
  /// In tr, this message translates to:
  /// **'Bu rapor bilgilendirme amaçlıdır; tanı koymaz ve tedavi önermez. Belirtileriniz varsa hekiminize danışın. Göğüs ağrısı, nefes darlığı ya da bayılma hissinde acil yardım numarasını arayın.'**
  String get aiDisclaimer;

  /// No description provided for @aiDataTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kullanılan veri'**
  String get aiDataTitle;

  /// No description provided for @aiDataNote.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek raporda sunucuya yalnızca bu özet gider.'**
  String get aiDataNote;

  /// No description provided for @aiRevoke.
  ///
  /// In tr, this message translates to:
  /// **'İzni geri al'**
  String get aiRevoke;

  /// No description provided for @aiRevoked.
  ///
  /// In tr, this message translates to:
  /// **'İzin geri alındı.'**
  String get aiRevoked;

  /// No description provided for @aiConsentGiven.
  ///
  /// In tr, this message translates to:
  /// **'İzin tarihi: {date}'**
  String aiConsentGiven(String date);

  /// No description provided for @aiStepsGood.
  ///
  /// In tr, this message translates to:
  /// **'Günde ortalama {steps} adım attınız; hedefin üstündesiniz.'**
  String aiStepsGood(int steps);

  /// No description provided for @aiStepsLow.
  ///
  /// In tr, this message translates to:
  /// **'Günlük ortalamanız {steps} adım; hareket hedefinin altında kaldı.'**
  String aiStepsLow(int steps);

  /// No description provided for @aiStepsUp.
  ///
  /// In tr, this message translates to:
  /// **'Adımlarınız geçen haftaya göre %{percent} arttı.'**
  String aiStepsUp(int percent);

  /// No description provided for @aiStepsDown.
  ///
  /// In tr, this message translates to:
  /// **'Adımlarınız geçen haftaya göre %{percent} azaldı.'**
  String aiStepsDown(int percent);

  /// No description provided for @aiSleepGood.
  ///
  /// In tr, this message translates to:
  /// **'Gecede ortalama {hours} sa {minutes} dk uyudunuz; sağlıklı aralıktasınız.'**
  String aiSleepGood(int hours, int minutes);

  /// No description provided for @aiSleepShort.
  ///
  /// In tr, this message translates to:
  /// **'Gecede ortalama {hours} sa {minutes} dk uyudunuz; 7 saatin altında.'**
  String aiSleepShort(int hours, int minutes);

  /// No description provided for @aiHrvUp.
  ///
  /// In tr, this message translates to:
  /// **'HRV\'niz geçen haftaya göre %{percent} yükseldi; vücudunuz iyi toparlanıyor.'**
  String aiHrvUp(int percent);

  /// No description provided for @aiHrvDown.
  ///
  /// In tr, this message translates to:
  /// **'HRV\'niz geçen haftaya göre %{percent} düştü; yorgunluk ya da stres işareti olabilir.'**
  String aiHrvDown(int percent);

  /// No description provided for @aiStressHigh.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama stres düzeyiniz {level}; haftanın çoğu yüksek geçti.'**
  String aiStressHigh(int level);

  /// No description provided for @aiWorkoutsGood.
  ///
  /// In tr, this message translates to:
  /// **'{count} egzersiz, toplam {minutes} dakika: düzenli hareket ediyorsunuz.'**
  String aiWorkoutsGood(int count, int minutes);

  /// No description provided for @aiRadar.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık Radarı son gece olağanınızdan farklı değerler gördü.'**
  String get aiRadar;

  /// No description provided for @aiBioYounger.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaş tahmininiz takvim yaşınızdan {years} yıl genç.'**
  String aiBioYounger(int years);

  /// No description provided for @aiBioOlder.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaş tahmininiz takvim yaşınızdan {years} yıl büyük.'**
  String aiBioOlder(int years);

  /// No description provided for @aiTipWalk.
  ///
  /// In tr, this message translates to:
  /// **'Güne 10-15 dakikalık iki kısa yürüyüş ekleyin, asansör yerine merdiveni seçin.'**
  String get aiTipWalk;

  /// No description provided for @aiTipSleep.
  ///
  /// In tr, this message translates to:
  /// **'Her gün aynı saatte yatıp kalkmayı deneyin; yatmadan bir saat önce ekranı bırakın.'**
  String get aiTipSleep;

  /// No description provided for @aiTipRecover.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta ağır antrenman yerine hafif yürüyüş ve esneme seçin, uykuya öncelik verin.'**
  String get aiTipRecover;

  /// No description provided for @aiTipBreathe.
  ///
  /// In tr, this message translates to:
  /// **'Gün içinde birkaç kez 2 dakikalık yavaş nefes molası verin (4 saniye alın, 6 saniye verin).'**
  String get aiTipBreathe;

  /// No description provided for @aiTipMove.
  ///
  /// In tr, this message translates to:
  /// **'Haftada en az 150 dakika orta tempolu hareket hedefleyin; kısa parçalar da sayılır.'**
  String get aiTipMove;

  /// No description provided for @aiTipRadar.
  ///
  /// In tr, this message translates to:
  /// **'Bugün dinlenmeye ağırlık verin ve bol su için. Kendinizi iyi hissetmiyorsanız hekiminize danışın.'**
  String get aiTipRadar;

  /// No description provided for @aiTipKeep.
  ///
  /// In tr, this message translates to:
  /// **'Böyle devam edin; bilekliği gece de takarak uyku ve toparlanma verisini eksiksiz tutun.'**
  String get aiTipKeep;

  /// No description provided for @aiSummaryGood.
  ///
  /// In tr, this message translates to:
  /// **'Haftanız genel olarak iyi geçti; dikkat çeken bir sorun görünmüyor.'**
  String get aiSummaryGood;

  /// No description provided for @aiSummaryMixed.
  ///
  /// In tr, this message translates to:
  /// **'Haftanız dengeli geçti: iyi giden alışkanlıklarınız var, birkaç konuya da dikkat etmekte yarar var.'**
  String get aiSummaryMixed;

  /// No description provided for @aiSummaryCare.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta vücudunuz biraz daha özen istiyor; aşağıdaki öneriler yardımcı olabilir.'**
  String get aiSummaryCare;

  /// No description provided for @aiSummaryFewDays.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta yalnızca {days} günün verisi var; rapor sınırlı bir tablo gösteriyor.'**
  String aiSummaryFewDays(int days);

  /// No description provided for @premiumTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik Premium'**
  String get premiumTitle;

  /// No description provided for @premiumBadge.
  ///
  /// In tr, this message translates to:
  /// **'Premium'**
  String get premiumBadge;

  /// No description provided for @premiumSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Verilerinizden daha fazlasını çıkarın.'**
  String get premiumSubtitle;

  /// No description provided for @premiumBenefitReport.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık yapay zeka sağlık raporu'**
  String get premiumBenefitReport;

  /// No description provided for @premiumBenefitCoaching.
  ///
  /// In tr, this message translates to:
  /// **'Kişisel koçluk önerileri'**
  String get premiumBenefitCoaching;

  /// No description provided for @premiumBenefitFree.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm, geçmiş, paylaşım ve uyarılar ücretsiz kalır'**
  String get premiumBenefitFree;

  /// No description provided for @premiumMonthly.
  ///
  /// In tr, this message translates to:
  /// **'Aylık'**
  String get premiumMonthly;

  /// No description provided for @premiumYearly.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık'**
  String get premiumYearly;

  /// No description provided for @premiumPerMonth.
  ///
  /// In tr, this message translates to:
  /// **'{price} / ay'**
  String premiumPerMonth(String price);

  /// No description provided for @premiumPerYear.
  ///
  /// In tr, this message translates to:
  /// **'{price} / yıl'**
  String premiumPerYear(String price);

  /// No description provided for @premiumSave.
  ///
  /// In tr, this message translates to:
  /// **'%{percent} tasarruf'**
  String premiumSave(int percent);

  /// No description provided for @premiumSubscribe.
  ///
  /// In tr, this message translates to:
  /// **'Abone ol'**
  String get premiumSubscribe;

  /// No description provided for @premiumRestore.
  ///
  /// In tr, this message translates to:
  /// **'Satın alımları geri yükle'**
  String get premiumRestore;

  /// No description provided for @premiumRestoreNone.
  ///
  /// In tr, this message translates to:
  /// **'Geri yüklenecek satın alım bulunamadı.'**
  String get premiumRestoreNone;

  /// No description provided for @premiumRestored.
  ///
  /// In tr, this message translates to:
  /// **'Satın alım geri yüklendi.'**
  String get premiumRestored;

  /// No description provided for @premiumTerms.
  ///
  /// In tr, this message translates to:
  /// **'Abonelik her dönem sonunda kendiliğinden yenilenir. Mağaza hesabınızdan istediğiniz an iptal edebilirsiniz; iptal edince Premium dönem sonuna kadar sürer.'**
  String get premiumTerms;

  /// No description provided for @premiumDemoNote.
  ///
  /// In tr, this message translates to:
  /// **'Demo: ödeme ileride App Store ya da Google Play üzerinden alınacak. Bu sürümde gerçek ödeme alınmaz, fiyatlar örnektir.'**
  String get premiumDemoNote;

  /// No description provided for @storeSheetTitle.
  ///
  /// In tr, this message translates to:
  /// **'Demo mağaza'**
  String get storeSheetTitle;

  /// No description provided for @storeSheetItem.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik Premium · {plan}'**
  String storeSheetItem(String plan);

  /// No description provided for @storeSheetNote.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek ödeme alınmaz.'**
  String get storeSheetNote;

  /// No description provided for @storeConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get storeConfirm;

  /// No description provided for @storeCancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get storeCancel;

  /// No description provided for @premiumActive.
  ///
  /// In tr, this message translates to:
  /// **'Premium etkin. Teşekkürler!'**
  String get premiumActive;

  /// No description provided for @subscriptionTitle.
  ///
  /// In tr, this message translates to:
  /// **'Abonelik'**
  String get subscriptionTitle;

  /// No description provided for @subscriptionFree.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz'**
  String get subscriptionFree;

  /// No description provided for @subscriptionPremium.
  ///
  /// In tr, this message translates to:
  /// **'Premium · {plan}'**
  String subscriptionPremium(String plan);

  /// No description provided for @subscriptionRenews.
  ///
  /// In tr, this message translates to:
  /// **'Yenileme tarihi: {date}'**
  String subscriptionRenews(String date);

  /// No description provided for @subscriptionEnds.
  ///
  /// In tr, this message translates to:
  /// **'{date} tarihinde sona erecek'**
  String subscriptionEnds(String date);

  /// No description provided for @subscriptionUpgrade.
  ///
  /// In tr, this message translates to:
  /// **'Premium\'a geç'**
  String get subscriptionUpgrade;

  /// No description provided for @subscriptionCancel.
  ///
  /// In tr, this message translates to:
  /// **'Aboneliği iptal et'**
  String get subscriptionCancel;

  /// No description provided for @subscriptionCancelConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Abonelik yenilenmeyecek; Premium {date} tarihine kadar sürer.'**
  String subscriptionCancelConfirm(String date);

  /// No description provided for @subscriptionCancelled.
  ///
  /// In tr, this message translates to:
  /// **'Abonelik iptal edildi.'**
  String get subscriptionCancelled;

  /// No description provided for @subscriptionKeep.
  ///
  /// In tr, this message translates to:
  /// **'Aboneliği koru'**
  String get subscriptionKeep;

  /// No description provided for @subscriptionFreeText.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm, geçmiş, paylaşım ve uyarılar ücretsiz. Yapay zeka raporu Premium ile açılır.'**
  String get subscriptionFreeText;

  /// No description provided for @diagTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı tanılama'**
  String get diagTitle;

  /// No description provided for @diagOpen.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı tanılama'**
  String get diagOpen;

  /// No description provided for @diagIntro.
  ///
  /// In tr, this message translates to:
  /// **'Bileklikle ilk denemelerde ne olduğunu gösterir. Bir sorun olursa kaydı paylaşın.'**
  String get diagIntro;

  /// No description provided for @diagMode.
  ///
  /// In tr, this message translates to:
  /// **'Kip'**
  String get diagMode;

  /// No description provided for @diagModeReal.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek bileklik'**
  String get diagModeReal;

  /// No description provided for @diagModeDemo.
  ///
  /// In tr, this message translates to:
  /// **'Demo (sahte bileklik)'**
  String get diagModeDemo;

  /// No description provided for @diagConnecting.
  ///
  /// In tr, this message translates to:
  /// **'Bağlanıyor'**
  String get diagConnecting;

  /// No description provided for @diagPaired.
  ///
  /// In tr, this message translates to:
  /// **'Eşleştirilen'**
  String get diagPaired;

  /// No description provided for @diagNone.
  ///
  /// In tr, this message translates to:
  /// **'Yok'**
  String get diagNone;

  /// No description provided for @diagWriteLength.
  ///
  /// In tr, this message translates to:
  /// **'Paket boyu'**
  String get diagWriteLength;

  /// No description provided for @diagWriteLengthValue.
  ///
  /// In tr, this message translates to:
  /// **'{bytes} bayt'**
  String diagWriteLengthValue(int bytes);

  /// No description provided for @diagNextRetry.
  ///
  /// In tr, this message translates to:
  /// **'Yeniden deneme'**
  String get diagNextRetry;

  /// No description provided for @diagNextRetryValue.
  ///
  /// In tr, this message translates to:
  /// **'{seconds} sn sonra'**
  String diagNextRetryValue(int seconds);

  /// No description provided for @diagReconnect.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi bağlan'**
  String get diagReconnect;

  /// No description provided for @diagForget.
  ///
  /// In tr, this message translates to:
  /// **'Eşleştirmeyi unut'**
  String get diagForget;

  /// No description provided for @diagSectionTests.
  ///
  /// In tr, this message translates to:
  /// **'Test komutları'**
  String get diagSectionTests;

  /// No description provided for @diagTestsHint.
  ///
  /// In tr, this message translates to:
  /// **'Bağlıyken dokunun; gönderilen ve gelen paketler aşağıdaki kayıtta görünür.'**
  String get diagTestsHint;

  /// No description provided for @diagTestBattery.
  ///
  /// In tr, this message translates to:
  /// **'Pil'**
  String get diagTestBattery;

  /// No description provided for @diagTestTime.
  ///
  /// In tr, this message translates to:
  /// **'Saat'**
  String get diagTestTime;

  /// No description provided for @diagTestFirmware.
  ///
  /// In tr, this message translates to:
  /// **'Sürüm'**
  String get diagTestFirmware;

  /// No description provided for @diagTestProfile.
  ///
  /// In tr, this message translates to:
  /// **'Kişisel bilgi'**
  String get diagTestProfile;

  /// No description provided for @diagTestRealtime.
  ///
  /// In tr, this message translates to:
  /// **'Anlık veri'**
  String get diagTestRealtime;

  /// No description provided for @diagRawLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ham komut (onaltılık)'**
  String get diagRawLabel;

  /// No description provided for @diagRawHint.
  ///
  /// In tr, this message translates to:
  /// **'ör. 13 — CRC kendiliğinden eklenir'**
  String get diagRawHint;

  /// No description provided for @diagRawSend.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get diagRawSend;

  /// No description provided for @diagRawInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli onaltılık bayt yazın (en çok 15).'**
  String get diagRawInvalid;

  /// No description provided for @diagNotConnected.
  ///
  /// In tr, this message translates to:
  /// **'Önce bilekliğe bağlanın.'**
  String get diagNotConnected;

  /// No description provided for @diagSectionScan.
  ///
  /// In tr, this message translates to:
  /// **'Tüm cihazları ara'**
  String get diagSectionScan;

  /// No description provided for @diagScanHint.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik eşleştirme ekranında çıkmıyorsa buradan arayın: ad süzgeci olmadan yakındaki tüm Bluetooth cihazları listelenir.'**
  String get diagScanHint;

  /// No description provided for @diagScan.
  ///
  /// In tr, this message translates to:
  /// **'Ara'**
  String get diagScan;

  /// No description provided for @diagScanning.
  ///
  /// In tr, this message translates to:
  /// **'Aranıyor…'**
  String get diagScanning;

  /// No description provided for @diagScanEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Cihaz bulunamadı.'**
  String get diagScanEmpty;

  /// No description provided for @diagConnectTo.
  ///
  /// In tr, this message translates to:
  /// **'Bağlan'**
  String get diagConnectTo;

  /// No description provided for @diagSectionDeveloper.
  ///
  /// In tr, this message translates to:
  /// **'Geliştirici'**
  String get diagSectionDeveloper;

  /// No description provided for @diagDemoSwitch.
  ///
  /// In tr, this message translates to:
  /// **'Demo kipi (sahte bileklik)'**
  String get diagDemoSwitch;

  /// No description provided for @diagDemoHint.
  ///
  /// In tr, this message translates to:
  /// **'Uygulamayı kapatıp açınca geçerli olur. Demo verileri Health Connect\'e yazılmaz.'**
  String get diagDemoHint;

  /// No description provided for @diagRestartNeeded.
  ///
  /// In tr, this message translates to:
  /// **'Uygulamayı kapatıp yeniden açın.'**
  String get diagRestartNeeded;

  /// No description provided for @diagSectionLog.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt'**
  String get diagSectionLog;

  /// No description provided for @diagLogEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz kayıt yok.'**
  String get diagLogEmpty;

  /// No description provided for @diagShare.
  ///
  /// In tr, this message translates to:
  /// **'Kaydı paylaş'**
  String get diagShare;

  /// No description provided for @diagClear.
  ///
  /// In tr, this message translates to:
  /// **'Kaydı temizle'**
  String get diagClear;

  /// No description provided for @diagLogCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} satır, en yenisi üstte'**
  String diagLogCount(int count);

  /// No description provided for @startupFailedTitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama başlatılamadı'**
  String get startupFailedTitle;

  /// No description provided for @startupFailedBody.
  ///
  /// In tr, this message translates to:
  /// **'Açılırken bir hata oluştu. Aşağıdaki metni kopyalayıp bize gönderin; düzeltip yeni sürüm çıkaracağız.'**
  String get startupFailedBody;

  /// No description provided for @startupFailedCopy.
  ///
  /// In tr, this message translates to:
  /// **'Hatayı kopyala'**
  String get startupFailedCopy;

  /// No description provided for @ecgPrepareTitle.
  ///
  /// In tr, this message translates to:
  /// **'EKG ölçümü'**
  String get ecgPrepareTitle;

  /// No description provided for @ecgHandQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik hangi bileğinizde?'**
  String get ecgHandQuestion;

  /// No description provided for @ecgHandLeft.
  ///
  /// In tr, this message translates to:
  /// **'Sol el'**
  String get ecgHandLeft;

  /// No description provided for @ecgHandRight.
  ///
  /// In tr, this message translates to:
  /// **'Sağ el'**
  String get ecgHandRight;

  /// No description provided for @ecgWearTip.
  ///
  /// In tr, this message translates to:
  /// **'En iyi sonuç için bilekliği bilek kemiğinin yaklaşık bir parmak üstüne takın ve ciltle tam temas ettiğinden emin olun. Ölçüm sırasında elinizi gevşek ve hareketsiz tutun.'**
  String get ecgWearTip;

  /// No description provided for @ecgStartMeasure.
  ///
  /// In tr, this message translates to:
  /// **'Ölçümü başlat'**
  String get ecgStartMeasure;

  /// No description provided for @ecgTip1Title.
  ///
  /// In tr, this message translates to:
  /// **'Oturun, ayaklarınızı yere düz basın'**
  String get ecgTip1Title;

  /// No description provided for @ecgTip1Body.
  ///
  /// In tr, this message translates to:
  /// **'Dik oturmak duruşun ölçümü etkilemesini azaltır.'**
  String get ecgTip1Body;

  /// No description provided for @ecgTip2Title.
  ///
  /// In tr, this message translates to:
  /// **'Kollarınızı masaya koyun'**
  String get ecgTip2Title;

  /// No description provided for @ecgTip2Body.
  ///
  /// In tr, this message translates to:
  /// **'Kollarınız gevşek olsun; kas gerginliği sinyali bozar.'**
  String get ecgTip2Body;

  /// No description provided for @ecgTip3Title.
  ///
  /// In tr, this message translates to:
  /// **'Konuşmayın, hareket etmeyin'**
  String get ecgTip3Title;

  /// No description provided for @ecgTip3Body.
  ///
  /// In tr, this message translates to:
  /// **'Sinyal daha net ve kararlı olur.'**
  String get ecgTip3Body;

  /// No description provided for @ecgTip4Title.
  ///
  /// In tr, this message translates to:
  /// **'Diğer elinizin parmağını bilekliğin metal temas noktasına koyun'**
  String get ecgTip4Title;

  /// No description provided for @ecgTip4Body.
  ///
  /// In tr, this message translates to:
  /// **'Hafifçe dokunmanız yeterli; bastırmayın ve ölçüm bitene kadar bekleyin.'**
  String get ecgTip4Body;

  /// No description provided for @ecgWaitingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Parmağınızı metal temas noktasına koyun'**
  String get ecgWaitingTitle;

  /// No description provided for @ecgWaitingBody.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik sinyali algılayınca sayaç kendiliğinden başlar.'**
  String get ecgWaitingBody;

  /// No description provided for @ecgWaitingElapsed.
  ///
  /// In tr, this message translates to:
  /// **'Sinyal bekleniyor · {seconds} sn'**
  String ecgWaitingElapsed(int seconds);

  /// No description provided for @ecgNoSignalYetTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sinyal henüz gelmedi'**
  String get ecgNoSignalYetTitle;

  /// No description provided for @ecgNoSignalYetBody.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliğin cildinize tam değdiğinden ve parmağınızın metal noktaya dokunduğundan emin olun. Sorun sürerse bağlantı kaydını bize gönderin.'**
  String get ecgNoSignalYetBody;

  /// No description provided for @ecgSecondsUnit.
  ///
  /// In tr, this message translates to:
  /// **'sn'**
  String get ecgSecondsUnit;

  /// No description provided for @ecgLiveDisclaimer.
  ///
  /// In tr, this message translates to:
  /// **'Canlı dalga yalnızca bilgi içindir, tanı için kullanılmaz. Ölçüm bitince ayrıntılı kayıt açılır.'**
  String get ecgLiveDisclaimer;

  /// No description provided for @diagCleared.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt temizlendi. Yeni paketler gelmeye devam eder.'**
  String get diagCleared;

  /// No description provided for @ecgReportTitle.
  ///
  /// In tr, this message translates to:
  /// **'EKG raporu'**
  String get ecgReportTitle;

  /// No description provided for @ecgReportPickMonth.
  ///
  /// In tr, this message translates to:
  /// **'Ay seçin'**
  String get ecgReportPickMonth;

  /// No description provided for @ecgReportMonthEmpty.
  ///
  /// In tr, this message translates to:
  /// **'{month} ayında EKG kaydı yok.'**
  String ecgReportMonthEmpty(String month);

  /// No description provided for @ecgReportMonthCount.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, =1{1 kayıt} other{{count} kayıt}}'**
  String ecgReportMonthCount(int count);

  /// No description provided for @ecgReportWhen.
  ///
  /// In tr, this message translates to:
  /// **'{date}, {time}'**
  String ecgReportWhen(String date, String time);

  /// No description provided for @ecgFindingNormalOk.
  ///
  /// In tr, this message translates to:
  /// **'Normal kalp ritmi görüldü'**
  String get ecgFindingNormalOk;

  /// No description provided for @ecgFindingNormalFlagged.
  ///
  /// In tr, this message translates to:
  /// **'Ritimde normal dışı bulgu var'**
  String get ecgFindingNormalFlagged;

  /// No description provided for @ecgFindingHighOk.
  ///
  /// In tr, this message translates to:
  /// **'Yüksek kalp hızı görülmedi'**
  String get ecgFindingHighOk;

  /// No description provided for @ecgFindingHighFlagged.
  ///
  /// In tr, this message translates to:
  /// **'Yüksek kalp hızı görüldü (100 bpm üstü)'**
  String get ecgFindingHighFlagged;

  /// No description provided for @ecgFindingLowOk.
  ///
  /// In tr, this message translates to:
  /// **'Düşük kalp hızı görülmedi'**
  String get ecgFindingLowOk;

  /// No description provided for @ecgFindingLowFlagged.
  ///
  /// In tr, this message translates to:
  /// **'Düşük kalp hızı görüldü (50 bpm altı)'**
  String get ecgFindingLowFlagged;

  /// No description provided for @ecgFindingAfibOk.
  ///
  /// In tr, this message translates to:
  /// **'Atriyal fibrilasyon belirtisi görülmedi'**
  String get ecgFindingAfibOk;

  /// No description provided for @ecgFindingAfibFlagged.
  ///
  /// In tr, this message translates to:
  /// **'Düzensiz ritim: atriyal fibrilasyon olabilir, kaydı hekiminize gösterin'**
  String get ecgFindingAfibFlagged;

  /// No description provided for @ecgFindingUnknown.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt değerlendirilemedi: yeterli atım bulunamadı ya da sinyal gürültülü'**
  String get ecgFindingUnknown;

  /// No description provided for @ecgReportNote.
  ///
  /// In tr, this message translates to:
  /// **'Bulgular uygulamanın otomatik ön değerlendirmesidir, tanı değildir.'**
  String get ecgReportNote;

  /// No description provided for @healthMeasure.
  ///
  /// In tr, this message translates to:
  /// **'Ölçüm'**
  String get healthMeasure;

  /// No description provided for @healthAdd.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get healthAdd;

  /// No description provided for @healthGoalValue.
  ///
  /// In tr, this message translates to:
  /// **'/{goal}'**
  String healthGoalValue(String goal);

  /// No description provided for @healthSleepShort.
  ///
  /// In tr, this message translates to:
  /// **'Uyku süresi yetersiz'**
  String get healthSleepShort;

  /// No description provided for @healthSleepGood.
  ///
  /// In tr, this message translates to:
  /// **'Yeterli uyku'**
  String get healthSleepGood;

  /// No description provided for @healthSleepLong.
  ///
  /// In tr, this message translates to:
  /// **'Uzun uyku'**
  String get healthSleepLong;

  /// No description provided for @healthEcgUnassessed.
  ///
  /// In tr, this message translates to:
  /// **'Değerlendirilemedi'**
  String get healthEcgUnassessed;

  /// No description provided for @healthVo2Unit.
  ///
  /// In tr, this message translates to:
  /// **'ml/kg/dk'**
  String get healthVo2Unit;

  /// No description provided for @healthVo2NeedsData.
  ///
  /// In tr, this message translates to:
  /// **'Yaşınız ve birkaç günlük nabız gerekiyor'**
  String get healthVo2NeedsData;

  /// No description provided for @healthEstimated.
  ///
  /// In tr, this message translates to:
  /// **'Tahmini'**
  String get healthEstimated;

  /// No description provided for @homeLateNightTitle.
  ///
  /// In tr, this message translates to:
  /// **'Gece geç oldu, rahatlamayı deneyin'**
  String get homeLateNightTitle;

  /// No description provided for @homeLateNightBody.
  ///
  /// In tr, this message translates to:
  /// **'Erken dinlenmek yarın nasıl hissedeceğiniz için önemli. Ekranı bırakıp gözlerinizi dinlendirin.'**
  String get homeLateNightBody;

  /// No description provided for @homeLowRecoveryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bugün vücudunuz toparlanıyor'**
  String get homeLowRecoveryTitle;

  /// No description provided for @homeLowRecoveryBody.
  ///
  /// In tr, this message translates to:
  /// **'Gece HRV\'niz olağandan düşük. Yoğun antrenman yerine hafif hareket ve erken uyku seçin.'**
  String get homeLowRecoveryBody;

  /// No description provided for @homeSleepScore.
  ///
  /// In tr, this message translates to:
  /// **'Uyku'**
  String get homeSleepScore;

  /// No description provided for @homeDailyRecovery.
  ///
  /// In tr, this message translates to:
  /// **'Günlük toparlanma'**
  String get homeDailyRecovery;

  /// No description provided for @homeDailyLoad.
  ///
  /// In tr, this message translates to:
  /// **'Günlük yük'**
  String get homeDailyLoad;

  /// No description provided for @homeGaugeSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{label}: {value}'**
  String homeGaugeSemantics(String label, String value);

  /// No description provided for @homeAiTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü AI analizi'**
  String get homeAiTitle;

  /// No description provided for @homeAiBody.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü verilerinizden kişisel bir sağlık özeti oluşturun.'**
  String get homeAiBody;

  /// No description provided for @homeSleepExcellent.
  ///
  /// In tr, this message translates to:
  /// **'Mükemmel'**
  String get homeSleepExcellent;

  /// No description provided for @homeSleepGood.
  ///
  /// In tr, this message translates to:
  /// **'İyi'**
  String get homeSleepGood;

  /// No description provided for @homeSleepFair.
  ///
  /// In tr, this message translates to:
  /// **'Fena değil'**
  String get homeSleepFair;

  /// No description provided for @homeSleepPoor.
  ///
  /// In tr, this message translates to:
  /// **'Zayıf'**
  String get homeSleepPoor;

  /// No description provided for @homeSleepDuration.
  ///
  /// In tr, this message translates to:
  /// **'Süre'**
  String get homeSleepDuration;

  /// No description provided for @homeActivity.
  ///
  /// In tr, this message translates to:
  /// **'Aktivite'**
  String get homeActivity;

  /// No description provided for @homeActivityLow.
  ///
  /// In tr, this message translates to:
  /// **'Yetersiz hareket'**
  String get homeActivityLow;

  /// No description provided for @homeActivityFair.
  ///
  /// In tr, this message translates to:
  /// **'Orta hareket'**
  String get homeActivityFair;

  /// No description provided for @homeActivityGood.
  ///
  /// In tr, this message translates to:
  /// **'İyi hareket'**
  String get homeActivityGood;

  /// No description provided for @homeActivityDone.
  ///
  /// In tr, this message translates to:
  /// **'Hedefe ulaşıldı'**
  String get homeActivityDone;

  /// No description provided for @homeKilometers.
  ///
  /// In tr, this message translates to:
  /// **'Kilometre'**
  String get homeKilometers;

  /// No description provided for @homeFellAsleep.
  ///
  /// In tr, this message translates to:
  /// **'Uykuya daldınız'**
  String get homeFellAsleep;

  /// No description provided for @homeFellAsleepSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Uyku başlangıcı'**
  String get homeFellAsleepSubtitle;

  /// No description provided for @homeNightLowHrv.
  ///
  /// In tr, this message translates to:
  /// **'Düşük HRV'**
  String get homeNightLowHrv;

  /// No description provided for @homeNightHighHr.
  ///
  /// In tr, this message translates to:
  /// **'Uykuda yüksek nabız'**
  String get homeNightHighHr;

  /// No description provided for @homeNightLowHr.
  ///
  /// In tr, this message translates to:
  /// **'Uykuda düşük nabız'**
  String get homeNightLowHr;

  /// No description provided for @homeNightLowSpo2.
  ///
  /// In tr, this message translates to:
  /// **'Kan oksijeni düşüşü'**
  String get homeNightLowSpo2;

  /// No description provided for @homeRestingLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenik nabız'**
  String get homeRestingLabel;

  /// No description provided for @homeAverageLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama'**
  String get homeAverageLabel;

  /// No description provided for @homeLowestLabel.
  ///
  /// In tr, this message translates to:
  /// **'En düşük'**
  String get homeLowestLabel;

  /// No description provided for @bioAgeCollectingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Veri toplanıyor'**
  String get bioAgeCollectingTitle;

  /// No description provided for @bioAgeCollectingBody.
  ///
  /// In tr, this message translates to:
  /// **'İlk biyolojik yaş raporunuz için en az {days} gün kesintisiz ve eksiksiz veri gerekiyor.'**
  String bioAgeCollectingBody(int days);

  /// No description provided for @bioAgeCollectingProgress.
  ///
  /// In tr, this message translates to:
  /// **'Toplanan veri'**
  String get bioAgeCollectingProgress;

  /// No description provided for @bioAgeCollectingDays.
  ///
  /// In tr, this message translates to:
  /// **'{done}/{total} gün'**
  String bioAgeCollectingDays(int done, int total);

  /// No description provided for @bioAgeRemaining.
  ///
  /// In tr, this message translates to:
  /// **'{days} gün kaldı'**
  String bioAgeRemaining(int days);

  /// No description provided for @bioAgeKeepGoing.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliği takmayı sürdürün; biyolojik yaşınızı yakında göreceksiniz.'**
  String get bioAgeKeepGoing;

  /// No description provided for @bioAgeDailyRequired.
  ///
  /// In tr, this message translates to:
  /// **'Her gün gereken veriler'**
  String get bioAgeDailyRequired;

  /// No description provided for @bioAgeDataSleep.
  ///
  /// In tr, this message translates to:
  /// **'Uyku'**
  String get bioAgeDataSleep;

  /// No description provided for @bioAgeDataHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Nabız'**
  String get bioAgeDataHeartRate;

  /// No description provided for @bioAgeDataExercise.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz'**
  String get bioAgeDataExercise;

  /// No description provided for @bioAgeDataSteps.
  ///
  /// In tr, this message translates to:
  /// **'Adım'**
  String get bioAgeDataSteps;

  /// No description provided for @bioAgeToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün geldi'**
  String get bioAgeToday;

  /// No description provided for @bioAgeNotToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün henüz yok'**
  String get bioAgeNotToday;

  /// No description provided for @bioAgeOptional.
  ///
  /// In tr, this message translates to:
  /// **'İsteğe bağlı'**
  String get bioAgeOptional;

  /// No description provided for @bioAgeAgeCheckTitle.
  ///
  /// In tr, this message translates to:
  /// **'Profilinizdeki yaşın doğru olduğundan emin olun.'**
  String get bioAgeAgeCheckTitle;

  /// No description provided for @bioAgeAgeCheckBody.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaşınız ve sağlık ölçütleriniz gerçek yaşınıza göre hesaplanır.'**
  String get bioAgeAgeCheckBody;

  /// No description provided for @bioAgeTipsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Veri toplama ipuçları'**
  String get bioAgeTipsTitle;

  /// No description provided for @bioAgeTipSleep.
  ///
  /// In tr, this message translates to:
  /// **'Uykunuzun eksiksiz kaydedilmesi için her gece bilekliği takarak uyuyun.'**
  String get bioAgeTipSleep;

  /// No description provided for @bioAgeTipHeart.
  ///
  /// In tr, this message translates to:
  /// **'Nabzın doğru ölçülmesi için bilekliği gün boyu takın.'**
  String get bioAgeTipHeart;

  /// No description provided for @bioAgeTipActivity.
  ///
  /// In tr, this message translates to:
  /// **'Günlük adımınızı ve egzersizlerinizi kaydedin.'**
  String get bioAgeTipActivity;

  /// No description provided for @sleepScoreLabel.
  ///
  /// In tr, this message translates to:
  /// **'Uyku skoru'**
  String get sleepScoreLabel;

  /// No description provided for @sleepBedTime.
  ///
  /// In tr, this message translates to:
  /// **'Uykuya dalma'**
  String get sleepBedTime;

  /// No description provided for @sleepWakeTime.
  ///
  /// In tr, this message translates to:
  /// **'Uyanma'**
  String get sleepWakeTime;

  /// No description provided for @sleepDistribution.
  ///
  /// In tr, this message translates to:
  /// **'Uyku dağılımı'**
  String get sleepDistribution;

  /// No description provided for @sleepIdealRange.
  ///
  /// In tr, this message translates to:
  /// **'İdeal aralık'**
  String get sleepIdealRange;

  /// No description provided for @sleepIdealValue.
  ///
  /// In tr, this message translates to:
  /// **'İdeal %{low}–{high}'**
  String sleepIdealValue(int low, int high);

  /// No description provided for @sleepPattern.
  ///
  /// In tr, this message translates to:
  /// **'Uyku örüntüsü'**
  String get sleepPattern;

  /// No description provided for @sleepInBed.
  ///
  /// In tr, this message translates to:
  /// **'Yatakta kalma süresi'**
  String get sleepInBed;

  /// No description provided for @sleepEfficiency.
  ///
  /// In tr, this message translates to:
  /// **'Uyku verimliliği'**
  String get sleepEfficiency;

  /// No description provided for @sleepLatency.
  ///
  /// In tr, this message translates to:
  /// **'Uykuya dalma süresi'**
  String get sleepLatency;

  /// No description provided for @sleepDebt.
  ///
  /// In tr, this message translates to:
  /// **'Uyku borcu'**
  String get sleepDebt;

  /// No description provided for @sleepNoDebt.
  ///
  /// In tr, this message translates to:
  /// **'Yok'**
  String get sleepNoDebt;

  /// No description provided for @sleepDuringHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Uyku sırasında nabız'**
  String get sleepDuringHeartRate;

  /// No description provided for @sleepDuringSpo2.
  ///
  /// In tr, this message translates to:
  /// **'Uyku sırasında kan oksijeni'**
  String get sleepDuringSpo2;

  /// No description provided for @sleepDuringHrv.
  ///
  /// In tr, this message translates to:
  /// **'Uyku sırasında HRV'**
  String get sleepDuringHrv;

  /// No description provided for @sleepNaps.
  ///
  /// In tr, this message translates to:
  /// **'Kısa şekerlemeler'**
  String get sleepNaps;

  /// No description provided for @sleepNoNaps.
  ///
  /// In tr, this message translates to:
  /// **'Kısa şekerleme yok'**
  String get sleepNoNaps;

  /// No description provided for @sleepSummaryDebt.
  ///
  /// In tr, this message translates to:
  /// **'Bu uykuda {duration} uyudunuz; günlük 8 saatlik ihtiyacınıza göre {debt} uyku borcunuz var.'**
  String sleepSummaryDebt(String duration, String debt);

  /// No description provided for @sleepSummaryEnough.
  ///
  /// In tr, this message translates to:
  /// **'Bu uykuda {duration} uyudunuz; günlük ihtiyacınızı karşıladınız.'**
  String sleepSummaryEnough(String duration);

  /// No description provided for @sleepSummaryLowDeep.
  ///
  /// In tr, this message translates to:
  /// **'Derin uykunuz önerilen aralığın altında; akşam kafein ve ağır yemekten kaçınmak yardımcı olabilir.'**
  String get sleepSummaryLowDeep;

  /// No description provided for @sleepSummaryLowEfficiency.
  ///
  /// In tr, this message translates to:
  /// **'Yatakta uyanık geçen süre uzun; uyku verimliliğiniz %{value}.'**
  String sleepSummaryLowEfficiency(int value);

  /// No description provided for @sleepSummaryNote.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliğin ölçümlerinden uygulamanın kendi değerlendirmesidir; tıbbi değildir.'**
  String get sleepSummaryNote;

  /// No description provided for @sleepStagesChart.
  ///
  /// In tr, this message translates to:
  /// **'Uyku evreleri, {start} ile {end} arası'**
  String sleepStagesChart(String start, String end);

  /// No description provided for @recoveryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanma'**
  String get recoveryTitle;

  /// No description provided for @recoveryExcellent.
  ///
  /// In tr, this message translates to:
  /// **'Mükemmel'**
  String get recoveryExcellent;

  /// No description provided for @recoveryGood.
  ///
  /// In tr, this message translates to:
  /// **'İyi'**
  String get recoveryGood;

  /// No description provided for @recoveryNormal.
  ///
  /// In tr, this message translates to:
  /// **'Normal'**
  String get recoveryNormal;

  /// No description provided for @recoveryPoor.
  ///
  /// In tr, this message translates to:
  /// **'Zayıf'**
  String get recoveryPoor;

  /// No description provided for @recoveryInadequate.
  ///
  /// In tr, this message translates to:
  /// **'Yetersiz'**
  String get recoveryInadequate;

  /// No description provided for @recoveryOptimal.
  ///
  /// In tr, this message translates to:
  /// **'İdeal'**
  String get recoveryOptimal;

  /// No description provided for @recoveryAssessment.
  ///
  /// In tr, this message translates to:
  /// **'Değerlendirme'**
  String get recoveryAssessment;

  /// No description provided for @recoveryCommentExcellent.
  ///
  /// In tr, this message translates to:
  /// **'Çok iyi toparlandınız; yoğun antrenman için uygun bir gün.'**
  String get recoveryCommentExcellent;

  /// No description provided for @recoveryCommentGood.
  ///
  /// In tr, this message translates to:
  /// **'İyi toparlandınız; olağan antrenmanınızı yapabilirsiniz.'**
  String get recoveryCommentGood;

  /// No description provided for @recoveryCommentNormal.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanma orta düzeyde, hafif yorgunluk var. Hafif aktivite önerilir.'**
  String get recoveryCommentNormal;

  /// No description provided for @recoveryCommentPoor.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanma zayıf; bugün tempoyu düşürün ve dinlenmeye öncelik verin.'**
  String get recoveryCommentPoor;

  /// No description provided for @recoveryCommentInadequate.
  ///
  /// In tr, this message translates to:
  /// **'Vücudunuz yeterince toparlanmadı; bugün dinlenin ve erken yatın.'**
  String get recoveryCommentInadequate;

  /// No description provided for @recoveryHrvLow.
  ///
  /// In tr, this message translates to:
  /// **'HRV\'niz olağanın altında; vücudunuz hâlâ toparlanıyor olabilir.'**
  String get recoveryHrvLow;

  /// No description provided for @recoveryRhrHigh.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenik nabzınız olağandan yüksek.'**
  String get recoveryRhrHigh;

  /// No description provided for @recoveryNote.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliğin ölçümlerinden uygulamanın kendi tahminidir; tıbbi değildir.'**
  String get recoveryNote;

  /// No description provided for @recoveryIndicators.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanma göstergeleri'**
  String get recoveryIndicators;

  /// No description provided for @recoveryRestingHr.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenik nabız'**
  String get recoveryRestingHr;

  /// No description provided for @recoveryHrv.
  ///
  /// In tr, this message translates to:
  /// **'HRV'**
  String get recoveryHrv;

  /// No description provided for @recoveryStress.
  ///
  /// In tr, this message translates to:
  /// **'Stres'**
  String get recoveryStress;

  /// No description provided for @recoverySleepScore.
  ///
  /// In tr, this message translates to:
  /// **'Uyku skoru'**
  String get recoverySleepScore;

  /// No description provided for @recoveryUsual.
  ///
  /// In tr, this message translates to:
  /// **'Olağan {value}'**
  String recoveryUsual(String value);

  /// No description provided for @recoveryTrend.
  ///
  /// In tr, this message translates to:
  /// **'Eğilim'**
  String get recoveryTrend;

  /// No description provided for @recoveryWeek.
  ///
  /// In tr, this message translates to:
  /// **'Hafta'**
  String get recoveryWeek;

  /// No description provided for @recoveryMonth.
  ///
  /// In tr, this message translates to:
  /// **'Ay'**
  String get recoveryMonth;

  /// No description provided for @recoveryRange.
  ///
  /// In tr, this message translates to:
  /// **'{start} – {end}'**
  String recoveryRange(String start, String end);

  /// No description provided for @recoveryEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanma için gece HRV\'si ya da uyku verisi gerekiyor. Bilekliği bu gece takın.'**
  String get recoveryEmpty;

  /// No description provided for @recoveryTrendEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönemde veri yok'**
  String get recoveryTrendEmpty;

  /// No description provided for @recoveryRingSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Günlük toparlanma {value}, {level}'**
  String recoveryRingSemantics(String value, String level);

  /// No description provided for @recoveryTrendSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{range} toparlanma eğilimi, ortalama {value}'**
  String recoveryTrendSemantics(String range, String value);

  /// No description provided for @homeStreakSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{days} geçerli gün, kilometre taşları'**
  String homeStreakSemantics(int days);

  /// No description provided for @homeEnergyLabel.
  ///
  /// In tr, this message translates to:
  /// **'Enerji'**
  String get homeEnergyLabel;

  /// No description provided for @homeEnergyHigh.
  ///
  /// In tr, this message translates to:
  /// **'Yüksek'**
  String get homeEnergyHigh;

  /// No description provided for @homeEnergyNormal.
  ///
  /// In tr, this message translates to:
  /// **'Normal'**
  String get homeEnergyNormal;

  /// No description provided for @homeEnergyLow.
  ///
  /// In tr, this message translates to:
  /// **'Düşük'**
  String get homeEnergyLow;

  /// No description provided for @homeEnergyVsYesterday.
  ///
  /// In tr, this message translates to:
  /// **'Düne göre {delta}'**
  String homeEnergyVsYesterday(String delta);

  /// No description provided for @homeEnergySame.
  ///
  /// In tr, this message translates to:
  /// **'Dünle aynı'**
  String get homeEnergySame;

  /// No description provided for @homeEnergyNoCompare.
  ///
  /// In tr, this message translates to:
  /// **'Dünle karşılaştırma yok'**
  String get homeEnergyNoCompare;

  /// No description provided for @homeTrainingPlan.
  ///
  /// In tr, this message translates to:
  /// **'Antrenman planı'**
  String get homeTrainingPlan;

  /// No description provided for @homeAiCollapse.
  ///
  /// In tr, this message translates to:
  /// **'Daralt'**
  String get homeAiCollapse;

  /// No description provided for @homeAiExpand.
  ///
  /// In tr, this message translates to:
  /// **'Genişlet'**
  String get homeAiExpand;

  /// No description provided for @homeAiUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Veriler {time} itibarıyla güncellendi'**
  String homeAiUpdated(String time);

  /// No description provided for @homeAiReanalyze.
  ///
  /// In tr, this message translates to:
  /// **'Yeniden analiz et'**
  String get homeAiReanalyze;

  /// No description provided for @homeAiNoData.
  ///
  /// In tr, this message translates to:
  /// **'Bugün için analiz edilecek veri henüz yok. Bilekliği takıp eşitleyin.'**
  String get homeAiNoData;

  /// No description provided for @homeAiLoad.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü günlük yükünüz {value}/21.'**
  String homeAiLoad(String value);

  /// No description provided for @navAi.
  ///
  /// In tr, this message translates to:
  /// **'AI analizi'**
  String get navAi;

  /// No description provided for @planTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü antrenman planı'**
  String get planTitle;

  /// No description provided for @planIntenseTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yoğun antrenman'**
  String get planIntenseTitle;

  /// No description provided for @planIntenseBody.
  ///
  /// In tr, this message translates to:
  /// **'35–45 dakika tempolu koşu ya da aralıklı antrenman yapabilirsiniz.'**
  String get planIntenseBody;

  /// No description provided for @planModerateTitle.
  ///
  /// In tr, this message translates to:
  /// **'Orta tempolu antrenman'**
  String get planModerateTitle;

  /// No description provided for @planModerateBody.
  ///
  /// In tr, this message translates to:
  /// **'30–40 dakika tempolu yürüyüş, bisiklet ya da hafif koşu.'**
  String get planModerateBody;

  /// No description provided for @planLightTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hafif aktivite'**
  String get planLightTitle;

  /// No description provided for @planLightBody.
  ///
  /// In tr, this message translates to:
  /// **'20–30 dakika rahat yürüyüş ya da esneme.'**
  String get planLightBody;

  /// No description provided for @planRestTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenme günü'**
  String get planRestTitle;

  /// No description provided for @planRestBody.
  ///
  /// In tr, this message translates to:
  /// **'10–15 dakika esneme ya da nefes egzersizi; yoğun antrenmandan kaçının.'**
  String get planRestBody;

  /// No description provided for @planZone.
  ///
  /// In tr, this message translates to:
  /// **'Hedef nabız: {range} ({zone})'**
  String planZone(String range, String zone);

  /// No description provided for @planBasedOn.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü toparlanmanıza ({value}) göre önerilir.'**
  String planBasedOn(String value);

  /// No description provided for @planNeedsData.
  ///
  /// In tr, this message translates to:
  /// **'Plan için gece HRV\'si ya da uyku verisi gerekiyor. Bilekliği bu gece takın.'**
  String get planNeedsData;

  /// No description provided for @planNote.
  ///
  /// In tr, this message translates to:
  /// **'Uygulamanın kendi önerisidir; rahatsızlık hissederseniz durun.'**
  String get planNote;

  /// No description provided for @planNeedsAge.
  ///
  /// In tr, this message translates to:
  /// **'Hedef nabız için Kişisel bilgiler\'e yaşınızı girin.'**
  String get planNeedsAge;

  /// No description provided for @bioAgeUnlockTitle.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaşınızı açın'**
  String get bioAgeUnlockTitle;

  /// No description provided for @bioAgeUnlockIn.
  ///
  /// In tr, this message translates to:
  /// **'{days} gün sonra kişisel biyolojik yaşınız açılır.'**
  String bioAgeUnlockIn(int days);

  /// No description provided for @strainVeryLow.
  ///
  /// In tr, this message translates to:
  /// **'Çok düşük'**
  String get strainVeryLow;

  /// No description provided for @strainNormal.
  ///
  /// In tr, this message translates to:
  /// **'Normal'**
  String get strainNormal;

  /// No description provided for @strainModerate.
  ///
  /// In tr, this message translates to:
  /// **'Orta'**
  String get strainModerate;

  /// No description provided for @strainHigh.
  ///
  /// In tr, this message translates to:
  /// **'Yüksek'**
  String get strainHigh;

  /// No description provided for @strainOverloaded.
  ///
  /// In tr, this message translates to:
  /// **'Aşırı yüklü'**
  String get strainOverloaded;

  /// No description provided for @strainAiTitle.
  ///
  /// In tr, this message translates to:
  /// **'AI analizi'**
  String get strainAiTitle;

  /// No description provided for @strainCommentVeryLow.
  ///
  /// In tr, this message translates to:
  /// **'Bugün genel yükünüz düşük kaldı; vücudunuz üzerinde çok az zorlanma var.'**
  String get strainCommentVeryLow;

  /// No description provided for @strainCommentNormal.
  ///
  /// In tr, this message translates to:
  /// **'Bugün dengeli bir yük taşıdınız; gündelik hareket iyi düzeyde.'**
  String get strainCommentNormal;

  /// No description provided for @strainCommentModerate.
  ///
  /// In tr, this message translates to:
  /// **'Bugün orta düzeyde zorlandınız; bu yük kondisyonu geliştirir.'**
  String get strainCommentModerate;

  /// No description provided for @strainCommentHigh.
  ///
  /// In tr, this message translates to:
  /// **'Bugün yüksek yük taşıdınız; iyi uyku ve sıvı ile toparlanmaya özen gösterin.'**
  String get strainCommentHigh;

  /// No description provided for @strainCommentOverloaded.
  ///
  /// In tr, this message translates to:
  /// **'Bugün vücudunuz çok yoğun zorlandı; yarın hafif bir gün planlayın ve iyi dinlenin.'**
  String get strainCommentOverloaded;

  /// No description provided for @strainBelowOptimal.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanmanıza göre bugün biraz daha hareket edebilirsiniz; size uygun yük {low}–{high}.'**
  String strainBelowOptimal(String low, String high);

  /// No description provided for @strainAboveOptimal.
  ///
  /// In tr, this message translates to:
  /// **'Yükünüz toparlanmanıza göre uygun aralığın ({low}–{high}) üstünde; dinlenmeye zaman ayırın.'**
  String strainAboveOptimal(String low, String high);

  /// No description provided for @strainNote.
  ///
  /// In tr, this message translates to:
  /// **'Nabız, adım ve egzersiz verisinden uygulamanın kendi tahminidir; tıbbi değildir.'**
  String get strainNote;

  /// No description provided for @strainIndicators.
  ///
  /// In tr, this message translates to:
  /// **'Yük göstergeleri'**
  String get strainIndicators;

  /// No description provided for @strainSleep.
  ///
  /// In tr, this message translates to:
  /// **'Uyku'**
  String get strainSleep;

  /// No description provided for @strainAvgHr.
  ///
  /// In tr, this message translates to:
  /// **'Ort. nabız'**
  String get strainAvgHr;

  /// No description provided for @strainSteps.
  ///
  /// In tr, this message translates to:
  /// **'Adım'**
  String get strainSteps;

  /// No description provided for @strainKcal.
  ///
  /// In tr, this message translates to:
  /// **'kcal'**
  String get strainKcal;

  /// No description provided for @strainWorkout.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz'**
  String get strainWorkout;

  /// No description provided for @strainEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Günlük yük için nabız, adım ya da egzersiz verisi gerekiyor. Bilekliği gün boyu takın.'**
  String get strainEmpty;

  /// No description provided for @strainRingSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Günlük yük {value}, {level}'**
  String strainRingSemantics(String value, String level);

  /// No description provided for @strainTrendSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{range} günlük yük eğilimi, ortalama {value}'**
  String strainTrendSemantics(String range, String value);

  /// No description provided for @strainOpen.
  ///
  /// In tr, this message translates to:
  /// **'Günlük yük ayrıntısı'**
  String get strainOpen;

  /// No description provided for @wrTitle.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz raporu'**
  String get wrTitle;

  /// No description provided for @wrLoad.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz yükü'**
  String get wrLoad;

  /// No description provided for @wrAvgHr.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama nabız'**
  String get wrAvgHr;

  /// No description provided for @wrMaxHr.
  ///
  /// In tr, this message translates to:
  /// **'Maksimum nabız'**
  String get wrMaxHr;

  /// No description provided for @wrMet.
  ///
  /// In tr, this message translates to:
  /// **'Metabolik eşdeğer'**
  String get wrMet;

  /// No description provided for @wrMetLight.
  ///
  /// In tr, this message translates to:
  /// **'Hafif aktivite'**
  String get wrMetLight;

  /// No description provided for @wrMetModerate.
  ///
  /// In tr, this message translates to:
  /// **'Kondisyonu koruma'**
  String get wrMetModerate;

  /// No description provided for @wrMetVigorous.
  ///
  /// In tr, this message translates to:
  /// **'Dayanıklılığı güçlendirme'**
  String get wrMetVigorous;

  /// No description provided for @wrMetCommentLight.
  ///
  /// In tr, this message translates to:
  /// **'Hafif yoğunlukta bir egzersiz yaptınız; dolaşımı canlandırır ve toparlanmaya yardım eder.'**
  String get wrMetCommentLight;

  /// No description provided for @wrMetCommentModerate.
  ///
  /// In tr, this message translates to:
  /// **'Orta yoğunlukta egzersiz yaptınız; kalp ve kas kondisyonunuzu korur.'**
  String get wrMetCommentModerate;

  /// No description provided for @wrMetCommentVigorous.
  ///
  /// In tr, this message translates to:
  /// **'Yüksek yoğunlukta egzersiz yaptınız. Bu tür aktiviteler nabzı hızla yükseltir; kalp-akciğer kapasitesini, kas gücünü ve dayanıklılığı belirgin biçimde artırır.'**
  String get wrMetCommentVigorous;

  /// No description provided for @wrRecovery.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanma'**
  String get wrRecovery;

  /// No description provided for @wrHrChart.
  ///
  /// In tr, this message translates to:
  /// **'Kalp atış hızı ({unit})'**
  String wrHrChart(String unit);

  /// No description provided for @wrRange.
  ///
  /// In tr, this message translates to:
  /// **'Aralık'**
  String get wrRange;

  /// No description provided for @wrZones.
  ///
  /// In tr, this message translates to:
  /// **'Nabız bölgeleri'**
  String get wrZones;

  /// No description provided for @wrNote.
  ///
  /// In tr, this message translates to:
  /// **'Nabız ve kaloriden uygulamanın kendi tahminidir; tıbbi değildir.'**
  String get wrNote;

  /// No description provided for @wrLoadSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz yükü {value} / 21'**
  String wrLoadSemantics(String value);

  /// No description provided for @wrGaugeSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{label} {value}, {level}'**
  String wrGaugeSemantics(String label, String value, String level);

  /// No description provided for @wrChartSemantics.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz boyunca nabız {range}'**
  String wrChartSemantics(String range);

  /// No description provided for @wrNoHeartRate.
  ///
  /// In tr, this message translates to:
  /// **'Bu egzersizde nabız ölçümü yok.'**
  String get wrNoHeartRate;

  /// No description provided for @exerciseRecords.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz kayıtlarını görüntüle'**
  String get exerciseRecords;

  /// No description provided for @exerciseRecordsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Egzersiz kayıtları'**
  String get exerciseRecordsTitle;

  /// No description provided for @exerciseMinutesUnit.
  ///
  /// In tr, this message translates to:
  /// **'dakika'**
  String get exerciseMinutesUnit;

  /// No description provided for @exerciseTotalTime.
  ///
  /// In tr, this message translates to:
  /// **'Toplam süre'**
  String get exerciseTotalTime;

  /// No description provided for @exerciseTotalCount.
  ///
  /// In tr, this message translates to:
  /// **'Toplam sayı'**
  String get exerciseTotalCount;

  /// No description provided for @exerciseMore.
  ///
  /// In tr, this message translates to:
  /// **'Daha fazla'**
  String get exerciseMore;

  /// No description provided for @exerciseGps.
  ///
  /// In tr, this message translates to:
  /// **'GPS egzersizi'**
  String get exerciseGps;

  /// No description provided for @exerciseIndoor.
  ///
  /// In tr, this message translates to:
  /// **'İç mekan egzersizi'**
  String get exerciseIndoor;

  /// No description provided for @exerciseGpsNote.
  ///
  /// In tr, this message translates to:
  /// **'Rota kaydı henüz yok; mesafe bileklikten gelir.'**
  String get exerciseGpsNote;

  /// No description provided for @exerciseGpsOff.
  ///
  /// In tr, this message translates to:
  /// **'GPS sinyali kullanılmıyor'**
  String get exerciseGpsOff;

  /// No description provided for @exerciseGo.
  ///
  /// In tr, this message translates to:
  /// **'GO'**
  String get exerciseGo;

  /// No description provided for @exerciseGoSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{sport} egzersizini başlat'**
  String exerciseGoSemantics(String sport);

  /// No description provided for @exerciseResume.
  ///
  /// In tr, this message translates to:
  /// **'Dön'**
  String get exerciseResume;

  /// No description provided for @exerciseGoal.
  ///
  /// In tr, this message translates to:
  /// **'Hedef'**
  String get exerciseGoal;

  /// No description provided for @exerciseGoalNone.
  ///
  /// In tr, this message translates to:
  /// **'Hedef yok'**
  String get exerciseGoalNone;

  /// No description provided for @exerciseGoalTitle.
  ///
  /// In tr, this message translates to:
  /// **'Süre hedefi'**
  String get exerciseGoalTitle;

  /// No description provided for @exerciseSportTitle.
  ///
  /// In tr, this message translates to:
  /// **'Spor türü'**
  String get exerciseSportTitle;

  /// No description provided for @liveGoal.
  ///
  /// In tr, this message translates to:
  /// **'Hedef: {value}'**
  String liveGoal(String value);

  /// No description provided for @liveGoalReached.
  ///
  /// In tr, this message translates to:
  /// **'Hedef tamamlandı'**
  String get liveGoalReached;

  /// No description provided for @locationTitle.
  ///
  /// In tr, this message translates to:
  /// **'Konum paylaşımı'**
  String get locationTitle;

  /// No description provided for @locationBanner.
  ///
  /// In tr, this message translates to:
  /// **'Konumunuz paylaşılıyor'**
  String get locationBanner;

  /// No description provided for @locationViewers.
  ///
  /// In tr, this message translates to:
  /// **'Konumunuzu görenler: {names}'**
  String locationViewers(String names);

  /// No description provided for @locationOff.
  ///
  /// In tr, this message translates to:
  /// **'Konumunuz kimseyle paylaşılmıyor.'**
  String get locationOff;

  /// No description provided for @locationOffShort.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get locationOffShort;

  /// No description provided for @locationLastSent.
  ///
  /// In tr, this message translates to:
  /// **'Son gönderim: {time}'**
  String locationLastSent(String time);

  /// No description provided for @locationWaiting.
  ///
  /// In tr, this message translates to:
  /// **'Konum alınıyor…'**
  String get locationWaiting;

  /// No description provided for @locationStart.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşımı aç'**
  String get locationStart;

  /// No description provided for @locationChoose.
  ///
  /// In tr, this message translates to:
  /// **'Kişileri seç'**
  String get locationChoose;

  /// No description provided for @locationStop.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşımı durdur'**
  String get locationStop;

  /// No description provided for @locationNeedsGroup.
  ///
  /// In tr, this message translates to:
  /// **'Konum paylaşmak için önce bir grup kurun ya da bir gruba katılın.'**
  String get locationNeedsGroup;

  /// No description provided for @locationSharedWithMe.
  ///
  /// In tr, this message translates to:
  /// **'Sizinle paylaşanlar'**
  String get locationSharedWithMe;

  /// No description provided for @locationNoneShared.
  ///
  /// In tr, this message translates to:
  /// **'Henüz kimse konumunu sizinle paylaşmıyor.'**
  String get locationNoneShared;

  /// No description provided for @locationUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Son konum: {time}'**
  String locationUpdated(String time);

  /// No description provided for @locationMe.
  ///
  /// In tr, this message translates to:
  /// **'Ben'**
  String get locationMe;

  /// No description provided for @locationNote.
  ///
  /// In tr, this message translates to:
  /// **'Konumunuz yalnızca seçtiğiniz kişilere ve yalnızca uygulama açıkken gönderilir. Paylaşım varsayılan olarak kapalıdır; istediğiniz an durdurabilirsiniz.'**
  String get locationNote;

  /// No description provided for @locationSheetTitle.
  ///
  /// In tr, this message translates to:
  /// **'Konumumu kimler görsün?'**
  String get locationSheetTitle;

  /// No description provided for @locationWholeGroup.
  ///
  /// In tr, this message translates to:
  /// **'Tüm grup'**
  String get locationWholeGroup;

  /// No description provided for @locationNoMembers.
  ///
  /// In tr, this message translates to:
  /// **'Bu grupta henüz katılmış kimse yok.'**
  String get locationNoMembers;

  /// No description provided for @locationSave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get locationSave;

  /// No description provided for @locationProblemServiceOff.
  ///
  /// In tr, this message translates to:
  /// **'Telefonun konum hizmeti kapalı.'**
  String get locationProblemServiceOff;

  /// No description provided for @locationProblemDenied.
  ///
  /// In tr, this message translates to:
  /// **'Konum izni verilmedi.'**
  String get locationProblemDenied;

  /// No description provided for @locationProblemDeniedForever.
  ///
  /// In tr, this message translates to:
  /// **'Konum izni kapalı; telefon ayarlarından açabilirsiniz.'**
  String get locationProblemDeniedForever;

  /// No description provided for @locationProblemFailed.
  ///
  /// In tr, this message translates to:
  /// **'Konum alınamadı; biraz sonra yeniden denenecek.'**
  String get locationProblemFailed;

  /// No description provided for @privacyLocationTitle.
  ///
  /// In tr, this message translates to:
  /// **'Konum'**
  String get privacyLocationTitle;

  /// No description provided for @privacyLocationBody.
  ///
  /// In tr, this message translates to:
  /// **'Konum paylaşımı varsayılan olarak kapalıdır. Açarsanız telefonunuzun konumu yalnızca sizin seçtiğiniz grup üyelerine, yalnızca uygulama açıkken ve birkaç dakikada bir gönderilir; son konum ve zamanı dışında konum geçmişi tutulmaz. Paylaşım açıkken uygulamanın her ekranında bir gösterge görünür ve paylaşımı Profil > Sağlık topluluğu > Konum paylaşımı bölümünden istediğiniz an durdurabilirsiniz.'**
  String get privacyLocationBody;

  /// No description provided for @asstName.
  ///
  /// In tr, this message translates to:
  /// **'Vita'**
  String get asstName;

  /// No description provided for @asstTitle.
  ///
  /// In tr, this message translates to:
  /// **'Vita · Sağlık asistanı'**
  String get asstTitle;

  /// No description provided for @asstTagline.
  ///
  /// In tr, this message translates to:
  /// **'Küçük adımlar, büyük fark'**
  String get asstTagline;

  /// No description provided for @asstHello.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba, ben'**
  String get asstHello;

  /// No description provided for @asstIntro.
  ///
  /// In tr, this message translates to:
  /// **'Sorularınızı verilerinize bakarak yanıtlarım.'**
  String get asstIntro;

  /// No description provided for @asstInputHint.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj yazın…'**
  String get asstInputHint;

  /// No description provided for @asstSend.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get asstSend;

  /// No description provided for @asstTyping.
  ///
  /// In tr, this message translates to:
  /// **'Vita yazıyor'**
  String get asstTyping;

  /// No description provided for @asstOffline.
  ///
  /// In tr, this message translates to:
  /// **'Çevrimdışı: yanıtlar telefonunuzda, kurallarla hazırlanır.'**
  String get asstOffline;

  /// No description provided for @asstOnline.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka bağlı: sorunuz ve özet sayılar takma kimlikle sunucumuza gider.'**
  String get asstOnline;

  /// No description provided for @asstNote.
  ///
  /// In tr, this message translates to:
  /// **'Vita tıbbi teşhis koymaz ve ilaç önermez. Acil bir durumda 112\'yi arayın.'**
  String get asstNote;

  /// No description provided for @asstSuggestReport.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün sağlık raporunu hazırlar mısın?'**
  String get asstSuggestReport;

  /// No description provided for @asstSuggestTraining.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık durumuma göre bir antrenman programı önerir misin?'**
  String get asstSuggestTraining;

  /// No description provided for @asstSuggestSleep.
  ///
  /// In tr, this message translates to:
  /// **'Dün gece uykum nasıldı?'**
  String get asstSuggestSleep;

  /// No description provided for @asstSuggestHeart.
  ///
  /// In tr, this message translates to:
  /// **'Kalbim ve EKG\'m nasıl?'**
  String get asstSuggestHeart;

  /// No description provided for @asstGreeting.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba! Ben Vita, sağlık asistanınız. Uykunuz, nabzınız, toparlanmanız, günlük yükünüz, stresiniz, EKG kayıtlarınız, biyolojik yaşınız, adımlarınız ve egzersizleriniz hakkında sorabilirsiniz.'**
  String get asstGreeting;

  /// No description provided for @asstThanks.
  ///
  /// In tr, this message translates to:
  /// **'Rica ederim! Başka bir sorunuz olursa buradayım.'**
  String get asstThanks;

  /// No description provided for @asstUnknown.
  ///
  /// In tr, this message translates to:
  /// **'Bunu tam anlayamadım. Şunları sorabilirsiniz: uykum nasıldı, bugünün raporu, nabzım, toparlanmam, yüküm, stresim, EKG\'m, biyolojik yaşım, adımlarım ya da bana uygun antrenman.'**
  String get asstUnknown;

  /// No description provided for @asstEmergency.
  ///
  /// In tr, this message translates to:
  /// **'Anlattığınız belirtiler acil olabilir. Hemen 112\'yi arayın ya da en yakın acil servise gidin. Bileklik ve bu uygulama acil bir durumu değerlendiremez.'**
  String get asstEmergency;

  /// No description provided for @asstNoDiagnosis.
  ///
  /// In tr, this message translates to:
  /// **'Teşhis koyamam, ilaç ya da doz öneremem; bunun için hekiminize danışın. Verilerinizde gördüklerimi anlatabilirim.'**
  String get asstNoDiagnosis;

  /// No description provided for @asstNoData.
  ///
  /// In tr, this message translates to:
  /// **'Bu konuda henüz yeterli veri yok. Bilekliği takıp eşitledikçe daha çok şey söyleyebilirim.'**
  String get asstNoData;

  /// No description provided for @asstSleep.
  ///
  /// In tr, this message translates to:
  /// **'Dün gece {start}–{end} arasında {duration} uyudunuz.'**
  String asstSleep(String start, String end, String duration);

  /// No description provided for @asstSleepScore.
  ///
  /// In tr, this message translates to:
  /// **'Uyku skorunuz {score}/100.'**
  String asstSleepScore(String score);

  /// No description provided for @asstSleepEfficiency.
  ///
  /// In tr, this message translates to:
  /// **'Yatakta geçen sürenin %{value} kadarı uykuyla geçti.'**
  String asstSleepEfficiency(String value);

  /// No description provided for @asstSleepDebt.
  ///
  /// In tr, this message translates to:
  /// **'İhtiyacınızın {duration} altında uyudunuz; bu akşam biraz erken yatmayı deneyin.'**
  String asstSleepDebt(String duration);

  /// No description provided for @asstSleepGood.
  ///
  /// In tr, this message translates to:
  /// **'Uyku süreniz önerilen 7–9 saat aralığında; böyle devam edin.'**
  String get asstSleepGood;

  /// No description provided for @asstRecovery.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü toparlanmanız {score}/100 ({level}).'**
  String asstRecovery(String score, String level);

  /// No description provided for @asstHrv.
  ///
  /// In tr, this message translates to:
  /// **'Gece HRV\'niz {value} ms; 14 günlük olağanınız {baseline} ms.'**
  String asstHrv(String value, String baseline);

  /// No description provided for @asstRestingHr.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenik nabzınız {value} atım/dk; olağanınız {baseline} atım/dk.'**
  String asstRestingHr(String value, String baseline);

  /// No description provided for @asstHeart.
  ///
  /// In tr, this message translates to:
  /// **'Bugün ortalama nabzınız {avg} atım/dk; en düşük {min}, en yüksek {max}.'**
  String asstHeart(String avg, String min, String max);

  /// No description provided for @asstEcg.
  ///
  /// In tr, this message translates to:
  /// **'Son EKG kaydınız ({date}): {result}.'**
  String asstEcg(String date, String result);

  /// No description provided for @asstEcgNormal.
  ///
  /// In tr, this message translates to:
  /// **'düzenli ritim, belirgin bir bulgu yok'**
  String get asstEcgNormal;

  /// No description provided for @asstEcgFlagged.
  ///
  /// In tr, this message translates to:
  /// **'dikkat edilmesi gereken bir bulgu var; kaydı hekiminize göstermenizi öneririm'**
  String get asstEcgFlagged;

  /// No description provided for @asstEcgUnknown.
  ///
  /// In tr, this message translates to:
  /// **'kayıt değerlendirme için yeterli değil'**
  String get asstEcgUnknown;

  /// No description provided for @asstEcgNone.
  ///
  /// In tr, this message translates to:
  /// **'Henüz EKG kaydınız yok. Sağlık sekmesindeki EKG ekranından bir kayıt alabilirsiniz.'**
  String get asstEcgNone;

  /// No description provided for @asstEcgNote.
  ///
  /// In tr, this message translates to:
  /// **'EKG değerlendirmesi otomatik bir ön değerlendirmedir, tanı değildir.'**
  String get asstEcgNote;

  /// No description provided for @asstStrain.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü yükünüz {value}/21; toparlanmanıza göre ideal aralık {low}–{high}.'**
  String asstStrain(String value, String low, String high);

  /// No description provided for @asstStrainPlain.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü yükünüz {value}/21.'**
  String asstStrainPlain(String value);

  /// No description provided for @asstStress.
  ///
  /// In tr, this message translates to:
  /// **'Bugün ortalama stres düzeyiniz {value}/100.'**
  String asstStress(String value);

  /// No description provided for @asstStressTip.
  ///
  /// In tr, this message translates to:
  /// **'Gün içinde birkaç dakikalık yavaş nefes egzersizi ve kısa yürüyüşler stresi azaltmaya yardımcı olabilir.'**
  String get asstStressTip;

  /// No description provided for @asstSteps.
  ///
  /// In tr, this message translates to:
  /// **'Bugün {steps} adım attınız; günlük hedef {goal}.'**
  String asstSteps(String steps, String goal);

  /// No description provided for @asstStepsLeft.
  ///
  /// In tr, this message translates to:
  /// **'Hedefe {left} adım kaldı; kısa bir yürüyüş yeter.'**
  String asstStepsLeft(String left);

  /// No description provided for @asstStepsDone.
  ///
  /// In tr, this message translates to:
  /// **'Günlük adım hedefinizi tamamladınız, tebrikler!'**
  String get asstStepsDone;

  /// No description provided for @asstBioAge.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaşınız {bio}, takvim yaşınız {age}.'**
  String asstBioAge(String bio, String age);

  /// No description provided for @asstBioYounger.
  ///
  /// In tr, this message translates to:
  /// **'Verileriniz yaşıtlarınıza göre daha genç bir tablo gösteriyor.'**
  String get asstBioYounger;

  /// No description provided for @asstBioOlder.
  ///
  /// In tr, this message translates to:
  /// **'Düzenli uyku ve daha çok hareket bu farkı kapatmaya yardımcı olabilir.'**
  String get asstBioOlder;

  /// No description provided for @asstBioCollecting.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaş raporu için veri toplanıyor: {days}/21 gün.'**
  String asstBioCollecting(String days);

  /// No description provided for @asstBioNeedsAge.
  ///
  /// In tr, this message translates to:
  /// **'Biyolojik yaş için profilde yaşınızı girin.'**
  String get asstBioNeedsAge;

  /// No description provided for @asstWorkouts.
  ///
  /// In tr, this message translates to:
  /// **'Son 7 günde {count} egzersiz yaptınız, toplam {duration}.'**
  String asstWorkouts(String count, String duration);

  /// No description provided for @asstTrainingHigh.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanmanız yüksek, bugün yoğun bir antrenman uygun. Örnek: 10 dk ısınma, 3 dk yavaş aralarla 4 × 4 dk tempolu koşu ya da bisiklet (nabız bölgesi 3–4), 10 dk soğuma.'**
  String get asstTrainingHigh;

  /// No description provided for @asstTrainingMid.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanmanız orta düzeyde: bugün 30–45 dk orta tempolu yürüyüş, bisiklet ya da hafif koşu (nabız bölgesi 2) iyi olur.'**
  String get asstTrainingMid;

  /// No description provided for @asstTrainingLow.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanmanız düşük: bugün dinlenmeye öncelik verin. 20–30 dk hafif yürüyüş ya da esneme yeterli.'**
  String get asstTrainingLow;

  /// No description provided for @asstTrainingUnknown.
  ///
  /// In tr, this message translates to:
  /// **'Toparlanmanız henüz hesaplanamadı; 30 dk orta tempolu yürüyüşle başlayın, nasıl hissettiğinize göre artırın.'**
  String get asstTrainingUnknown;

  /// No description provided for @asstTrainingWeek.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık hedef en az 150 dk orta yoğunlukta hareket; son 7 günde {duration} yaptınız.'**
  String asstTrainingWeek(String duration);

  /// No description provided for @asstTrainingSafety.
  ///
  /// In tr, this message translates to:
  /// **'Göğüs ağrısı, baş dönmesi ya da olağandışı nefes darlığı olursa hemen durun.'**
  String get asstTrainingSafety;

  /// No description provided for @asstReportIntro.
  ///
  /// In tr, this message translates to:
  /// **'{date} için özetiniz:'**
  String asstReportIntro(String date);

  /// No description provided for @asstFailed.
  ///
  /// In tr, this message translates to:
  /// **'Sunucuya ulaşılamadı; bu yanıt telefonda hazırlandı.'**
  String get asstFailed;

  /// No description provided for @privacyAiTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka'**
  String get privacyAiTitle;

  /// No description provided for @privacyAiBody.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka raporu ve sağlık asistanı Vita varsayılan olarak telefonda, kurallarla çalışır; veri dışarı gitmez. Yapay zeka rızası verirseniz rapor için haftalık özetler, asistan için de sorunuz, son mesajlarınız ve günün özet sayıları (uyku süresi, toparlanma, yük, nabız ortalaması, stres, adım, EKG ön değerlendirmesinin sonucu, yaş) takma kimliğinizle portalımıza gönderilir ve portal bunları yanıt üretmek için Anthropic\'in Claude yapay zeka hizmetine (ABD) iletir. Adınız, kimlik numaranız, cihaz adresiniz ve ham ölçümler gönderilmez. Rızayı istediğiniz an yapay zeka raporu ekranından geri alabilirsiniz. Yapay zeka teşhis koymaz ve ilaç önermez.'**
  String get privacyAiBody;

  /// No description provided for @homeNightMore.
  ///
  /// In tr, this message translates to:
  /// **'Daha fazla bilgi'**
  String get homeNightMore;

  /// No description provided for @bedtimeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yatma düzeni'**
  String get bedtimeTitle;

  /// No description provided for @bedtimeWindDown.
  ///
  /// In tr, this message translates to:
  /// **'Sakinleşme zamanı'**
  String get bedtimeWindDown;

  /// No description provided for @bedtimeWindDownBody.
  ///
  /// In tr, this message translates to:
  /// **'Günün işi bitti. Işığı azaltın, telefonu uzağa koyun ve bedeninizin yavaşlamasına izin verin. Burnunuzdan yavaşça nefes alın, ağzınızdan daha da yavaş verin. Gerisini geceye bırakın.'**
  String get bedtimeWindDownBody;

  /// No description provided for @bedtimeChartTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yatma saati'**
  String get bedtimeChartTitle;

  /// No description provided for @bedtimeIdeal.
  ///
  /// In tr, this message translates to:
  /// **'İdeal yatma saati'**
  String get bedtimeIdeal;

  /// No description provided for @bedtimeIdealRange.
  ///
  /// In tr, this message translates to:
  /// **'İdeal aralık'**
  String get bedtimeIdealRange;

  /// No description provided for @bedtimeRangeValue.
  ///
  /// In tr, this message translates to:
  /// **'{time} ±{minutes} dk'**
  String bedtimeRangeValue(String time, int minutes);

  /// No description provided for @bedtimeOnTrack.
  ///
  /// In tr, this message translates to:
  /// **'Uygun'**
  String get bedtimeOnTrack;

  /// No description provided for @bedtimeOff.
  ///
  /// In tr, this message translates to:
  /// **'Sapma'**
  String get bedtimeOff;

  /// No description provided for @bedtimeWeekSummary.
  ///
  /// In tr, this message translates to:
  /// **'İdeal aralıkta yatılan gece: {count}/{total}'**
  String bedtimeWeekSummary(int count, int total);

  /// No description provided for @bedtimeEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta yatış kaydı yok. Bilekliği gece takın; uykunuz kaydedilince yatma saatiniz burada görünür.'**
  String get bedtimeEmpty;

  /// No description provided for @bedtimePointSemantics.
  ///
  /// In tr, this message translates to:
  /// **'{day}: {time}, {status}'**
  String bedtimePointSemantics(String day, String time, String status);

  /// No description provided for @bedtimeTipTitle.
  ///
  /// In tr, this message translates to:
  /// **'İstikrarlı bir yatma saati nasıl bulunur'**
  String get bedtimeTipTitle;

  /// No description provided for @bedtimeTipBody.
  ///
  /// In tr, this message translates to:
  /// **'Her akşam aşağı yukarı aynı saatte yatmak iç saatinizin düzene girmesine yardım eder. İdeal aralıkta uyuduğunuz gecelerin ertesinde toparlanma genellikle daha iyidir. Düzeniniz birkaç gecedir kaydıysa yatış saatinizi her akşam 15-30 dakika öne alarak yavaş yavaş geri dönün.'**
  String get bedtimeTipBody;

  /// No description provided for @milestonesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kilometre taşları'**
  String get milestonesTitle;

  /// No description provided for @milestonesDaysWorn.
  ///
  /// In tr, this message translates to:
  /// **'Takılan gün'**
  String get milestonesDaysWorn;

  /// No description provided for @milestonesKeepGoing.
  ///
  /// In tr, this message translates to:
  /// **'Böyle devam edin, yeni rozet yolda.'**
  String get milestonesKeepGoing;

  /// No description provided for @milestonesStart.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliği gece takın; 4 saatlik ana uyku 1 gün sayılır.'**
  String get milestonesStart;

  /// No description provided for @milestonesThisMonth.
  ///
  /// In tr, this message translates to:
  /// **'Bu ay'**
  String get milestonesThisMonth;

  /// No description provided for @milestonesThisYear.
  ///
  /// In tr, this message translates to:
  /// **'Bu yıl'**
  String get milestonesThisYear;

  /// No description provided for @milestonesProgress.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli gün: {done}. “{badge}” rozetine {left} gün kaldı.'**
  String milestonesProgress(int done, int left, String badge);

  /// No description provided for @milestonesProgressHint.
  ///
  /// In tr, this message translates to:
  /// **'Her gece takın, yeni rozetler açılsın.'**
  String get milestonesProgressHint;

  /// No description provided for @milestonesAllDone.
  ///
  /// In tr, this message translates to:
  /// **'Tüm rozetleri açtınız. Harika bir istikrar!'**
  String get milestonesAllDone;

  /// No description provided for @milestonesRun.
  ///
  /// In tr, this message translates to:
  /// **'Üst üste {days} gün'**
  String milestonesRun(int days);

  /// No description provided for @milestonesCalendar.
  ///
  /// In tr, this message translates to:
  /// **'Takma takvimi'**
  String get milestonesCalendar;

  /// No description provided for @milestonesValid.
  ///
  /// In tr, this message translates to:
  /// **'Sayıldı'**
  String get milestonesValid;

  /// No description provided for @milestonesInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Sayılmadı'**
  String get milestonesInvalid;

  /// No description provided for @milestonesDayValid.
  ///
  /// In tr, this message translates to:
  /// **'{date}, sayıldı'**
  String milestonesDayValid(String date);

  /// No description provided for @milestonesDayInvalid.
  ///
  /// In tr, this message translates to:
  /// **'{date}, sayılmadı'**
  String milestonesDayInvalid(String date);

  /// No description provided for @milestonesPrevMonth.
  ///
  /// In tr, this message translates to:
  /// **'Önceki ay'**
  String get milestonesPrevMonth;

  /// No description provided for @milestonesNextMonth.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki ay'**
  String get milestonesNextMonth;

  /// No description provided for @milestonesBadges.
  ///
  /// In tr, this message translates to:
  /// **'Rozetler'**
  String get milestonesBadges;

  /// No description provided for @milestonesBadgeDays.
  ///
  /// In tr, this message translates to:
  /// **'{days} geçerli gün'**
  String milestonesBadgeDays(int days);

  /// No description provided for @milestonesBadgeOpen.
  ///
  /// In tr, this message translates to:
  /// **'{badge}, {days} geçerli gün, açıldı'**
  String milestonesBadgeOpen(String badge, int days);

  /// No description provided for @milestonesBadgeLocked.
  ///
  /// In tr, this message translates to:
  /// **'{badge}, {days} geçerli gün, kilitli'**
  String milestonesBadgeLocked(String badge, int days);

  /// No description provided for @milestoneBadge3.
  ///
  /// In tr, this message translates to:
  /// **'İlk adım'**
  String get milestoneBadge3;

  /// No description provided for @milestoneBadge7.
  ///
  /// In tr, this message translates to:
  /// **'İlk hafta'**
  String get milestoneBadge7;

  /// No description provided for @milestoneBadge14.
  ///
  /// In tr, this message translates to:
  /// **'Alışkanlık'**
  String get milestoneBadge14;

  /// No description provided for @milestoneBadge21.
  ///
  /// In tr, this message translates to:
  /// **'Ritim'**
  String get milestoneBadge21;

  /// No description provided for @milestoneBadge30.
  ///
  /// In tr, this message translates to:
  /// **'Bir ay'**
  String get milestoneBadge30;

  /// No description provided for @milestoneBadge60.
  ///
  /// In tr, this message translates to:
  /// **'İstikrar'**
  String get milestoneBadge60;

  /// No description provided for @milestoneBadge75.
  ///
  /// In tr, this message translates to:
  /// **'Kararlılık'**
  String get milestoneBadge75;

  /// No description provided for @milestoneBadge100.
  ///
  /// In tr, this message translates to:
  /// **'Yüz gün'**
  String get milestoneBadge100;

  /// No description provided for @milestoneBadge180.
  ///
  /// In tr, this message translates to:
  /// **'Yarım yıl'**
  String get milestoneBadge180;

  /// No description provided for @milestoneBadge365.
  ///
  /// In tr, this message translates to:
  /// **'Bir yıl'**
  String get milestoneBadge365;

  /// No description provided for @milestoneBadge500.
  ///
  /// In tr, this message translates to:
  /// **'Beş yüz'**
  String get milestoneBadge500;

  /// No description provided for @milestoneBadge1000.
  ///
  /// In tr, this message translates to:
  /// **'Bin gün'**
  String get milestoneBadge1000;

  /// No description provided for @milestonesRules.
  ///
  /// In tr, this message translates to:
  /// **'Takma kuralları'**
  String get milestonesRules;

  /// No description provided for @milestonesRuleLead.
  ///
  /// In tr, this message translates to:
  /// **'Ana uykuda en az 4 saat takılı kalırsa 1 geçerli gün sayılır.'**
  String get milestonesRuleLead;

  /// No description provided for @milestonesRule1.
  ///
  /// In tr, this message translates to:
  /// **'Gece nabzı ve HRV; toparlanmayı, biyolojik yaşı ve diğer sağlık yorumlarını besler. Gün arttıkça sonuçlar daha güvenilir olur.'**
  String get milestonesRule1;

  /// No description provided for @milestonesRule2.
  ///
  /// In tr, this message translates to:
  /// **'Düzenli takarsanız sağlık profiliniz netleşir.'**
  String get milestonesRule2;

  /// No description provided for @milestonesRule3.
  ///
  /// In tr, this message translates to:
  /// **'Bir günü kaçırırsanız o gün sayılmaz; biriken günleriniz silinmez.'**
  String get milestonesRule3;

  /// No description provided for @homeBodyEntry.
  ///
  /// In tr, this message translates to:
  /// **'Kilo ve vücut ölçümü ekle'**
  String get homeBodyEntry;

  /// No description provided for @homeDeviceTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik ayrıntıları'**
  String get homeDeviceTooltip;

  /// No description provided for @homePairTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik eşleştir'**
  String get homePairTooltip;

  /// No description provided for @pairIntroNoteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Not'**
  String get pairIntroNoteTitle;

  /// No description provided for @pairIntroNote.
  ///
  /// In tr, this message translates to:
  /// **'Bilekliği şarj aletine takın; şarj olunca uyanır. Sonra “Aramayı başlat”a dokunun.'**
  String get pairIntroNote;

  /// No description provided for @pairSearchingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik aranıyor'**
  String get pairSearchingTitle;

  /// No description provided for @pairFoundCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} cihaz bulundu'**
  String pairFoundCount(int count);

  /// No description provided for @pairScanAgain.
  ///
  /// In tr, this message translates to:
  /// **'Yeniden ara'**
  String get pairScanAgain;

  /// No description provided for @personalPhotoChange.
  ///
  /// In tr, this message translates to:
  /// **'Profil resmini değiştir'**
  String get personalPhotoChange;

  /// No description provided for @personalPhotoGallery.
  ///
  /// In tr, this message translates to:
  /// **'Galeriden seç'**
  String get personalPhotoGallery;

  /// No description provided for @personalPhotoCamera.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf çek'**
  String get personalPhotoCamera;

  /// No description provided for @personalPhotoRemove.
  ///
  /// In tr, this message translates to:
  /// **'Resmi kaldır'**
  String get personalPhotoRemove;

  /// No description provided for @personalPhotoFailed.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf alınamadı.'**
  String get personalPhotoFailed;

  /// No description provided for @personalPhotoNote.
  ///
  /// In tr, this message translates to:
  /// **'Resim yalnızca bu telefonda saklanır.'**
  String get personalPhotoNote;

  /// No description provided for @personalNickname.
  ///
  /// In tr, this message translates to:
  /// **'Takma ad'**
  String get personalNickname;

  /// No description provided for @personalBirthDate.
  ///
  /// In tr, this message translates to:
  /// **'Doğum tarihi'**
  String get personalBirthDate;

  /// No description provided for @personalSex.
  ///
  /// In tr, this message translates to:
  /// **'Cinsiyet'**
  String get personalSex;

  /// No description provided for @personalAdd.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get personalAdd;

  /// No description provided for @personalHeightValue.
  ///
  /// In tr, this message translates to:
  /// **'{cm} cm'**
  String personalHeightValue(int cm);

  /// No description provided for @personalAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesap'**
  String get personalAccount;

  /// No description provided for @personalAccountPortal.
  ///
  /// In tr, this message translates to:
  /// **'Portal · {id}'**
  String personalAccountPortal(String id);

  /// No description provided for @personalAccountLocal.
  ///
  /// In tr, this message translates to:
  /// **'Yalnızca bu telefonda'**
  String get personalAccountLocal;

  /// No description provided for @personalDelete.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı sil'**
  String get personalDelete;

  /// No description provided for @personalDeleteWarning.
  ///
  /// In tr, this message translates to:
  /// **'Silindikten sonra geri alınamaz, lütfen dikkatli olun.'**
  String get personalDeleteWarning;

  /// No description provided for @personalSignOut.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış yap'**
  String get personalSignOut;

  /// No description provided for @personalDeviceSaveFailed.
  ///
  /// In tr, this message translates to:
  /// **'Telefona kaydedildi; bilekliğe yazılamadı.'**
  String get personalDeviceSaveFailed;

  /// No description provided for @signOutTitle.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış yapılsın mı?'**
  String get signOutTitle;

  /// No description provided for @signOutBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu telefonda hesabınızdan çıkılır ve bileklik bağlantısı kesilir. Ölçümleriniz silinmez. Hesabınıza dönmek için ilk açılış ekranında {email} ile giriş yapın.'**
  String signOutBody(String email);

  /// No description provided for @deleteAccountTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınız silinsin mi?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu telefondaki tüm ölçümler, EKG kayıtları, kişisel bilgiler ve ayarlar silinir, bileklik eşleşmesi kaldırılır. Hekim, kurum ve aile paylaşımlarınız biter; portaldaki hesabınız ve verileriniz silinir. Erişim kayıtları yasal yükümlülük nedeniyle tutulur. Bu işlem geri alınamaz.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountType.
  ///
  /// In tr, this message translates to:
  /// **'Onaylamak için {word} yazın'**
  String deleteAccountType(String word);

  /// No description provided for @deleteAccountWord.
  ///
  /// In tr, this message translates to:
  /// **'SİL'**
  String get deleteAccountWord;

  /// No description provided for @deleteAccountButton.
  ///
  /// In tr, this message translates to:
  /// **'Kalıcı olarak sil'**
  String get deleteAccountButton;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In tr, this message translates to:
  /// **'Portala ulaşılamadı; hiçbir şey silinmedi. İnternet bağlantınızı kontrol edip yeniden deneyin.'**
  String get deleteAccountFailed;

  /// No description provided for @emailRow.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get emailRow;

  /// No description provided for @emailTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-postayla kayıt'**
  String get emailTitle;

  /// No description provided for @emailIntro.
  ///
  /// In tr, this message translates to:
  /// **'E-postanızı hesabınıza bağlayın. Telefonunuzu değiştirirseniz bu adrese gelen kodla hesabınıza girersiniz; şifre gerekmez. Adres yalnızca kod göndermek için kullanılır.'**
  String get emailIntro;

  /// No description provided for @emailField.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresi'**
  String get emailField;

  /// No description provided for @emailSend.
  ///
  /// In tr, this message translates to:
  /// **'Kod gönder'**
  String get emailSend;

  /// No description provided for @emailCodeSent.
  ///
  /// In tr, this message translates to:
  /// **'{email} adresine 6 haneli bir kod gönderdik. Kod 15 dakika geçerli.'**
  String emailCodeSent(String email);

  /// No description provided for @emailCodeField.
  ///
  /// In tr, this message translates to:
  /// **'6 haneli kod'**
  String get emailCodeField;

  /// No description provided for @emailVerify.
  ///
  /// In tr, this message translates to:
  /// **'Doğrula'**
  String get emailVerify;

  /// No description provided for @emailResend.
  ///
  /// In tr, this message translates to:
  /// **'Kodu yeniden gönder'**
  String get emailResend;

  /// No description provided for @emailChangeAddress.
  ///
  /// In tr, this message translates to:
  /// **'Adresi değiştir'**
  String get emailChangeAddress;

  /// No description provided for @emailInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir e-posta adresi yazın.'**
  String get emailInvalid;

  /// No description provided for @emailInUse.
  ///
  /// In tr, this message translates to:
  /// **'Bu e-posta başka bir hesaba bağlı.'**
  String get emailInUse;

  /// No description provided for @emailTooSoon.
  ///
  /// In tr, this message translates to:
  /// **'Yeni kod için yarım dakika kadar bekleyin.'**
  String get emailTooSoon;

  /// No description provided for @emailWrongCode.
  ///
  /// In tr, this message translates to:
  /// **'Kod yanlış ya da süresi doldu.'**
  String get emailWrongCode;

  /// No description provided for @emailOffline.
  ///
  /// In tr, this message translates to:
  /// **'Portala ulaşılamadı. İnternet bağlantınızı kontrol edip yeniden deneyin.'**
  String get emailOffline;

  /// No description provided for @emailLinked.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınıza bağlı e-posta'**
  String get emailLinked;

  /// No description provided for @emailVerifiedBadge.
  ///
  /// In tr, this message translates to:
  /// **'Doğrulandı'**
  String get emailVerifiedBadge;

  /// No description provided for @emailLinkedInfo.
  ///
  /// In tr, this message translates to:
  /// **'Yeni bir telefonda ilk açılışta “E-postayla giriş yap”a dokunun ve bu adrese gelen kodu girin.'**
  String get emailLinkedInfo;

  /// No description provided for @emailRemove.
  ///
  /// In tr, this message translates to:
  /// **'E-postayı kaldır'**
  String get emailRemove;

  /// No description provided for @emailRemoveTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-posta kaldırılsın mı?'**
  String get emailRemoveTitle;

  /// No description provided for @emailRemoveBody.
  ///
  /// In tr, this message translates to:
  /// **'Kaldırırsanız başka bir telefondan e-postayla giremezsiniz. Kurtarma kodunuz yine çalışır.'**
  String get emailRemoveBody;

  /// No description provided for @emailDone.
  ///
  /// In tr, this message translates to:
  /// **'E-postanız doğrulandı.'**
  String get emailDone;

  /// No description provided for @emailDemoHint.
  ///
  /// In tr, this message translates to:
  /// **'Demo sürümü: e-posta gönderilmez, kod {code}.'**
  String emailDemoHint(String code);

  /// No description provided for @emailLoginTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-postayla giriş yap'**
  String get emailLoginTitle;

  /// No description provided for @emailLoginIntro.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınıza bağlı e-postayı yazın, giriş kodu gönderelim. Hekim, kurum ve aile bağlantılarınız bu telefona gelir. Ölçümler eski telefondan taşınmaz; bileklikte kalanlar bağlanınca alınır.'**
  String get emailLoginIntro;

  /// No description provided for @emailLoginSent.
  ///
  /// In tr, this message translates to:
  /// **'Bu adres bir hesaba bağlıysa {email} adresine 6 haneli bir kod gönderdik.'**
  String emailLoginSent(String email);

  /// No description provided for @emailLoginButton.
  ///
  /// In tr, this message translates to:
  /// **'Giriş yap'**
  String get emailLoginButton;

  /// No description provided for @emailLoginDone.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınız bu telefona alındı.'**
  String get emailLoginDone;

  /// No description provided for @emailLoginLink.
  ///
  /// In tr, this message translates to:
  /// **'Hesabım var: e-postayla giriş yap'**
  String get emailLoginLink;

  /// No description provided for @signOutNeedsEmailTitle.
  ///
  /// In tr, this message translates to:
  /// **'Önce e-posta bağlayın'**
  String get signOutNeedsEmailTitle;

  /// No description provided for @signOutNeedsEmailBody.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış yaptıktan sonra hesabınıza yalnızca e-postayla dönebilirsiniz. Hesabınıza henüz e-posta bağlı değil.'**
  String get signOutNeedsEmailBody;

  /// No description provided for @signOutLinkEmail.
  ///
  /// In tr, this message translates to:
  /// **'E-posta bağla'**
  String get signOutLinkEmail;

  /// No description provided for @welcomeTagline.
  ///
  /// In tr, this message translates to:
  /// **'Bileklik verileriniz tek yerde, güvende.'**
  String get welcomeTagline;

  /// No description provided for @welcomeStart.
  ///
  /// In tr, this message translates to:
  /// **'Başla'**
  String get welcomeStart;

  /// No description provided for @newAccountTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni hesap açılsın mı?'**
  String get newAccountTitle;

  /// No description provided for @newAccountBody.
  ///
  /// In tr, this message translates to:
  /// **'{email} hesabının bu telefondaki ölçümleri, kişisel bilgileri ve bileklik eşleşmesi silinir. Portaldaki hesap kalır; e-postayla yeniden girebilirsiniz.'**
  String newAccountBody(String email);

  /// No description provided for @newAccountConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Yeni hesap aç'**
  String get newAccountConfirm;

  /// No description provided for @emailLoginOtherAccount.
  ///
  /// In tr, this message translates to:
  /// **'Başka bir hesaba girildi; önceki hesabın bu telefondaki verileri silindi.'**
  String get emailLoginOtherAccount;

  /// No description provided for @setupTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sizi tanıyalım'**
  String get setupTitle;

  /// No description provided for @setupHint.
  ///
  /// In tr, this message translates to:
  /// **'Kalori, nabız bölgeleri ve biyolojik yaş bu bilgilerle size göre hesaplanır. Hepsi isteğe bağlıdır ve yalnızca bu telefonda saklanır.'**
  String get setupHint;

  /// No description provided for @setupChooseDate.
  ///
  /// In tr, this message translates to:
  /// **'Tarih seç'**
  String get setupChooseDate;

  /// No description provided for @setupLaterNote.
  ///
  /// In tr, this message translates to:
  /// **'İstediğiniz zaman Profil > Kişisel bilgiler\'den değiştirebilirsiniz.'**
  String get setupLaterNote;

  /// No description provided for @setupSave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet ve başla'**
  String get setupSave;

  /// No description provided for @setupSkip.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi değil'**
  String get setupSkip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'de', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
