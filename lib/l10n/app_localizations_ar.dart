// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get aboutDescription =>
      'يعرض تطبيق Bileklik قياسات سوار تخطيط القلب JCV8 على هاتفك.';

  @override
  String get aboutLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String get aboutMedical =>
      'هذا التطبيق ليس جهازًا طبيًا؛ استشر طبيبك للتشخيص والعلاج. قيم ضغط الدم تقديرية.';

  @override
  String get aboutPrivacy =>
      'تبقى قياساتك على هذا الهاتف. عند إضافة المشاركة، ستقرر أنت من يرى ماذا.';

  @override
  String aboutVersion(Object version) {
    return 'الإصدار $version';
  }

  @override
  String get accountCodeCopied => 'تم نسخ رمز الاسترداد';

  @override
  String get accountCopy => 'نسخ';

  @override
  String get accountEraseButton => 'حذف';

  @override
  String get accountEraseConfirmTitle => 'هل تريد حذف بيانات البوابة؟';

  @override
  String get accountEraseInfo =>
      'تُحذف جميع القياسات المرفوعة إلى البوابة وتنتهي جميع مشاركاتك. تبقى البيانات على هاتفك. تُحفظ سجلات الوصول بسبب التزامات قانونية.';

  @override
  String get accountEraseTitle => 'حذف بياناتي في البوابة';

  @override
  String accountErased(int count) {
    return 'تم حذف $count من القياسات من البوابة.';
  }

  @override
  String get accountMenuSubtitle => 'رمز الاسترداد، استعادة الحساب';

  @override
  String get accountRecoveryInfo =>
      'إذا غيّرت هاتفك أو حذفت التطبيق، يعيد لك هذا الرمز اتصالاتك بالأطباء والمؤسسات. اكتبه في مكان آمن ولا تشاركه مع أحد.';

  @override
  String get accountRecoveryTitle => 'رمز الاسترداد';

  @override
  String get accountRenew => 'إنشاء رمز جديد';

  @override
  String get accountRenewConfirmBody => 'لن يعمل الرمز القديم بعد الآن.';

  @override
  String get accountRenewConfirmTitle => 'هل تريد إنشاء رمز جديد؟';

  @override
  String get accountRestoreButton => 'استعادة';

  @override
  String get accountRestoreConfirm => 'هل تريد استعادة الحساب؟';

  @override
  String get accountRestoreField => 'رمز الاسترداد';

  @override
  String get accountRestoreInfo =>
      'أدخل رمز الاسترداد من هاتفك القديم. سيحل حسابك القديم محل حساب البوابة على هذا الهاتف.';

  @override
  String get accountRestoreInvalid => 'الرمز غير صالح أو تم استخدامه من قبل.';

  @override
  String get accountRestoreTitle => 'استعادة حسابي';

  @override
  String get accountRestored => 'تمت استعادة حسابك.';

  @override
  String get accountTitle => 'حساب البوابة';

  @override
  String get achFirstEcg => 'أول تخطيط للقلب';

  @override
  String get achFirstEcgText => 'سجلت أول تخطيط للقلب.';

  @override
  String get achFirstSync => 'الخطوة الأولى';

  @override
  String get achFirstSyncText => 'وصلت أولى القياسات من السوار.';

  @override
  String get achGoalStreak7 => 'أسبوع بلا انقطاع';

  @override
  String get achGoalStreak7Text => 'بلوغ هدف الخطوات 7 أيام متتالية.';

  @override
  String get achMarathonWeek => 'أسبوع الماراثون';

  @override
  String get achMarathonWeekText => '42.2 كم في أسبوع واحد.';

  @override
  String get achSleepStreak7 => 'نوم منتظم';

  @override
  String get achSleepStreak7Text => '7 ساعات نوم على الأقل لـ7 ليالٍ متتالية.';

  @override
  String get achSteps10k => '10,000 خطوة';

  @override
  String get achSteps10kText => '10,000 خطوة في يوم واحد.';

  @override
  String get achSteps20k => '20,000 خطوة';

  @override
  String get achSteps20kText => '20,000 خطوة في يوم واحد.';

  @override
  String get achWear30 => 'مرتدٍ وفيّ';

  @override
  String get achWear30Text => 'ارتديت السوار في 30 يومًا مختلفًا.';

  @override
  String get achWorkouts10 => '10 تمارين';

  @override
  String get achWorkouts10Text => 'تسجيل 10 تمارين إجمالًا.';

  @override
  String achievementEarned(Object date) {
    return 'حُصل عليها في $date';
  }

  @override
  String get achievementProgress => 'التقدم';

  @override
  String get achievementsTitle => 'الشارات';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get allDayHeartRateFailed =>
      'تعذر حفظ الإعداد على السوار. حاول مرة أخرى.';

  @override
  String get allDayHeartRateSubtitle =>
      'عند إيقافها لا يسجّل السوار نبضك خلال اليوم.';

  @override
  String get allDayHeartRateTitle => 'متابعة النبض طوال اليوم';

  @override
  String get appTitle => 'Bileklik';

  @override
  String get autoMeasureAllDay => 'طوال اليوم';

  @override
  String get autoMeasureConnect => 'اتصال';

  @override
  String get autoMeasureDays => 'الأيام';

  @override
  String get autoMeasureEnd => 'النهاية';

  @override
  String get autoMeasureEveryDay => 'كل يوم';

  @override
  String autoMeasureEveryHours(int hours) {
    return 'كل $hours ساعة';
  }

  @override
  String autoMeasureEveryMinutes(int minutes) {
    return 'كل $minutes دقيقة';
  }

  @override
  String get autoMeasureHours => 'ساعات القياس';

  @override
  String get autoMeasureInterval => 'الفاصل الزمني';

  @override
  String get autoMeasureIntro =>
      'يقيس السوار تلقائيًا في الساعات التي تختارها. يستغرق كل قياس دقيقة واحدة؛ وكلما قصرت الفترة نفدت البطارية أسرع.';

  @override
  String get autoMeasureLoadFailed => 'تعذّرت قراءة إعدادات السوار.';

  @override
  String autoMeasureNextDay(String time) {
    return '$time (اليوم التالي)';
  }

  @override
  String get autoMeasureNoDays => 'يجب أن يبقى يوم واحد على الأقل محددًا.';

  @override
  String get autoMeasureNotConnected => 'وصّل السوار لعرض إعداداته وتغييرها.';

  @override
  String get autoMeasureOff => 'متوقف';

  @override
  String get autoMeasureRetry => 'حاول مرة أخرى';

  @override
  String get autoMeasureSameTime => 'لا يمكن أن تتطابق البداية والنهاية.';

  @override
  String get autoMeasureSaveFailed =>
      'تعذّر حفظ الإعداد في السوار. حاول مرة أخرى.';

  @override
  String get autoMeasureSleepNote =>
      'أثناء النوم يقيس السوار النبض كل 5 دقائق.';

  @override
  String get autoMeasureStart => 'البداية';

  @override
  String get autoMeasureTitle => 'القياس التلقائي';

  @override
  String autoMeasureTurnOn(String name) {
    return 'القياس التلقائي: $name';
  }

  @override
  String get bandAnxious => 'قلق';

  @override
  String get bandCalm => 'هادئ';

  @override
  String get bandGood => 'جيد';

  @override
  String get bandGreat => 'ممتاز';

  @override
  String get bandLow => 'منخفض';

  @override
  String get bandMild => 'خفيف';

  @override
  String get bandNormal => 'طبيعي';

  @override
  String get bandTense => 'متوتر';

  @override
  String get bmiNormal => 'وزن طبيعي';

  @override
  String get bmiObese => 'سمنة';

  @override
  String get bmiOver => 'زيادة الوزن';

  @override
  String get bmiUnder => 'نقص الوزن';

  @override
  String get bodyAdd => 'إضافة قياس';

  @override
  String get bodyBmiNeedsHeight => 'أدخل طولك لمعرفة مؤشر كتلة الجسم.';

  @override
  String get bodyBmiNote =>
      'مؤشر كتلة الجسم دليل عام للبالغين؛ وقد يكون مضللًا لذوي الكتلة العضلية العالية وأثناء الحمل وللأطفال.';

  @override
  String bodyChange(String change) {
    return '$change منذ القياس السابق';
  }

  @override
  String get bodyChartEmpty => 'لا قياسات في هذه الفترة.';

  @override
  String get bodyDate => 'التاريخ';

  @override
  String get bodyDelete => 'حذف';

  @override
  String bodyDeleteBody(String date) {
    return 'سيُحذف قياس $date من هذا الهاتف.';
  }

  @override
  String get bodyDeleteTitle => 'حذف القياس؟';

  @override
  String get bodyEmpty =>
      'أدخل وزنك كلما وزنت نفسك وتابع التغيّر في الرسم البياني.';

  @override
  String get bodyHeight => 'الطول';

  @override
  String get bodyHistory => 'السجل';

  @override
  String get bodyMuscleTooHigh => 'لا يمكن أن تتجاوز الكتلة العضلية الوزن';

  @override
  String get bodyNoChange => 'مثل القياس السابق';

  @override
  String get bodyNote =>
      'تُحفظ القياسات على هذا الهاتف فقط. إذا كان السوار متصلًا يُرسل وزنك إليه أيضًا لحساب السعرات.';

  @override
  String bodyOptional(String name) {
    return '$name (اختياري)';
  }

  @override
  String get bodyRange3Months => '3 أشهر';

  @override
  String bodyRangeError(String min, String max) {
    return 'يجب أن يكون بين $min و$max';
  }

  @override
  String get bodyRangeMonth => 'شهر';

  @override
  String get bodyRangeYear => 'سنة';

  @override
  String get bodySave => 'حفظ';

  @override
  String get bodySheetTitle => 'قياس جديد';

  @override
  String get bodyTitle => 'الوزن والجسم';

  @override
  String get bodyToday => 'اليوم';

  @override
  String get clock12 => '12 ساعة (ص/م)';

  @override
  String get clock24 => '24 ساعة';

  @override
  String get clockSystem => 'حسب اللغة';

  @override
  String get clockTitle => 'تنسيق الوقت';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get communityAccept => 'انضمام';

  @override
  String get communityAlertsBody =>
      'إذا انخفض أو ارتفع نبضك أو SpO2 أو ضغط الدم أو حرارة الجسم التي تشاركها لفترة طويلة، يرى أعضاء المجموعة تنبيهًا في التطبيق. التنبيه ليس تشخيصًا.';

  @override
  String get communityAlertsNeedScope =>
      'شارك أولًا النبض أو SpO2 أو ضغط الدم أو حرارة الجسم.';

  @override
  String get communityAlertsTitle => 'نبّه المجموعة في حالة طارئة';

  @override
  String get communityAnswered => 'تم الرد';

  @override
  String get communityCodeCopied => 'تم نسخ الرمز';

  @override
  String get communityCodeInvalid => 'لم يتم العثور على مجموعة بهذا الرمز.';

  @override
  String get communityCodeLabel => 'رمز المجموعة';

  @override
  String communityConsentSince(Object date) {
    return 'تاريخ الإذن: $date';
  }

  @override
  String get communityCopyCode => 'نسخ الرمز';

  @override
  String get communityDisplayName => 'اسمك الظاهر';

  @override
  String get communityDisplayNameEmpty => 'لم يُحدَّد بعد';

  @override
  String get communityDisplayNameHint => 'مثلًا: سارة';

  @override
  String get communityDisplayNameLabel => 'اسمك';

  @override
  String get communityDisplayNameNote =>
      'يراه فقط الأشخاص في مجموعاتك. يمكنك تغييره في أي وقت.';

  @override
  String get communityOffline =>
      'تعذّر الوصول إلى الخادم. ستُحدَّث المجموعات والدعوات عند عودة الاتصال بالإنترنت.';

  @override
  String get communityShareCode => 'مشاركة';

  @override
  String communityShareCodeText(Object code) {
    return 'انضم إلى مجموعتي الصحية في Bileklik: في التطبيق، اذهب إلى الملف الشخصي > مجتمع الصحة > الانضمام برمز وأدخل $code.';
  }

  @override
  String get communityCreate => 'إنشاء';

  @override
  String get communityCreateGroup => 'إنشاء مجموعة جديدة';

  @override
  String get communityDecline => 'رفض';

  @override
  String get communityDelete => 'حذف المجموعة';

  @override
  String communityDeleteConfirm(Object group) {
    return 'سيتم حذف «$group» وتنتهي كل المشاركات فيها.';
  }

  @override
  String get communityGroupName => 'اسم المجموعة';

  @override
  String get communityGroupNameHint => 'مثلًا: عائلتي';

  @override
  String get communityInvite => 'دعوة عضو';

  @override
  String communityInviteCodeBody(Object name) {
    return 'شارك هذا الرمز مع $name. يمكنه الانضمام من مجتمع الصحة > الانضمام برمز.';
  }

  @override
  String get communityInviteCodeTitle => 'رمز الدعوة';

  @override
  String get communityInviteName => 'اسم الشخص المدعو';

  @override
  String get communityInviteSend => 'دعوة';

  @override
  String get communityJoinWithCode => 'الانضمام برمز';

  @override
  String get communityJoinedEmpty => 'يمكنك الانضمام بدعوة أو برمز مجموعة.';

  @override
  String get communityJoinedGroups => 'المجموعات التي انضممت إليها';

  @override
  String communityJoinedMessage(Object group) {
    return 'انضممت إلى «$group».';
  }

  @override
  String get communityLeave => 'مغادرة المجموعة';

  @override
  String communityLeaveConfirm(Object group) {
    return 'عند مغادرة «$group» لن يرى أعضاؤها بياناتك المشتركة بعد الآن.';
  }

  @override
  String communityMemberCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضوًا',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا أعضاء',
    );
    return '$_temp0';
  }

  @override
  String get communityMembers => 'الأعضاء';

  @override
  String get communityMessages => 'الرسائل';

  @override
  String get communityMessagesEmpty => 'لا توجد رسائل بعد.';

  @override
  String communityMsgInvite(Object name, Object group) {
    return 'دعاك $name إلى مجموعة «$group».';
  }

  @override
  String communityMsgJoined(Object name, Object group) {
    return 'انضم $name إلى مجموعة «$group».';
  }

  @override
  String get communityMyGroups => 'مجموعاتي';

  @override
  String get communityMyGroupsEmpty =>
      'ليست لديك مجموعة بعد. أنشئ مجموعة وادعُ عائلتك.';

  @override
  String get communityMyShareNote =>
      'يراها أعضاء هذه المجموعة فقط. لا تتم مشاركة أي شيء حتى تقوم بتفعيله.';

  @override
  String get communityMyShareTitle => 'ما تشاركه مع هذه المجموعة';

  @override
  String get communityOwner => 'المالك';

  @override
  String communityOwnerName(Object name) {
    return 'المالك: $name';
  }

  @override
  String get communityPending => 'الدعوة قيد الانتظار';

  @override
  String get communityPrivacyNote =>
      'تُشارَك بياناتك الصحية فقط مع المجموعات التي تختارها وبالأنواع التي تحددها. يمكنك سحب الإذن في أي وقت.';

  @override
  String get communityRemoveMember => 'إزالة من المجموعة';

  @override
  String communityShares(Object types) {
    return 'يشارك: $types';
  }

  @override
  String get communitySharesNothing => 'لا يشارك أي شيء بعد';

  @override
  String get communityUnnamedMember => 'عضو';

  @override
  String get communityYou => 'أنت';

  @override
  String get connActive => 'اتصالاتي';

  @override
  String connAgree(Object name) {
    return 'قرأت هذه المعلومات وأوافق صراحةً على مشاركة البيانات التي اخترتها مع $name للغرض المذكور أعلاه.';
  }

  @override
  String get connCodeInvalid =>
      'هذا الرمز غير صالح أو مستخدم أو منتهي الصلاحية. اطلب رمزًا جديدًا من طبيبك.';

  @override
  String get connTooManyTries =>
      'تمت تجربة رموز خاطئة كثيرة. انتظر دقيقة ثم حاول مرة أخرى.';

  @override
  String get connDemoServer =>
      'هذا الإصدار من التطبيق غير متصل بالبوابة (تجريبي). رموز بوابة الطبيب لا تعمل هنا؛ يعمل فقط الرمز التجريبي DRK482.';

  @override
  String get connDemoCode =>
      'إصدار تجريبي: هذا الرمز غير معروف. يحتاج رمز بوابة الطبيب إلى إصدار التطبيق المتصل بالبوابة.';

  @override
  String connServer(String server) {
    return 'الخادم: $server';
  }

  @override
  String connServerRestarted(int minutes) {
    return 'لم يُعثر على الرمز. أُعيد تشغيل خادم الاختبار قبل $minutes دقيقة؛ أي رمز أُنشئ قبل ذلك حُذف. أنشئ رمزًا جديدًا في البوابة.';
  }

  @override
  String get connUploadTitle => 'الإرسال إلى البوابة';

  @override
  String get connUploadNever =>
      'لم يُرسل شيء بعد. إذا لم تكن على الهاتف قياسات للمشاركة فلا يوجد ما يُرسل؛ عند اتصال السوار ومزامنته تُرسل البيانات تلقائيًا.';

  @override
  String connUploadDone(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قياسات',
      one: 'قياس واحد',
      zero: 'لا قياسات جديدة',
    );
    return 'آخر إرسال $time: $_temp0';
  }

  @override
  String get connUploadFailed =>
      'تعذر آخر إرسال. تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get connUploadBusy => 'جارٍ الإرسال…';

  @override
  String get connUploadNow => 'أرسل الآن';

  @override
  String get connConfirm => 'الموافقة والاتصال';

  @override
  String connConnected(Object name) {
    return 'تم الاتصال بـ $name.';
  }

  @override
  String get connConsentTitle => 'الموافقة الصريحة';

  @override
  String get connDisconnect => 'إزالة الاتصال';

  @override
  String connDisconnectConfirm(Object name) {
    return 'لن يتمكن $name من رؤية بياناتك الجديدة. يمكنك أن تطلب منهم حذف البيانات التي تمت مشاركتها سابقًا.';
  }

  @override
  String get connDuration => 'المدة';

  @override
  String connDurationText(Object date, Object days) {
    return 'حتى $date ($days يومًا). تتوقف المشاركة تلقائيًا عند انتهاء المدة، ويمكنك إيقافها قبل ذلك.';
  }

  @override
  String get connEmpty => 'ليست لديك اتصالات بعد.';

  @override
  String get connEnterCode => 'إدخال رمز الدعوة';

  @override
  String get connIntro =>
      'يعطيك طبيبك أو دراسة تشارك فيها رمز دعوة. عند إدخاله ترى من يطلب، وأي بيانات، ولأي مدة، ثم تقرر أنت.';

  @override
  String get connKindClinician => 'طبيب';

  @override
  String get connKindResearch => 'مؤسسة بحثية';

  @override
  String get connPurpose => 'الغرض';

  @override
  String get connQrInvalid => 'لا يحتوي رمز QR هذا على رمز دعوة.';

  @override
  String get connRequested => 'البيانات المطلوبة';

  @override
  String get connRequestedNote =>
      'اختر ما تريد مشاركته. ما لا تختاره لا تتم مشاركته.';

  @override
  String get connRights =>
      'تُعالَج بياناتك وفق قانون حماية البيانات الشخصية (KVKK). يحق لك الاطلاع على بياناتك وطلب تصحيحها أو حذفها.';

  @override
  String get connScan => 'مسح رمز QR';

  @override
  String get connScanHint =>
      'ضع رمز QR الذي حصلت عليه من طبيبك أو من مؤسسة البحث داخل الإطار.';

  @override
  String get connSelectAll => 'تحديد الكل';

  @override
  String get connServerError =>
      'تعذر الوصول إلى الخادم. تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get connShared => 'البيانات المشتركة';

  @override
  String connSharedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نوع بيانات',
      many: '$count نوعًا من البيانات',
      few: '$count أنواع بيانات',
      two: 'نوعا بيانات',
      one: 'نوع بيانات واحد',
    );
    return '$_temp0';
  }

  @override
  String connSince(Object date) {
    return 'منذ $date';
  }

  @override
  String connUntil(Object date) {
    return 'حتى $date';
  }

  @override
  String get continueButton => 'متابعة';

  @override
  String get deviceAddress => 'العنوان';

  @override
  String get deviceBattery => 'البطارية';

  @override
  String deviceBatteryValue(Object value) {
    return '$value٪';
  }

  @override
  String get deviceConnected => 'متصل';

  @override
  String get deviceDisconnect => 'قطع الاتصال';

  @override
  String get deviceDisconnected => 'غير متصل';

  @override
  String get deviceFirmware => 'إصدار البرنامج الثابت';

  @override
  String get deviceLastSync => 'آخر مزامنة';

  @override
  String get devicePairNew => 'إقران سوار آخر';

  @override
  String get deviceSectionSettings => 'إعدادات السوار';

  @override
  String get deviceStatus => 'الحالة';

  @override
  String durationHours(Object h) {
    return '$h س';
  }

  @override
  String durationHoursMinutes(Object h, Object m) {
    return '$h س $m د';
  }

  @override
  String durationMinutes(Object m) {
    return '$m د';
  }

  @override
  String ecgAverageBpm(Object bpm) {
    return 'متوسط $bpm نبضة/دقيقة';
  }

  @override
  String get ecgAverageHeartRate => 'متوسط النبض';

  @override
  String get ecgBeats => 'عدد النبضات';

  @override
  String get ecgBpm => 'نبضة/د';

  @override
  String get ecgCancel => 'إلغاء القياس';

  @override
  String get ecgConnectFirst => 'صِل السوار أولًا من الصفحة الرئيسية.';

  @override
  String ecgDetailTitle(Object date, Object time) {
    return 'تخطيط القلب · $date $time';
  }

  @override
  String get ecgDisclaimer =>
      'هذا القياس لا يغني عن التشخيص الطبي. إذا شعرت بألم في الصدر أو ضيق في التنفس أو بأنك على وشك الإغماء، فاتصل برقم الطوارئ المحلي فورًا.';

  @override
  String get ecgHowToSteps =>
      '1. ارتدِ السوار بإحكام على معصمك.\n2. اجلس وضع ذراعك على الطاولة.\n3. المس برفق القطب الموجود أعلى السوار بإصبع من يدك الأخرى.\n4. لا تتحرك ولا تتكلم لمدة 30 ثانية.';

  @override
  String get ecgHowToTitle => 'طريقة القياس';

  @override
  String get ecgKeepStill => 'أبقِ إصبعك على القطب ولا تتحرك.';

  @override
  String get ecgMeasuringTitle => 'جارٍ تسجيل تخطيط القلب';

  @override
  String get ecgMs => 'مللي ث';

  @override
  String get ecgNoHeartRate => 'تعذّر حساب النبض';

  @override
  String get ecgNoRecords => 'لا توجد تسجيلات لتخطيط القلب بعد.';

  @override
  String get ecgRange => 'النطاق';

  @override
  String ecgRangeValue(Object min, Object max) {
    return '$min-$max';
  }

  @override
  String ecgRecordHeader(Object seconds, Object perRow) {
    return 'التسجيل ($seconds ث، $perRow ث لكل سطر)';
  }

  @override
  String ecgRecordSubtitle(Object when, Object seconds) {
    return '$when · $seconds ث';
  }

  @override
  String get ecgRecordsTitle => 'التسجيلات';

  @override
  String get ecgSdnn => 'التباين (SDNN)';

  @override
  String ecgSecondsLeft(Object seconds) {
    return '$seconds ث';
  }

  @override
  String get ecgStartButton => 'ابدأ قياسًا لمدة 30 ثانية';

  @override
  String get ecgTitle => 'تخطيط القلب';

  @override
  String energyDayTitle(Object date) {
    return 'الطاقة في $date';
  }

  @override
  String get energyDrain => 'المستهلك خلال اليوم';

  @override
  String get energyEmpty =>
      'تحتاج الطاقة إلى نوم الليلة الماضية أو قياس لتقلب نبض القلب.';

  @override
  String get energyHigh => 'طاقتك مرتفعة';

  @override
  String get energyLow => 'طاقتك منخفضة؛ خصص وقتًا للراحة';

  @override
  String get energyMedium => 'طاقتك متوسطة';

  @override
  String get energyNote =>
      'تملأ مدة النوم وعمقه وتقلب نبض القلب مقارنةً بالأسبوعين الماضيين طاقتك، وتستهلكها الخطوات والتوتر خلال اليوم. هذا تقدير التطبيق وليس قياسًا طبيًا.';

  @override
  String get energyRecovery => 'التعافي';

  @override
  String energySemantics(Object score, Object level) {
    return 'الطاقة $score/100، $level';
  }

  @override
  String get energySleep => 'النوم';

  @override
  String get energyTitle => 'الطاقة';

  @override
  String get exerciseConnectFirst => 'صِل السوار من الصفحة الرئيسية أولًا.';

  @override
  String get exerciseConnectHint => 'صِل السوار لعرض التمارين السابقة.';

  @override
  String exerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تمرين',
      many: '$count تمرينًا',
      few: '$count تمارين',
      two: 'تمرينان',
      one: 'تمرين واحد',
      zero: 'لا تمارين',
    );
    return '$_temp0';
  }

  @override
  String get exerciseEmpty => 'لا توجد تمارين بعد.';

  @override
  String exerciseInProgress(Object sport) {
    return '$sport قيد التقدم';
  }

  @override
  String get exerciseLast30Days => 'آخر 30 يومًا';

  @override
  String exercisePausedAt(Object time) {
    return 'متوقف مؤقتًا · $time';
  }

  @override
  String get exerciseStart => 'ابدأ تمرينًا';

  @override
  String get exerciseThisWeek => 'هذا الأسبوع';

  @override
  String get exportEmpty => 'لا توجد سجلات للتصدير في هذه الفترة.';

  @override
  String get exportFailed => 'تعذر تجهيز الملف. حاول مرة أخرى.';

  @override
  String get exportIncludeEcg => 'تضمين تسجيلات تخطيط القلب';

  @override
  String get exportIncludeEcgNote => 'بيانات تخطيط القلب الخام تزيد حجم الملف.';

  @override
  String get exportIntro =>
      'تُجهَّز قياساتك في ملف بصيغة FHIR R4، وهي الصيغة المشتركة للأنظمة الصحية. يمكنك إرساله إلى طبيبك أو فتحه في تطبيق يقرأ هذه الصيغة.';

  @override
  String get exportPeriod => 'الفترة';

  @override
  String get exportPrivacy =>
      'يحتوي الملف على بيانات صحية. شاركه فقط مع أشخاص ومؤسسات تثق بها. لا يتضمن الملف اسمك، بل معرّفًا مستعارًا خاصًا بهذا الهاتف فقط.';

  @override
  String exportRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سجل',
      many: '$count سجلًا',
      few: '$count سجلات',
      two: 'سجلان',
      one: 'سجل واحد',
    );
    return '$_temp0';
  }

  @override
  String get exportShare => 'مشاركة الملف';

  @override
  String get exportTitle => 'تصدير بياناتي';

  @override
  String familyAlertBloodPressure(
    String name,
    String systolic,
    String diastolic,
  ) {
    return '$name: ضغط دم مرتفع جدًا ($systolic/$diastolic، تقديري)';
  }

  @override
  String familyAlertFever(String name, String value) {
    return '$name: حمى ($value)';
  }

  @override
  String familyAlertHeartRateHigh(String name, String value) {
    return '$name: نبض مرتفع (الأعلى $value نبضة/د)';
  }

  @override
  String familyAlertHeartRateLow(String name, String value) {
    return '$name: نبض منخفض (الأدنى $value نبضة/د)';
  }

  @override
  String get familyAlertNote =>
      'هذا تنبيه تلقائي وليس تشخيصًا. إذا لم تستطع الوصول إليه وكان الأمر طارئًا فاتصل برقم الطوارئ المحلي.';

  @override
  String familyAlertSpo2Low(String name, String value) {
    return '$name: انخفاض SpO2 (الأدنى $value٪)';
  }

  @override
  String familyAlertTime(String start, String end) {
    return '$start – $end';
  }

  @override
  String get familyAlertTitle => 'تنبيه عائلي';

  @override
  String feedbackDetailsValue(String version, String platform) {
    return 'الإصدار $version · $platform';
  }

  @override
  String get feedbackIncludeDetails => 'إرفاق معلومات الإصدار والجهاز';

  @override
  String get feedbackIntro =>
      'هل وجدت خطأ أو لديك اقتراح؟ اكتب لنا وسننقله إلى الفريق.';

  @override
  String get feedbackMessageHint => 'ماذا حدث، وماذا كنت تتوقع؟';

  @override
  String get feedbackMessageLabel => 'رسالتك';

  @override
  String get feedbackPrivacy =>
      'لا يتم إرسال اسمك أو هويتك أو بياناتك الصحية. يُرجى عدم كتابة معلومات شخصية.';

  @override
  String get feedbackSend => 'إرسال';

  @override
  String get feedbackThanks => 'شكرًا، تم استلام ملاحظاتك.';

  @override
  String get feedbackTopicBug => 'خطأ';

  @override
  String get feedbackTopicIdea => 'اقتراح';

  @override
  String get feedbackTopicOther => 'أخرى';

  @override
  String get healthBloodPressure => 'ضغط الدم';

  @override
  String healthBloodPressureSubtitle(Object details) {
    return 'تقديري · $details';
  }

  @override
  String get healthConnectHint => 'صِل السوار من الصفحة الرئيسية لعرض بياناتك.';

  @override
  String get healthEcg => 'تخطيط القلب';

  @override
  String healthEcgLast(Object time) {
    return 'آخر قياس · $time';
  }

  @override
  String get healthEcgPrompt => 'أجرِ قياسًا لمدة 30 ثانية';

  @override
  String healthLastSync(Object time) {
    return 'آخر تحديث $time';
  }

  @override
  String get healthNoMeasurement => 'لا توجد قياسات';

  @override
  String get healthNoRecord => 'لا توجد بيانات';

  @override
  String get healthSleep => 'النوم';

  @override
  String healthSleepLastNight(Object start, Object end) {
    return 'الليلة الماضية · $start - $end';
  }

  @override
  String healthStepsToday(Object goal) {
    return 'اليوم · الهدف $goal';
  }

  @override
  String get healthSyncTooltip => 'تحديث من السوار';

  @override
  String get healthSyncing => 'جارٍ جلب البيانات من السوار…';

  @override
  String healthWeightBmi(String bmi, String when) {
    return 'مؤشر كتلة الجسم $bmi · $when';
  }

  @override
  String get healthWeightPrompt => 'أدخل وزنك';

  @override
  String homeActiveGoal(Object minutes) {
    return 'الهدف $minutes دقيقة';
  }

  @override
  String get homeActiveTime => 'وقت النشاط';

  @override
  String get homeAverageStress => 'متوسط التوتر';

  @override
  String homeAverageStressBand(Object band) {
    return 'متوسط التوتر · $band';
  }

  @override
  String homeAverageValue(Object value) {
    return 'المتوسط $value';
  }

  @override
  String get homeBalance => 'التوازن';

  @override
  String get homeBloodOxygen => 'أكسجين الدم';

  @override
  String homeBpm(Object value) {
    return '$value نبضة/د';
  }

  @override
  String get homeCalories => 'السعرات';

  @override
  String homeChartNoData(Object title) {
    return '$title: لا توجد قياسات';
  }

  @override
  String homeChartSemantics(Object title, Object min, Object max, Object unit) {
    return '$title: الأدنى $min، الأعلى $max $unit';
  }

  @override
  String get homeConnectTooltip => 'الاتصال بالسوار';

  @override
  String get homeConnected => 'متصل';

  @override
  String homeConnectedBattery(Object percent) {
    return 'متصل · $percent٪';
  }

  @override
  String get homeConnecting => 'جارٍ الاتصال…';

  @override
  String get homeDaySummary => 'ملخص اليوم';

  @override
  String homeDeepSleep(Object duration) {
    return 'نوم عميق $duration';
  }

  @override
  String get homeDisconnectTooltip => 'قطع الاتصال';

  @override
  String get homeEcg => 'تخطيط القلب';

  @override
  String homeEcgSubtitle(Object bpm, Object seconds) {
    return '$bpm نبضة/د · $seconds ث';
  }

  @override
  String homeEcgSubtitleNoHr(Object seconds) {
    return '$seconds ث';
  }

  @override
  String get homeGoodAfternoon => 'طاب يومك';

  @override
  String get homeGoodEvening => 'مساء الخير';

  @override
  String get homeGoodMorning => 'صباح الخير';

  @override
  String get homeHeartRateHint => 'ارتدِ السوار طوال اليوم لترى معدل نبض قلبك.';

  @override
  String get homeHeartRateLabel => 'معدل نبض القلب';

  @override
  String get homeHeroEmpty => 'صِل السوار لترى نبضك.';

  @override
  String homeHeroSemantics(Object value) {
    return 'النبض $value نبضة/د';
  }

  @override
  String get homeHourlyStressSemantics => 'أعمدة التوتر لكل ساعة';

  @override
  String get homeHrvLabel => 'تقلب معدل نبض القلب';

  @override
  String get homeKcal => 'سعرة';

  @override
  String homeKm(Object value) {
    return '$value كم';
  }

  @override
  String homeLastMeasured(Object time) {
    return 'آخر قياس $time';
  }

  @override
  String get homeListSeparator => '، ';

  @override
  String get homeLive => 'مباشر';

  @override
  String get homeMeasureNow => 'قِس الآن';

  @override
  String homeMs(Object value) {
    return '$value مللي ثانية';
  }

  @override
  String get homeNextDay => 'اليوم التالي';

  @override
  String get homeNoRecord => 'لا يوجد سجل';

  @override
  String get homeNoSleepLastNight => 'لم يُسجَّل نوم الليلة الماضية';

  @override
  String get homeNoSleepPastHint =>
      'يظهر هنا ملخص الأيام التي ارتديت فيها السوار.';

  @override
  String get homeNoSleepStages => 'لا توجد مراحل نوم';

  @override
  String get homeNoSleepThisDay => 'لا يوجد سجل نوم لهذا اليوم';

  @override
  String get homeNoSleepTonightHint =>
      'ارتدِ السوار الليلة، وستجد ملخص نومك وتعافيك هنا في الصباح.';

  @override
  String get homeNotConnected => 'غير متصل';

  @override
  String homePercent(Object value) {
    return '$value٪';
  }

  @override
  String get homePickDay => 'اختر يومًا';

  @override
  String get homePrevDay => 'اليوم السابق';

  @override
  String get homeQuickActions => 'إجراءات سريعة';

  @override
  String get homeQuickHeartRate => 'قِس النبض';

  @override
  String get homeQuickSync => 'مزامنة';

  @override
  String homeRange(Object min, Object max) {
    return '$min–$max';
  }

  @override
  String get homeRecovery => 'التعافي';

  @override
  String homeRestingHr(Object value) {
    return 'نبض الراحة $value نبضة/د';
  }

  @override
  String get homeSleep => 'النوم';

  @override
  String homeSleepStageItem(Object stage, Object duration) {
    return '$stage $duration';
  }

  @override
  String homeSleepStagesSemantics(Object stages) {
    return 'مراحل النوم: $stages';
  }

  @override
  String homeSleptHrvBandSummary(Object duration, Object hrv, Object band) {
    return 'نمت $duration، وكان متوسط HRV الليلي $hrv مللي ثانية ($band).';
  }

  @override
  String homeSleptHrvSummary(Object duration, Object hrv) {
    return 'نمت $duration، وكان متوسط HRV الليلي $hrv مللي ثانية.';
  }

  @override
  String homeSleptSummary(Object duration) {
    return 'نمت $duration.';
  }

  @override
  String get homeSpo2Hint => 'ارتدِ السوار طوال اليوم لترى مستوى أكسجين دمك.';

  @override
  String get homeStartWorkout => 'ابدأ التمرين';

  @override
  String homeStepGoal(Object goal) {
    return 'الهدف: $goal خطوة';
  }

  @override
  String homeStepGoalProgress(Object percent, Object goal) {
    return '$percent٪ · الهدف $goal';
  }

  @override
  String homeStepGoalSemantics(Object steps, Object goal, Object percent) {
    return 'هدف الخطوات: $steps من $goal، $percent بالمئة';
  }

  @override
  String get homeSteps => 'الخطوات';

  @override
  String get homeStressHint =>
      'يُقاس التوتر وHRV خلال اليوم أثناء ارتداء السوار.';

  @override
  String get homeStressLevel => 'مستوى التوتر';

  @override
  String get homeStressLoad => 'عبء التوتر';

  @override
  String get homeSyncing => 'جارٍ المزامنة…';

  @override
  String get homeTimeline => 'الخط الزمني';

  @override
  String get homeTimelineEmpty =>
      'تظهر هنا تمارينك وتخطيطات القلب ونومك بترتيب الوقت.';

  @override
  String get homeTimelineSubtitle => 'سجلات اليوم';

  @override
  String get homeToday => 'اليوم';

  @override
  String homeWeekdayDate(Object weekday, Object date) {
    return '$weekday، $date';
  }

  @override
  String get homeWokeUp => 'استيقظت';

  @override
  String homeWokeUpSubtitle(Object duration, Object time) {
    return 'نوم $duration · وقت النوم $time';
  }

  @override
  String homeWorkoutSubtitle(Object duration, Object kcal) {
    return '$duration · $kcal سعرة';
  }

  @override
  String get homeYesterday => 'أمس';

  @override
  String get hpActivity => 'الخطوات والمسافة والسعرات';

  @override
  String get hpAuto => 'تُرسل البيانات الجديدة تلقائيًا بعد كل مزامنة للسوار.';

  @override
  String get hpBody => 'الوزن ونسبة الدهون ومؤشر كتلة الجسم';

  @override
  String get hpChooseTypes => 'البيانات المراد إرسالها';

  @override
  String hpConnect(Object platform) {
    return 'الاتصال بـ $platform';
  }

  @override
  String get hpConnected => 'متصل';

  @override
  String hpDenied(Object platform) {
    return 'لم يُمنح الإذن. يمكنك السماح به من إعدادات $platform.';
  }

  @override
  String get hpDisconnect => 'إيقاف الإرسال';

  @override
  String hpDisconnectNote(Object platform) {
    return 'تبقى البيانات المكتوبة في $platform؛ استخدم إعدادات $platform لحذفها.';
  }

  @override
  String get hpExportNow => 'إرسال الآن';

  @override
  String hpExported(Object records) {
    return 'تم إرسال $records';
  }

  @override
  String get hpHrv => 'تقلب نبض القلب (HRV)';

  @override
  String hpIntro(Object platform) {
    return 'تُكتب بيانات السوار في $platform، حيث يمكن لتطبيقات الصحة الأخرى في هاتفك رؤيتها. أنت تختار الأنواع التي تُرسل.';
  }

  @override
  String hpLastExport(Object time, Object records) {
    return 'آخر إرسال: $time · $records';
  }

  @override
  String get hpNever => 'لم يُرسل بعد';

  @override
  String get hpNotExported =>
      'لا يُرسل ضغط الدم لأنه تقديري. لا تقبل منصات الصحة تسجيلات تخطيط القلب من التطبيقات الأخرى.';

  @override
  String get hpNothingNew => 'لا توجد سجلات جديدة للإرسال';

  @override
  String hpPermissionNote(Object platform) {
    return 'عند المتابعة تفتح $platform شاشة الأذونات، ويمكنك الاختيار هناك أيضًا واحدًا تلو الآخر.';
  }

  @override
  String hpRecords(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سجل',
      many: '$count سجلًا',
      few: '$count سجلات',
      two: 'سجلان',
      one: 'سجل واحد',
      zero: 'لا سجلات',
    );
    return '$_temp0';
  }

  @override
  String get hpTitle => 'تطبيق الصحة';

  @override
  String hpFailed(Object platform) {
    return 'تعذّر إكمال النقل إلى $platform. ستُعاد محاولة السجلات المتبقية في النقل التالي.';
  }

  @override
  String hpUnavailable(Object platform) {
    return '$platform غير متوفر على هذا الهاتف. يمكنك تثبيته من Google Play.';
  }

  @override
  String get hpWorkouts => 'التمارين';

  @override
  String get hrvBeats => 'النبضات';

  @override
  String get hrvDetailEmpty =>
      'لا توجد قياسات ليلية للفاصل بين النبضات خلال الأسبوع الماضي. ارتدِ السوار أثناء النوم.';

  @override
  String hrvDetailNight(Object date) {
    return 'الليلة المنتهية صباح $date';
  }

  @override
  String get hrvDetailNote =>
      'يُحسب من الفواصل بين النبضات المقاسة ليلًا. يعكس RMSSD التقلب قصير المدى وSDNN التقلب العام؛ قارنه باتجاهك الخاص.';

  @override
  String get hrvDetailTitle => 'تفاصيل تقلب نبض القلب الليلي';

  @override
  String get hrvMeanHeartRate => 'متوسط النبض';

  @override
  String get hrvPnn50 => 'pNN50';

  @override
  String get hrvRmssd => 'RMSSD';

  @override
  String get hrvSdnn => 'SDNN';

  @override
  String get issueBusy => 'السوار مشغول بتمرين أو قياس آخر.';

  @override
  String get issueFailed =>
      'تعذر الاتصال بالسوار. تأكد من أنه قريب وقيد التشغيل.';

  @override
  String get issueNoEcgSignal =>
      'لم يتم استلام بيانات تخطيط القلب. ارتدِ السوار والمس القطب بإصبعك.';

  @override
  String get issueNoSpotSignal =>
      'تعذّر الحصول على قراءة. شدّ السوار قليلًا وحاول مرة أخرى.';

  @override
  String get issueNotPaired => 'أقرِن سوارك أولًا من الملف الشخصي > الجهاز.';

  @override
  String get languagePickHint => 'يمكنك تغييرها لاحقًا من شاشة الملف الشخصي.';

  @override
  String get languagePickTitle => 'اختر لغتك';

  @override
  String get languageSystem => 'لغة الهاتف';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get liveCancel => 'إلغاء';

  @override
  String get liveConfirmBody => 'سيُحفظ التمرين ويُعرض ملخصه.';

  @override
  String get liveConfirmTitle => 'إنهاء التمرين';

  @override
  String get liveContinue => 'استئناف';

  @override
  String get liveFinish => 'إنهاء';

  @override
  String liveInactiveBody(int minutes, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'مشيت أقل من $steps خطوة في آخر $minutes دقيقة. هل تريد إنهاء التمرين؟',
      few:
          'مشيت أقل من $steps خطوة في آخر $minutes دقائق. هل تريد إنهاء التمرين؟',
      two:
          'مشيت أقل من $steps خطوة في الدقيقتين الأخيرتين. هل تريد إنهاء التمرين؟',
      one: 'مشيت أقل من $steps خطوة في الدقيقة الأخيرة. هل تريد إنهاء التمرين؟',
    );
    return '$_temp0';
  }

  @override
  String get liveInactiveTitle => 'يبدو أنك توقفت عن الحركة';

  @override
  String get livePause => 'إيقاف مؤقت';

  @override
  String get livePaused => 'متوقف مؤقتًا';

  @override
  String get measureEcg => 'تخطيط القلب';

  @override
  String get measureEcgHint => 'بلمس القطب بإصبعك';

  @override
  String get measureHeartRate => 'نبض القلب';

  @override
  String get measureSheetTitle => 'ماذا تريد أن تقيس؟';

  @override
  String get measureSpo2 => 'أكسجين الدم (SpO2)';

  @override
  String measureTakes(Object seconds) {
    return 'يستغرق نحو $seconds ثانية';
  }

  @override
  String get metricBmi => 'مؤشر كتلة الجسم';

  @override
  String get metricBodyFat => 'نسبة الدهون';

  @override
  String get metricCalories => 'السعرات';

  @override
  String get measurementListTitle => 'بيانات القياس المفصلة';

  @override
  String get measurementListOpen => 'بيانات القياس المفصلة';

  @override
  String measurementListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قياسات',
      one: 'قياس واحد',
    );
    return '$_temp0';
  }

  @override
  String get measurementListEmpty =>
      'لا توجد قياسات لهذه الفترة. ارتدِ السوار؛ تظهر القراءات الجديدة هنا، الأحدث أولاً.';

  @override
  String metricDetailAbove(Object value) {
    return '> $value';
  }

  @override
  String get metricDetailBands => 'النطاقات';

  @override
  String get metricDetailBpEstimate =>
      'قيمة ضغط الدم من السوار تقديرية. استخدم جهاز قياس ضغط معتمدًا للتشخيص والعلاج.';

  @override
  String get metricDetailDailyAverage => 'المتوسط اليومي';

  @override
  String get metricDetailNext => 'التالي';

  @override
  String get metricDetailNoData => 'لا توجد بيانات لهذه الفترة';

  @override
  String get metricDetailPrevious => 'السابق';

  @override
  String get metricDetailTotal => 'الإجمالي';

  @override
  String metricDetailWeekRange(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String get metricDiastolic => 'ضغط الدم (الانبساطي)';

  @override
  String get metricDistance => 'المسافة';

  @override
  String get metricHeartRate => 'معدل ضربات القلب';

  @override
  String get metricHrv => 'تقلب معدل ضربات القلب';

  @override
  String get metricMuscleMass => 'الكتلة العضلية';

  @override
  String get metricPpi => 'الفاصل بين النبضات';

  @override
  String get metricRespiratoryRate => 'معدل التنفس';

  @override
  String get metricSpo2 => 'تشبع الأكسجين في الدم';

  @override
  String get metricSteps => 'الخطوات';

  @override
  String get metricStress => 'التوتر';

  @override
  String get metricSystolic => 'ضغط الدم (الانقباضي)';

  @override
  String get metricTemperature => 'حرارة الجسم';

  @override
  String get metricWeight => 'الوزن';

  @override
  String get navExercise => 'التمارين';

  @override
  String get navHealth => 'الصحة';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get navSemantics => 'القائمة الرئيسية';

  @override
  String get noValue => '--';

  @override
  String get pairBluetoothDenied =>
      'يلزم إذن البلوتوث للبحث عن السوار. اسمح به لهذا التطبيق من إعدادات الهاتف ثم حاول مرة أخرى.';

  @override
  String get pairBluetoothOff =>
      'البلوتوث متوقف. شغّل البلوتوث في هاتفك ثم حاول مرة أخرى.';

  @override
  String get pairBluetoothUnsupported =>
      'هذا الجهاز لا يدعم البلوتوث منخفض الطاقة الذي يستخدمه السوار.';

  @override
  String get pairCode => 'الإقران بالعنوان';

  @override
  String get pairCodeHint =>
      'أدخل العنوان المطبوع أسفل رمز QR على العلبة أو على ظهر السوار.';

  @override
  String get pairCodeInvalid =>
      'يتكون العنوان من 12 حرفًا، مثل A1:B2:C3:D4:E5:F6';

  @override
  String get pairCodeLabel => 'عنوان الجهاز';

  @override
  String get pairCodeNotFound => 'لم يتم العثور على سوار بهذا العنوان.';

  @override
  String get pairConnect => 'اتصال';

  @override
  String get pairConnected => 'تم توصيل السوار.';

  @override
  String get pairFound => 'الأساور التي تم العثور عليها';

  @override
  String get pairNoneFound =>
      'لم يتم العثور على سوار. تأكد من شحنه وقربه ثم حاول مرة أخرى.';

  @override
  String get pairNote =>
      'اشحن السوار وأبقه قريبًا من هاتفك. يجب أن يكون البلوتوث مفعّلًا.';

  @override
  String get pairQr => 'مسح رمز QR';

  @override
  String get pairQrHint =>
      'ضع رمز QR الموجود على العلبة أو خلف السوار داخل الإطار.';

  @override
  String get pairQrInvalid => 'لا يحتوي رمز QR هذا على عنوان سوار.';

  @override
  String get pairScan => 'بدء البحث';

  @override
  String get pairScanning => 'جارٍ البحث…';

  @override
  String pairSignal(Object rssi) {
    return 'الإشارة $rssi';
  }

  @override
  String get pairSubtitle => 'اربط سوارك لتصل قياساتك إلى هاتفك.';

  @override
  String get pairTitle => 'إقران السوار';

  @override
  String get periodDay => 'يوم';

  @override
  String get periodMonth => 'شهر';

  @override
  String get periodWeek => 'أسبوع';

  @override
  String get personalInfoTitle => 'المعلومات الشخصية';

  @override
  String get privacyAuditBody =>
      'يُسجَّل كل وصول إلى بياناتك في البوابة، بما في ذلك المحاولات المرفوضة. يمكنك أن ترى في التطبيق من اطلع ومتى.';

  @override
  String get privacyAuditTitle => 'سجل الوصول';

  @override
  String get privacyContactBody =>
      'سيظهر هنا قبل النشر اسم المسؤول عن البيانات وعنوانه وطريقة تقديم الطلب. يمكنك أيضًا مراسلتنا من التطبيق عبر الملف الشخصي > الملاحظات.';

  @override
  String get privacyContactTitle => 'التواصل';

  @override
  String get privacyDataBody =>
      'ما يقيسه السوار: نبض القلب وتقلبه (HRV) وأكسجين الدم (SpO2) وتخطيط القلب والنوم والخطوات والتمارين وحرارة الجسم والتوتر وضغط الدم التقديري. ما تدخله أنت: العمر والطول والوزن والجنس وتكوين الجسم والتذكيرات. عنوان البلوتوث للسوار. لا نطلب اسمك أو رقم هويتك أو هاتفك؛ تُعرف في البوابة باسم مستعار عشوائي. تعطي بريدك الإلكتروني فقط إذا أردت تسجيل الدخول إلى حسابك من هاتف آخر؛ يُحفظ مشفّرًا، ويُستخدم فقط لإرسال رموز التحقق والدخول، ولا يُعرض لمن يرون بياناتك الصحية. إذا ملأت نموذج الشراكة على موقعنا، يُحفظ اسمك وجهتك وبريدك الإلكتروني ورسالتك مشفّرة فقط للرد عليك، ولا تُدمج مع البيانات الصحية. نموذج التسجيل المسبق يأخذ بريدك الإلكتروني فقط، ويُستخدم لإعلان واحد عند وصول التطبيق إلى المتاجر.';

  @override
  String get privacyDataTitle => 'ما البيانات التي نعالجها؟';

  @override
  String get privacyDraft =>
      'مسودة: لم تتم مراجعة هذا النص قانونيًا. سيُضاف اسم المسؤول عن البيانات وعنوانه ومدد الاحتفاظ قبل النشر.';

  @override
  String get privacyIntro =>
      'يوضح هذا النص كيف يعالج تطبيق Bileklik وبوابته بياناتك الشخصية وفق قانون حماية البيانات الشخصية التركي رقم 6698 (KVKK).';

  @override
  String get privacyLegalBody =>
      'البيانات الصحية فئة خاصة من البيانات الشخصية وتُعالج بموافقتك الصريحة (المادة 6 من KVKK). كل مشاركة تحتاج إلى موافقة مستقلة: تختار من يرى أي الأنواع ولأي مدة، ويمكنك سحب موافقتك في أي وقت.';

  @override
  String get privacyLegalTitle => 'الأساس القانوني';

  @override
  String get privacyPurposeBody =>
      'لعرض قياساتك عليك، ومشاركتها مع الأطباء ومؤسسات البحث وأفراد العائلة الذين تختارهم، وكتابتها في Apple Health أو Health Connect إن رغبت. لا تُستخدم بياناتك للإعلانات ولا تُباع.';

  @override
  String get privacyPurposeTitle => 'لماذا نعالجها؟';

  @override
  String get privacyRetentionBody =>
      'تبقى البيانات على هاتفك حتى تحذف التطبيق. تبقى القياسات في البوابة حتى تحذفها؛ وعند انتهاء الموافقة لا يعود المتابع يراها. تُحفظ سجلات الوصول بعد الحذف بسبب التزامات الاحتفاظ القانونية.';

  @override
  String get privacyRetentionTitle => 'كم مدة الاحتفاظ؟';

  @override
  String get privacyRightsBody =>
      'بموجب المادة 11 من KVKK يمكنك أن تسأل إن كانت بياناتك تُعالج، وأن تطلب تصحيحها أو حذفها، وأن تسحب موافقتك. في التطبيق يمكنك إزالة المشاركة من الملف الشخصي > الأطباء ومؤسسات البحث والملف الشخصي > مجتمع الصحة، وحذف بياناتك في البوابة من الملف الشخصي > حساب البوابة، والحصول على جميع بياناتك كملف FHIR من الملف الشخصي > تصدير بياناتي. لحذف حسابك بالكامل انتقل إلى الملف الشخصي > المعلومات الشخصية > حذف الحساب: تُحذف جميع البيانات على الهاتف وحسابك في البوابة وتنتهي مشاركاتك.';

  @override
  String get privacyRightsTitle => 'حقوقك';

  @override
  String get privacySharingBody =>
      'فقط مع الأطباء أو مؤسسات البحث أو أفراد مجموعة العائلة الذين توافق عليهم، وللأنواع التي تختارها فقط وطوال مدة الموافقة. القيم التي تدخلها بنفسك مثل الوزن وتكوين الجسم لا تُشارك إلا إذا اخترت «قياسات الجسم» صراحةً. لا يُكتب في Apple Health أو Health Connect إلا ما تختاره، ولا يقرأ التطبيق منهما. الملاحظات لا ترتبط بهويتك. عندما يظهر تغيّر واضح في الأنواع التي تشاركها (مثلًا انخفاض SpO2 لفترة طويلة أو عدم وصول بيانات منذ يوم)، تعرض البوابة على طبيبك تنبيهًا تلقائيًا؛ هذه التنبيهات ليست تشخيصًا وتُحذف عند حذف بياناتك من البوابة. إذا فعّلت أيضًا «نبّه المجموعة في حالة طارئة» لمجموعة عائلية، تظهر التنبيهات نفسها للأنواع التي تشاركها مع تلك المجموعة لأعضائها. أنت من يختار الاسم الظاهر في مجموعاتك، ولا يراه إلا أعضاء تلك المجموعات.';

  @override
  String get privacySharingTitle => 'مع من تُشارك؟';

  @override
  String get privacyStorageBody =>
      'تُحفظ القياسات على هاتفك في قاعدة بيانات مشفرة، ومفتاحها في المنطقة الآمنة للهاتف (iOS Keychain وAndroid Keystore). لا تدخل هذه البيانات في نسخ الهاتف الاحتياطية. لا يُرسل إلى البوابة إلا الأنواع التي تختار مشاركتها، وتُحفظ هناك مشفرة أيضًا. يبقى اسمك المستعار وتاريخ ميلادك وصورة ملفك الشخصي على هاتفك فقط؛ ويُكتب العمر المحسوب من تاريخ ميلادك في السوار.';

  @override
  String get privacyStorageTitle => 'أين تُحفظ البيانات؟';

  @override
  String get privacyTitle => 'سياسة الخصوصية';

  @override
  String get profileAge => 'العمر';

  @override
  String get profileConnectFirst => 'صِل السوار أولًا لحفظ بياناتك.';

  @override
  String profileDevice(Object mac) {
    return 'الجهاز: $mac';
  }

  @override
  String get profileFemale => 'أنثى';

  @override
  String get profileHeight => 'الطول';

  @override
  String get profileMale => 'ذكر';

  @override
  String get profileMenuAbout => 'حول التطبيق';

  @override
  String get profileMenuCommunity => 'مجتمع الصحة';

  @override
  String get profileMenuCommunitySubtitle => 'مجموعات العائلة وأذونات المشاركة';

  @override
  String get profileMenuDevice => 'الجهاز';

  @override
  String profileMenuDeviceConnected(Object battery) {
    return 'متصل · البطارية $battery٪';
  }

  @override
  String get profileMenuDeviceNone => 'لا يوجد سوار متصل';

  @override
  String get profileMenuExport => 'تصدير بياناتي';

  @override
  String get profileMenuExportSubtitle => 'ملف FHIR لطبيبك أو لتطبيق آخر';

  @override
  String get profileMenuFeedback => 'الملاحظات';

  @override
  String get profileMenuGeneral => 'الإعدادات العامة';

  @override
  String get profileMenuGeneralSubtitle => 'اللغة، تنسيق الوقت، الوحدات';

  @override
  String get profileMenuPersonalEmpty => 'أدخل عمرك وطولك ووزنك';

  @override
  String profileMenuPersonalSummary(Object age, Object height, Object weight) {
    return '$age سنة · $height سم · $weight كغ';
  }

  @override
  String get profileMenuResearch => 'الأطباء ومؤسسات البحث';

  @override
  String get profileMenuResearchSubtitle => 'مشاركة البيانات برمز دعوة';

  @override
  String get profileMenuThirdParty => 'ربط تطبيقات الصحة';

  @override
  String get profileMenuThirdPartySubtitle =>
      'إرسال البيانات إلى تطبيق الصحة في هاتفك';

  @override
  String get profileMenuVersion => 'إصدار التطبيق';

  @override
  String profileRangeError(Object min, Object max) {
    return 'يجب أن تكون القيمة بين $min و$max';
  }

  @override
  String get profileSave => 'حفظ';

  @override
  String get profileSaved => 'تم حفظ البيانات على السوار';

  @override
  String get profileSectionApp => 'التطبيق';

  @override
  String get profileSectionSettings => 'الإعدادات';

  @override
  String get profileSectionSharing => 'المشاركة والربط';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileUnitCm => 'سم';

  @override
  String get profileUnitKg => 'كغ';

  @override
  String get profileUnitYears => 'سنة';

  @override
  String get profileWeight => 'الوزن';

  @override
  String get progressTitle => 'التقدم';

  @override
  String get qrCameraDenied =>
      'لم يُمنح إذن الكاميرا. اسمح به من إعدادات الهاتف أو أدخل الرمز يدويًا.';

  @override
  String get qrCameraUnavailable =>
      'تعذر فتح الكاميرا. يمكنك إدخال الرمز يدويًا.';

  @override
  String get qrManual => 'إدخال الرمز يدويًا';

  @override
  String get reminderAddMedication => 'إضافة موعد دواء';

  @override
  String get reminderAddWater => 'إضافة موعد شرب الماء';

  @override
  String get reminderAlarm => 'المنبّه';

  @override
  String reminderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تذكير',
      many: '$count تذكيرًا',
      few: '$count تذكيرات',
      two: 'تذكيران',
      one: 'تذكير واحد',
      zero: 'لا تذكيرات',
    );
    return '$_temp0';
  }

  @override
  String get reminderDelete => 'حذف';

  @override
  String get reminderDuplicate =>
      'يوجد بالفعل تذكير من هذا النوع في هذا الوقت.';

  @override
  String get reminderEdit => 'تعديل التذكير';

  @override
  String get reminderEmptyMedication =>
      'أضف مواعيد دوائك؛ يهتز السوار في كل موعد.';

  @override
  String get reminderEmptyWater =>
      'أضف مواعيد ليذكّرك السوار بشرب الماء خلال اليوم.';

  @override
  String get reminderLabel => 'اسم الدواء (اختياري)';

  @override
  String get reminderLabelHint => 'مثال: دواء الصباح';

  @override
  String get reminderLabelNote => 'يُحفظ على السوار بالأحرف اللاتينية فقط.';

  @override
  String get reminderMedication => 'الدواء';

  @override
  String get reminderNewMedication => 'تذكير دواء جديد';

  @override
  String get reminderNewWater => 'تذكير ماء جديد';

  @override
  String get reminderSave => 'حفظ';

  @override
  String get reminderTime => 'الوقت';

  @override
  String get reminderWater => 'الماء';

  @override
  String get reminderWeekdays => 'أيام العمل';

  @override
  String get reminderWeekend => 'عطلة نهاية الأسبوع';

  @override
  String remindersFull(int max) {
    return 'يتسع السوار لـ $max تذكيرات كحد أقصى.';
  }

  @override
  String get remindersIntro =>
      'عند حلول موعد التذكير يهتز السوار؛ لا يظهر إشعار على الهاتف.';

  @override
  String get remindersLoadFailed => 'تعذّرت قراءة التذكيرات من السوار.';

  @override
  String get remindersNotConnected => 'وصّل السوار لعرض التذكيرات وتغييرها.';

  @override
  String get remindersSaveFailed =>
      'تعذّر حفظ التذكير في السوار. حاول مرة أخرى.';

  @override
  String get remindersTitle => 'التذكيرات';

  @override
  String get reportAverageSteps => 'متوسط الخطوات اليومي';

  @override
  String get reportDown => 'انخفض';

  @override
  String get reportEmpty => 'لا توجد بيانات لهذا الأسبوع.';

  @override
  String get reportGoalDays => 'أيام بلوغ الهدف';

  @override
  String get reportHrv => 'متوسط تقلب نبض القلب';

  @override
  String get reportSleep => 'متوسط النوم';

  @override
  String get reportSteps => 'إجمالي الخطوات';

  @override
  String get reportStress => 'متوسط التوتر';

  @override
  String get reportUp => 'ارتفع';

  @override
  String get reportVsPrevious => 'تُظهر الأسهم التغير مقارنةً بالأسبوع السابق.';

  @override
  String get reportWorkouts => 'التمارين';

  @override
  String reportWorkoutsValue(Object count, Object time) {
    return '$count مرات · $time';
  }

  @override
  String get shareActivity => 'النشاط والخطوات';

  @override
  String get shareBloodPressure => 'ضغط الدم (تقديري)';

  @override
  String get shareEcg => 'تسجيلات تخطيط القلب';

  @override
  String get shareHeartRate => 'نبض القلب';

  @override
  String get shareSleep => 'النوم';

  @override
  String get shareSpo2 => 'أكسجين الدم (SpO2)';

  @override
  String get shareStress => 'التوتر وتقلب نبض القلب';

  @override
  String get shareTemperature => 'حرارة الجسم';

  @override
  String get shareRespiration => 'معدل التنفس';

  @override
  String get shareBody => 'قياسات الجسم (الوزن، مؤشر الكتلة)';

  @override
  String get connUnverified =>
      'لم تتحقق البوابة من حساب هذا الطبيب بعد. تابع فقط إذا كنت تعرف هذا الشخص وحصلت على الرمز منه.';

  @override
  String get sleepAwake => 'مستيقظ';

  @override
  String get sleepDeep => 'عميق';

  @override
  String get sleepDuration => 'مدة النوم';

  @override
  String get sleepEmpty => 'لا توجد بيانات نوم بعد';

  @override
  String get sleepLast7Nights => 'آخر 7 ليالٍ';

  @override
  String get sleepLight => 'خفيف';

  @override
  String get sleepNextNight => 'الليلة التالية';

  @override
  String sleepPercent(Object value) {
    return '$value٪';
  }

  @override
  String get sleepPreviousNight => 'الليلة السابقة';

  @override
  String get sleepRem => 'حركة العين السريعة';

  @override
  String sleepTimeRange(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String get sleepTitle => 'النوم';

  @override
  String sleepWeekBarHint(Object day, Object duration) {
    return '$day: $duration';
  }

  @override
  String get sportAerobics => 'أيروبيك';

  @override
  String get sportBadminton => 'تنس الريشة';

  @override
  String get sportBasketball => 'كرة السلة';

  @override
  String get sportCricket => 'كريكيت';

  @override
  String get sportCycling => 'ركوب الدراجة';

  @override
  String get sportDance => 'رقص';

  @override
  String get sportFootball => 'كرة القدم';

  @override
  String get sportHiking => 'تنزه';

  @override
  String get sportMeditation => 'تأمل';

  @override
  String get sportPingPong => 'تنس الطاولة';

  @override
  String get sportRopeJump => 'نط الحبل';

  @override
  String get sportRun => 'جري';

  @override
  String get sportSitUps => 'تمارين البطن';

  @override
  String get sportTennis => 'تنس';

  @override
  String get sportUnknown => 'تمرين';

  @override
  String get sportVolleyball => 'كرة الطائرة';

  @override
  String get sportWalk => 'مشي';

  @override
  String get sportWorkout => 'تمرين';

  @override
  String get sportYoga => 'يوغا';

  @override
  String get spotAgain => 'قِس مرة أخرى';

  @override
  String get spotDone => 'تم';

  @override
  String get spotKeepStill => 'ثبّت السوار على معصمك، وأسند ذراعك ولا تتحرك.';

  @override
  String get spotLowSpo2 =>
      'القيمة منخفضة. استرح وقِس مرة أخرى؛ وإذا بقيت منخفضة فاستشر طبيبك.';

  @override
  String get spotMeasuring => 'جارٍ القياس…';

  @override
  String get spotMoving => 'تم رصد حركة. أبقِ ذراعك ثابتة.';

  @override
  String get spotNote => 'قراءات السوار لا تغني عن الجهاز الطبي.';

  @override
  String get spotOffWrist => 'يبدو أن السوار ليس على معصمك. ارتدِه بإحكام.';

  @override
  String spotSaved(Object time) {
    return 'حُفظ القياس الساعة $time';
  }

  @override
  String get statAverage => 'المتوسط';

  @override
  String get statAvgHeartRate => 'متوسط النبض';

  @override
  String get statDuration => 'المدة';

  @override
  String get statMax => 'الأعلى';

  @override
  String get statMin => 'الأدنى';

  @override
  String get statPace => 'الوتيرة';

  @override
  String statPercent(Object value) {
    return '$value٪';
  }

  @override
  String get unitBeatsPerMinute => 'نبضة/دقيقة';

  @override
  String get unitBreathsPerMinute => 'نفَس/دقيقة';

  @override
  String get unitPerMinute => '/د';

  @override
  String get unitSteps => 'خطوة';

  @override
  String get unitsImperial => 'أمريكي (ميل، °ف)';

  @override
  String get unitsMetric => 'متري (كم، °م)';

  @override
  String get unitsTitle => 'الوحدات';

  @override
  String vo2MaxBasis(Object age, Object resting) {
    return 'بناءً على العمر $age ونبض الراحة $resting';
  }

  @override
  String get vo2MaxNeedsAge =>
      'يلزم عمرك للتقدير. اربط السوار وأدخله من الملف الشخصي > المعلومات الشخصية.';

  @override
  String get vo2MaxNeedsData =>
      'يلزم بضعة أيام من قياسات النبض أو القياسات الليلية لحساب نبض الراحة.';

  @override
  String get vo2MaxNote =>
      'يُقدَّر من نسبة أقصى نبض متوقع حسب العمر إلى نبض الراحة؛ وليس قياسًا مخبريًا. استخدمه لمتابعة اتجاه لياقتك.';

  @override
  String get vo2MaxTitle => 'الحد الأقصى المقدر لاستهلاك الأكسجين';

  @override
  String vo2MaxValue(Object value) {
    return '$value مل/كغ/دقيقة';
  }

  @override
  String get wearDetectionFailed => 'تعذّر تغيير كشف الارتداء في السوار.';

  @override
  String get wearDetectionSubtitle =>
      'ينبّهك أثناء القياس إذا نُزع السوار أو تحرّكت ذراعك.';

  @override
  String get wearDetectionTitle => 'كشف الارتداء';

  @override
  String get weeklyReportTitle => 'التقرير الأسبوعي';

  @override
  String get workoutCongrats => 'أحسنت! تم حفظ التمرين';

  @override
  String workoutTimeRange(Object day, Object start, Object end) {
    return '$day · $start - $end';
  }

  @override
  String get zonesTitle => 'مناطق نبض القلب';

  @override
  String get zoneWarmUp => 'الإحماء';

  @override
  String get zoneFatBurn => 'حرق الدهون';

  @override
  String get zoneAerobic => 'هوائي';

  @override
  String get zoneAnaerobic => 'لاهوائي';

  @override
  String get zoneMaximum => 'الحد الأقصى';

  @override
  String get zonesNeedsAge => 'أدخل عمرك في المعلومات الشخصية لعرض المناطق.';

  @override
  String get zonesEmpty => 'لا يوجد نبض فوق منطقة الإحماء في هذه الفترة.';

  @override
  String zonesNote(String max) {
    return 'تم تقدير الحد الأقصى لنبضك من عمرك: $max (208 − 0.7 × العمر). المناطق نسب مئوية منه.';
  }

  @override
  String zoneSemantics(String zone, String range, String time) {
    return '$zone، $range: $time';
  }

  @override
  String get tempDevTitle => 'مقارنةً بحرارتك المعتادة';

  @override
  String tempDevBaseline(String value, int days, String from, String to) {
    return 'حرارتك المعتادة $value: متوسط أول $days أيام بها قياسات ($from – $to).';
  }

  @override
  String tempDevNeedsData(int days) {
    return 'يلزم قياس لمدة $days أيام على الأقل لتحديد حرارتك المعتادة.';
  }

  @override
  String tempDevAverage(String value) {
    return 'الفرق في هذه الفترة: $value';
  }

  @override
  String get tempDevNote =>
      'تختلف حرارة المعصم عن حرارة الجسم الداخلية؛ استخدمها لمتابعة التغيّر فقط.';

  @override
  String get bioAgeTitle => 'العمر البيولوجي';

  @override
  String bioAgeChronological(int age) {
    return 'عمرك الزمني $age';
  }

  @override
  String bioAgeYounger(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'أصغر بـ $years سنة',
      few: 'أصغر بـ $years سنوات',
      two: 'أصغر بسنتين',
      one: 'أصغر بسنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String bioAgeOlder(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'أكبر بـ $years سنة',
      few: 'أكبر بـ $years سنوات',
      two: 'أكبر بسنتين',
      one: 'أكبر بسنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get bioAgeSame => 'مماثل لعمرك الزمني';

  @override
  String get bioAgeNeedsAge =>
      'أدخل عمرك في المعلومات الشخصية (18–90) لعرض عمرك البيولوجي.';

  @override
  String bioAgeNeedsData(int days) {
    return 'يحتاج العمر البيولوجي إلى بيانات النبض والخطوات أو النوم في $days أيام على الأقل من آخر 21 يومًا.';
  }

  @override
  String get bioAgeRestingHr => 'نبض الراحة';

  @override
  String get bioAgeSteps => 'الخطوات اليومية';

  @override
  String get bioAgeSleep => 'نوم الليل';

  @override
  String get bioAgeBmi => 'مؤشر كتلة الجسم';

  @override
  String bioAgeYears(String value) {
    return '$value سنة';
  }

  @override
  String get bioAgeTrend => 'آخر 8 أسابيع';

  @override
  String get bioAgeNote =>
      'تقدير خاص بالتطبيق من نبض الراحة والخطوات والنوم ومؤشر كتلة الجسم خلال آخر 21 يومًا؛ وليس قياسًا طبيًا.';

  @override
  String bioAgeSemantics(int age, String difference) {
    return 'العمر البيولوجي $age، $difference';
  }

  @override
  String get radarTitle => 'رادار الصحة';

  @override
  String radarCollecting(int nights, int needed) {
    return 'جارٍ التعرّف على قيمك المعتادة: $nights/$needed ليالٍ.';
  }

  @override
  String get radarNoTonight =>
      'لا توجد بيانات من الليلة الماضية. ارتدِ السوار ليلًا ليعمل الرادار.';

  @override
  String get radarAllClear => 'كانت الليلة الماضية ضمن نطاقك المعتاد.';

  @override
  String get radarWatch => 'اختلفت قيمة واحدة من الليلة الماضية عن المعتاد.';

  @override
  String get radarStrong =>
      'تغيّرت عدة قيم معًا. خذ قسطًا من الراحة اليوم، واستشر طبيبًا إن شعرت بتوعك.';

  @override
  String radarHeartRateUp(String value, String base) {
    return 'نبض الليل $value، المعتاد $base';
  }

  @override
  String radarHrvDown(String value, String base) {
    return 'HRV الليل $value، المعتاد $base';
  }

  @override
  String radarTemperatureUp(String value, String base) {
    return 'حرارة الليل $value، المعتاد $base';
  }

  @override
  String radarSpo2Down(String value, String base) {
    return 'أكسجين الليل $value، المعتاد $base';
  }

  @override
  String get radarNote =>
      'تُقارن كل ليلة بآخر 14 ليلة لديك. لا يقدّم تشخيصًا. إذا شعرت بألم في الصدر أو ضيق في التنفس أو دوار، فاتصل برقم الطوارئ المحلي.';

  @override
  String get aiReportTitle => 'تقرير الذكاء الاصطناعي';

  @override
  String get aiReportCardText => 'تقرير شخصي عن أسبوعك مع نصائح.';

  @override
  String get aiDemoBadge => 'تجريبي';

  @override
  String get aiDemoNote =>
      'هذا تقرير تجريبي: الذكاء الاصطناعي غير متصل بعد، لذا كتبت قواعد داخل التطبيق النص. لم تغادر بياناتك هاتفك.';

  @override
  String get aiConsentTitle => 'إذن لتحليل الذكاء الاصطناعي';

  @override
  String get aiConsentIntro =>
      'يكتب نموذج ذكاء اصطناعي التقرير الأسبوعي. لذلك يُرسل ملخص أسبوعك إلى خادمنا ومنه إلى مزوّد الذكاء الاصطناعي.';

  @override
  String get aiConsentSentTitle => 'ما يُرسل';

  @override
  String get aiConsentSent =>
      'الفئة العمرية والجنس؛ المتوسطات الأسبوعية للخطوات والنوم والنبض وتقلب نبض القلب والتوتر والتمارين؛ إشارات رادار الصحة.';

  @override
  String get aiConsentNotSentTitle => 'ما لا يُرسل';

  @override
  String get aiConsentNotSent =>
      'اسمك وبيانات الاتصال وعنوان السوار وتسجيلات تخطيط القلب الخام والقياسات الفردية.';

  @override
  String get aiConsentAbroad =>
      'مزوّد الذكاء الاصطناعي خارج البلاد (الولايات المتحدة)، لذا يُنقل الملخص إلى الخارج. لا يستخدم المزوّد هذه البيانات لتدريب النماذج.';

  @override
  String get aiConsentLimits =>
      'لا يشخّص التقرير ولا يوصي بأدوية، ولا يغني عن فحص الطبيب.';

  @override
  String get aiConsentRevoke =>
      'يمكنك سحب الإذن من هذه الشاشة في أي وقت. بعد ذلك لا تُكتب تقارير جديدة.';

  @override
  String get aiConsentCheck =>
      'أوافق صراحةً على نقل ملخصي الأسبوعي إلى الخارج لتحليله بالذكاء الاصطناعي.';

  @override
  String get aiConsentAccept => 'السماح';

  @override
  String get aiConsentDecline => 'ليس الآن';

  @override
  String get aiGenerate => 'إنشاء التقرير';

  @override
  String get aiRegenerate => 'إنشاء من جديد';

  @override
  String get aiGenerating => 'جارٍ إعداد التقرير…';

  @override
  String aiWeek(String start, String end) {
    return 'أسبوع $start – $end';
  }

  @override
  String get aiEmpty =>
      'لا توجد بيانات كافية هذا الأسبوع لإعداد تقرير. ارتدِ السوار وزامنه لبضعة أيام.';

  @override
  String get aiSummaryTitle => 'الملخص';

  @override
  String get aiWinsTitle => 'ما يسير جيدًا';

  @override
  String get aiWatchTitle => 'ما يستحق الانتباه';

  @override
  String get aiTipsTitle => 'اقتراحات';

  @override
  String get aiNothing => 'لا شيء لافت هذا الأسبوع.';

  @override
  String get aiDisclaimer =>
      'هذا التقرير للمعلومات فقط، ولا يشخّص ولا يقترح علاجًا. إذا كانت لديك أعراض فاستشر طبيبك. عند ألم الصدر أو ضيق التنفس أو الشعور بالإغماء اتصل برقم الطوارئ.';

  @override
  String get aiDataTitle => 'البيانات المستخدمة';

  @override
  String get aiDataNote => 'في التقرير الفعلي يُرسل هذا الملخص فقط إلى الخادم.';

  @override
  String get aiRevoke => 'سحب الإذن';

  @override
  String get aiRevoked => 'تم سحب الإذن.';

  @override
  String aiConsentGiven(String date) {
    return 'تاريخ الإذن: $date';
  }

  @override
  String aiStepsGood(int steps) {
    final intl.NumberFormat stepsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stepsString = stepsNumberFormat.format(steps);

    return 'مشيت في المتوسط $stepsString خطوة يوميًا، وهذا فوق هدفك.';
  }

  @override
  String aiStepsLow(int steps) {
    final intl.NumberFormat stepsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stepsString = stepsNumberFormat.format(steps);

    return 'كان متوسطك اليومي $stepsString خطوة، أقل من هدف الحركة.';
  }

  @override
  String aiStepsUp(int percent) {
    return 'زادت خطواتك بنسبة $percent% عن الأسبوع الماضي.';
  }

  @override
  String aiStepsDown(int percent) {
    return 'انخفضت خطواتك بنسبة $percent% عن الأسبوع الماضي.';
  }

  @override
  String aiSleepGood(int hours, int minutes) {
    return 'نمت في المتوسط $hours س $minutes د كل ليلة، ضمن المدى الصحي.';
  }

  @override
  String aiSleepShort(int hours, int minutes) {
    return 'نمت في المتوسط $hours س $minutes د كل ليلة، أقل من 7 ساعات.';
  }

  @override
  String aiHrvUp(int percent) {
    return 'ارتفع تقلب نبض قلبك بنسبة $percent% عن الأسبوع الماضي، وهي علامة على تعافٍ جيد.';
  }

  @override
  String aiHrvDown(int percent) {
    return 'انخفض تقلب نبض قلبك بنسبة $percent% عن الأسبوع الماضي، وقد يكون علامة على التعب أو التوتر.';
  }

  @override
  String aiStressHigh(int level) {
    return 'كان متوسط مستوى التوتر لديك $level، وكان معظم الأسبوع مرتفعًا.';
  }

  @override
  String aiWorkoutsGood(int count, int minutes) {
    return '$count تمارين بمجموع $minutes دقيقة: أنت تتحرك بانتظام.';
  }

  @override
  String get aiRadar =>
      'رصد رادار الصحة الليلة الماضية قيمًا تختلف عن المعتاد لديك.';

  @override
  String aiBioYounger(int years) {
    return 'عمرك البيولوجي المقدّر أصغر من عمرك الفعلي بـ $years سنة.';
  }

  @override
  String aiBioOlder(int years) {
    return 'عمرك البيولوجي المقدّر أكبر من عمرك الفعلي بـ $years سنة.';
  }

  @override
  String get aiTipWalk =>
      'أضف نزهتين قصيرتين من 10 إلى 15 دقيقة يوميًا واستخدم الدرج.';

  @override
  String get aiTipSleep =>
      'حاول النوم والاستيقاظ في الوقت نفسه يوميًا، وابتعد عن الشاشات قبل النوم بساعة.';

  @override
  String get aiTipRecover =>
      'اختر هذا الأسبوع المشي الخفيف والتمدد بدل التمارين الشاقة، واجعل النوم أولوية.';

  @override
  String get aiTipBreathe =>
      'خذ عدة استراحات تنفس بطيء لمدة دقيقتين خلال اليوم (شهيق 4 ثوانٍ، زفير 6).';

  @override
  String get aiTipMove =>
      'استهدف 150 دقيقة على الأقل من النشاط المعتدل أسبوعيًا؛ الفترات القصيرة تُحتسب أيضًا.';

  @override
  String get aiTipRadar =>
      'خذ قسطًا من الراحة اليوم واشرب الكثير من الماء. إذا لم تشعر بتحسن فاستشر طبيبك.';

  @override
  String get aiTipKeep =>
      'واصل على هذا النحو، وارتدِ السوار ليلًا أيضًا لتبقى بيانات النوم والتعافي كاملة.';

  @override
  String get aiSummaryGood =>
      'كان أسبوعك جيدًا بشكل عام، ولا يظهر ما يدعو للقلق.';

  @override
  String get aiSummaryMixed =>
      'كان أسبوعًا متوازنًا: بعض العادات تسير جيدًا، وهناك أمور قليلة تستحق الانتباه.';

  @override
  String get aiSummaryCare =>
      'يحتاج جسمك إلى مزيد من العناية هذا الأسبوع؛ قد تساعدك الاقتراحات أدناه.';

  @override
  String aiSummaryFewDays(int days) {
    return 'توجد بيانات $days يوم فقط هذا الأسبوع، لذا يعرض التقرير صورة محدودة.';
  }

  @override
  String get premiumTitle => 'Bileklik Premium';

  @override
  String get premiumBadge => 'Premium';

  @override
  String get premiumSubtitle => 'استفد أكثر من بياناتك.';

  @override
  String get premiumBenefitReport => 'تقرير صحي أسبوعي بالذكاء الاصطناعي';

  @override
  String get premiumBenefitCoaching => 'نصائح تدريب شخصية';

  @override
  String get premiumBenefitFree =>
      'تبقى القياسات والسجل والمشاركة والتنبيهات مجانية';

  @override
  String get premiumMonthly => 'شهري';

  @override
  String get premiumYearly => 'سنوي';

  @override
  String premiumPerMonth(String price) {
    return '$price / شهر';
  }

  @override
  String premiumPerYear(String price) {
    return '$price / سنة';
  }

  @override
  String premiumSave(int percent) {
    return 'وفّر $percent٪';
  }

  @override
  String get premiumSubscribe => 'اشترك';

  @override
  String get premiumRestore => 'استعادة المشتريات';

  @override
  String get premiumRestoreNone => 'لا توجد مشتريات لاستعادتها.';

  @override
  String get premiumRestored => 'تمت استعادة الشراء.';

  @override
  String get premiumTerms =>
      'يتجدد الاشتراك تلقائيًا في نهاية كل فترة. يمكنك الإلغاء في أي وقت من حساب المتجر، وبعد الإلغاء يستمر Premium حتى نهاية الفترة.';

  @override
  String get premiumDemoNote =>
      'تجريبي: سيتم الدفع لاحقًا عبر App Store أو Google Play. لا يُؤخذ أي دفع حقيقي في هذا الإصدار، والأسعار أمثلة.';

  @override
  String get storeSheetTitle => 'متجر تجريبي';

  @override
  String storeSheetItem(String plan) {
    return 'Bileklik Premium · $plan';
  }

  @override
  String get storeSheetNote => 'لن يُؤخذ أي دفع حقيقي.';

  @override
  String get storeConfirm => 'تأكيد';

  @override
  String get storeCancel => 'إلغاء';

  @override
  String get premiumActive => 'تم تفعيل Premium. شكرًا لك!';

  @override
  String get subscriptionTitle => 'الاشتراك';

  @override
  String get subscriptionFree => 'مجاني';

  @override
  String subscriptionPremium(String plan) {
    return 'Premium · $plan';
  }

  @override
  String subscriptionRenews(String date) {
    return 'يتجدد في $date';
  }

  @override
  String subscriptionEnds(String date) {
    return 'ينتهي في $date';
  }

  @override
  String get subscriptionUpgrade => 'الترقية إلى Premium';

  @override
  String get subscriptionCancel => 'إلغاء الاشتراك';

  @override
  String subscriptionCancelConfirm(String date) {
    return 'لن يتجدد الاشتراك؛ يستمر Premium حتى $date.';
  }

  @override
  String get subscriptionCancelled => 'تم إلغاء الاشتراك.';

  @override
  String get subscriptionKeep => 'الإبقاء على الاشتراك';

  @override
  String get subscriptionFreeText =>
      'القياسات والسجل والمشاركة والتنبيهات مجانية. يتوفر تقرير الذكاء الاصطناعي مع Premium.';

  @override
  String get diagTitle => 'تشخيص الاتصال';

  @override
  String get diagOpen => 'تشخيص الاتصال';

  @override
  String get diagIntro =>
      'يعرض ما يحدث مع السوار أثناء التجارب الأولى. إذا حدثت مشكلة، شارك السجل.';

  @override
  String get diagMode => 'الوضع';

  @override
  String get diagModeReal => 'سوار حقيقي';

  @override
  String get diagModeDemo => 'تجريبي (سوار محاكى)';

  @override
  String get diagConnecting => 'جارٍ الاتصال';

  @override
  String get diagPaired => 'مقترن بـ';

  @override
  String get diagNone => 'لا يوجد';

  @override
  String get diagWriteLength => 'حجم الحزمة';

  @override
  String diagWriteLengthValue(int bytes) {
    return '$bytes بايت';
  }

  @override
  String get diagNextRetry => 'المحاولة التالية';

  @override
  String diagNextRetryValue(int seconds) {
    return 'بعد $seconds ث';
  }

  @override
  String get diagReconnect => 'اتصل الآن';

  @override
  String get diagForget => 'انسَ السوار';

  @override
  String get diagSectionTests => 'أوامر الاختبار';

  @override
  String get diagTestsHint =>
      'اضغط أثناء الاتصال؛ تظهر الحزم المرسلة والمستلمة في السجل أدناه.';

  @override
  String get diagTestBattery => 'البطارية';

  @override
  String get diagTestTime => 'الساعة';

  @override
  String get diagTestFirmware => 'الإصدار';

  @override
  String get diagTestProfile => 'المعلومات الشخصية';

  @override
  String get diagTestRealtime => 'بيانات مباشرة';

  @override
  String get diagRawLabel => 'أمر خام (ست عشري)';

  @override
  String get diagRawHint => 'مثال 13 — يُضاف CRC تلقائيًا';

  @override
  String get diagRawSend => 'إرسال';

  @override
  String get diagRawInvalid => 'أدخل بايتات ست عشرية صالحة (15 كحد أقصى).';

  @override
  String get diagNotConnected => 'اتصل بالسوار أولًا.';

  @override
  String get diagSectionScan => 'البحث عن كل الأجهزة';

  @override
  String get diagScanHint =>
      'إذا لم يظهر السوار في شاشة الاقتران، ابحث هنا: تُعرض كل أجهزة البلوتوث القريبة دون تصفية بالاسم.';

  @override
  String get diagScan => 'ابحث';

  @override
  String get diagScanning => 'جارٍ البحث…';

  @override
  String get diagScanEmpty => 'لم يُعثر على أجهزة.';

  @override
  String get diagConnectTo => 'اتصل';

  @override
  String get diagSectionDeveloper => 'المطوّر';

  @override
  String get diagDemoSwitch => 'الوضع التجريبي (سوار محاكى)';

  @override
  String get diagDemoHint =>
      'يسري بعد إغلاق التطبيق وفتحه من جديد. لا تُكتب البيانات التجريبية في Health Connect.';

  @override
  String get diagRestartNeeded => 'أغلق التطبيق وافتحه من جديد.';

  @override
  String get diagSectionLog => 'السجل';

  @override
  String get diagLogEmpty => 'لا توجد سجلات بعد.';

  @override
  String get diagShare => 'مشاركة السجل';

  @override
  String get diagClear => 'مسح السجل';

  @override
  String diagLogCount(int count) {
    return '$count سطر، الأحدث أولًا';
  }

  @override
  String get startupFailedTitle => 'تعذّر تشغيل التطبيق';

  @override
  String get startupFailedBody =>
      'حدث خطأ أثناء التشغيل. انسخ النص أدناه وأرسله إلينا لنصلحه في إصدار جديد.';

  @override
  String get startupFailedCopy => 'نسخ الخطأ';

  @override
  String get ecgPrepareTitle => 'قياس تخطيط القلب';

  @override
  String get ecgHandQuestion => 'على أي معصم السوار؟';

  @override
  String get ecgHandLeft => 'اليد اليسرى';

  @override
  String get ecgHandRight => 'اليد اليمنى';

  @override
  String get ecgWearTip =>
      'للحصول على أفضل نتيجة، ارتدِ السوار فوق عظمة المعصم بمقدار إصبع تقريبًا مع تلامس كامل مع الجلد. أبقِ يدك مسترخية وثابتة أثناء القياس.';

  @override
  String get ecgStartMeasure => 'ابدأ القياس';

  @override
  String get ecgTip1Title => 'اجلس وضع قدميك مسطحتين على الأرض';

  @override
  String get ecgTip1Body => 'الجلوس باستقامة يقلل تأثير الوضعية على القياس.';

  @override
  String get ecgTip2Title => 'ضع ذراعيك على طاولة';

  @override
  String get ecgTip2Body =>
      'أبقِ ذراعيك مسترخيتين؛ توتر العضلات يشوّش الإشارة.';

  @override
  String get ecgTip3Title => 'لا تتحدث ولا تتحرك';

  @override
  String get ecgTip3Body => 'تصبح الإشارة أوضح وأكثر ثباتًا.';

  @override
  String get ecgTip4Title =>
      'ضع إصبعًا من يدك الأخرى على نقطة التلامس المعدنية في السوار';

  @override
  String get ecgTip4Body => 'تكفي لمسة خفيفة؛ لا تضغط وانتظر حتى ينتهي القياس.';

  @override
  String get ecgWaitingTitle => 'ضع إصبعك على نقطة التلامس المعدنية';

  @override
  String get ecgWaitingBody =>
      'يبدأ العد التنازلي تلقائيًا عندما يلتقط السوار الإشارة.';

  @override
  String ecgWaitingElapsed(int seconds) {
    return 'بانتظار الإشارة · $seconds ث';
  }

  @override
  String get ecgNoSignalYetTitle => 'لا توجد إشارة بعد';

  @override
  String get ecgNoSignalYetBody =>
      'تأكد من ملامسة السوار لجلدك ومن أن إصبعك يلمس النقطة المعدنية. إذا استمرت المشكلة فأرسل إلينا سجل الاتصال.';

  @override
  String get ecgSecondsUnit => 'ث';

  @override
  String get ecgLiveDisclaimer =>
      'الموجة المباشرة للمعلومات فقط وليست للتشخيص. يُفتح سجل مفصل عند انتهاء القياس.';

  @override
  String get diagCleared => 'تم مسح السجل. تستمر الحزم الجديدة في الوصول.';

  @override
  String get ecgReportTitle => 'تقرير تخطيط القلب';

  @override
  String get ecgReportPickMonth => 'اختر شهرًا';

  @override
  String ecgReportMonthEmpty(String month) {
    return 'لا توجد تسجيلات تخطيط قلب في $month.';
  }

  @override
  String ecgReportMonthCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تسجيلات',
      one: 'تسجيل واحد',
    );
    return '$_temp0';
  }

  @override
  String ecgReportWhen(String date, String time) {
    return '$date، $time';
  }

  @override
  String get ecgFindingNormalOk => 'لوحظ نظم قلب طبيعي';

  @override
  String get ecgFindingNormalFlagged => 'توجد ملاحظات غير طبيعية في النظم';

  @override
  String get ecgFindingHighOk => 'لم يُلاحظ ارتفاع في معدل القلب';

  @override
  String get ecgFindingHighFlagged =>
      'لوحظ ارتفاع معدل القلب (أكثر من 100 نبضة/دقيقة)';

  @override
  String get ecgFindingLowOk => 'لم يُلاحظ انخفاض في معدل القلب';

  @override
  String get ecgFindingLowFlagged =>
      'لوحظ انخفاض معدل القلب (أقل من 50 نبضة/دقيقة)';

  @override
  String get ecgFindingAfibOk => 'لم تُلاحظ علامات رجفان أذيني';

  @override
  String get ecgFindingAfibFlagged =>
      'نظم غير منتظم: قد يكون رجفانًا أذينيًا، اعرض التسجيل على طبيبك';

  @override
  String get ecgFindingUnknown =>
      'تعذّر تقييم التسجيل: عدد النبضات قليل أو الإشارة مشوشة';

  @override
  String get ecgReportNote =>
      'النتائج تقييم أولي تلقائي من التطبيق وليست تشخيصًا.';

  @override
  String get healthMeasure => 'قياس';

  @override
  String get healthAdd => 'إضافة';

  @override
  String healthGoalValue(String goal) {
    return '/$goal';
  }

  @override
  String get healthSleepShort => 'مدة النوم غير كافية';

  @override
  String get healthSleepGood => 'نوم كافٍ';

  @override
  String get healthSleepLong => 'نوم طويل';

  @override
  String get healthEcgUnassessed => 'تعذّر التقييم';

  @override
  String get healthVo2Unit => 'مل/كغ/د';

  @override
  String get healthVo2NeedsData => 'يتطلب عمرك وبيانات نبض لعدة أيام';

  @override
  String get healthEstimated => 'تقديري';

  @override
  String get homeLateNightTitle => 'الوقت متأخر، حاول أن ترتاح';

  @override
  String get homeLateNightBody =>
      'الراحة المبكرة مهمة لشعورك غدًا. ضع الشاشة جانبًا وأرح عينيك.';

  @override
  String get homeLowRecoveryTitle => 'جسمك يتعافى اليوم';

  @override
  String get homeLowRecoveryBody =>
      'تقلب نبضك الليلي أقل من المعتاد. اختر نشاطًا خفيفًا ونومًا مبكرًا بدل التمرين الشاق.';

  @override
  String get homeSleepScore => 'النوم';

  @override
  String get homeDailyRecovery => 'التعافي اليومي';

  @override
  String get homeDailyLoad => 'الحِمل اليومي';

  @override
  String homeGaugeSemantics(String label, String value) {
    return '$label: $value';
  }

  @override
  String get homeAiTitle => 'تحليل الذكاء الاصطناعي لليوم';

  @override
  String get homeAiBody => 'أنشئ ملخصًا صحيًا شخصيًا من بيانات اليوم.';

  @override
  String get homeSleepExcellent => 'ممتاز';

  @override
  String get homeSleepGood => 'جيد';

  @override
  String get homeSleepFair => 'مقبول';

  @override
  String get homeSleepPoor => 'ضعيف';

  @override
  String get homeSleepDuration => 'المدة';

  @override
  String get homeActivity => 'النشاط';

  @override
  String get homeActivityLow => 'نشاط غير كافٍ';

  @override
  String get homeActivityFair => 'نشاط متوسط';

  @override
  String get homeActivityGood => 'نشاط جيد';

  @override
  String get homeActivityDone => 'تم بلوغ الهدف';

  @override
  String get homeKilometers => 'كيلومتر';

  @override
  String get homeFellAsleep => 'غفوت';

  @override
  String get homeFellAsleepSubtitle => 'بداية النوم';

  @override
  String get homeNightLowHrv => 'تقلب نبض منخفض';

  @override
  String get homeNightHighHr => 'نبض مرتفع أثناء النوم';

  @override
  String get homeNightLowHr => 'نبض منخفض أثناء النوم';

  @override
  String get homeNightLowSpo2 => 'انخفاض أكسجين الدم';

  @override
  String get homeRestingLabel => 'معدل النبض أثناء الراحة';

  @override
  String get homeAverageLabel => 'المتوسط';

  @override
  String get homeLowestLabel => 'الأدنى';

  @override
  String get bioAgeCollectingTitle => 'جارٍ جمع البيانات';

  @override
  String bioAgeCollectingBody(int days) {
    return 'يحتاج أول تقرير لعمرك البيولوجي إلى بيانات كاملة لمدة $days يومًا متتاليًا على الأقل.';
  }

  @override
  String get bioAgeCollectingProgress => 'البيانات المجمّعة';

  @override
  String bioAgeCollectingDays(int done, int total) {
    return '$done/$total يوم';
  }

  @override
  String bioAgeRemaining(int days) {
    return 'متبقٍ $days يوم';
  }

  @override
  String get bioAgeKeepGoing =>
      'استمر في ارتداء السوار وسترى عمرك البيولوجي قريبًا.';

  @override
  String get bioAgeDailyRequired => 'البيانات المطلوبة يوميًا';

  @override
  String get bioAgeDataSleep => 'النوم';

  @override
  String get bioAgeDataHeartRate => 'نبض القلب';

  @override
  String get bioAgeDataExercise => 'التمرين';

  @override
  String get bioAgeDataSteps => 'الخطوات';

  @override
  String get bioAgeToday => 'وصلت اليوم';

  @override
  String get bioAgeNotToday => 'لم تصل اليوم بعد';

  @override
  String get bioAgeOptional => 'اختياري';

  @override
  String get bioAgeAgeCheckTitle => 'تأكد من صحة العمر في ملفك الشخصي.';

  @override
  String get bioAgeAgeCheckBody =>
      'يُحسب عمرك البيولوجي ومؤشراتك الصحية بناءً على عمرك الحقيقي.';

  @override
  String get bioAgeTipsTitle => 'نصائح لجمع البيانات';

  @override
  String get bioAgeTipSleep => 'ارتدِ السوار كل ليلة ليُسجَّل نومك كاملًا.';

  @override
  String get bioAgeTipHeart =>
      'ارتدِ السوار طوال اليوم للحصول على قراءات نبض دقيقة.';

  @override
  String get bioAgeTipActivity => 'سجّل خطواتك وتمارينك اليومية.';

  @override
  String get sleepScoreLabel => 'درجة النوم';

  @override
  String get sleepBedTime => 'وقت النوم';

  @override
  String get sleepWakeTime => 'وقت الاستيقاظ';

  @override
  String get sleepDistribution => 'توزيع مراحل النوم';

  @override
  String get sleepIdealRange => 'النطاق المثالي';

  @override
  String sleepIdealValue(int low, int high) {
    return 'المثالي $low–$high٪';
  }

  @override
  String get sleepPattern => 'نمط النوم';

  @override
  String get sleepInBed => 'الوقت في السرير';

  @override
  String get sleepEfficiency => 'كفاءة النوم';

  @override
  String get sleepLatency => 'مدة الدخول في النوم';

  @override
  String get sleepDebt => 'دَين النوم';

  @override
  String get sleepNoDebt => 'لا يوجد';

  @override
  String get sleepDuringHeartRate => 'نبض القلب أثناء النوم';

  @override
  String get sleepDuringSpo2 => 'أكسجين الدم أثناء النوم';

  @override
  String get sleepDuringHrv => 'تقلب نبض القلب أثناء النوم';

  @override
  String get sleepNaps => 'القيلولات';

  @override
  String get sleepNoNaps => 'لا توجد قيلولات';

  @override
  String sleepSummaryDebt(String duration, String debt) {
    return 'نمت $duration؛ مقارنةً بحاجتك اليومية البالغة 8 ساعات لديك دَين نوم قدره $debt.';
  }

  @override
  String sleepSummaryEnough(String duration) {
    return 'نمت $duration وغطّيت حاجتك اليومية.';
  }

  @override
  String get sleepSummaryLowDeep =>
      'نومك العميق أقل من النطاق الموصى به؛ قد يساعد تجنّب الكافيين والوجبات الثقيلة مساءً.';

  @override
  String sleepSummaryLowEfficiency(int value) {
    return 'قضيت وقتًا طويلًا مستيقظًا في السرير؛ كفاءة نومك $value٪.';
  }

  @override
  String get sleepSummaryNote =>
      'هذا تقييم التطبيق لبيانات السوار، وليس تقييمًا طبيًا.';

  @override
  String sleepStagesChart(String start, String end) {
    return 'مراحل النوم من $start إلى $end';
  }

  @override
  String get recoveryTitle => 'التعافي';

  @override
  String get recoveryExcellent => 'ممتاز';

  @override
  String get recoveryGood => 'جيد';

  @override
  String get recoveryNormal => 'طبيعي';

  @override
  String get recoveryPoor => 'ضعيف';

  @override
  String get recoveryInadequate => 'غير كافٍ';

  @override
  String get recoveryOptimal => 'المثالي';

  @override
  String get recoveryAssessment => 'التقييم';

  @override
  String get recoveryCommentExcellent =>
      'تعافيت جيدًا جدًا؛ يوم مناسب لتمرين مكثف.';

  @override
  String get recoveryCommentGood =>
      'تعافيت جيدًا؛ يمكنك ممارسة تمرينك المعتاد.';

  @override
  String get recoveryCommentNormal =>
      'التعافي متوسط مع إرهاق خفيف. يُنصح بنشاط خفيف.';

  @override
  String get recoveryCommentPoor =>
      'التعافي ضعيف؛ خفّف الوتيرة اليوم وأعطِ الأولوية للراحة.';

  @override
  String get recoveryCommentInadequate =>
      'لم يتعافَ جسمك بما يكفي؛ استرح اليوم ونم مبكرًا.';

  @override
  String get recoveryHrvLow =>
      'تقلب نبض قلبك أقل من المعتاد؛ ربما لا يزال جسمك يتعافى.';

  @override
  String get recoveryRhrHigh => 'نبض قلبك أثناء الراحة أعلى من المعتاد.';

  @override
  String get recoveryNote =>
      'تقدير التطبيق من بيانات السوار، وليس تقييمًا طبيًا.';

  @override
  String get recoveryIndicators => 'مؤشرات التعافي';

  @override
  String get recoveryRestingHr => 'نبض الراحة';

  @override
  String get recoveryHrv => 'تقلب نبض القلب';

  @override
  String get recoveryStress => 'التوتر';

  @override
  String get recoverySleepScore => 'درجة النوم';

  @override
  String recoveryUsual(String value) {
    return 'المعتاد $value';
  }

  @override
  String get recoveryTrend => 'الاتجاه';

  @override
  String get recoveryWeek => 'أسبوع';

  @override
  String get recoveryMonth => 'شهر';

  @override
  String recoveryRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get recoveryEmpty =>
      'يحتاج التعافي إلى بيانات تقلب النبض الليلي أو النوم. ارتدِ السوار الليلة.';

  @override
  String get recoveryTrendEmpty => 'لا توجد بيانات في هذه الفترة';

  @override
  String recoveryRingSemantics(String value, String level) {
    return 'تعافي اليوم $value، $level';
  }

  @override
  String recoveryTrendSemantics(String range, String value) {
    return 'اتجاه التعافي $range، المتوسط $value';
  }

  @override
  String homeStreakSemantics(int days) {
    return '$days يوم صالح، الإنجازات';
  }

  @override
  String get homeEnergyLabel => 'الطاقة';

  @override
  String get homeEnergyHigh => 'مرتفعة';

  @override
  String get homeEnergyNormal => 'طبيعية';

  @override
  String get homeEnergyLow => 'منخفضة';

  @override
  String homeEnergyVsYesterday(String delta) {
    return '$delta مقارنة بالأمس';
  }

  @override
  String get homeEnergySame => 'مثل الأمس';

  @override
  String get homeEnergyNoCompare => 'لا مقارنة مع الأمس';

  @override
  String get homeTrainingPlan => 'خطة التمرين';

  @override
  String get homeAiCollapse => 'طيّ';

  @override
  String get homeAiExpand => 'توسيع';

  @override
  String homeAiUpdated(String time) {
    return 'حُدّثت البيانات في $time';
  }

  @override
  String get homeAiReanalyze => 'أعد التحليل';

  @override
  String get homeAiNoData =>
      'لا توجد بيانات لتحليلها اليوم بعد. ارتدِ السوار وزامِن.';

  @override
  String homeAiLoad(String value) {
    return 'حملك اليومي اليوم $value/21.';
  }

  @override
  String get navAi => 'تحليل الذكاء الاصطناعي';

  @override
  String get planTitle => 'خطة تمرين اليوم';

  @override
  String get planIntenseTitle => 'تمرين مكثف';

  @override
  String get planIntenseBody =>
      'يمكنك الجري أو التمرين المتقطع لمدة 35–45 دقيقة.';

  @override
  String get planModerateTitle => 'تمرين معتدل';

  @override
  String get planModerateBody =>
      '30–40 دقيقة من المشي السريع أو ركوب الدراجة أو الجري الخفيف.';

  @override
  String get planLightTitle => 'نشاط خفيف';

  @override
  String get planLightBody => '20–30 دقيقة من المشي المريح أو التمدد.';

  @override
  String get planRestTitle => 'يوم راحة';

  @override
  String get planRestBody =>
      '10–15 دقيقة من التمدد أو التنفس؛ تجنّب التمارين المكثفة.';

  @override
  String planZone(String range, String zone) {
    return 'النبض المستهدف: $range ($zone)';
  }

  @override
  String planBasedOn(String value) {
    return 'مقترحة بناءً على تعافيك اليوم ($value).';
  }

  @override
  String get planNeedsData =>
      'تحتاج الخطة إلى بيانات تقلب النبض الليلي أو النوم. ارتدِ السوار الليلة.';

  @override
  String get planNote => 'هذا اقتراح من التطبيق؛ توقّف إذا شعرت بانزعاج.';

  @override
  String get planNeedsAge =>
      'أدخل عمرك في المعلومات الشخصية لمعرفة النبض المستهدف.';

  @override
  String get bioAgeUnlockTitle => 'اكشف عمرك البيولوجي';

  @override
  String bioAgeUnlockIn(int days) {
    return 'سيُكشف عمرك البيولوجي بعد $days يومًا.';
  }

  @override
  String get strainVeryLow => 'منخفض جدًا';

  @override
  String get strainNormal => 'طبيعي';

  @override
  String get strainModerate => 'متوسط';

  @override
  String get strainHigh => 'مرتفع';

  @override
  String get strainOverloaded => 'حمل زائد';

  @override
  String get strainAiTitle => 'تحليل الذكاء الاصطناعي';

  @override
  String get strainCommentVeryLow =>
      'بقي إجهادك العام منخفضًا اليوم، مع ضغط ضئيل على الجسم.';

  @override
  String get strainCommentNormal =>
      'كان حملك اليوم متوازنًا؛ نشاطك اليومي بمستوى جيد.';

  @override
  String get strainCommentModerate =>
      'بذلت جهدًا متوسطًا اليوم؛ هذا الحمل يحسّن لياقتك.';

  @override
  String get strainCommentHigh =>
      'كان إجهادك مرتفعًا اليوم؛ ادعم تعافيك بنوم جيد وسوائل كافية.';

  @override
  String get strainCommentOverloaded =>
      'تعرّض جسمك لإجهاد شديد اليوم؛ خطّط ليوم خفيف غدًا واسترح جيدًا.';

  @override
  String strainBelowOptimal(String low, String high) {
    return 'وفقًا لتعافيك يمكنك أن تتحرك أكثر قليلًا اليوم؛ الحمل المثالي لك $low–$high.';
  }

  @override
  String strainAboveOptimal(String low, String high) {
    return 'حملك أعلى من النطاق المثالي لتعافيك ($low–$high)؛ خصّص وقتًا للراحة.';
  }

  @override
  String get strainNote =>
      'تقدير التطبيق الخاص من النبض والخطوات والتمارين؛ ليس تقييمًا طبيًا.';

  @override
  String get strainIndicators => 'مؤشرات الحمل';

  @override
  String get strainSleep => 'النوم';

  @override
  String get strainAvgHr => 'متوسط النبض';

  @override
  String get strainSteps => 'خطوات';

  @override
  String get strainKcal => 'سعرة';

  @override
  String get strainWorkout => 'تمرين';

  @override
  String get strainEmpty =>
      'يحتاج الحمل اليومي إلى بيانات النبض أو الخطوات أو التمارين. ارتدِ السوار طوال اليوم.';

  @override
  String strainRingSemantics(String value, String level) {
    return 'الحمل اليومي $value، $level';
  }

  @override
  String strainTrendSemantics(String range, String value) {
    return 'اتجاه الحمل اليومي $range، المتوسط $value';
  }

  @override
  String get strainOpen => 'تفاصيل الحمل اليومي';

  @override
  String get wrTitle => 'تقرير التمرين';

  @override
  String get wrLoad => 'حمل التمرين';

  @override
  String get wrAvgHr => 'متوسط النبض';

  @override
  String get wrMaxHr => 'أقصى نبض';

  @override
  String get wrMet => 'المكافئ الأيضي';

  @override
  String get wrMetLight => 'نشاط خفيف';

  @override
  String get wrMetModerate => 'الحفاظ على اللياقة';

  @override
  String get wrMetVigorous => 'تعزيز التحمّل';

  @override
  String get wrMetCommentLight =>
      'تمرين بشدة خفيفة؛ ينشّط الدورة الدموية ويساعد على التعافي.';

  @override
  String get wrMetCommentModerate =>
      'تمرين بشدة متوسطة؛ يحافظ على لياقة القلب والعضلات.';

  @override
  String get wrMetCommentVigorous =>
      'تمرين بشدة عالية. ترفع هذه الأنشطة النبض بسرعة وتحسّن بوضوح قدرة القلب والرئتين وقوة العضلات والتحمّل.';

  @override
  String get wrRecovery => 'التعافي';

  @override
  String wrHrChart(String unit) {
    return 'معدل النبض ($unit)';
  }

  @override
  String get wrRange => 'النطاق';

  @override
  String get wrZones => 'مناطق النبض';

  @override
  String get wrNote =>
      'تقدير التطبيق الخاص من النبض والسعرات؛ ليس تقييمًا طبيًا.';

  @override
  String wrLoadSemantics(String value) {
    return 'حمل التمرين $value من 21';
  }

  @override
  String wrGaugeSemantics(String label, String value, String level) {
    return '$label $value، $level';
  }

  @override
  String wrChartSemantics(String range) {
    return 'النبض أثناء التمرين $range';
  }

  @override
  String get wrNoHeartRate => 'لم يُسجَّل النبض خلال هذا التمرين.';

  @override
  String get exerciseRecords => 'عرض سجلات التمارين';

  @override
  String get exerciseRecordsTitle => 'سجلات التمارين';

  @override
  String get exerciseMinutesUnit => 'دقيقة';

  @override
  String get exerciseTotalTime => 'المدة الإجمالية';

  @override
  String get exerciseTotalCount => 'العدد الإجمالي';

  @override
  String get exerciseMore => 'المزيد';

  @override
  String get exerciseGps => 'تمرين GPS';

  @override
  String get exerciseIndoor => 'تمرين داخلي';

  @override
  String get exerciseGpsNote =>
      'تسجيل المسار غير متاح بعد؛ المسافة تأتي من السوار.';

  @override
  String get exerciseGpsOff => 'إشارة GPS غير مستخدمة';

  @override
  String get exerciseGo => 'انطلق';

  @override
  String exerciseGoSemantics(String sport) {
    return 'ابدأ تمرين $sport';
  }

  @override
  String get exerciseResume => 'عودة';

  @override
  String get exerciseGoal => 'الهدف';

  @override
  String get exerciseGoalNone => 'بلا هدف';

  @override
  String get exerciseGoalTitle => 'هدف المدة';

  @override
  String get exerciseSportTitle => 'نوع الرياضة';

  @override
  String liveGoal(String value) {
    return 'الهدف: $value';
  }

  @override
  String get liveGoalReached => 'تم بلوغ الهدف';

  @override
  String get locationTitle => 'مشاركة الموقع';

  @override
  String get locationBanner => 'موقعك قيد المشاركة';

  @override
  String locationViewers(String names) {
    return 'يرون موقعك: $names';
  }

  @override
  String get locationOff => 'موقعك غير مشارك مع أحد.';

  @override
  String get locationOffShort => 'متوقف';

  @override
  String locationLastSent(String time) {
    return 'آخر إرسال: $time';
  }

  @override
  String get locationWaiting => 'جارٍ تحديد الموقع…';

  @override
  String get locationStart => 'بدء المشاركة';

  @override
  String get locationChoose => 'اختيار الأشخاص';

  @override
  String get locationStop => 'إيقاف المشاركة';

  @override
  String get locationNeedsGroup =>
      'لمشاركة موقعك، أنشئ مجموعة أو انضم إلى واحدة أولاً.';

  @override
  String get locationSharedWithMe => 'يشاركون موقعهم معك';

  @override
  String get locationNoneShared => 'لا أحد يشارك موقعه معك بعد.';

  @override
  String locationUpdated(String time) {
    return 'آخر موقع: $time';
  }

  @override
  String get locationMe => 'أنا';

  @override
  String get locationNote =>
      'يُرسل موقعك فقط إلى الأشخاص الذين تختارهم، وفقط أثناء فتح التطبيق. المشاركة متوقفة افتراضيًا ويمكنك إيقافها في أي وقت.';

  @override
  String get locationSheetTitle => 'من يمكنه رؤية موقعي؟';

  @override
  String get locationWholeGroup => 'المجموعة كلها';

  @override
  String get locationNoMembers => 'لم ينضم أحد إلى هذه المجموعة بعد.';

  @override
  String get locationSave => 'حفظ';

  @override
  String get locationProblemServiceOff => 'خدمات الموقع متوقفة في هاتفك.';

  @override
  String get locationProblemDenied => 'لم يُمنح إذن الموقع.';

  @override
  String get locationProblemDeniedForever =>
      'إذن الموقع متوقف؛ يمكنك تفعيله من إعدادات الهاتف.';

  @override
  String get locationProblemFailed =>
      'تعذّر تحديد الموقع؛ ستتم إعادة المحاولة قريبًا.';

  @override
  String get privacyLocationTitle => 'الموقع';

  @override
  String get privacyLocationBody =>
      'مشاركة الموقع متوقفة افتراضيًا. إذا فعّلتها، يُرسل موقع هاتفك فقط إلى أعضاء المجموعة الذين تختارهم، وفقط أثناء فتح التطبيق وكل بضع دقائق؛ ولا يُحتفظ بسجل للمواقع سوى آخر موقع ووقته. أثناء المشاركة يظهر مؤشر في كل شاشة من التطبيق، ويمكنك إيقاف المشاركة في أي وقت من الملف الشخصي > مجتمع الصحة > مشاركة الموقع.';

  @override
  String get asstName => 'Vita';

  @override
  String get asstTitle => 'Vita · المساعد الصحي';

  @override
  String get asstTagline => 'خطوات صغيرة، فرق كبير';

  @override
  String get asstHello => 'مرحبًا، أنا';

  @override
  String get asstIntro => 'أجيب عن أسئلتك بالاعتماد على بياناتك.';

  @override
  String get asstInputHint => 'اكتب رسالة…';

  @override
  String get asstSend => 'إرسال';

  @override
  String get asstTyping => 'Vita يكتب';

  @override
  String get asstOffline => 'دون اتصال: تُعدّ الإجابات على هاتفك وفق قواعد.';

  @override
  String get asstOnline =>
      'الذكاء الاصطناعي متصل: يُرسل سؤالك والأرقام الموجزة إلى خادمنا باسم مستعار.';

  @override
  String get asstNote =>
      'لا يقدّم Vita تشخيصًا طبيًا ولا يوصي بأدوية. في حالات الطوارئ اتصل بـ 112.';

  @override
  String get asstSuggestReport => 'هل يمكنك إعداد تقرير صحتي لليوم؟';

  @override
  String get asstSuggestTraining => 'هل تقترح برنامج تمرين يناسب حالتي الصحية؟';

  @override
  String get asstSuggestSleep => 'كيف كان نومي الليلة الماضية؟';

  @override
  String get asstSuggestHeart => 'كيف حال قلبي وتخطيط القلب؟';

  @override
  String get asstGreeting =>
      'مرحبًا! أنا Vita، مساعدك الصحي. يمكنك سؤالي عن نومك ونبضك وتعافيك وحملك اليومي وتوترك وتسجيلات تخطيط القلب وعمرك البيولوجي وخطواتك وتمارينك.';

  @override
  String get asstThanks => 'على الرحب والسعة! أنا هنا إن كان لديك سؤال آخر.';

  @override
  String get asstUnknown =>
      'لم أفهم ذلك تمامًا. يمكنك أن تسأل: كيف كان نومي، تقرير اليوم، نبضي، تعافيّ، حملي، توتري، تخطيط قلبي، عمري البيولوجي، خطواتي، أو تمرين يناسبني.';

  @override
  String get asstEmergency =>
      'ما تصفه قد يكون حالة طارئة. اتصل بـ 112 فورًا أو توجّه إلى أقرب قسم طوارئ. لا يمكن للسوار ولا لهذا التطبيق تقييم حالة طارئة.';

  @override
  String get asstNoDiagnosis =>
      'لا أستطيع التشخيص أو اقتراح أدوية أو جرعات؛ يُرجى استشارة طبيبك. يمكنني أن أخبرك بما أراه في بياناتك.';

  @override
  String get asstNoData =>
      'لا توجد بيانات كافية حول هذا بعد. كلما ارتديت السوار وزامنته، استطعت أن أخبرك أكثر.';

  @override
  String asstSleep(String start, String end, String duration) {
    return 'نمت الليلة الماضية $duration، من $start إلى $end.';
  }

  @override
  String asstSleepScore(String score) {
    return 'درجة نومك $score/100.';
  }

  @override
  String asstSleepEfficiency(String value) {
    return 'قضيت $value٪ من وقتك في السرير نائمًا.';
  }

  @override
  String asstSleepDebt(String duration) {
    return 'نمت أقل من حاجتك بمقدار $duration؛ حاول أن تنام أبكر قليلًا الليلة.';
  }

  @override
  String get asstSleepGood =>
      'مدة نومك ضمن النطاق الموصى به من 7 إلى 9 ساعات؛ استمر على ذلك.';

  @override
  String asstRecovery(String score, String level) {
    return 'تعافيك اليوم $score/100 ($level).';
  }

  @override
  String asstHrv(String value, String baseline) {
    return 'تقلّب نبضك الليلي (HRV) $value مللي ثانية؛ والمعتاد لديك خلال 14 يومًا $baseline مللي ثانية.';
  }

  @override
  String asstRestingHr(String value, String baseline) {
    return 'نبضك أثناء الراحة $value نبضة/دقيقة؛ والمعتاد لديك $baseline.';
  }

  @override
  String asstHeart(String avg, String min, String max) {
    return 'متوسط نبضك اليوم $avg نبضة/دقيقة؛ الأدنى $min والأعلى $max.';
  }

  @override
  String asstEcg(String date, String result) {
    return 'آخر تخطيط لقلبك ($date): $result.';
  }

  @override
  String get asstEcgNormal => 'نظم منتظم، ولا شيء لافت';

  @override
  String get asstEcgFlagged =>
      'هناك ملاحظة تستحق الانتباه؛ أنصحك بعرض التسجيل على طبيبك';

  @override
  String get asstEcgUnknown => 'التسجيل غير كافٍ للتقييم';

  @override
  String get asstEcgNone =>
      'لا توجد لديك تسجيلات تخطيط قلب بعد. يمكنك إجراء تسجيل من شاشة تخطيط القلب في تبويب الصحة.';

  @override
  String get asstEcgNote => 'تقييم تخطيط القلب تقييم أولي آلي وليس تشخيصًا.';

  @override
  String asstStrain(String value, String low, String high) {
    return 'حملك اليوم $value/21؛ والنطاق المثالي لتعافيك $low–$high.';
  }

  @override
  String asstStrainPlain(String value) {
    return 'حملك اليوم $value/21.';
  }

  @override
  String asstStress(String value) {
    return 'متوسط توترك اليوم $value/100.';
  }

  @override
  String get asstStressTip =>
      'قد تساعد بضع دقائق من التنفس البطيء والمشي القصير خلال اليوم على خفض التوتر.';

  @override
  String asstSteps(String steps, String goal) {
    return 'مشيت اليوم $steps خطوة؛ والهدف اليومي $goal.';
  }

  @override
  String asstStepsLeft(String left) {
    return 'تبقّى $left خطوة للوصول إلى الهدف؛ تكفي نزهة قصيرة.';
  }

  @override
  String get asstStepsDone => 'لقد بلغت هدفك اليومي من الخطوات، أحسنت!';

  @override
  String asstBioAge(String bio, String age) {
    return 'عمرك البيولوجي $bio، وعمرك الفعلي $age.';
  }

  @override
  String get asstBioYounger => 'تُظهر بياناتك صورة أصغر سنًا من أقرانك.';

  @override
  String get asstBioOlder =>
      'قد يساعد النوم المنتظم والمزيد من الحركة على تقليص هذا الفارق.';

  @override
  String asstBioCollecting(String days) {
    return 'يجري جمع البيانات لتقرير العمر البيولوجي: $days/21 يومًا.';
  }

  @override
  String get asstBioNeedsAge =>
      'أدخل عمرك في ملفك الشخصي للحصول على العمر البيولوجي.';

  @override
  String asstWorkouts(String count, String duration) {
    return 'في الأيام السبعة الماضية أجريت $count تمارين، بمجموع $duration.';
  }

  @override
  String get asstTrainingHigh =>
      'تعافيك مرتفع، لذا يناسبك اليوم تمرين مكثف. مثال: 10 دقائق إحماء، ثم 4 × 4 دقائق جري أو دراجة بإيقاع سريع (منطقة النبض 3–4) مع 3 دقائق خفيفة بينها، ثم 10 دقائق تهدئة.';

  @override
  String get asstTrainingMid =>
      'تعافيك متوسط: يناسبك اليوم 30–45 دقيقة من المشي السريع أو الدراجة أو الجري الخفيف (منطقة النبض 2).';

  @override
  String get asstTrainingLow =>
      'تعافيك منخفض: اجعل الراحة أولويتك اليوم. يكفي 20–30 دقيقة من المشي الخفيف أو التمدد.';

  @override
  String get asstTrainingUnknown =>
      'لا يمكن حساب تعافيك بعد؛ ابدأ بمشي سريع لمدة 30 دقيقة وزِد تدريجيًا حسب شعورك.';

  @override
  String asstTrainingWeek(String duration) {
    return 'الهدف الأسبوعي 150 دقيقة على الأقل من النشاط المعتدل؛ وأنجزت $duration في الأيام السبعة الماضية.';
  }

  @override
  String get asstTrainingSafety =>
      'توقف فورًا إذا شعرت بألم في الصدر أو دوار أو ضيق تنفس غير معتاد.';

  @override
  String asstReportIntro(String date) {
    return 'ملخصك ليوم $date:';
  }

  @override
  String get asstFailed =>
      'تعذّر الوصول إلى الخادم؛ أُعدّت هذه الإجابة على هاتفك.';

  @override
  String get privacyAiTitle => 'الذكاء الاصطناعي';

  @override
  String get privacyAiBody =>
      'يعمل تقرير الذكاء الاصطناعي والمساعد الصحي Vita افتراضيًا على هاتفك وفق قواعد، ولا تغادر أي بيانات الهاتف. إذا منحت موافقة الذكاء الاصطناعي، تُرسل إلى بوابتنا باسمك المستعار ملخصات أسبوعية للتقرير، وللمساعد سؤالك ورسائلك الأخيرة وأرقام اليوم الموجزة (مدة النوم، التعافي، الحمل، متوسط النبض، التوتر، الخطوات، نتيجة التقييم الأولي لتخطيط القلب، العمر)، وتنقلها البوابة إلى خدمة Claude للذكاء الاصطناعي من Anthropic (الولايات المتحدة) لإعداد الإجابة. لا يُرسل اسمك أو رقم هويتك أو عنوان جهازك أو القياسات الخام. يمكنك سحب الموافقة في أي وقت من شاشة تقرير الذكاء الاصطناعي. لا يقدّم الذكاء الاصطناعي تشخيصًا ولا يوصي بأدوية.';

  @override
  String get homeNightMore => 'مزيد من المعلومات';

  @override
  String get bedtimeTitle => 'روتين النوم';

  @override
  String get bedtimeWindDown => 'حان وقت الاسترخاء';

  @override
  String get bedtimeWindDownBody =>
      'انتهى عمل اليوم. خفّف الإضاءة، وضع الهاتف بعيدًا، ودع جسمك يهدأ. تنفّس ببطء من أنفك وأخرج النفس بهدوء أكبر. اترك الباقي لليل.';

  @override
  String get bedtimeChartTitle => 'وقت النوم';

  @override
  String get bedtimeIdeal => 'وقت النوم المثالي';

  @override
  String get bedtimeIdealRange => 'النطاق المثالي';

  @override
  String bedtimeRangeValue(String time, int minutes) {
    return '$time ±$minutes د';
  }

  @override
  String get bedtimeOnTrack => 'ضمن النطاق';

  @override
  String get bedtimeOff => 'انحراف';

  @override
  String bedtimeWeekSummary(int count, int total) {
    return 'الليالي ضمن النطاق المثالي: $count/$total';
  }

  @override
  String get bedtimeEmpty =>
      'لا توجد أوقات نوم مسجلة هذا الأسبوع. ارتدِ السوار ليلًا؛ عند تسجيل نومك يظهر وقت نومك هنا.';

  @override
  String bedtimePointSemantics(String day, String time, String status) {
    return '$day: $time، $status';
  }

  @override
  String get bedtimeTipTitle => 'كيف تجد وقت نوم ثابتًا';

  @override
  String get bedtimeTipBody =>
      'النوم في الوقت نفسه تقريبًا كل مساء يساعد ساعتك الداخلية على الانتظام. يكون التعافي عادةً أفضل بعد الليالي ضمن النطاق المثالي. إذا انحرف روتينك لبضع ليالٍ، فقدّم وقت نومك 15-30 دقيقة كل مساء لتعود إليه تدريجيًا.';

  @override
  String get milestonesTitle => 'الإنجازات';

  @override
  String get milestonesDaysWorn => 'أيام الارتداء';

  @override
  String get milestonesKeepGoing => 'واصل، شارة جديدة في الطريق.';

  @override
  String get milestonesStart =>
      'ارتدِ السوار ليلًا؛ 4 ساعات من النوم الرئيسي تُحتسب يومًا واحدًا.';

  @override
  String get milestonesThisMonth => 'هذا الشهر';

  @override
  String get milestonesThisYear => 'هذا العام';

  @override
  String milestonesProgress(int done, int left, String badge) {
    return 'الأيام الصالحة: $done. بقي $left حتى شارة «$badge».';
  }

  @override
  String get milestonesProgressHint => 'ارتدِه كل ليلة لفتح مزيد من الشارات.';

  @override
  String get milestonesAllDone => 'فتحت كل الشارات. التزام رائع!';

  @override
  String milestonesRun(int days) {
    return '$days متتالية';
  }

  @override
  String get milestonesCalendar => 'تقويم الارتداء';

  @override
  String get milestonesValid => 'احتُسب';

  @override
  String get milestonesInvalid => 'لم يُحتسب';

  @override
  String milestonesDayValid(String date) {
    return '$date، احتُسب';
  }

  @override
  String milestonesDayInvalid(String date) {
    return '$date، لم يُحتسب';
  }

  @override
  String get milestonesPrevMonth => 'الشهر السابق';

  @override
  String get milestonesNextMonth => 'الشهر التالي';

  @override
  String get milestonesBadges => 'الشارات';

  @override
  String milestonesBadgeDays(int days) {
    return '$days يوم صالح';
  }

  @override
  String milestonesBadgeOpen(String badge, int days) {
    return '$badge، $days يوم صالح، مفتوحة';
  }

  @override
  String milestonesBadgeLocked(String badge, int days) {
    return '$badge، $days يوم صالح، مقفلة';
  }

  @override
  String get milestoneBadge3 => 'الخطوة الأولى';

  @override
  String get milestoneBadge7 => 'الأسبوع الأول';

  @override
  String get milestoneBadge14 => 'العادة';

  @override
  String get milestoneBadge21 => 'الإيقاع';

  @override
  String get milestoneBadge30 => 'شهر كامل';

  @override
  String get milestoneBadge60 => 'الثبات';

  @override
  String get milestoneBadge75 => 'الالتزام';

  @override
  String get milestoneBadge100 => 'مئة يوم';

  @override
  String get milestoneBadge180 => 'نصف عام';

  @override
  String get milestoneBadge365 => 'عام كامل';

  @override
  String get milestoneBadge500 => 'خمسمئة';

  @override
  String get milestoneBadge1000 => 'ألف يوم';

  @override
  String get milestonesRules => 'قواعد الارتداء';

  @override
  String get milestonesRuleLead =>
      'ارتدِه 4 ساعات على الأقل من النوم الرئيسي لتحصل على يوم صالح واحد.';

  @override
  String get milestonesRule1 =>
      'نبض القلب الليلي وتقلّب النبض يغذّيان التعافي والعمر البيولوجي وغيرها من المؤشرات. كلما زادت الأيام زادت موثوقية النتائج.';

  @override
  String get milestonesRule2 => 'ارتدِه بانتظام لتحصل على صورة صحية أوضح.';

  @override
  String get milestonesRule3 =>
      'فاتك يوم؟ لن يُحتسب فقط، وتبقى أيامك المجمّعة.';

  @override
  String get homeBodyEntry => 'أضف الوزن وقياسات الجسم';

  @override
  String get homeDeviceTooltip => 'تفاصيل السوار';

  @override
  String get homePairTooltip => 'إقران سوار';

  @override
  String get pairIntroNoteTitle => 'ملاحظة';

  @override
  String get pairIntroNote =>
      'ضع السوار على الشاحن ليُشحن ويستيقظ. ثم اضغط «بدء البحث».';

  @override
  String get pairSearchingTitle => 'جارٍ البحث عن السوار';

  @override
  String pairFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عُثر على $count جهاز',
      many: 'عُثر على $count جهازًا',
      few: 'عُثر على $count أجهزة',
      two: 'عُثر على جهازين',
      one: 'عُثر على جهاز واحد',
      zero: 'لم يُعثر على أجهزة',
    );
    return '$_temp0';
  }

  @override
  String get pairScanAgain => 'ابحث مجددًا';

  @override
  String get personalPhotoChange => 'تغيير صورة الملف الشخصي';

  @override
  String get personalPhotoGallery => 'اختيار من المعرض';

  @override
  String get personalPhotoCamera => 'التقاط صورة';

  @override
  String get personalPhotoRemove => 'إزالة الصورة';

  @override
  String get personalPhotoFailed => 'تعذّر الحصول على الصورة.';

  @override
  String get personalPhotoNote => 'تُحفظ الصورة على هذا الهاتف فقط.';

  @override
  String get personalNickname => 'الاسم المستعار';

  @override
  String get personalBirthDate => 'تاريخ الميلاد';

  @override
  String get personalSex => 'الجنس';

  @override
  String get personalAdd => 'إضافة';

  @override
  String personalHeightValue(int cm) {
    return '$cm سم';
  }

  @override
  String get personalAccount => 'الحساب';

  @override
  String personalAccountPortal(String id) {
    return 'البوابة · $id';
  }

  @override
  String get personalAccountLocal => 'على هذا الهاتف فقط';

  @override
  String get personalDelete => 'حذف الحساب';

  @override
  String get personalDeleteWarning =>
      'لا يمكن التراجع عن الحذف، يُرجى الانتباه.';

  @override
  String get personalSignOut => 'تسجيل الخروج';

  @override
  String get personalDeviceSaveFailed =>
      'حُفظ على الهاتف؛ تعذّرت كتابته في السوار.';

  @override
  String get signOutTitle => 'تسجيل الخروج؟';

  @override
  String signOutBody(String email) {
    return 'يتم تسجيل خروجك من حسابك على هذا الهاتف ويُقطع الاتصال بالسوار. لا تُحذف قياساتك. للعودة إلى حسابك، سجّل الدخول باستخدام $email في شاشة البداية.';
  }

  @override
  String get deleteAccountTitle => 'حذف حسابك؟';

  @override
  String get deleteAccountBody =>
      'تُحذف جميع القياسات وتسجيلات تخطيط القلب والمعلومات الشخصية والإعدادات على هذا الهاتف، ويُلغى إقران السوار. تنتهي مشاركاتك مع الأطباء والمؤسسات والعائلة، ويُحذف حسابك وبياناتك في البوابة. تُحفظ سجلات الوصول لأن القانون يفرض ذلك. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String deleteAccountType(String word) {
    return 'اكتب $word للتأكيد';
  }

  @override
  String get deleteAccountWord => 'حذف';

  @override
  String get deleteAccountButton => 'حذف نهائي';

  @override
  String get deleteAccountFailed =>
      'تعذّر الوصول إلى البوابة؛ لم يُحذف شيء. تحقق من اتصالك بالإنترنت وحاول مجددًا.';

  @override
  String get emailRow => 'البريد الإلكتروني';

  @override
  String get emailTitle => 'التسجيل بالبريد الإلكتروني';

  @override
  String get emailIntro =>
      'اربط بريدك الإلكتروني بحسابك. إذا غيّرت هاتفك، تسجّل الدخول برمز يُرسل إلى هذا العنوان دون كلمة مرور. يُستخدم العنوان لإرسال الرموز فقط.';

  @override
  String get emailField => 'عنوان البريد الإلكتروني';

  @override
  String get emailSend => 'إرسال الرمز';

  @override
  String emailCodeSent(String email) {
    return 'أرسلنا رمزًا من 6 أرقام إلى $email. الرمز صالح لمدة 15 دقيقة.';
  }

  @override
  String get emailCodeField => 'رمز من 6 أرقام';

  @override
  String get emailVerify => 'تحقّق';

  @override
  String get emailResend => 'إعادة إرسال الرمز';

  @override
  String get emailChangeAddress => 'تغيير العنوان';

  @override
  String get emailInvalid => 'أدخل عنوان بريد إلكتروني صالحًا.';

  @override
  String get emailInUse => 'هذا البريد مرتبط بحساب آخر.';

  @override
  String get emailTooSoon => 'انتظر نحو نصف دقيقة لطلب رمز جديد.';

  @override
  String get emailWrongCode => 'الرمز غير صحيح أو انتهت صلاحيته.';

  @override
  String get emailOffline =>
      'تعذّر الوصول إلى البوابة. تحقق من اتصالك بالإنترنت وحاول مجددًا.';

  @override
  String get emailLinked => 'البريد المرتبط بحسابك';

  @override
  String get emailVerifiedBadge => 'تم التحقق';

  @override
  String get emailLinkedInfo =>
      'على هاتف جديد، اضغط «تسجيل الدخول بالبريد الإلكتروني» في شاشة البداية وأدخل الرمز المرسل إلى هذا العنوان.';

  @override
  String get emailRemove => 'إزالة البريد الإلكتروني';

  @override
  String get emailRemoveTitle => 'إزالة البريد الإلكتروني؟';

  @override
  String get emailRemoveBody =>
      'لن تتمكن من تسجيل الدخول بالبريد من هاتف آخر. يظل رمز الاسترداد صالحًا.';

  @override
  String get emailDone => 'تم التحقق من بريدك الإلكتروني.';

  @override
  String emailDemoHint(String code) {
    return 'نسخة تجريبية: لا يُرسل بريد، والرمز هو $code.';
  }

  @override
  String get emailLoginTitle => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get emailLoginIntro =>
      'أدخل البريد المرتبط بحسابك وسنرسل رمز الدخول. تنتقل اتصالاتك بالطبيب والمؤسسة والعائلة إلى هذا الهاتف. لا تنتقل القياسات من الهاتف القديم؛ ويُجلب ما بقي في السوار عند الاتصال.';

  @override
  String emailLoginSent(String email) {
    return 'إذا كان هذا العنوان مرتبطًا بحساب، فقد أرسلنا رمزًا من 6 أرقام إلى $email.';
  }

  @override
  String get emailLoginButton => 'تسجيل الدخول';

  @override
  String get emailLoginDone => 'أصبح حسابك على هذا الهاتف.';

  @override
  String get emailLoginLink => 'لديّ حساب: تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get signOutNeedsEmailTitle => 'اربط بريدًا إلكترونيًا أولًا';

  @override
  String get signOutNeedsEmailBody =>
      'بعد تسجيل الخروج، لا يمكنك العودة إلى حسابك إلا عبر البريد الإلكتروني. لم يُربط بريد إلكتروني بحسابك بعد.';

  @override
  String get signOutLinkEmail => 'ربط البريد الإلكتروني';

  @override
  String get welcomeTagline => 'بيانات سوارك الصحية في مكان واحد آمن.';

  @override
  String get welcomeStart => 'ابدأ';

  @override
  String get newAccountTitle => 'إنشاء حساب جديد؟';

  @override
  String newAccountBody(String email) {
    return 'تُحذف من هذا الهاتف قياسات $email ومعلوماته الشخصية وإقران السوار. يبقى الحساب في البوابة، ويمكنك الدخول إليه مجددًا بالبريد الإلكتروني.';
  }

  @override
  String get newAccountConfirm => 'إنشاء حساب جديد';

  @override
  String get emailLoginOtherAccount =>
      'تم الدخول إلى حساب آخر؛ حُذفت بيانات الحساب السابق من هذا الهاتف.';

  @override
  String get setupTitle => 'لنتعرّف عليك';

  @override
  String get setupHint =>
      'تُحسب السعرات الحرارية ومناطق نبض القلب والعمر البيولوجي لك من هذه المعلومات. كلها اختيارية وتُحفظ على هذا الهاتف فقط.';

  @override
  String get setupChooseDate => 'اختر التاريخ';

  @override
  String get setupLaterNote =>
      'يمكنك تغييرها في أي وقت من الملف الشخصي > المعلومات الشخصية.';

  @override
  String get setupSave => 'احفظ وابدأ';

  @override
  String get setupSkip => 'ليس الآن';
}
