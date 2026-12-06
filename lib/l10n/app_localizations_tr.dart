// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get aboutDescription =>
      'Bileklik, JCV8 EKG bilekliğinizin ölçümlerini telefonunuzda gösterir.';

  @override
  String get aboutLicenses => 'Açık kaynak lisansları';

  @override
  String get aboutMedical =>
      'Bu uygulama tıbbi cihaz değildir; teşhis ve tedavi için hekiminize danışın. Tansiyon değerleri tahminidir.';

  @override
  String get aboutPrivacy =>
      'Ölçümleriniz yalnızca bu telefonda tutulur. Paylaşım geldiğinde kimin neyi göreceğine siz karar vereceksiniz (KVKK).';

  @override
  String aboutVersion(Object version) {
    return 'Sürüm $version';
  }

  @override
  String get accountCodeCopied => 'Kurtarma kodu kopyalandı';

  @override
  String get accountCopy => 'Kopyala';

  @override
  String get accountEraseButton => 'Sil';

  @override
  String get accountEraseConfirmTitle => 'Portaldaki veriler silinsin mi?';

  @override
  String get accountEraseInfo =>
      'Portala yüklenen tüm ölçümleriniz silinir ve tüm paylaşımlarınız biter. Telefondaki veriler kalır. Erişim kayıtları yasal yükümlülük nedeniyle tutulur.';

  @override
  String get accountEraseTitle => 'Portaldaki verilerimi sil';

  @override
  String accountErased(int count) {
    return 'Portaldaki $count ölçüm silindi.';
  }

  @override
  String get accountMenuSubtitle => 'Kurtarma kodu, hesabı geri yükleme';

  @override
  String get accountRecoveryInfo =>
      'Telefonu değiştirirseniz ya da uygulamayı silerseniz hekim ve kurum bağlantılarınızı bu kodla geri alırsınız. Kodu güvenli bir yere yazın, kimseyle paylaşmayın.';

  @override
  String get accountRecoveryTitle => 'Kurtarma kodu';

  @override
  String get accountRenew => 'Yeni kod oluştur';

  @override
  String get accountRenewConfirmBody => 'Eski kod artık çalışmaz.';

  @override
  String get accountRenewConfirmTitle => 'Yeni kod oluşturulsun mu?';

  @override
  String get accountRestoreButton => 'Geri yükle';

  @override
  String get accountRestoreConfirm => 'Hesap geri yüklensin mi?';

  @override
  String get accountRestoreField => 'Kurtarma kodu';

  @override
  String get accountRestoreInfo =>
      'Eski telefonunuzdaki kurtarma kodunu girin. Bu telefondaki portal hesabının yerine eski hesabınız gelir.';

  @override
  String get accountRestoreInvalid =>
      'Kod geçersiz ya da daha önce kullanılmış.';

  @override
  String get accountRestoreTitle => 'Hesabımı geri yükle';

  @override
  String get accountRestored => 'Hesabınız geri yüklendi.';

  @override
  String get accountTitle => 'Portal hesabı';

  @override
  String get achFirstEcg => 'İlk EKG';

  @override
  String get achFirstEcgText => 'İlk EKG kaydınızı aldınız.';

  @override
  String get achFirstSync => 'İlk adım';

  @override
  String get achFirstSyncText => 'Bileklikten ilk ölçümler geldi.';

  @override
  String get achGoalStreak7 => 'Bir hafta durmadan';

  @override
  String get achGoalStreak7Text => '7 gün art arda adım hedefi.';

  @override
  String get achMarathonWeek => 'Maraton haftası';

  @override
  String get achMarathonWeekText => 'Bir haftada 42,2 km.';

  @override
  String get achSleepStreak7 => 'Düzenli uyku';

  @override
  String get achSleepStreak7Text => '7 gece art arda en az 7 saat uyku.';

  @override
  String get achSteps10k => '10.000 adım';

  @override
  String get achSteps10kText => 'Bir günde 10.000 adım.';

  @override
  String get achSteps20k => '20.000 adım';

  @override
  String get achSteps20kText => 'Bir günde 20.000 adım.';

  @override
  String get achWear30 => 'Sadık bileklik';

  @override
  String get achWear30Text => '30 farklı günde bilekliği taktınız.';

  @override
  String get achWorkouts10 => '10 egzersiz';

  @override
  String get achWorkouts10Text => 'Toplam 10 egzersiz kaydı.';

  @override
  String achievementEarned(Object date) {
    return '$date tarihinde kazanıldı';
  }

  @override
  String get achievementProgress => 'İlerleme';

  @override
  String get achievementsTitle => 'Rozetler';

  @override
  String get actionCancel => 'Vazgeç';

  @override
  String get actionClose => 'Kapat';

  @override
  String get allDayHeartRateFailed =>
      'Ayar bilekliğe yazılamadı. Tekrar deneyin.';

  @override
  String get allDayHeartRateSubtitle =>
      'Kapalıyken bileklik gün boyu nabız kaydetmez.';

  @override
  String get allDayHeartRateTitle => 'Tüm gün nabız takibi';

  @override
  String get appTitle => 'Bileklik';

  @override
  String get autoMeasureAllDay => 'Tüm gün';

  @override
  String get autoMeasureConnect => 'Bağlan';

  @override
  String get autoMeasureDays => 'Günler';

  @override
  String get autoMeasureEnd => 'Bitiş';

  @override
  String get autoMeasureEveryDay => 'Her gün';

  @override
  String autoMeasureEveryHours(int hours) {
    return '$hours saatte bir';
  }

  @override
  String autoMeasureEveryMinutes(int minutes) {
    return '$minutes dakikada bir';
  }

  @override
  String get autoMeasureHours => 'Ölçüm saatleri';

  @override
  String get autoMeasureInterval => 'Ölçüm aralığı';

  @override
  String get autoMeasureIntro =>
      'Bileklik seçtiğiniz saatlerde kendiliğinden ölçer. Her ölçüm 1 dakika sürer; aralık kısaldıkça pil daha çabuk biter.';

  @override
  String get autoMeasureLoadFailed => 'Bileklik ayarları okunamadı.';

  @override
  String autoMeasureNextDay(String time) {
    return '$time (ertesi gün)';
  }

  @override
  String get autoMeasureNoDays => 'En az bir gün seçili kalmalı.';

  @override
  String get autoMeasureNotConnected =>
      'Ayarları görmek ve değiştirmek için bilekliği bağlayın.';

  @override
  String get autoMeasureOff => 'Kapalı';

  @override
  String get autoMeasureRetry => 'Tekrar dene';

  @override
  String get autoMeasureSameTime => 'Başlangıç ve bitiş aynı olamaz.';

  @override
  String get autoMeasureSaveFailed =>
      'Ayar bilekliğe yazılamadı. Tekrar deneyin.';

  @override
  String get autoMeasureSleepNote =>
      'Uykudayken bileklik nabzı 5 dakikada bir ölçer.';

  @override
  String get autoMeasureStart => 'Başlangıç';

  @override
  String get autoMeasureTitle => 'Otomatik ölçüm';

  @override
  String autoMeasureTurnOn(String name) {
    return '$name otomatik ölçümü';
  }

  @override
  String get bandAnxious => 'Kaygılı';

  @override
  String get bandCalm => 'Sakin';

  @override
  String get bandGood => 'İyi';

  @override
  String get bandGreat => 'Harika';

  @override
  String get bandLow => 'Düşük';

  @override
  String get bandMild => 'Hafif';

  @override
  String get bandNormal => 'Normal';

  @override
  String get bandTense => 'Gergin';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiObese => 'Obez';

  @override
  String get bmiOver => 'Fazla kilolu';

  @override
  String get bmiUnder => 'Zayıf';

  @override
  String get bodyAdd => 'Ölçüm ekle';

  @override
  String get bodyBmiNeedsHeight => 'VKİ için boyunuzu girin.';

  @override
  String get bodyBmiNote =>
      'VKİ yetişkinler için genel bir göstergedir; kas oranı yüksek kişilerde, gebelikte ve çocuklarda yanıltıcı olabilir.';

  @override
  String bodyChange(String change) {
    return 'Önceki ölçüme göre $change';
  }

  @override
  String get bodyChartEmpty => 'Bu dönemde ölçüm yok.';

  @override
  String get bodyDate => 'Tarih';

  @override
  String get bodyDelete => 'Sil';

  @override
  String bodyDeleteBody(String date) {
    return '$date tarihli ölçüm bu telefondan silinir.';
  }

  @override
  String get bodyDeleteTitle => 'Ölçüm silinsin mi?';

  @override
  String get bodyEmpty =>
      'Tartıldığınızda kilonuzu buraya girin; değişimi grafikte izleyin.';

  @override
  String get bodyHeight => 'Boy';

  @override
  String get bodyHistory => 'Geçmiş';

  @override
  String get bodyMuscleTooHigh => 'Kas kütlesi kilodan büyük olamaz';

  @override
  String get bodyNoChange => 'Önceki ölçümle aynı';

  @override
  String get bodyNote =>
      'Ölçümler yalnızca bu telefonda saklanır. Bileklik bağlıysa kilonuz kalori hesabı için bilekliğe de yazılır.';

  @override
  String bodyOptional(String name) {
    return '$name (isteğe bağlı)';
  }

  @override
  String get bodyRange3Months => '3 ay';

  @override
  String bodyRangeError(String min, String max) {
    return '$min ile $max arasında olmalı';
  }

  @override
  String get bodyRangeMonth => '1 ay';

  @override
  String get bodyRangeYear => '1 yıl';

  @override
  String get bodySave => 'Kaydet';

  @override
  String get bodySheetTitle => 'Yeni ölçüm';

  @override
  String get bodyTitle => 'Kilo ve vücut';

  @override
  String get bodyToday => 'Bugün';

  @override
  String get clock12 => '12 saat (ÖÖ/ÖS)';

  @override
  String get clock24 => '24 saat';

  @override
  String get clockSystem => 'Dile göre';

  @override
  String get clockTitle => 'Saat biçimi';

  @override
  String get comingSoon => 'Yakında';

  @override
  String get communityAccept => 'Katıl';

  @override
  String get communityAlertsBody =>
      'Paylaştığınız nabız, SpO2, tansiyon ya da vücut ısısında uzun süren bir düşüş veya yükselme olursa grup üyeleri uygulamada uyarı görür. Uyarı tanı değildir.';

  @override
  String get communityAlertsNeedScope =>
      'Önce nabız, SpO2, tansiyon ya da vücut ısısını paylaşın.';

  @override
  String get communityAlertsTitle => 'Acil durumda grubu uyar';

  @override
  String get communityAnswered => 'Yanıtlandı';

  @override
  String get communityCodeCopied => 'Kod kopyalandı';

  @override
  String get communityCodeInvalid => 'Bu kodla bir grup bulunamadı.';

  @override
  String get communityCodeLabel => 'Grup kodu';

  @override
  String communityConsentSince(Object date) {
    return 'İzin tarihi: $date';
  }

  @override
  String get communityCopyCode => 'Kodu kopyala';

  @override
  String get communityDisplayName => 'Görünen adınız';

  @override
  String get communityDisplayNameEmpty => 'Henüz yazılmadı';

  @override
  String get communityDisplayNameHint => 'Örn. Ayşe';

  @override
  String get communityDisplayNameLabel => 'Adınız';

  @override
  String get communityDisplayNameNote =>
      'Yalnızca gruplarınızdaki kişiler görür. İstediğiniz zaman değiştirebilirsiniz.';

  @override
  String get communityOffline =>
      'Sunucuya ulaşılamadı. Gruplar ve davetler internet bağlantısı gelince güncellenir.';

  @override
  String get communityShareCode => 'Paylaş';

  @override
  String communityShareCodeText(Object code) {
    return 'Bileklik sağlık grubuma katıl: uygulamada Profil > Sağlık topluluğu > Kodla katıl bölümüne $code kodunu gir.';
  }

  @override
  String get communityCreate => 'Oluştur';

  @override
  String get communityCreateGroup => 'Yeni grup oluştur';

  @override
  String get communityDecline => 'Reddet';

  @override
  String get communityDelete => 'Grubu sil';

  @override
  String communityDeleteConfirm(Object group) {
    return '\"$group\" silinir ve gruptaki tüm paylaşımlar sona erer.';
  }

  @override
  String get communityGroupName => 'Grup adı';

  @override
  String get communityGroupNameHint => 'Örn. Ailem';

  @override
  String get communityInvite => 'Üye davet et';

  @override
  String communityInviteCodeBody(Object name) {
    return 'Bu kodu $name ile paylaşın. Uygulamada Sağlık topluluğu > Kodla katıl ile gruba katılabilir.';
  }

  @override
  String get communityInviteCodeTitle => 'Davet kodu';

  @override
  String get communityInviteName => 'Davet edilecek kişinin adı';

  @override
  String get communityInviteSend => 'Davet et';

  @override
  String get communityJoinWithCode => 'Kodla katıl';

  @override
  String get communityJoinedEmpty =>
      'Bir davetle ya da grup koduyla katılabilirsiniz.';

  @override
  String get communityJoinedGroups => 'Katıldığım gruplar';

  @override
  String communityJoinedMessage(Object group) {
    return '\"$group\" grubuna katıldınız.';
  }

  @override
  String get communityLeave => 'Gruptan ayrıl';

  @override
  String communityLeaveConfirm(Object group) {
    return '\"$group\" grubundan ayrılınca paylaştığınız veriler üyelere artık görünmez.';
  }

  @override
  String communityMemberCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üye',
      one: '1 üye',
    );
    return '$_temp0';
  }

  @override
  String get communityMembers => 'Üyeler';

  @override
  String get communityMessages => 'Mesajlar';

  @override
  String get communityMessagesEmpty => 'Henüz mesaj yok.';

  @override
  String communityMsgInvite(Object name, Object group) {
    return '$name sizi \"$group\" grubuna davet etti.';
  }

  @override
  String communityMsgJoined(Object name, Object group) {
    return '$name, \"$group\" grubuna katıldı.';
  }

  @override
  String get communityMyGroups => 'Gruplarım';

  @override
  String get communityMyGroupsEmpty =>
      'Henüz bir grubunuz yok. Bir grup oluşturup ailenizi davet edin.';

  @override
  String get communityMyShareNote =>
      'Yalnızca bu grubun üyeleri görür. Siz açmadıkça hiçbir veri paylaşılmaz.';

  @override
  String get communityMyShareTitle => 'Bu grupla paylaştıklarınız';

  @override
  String get communityOwner => 'Grup sahibi';

  @override
  String communityOwnerName(Object name) {
    return 'Grup sahibi: $name';
  }

  @override
  String get communityPending => 'Davet bekleniyor';

  @override
  String get communityPrivacyNote =>
      'Sağlık verileriniz yalnızca seçtiğiniz gruplarla ve seçtiğiniz türlerde paylaşılır. İzninizi istediğiniz an geri alabilirsiniz.';

  @override
  String get communityRemoveMember => 'Gruptan çıkar';

  @override
  String communityShares(Object types) {
    return 'Paylaşıyor: $types';
  }

  @override
  String get communitySharesNothing => 'Henüz bir şey paylaşmıyor';

  @override
  String get communityUnnamedMember => 'Bir üye';

  @override
  String get communityYou => 'Siz';

  @override
  String get connActive => 'Bağlantılarım';

  @override
  String connAgree(Object name) {
    return 'Bu bilgileri okudum. Seçtiğim verilerin yukarıdaki amaçla $name ile paylaşılmasına açıkça rıza veriyorum.';
  }

  @override
  String get connCodeInvalid =>
      'Bu kod geçersiz, kullanılmış ya da süresi dolmuş. Hekiminizden yeni kod isteyin.';

  @override
  String get connTooManyTries =>
      'Çok fazla hatalı kod denendi. Bir dakika bekleyip yeniden deneyin.';

  @override
  String get connDemoServer =>
      'Bu uygulama sürümü portala bağlı değil (demo). Hekim portalının verdiği kodlar burada çalışmaz; yalnızca örnek kod DRK482 çalışır.';

  @override
  String get connDemoCode =>
      'Demo sürümü: bu kod tanınmıyor. Hekim portalının kodu için portala bağlı uygulama sürümü gerekir.';

  @override
  String connServer(String server) {
    return 'Sunucu: $server';
  }

  @override
  String connServerRestarted(int minutes) {
    return 'Kod bulunamadı. Test sunucusu $minutes dakika önce yeniden başladı; kod bundan önce üretildiyse silinmiştir. Portalda yeni kod üretin.';
  }

  @override
  String get connUploadTitle => 'Portala gönderim';

  @override
  String get connUploadNever =>
      'Henüz gönderilmedi. Telefonda paylaşılacak ölçüm yoksa gönderilecek bir şey de olmaz; bileklik bağlanıp veri çekince kendiliğinden gider.';

  @override
  String connUploadDone(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ölçüm',
      one: '1 ölçüm',
      zero: 'yeni ölçüm yok',
    );
    return 'Son gönderim $time: $_temp0';
  }

  @override
  String get connUploadFailed =>
      'Son gönderim yapılamadı. İnternet bağlantınızı kontrol edip yeniden deneyin.';

  @override
  String get connUploadBusy => 'Gönderiliyor…';

  @override
  String get connUploadNow => 'Şimdi gönder';

  @override
  String get connConfirm => 'Onayla ve bağlan';

  @override
  String connConnected(Object name) {
    return '$name ile bağlantı kuruldu.';
  }

  @override
  String get connConsentTitle => 'Açık rıza';

  @override
  String get connDisconnect => 'Bağlantıyı kaldır';

  @override
  String connDisconnectConfirm(Object name) {
    return '$name artık yeni verilerinizi göremez. Daha önce paylaşılanların silinmesini kurumdan isteyebilirsiniz.';
  }

  @override
  String get connDuration => 'Süre';

  @override
  String connDurationText(Object date, Object days) {
    return '$date tarihine kadar ($days gün). Süre bitince paylaşım kendiliğinden durur; daha önce de kaldırabilirsiniz.';
  }

  @override
  String get connEmpty => 'Henüz bir bağlantınız yok.';

  @override
  String get connEnterCode => 'Davet kodu gir';

  @override
  String get connIntro =>
      'Hekiminiz ya da katıldığınız bir araştırma size davet kodu verir. Kodu girince kimin, hangi verileri, ne kadar süre istediğini görür ve siz karar verirsiniz.';

  @override
  String get connKindClinician => 'Hekim';

  @override
  String get connKindResearch => 'Araştırma kurumu';

  @override
  String get connPurpose => 'Amaç';

  @override
  String get connQrInvalid => 'Bu QR kodu bir davet kodu içermiyor.';

  @override
  String get connRequested => 'İstenen veriler';

  @override
  String get connRequestedNote =>
      'Paylaşmak istediklerinizi seçin. Seçmedikleriniz paylaşılmaz.';

  @override
  String get connRights =>
      'Verileriniz KVKK kapsamında işlenir. Verilerinize erişme, düzeltilmesini ya da silinmesini isteme hakkınız vardır.';

  @override
  String get connScan => 'QR kodu tara';

  @override
  String get connScanHint =>
      'Hekiminizin ya da araştırma kurumunun verdiği QR kodunu çerçevenin içine getirin.';

  @override
  String get connSelectAll => 'Tümünü seç';

  @override
  String get connServerError =>
      'Sunucuya ulaşılamadı. İnternet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get connShared => 'Paylaşılan veriler';

  @override
  String connSharedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veri türü',
      one: '1 veri türü',
    );
    return '$_temp0';
  }

  @override
  String connSince(Object date) {
    return 'Başlangıç: $date';
  }

  @override
  String connUntil(Object date) {
    return 'Bitiş: $date';
  }

  @override
  String get continueButton => 'Devam';

  @override
  String get deviceAddress => 'Adres';

  @override
  String get deviceBattery => 'Pil';

  @override
  String deviceBatteryValue(Object value) {
    return '%$value';
  }

  @override
  String get deviceConnected => 'Bağlı';

  @override
  String get deviceDisconnect => 'Bağlantıyı kes';

  @override
  String get deviceDisconnected => 'Bağlı değil';

  @override
  String get deviceFirmware => 'Yazılım sürümü';

  @override
  String get deviceLastSync => 'Son eşitleme';

  @override
  String get devicePairNew => 'Başka bileklik eşleştir';

  @override
  String get deviceSectionSettings => 'Bileklik ayarları';

  @override
  String get deviceStatus => 'Durum';

  @override
  String durationHours(Object h) {
    return '$h sa';
  }

  @override
  String durationHoursMinutes(Object h, Object m) {
    return '$h sa $m dk';
  }

  @override
  String durationMinutes(Object m) {
    return '$m dk';
  }

  @override
  String ecgAverageBpm(Object bpm) {
    return '$bpm bpm ortalama';
  }

  @override
  String get ecgAverageHeartRate => 'Ortalama nabız';

  @override
  String get ecgBeats => 'Atım sayısı';

  @override
  String get ecgBpm => 'bpm';

  @override
  String get ecgCancel => 'Ölçümü iptal et';

  @override
  String get ecgConnectFirst => 'Önce Ana Sayfa\'dan bilekliği bağlayın.';

  @override
  String ecgDetailTitle(Object date, Object time) {
    return 'EKG · $date $time';
  }

  @override
  String get ecgDisclaimer =>
      'Bu ölçüm tıbbi tanı yerine geçmez. Göğüs ağrısı, nefes darlığı ya da bayılma hissi varsa hemen 112\'yi arayın.';

  @override
  String get ecgHowToSteps =>
      '1. Bilekliği bileğinize sıkıca takın.\n2. Oturun, kolunuzu masaya koyun.\n3. Diğer elinizin parmağını bilekliğin üstündeki elektroda hafifçe dokundurun.\n4. 30 saniye boyunca hareket etmeyin ve konuşmayın.';

  @override
  String get ecgHowToTitle => 'Nasıl ölçülür';

  @override
  String get ecgKeepStill =>
      'Parmağınızı elektrottan kaldırmayın ve hareket etmeyin.';

  @override
  String get ecgMeasuringTitle => 'EKG ölçülüyor';

  @override
  String get ecgMs => 'ms';

  @override
  String get ecgNoHeartRate => 'Nabız hesaplanamadı';

  @override
  String get ecgNoRecords => 'Henüz EKG kaydı yok.';

  @override
  String get ecgRange => 'Aralık';

  @override
  String ecgRangeValue(Object min, Object max) {
    return '$min-$max';
  }

  @override
  String ecgRecordHeader(Object seconds, Object perRow) {
    return 'Kayıt ($seconds sn, satır başına $perRow sn)';
  }

  @override
  String ecgRecordSubtitle(Object when, Object seconds) {
    return '$when · $seconds sn';
  }

  @override
  String get ecgRecordsTitle => 'Kayıtlar';

  @override
  String get ecgSdnn => 'Değişkenlik (SDNN)';

  @override
  String ecgSecondsLeft(Object seconds) {
    return '$seconds sn';
  }

  @override
  String get ecgStartButton => '30 saniyelik ölçüm başlat';

  @override
  String get ecgTitle => 'EKG';

  @override
  String energyDayTitle(Object date) {
    return '$date enerjisi';
  }

  @override
  String get energyDrain => 'Gün içi harcama';

  @override
  String get energyEmpty =>
      'Enerji için gece uykusu ya da HRV ölçümü gerekiyor.';

  @override
  String get energyHigh => 'Enerjiniz yüksek';

  @override
  String get energyLow => 'Enerjiniz düşük; dinlenmeye zaman ayırın';

  @override
  String get energyMedium => 'Enerjiniz orta düzeyde';

  @override
  String get energyNote =>
      'Gece uykusunun süresi ve derinliği ile HRV\'nin son iki haftaya göre durumu enerjiyi doldurur; adım ve stres gün içinde azaltır. Uygulamanın kendi tahminidir, tıbbi bir ölçüm değildir.';

  @override
  String get energyRecovery => 'Toparlanma';

  @override
  String energySemantics(Object score, Object level) {
    return 'Enerji $score/100, $level';
  }

  @override
  String get energySleep => 'Uyku';

  @override
  String get energyTitle => 'Enerji';

  @override
  String get exerciseConnectFirst => 'Önce Ana Sayfa\'dan bilekliği bağlayın.';

  @override
  String get exerciseConnectHint =>
      'Geçmiş egzersizleri görmek için bilekliği bağlayın.';

  @override
  String exerciseCount(int count) {
    return '$count egzersiz';
  }

  @override
  String get exerciseEmpty => 'Henüz egzersiz kaydı yok.';

  @override
  String exerciseInProgress(Object sport) {
    return '$sport sürüyor';
  }

  @override
  String get exerciseLast30Days => 'Son 30 gün';

  @override
  String exercisePausedAt(Object time) {
    return 'Duraklatıldı · $time';
  }

  @override
  String get exerciseStart => 'Egzersiz başlat';

  @override
  String get exerciseThisWeek => 'Bu hafta';

  @override
  String get exportEmpty => 'Bu dönemde dışa aktarılacak kayıt yok.';

  @override
  String get exportFailed => 'Dosya hazırlanamadı. Tekrar deneyin.';

  @override
  String get exportIncludeEcg => 'EKG kayıtlarını ekle';

  @override
  String get exportIncludeEcgNote => 'Ham EKG verisi dosyayı büyütür.';

  @override
  String get exportIntro =>
      'Ölçümleriniz sağlık sistemlerinin ortak biçimi olan FHIR R4 dosyası olarak hazırlanır. Dosyayı hekiminize gönderebilir ya da bu biçimi okuyan bir uygulamada açabilirsiniz.';

  @override
  String get exportPeriod => 'Dönem';

  @override
  String get exportPrivacy =>
      'Dosya sağlık verisi içerir. Yalnızca güvendiğiniz kişi ve kurumlarla paylaşın. Dosyada adınız yok; yalnızca bu telefona özel bir takma kimlik var.';

  @override
  String exportRecordCount(int count) {
    return '$count kayıt';
  }

  @override
  String get exportShare => 'Dosyayı paylaş';

  @override
  String get exportTitle => 'Verilerimi dışa aktar';

  @override
  String familyAlertBloodPressure(
    String name,
    String systolic,
    String diastolic,
  ) {
    return '$name: tansiyon çok yüksek ($systolic/$diastolic, tahmini)';
  }

  @override
  String familyAlertFever(String name, String value) {
    return '$name: ateş ($value)';
  }

  @override
  String familyAlertHeartRateHigh(String name, String value) {
    return '$name: nabız yüksek (en yüksek $value bpm)';
  }

  @override
  String familyAlertHeartRateLow(String name, String value) {
    return '$name: nabız düşük (en düşük $value bpm)';
  }

  @override
  String get familyAlertNote =>
      'Otomatik uyarıdır, tanı değildir. Kişiye ulaşamıyorsanız ve durum acilse 112\'yi arayın.';

  @override
  String familyAlertSpo2Low(String name, String value) {
    return '$name: SpO2 düşük (en düşük %$value)';
  }

  @override
  String familyAlertTime(String start, String end) {
    return '$start – $end';
  }

  @override
  String get familyAlertTitle => 'Aile uyarısı';

  @override
  String feedbackDetailsValue(String version, String platform) {
    return 'Sürüm $version · $platform';
  }

  @override
  String get feedbackIncludeDetails => 'Sürüm ve cihaz bilgisini ekle';

  @override
  String get feedbackIntro =>
      'Bir hata mı buldunuz, bir öneriniz mi var? Yazın, ekibe iletelim.';

  @override
  String get feedbackMessageHint => 'Ne oldu, ne bekliyordunuz?';

  @override
  String get feedbackMessageLabel => 'Mesajınız';

  @override
  String get feedbackPrivacy =>
      'Adınız, kimliğiniz ve sağlık verileriniz gönderilmez. Kişisel bilgi yazmayın.';

  @override
  String get feedbackSend => 'Gönder';

  @override
  String get feedbackThanks => 'Teşekkürler, geri bildiriminiz alındı.';

  @override
  String get feedbackTopicBug => 'Hata';

  @override
  String get feedbackTopicIdea => 'Öneri';

  @override
  String get feedbackTopicOther => 'Diğer';

  @override
  String get healthBloodPressure => 'Tansiyon';

  @override
  String healthBloodPressureSubtitle(Object details) {
    return 'Tahmini · $details';
  }

  @override
  String get healthConnectHint =>
      'Verileri görmek için Ana Sayfa\'dan bilekliği bağlayın.';

  @override
  String get healthEcg => 'EKG';

  @override
  String healthEcgLast(Object time) {
    return 'Son ölçüm · $time';
  }

  @override
  String get healthEcgPrompt => '30 saniyelik ölçüm yapın';

  @override
  String healthLastSync(Object time) {
    return 'Son güncelleme $time';
  }

  @override
  String get healthNoMeasurement => 'Ölçüm yok';

  @override
  String get healthNoRecord => 'Kayıt yok';

  @override
  String get healthSleep => 'Uyku';

  @override
  String healthSleepLastNight(Object start, Object end) {
    return 'Dün gece · $start - $end';
  }

  @override
  String healthStepsToday(Object goal) {
    return 'Bugün · hedef $goal';
  }

  @override
  String get healthSyncTooltip => 'Bileklikten güncelle';

  @override
  String get healthSyncing => 'Bileklikten veriler alınıyor…';

  @override
  String healthWeightBmi(String bmi, String when) {
    return 'VKİ $bmi · $when';
  }

  @override
  String get healthWeightPrompt => 'Kilonuzu girin';

  @override
  String homeActiveGoal(Object minutes) {
    return 'Hedef $minutes dk';
  }

  @override
  String get homeActiveTime => 'Aktif süre';

  @override
  String get homeAverageStress => 'Ortalama stres';

  @override
  String homeAverageStressBand(Object band) {
    return 'Ortalama stres · $band';
  }

  @override
  String homeAverageValue(Object value) {
    return 'Ort. $value';
  }

  @override
  String get homeBalance => 'Denge';

  @override
  String get homeBloodOxygen => 'Kan oksijeni';

  @override
  String homeBpm(Object value) {
    return '$value bpm';
  }

  @override
  String get homeCalories => 'Kalori';

  @override
  String homeChartNoData(Object title) {
    return '$title: ölçüm yok';
  }

  @override
  String homeChartSemantics(Object title, Object min, Object max, Object unit) {
    return '$title: en düşük $min, en yüksek $max $unit';
  }

  @override
  String get homeConnectTooltip => 'Bilekliğe bağlan';

  @override
  String get homeConnected => 'Bağlı';

  @override
  String homeConnectedBattery(Object percent) {
    return 'Bağlı · %$percent';
  }

  @override
  String get homeConnecting => 'Bağlanıyor…';

  @override
  String get homeDaySummary => 'Günün özeti';

  @override
  String homeDeepSleep(Object duration) {
    return 'Derin uyku $duration';
  }

  @override
  String get homeDisconnectTooltip => 'Bağlantıyı kes';

  @override
  String get homeEcg => 'EKG';

  @override
  String homeEcgSubtitle(Object bpm, Object seconds) {
    return '$bpm bpm · $seconds sn';
  }

  @override
  String homeEcgSubtitleNoHr(Object seconds) {
    return '$seconds sn';
  }

  @override
  String get homeGoodAfternoon => 'İyi günler';

  @override
  String get homeGoodEvening => 'İyi akşamlar';

  @override
  String get homeGoodMorning => 'Günaydın';

  @override
  String get homeHeartRateHint =>
      'Kalp atış hızınızı görmek için bilekliği gün boyu takın.';

  @override
  String get homeHeartRateLabel => 'Kalp atış hızı';

  @override
  String get homeHeroEmpty => 'Nabzınızı görmek için bilekliği bağlayın.';

  @override
  String homeHeroSemantics(Object value) {
    return 'Nabız $value bpm';
  }

  @override
  String get homeHourlyStressSemantics => 'Saatlik stres sütunları';

  @override
  String get homeHrvLabel => 'Kalp atış hızı değişkenliği';

  @override
  String get homeKcal => 'kcal';

  @override
  String homeKm(Object value) {
    return '$value km';
  }

  @override
  String homeLastMeasured(Object time) {
    return 'Son ölçüm $time';
  }

  @override
  String get homeListSeparator => ', ';

  @override
  String get homeLive => 'Canlı';

  @override
  String get homeMeasureNow => 'Şimdi ölç';

  @override
  String homeMs(Object value) {
    return '$value ms';
  }

  @override
  String get homeNextDay => 'Sonraki gün';

  @override
  String get homeNoRecord => 'Kayıt yok';

  @override
  String get homeNoSleepLastNight => 'Dün gece uyku ölçülmedi';

  @override
  String get homeNoSleepPastHint =>
      'Bilekliğin takılı olduğu günlerin özeti burada görünür.';

  @override
  String get homeNoSleepStages => 'Uyku evresi yok';

  @override
  String get homeNoSleepThisDay => 'Bu gün için uyku kaydı yok';

  @override
  String get homeNoSleepTonightHint =>
      'Bilekliği bu gece takın; sabah uyku ve toparlanma özetiniz burada olacak.';

  @override
  String get homeNotConnected => 'Bağlı değil';

  @override
  String homePercent(Object value) {
    return '%$value';
  }

  @override
  String get homePickDay => 'Gün seçin';

  @override
  String get homePrevDay => 'Önceki gün';

  @override
  String get homeQuickActions => 'Hızlı işlemler';

  @override
  String get homeQuickHeartRate => 'Nabız ölç';

  @override
  String get homeQuickSync => 'Senkronize';

  @override
  String homeRange(Object min, Object max) {
    return '$min-$max';
  }

  @override
  String get homeRecovery => 'Toparlanma';

  @override
  String homeRestingHr(Object value) {
    return 'Dinlenik nabız $value bpm';
  }

  @override
  String get homeSleep => 'Uyku';

  @override
  String homeSleepStageItem(Object stage, Object duration) {
    return '$stage $duration';
  }

  @override
  String homeSleepStagesSemantics(Object stages) {
    return 'Uyku evreleri: $stages';
  }

  @override
  String homeSleptHrvBandSummary(Object duration, Object hrv, Object band) {
    return '$duration uyudunuz, gece HRV ortalamanız $hrv ms ($band).';
  }

  @override
  String homeSleptHrvSummary(Object duration, Object hrv) {
    return '$duration uyudunuz, gece HRV ortalamanız $hrv ms.';
  }

  @override
  String homeSleptSummary(Object duration) {
    return '$duration uyudunuz.';
  }

  @override
  String get homeSpo2Hint =>
      'Kan oksijeninizi görmek için bilekliği gün boyu takın.';

  @override
  String get homeStartWorkout => 'Egzersize başla';

  @override
  String homeStepGoal(Object goal) {
    return 'Hedef $goal adım';
  }

  @override
  String homeStepGoalProgress(Object percent, Object goal) {
    return '%$percent · hedef $goal';
  }

  @override
  String homeStepGoalSemantics(Object steps, Object goal, Object percent) {
    return 'Adım hedefi: $steps / $goal, yüzde $percent';
  }

  @override
  String get homeSteps => 'Adım';

  @override
  String get homeStressHint =>
      'Stres ve HRV, bileklik takılıyken gün içinde ölçülür.';

  @override
  String get homeStressLevel => 'Stres düzeyi';

  @override
  String get homeStressLoad => 'Stres yükü';

  @override
  String get homeSyncing => 'Senkronize ediliyor…';

  @override
  String get homeTimeline => 'Zaman çizelgesi';

  @override
  String get homeTimelineEmpty =>
      'Egzersiz, EKG ve uyku kayıtlarınız burada saat sırasıyla görünür.';

  @override
  String get homeTimelineSubtitle => 'Günün kayıtları';

  @override
  String get homeToday => 'Bugün';

  @override
  String homeWeekdayDate(Object weekday, Object date) {
    return '$weekday, $date';
  }

  @override
  String get homeWokeUp => 'Uyandınız';

  @override
  String homeWokeUpSubtitle(Object duration, Object time) {
    return '$duration uyku · $time yatış';
  }

  @override
  String homeWorkoutSubtitle(Object duration, Object kcal) {
    return '$duration · $kcal kcal';
  }

  @override
  String get homeYesterday => 'Dün';

  @override
  String get hpActivity => 'Adım, mesafe ve kalori';

  @override
  String get hpAuto =>
      'Bileklik eşitlendikçe yeni veriler kendiliğinden aktarılır.';

  @override
  String get hpBody => 'Kilo, yağ oranı ve VKİ';

  @override
  String get hpChooseTypes => 'Aktarılacak veriler';

  @override
  String hpConnect(Object platform) {
    return '$platform ile bağlan';
  }

  @override
  String get hpConnected => 'Bağlı';

  @override
  String hpDenied(Object platform) {
    return 'İzin verilmedi. $platform ayarlarından izin verebilirsiniz.';
  }

  @override
  String get hpDisconnect => 'Aktarımı durdur';

  @override
  String hpDisconnectNote(Object platform) {
    return 'Daha önce yazılan veriler $platform içinde kalır; silmek için $platform ayarlarını kullanın.';
  }

  @override
  String get hpExportNow => 'Şimdi aktar';

  @override
  String hpExported(Object records) {
    return '$records aktarıldı';
  }

  @override
  String get hpHrv => 'Kalp atış hızı değişkenliği (HRV)';

  @override
  String hpIntro(Object platform) {
    return 'Bileklik verileriniz $platform uygulamasına yazılır; telefonunuzdaki diğer sağlık uygulamaları da görebilir. Hangi türlerin aktarılacağını siz seçersiniz.';
  }

  @override
  String hpLastExport(Object time, Object records) {
    return 'Son aktarım: $time · $records';
  }

  @override
  String get hpNever => 'Henüz aktarılmadı';

  @override
  String get hpNotExported =>
      'Tansiyon tahmini olduğu için aktarılmaz. EKG kayıtlarını sağlık platformları dışarıdan kabul etmez.';

  @override
  String get hpNothingNew => 'Aktarılacak yeni kayıt yok';

  @override
  String hpPermissionNote(Object platform) {
    return 'Devam edince $platform izin penceresi açılır; orada da tek tek seçebilirsiniz.';
  }

  @override
  String hpRecords(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt',
      zero: 'kayıt yok',
    );
    return '$_temp0';
  }

  @override
  String get hpTitle => 'Sağlık uygulaması';

  @override
  String hpFailed(Object platform) {
    return '$platform aktarımı tamamlanamadı. Kalan kayıtlar bir sonraki aktarımda yeniden denenecek.';
  }

  @override
  String hpUnavailable(Object platform) {
    return '$platform bu telefonda yok. Google Play\'den yükleyebilirsiniz.';
  }

  @override
  String get hpWorkouts => 'Egzersizler';

  @override
  String get hrvBeats => 'Atım';

  @override
  String get hrvDetailEmpty =>
      'Son bir haftada gece atım aralığı ölçümü yok. Bilekliği uyurken takın.';

  @override
  String hrvDetailNight(Object date) {
    return '$date sabahına kadarki gece';
  }

  @override
  String get hrvDetailNote =>
      'Gece ölçülen atım aralıklarından hesaplanır. RMSSD kısa süreli, SDNN genel değişkenliği gösterir; kendi eğiliminizle karşılaştırın.';

  @override
  String get hrvDetailTitle => 'Gece HRV ayrıntısı';

  @override
  String get hrvMeanHeartRate => 'Ortalama nabız';

  @override
  String get hrvPnn50 => 'pNN50';

  @override
  String get hrvRmssd => 'RMSSD';

  @override
  String get hrvSdnn => 'SDNN';

  @override
  String get issueBusy => 'Bileklik şu an başka bir egzersizde ya da ölçümde.';

  @override
  String get issueFailed =>
      'Bileklikle iletişim kurulamadı. Yakında ve açık olduğundan emin olun.';

  @override
  String get issueNoEcgSignal =>
      'EKG verisi alınamadı. Bilekliği takıp parmağınızı elektroda dokundurun.';

  @override
  String get issueNoSpotSignal =>
      'Ölçüm alınamadı. Bilekliği biraz sıkılaştırıp tekrar deneyin.';

  @override
  String get issueNotPaired =>
      'Önce Profil > Cihaz bölümünden bilekliğinizi eşleştirin.';

  @override
  String get languagePickHint =>
      'Daha sonra Profil ekranından değiştirebilirsiniz.';

  @override
  String get languagePickTitle => 'Dilinizi seçin';

  @override
  String get languageSystem => 'Telefonun dili';

  @override
  String get languageTitle => 'Dil';

  @override
  String get liveCancel => 'Vazgeç';

  @override
  String get liveConfirmBody => 'Egzersiz kaydedilip özet gösterilecek.';

  @override
  String get liveConfirmTitle => 'Egzersizi bitir';

  @override
  String get liveContinue => 'Devam et';

  @override
  String get liveFinish => 'Bitir';

  @override
  String liveInactiveBody(int minutes, int steps) {
    return 'Son $minutes dakikada $steps adımdan az attınız. Egzersizi bitirmek ister misiniz?';
  }

  @override
  String get liveInactiveTitle => 'Hareketsiz görünüyorsunuz';

  @override
  String get livePause => 'Duraklat';

  @override
  String get livePaused => 'Duraklatıldı';

  @override
  String get measureEcg => 'EKG';

  @override
  String get measureEcgHint => 'Parmağınızı elektroda dokundurarak';

  @override
  String get measureHeartRate => 'Nabız';

  @override
  String get measureSheetTitle => 'Ne ölçmek istersiniz?';

  @override
  String get measureSpo2 => 'Kan oksijeni (SpO2)';

  @override
  String measureTakes(Object seconds) {
    return 'Yaklaşık $seconds saniye sürer';
  }

  @override
  String get metricBmi => 'VKİ';

  @override
  String get metricBodyFat => 'Vücut yağ oranı';

  @override
  String get metricCalories => 'Kalori';

  @override
  String get measurementListTitle => 'Ayrıntılı Ölçüm Verileri';

  @override
  String get measurementListOpen => 'Ayrıntılı ölçüm verileri';

  @override
  String measurementListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ölçüm',
      one: '1 ölçüm',
    );
    return '$_temp0';
  }

  @override
  String get measurementListEmpty =>
      'Bu dönem için ölçüm yok. Bilekliği takın; ölçümler geldikçe burada en yenisi üstte listelenir.';

  @override
  String metricDetailAbove(Object value) {
    return '> $value';
  }

  @override
  String get metricDetailBands => 'Aralıklar';

  @override
  String get metricDetailBpEstimate =>
      'Bileklik tansiyonu tahmini olarak hesaplar. Tanı ve tedavi için onaylı bir tansiyon aleti kullanın.';

  @override
  String get metricDetailDailyAverage => 'Günlük ortalama';

  @override
  String get metricDetailNext => 'Sonraki';

  @override
  String get metricDetailNoData => 'Bu dönem için kayıt yok';

  @override
  String get metricDetailPrevious => 'Önceki';

  @override
  String get metricDetailTotal => 'Toplam';

  @override
  String metricDetailWeekRange(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String get metricDiastolic => 'Tansiyon (küçük)';

  @override
  String get metricDistance => 'Mesafe';

  @override
  String get metricHeartRate => 'Kalp Atış Hızı';

  @override
  String get metricHrv => 'Kalp Atış Hızı Değişkenliği';

  @override
  String get metricMuscleMass => 'Kas kütlesi';

  @override
  String get metricPpi => 'Atım aralığı';

  @override
  String get metricRespiratoryRate => 'Solunum Hızı';

  @override
  String get metricSpo2 => 'Kan Oksijen Doygunluğu';

  @override
  String get metricSteps => 'Adım';

  @override
  String get metricStress => 'Stres';

  @override
  String get metricSystolic => 'Tansiyon (büyük)';

  @override
  String get metricTemperature => 'Vücut Isısı';

  @override
  String get metricWeight => 'Kilo';

  @override
  String get navExercise => 'Egzersiz';

  @override
  String get navHealth => 'Sağlık';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSemantics => 'Ana menü';

  @override
  String get noValue => '--';

  @override
  String get pairBluetoothDenied =>
      'Bileklik aramak için Bluetooth izni gerekiyor. Telefonun ayarlarından bu uygulamaya izin verip tekrar deneyin.';

  @override
  String get pairBluetoothOff =>
      'Bluetooth kapalı. Telefonun Bluetooth\'unu açıp tekrar deneyin.';

  @override
  String get pairBluetoothUnsupported =>
      'Bu cihaz bilekliğin kullandığı Bluetooth Low Energy\'yi desteklemiyor.';

  @override
  String get pairCode => 'Adresle eşleştir';

  @override
  String get pairCodeHint =>
      'Kutudaki ya da bilekliğin arkasındaki QR kodunun altında yazan adresi girin.';

  @override
  String get pairCodeInvalid => 'Adres 12 karakterdir, ör. A1:B2:C3:D4:E5:F6';

  @override
  String get pairCodeLabel => 'Cihaz adresi';

  @override
  String get pairCodeNotFound => 'Bu adreste bir bileklik bulunamadı.';

  @override
  String get pairConnect => 'Bağlan';

  @override
  String get pairConnected => 'Bileklik bağlandı.';

  @override
  String get pairFound => 'Bulunan bileklikler';

  @override
  String get pairNoneFound =>
      'Bileklik bulunamadı. Şarjlı ve yakında olduğundan emin olup tekrar deneyin.';

  @override
  String get pairNote =>
      'Bilekliği şarj edin ve telefonun yakınında tutun. Bluetooth açık olmalı.';

  @override
  String get pairQr => 'QR kodu tara';

  @override
  String get pairQrHint =>
      'Kutudaki ya da bilekliğin arkasındaki QR kodunu çerçevenin içine getirin.';

  @override
  String get pairQrInvalid => 'Bu QR kodunda bileklik adresi yok.';

  @override
  String get pairScan => 'Aramayı başlat';

  @override
  String get pairScanning => 'Aranıyor…';

  @override
  String pairSignal(Object rssi) {
    return 'Sinyal $rssi';
  }

  @override
  String get pairSubtitle =>
      'Bilekliğinizi bağlayın, ölçümleriniz telefonunuza gelsin.';

  @override
  String get pairTitle => 'Bileklik eşleştirme';

  @override
  String get periodDay => 'Gün';

  @override
  String get periodMonth => 'Ay';

  @override
  String get periodWeek => 'Hafta';

  @override
  String get personalInfoTitle => 'Kişisel bilgiler';

  @override
  String get privacyAuditBody =>
      'Portalda verinize yapılan her erişim, reddedilen denemeler dahil, kaydedilir. Kimin ne zaman baktığını uygulamadan görebilirsiniz.';

  @override
  String get privacyAuditTitle => 'Erişim kayıtları';

  @override
  String get privacyContactBody =>
      'Veri sorumlusunun unvanı, adresi ve başvuru yolu yayından önce burada yer alacak. Uygulama içinden Profil > Geri bildirim ile de bize yazabilirsiniz.';

  @override
  String get privacyContactTitle => 'İletişim';

  @override
  String get privacyDataBody =>
      'Bilekliğin ölçtükleri: nabız, kalp atış hızı değişkenliği (HRV), kandaki oksijen (SpO2), EKG, uyku, adım, egzersiz, vücut ısısı, stres ve tahmini tansiyon. Sizin girdikleriniz: yaş, boy, kilo, cinsiyet, vücut kompozisyonu ve hatırlatıcılar. Bilekliğin Bluetooth adresi. Adınız, TC kimlik numaranız ya da telefonunuz istenmez; portalda rastgele bir takma kimlikle tanınırsınız. E-posta adresinizi yalnızca isterseniz, hesabınıza başka telefondan girebilmek için verirsiniz; adres şifreli saklanır, yalnızca doğrulama ve giriş kodu göndermek için kullanılır ve sağlık verinizi görenlere gösterilmez. Tanıtım sitesindeki iş birliği formunu doldurursanız adınız, kurumunuz, e-postanız ve mesajınız yalnızca size dönmek için şifreli saklanır; sağlık verisiyle birleştirilmez. Ön kayıt formunda yalnızca e-postanız alınır ve uygulama mağazalara çıktığında tek bir duyuru için kullanılır.';

  @override
  String get privacyDataTitle => 'Hangi verileri işliyoruz?';

  @override
  String get privacyDraft =>
      'Taslak: Bu metin hukuk incelemesinden geçmedi. Veri sorumlusunun unvanı, adresi ve saklama süreleri yayından önce eklenecek.';

  @override
  String get privacyIntro =>
      'Bu metin, Bileklik uygulamasının ve portalının kişisel verilerinizi nasıl işlediğini 6698 sayılı Kişisel Verilerin Korunması Kanunu (KVKK) kapsamında anlatır.';

  @override
  String get privacyLegalBody =>
      'Sağlık verileri özel nitelikli kişisel veridir ve açık rızanızla işlenir (KVKK madde 6). Her paylaşım için ayrı rıza alınır: kiminle, hangi türlerin, ne kadar süreyle paylaşılacağını siz seçersiniz ve rızanızı istediğiniz an geri alırsınız.';

  @override
  String get privacyLegalTitle => 'Hukuki sebep';

  @override
  String get privacyPurposeBody =>
      'Ölçümlerinizi size göstermek; sizin seçtiğiniz hekim, araştırma kurumu ve aile üyeleriyle paylaşmak; isterseniz Apple Sağlık ya da Health Connect\'e yazmak. Verileriniz reklam için kullanılmaz ve satılmaz.';

  @override
  String get privacyPurposeTitle => 'Neden işliyoruz?';

  @override
  String get privacyRetentionBody =>
      'Telefondaki veriler uygulamayı silene kadar kalır. Portaldaki ölçümler siz silene kadar kalır; paylaşım rızası bitince takipçi artık göremez. Erişim kayıtları yasal saklama yükümlülüğü nedeniyle silmeden sonra da tutulur.';

  @override
  String get privacyRetentionTitle => 'Ne kadar süre saklanır?';

  @override
  String get privacyRightsBody =>
      'KVKK madde 11 kapsamında verilerinizin işlenip işlenmediğini öğrenebilir, düzeltilmesini ya da silinmesini isteyebilir, rızanızı geri alabilirsiniz. Uygulamadan: paylaşımları Profil > Hekim ve araştırma kurumu ile Profil > Sağlık topluluğu bölümlerinden kaldırabilir, portaldaki verilerinizi Profil > Portal hesabı\'ndan silebilir, tüm verinizi Profil > Verilerimi dışa aktar ile FHIR dosyası olarak alabilirsiniz. Hesabınızı tamamen silmek için Profil > Kişisel bilgiler > Hesabı sil: telefondaki tüm veriler ve portaldaki hesabınız silinir, paylaşımlarınız biter.';

  @override
  String get privacyRightsTitle => 'Haklarınız';

  @override
  String get privacySharingBody =>
      'Yalnızca rıza verdiğiniz hekim, araştırma kurumu ya da aile grubu üyeleri, yalnızca seçtiğiniz türleri ve rıza süresince görür. Kilo ve vücut kompozisyonu gibi elle girdiğiniz değerler yalnızca “Vücut ölçüleri”ni ayrıca seçerseniz paylaşılır. Apple Sağlık ya da Health Connect\'e yalnızca seçtiğiniz türler yazılır; uygulama oradan veri okumaz. Geri bildirimler kimliğinize bağlanmaz. Hekiminize, paylaştığınız türlerde belirgin bir değişiklik olduğunda (örneğin SpO2 uzun süre düşükse ya da bir gündür veri gelmiyorsa) portal otomatik uyarı gösterir; bu uyarılar tanı değildir ve portaldaki verinizi silince onlar da silinir. Bir aile grubu için \"Acil durumda grubu uyar\"ı ayrıca açarsanız, o grupla paylaştığınız türlerdeki aynı uyarılar grup üyelerine de gösterilir. Gruplarda görünen adınızı siz yazarsınız; yalnızca o grupların üyeleri görür.';

  @override
  String get privacySharingTitle => 'Kimlerle paylaşılır?';

  @override
  String get privacyStorageBody =>
      'Ölçümler telefonunuzda şifreli bir veritabanında durur; anahtarı telefonun güvenli bölgesindedir (iOS Keychain, Android Keystore). Bu veriler telefon yedeğine girmez. Portala yalnızca paylaşmayı seçtiğiniz türler gider ve orada da şifreli saklanır. Takma adınız, doğum tarihiniz ve profil resminiz yalnızca telefonda kalır; doğum tarihinizden hesaplanan yaş bilekliğe yazılır.';

  @override
  String get privacyStorageTitle => 'Veriler nerede durur?';

  @override
  String get privacyTitle => 'Gizlilik politikası';

  @override
  String get profileAge => 'Yaş';

  @override
  String get profileConnectFirst =>
      'Bilgileri kaydetmek için önce bilekliği bağlayın.';

  @override
  String profileDevice(Object mac) {
    return 'Cihaz: $mac';
  }

  @override
  String get profileFemale => 'Kadın';

  @override
  String get profileHeight => 'Boy';

  @override
  String get profileMale => 'Erkek';

  @override
  String get profileMenuAbout => 'Hakkında';

  @override
  String get profileMenuCommunity => 'Sağlık topluluğu';

  @override
  String get profileMenuCommunitySubtitle =>
      'Aile grupları ve paylaşım izinleri';

  @override
  String get profileMenuDevice => 'Cihaz';

  @override
  String profileMenuDeviceConnected(Object battery) {
    return 'Bağlı · pil %$battery';
  }

  @override
  String get profileMenuDeviceNone => 'Bileklik bağlı değil';

  @override
  String get profileMenuExport => 'Verilerimi dışa aktar';

  @override
  String get profileMenuExportSubtitle =>
      'Hekiminize ya da başka bir uygulamaya FHIR dosyası';

  @override
  String get profileMenuFeedback => 'Geri bildirim';

  @override
  String get profileMenuGeneral => 'Genel ayarlar';

  @override
  String get profileMenuGeneralSubtitle => 'Dil, saat biçimi, birimler';

  @override
  String get profileMenuPersonalEmpty => 'Yaş, boy ve kilonuzu girin';

  @override
  String profileMenuPersonalSummary(Object age, Object height, Object weight) {
    return '$age yaş · $height cm · $weight kg';
  }

  @override
  String get profileMenuResearch => 'Hekim ve araştırma kurumu';

  @override
  String get profileMenuResearchSubtitle => 'Davet koduyla veri paylaşımı';

  @override
  String get profileMenuThirdParty => 'Health Connect ve Apple Health';

  @override
  String get profileMenuThirdPartySubtitle =>
      'Verileri telefonun sağlık uygulamasına aktar';

  @override
  String get profileMenuVersion => 'Uygulama sürümü';

  @override
  String profileRangeError(Object min, Object max) {
    return '$min ile $max arasında olmalı';
  }

  @override
  String get profileSave => 'Kaydet';

  @override
  String get profileSaved => 'Bilgiler bilekliğe kaydedildi';

  @override
  String get profileSectionApp => 'Uygulama';

  @override
  String get profileSectionSettings => 'Ayarlar';

  @override
  String get profileSectionSharing => 'Paylaşım ve bağlantılar';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileUnitCm => 'cm';

  @override
  String get profileUnitKg => 'kg';

  @override
  String get profileUnitYears => 'yıl';

  @override
  String get profileWeight => 'Kilo';

  @override
  String get progressTitle => 'İlerleme';

  @override
  String get qrCameraDenied =>
      'Kamera izni verilmedi. Telefonun ayarlarından izin verin ya da kodu elle girin.';

  @override
  String get qrCameraUnavailable =>
      'Kamera açılamadı. Kodu elle girebilirsiniz.';

  @override
  String get qrManual => 'Kodu elle gir';

  @override
  String get reminderAddMedication => 'İlaç saati ekle';

  @override
  String get reminderAddWater => 'Su saati ekle';

  @override
  String get reminderAlarm => 'Çalar saat';

  @override
  String reminderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hatırlatıcı',
      one: '1 hatırlatıcı',
      zero: 'Hatırlatıcı yok',
    );
    return '$_temp0';
  }

  @override
  String get reminderDelete => 'Sil';

  @override
  String get reminderDuplicate =>
      'Bu saatte aynı türde bir hatırlatıcı zaten var.';

  @override
  String get reminderEdit => 'Hatırlatıcıyı düzenle';

  @override
  String get reminderEmptyMedication =>
      'İlaç saatlerinizi ekleyin; bileklik o saatte titrer.';

  @override
  String get reminderEmptyWater =>
      'Gün içinde su içmeyi hatırlatması için saat ekleyin.';

  @override
  String get reminderLabel => 'İlaç adı (isteğe bağlı)';

  @override
  String get reminderLabelHint => 'ör. Sabah ilacı';

  @override
  String get reminderLabelNote =>
      'Bileklikte Latin harfleriyle saklanır (ş → s gibi).';

  @override
  String get reminderMedication => 'İlaç';

  @override
  String get reminderNewMedication => 'Yeni ilaç hatırlatıcısı';

  @override
  String get reminderNewWater => 'Yeni su hatırlatıcısı';

  @override
  String get reminderSave => 'Kaydet';

  @override
  String get reminderTime => 'Saat';

  @override
  String get reminderWater => 'Su';

  @override
  String get reminderWeekdays => 'Hafta içi';

  @override
  String get reminderWeekend => 'Hafta sonu';

  @override
  String remindersFull(int max) {
    return 'Bileklik en fazla $max hatırlatıcı tutabilir.';
  }

  @override
  String get remindersIntro =>
      'Hatırlatma saati gelince bileklik titrer; telefona bildirim gelmez.';

  @override
  String get remindersLoadFailed => 'Hatırlatıcılar bileklikten okunamadı.';

  @override
  String get remindersNotConnected =>
      'Hatırlatıcıları görmek ve değiştirmek için bilekliği bağlayın.';

  @override
  String get remindersSaveFailed =>
      'Hatırlatıcı bilekliğe yazılamadı. Tekrar deneyin.';

  @override
  String get remindersTitle => 'Hatırlatıcılar';

  @override
  String get reportAverageSteps => 'Günlük ortalama adım';

  @override
  String get reportDown => 'Azaldı';

  @override
  String get reportEmpty => 'Bu hafta için veri yok.';

  @override
  String get reportGoalDays => 'Hedefe ulaşılan gün';

  @override
  String get reportHrv => 'Ortalama HRV';

  @override
  String get reportSleep => 'Ortalama uyku';

  @override
  String get reportSteps => 'Toplam adım';

  @override
  String get reportStress => 'Ortalama stres';

  @override
  String get reportUp => 'Arttı';

  @override
  String get reportVsPrevious => 'Oklar önceki haftaya göre değişimi gösterir.';

  @override
  String get reportWorkouts => 'Egzersiz';

  @override
  String reportWorkoutsValue(Object count, Object time) {
    return '$count kez · $time';
  }

  @override
  String get shareActivity => 'Aktivite ve adım';

  @override
  String get shareBloodPressure => 'Tansiyon (tahmini)';

  @override
  String get shareEcg => 'EKG kayıtları';

  @override
  String get shareHeartRate => 'Nabız';

  @override
  String get shareSleep => 'Uyku';

  @override
  String get shareSpo2 => 'Kan oksijeni (SpO2)';

  @override
  String get shareStress => 'Stres ve HRV';

  @override
  String get shareTemperature => 'Vücut ısısı';

  @override
  String get shareRespiration => 'Solunum hızı';

  @override
  String get shareBody => 'Vücut ölçüleri (kilo, VKİ)';

  @override
  String get connUnverified =>
      'Bu hekim hesabı henüz portal tarafından doğrulanmadı. Kişiyi tanıyorsanız ve kodu kendisinden aldıysanız devam edin.';

  @override
  String get sleepAwake => 'Uyanık';

  @override
  String get sleepDeep => 'Derin';

  @override
  String get sleepDuration => 'Uyku süresi';

  @override
  String get sleepEmpty => 'Henüz uyku kaydı yok';

  @override
  String get sleepLast7Nights => 'Son 7 gece';

  @override
  String get sleepLight => 'Hafif';

  @override
  String get sleepNextNight => 'Sonraki gece';

  @override
  String sleepPercent(Object value) {
    return '%$value';
  }

  @override
  String get sleepPreviousNight => 'Önceki gece';

  @override
  String get sleepRem => 'REM';

  @override
  String sleepTimeRange(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String get sleepTitle => 'Uyku';

  @override
  String sleepWeekBarHint(Object day, Object duration) {
    return '$day: $duration';
  }

  @override
  String get sportAerobics => 'Aerobik';

  @override
  String get sportBadminton => 'Badminton';

  @override
  String get sportBasketball => 'Basketbol';

  @override
  String get sportCricket => 'Kriket';

  @override
  String get sportCycling => 'Bisiklet';

  @override
  String get sportDance => 'Dans';

  @override
  String get sportFootball => 'Futbol';

  @override
  String get sportHiking => 'Doğa yürüyüşü';

  @override
  String get sportMeditation => 'Meditasyon';

  @override
  String get sportPingPong => 'Masa tenisi';

  @override
  String get sportRopeJump => 'İp atlama';

  @override
  String get sportRun => 'Koşu';

  @override
  String get sportSitUps => 'Mekik';

  @override
  String get sportTennis => 'Tenis';

  @override
  String get sportUnknown => 'Egzersiz';

  @override
  String get sportVolleyball => 'Voleybol';

  @override
  String get sportWalk => 'Yürüyüş';

  @override
  String get sportWorkout => 'Antrenman';

  @override
  String get sportYoga => 'Yoga';

  @override
  String get spotAgain => 'Tekrar ölç';

  @override
  String get spotDone => 'Bitti';

  @override
  String get spotKeepStill =>
      'Bilekliği bileğinize oturtun, kolunuzu bir yere dayayıp hareket etmeyin.';

  @override
  String get spotLowSpo2 =>
      'Değer düşük. Dinlenip tekrar ölçün; düşük kalırsa hekiminize danışın.';

  @override
  String get spotMeasuring => 'Ölçülüyor…';

  @override
  String get spotMoving => 'Hareket algılandı. Kolunuzu sabit tutun.';

  @override
  String get spotNote => 'Bileklik ölçümü tıbbi cihaz yerine geçmez.';

  @override
  String get spotOffWrist =>
      'Bileklik bileğinizde görünmüyor. Takıp sıkıca oturtun.';

  @override
  String spotSaved(Object time) {
    return '$time ölçümü kaydedildi';
  }

  @override
  String get statAverage => 'Ortalama';

  @override
  String get statAvgHeartRate => 'Ortalama nabız';

  @override
  String get statDuration => 'Süre';

  @override
  String get statMax => 'En yüksek';

  @override
  String get statMin => 'En düşük';

  @override
  String get statPace => 'Tempo';

  @override
  String statPercent(Object value) {
    return '%$value';
  }

  @override
  String get unitBeatsPerMinute => 'atım/dakika';

  @override
  String get unitBreathsPerMinute => 'nefes/dakika';

  @override
  String get unitPerMinute => '/dk';

  @override
  String get unitSteps => 'adım';

  @override
  String get unitsImperial => 'ABD (mil, °F)';

  @override
  String get unitsMetric => 'Metrik (km, °C)';

  @override
  String get unitsTitle => 'Birimler';

  @override
  String vo2MaxBasis(Object age, Object resting) {
    return '$age yaş ve dinlenik nabız $resting ile';
  }

  @override
  String get vo2MaxNeedsAge =>
      'Tahmin için yaşınız gerekiyor. Bilekliği bağlayıp Profil > Kişisel bilgiler\'den girin.';

  @override
  String get vo2MaxNeedsData =>
      'Dinlenik nabzı hesaplamak için birkaç günlük nabız ya da gece ölçümü gerekiyor.';

  @override
  String get vo2MaxNote =>
      'Yaştan beklenen en yüksek nabız ile dinlenik nabzın oranından tahmin edilir; laboratuvar ölçümü değildir. Kondisyonunuzun eğilimini izlemek için kullanın.';

  @override
  String get vo2MaxTitle => 'VO2 Max tahmini';

  @override
  String vo2MaxValue(Object value) {
    return '$value ml/kg/dk';
  }

  @override
  String get wearDetectionFailed =>
      'Takma algılama ayarı bilekliğe yazılamadı.';

  @override
  String get wearDetectionSubtitle =>
      'Ölçüm sırasında bileklik çıkarılırsa ya da kolunuz hareket ederse uyarır.';

  @override
  String get wearDetectionTitle => 'Takma algılama';

  @override
  String get weeklyReportTitle => 'Haftalık rapor';

  @override
  String get workoutCongrats => 'Tebrikler, egzersiz kaydedildi';

  @override
  String workoutTimeRange(Object day, Object start, Object end) {
    return '$day · $start - $end';
  }

  @override
  String get zonesTitle => 'Nabız bölgeleri';

  @override
  String get zoneWarmUp => 'Isınma';

  @override
  String get zoneFatBurn => 'Yağ yakma';

  @override
  String get zoneAerobic => 'Aerobik';

  @override
  String get zoneAnaerobic => 'Anaerobik';

  @override
  String get zoneMaximum => 'Azami';

  @override
  String get zonesNeedsAge =>
      'Bölgeler için Kişisel bilgiler\'e yaşınızı girin.';

  @override
  String get zonesEmpty => 'Bu dönemde ısınma bölgesinin üstünde nabız yok.';

  @override
  String zonesNote(String max) {
    return 'Azami nabzınız yaşınızdan tahmin edildi: $max (208 − 0,7 × yaş). Bölgeler bu değerin yüzdesidir.';
  }

  @override
  String zoneSemantics(String zone, String range, String time) {
    return '$zone, $range: $time';
  }

  @override
  String get tempDevTitle => 'Olağan ısınıza göre';

  @override
  String tempDevBaseline(String value, int days, String from, String to) {
    return 'Olağan ısınız $value: ölçümlü ilk $days gününüzün ortalaması ($from – $to).';
  }

  @override
  String tempDevNeedsData(int days) {
    return 'Olağan ısınızın belirlenmesi için en az $days gün ölçüm gerekiyor.';
  }

  @override
  String tempDevAverage(String value) {
    return 'Bu dönemin farkı: $value';
  }

  @override
  String get tempDevNote =>
      'Bilekten ölçülen ısı vücut içi ısıdan farklıdır; yalnızca değişimi izlemek içindir.';

  @override
  String get bioAgeTitle => 'Biyolojik yaş';

  @override
  String bioAgeChronological(int age) {
    return 'Takvim yaşınız $age';
  }

  @override
  String bioAgeYounger(int years) {
    return '$years yaş daha genç';
  }

  @override
  String bioAgeOlder(int years) {
    return '$years yaş daha büyük';
  }

  @override
  String get bioAgeSame => 'Takvim yaşınızla aynı';

  @override
  String get bioAgeNeedsAge =>
      'Biyolojik yaş için Kişisel bilgiler\'e yaşınızı girin (18–90).';

  @override
  String bioAgeNeedsData(int days) {
    return 'Biyolojik yaş için son 21 günde en az $days gün nabız ve adım ya da uyku verisi gerekiyor.';
  }

  @override
  String get bioAgeRestingHr => 'Dinlenik nabız';

  @override
  String get bioAgeSteps => 'Günlük adım';

  @override
  String get bioAgeSleep => 'Gece uykusu';

  @override
  String get bioAgeBmi => 'Vücut kitle indeksi';

  @override
  String bioAgeYears(String value) {
    return '$value yaş';
  }

  @override
  String get bioAgeTrend => 'Son 8 hafta';

  @override
  String get bioAgeNote =>
      'Son 21 günün dinlenik nabzı, adımı, uykusu ve VKİ\'sinden uygulamanın kendi tahminidir; tıbbi bir ölçüm değildir.';

  @override
  String bioAgeSemantics(int age, String difference) {
    return 'Biyolojik yaş $age, $difference';
  }

  @override
  String get radarTitle => 'Sağlık Radarı';

  @override
  String radarCollecting(int nights, int needed) {
    return 'Olağan değerleriniz öğreniliyor: $nights/$needed gece.';
  }

  @override
  String get radarNoTonight =>
      'Son gecenin verisi yok. Radar için bilekliği gece de takın.';

  @override
  String get radarAllClear => 'Son gece olağan aralığınızdaydı.';

  @override
  String get radarWatch => 'Son gece bir değer olağanınızdan saptı.';

  @override
  String get radarStrong =>
      'Birkaç değer birlikte saptı. Bugün dinlenmeye zaman ayırın; kendinizi iyi hissetmiyorsanız bir hekime danışın.';

  @override
  String radarHeartRateUp(String value, String base) {
    return 'Gece nabzı $value, olağan $base';
  }

  @override
  String radarHrvDown(String value, String base) {
    return 'Gece HRV\'si $value, olağan $base';
  }

  @override
  String radarTemperatureUp(String value, String base) {
    return 'Gece ısısı $value, olağan $base';
  }

  @override
  String radarSpo2Down(String value, String base) {
    return 'Gece oksijeni $value, olağan $base';
  }

  @override
  String get radarNote =>
      'Her gece son 14 gecenizle karşılaştırılır. Tanı koymaz. Göğüs ağrısı, nefes darlığı ya da bayılma hissinde acil yardım numarasını arayın.';

  @override
  String get aiReportTitle => 'Yapay zeka raporu';

  @override
  String get aiReportCardText =>
      'Haftanızı yorumlayan kişisel rapor ve öneriler.';

  @override
  String get aiDemoBadge => 'Demo';

  @override
  String get aiDemoNote =>
      'Bu bir örnek rapordur: yapay zeka henüz bağlı değil, metni uygulamadaki kurallar yazdı. Verileriniz telefondan çıkmadı.';

  @override
  String get aiConsentTitle => 'Yapay zeka analizi için izin';

  @override
  String get aiConsentIntro =>
      'Haftalık raporu bir yapay zeka modeli yazar. Bunun için haftanızın özeti sunucumuza, oradan da yapay zeka sağlayıcısına gönderilir.';

  @override
  String get aiConsentSentTitle => 'Gönderilenler';

  @override
  String get aiConsentSent =>
      'Yaş aralığı ve cinsiyet; haftalık adım, uyku, nabız, HRV, stres ve egzersiz ortalamaları; Sağlık Radarı işaretleri.';

  @override
  String get aiConsentNotSentTitle => 'Gönderilmeyenler';

  @override
  String get aiConsentNotSent =>
      'Adınız, iletişim bilgileriniz, bileklik adresi, ham EKG kayıtları ve tek tek ölçümler.';

  @override
  String get aiConsentAbroad =>
      'Yapay zeka sağlayıcısı yurt dışındadır (ABD), bu yüzden özet yurt dışına aktarılır. Sağlayıcı bu veriyi model eğitmek için kullanmaz.';

  @override
  String get aiConsentLimits =>
      'Rapor tanı koymaz, ilaç önermez ve hekim muayenesinin yerini tutmaz.';

  @override
  String get aiConsentRevoke =>
      'İzni istediğiniz an bu ekrandan geri alabilirsiniz. Geri alınca yeni rapor yazılmaz.';

  @override
  String get aiConsentCheck =>
      'Haftalık özetimin yapay zeka analizi için yurt dışına aktarılmasına açık rıza veriyorum.';

  @override
  String get aiConsentAccept => 'İzin ver';

  @override
  String get aiConsentDecline => 'Şimdi değil';

  @override
  String get aiGenerate => 'Raporu oluştur';

  @override
  String get aiRegenerate => 'Yeniden oluştur';

  @override
  String get aiGenerating => 'Rapor hazırlanıyor…';

  @override
  String aiWeek(String start, String end) {
    return '$start – $end haftası';
  }

  @override
  String get aiEmpty =>
      'Bu hafta rapor için yeterli veri yok. Bilekliği birkaç gün takıp eşitleyin.';

  @override
  String get aiSummaryTitle => 'Özet';

  @override
  String get aiWinsTitle => 'İyi gidenler';

  @override
  String get aiWatchTitle => 'Dikkat edilecekler';

  @override
  String get aiTipsTitle => 'Öneriler';

  @override
  String get aiNothing => 'Bu hafta öne çıkan bir şey yok.';

  @override
  String get aiDisclaimer =>
      'Bu rapor bilgilendirme amaçlıdır; tanı koymaz ve tedavi önermez. Belirtileriniz varsa hekiminize danışın. Göğüs ağrısı, nefes darlığı ya da bayılma hissinde acil yardım numarasını arayın.';

  @override
  String get aiDataTitle => 'Kullanılan veri';

  @override
  String get aiDataNote => 'Gerçek raporda sunucuya yalnızca bu özet gider.';

  @override
  String get aiRevoke => 'İzni geri al';

  @override
  String get aiRevoked => 'İzin geri alındı.';

  @override
  String aiConsentGiven(String date) {
    return 'İzin tarihi: $date';
  }

  @override
  String aiStepsGood(int steps) {
    final intl.NumberFormat stepsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stepsString = stepsNumberFormat.format(steps);

    return 'Günde ortalama $stepsString adım attınız; hedefin üstündesiniz.';
  }

  @override
  String aiStepsLow(int steps) {
    final intl.NumberFormat stepsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stepsString = stepsNumberFormat.format(steps);

    return 'Günlük ortalamanız $stepsString adım; hareket hedefinin altında kaldı.';
  }

  @override
  String aiStepsUp(int percent) {
    return 'Adımlarınız geçen haftaya göre %$percent arttı.';
  }

  @override
  String aiStepsDown(int percent) {
    return 'Adımlarınız geçen haftaya göre %$percent azaldı.';
  }

  @override
  String aiSleepGood(int hours, int minutes) {
    return 'Gecede ortalama $hours sa $minutes dk uyudunuz; sağlıklı aralıktasınız.';
  }

  @override
  String aiSleepShort(int hours, int minutes) {
    return 'Gecede ortalama $hours sa $minutes dk uyudunuz; 7 saatin altında.';
  }

  @override
  String aiHrvUp(int percent) {
    return 'HRV\'niz geçen haftaya göre %$percent yükseldi; vücudunuz iyi toparlanıyor.';
  }

  @override
  String aiHrvDown(int percent) {
    return 'HRV\'niz geçen haftaya göre %$percent düştü; yorgunluk ya da stres işareti olabilir.';
  }

  @override
  String aiStressHigh(int level) {
    return 'Ortalama stres düzeyiniz $level; haftanın çoğu yüksek geçti.';
  }

  @override
  String aiWorkoutsGood(int count, int minutes) {
    return '$count egzersiz, toplam $minutes dakika: düzenli hareket ediyorsunuz.';
  }

  @override
  String get aiRadar =>
      'Sağlık Radarı son gece olağanınızdan farklı değerler gördü.';

  @override
  String aiBioYounger(int years) {
    return 'Biyolojik yaş tahmininiz takvim yaşınızdan $years yıl genç.';
  }

  @override
  String aiBioOlder(int years) {
    return 'Biyolojik yaş tahmininiz takvim yaşınızdan $years yıl büyük.';
  }

  @override
  String get aiTipWalk =>
      'Güne 10-15 dakikalık iki kısa yürüyüş ekleyin, asansör yerine merdiveni seçin.';

  @override
  String get aiTipSleep =>
      'Her gün aynı saatte yatıp kalkmayı deneyin; yatmadan bir saat önce ekranı bırakın.';

  @override
  String get aiTipRecover =>
      'Bu hafta ağır antrenman yerine hafif yürüyüş ve esneme seçin, uykuya öncelik verin.';

  @override
  String get aiTipBreathe =>
      'Gün içinde birkaç kez 2 dakikalık yavaş nefes molası verin (4 saniye alın, 6 saniye verin).';

  @override
  String get aiTipMove =>
      'Haftada en az 150 dakika orta tempolu hareket hedefleyin; kısa parçalar da sayılır.';

  @override
  String get aiTipRadar =>
      'Bugün dinlenmeye ağırlık verin ve bol su için. Kendinizi iyi hissetmiyorsanız hekiminize danışın.';

  @override
  String get aiTipKeep =>
      'Böyle devam edin; bilekliği gece de takarak uyku ve toparlanma verisini eksiksiz tutun.';

  @override
  String get aiSummaryGood =>
      'Haftanız genel olarak iyi geçti; dikkat çeken bir sorun görünmüyor.';

  @override
  String get aiSummaryMixed =>
      'Haftanız dengeli geçti: iyi giden alışkanlıklarınız var, birkaç konuya da dikkat etmekte yarar var.';

  @override
  String get aiSummaryCare =>
      'Bu hafta vücudunuz biraz daha özen istiyor; aşağıdaki öneriler yardımcı olabilir.';

  @override
  String aiSummaryFewDays(int days) {
    return 'Bu hafta yalnızca $days günün verisi var; rapor sınırlı bir tablo gösteriyor.';
  }

  @override
  String get premiumTitle => 'Bileklik Premium';

  @override
  String get premiumBadge => 'Premium';

  @override
  String get premiumSubtitle => 'Verilerinizden daha fazlasını çıkarın.';

  @override
  String get premiumBenefitReport => 'Haftalık yapay zeka sağlık raporu';

  @override
  String get premiumBenefitCoaching => 'Kişisel koçluk önerileri';

  @override
  String get premiumBenefitFree =>
      'Ölçüm, geçmiş, paylaşım ve uyarılar ücretsiz kalır';

  @override
  String get premiumMonthly => 'Aylık';

  @override
  String get premiumYearly => 'Yıllık';

  @override
  String premiumPerMonth(String price) {
    return '$price / ay';
  }

  @override
  String premiumPerYear(String price) {
    return '$price / yıl';
  }

  @override
  String premiumSave(int percent) {
    return '%$percent tasarruf';
  }

  @override
  String get premiumSubscribe => 'Abone ol';

  @override
  String get premiumRestore => 'Satın alımları geri yükle';

  @override
  String get premiumRestoreNone => 'Geri yüklenecek satın alım bulunamadı.';

  @override
  String get premiumRestored => 'Satın alım geri yüklendi.';

  @override
  String get premiumTerms =>
      'Abonelik her dönem sonunda kendiliğinden yenilenir. Mağaza hesabınızdan istediğiniz an iptal edebilirsiniz; iptal edince Premium dönem sonuna kadar sürer.';

  @override
  String get premiumDemoNote =>
      'Demo: ödeme ileride App Store ya da Google Play üzerinden alınacak. Bu sürümde gerçek ödeme alınmaz, fiyatlar örnektir.';

  @override
  String get storeSheetTitle => 'Demo mağaza';

  @override
  String storeSheetItem(String plan) {
    return 'Bileklik Premium · $plan';
  }

  @override
  String get storeSheetNote => 'Gerçek ödeme alınmaz.';

  @override
  String get storeConfirm => 'Onayla';

  @override
  String get storeCancel => 'Vazgeç';

  @override
  String get premiumActive => 'Premium etkin. Teşekkürler!';

  @override
  String get subscriptionTitle => 'Abonelik';

  @override
  String get subscriptionFree => 'Ücretsiz';

  @override
  String subscriptionPremium(String plan) {
    return 'Premium · $plan';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Yenileme tarihi: $date';
  }

  @override
  String subscriptionEnds(String date) {
    return '$date tarihinde sona erecek';
  }

  @override
  String get subscriptionUpgrade => 'Premium\'a geç';

  @override
  String get subscriptionCancel => 'Aboneliği iptal et';

  @override
  String subscriptionCancelConfirm(String date) {
    return 'Abonelik yenilenmeyecek; Premium $date tarihine kadar sürer.';
  }

  @override
  String get subscriptionCancelled => 'Abonelik iptal edildi.';

  @override
  String get subscriptionKeep => 'Aboneliği koru';

  @override
  String get subscriptionFreeText =>
      'Ölçüm, geçmiş, paylaşım ve uyarılar ücretsiz. Yapay zeka raporu Premium ile açılır.';

  @override
  String get diagTitle => 'Bağlantı tanılama';

  @override
  String get diagOpen => 'Bağlantı tanılama';

  @override
  String get diagIntro =>
      'Bileklikle ilk denemelerde ne olduğunu gösterir. Bir sorun olursa kaydı paylaşın.';

  @override
  String get diagMode => 'Kip';

  @override
  String get diagModeReal => 'Gerçek bileklik';

  @override
  String get diagModeDemo => 'Demo (sahte bileklik)';

  @override
  String get diagConnecting => 'Bağlanıyor';

  @override
  String get diagPaired => 'Eşleştirilen';

  @override
  String get diagNone => 'Yok';

  @override
  String get diagWriteLength => 'Paket boyu';

  @override
  String diagWriteLengthValue(int bytes) {
    return '$bytes bayt';
  }

  @override
  String get diagNextRetry => 'Yeniden deneme';

  @override
  String diagNextRetryValue(int seconds) {
    return '$seconds sn sonra';
  }

  @override
  String get diagReconnect => 'Şimdi bağlan';

  @override
  String get diagForget => 'Eşleştirmeyi unut';

  @override
  String get diagSectionTests => 'Test komutları';

  @override
  String get diagTestsHint =>
      'Bağlıyken dokunun; gönderilen ve gelen paketler aşağıdaki kayıtta görünür.';

  @override
  String get diagTestBattery => 'Pil';

  @override
  String get diagTestTime => 'Saat';

  @override
  String get diagTestFirmware => 'Sürüm';

  @override
  String get diagTestProfile => 'Kişisel bilgi';

  @override
  String get diagTestRealtime => 'Anlık veri';

  @override
  String get diagRawLabel => 'Ham komut (onaltılık)';

  @override
  String get diagRawHint => 'ör. 13 — CRC kendiliğinden eklenir';

  @override
  String get diagRawSend => 'Gönder';

  @override
  String get diagRawInvalid => 'Geçerli onaltılık bayt yazın (en çok 15).';

  @override
  String get diagNotConnected => 'Önce bilekliğe bağlanın.';

  @override
  String get diagSectionScan => 'Tüm cihazları ara';

  @override
  String get diagScanHint =>
      'Bileklik eşleştirme ekranında çıkmıyorsa buradan arayın: ad süzgeci olmadan yakındaki tüm Bluetooth cihazları listelenir.';

  @override
  String get diagScan => 'Ara';

  @override
  String get diagScanning => 'Aranıyor…';

  @override
  String get diagScanEmpty => 'Cihaz bulunamadı.';

  @override
  String get diagConnectTo => 'Bağlan';

  @override
  String get diagSectionDeveloper => 'Geliştirici';

  @override
  String get diagDemoSwitch => 'Demo kipi (sahte bileklik)';

  @override
  String get diagDemoHint =>
      'Uygulamayı kapatıp açınca geçerli olur. Demo verileri Health Connect\'e yazılmaz.';

  @override
  String get diagRestartNeeded => 'Uygulamayı kapatıp yeniden açın.';

  @override
  String get diagSectionLog => 'Kayıt';

  @override
  String get diagLogEmpty => 'Henüz kayıt yok.';

  @override
  String get diagShare => 'Kaydı paylaş';

  @override
  String get diagClear => 'Kaydı temizle';

  @override
  String diagLogCount(int count) {
    return '$count satır, en yenisi üstte';
  }

  @override
  String get startupFailedTitle => 'Uygulama başlatılamadı';

  @override
  String get startupFailedBody =>
      'Açılırken bir hata oluştu. Aşağıdaki metni kopyalayıp bize gönderin; düzeltip yeni sürüm çıkaracağız.';

  @override
  String get startupFailedCopy => 'Hatayı kopyala';

  @override
  String get ecgPrepareTitle => 'EKG ölçümü';

  @override
  String get ecgHandQuestion => 'Bileklik hangi bileğinizde?';

  @override
  String get ecgHandLeft => 'Sol el';

  @override
  String get ecgHandRight => 'Sağ el';

  @override
  String get ecgWearTip =>
      'En iyi sonuç için bilekliği bilek kemiğinin yaklaşık bir parmak üstüne takın ve ciltle tam temas ettiğinden emin olun. Ölçüm sırasında elinizi gevşek ve hareketsiz tutun.';

  @override
  String get ecgStartMeasure => 'Ölçümü başlat';

  @override
  String get ecgTip1Title => 'Oturun, ayaklarınızı yere düz basın';

  @override
  String get ecgTip1Body => 'Dik oturmak duruşun ölçümü etkilemesini azaltır.';

  @override
  String get ecgTip2Title => 'Kollarınızı masaya koyun';

  @override
  String get ecgTip2Body =>
      'Kollarınız gevşek olsun; kas gerginliği sinyali bozar.';

  @override
  String get ecgTip3Title => 'Konuşmayın, hareket etmeyin';

  @override
  String get ecgTip3Body => 'Sinyal daha net ve kararlı olur.';

  @override
  String get ecgTip4Title =>
      'Diğer elinizin parmağını bilekliğin metal temas noktasına koyun';

  @override
  String get ecgTip4Body =>
      'Hafifçe dokunmanız yeterli; bastırmayın ve ölçüm bitene kadar bekleyin.';

  @override
  String get ecgWaitingTitle => 'Parmağınızı metal temas noktasına koyun';

  @override
  String get ecgWaitingBody =>
      'Bileklik sinyali algılayınca sayaç kendiliğinden başlar.';

  @override
  String ecgWaitingElapsed(int seconds) {
    return 'Sinyal bekleniyor · $seconds sn';
  }

  @override
  String get ecgNoSignalYetTitle => 'Sinyal henüz gelmedi';

  @override
  String get ecgNoSignalYetBody =>
      'Bilekliğin cildinize tam değdiğinden ve parmağınızın metal noktaya dokunduğundan emin olun. Sorun sürerse bağlantı kaydını bize gönderin.';

  @override
  String get ecgSecondsUnit => 'sn';

  @override
  String get ecgLiveDisclaimer =>
      'Canlı dalga yalnızca bilgi içindir, tanı için kullanılmaz. Ölçüm bitince ayrıntılı kayıt açılır.';

  @override
  String get diagCleared =>
      'Kayıt temizlendi. Yeni paketler gelmeye devam eder.';

  @override
  String get ecgReportTitle => 'EKG raporu';

  @override
  String get ecgReportPickMonth => 'Ay seçin';

  @override
  String ecgReportMonthEmpty(String month) {
    return '$month ayında EKG kaydı yok.';
  }

  @override
  String ecgReportMonthCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt',
      one: '1 kayıt',
    );
    return '$_temp0';
  }

  @override
  String ecgReportWhen(String date, String time) {
    return '$date, $time';
  }

  @override
  String get ecgFindingNormalOk => 'Normal kalp ritmi görüldü';

  @override
  String get ecgFindingNormalFlagged => 'Ritimde normal dışı bulgu var';

  @override
  String get ecgFindingHighOk => 'Yüksek kalp hızı görülmedi';

  @override
  String get ecgFindingHighFlagged => 'Yüksek kalp hızı görüldü (100 bpm üstü)';

  @override
  String get ecgFindingLowOk => 'Düşük kalp hızı görülmedi';

  @override
  String get ecgFindingLowFlagged => 'Düşük kalp hızı görüldü (50 bpm altı)';

  @override
  String get ecgFindingAfibOk => 'Atriyal fibrilasyon belirtisi görülmedi';

  @override
  String get ecgFindingAfibFlagged =>
      'Düzensiz ritim: atriyal fibrilasyon olabilir, kaydı hekiminize gösterin';

  @override
  String get ecgFindingUnknown =>
      'Kayıt değerlendirilemedi: yeterli atım bulunamadı ya da sinyal gürültülü';

  @override
  String get ecgReportNote =>
      'Bulgular uygulamanın otomatik ön değerlendirmesidir, tanı değildir.';

  @override
  String get healthMeasure => 'Ölçüm';

  @override
  String get healthAdd => 'Ekle';

  @override
  String healthGoalValue(String goal) {
    return '/$goal';
  }

  @override
  String get healthSleepShort => 'Uyku süresi yetersiz';

  @override
  String get healthSleepGood => 'Yeterli uyku';

  @override
  String get healthSleepLong => 'Uzun uyku';

  @override
  String get healthEcgUnassessed => 'Değerlendirilemedi';

  @override
  String get healthVo2Unit => 'ml/kg/dk';

  @override
  String get healthVo2NeedsData => 'Yaşınız ve birkaç günlük nabız gerekiyor';

  @override
  String get healthEstimated => 'Tahmini';

  @override
  String get homeLateNightTitle => 'Gece geç oldu, rahatlamayı deneyin';

  @override
  String get homeLateNightBody =>
      'Erken dinlenmek yarın nasıl hissedeceğiniz için önemli. Ekranı bırakıp gözlerinizi dinlendirin.';

  @override
  String get homeLowRecoveryTitle => 'Bugün vücudunuz toparlanıyor';

  @override
  String get homeLowRecoveryBody =>
      'Gece HRV\'niz olağandan düşük. Yoğun antrenman yerine hafif hareket ve erken uyku seçin.';

  @override
  String get homeSleepScore => 'Uyku';

  @override
  String get homeDailyRecovery => 'Günlük toparlanma';

  @override
  String get homeDailyLoad => 'Günlük yük';

  @override
  String homeGaugeSemantics(String label, String value) {
    return '$label: $value';
  }

  @override
  String get homeAiTitle => 'Bugünkü AI analizi';

  @override
  String get homeAiBody =>
      'Bugünkü verilerinizden kişisel bir sağlık özeti oluşturun.';

  @override
  String get homeSleepExcellent => 'Mükemmel';

  @override
  String get homeSleepGood => 'İyi';

  @override
  String get homeSleepFair => 'Fena değil';

  @override
  String get homeSleepPoor => 'Zayıf';

  @override
  String get homeSleepDuration => 'Süre';

  @override
  String get homeActivity => 'Aktivite';

  @override
  String get homeActivityLow => 'Yetersiz hareket';

  @override
  String get homeActivityFair => 'Orta hareket';

  @override
  String get homeActivityGood => 'İyi hareket';

  @override
  String get homeActivityDone => 'Hedefe ulaşıldı';

  @override
  String get homeKilometers => 'Kilometre';

  @override
  String get homeFellAsleep => 'Uykuya daldınız';

  @override
  String get homeFellAsleepSubtitle => 'Uyku başlangıcı';

  @override
  String get homeNightLowHrv => 'Düşük HRV';

  @override
  String get homeNightHighHr => 'Uykuda yüksek nabız';

  @override
  String get homeNightLowHr => 'Uykuda düşük nabız';

  @override
  String get homeNightLowSpo2 => 'Kan oksijeni düşüşü';

  @override
  String get homeRestingLabel => 'Dinlenik nabız';

  @override
  String get homeAverageLabel => 'Ortalama';

  @override
  String get homeLowestLabel => 'En düşük';

  @override
  String get bioAgeCollectingTitle => 'Veri toplanıyor';

  @override
  String bioAgeCollectingBody(int days) {
    return 'İlk biyolojik yaş raporunuz için en az $days gün kesintisiz ve eksiksiz veri gerekiyor.';
  }

  @override
  String get bioAgeCollectingProgress => 'Toplanan veri';

  @override
  String bioAgeCollectingDays(int done, int total) {
    return '$done/$total gün';
  }

  @override
  String bioAgeRemaining(int days) {
    return '$days gün kaldı';
  }

  @override
  String get bioAgeKeepGoing =>
      'Bilekliği takmayı sürdürün; biyolojik yaşınızı yakında göreceksiniz.';

  @override
  String get bioAgeDailyRequired => 'Her gün gereken veriler';

  @override
  String get bioAgeDataSleep => 'Uyku';

  @override
  String get bioAgeDataHeartRate => 'Nabız';

  @override
  String get bioAgeDataExercise => 'Egzersiz';

  @override
  String get bioAgeDataSteps => 'Adım';

  @override
  String get bioAgeToday => 'Bugün geldi';

  @override
  String get bioAgeNotToday => 'Bugün henüz yok';

  @override
  String get bioAgeOptional => 'İsteğe bağlı';

  @override
  String get bioAgeAgeCheckTitle =>
      'Profilinizdeki yaşın doğru olduğundan emin olun.';

  @override
  String get bioAgeAgeCheckBody =>
      'Biyolojik yaşınız ve sağlık ölçütleriniz gerçek yaşınıza göre hesaplanır.';

  @override
  String get bioAgeTipsTitle => 'Veri toplama ipuçları';

  @override
  String get bioAgeTipSleep =>
      'Uykunuzun eksiksiz kaydedilmesi için her gece bilekliği takarak uyuyun.';

  @override
  String get bioAgeTipHeart =>
      'Nabzın doğru ölçülmesi için bilekliği gün boyu takın.';

  @override
  String get bioAgeTipActivity =>
      'Günlük adımınızı ve egzersizlerinizi kaydedin.';

  @override
  String get sleepScoreLabel => 'Uyku skoru';

  @override
  String get sleepBedTime => 'Uykuya dalma';

  @override
  String get sleepWakeTime => 'Uyanma';

  @override
  String get sleepDistribution => 'Uyku dağılımı';

  @override
  String get sleepIdealRange => 'İdeal aralık';

  @override
  String sleepIdealValue(int low, int high) {
    return 'İdeal %$low–$high';
  }

  @override
  String get sleepPattern => 'Uyku örüntüsü';

  @override
  String get sleepInBed => 'Yatakta kalma süresi';

  @override
  String get sleepEfficiency => 'Uyku verimliliği';

  @override
  String get sleepLatency => 'Uykuya dalma süresi';

  @override
  String get sleepDebt => 'Uyku borcu';

  @override
  String get sleepNoDebt => 'Yok';

  @override
  String get sleepDuringHeartRate => 'Uyku sırasında nabız';

  @override
  String get sleepDuringSpo2 => 'Uyku sırasında kan oksijeni';

  @override
  String get sleepDuringHrv => 'Uyku sırasında HRV';

  @override
  String get sleepNaps => 'Kısa şekerlemeler';

  @override
  String get sleepNoNaps => 'Kısa şekerleme yok';

  @override
  String sleepSummaryDebt(String duration, String debt) {
    return 'Bu uykuda $duration uyudunuz; günlük 8 saatlik ihtiyacınıza göre $debt uyku borcunuz var.';
  }

  @override
  String sleepSummaryEnough(String duration) {
    return 'Bu uykuda $duration uyudunuz; günlük ihtiyacınızı karşıladınız.';
  }

  @override
  String get sleepSummaryLowDeep =>
      'Derin uykunuz önerilen aralığın altında; akşam kafein ve ağır yemekten kaçınmak yardımcı olabilir.';

  @override
  String sleepSummaryLowEfficiency(int value) {
    return 'Yatakta uyanık geçen süre uzun; uyku verimliliğiniz %$value.';
  }

  @override
  String get sleepSummaryNote =>
      'Bilekliğin ölçümlerinden uygulamanın kendi değerlendirmesidir; tıbbi değildir.';

  @override
  String sleepStagesChart(String start, String end) {
    return 'Uyku evreleri, $start ile $end arası';
  }

  @override
  String get recoveryTitle => 'Toparlanma';

  @override
  String get recoveryExcellent => 'Mükemmel';

  @override
  String get recoveryGood => 'İyi';

  @override
  String get recoveryNormal => 'Normal';

  @override
  String get recoveryPoor => 'Zayıf';

  @override
  String get recoveryInadequate => 'Yetersiz';

  @override
  String get recoveryOptimal => 'İdeal';

  @override
  String get recoveryAssessment => 'Değerlendirme';

  @override
  String get recoveryCommentExcellent =>
      'Çok iyi toparlandınız; yoğun antrenman için uygun bir gün.';

  @override
  String get recoveryCommentGood =>
      'İyi toparlandınız; olağan antrenmanınızı yapabilirsiniz.';

  @override
  String get recoveryCommentNormal =>
      'Toparlanma orta düzeyde, hafif yorgunluk var. Hafif aktivite önerilir.';

  @override
  String get recoveryCommentPoor =>
      'Toparlanma zayıf; bugün tempoyu düşürün ve dinlenmeye öncelik verin.';

  @override
  String get recoveryCommentInadequate =>
      'Vücudunuz yeterince toparlanmadı; bugün dinlenin ve erken yatın.';

  @override
  String get recoveryHrvLow =>
      'HRV\'niz olağanın altında; vücudunuz hâlâ toparlanıyor olabilir.';

  @override
  String get recoveryRhrHigh => 'Dinlenik nabzınız olağandan yüksek.';

  @override
  String get recoveryNote =>
      'Bilekliğin ölçümlerinden uygulamanın kendi tahminidir; tıbbi değildir.';

  @override
  String get recoveryIndicators => 'Toparlanma göstergeleri';

  @override
  String get recoveryRestingHr => 'Dinlenik nabız';

  @override
  String get recoveryHrv => 'HRV';

  @override
  String get recoveryStress => 'Stres';

  @override
  String get recoverySleepScore => 'Uyku skoru';

  @override
  String recoveryUsual(String value) {
    return 'Olağan $value';
  }

  @override
  String get recoveryTrend => 'Eğilim';

  @override
  String get recoveryWeek => 'Hafta';

  @override
  String get recoveryMonth => 'Ay';

  @override
  String recoveryRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get recoveryEmpty =>
      'Toparlanma için gece HRV\'si ya da uyku verisi gerekiyor. Bilekliği bu gece takın.';

  @override
  String get recoveryTrendEmpty => 'Bu dönemde veri yok';

  @override
  String recoveryRingSemantics(String value, String level) {
    return 'Günlük toparlanma $value, $level';
  }

  @override
  String recoveryTrendSemantics(String range, String value) {
    return '$range toparlanma eğilimi, ortalama $value';
  }

  @override
  String homeStreakSemantics(int days) {
    return '$days geçerli gün, kilometre taşları';
  }

  @override
  String get homeEnergyLabel => 'Enerji';

  @override
  String get homeEnergyHigh => 'Yüksek';

  @override
  String get homeEnergyNormal => 'Normal';

  @override
  String get homeEnergyLow => 'Düşük';

  @override
  String homeEnergyVsYesterday(String delta) {
    return 'Düne göre $delta';
  }

  @override
  String get homeEnergySame => 'Dünle aynı';

  @override
  String get homeEnergyNoCompare => 'Dünle karşılaştırma yok';

  @override
  String get homeTrainingPlan => 'Antrenman planı';

  @override
  String get homeAiCollapse => 'Daralt';

  @override
  String get homeAiExpand => 'Genişlet';

  @override
  String homeAiUpdated(String time) {
    return 'Veriler $time itibarıyla güncellendi';
  }

  @override
  String get homeAiReanalyze => 'Yeniden analiz et';

  @override
  String get homeAiNoData =>
      'Bugün için analiz edilecek veri henüz yok. Bilekliği takıp eşitleyin.';

  @override
  String homeAiLoad(String value) {
    return 'Bugünkü günlük yükünüz $value/21.';
  }

  @override
  String get navAi => 'AI analizi';

  @override
  String get planTitle => 'Bugünkü antrenman planı';

  @override
  String get planIntenseTitle => 'Yoğun antrenman';

  @override
  String get planIntenseBody =>
      '35–45 dakika tempolu koşu ya da aralıklı antrenman yapabilirsiniz.';

  @override
  String get planModerateTitle => 'Orta tempolu antrenman';

  @override
  String get planModerateBody =>
      '30–40 dakika tempolu yürüyüş, bisiklet ya da hafif koşu.';

  @override
  String get planLightTitle => 'Hafif aktivite';

  @override
  String get planLightBody => '20–30 dakika rahat yürüyüş ya da esneme.';

  @override
  String get planRestTitle => 'Dinlenme günü';

  @override
  String get planRestBody =>
      '10–15 dakika esneme ya da nefes egzersizi; yoğun antrenmandan kaçının.';

  @override
  String planZone(String range, String zone) {
    return 'Hedef nabız: $range ($zone)';
  }

  @override
  String planBasedOn(String value) {
    return 'Bugünkü toparlanmanıza ($value) göre önerilir.';
  }

  @override
  String get planNeedsData =>
      'Plan için gece HRV\'si ya da uyku verisi gerekiyor. Bilekliği bu gece takın.';

  @override
  String get planNote =>
      'Uygulamanın kendi önerisidir; rahatsızlık hissederseniz durun.';

  @override
  String get planNeedsAge =>
      'Hedef nabız için Kişisel bilgiler\'e yaşınızı girin.';

  @override
  String get bioAgeUnlockTitle => 'Biyolojik yaşınızı açın';

  @override
  String bioAgeUnlockIn(int days) {
    return '$days gün sonra kişisel biyolojik yaşınız açılır.';
  }

  @override
  String get strainVeryLow => 'Çok düşük';

  @override
  String get strainNormal => 'Normal';

  @override
  String get strainModerate => 'Orta';

  @override
  String get strainHigh => 'Yüksek';

  @override
  String get strainOverloaded => 'Aşırı yüklü';

  @override
  String get strainAiTitle => 'AI analizi';

  @override
  String get strainCommentVeryLow =>
      'Bugün genel yükünüz düşük kaldı; vücudunuz üzerinde çok az zorlanma var.';

  @override
  String get strainCommentNormal =>
      'Bugün dengeli bir yük taşıdınız; gündelik hareket iyi düzeyde.';

  @override
  String get strainCommentModerate =>
      'Bugün orta düzeyde zorlandınız; bu yük kondisyonu geliştirir.';

  @override
  String get strainCommentHigh =>
      'Bugün yüksek yük taşıdınız; iyi uyku ve sıvı ile toparlanmaya özen gösterin.';

  @override
  String get strainCommentOverloaded =>
      'Bugün vücudunuz çok yoğun zorlandı; yarın hafif bir gün planlayın ve iyi dinlenin.';

  @override
  String strainBelowOptimal(String low, String high) {
    return 'Toparlanmanıza göre bugün biraz daha hareket edebilirsiniz; size uygun yük $low–$high.';
  }

  @override
  String strainAboveOptimal(String low, String high) {
    return 'Yükünüz toparlanmanıza göre uygun aralığın ($low–$high) üstünde; dinlenmeye zaman ayırın.';
  }

  @override
  String get strainNote =>
      'Nabız, adım ve egzersiz verisinden uygulamanın kendi tahminidir; tıbbi değildir.';

  @override
  String get strainIndicators => 'Yük göstergeleri';

  @override
  String get strainSleep => 'Uyku';

  @override
  String get strainAvgHr => 'Ort. nabız';

  @override
  String get strainSteps => 'Adım';

  @override
  String get strainKcal => 'kcal';

  @override
  String get strainWorkout => 'Egzersiz';

  @override
  String get strainEmpty =>
      'Günlük yük için nabız, adım ya da egzersiz verisi gerekiyor. Bilekliği gün boyu takın.';

  @override
  String strainRingSemantics(String value, String level) {
    return 'Günlük yük $value, $level';
  }

  @override
  String strainTrendSemantics(String range, String value) {
    return '$range günlük yük eğilimi, ortalama $value';
  }

  @override
  String get strainOpen => 'Günlük yük ayrıntısı';

  @override
  String get wrTitle => 'Egzersiz raporu';

  @override
  String get wrLoad => 'Egzersiz yükü';

  @override
  String get wrAvgHr => 'Ortalama nabız';

  @override
  String get wrMaxHr => 'Maksimum nabız';

  @override
  String get wrMet => 'Metabolik eşdeğer';

  @override
  String get wrMetLight => 'Hafif aktivite';

  @override
  String get wrMetModerate => 'Kondisyonu koruma';

  @override
  String get wrMetVigorous => 'Dayanıklılığı güçlendirme';

  @override
  String get wrMetCommentLight =>
      'Hafif yoğunlukta bir egzersiz yaptınız; dolaşımı canlandırır ve toparlanmaya yardım eder.';

  @override
  String get wrMetCommentModerate =>
      'Orta yoğunlukta egzersiz yaptınız; kalp ve kas kondisyonunuzu korur.';

  @override
  String get wrMetCommentVigorous =>
      'Yüksek yoğunlukta egzersiz yaptınız. Bu tür aktiviteler nabzı hızla yükseltir; kalp-akciğer kapasitesini, kas gücünü ve dayanıklılığı belirgin biçimde artırır.';

  @override
  String get wrRecovery => 'Toparlanma';

  @override
  String wrHrChart(String unit) {
    return 'Kalp atış hızı ($unit)';
  }

  @override
  String get wrRange => 'Aralık';

  @override
  String get wrZones => 'Nabız bölgeleri';

  @override
  String get wrNote =>
      'Nabız ve kaloriden uygulamanın kendi tahminidir; tıbbi değildir.';

  @override
  String wrLoadSemantics(String value) {
    return 'Egzersiz yükü $value / 21';
  }

  @override
  String wrGaugeSemantics(String label, String value, String level) {
    return '$label $value, $level';
  }

  @override
  String wrChartSemantics(String range) {
    return 'Egzersiz boyunca nabız $range';
  }

  @override
  String get wrNoHeartRate => 'Bu egzersizde nabız ölçümü yok.';

  @override
  String get exerciseRecords => 'Egzersiz kayıtlarını görüntüle';

  @override
  String get exerciseRecordsTitle => 'Egzersiz kayıtları';

  @override
  String get exerciseMinutesUnit => 'dakika';

  @override
  String get exerciseTotalTime => 'Toplam süre';

  @override
  String get exerciseTotalCount => 'Toplam sayı';

  @override
  String get exerciseMore => 'Daha fazla';

  @override
  String get exerciseGps => 'GPS egzersizi';

  @override
  String get exerciseIndoor => 'İç mekan egzersizi';

  @override
  String get exerciseGpsNote =>
      'Rota kaydı henüz yok; mesafe bileklikten gelir.';

  @override
  String get exerciseGpsOff => 'GPS sinyali kullanılmıyor';

  @override
  String get exerciseGo => 'GO';

  @override
  String exerciseGoSemantics(String sport) {
    return '$sport egzersizini başlat';
  }

  @override
  String get exerciseResume => 'Dön';

  @override
  String get exerciseGoal => 'Hedef';

  @override
  String get exerciseGoalNone => 'Hedef yok';

  @override
  String get exerciseGoalTitle => 'Süre hedefi';

  @override
  String get exerciseSportTitle => 'Spor türü';

  @override
  String liveGoal(String value) {
    return 'Hedef: $value';
  }

  @override
  String get liveGoalReached => 'Hedef tamamlandı';

  @override
  String get locationTitle => 'Konum paylaşımı';

  @override
  String get locationBanner => 'Konumunuz paylaşılıyor';

  @override
  String locationViewers(String names) {
    return 'Konumunuzu görenler: $names';
  }

  @override
  String get locationOff => 'Konumunuz kimseyle paylaşılmıyor.';

  @override
  String get locationOffShort => 'Kapalı';

  @override
  String locationLastSent(String time) {
    return 'Son gönderim: $time';
  }

  @override
  String get locationWaiting => 'Konum alınıyor…';

  @override
  String get locationStart => 'Paylaşımı aç';

  @override
  String get locationChoose => 'Kişileri seç';

  @override
  String get locationStop => 'Paylaşımı durdur';

  @override
  String get locationNeedsGroup =>
      'Konum paylaşmak için önce bir grup kurun ya da bir gruba katılın.';

  @override
  String get locationSharedWithMe => 'Sizinle paylaşanlar';

  @override
  String get locationNoneShared => 'Henüz kimse konumunu sizinle paylaşmıyor.';

  @override
  String locationUpdated(String time) {
    return 'Son konum: $time';
  }

  @override
  String get locationMe => 'Ben';

  @override
  String get locationNote =>
      'Konumunuz yalnızca seçtiğiniz kişilere ve yalnızca uygulama açıkken gönderilir. Paylaşım varsayılan olarak kapalıdır; istediğiniz an durdurabilirsiniz.';

  @override
  String get locationSheetTitle => 'Konumumu kimler görsün?';

  @override
  String get locationWholeGroup => 'Tüm grup';

  @override
  String get locationNoMembers => 'Bu grupta henüz katılmış kimse yok.';

  @override
  String get locationSave => 'Kaydet';

  @override
  String get locationProblemServiceOff => 'Telefonun konum hizmeti kapalı.';

  @override
  String get locationProblemDenied => 'Konum izni verilmedi.';

  @override
  String get locationProblemDeniedForever =>
      'Konum izni kapalı; telefon ayarlarından açabilirsiniz.';

  @override
  String get locationProblemFailed =>
      'Konum alınamadı; biraz sonra yeniden denenecek.';

  @override
  String get privacyLocationTitle => 'Konum';

  @override
  String get privacyLocationBody =>
      'Konum paylaşımı varsayılan olarak kapalıdır. Açarsanız telefonunuzun konumu yalnızca sizin seçtiğiniz grup üyelerine, yalnızca uygulama açıkken ve birkaç dakikada bir gönderilir; son konum ve zamanı dışında konum geçmişi tutulmaz. Paylaşım açıkken uygulamanın her ekranında bir gösterge görünür ve paylaşımı Profil > Sağlık topluluğu > Konum paylaşımı bölümünden istediğiniz an durdurabilirsiniz.';

  @override
  String get asstName => 'Vita';

  @override
  String get asstTitle => 'Vita · Sağlık asistanı';

  @override
  String get asstTagline => 'Küçük adımlar, büyük fark';

  @override
  String get asstHello => 'Merhaba, ben';

  @override
  String get asstIntro => 'Sorularınızı verilerinize bakarak yanıtlarım.';

  @override
  String get asstInputHint => 'Mesaj yazın…';

  @override
  String get asstSend => 'Gönder';

  @override
  String get asstTyping => 'Vita yazıyor';

  @override
  String get asstOffline =>
      'Çevrimdışı: yanıtlar telefonunuzda, kurallarla hazırlanır.';

  @override
  String get asstOnline =>
      'Yapay zeka bağlı: sorunuz ve özet sayılar takma kimlikle sunucumuza gider.';

  @override
  String get asstNote =>
      'Vita tıbbi teşhis koymaz ve ilaç önermez. Acil bir durumda 112\'yi arayın.';

  @override
  String get asstSuggestReport => 'Bugünün sağlık raporunu hazırlar mısın?';

  @override
  String get asstSuggestTraining =>
      'Sağlık durumuma göre bir antrenman programı önerir misin?';

  @override
  String get asstSuggestSleep => 'Dün gece uykum nasıldı?';

  @override
  String get asstSuggestHeart => 'Kalbim ve EKG\'m nasıl?';

  @override
  String get asstGreeting =>
      'Merhaba! Ben Vita, sağlık asistanınız. Uykunuz, nabzınız, toparlanmanız, günlük yükünüz, stresiniz, EKG kayıtlarınız, biyolojik yaşınız, adımlarınız ve egzersizleriniz hakkında sorabilirsiniz.';

  @override
  String get asstThanks => 'Rica ederim! Başka bir sorunuz olursa buradayım.';

  @override
  String get asstUnknown =>
      'Bunu tam anlayamadım. Şunları sorabilirsiniz: uykum nasıldı, bugünün raporu, nabzım, toparlanmam, yüküm, stresim, EKG\'m, biyolojik yaşım, adımlarım ya da bana uygun antrenman.';

  @override
  String get asstEmergency =>
      'Anlattığınız belirtiler acil olabilir. Hemen 112\'yi arayın ya da en yakın acil servise gidin. Bileklik ve bu uygulama acil bir durumu değerlendiremez.';

  @override
  String get asstNoDiagnosis =>
      'Teşhis koyamam, ilaç ya da doz öneremem; bunun için hekiminize danışın. Verilerinizde gördüklerimi anlatabilirim.';

  @override
  String get asstNoData =>
      'Bu konuda henüz yeterli veri yok. Bilekliği takıp eşitledikçe daha çok şey söyleyebilirim.';

  @override
  String asstSleep(String start, String end, String duration) {
    return 'Dün gece $start–$end arasında $duration uyudunuz.';
  }

  @override
  String asstSleepScore(String score) {
    return 'Uyku skorunuz $score/100.';
  }

  @override
  String asstSleepEfficiency(String value) {
    return 'Yatakta geçen sürenin %$value kadarı uykuyla geçti.';
  }

  @override
  String asstSleepDebt(String duration) {
    return 'İhtiyacınızın $duration altında uyudunuz; bu akşam biraz erken yatmayı deneyin.';
  }

  @override
  String get asstSleepGood =>
      'Uyku süreniz önerilen 7–9 saat aralığında; böyle devam edin.';

  @override
  String asstRecovery(String score, String level) {
    return 'Bugünkü toparlanmanız $score/100 ($level).';
  }

  @override
  String asstHrv(String value, String baseline) {
    return 'Gece HRV\'niz $value ms; 14 günlük olağanınız $baseline ms.';
  }

  @override
  String asstRestingHr(String value, String baseline) {
    return 'Dinlenik nabzınız $value atım/dk; olağanınız $baseline atım/dk.';
  }

  @override
  String asstHeart(String avg, String min, String max) {
    return 'Bugün ortalama nabzınız $avg atım/dk; en düşük $min, en yüksek $max.';
  }

  @override
  String asstEcg(String date, String result) {
    return 'Son EKG kaydınız ($date): $result.';
  }

  @override
  String get asstEcgNormal => 'düzenli ritim, belirgin bir bulgu yok';

  @override
  String get asstEcgFlagged =>
      'dikkat edilmesi gereken bir bulgu var; kaydı hekiminize göstermenizi öneririm';

  @override
  String get asstEcgUnknown => 'kayıt değerlendirme için yeterli değil';

  @override
  String get asstEcgNone =>
      'Henüz EKG kaydınız yok. Sağlık sekmesindeki EKG ekranından bir kayıt alabilirsiniz.';

  @override
  String get asstEcgNote =>
      'EKG değerlendirmesi otomatik bir ön değerlendirmedir, tanı değildir.';

  @override
  String asstStrain(String value, String low, String high) {
    return 'Bugünkü yükünüz $value/21; toparlanmanıza göre ideal aralık $low–$high.';
  }

  @override
  String asstStrainPlain(String value) {
    return 'Bugünkü yükünüz $value/21.';
  }

  @override
  String asstStress(String value) {
    return 'Bugün ortalama stres düzeyiniz $value/100.';
  }

  @override
  String get asstStressTip =>
      'Gün içinde birkaç dakikalık yavaş nefes egzersizi ve kısa yürüyüşler stresi azaltmaya yardımcı olabilir.';

  @override
  String asstSteps(String steps, String goal) {
    return 'Bugün $steps adım attınız; günlük hedef $goal.';
  }

  @override
  String asstStepsLeft(String left) {
    return 'Hedefe $left adım kaldı; kısa bir yürüyüş yeter.';
  }

  @override
  String get asstStepsDone => 'Günlük adım hedefinizi tamamladınız, tebrikler!';

  @override
  String asstBioAge(String bio, String age) {
    return 'Biyolojik yaşınız $bio, takvim yaşınız $age.';
  }

  @override
  String get asstBioYounger =>
      'Verileriniz yaşıtlarınıza göre daha genç bir tablo gösteriyor.';

  @override
  String get asstBioOlder =>
      'Düzenli uyku ve daha çok hareket bu farkı kapatmaya yardımcı olabilir.';

  @override
  String asstBioCollecting(String days) {
    return 'Biyolojik yaş raporu için veri toplanıyor: $days/21 gün.';
  }

  @override
  String get asstBioNeedsAge => 'Biyolojik yaş için profilde yaşınızı girin.';

  @override
  String asstWorkouts(String count, String duration) {
    return 'Son 7 günde $count egzersiz yaptınız, toplam $duration.';
  }

  @override
  String get asstTrainingHigh =>
      'Toparlanmanız yüksek, bugün yoğun bir antrenman uygun. Örnek: 10 dk ısınma, 3 dk yavaş aralarla 4 × 4 dk tempolu koşu ya da bisiklet (nabız bölgesi 3–4), 10 dk soğuma.';

  @override
  String get asstTrainingMid =>
      'Toparlanmanız orta düzeyde: bugün 30–45 dk orta tempolu yürüyüş, bisiklet ya da hafif koşu (nabız bölgesi 2) iyi olur.';

  @override
  String get asstTrainingLow =>
      'Toparlanmanız düşük: bugün dinlenmeye öncelik verin. 20–30 dk hafif yürüyüş ya da esneme yeterli.';

  @override
  String get asstTrainingUnknown =>
      'Toparlanmanız henüz hesaplanamadı; 30 dk orta tempolu yürüyüşle başlayın, nasıl hissettiğinize göre artırın.';

  @override
  String asstTrainingWeek(String duration) {
    return 'Haftalık hedef en az 150 dk orta yoğunlukta hareket; son 7 günde $duration yaptınız.';
  }

  @override
  String get asstTrainingSafety =>
      'Göğüs ağrısı, baş dönmesi ya da olağandışı nefes darlığı olursa hemen durun.';

  @override
  String asstReportIntro(String date) {
    return '$date için özetiniz:';
  }

  @override
  String get asstFailed =>
      'Sunucuya ulaşılamadı; bu yanıt telefonda hazırlandı.';

  @override
  String get privacyAiTitle => 'Yapay zeka';

  @override
  String get privacyAiBody =>
      'Yapay zeka raporu ve sağlık asistanı Vita varsayılan olarak telefonda, kurallarla çalışır; veri dışarı gitmez. Yapay zeka rızası verirseniz rapor için haftalık özetler, asistan için de sorunuz, son mesajlarınız ve günün özet sayıları (uyku süresi, toparlanma, yük, nabız ortalaması, stres, adım, EKG ön değerlendirmesinin sonucu, yaş) takma kimliğinizle portalımıza gönderilir ve portal bunları yanıt üretmek için Anthropic\'in Claude yapay zeka hizmetine (ABD) iletir. Adınız, kimlik numaranız, cihaz adresiniz ve ham ölçümler gönderilmez. Rızayı istediğiniz an yapay zeka raporu ekranından geri alabilirsiniz. Yapay zeka teşhis koymaz ve ilaç önermez.';

  @override
  String get homeNightMore => 'Daha fazla bilgi';

  @override
  String get bedtimeTitle => 'Yatma düzeni';

  @override
  String get bedtimeWindDown => 'Sakinleşme zamanı';

  @override
  String get bedtimeWindDownBody =>
      'Günün işi bitti. Işığı azaltın, telefonu uzağa koyun ve bedeninizin yavaşlamasına izin verin. Burnunuzdan yavaşça nefes alın, ağzınızdan daha da yavaş verin. Gerisini geceye bırakın.';

  @override
  String get bedtimeChartTitle => 'Yatma saati';

  @override
  String get bedtimeIdeal => 'İdeal yatma saati';

  @override
  String get bedtimeIdealRange => 'İdeal aralık';

  @override
  String bedtimeRangeValue(String time, int minutes) {
    return '$time ±$minutes dk';
  }

  @override
  String get bedtimeOnTrack => 'Uygun';

  @override
  String get bedtimeOff => 'Sapma';

  @override
  String bedtimeWeekSummary(int count, int total) {
    return 'İdeal aralıkta yatılan gece: $count/$total';
  }

  @override
  String get bedtimeEmpty =>
      'Bu hafta yatış kaydı yok. Bilekliği gece takın; uykunuz kaydedilince yatma saatiniz burada görünür.';

  @override
  String bedtimePointSemantics(String day, String time, String status) {
    return '$day: $time, $status';
  }

  @override
  String get bedtimeTipTitle => 'İstikrarlı bir yatma saati nasıl bulunur';

  @override
  String get bedtimeTipBody =>
      'Her akşam aşağı yukarı aynı saatte yatmak iç saatinizin düzene girmesine yardım eder. İdeal aralıkta uyuduğunuz gecelerin ertesinde toparlanma genellikle daha iyidir. Düzeniniz birkaç gecedir kaydıysa yatış saatinizi her akşam 15-30 dakika öne alarak yavaş yavaş geri dönün.';

  @override
  String get milestonesTitle => 'Kilometre taşları';

  @override
  String get milestonesDaysWorn => 'Takılan gün';

  @override
  String get milestonesKeepGoing => 'Böyle devam edin, yeni rozet yolda.';

  @override
  String get milestonesStart =>
      'Bilekliği gece takın; 4 saatlik ana uyku 1 gün sayılır.';

  @override
  String get milestonesThisMonth => 'Bu ay';

  @override
  String get milestonesThisYear => 'Bu yıl';

  @override
  String milestonesProgress(int done, int left, String badge) {
    return 'Geçerli gün: $done. “$badge” rozetine $left gün kaldı.';
  }

  @override
  String get milestonesProgressHint => 'Her gece takın, yeni rozetler açılsın.';

  @override
  String get milestonesAllDone => 'Tüm rozetleri açtınız. Harika bir istikrar!';

  @override
  String milestonesRun(int days) {
    return 'Üst üste $days gün';
  }

  @override
  String get milestonesCalendar => 'Takma takvimi';

  @override
  String get milestonesValid => 'Sayıldı';

  @override
  String get milestonesInvalid => 'Sayılmadı';

  @override
  String milestonesDayValid(String date) {
    return '$date, sayıldı';
  }

  @override
  String milestonesDayInvalid(String date) {
    return '$date, sayılmadı';
  }

  @override
  String get milestonesPrevMonth => 'Önceki ay';

  @override
  String get milestonesNextMonth => 'Sonraki ay';

  @override
  String get milestonesBadges => 'Rozetler';

  @override
  String milestonesBadgeDays(int days) {
    return '$days geçerli gün';
  }

  @override
  String milestonesBadgeOpen(String badge, int days) {
    return '$badge, $days geçerli gün, açıldı';
  }

  @override
  String milestonesBadgeLocked(String badge, int days) {
    return '$badge, $days geçerli gün, kilitli';
  }

  @override
  String get milestoneBadge3 => 'İlk adım';

  @override
  String get milestoneBadge7 => 'İlk hafta';

  @override
  String get milestoneBadge14 => 'Alışkanlık';

  @override
  String get milestoneBadge21 => 'Ritim';

  @override
  String get milestoneBadge30 => 'Bir ay';

  @override
  String get milestoneBadge60 => 'İstikrar';

  @override
  String get milestoneBadge75 => 'Kararlılık';

  @override
  String get milestoneBadge100 => 'Yüz gün';

  @override
  String get milestoneBadge180 => 'Yarım yıl';

  @override
  String get milestoneBadge365 => 'Bir yıl';

  @override
  String get milestoneBadge500 => 'Beş yüz';

  @override
  String get milestoneBadge1000 => 'Bin gün';

  @override
  String get milestonesRules => 'Takma kuralları';

  @override
  String get milestonesRuleLead =>
      'Ana uykuda en az 4 saat takılı kalırsa 1 geçerli gün sayılır.';

  @override
  String get milestonesRule1 =>
      'Gece nabzı ve HRV; toparlanmayı, biyolojik yaşı ve diğer sağlık yorumlarını besler. Gün arttıkça sonuçlar daha güvenilir olur.';

  @override
  String get milestonesRule2 =>
      'Düzenli takarsanız sağlık profiliniz netleşir.';

  @override
  String get milestonesRule3 =>
      'Bir günü kaçırırsanız o gün sayılmaz; biriken günleriniz silinmez.';

  @override
  String get homeBodyEntry => 'Kilo ve vücut ölçümü ekle';

  @override
  String get homeDeviceTooltip => 'Bileklik ayrıntıları';

  @override
  String get homePairTooltip => 'Bileklik eşleştir';

  @override
  String get pairIntroNoteTitle => 'Not';

  @override
  String get pairIntroNote =>
      'Bilekliği şarj aletine takın; şarj olunca uyanır. Sonra “Aramayı başlat”a dokunun.';

  @override
  String get pairSearchingTitle => 'Bileklik aranıyor';

  @override
  String pairFoundCount(int count) {
    return '$count cihaz bulundu';
  }

  @override
  String get pairScanAgain => 'Yeniden ara';

  @override
  String get personalPhotoChange => 'Profil resmini değiştir';

  @override
  String get personalPhotoGallery => 'Galeriden seç';

  @override
  String get personalPhotoCamera => 'Fotoğraf çek';

  @override
  String get personalPhotoRemove => 'Resmi kaldır';

  @override
  String get personalPhotoFailed => 'Fotoğraf alınamadı.';

  @override
  String get personalPhotoNote => 'Resim yalnızca bu telefonda saklanır.';

  @override
  String get personalNickname => 'Takma ad';

  @override
  String get personalBirthDate => 'Doğum tarihi';

  @override
  String get personalSex => 'Cinsiyet';

  @override
  String get personalAdd => 'Ekle';

  @override
  String personalHeightValue(int cm) {
    return '$cm cm';
  }

  @override
  String get personalAccount => 'Hesap';

  @override
  String personalAccountPortal(String id) {
    return 'Portal · $id';
  }

  @override
  String get personalAccountLocal => 'Yalnızca bu telefonda';

  @override
  String get personalDelete => 'Hesabı sil';

  @override
  String get personalDeleteWarning =>
      'Silindikten sonra geri alınamaz, lütfen dikkatli olun.';

  @override
  String get personalSignOut => 'Çıkış yap';

  @override
  String get personalDeviceSaveFailed =>
      'Telefona kaydedildi; bilekliğe yazılamadı.';

  @override
  String get signOutTitle => 'Çıkış yapılsın mı?';

  @override
  String signOutBody(String email) {
    return 'Bu telefonda hesabınızdan çıkılır ve bileklik bağlantısı kesilir. Ölçümleriniz silinmez. Hesabınıza dönmek için ilk açılış ekranında $email ile giriş yapın.';
  }

  @override
  String get deleteAccountTitle => 'Hesabınız silinsin mi?';

  @override
  String get deleteAccountBody =>
      'Bu telefondaki tüm ölçümler, EKG kayıtları, kişisel bilgiler ve ayarlar silinir, bileklik eşleşmesi kaldırılır. Hekim, kurum ve aile paylaşımlarınız biter; portaldaki hesabınız ve verileriniz silinir. Erişim kayıtları yasal yükümlülük nedeniyle tutulur. Bu işlem geri alınamaz.';

  @override
  String deleteAccountType(String word) {
    return 'Onaylamak için $word yazın';
  }

  @override
  String get deleteAccountWord => 'SİL';

  @override
  String get deleteAccountButton => 'Kalıcı olarak sil';

  @override
  String get deleteAccountFailed =>
      'Portala ulaşılamadı; hiçbir şey silinmedi. İnternet bağlantınızı kontrol edip yeniden deneyin.';

  @override
  String get emailRow => 'E-posta';

  @override
  String get emailTitle => 'E-postayla kayıt';

  @override
  String get emailIntro =>
      'E-postanızı hesabınıza bağlayın. Telefonunuzu değiştirirseniz bu adrese gelen kodla hesabınıza girersiniz; şifre gerekmez. Adres yalnızca kod göndermek için kullanılır.';

  @override
  String get emailField => 'E-posta adresi';

  @override
  String get emailSend => 'Kod gönder';

  @override
  String emailCodeSent(String email) {
    return '$email adresine 6 haneli bir kod gönderdik. Kod 15 dakika geçerli.';
  }

  @override
  String get emailCodeField => '6 haneli kod';

  @override
  String get emailVerify => 'Doğrula';

  @override
  String get emailResend => 'Kodu yeniden gönder';

  @override
  String get emailChangeAddress => 'Adresi değiştir';

  @override
  String get emailInvalid => 'Geçerli bir e-posta adresi yazın.';

  @override
  String get emailInUse => 'Bu e-posta başka bir hesaba bağlı.';

  @override
  String get emailTooSoon => 'Yeni kod için yarım dakika kadar bekleyin.';

  @override
  String get emailWrongCode => 'Kod yanlış ya da süresi doldu.';

  @override
  String get emailOffline =>
      'Portala ulaşılamadı. İnternet bağlantınızı kontrol edip yeniden deneyin.';

  @override
  String get emailLinked => 'Hesabınıza bağlı e-posta';

  @override
  String get emailVerifiedBadge => 'Doğrulandı';

  @override
  String get emailLinkedInfo =>
      'Yeni bir telefonda ilk açılışta “E-postayla giriş yap”a dokunun ve bu adrese gelen kodu girin.';

  @override
  String get emailRemove => 'E-postayı kaldır';

  @override
  String get emailRemoveTitle => 'E-posta kaldırılsın mı?';

  @override
  String get emailRemoveBody =>
      'Kaldırırsanız başka bir telefondan e-postayla giremezsiniz. Kurtarma kodunuz yine çalışır.';

  @override
  String get emailDone => 'E-postanız doğrulandı.';

  @override
  String emailDemoHint(String code) {
    return 'Demo sürümü: e-posta gönderilmez, kod $code.';
  }

  @override
  String get emailLoginTitle => 'E-postayla giriş yap';

  @override
  String get emailLoginIntro =>
      'Hesabınıza bağlı e-postayı yazın, giriş kodu gönderelim. Hekim, kurum ve aile bağlantılarınız bu telefona gelir. Ölçümler eski telefondan taşınmaz; bileklikte kalanlar bağlanınca alınır.';

  @override
  String emailLoginSent(String email) {
    return 'Bu adres bir hesaba bağlıysa $email adresine 6 haneli bir kod gönderdik.';
  }

  @override
  String get emailLoginButton => 'Giriş yap';

  @override
  String get emailLoginDone => 'Hesabınız bu telefona alındı.';

  @override
  String get emailLoginLink => 'Hesabım var: e-postayla giriş yap';

  @override
  String get signOutNeedsEmailTitle => 'Önce e-posta bağlayın';

  @override
  String get signOutNeedsEmailBody =>
      'Çıkış yaptıktan sonra hesabınıza yalnızca e-postayla dönebilirsiniz. Hesabınıza henüz e-posta bağlı değil.';

  @override
  String get signOutLinkEmail => 'E-posta bağla';

  @override
  String get welcomeTagline => 'Bileklik verileriniz tek yerde, güvende.';

  @override
  String get welcomeStart => 'Başla';

  @override
  String get newAccountTitle => 'Yeni hesap açılsın mı?';

  @override
  String newAccountBody(String email) {
    return '$email hesabının bu telefondaki ölçümleri, kişisel bilgileri ve bileklik eşleşmesi silinir. Portaldaki hesap kalır; e-postayla yeniden girebilirsiniz.';
  }

  @override
  String get newAccountConfirm => 'Yeni hesap aç';

  @override
  String get emailLoginOtherAccount =>
      'Başka bir hesaba girildi; önceki hesabın bu telefondaki verileri silindi.';

  @override
  String get setupTitle => 'Sizi tanıyalım';

  @override
  String get setupHint =>
      'Kalori, nabız bölgeleri ve biyolojik yaş bu bilgilerle size göre hesaplanır. Hepsi isteğe bağlıdır ve yalnızca bu telefonda saklanır.';

  @override
  String get setupChooseDate => 'Tarih seç';

  @override
  String get setupLaterNote =>
      'İstediğiniz zaman Profil > Kişisel bilgiler\'den değiştirebilirsiniz.';

  @override
  String get setupSave => 'Kaydet ve başla';

  @override
  String get setupSkip => 'Şimdi değil';
}
