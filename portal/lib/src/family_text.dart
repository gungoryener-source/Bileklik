/// Aile web girişinin (`/panel/family`) metinleri: Türkçe (kaynak),
/// İngilizce, Arapça, Almanca. Hesap alanlarının ortak metinleri (e-posta,
/// şifre, hata iletileri) [ClinicText]'te.
///
/// Anahtar eksikse Türkçesi gösterilir; testte dört dilin aynı anahtarlara
/// ve yer tutuculara sahip olduğu denetlenir.
library;

class FamilyText {
  const FamilyText._(this.lang, this.strings);

  final String lang;
  final Map<String, String> strings;

  static FamilyText of(String lang) => switch (lang) {
    'en' => en,
    'ar' => ar,
    'de' => de,
    _ => tr,
  };

  static const all = [tr, en, ar, de];

  String operator [](String key) => strings[key] ?? tr.strings[key] ?? key;

  /// Yer tutucuları doldurur: `f('joined', {'group': 'Ailem'})`.
  String f(String key, Map<String, Object> args) {
    var s = this[key];
    for (final e in args.entries) {
      s = s.replaceAll('{${e.key}}', '${e.value}');
    }
    return s;
  }

  static const tr = FamilyText._('tr', {
    'brandSub': 'Aile',
    'loginTitle': 'Aile girişi',
    'loginHeadline': 'Ailenizin paylaştığını tarayıcıdan izleyin',
    'loginTagline':
        'Telefondaki Bileklik uygulamasında açılan aile grubuna katılın; üyelerin sizinle paylaştığı ölçümleri buradan görün.',
    'loginPoint1':
        'Yalnızca üyenin bu grupla paylaştığı türler görünür; neyi paylaşacağını kendisi seçer.',
    'loginPoint2':
        'Üye izin verdiyse son 24 saatin acil uyarıları en üstte görünür.',
    'loginPoint3':
        'Salt okunur: hiçbir ayarı değiştiremez, veri indiremezsiniz.',
    'loginSub': 'Aile hesabınızın e-posta ve şifresiyle girin.',
    'signIn': 'Giriş yap',
    'noAccount': 'Hesabınız yok mu?',
    'register': 'Aile hesabı oluştur',
    'clinicianLogin': 'Hekim ya da araştırmacı girişi',
    'familyQuestion': 'Aile üyesi misiniz?',
    'familyLogin': 'Aile girişi',
    'registerTitle': 'Aile hesabı oluştur',
    'registerIntro':
        'Aile hesabıyla, yakınınızın telefondaki Bileklik uygulamasından açtığı aile grubuna katılırsınız. Kodu grup sahibinden alın. Hesap açmak tek başına hiçbir veriyi göstermez.',
    'name': 'Adınız',
    'nameHint': 'Gruplarda bu adla görünürsünüz.',
    'errName': 'Adınızı yazın (en çok 40 karakter).',
    'terms':
        'Gizlilik politikasını okudum. Gördüğüm verilerin yalnızca paylaşan kişinin izniyle ve izni sürdükçe gösterildiğini biliyorum.',
    'create': 'Hesabı oluştur',
    'haveAccount': 'Hesabınız var mı? Giriş yapın',
    'homeTitle': 'Aile takibi',
    'homeIntro':
        'Grup üyelerinin sizinle paylaştığı veriler. Neyi paylaşacaklarını yalnızca kendileri seçer; bu sayfa salt okunurdur.',
    'readOnly': 'Salt okunur',
    'alertsTitle': 'Son 24 saatin acil uyarıları',
    'alertsNone': 'Son 24 saatte acil uyarı yok.',
    'alertsOn': 'Acil uyarı açık',
    'alertsOff': 'Acil uyarı kapalı',
    'alertsOffBody':
        'Bu üye acil durum uyarılarını grupla paylaşmıyor. Yalnızca o açabilir.',
    'noShares': 'Bu üye bu grupla henüz bir şey paylaşmıyor.',
    'noData': 'Paylaşılan türlerde son 7 günde veri gelmedi.',
    'sharedTypes': 'Paylaştıkları',
    'otherShared': 'Ayrıca paylaşılan: {list}',
    'unnamed': 'Adsız üye',
    'owner': 'Grup sahibi',
    'noOtherMembers': 'Grupta henüz sizden başka katılan üye yok.',
    'memberCount': '{n} üye',
    'leave': 'Gruptan ayrıl',
    'leaveTitle': '“{group}” grubundan ayrılınsın mı?',
    'leaveBody':
        'Ayrılırsanız üyelerin verisini artık görmezsiniz. Yeniden katılmak için kodu tekrar girmeniz gerekir.',
    'cancel': 'Vazgeç',
    'left': '“{group}” grubundan ayrıldınız.',
    'joined': '“{group}” grubuna katıldınız.',
    'alreadyMember': '“{group}” grubunun zaten üyesisiniz.',
    'joinTitle': 'Bir gruba katıl',
    'joinIntro':
        'Grup sahibi kodu telefonda Profil › Sağlık topluluğu bölümünden verir: grup kodu ya da size özel bir kod.',
    'code': 'Kod',
    'join': 'Katıl',
    'badCode':
        'Kod geçersiz. 6 karakteri kontrol edin; büyük-küçük harf önemli değil.',
    'throttled': 'Çok fazla hatalı deneme. Bir dakika sonra yeniden deneyin.',
    'noGroupsTitle': 'Henüz bir gruba katılmadınız',
    'noGroupsBody': 'Grup sahibinin verdiği kodu aşağıya yazın.',
    'disclaimer':
        'Değerler bileklikten gelir ve tanı değildir. Acil bir durumda 112’yi arayın.',
    'lastData': 'Son veri {ago}',
  });

  static const en = FamilyText._('en', {
    'brandSub': 'Family',
    'loginTitle': 'Family sign-in',
    'loginHeadline': 'Follow what your family shares, in your browser',
    'loginTagline':
        'Join the family group created in the Bileklik phone app and see the measurements its members share with you.',
    'loginPoint1':
        'You only see the types a member shares with this group; they choose what to share.',
    'loginPoint2':
        'If the member allows it, emergency alerts from the last 24 hours are shown at the top.',
    'loginPoint3':
        'Read-only: you cannot change any settings or download data.',
    'loginSub': 'Sign in with the email and password of your family account.',
    'signIn': 'Sign in',
    'noAccount': 'No account yet?',
    'register': 'Create a family account',
    'clinicianLogin': 'Doctor or researcher sign-in',
    'familyQuestion': 'Are you a family member?',
    'familyLogin': 'Family sign-in',
    'registerTitle': 'Create a family account',
    'registerIntro':
        'With a family account you join the family group your relative created in the Bileklik phone app. Get the code from the group owner. Creating an account shows no data on its own.',
    'name': 'Your name',
    'nameHint': 'This is the name shown in your groups.',
    'errName': 'Enter your name (up to 40 characters).',
    'terms':
        'I have read the privacy policy. I understand that I only see data with the permission of the person sharing it, and only while that permission lasts.',
    'create': 'Create account',
    'haveAccount': 'Already have an account? Sign in',
    'homeTitle': 'Family view',
    'homeIntro':
        'Data your group members share with you. Only they choose what to share; this page is read-only.',
    'readOnly': 'Read-only',
    'alertsTitle': 'Emergency alerts, last 24 hours',
    'alertsNone': 'No emergency alerts in the last 24 hours.',
    'alertsOn': 'Emergency alerts on',
    'alertsOff': 'Emergency alerts off',
    'alertsOffBody':
        'This member does not share emergency alerts with the group. Only they can turn this on.',
    'noShares': 'This member does not share anything with this group yet.',
    'noData': 'No data for the shared types in the last 7 days.',
    'sharedTypes': 'Shared',
    'otherShared': 'Also shared: {list}',
    'unnamed': 'Unnamed member',
    'owner': 'Group owner',
    'noOtherMembers': 'No one else has joined the group yet.',
    'memberCount': '{n} members',
    'leave': 'Leave group',
    'leaveTitle': 'Leave “{group}”?',
    'leaveBody':
        'If you leave, you will no longer see the members’ data. To rejoin you need to enter the code again.',
    'cancel': 'Cancel',
    'left': 'You left “{group}”.',
    'joined': 'You joined “{group}”.',
    'alreadyMember': 'You are already a member of “{group}”.',
    'joinTitle': 'Join a group',
    'joinIntro':
        'The group owner gets the code in the phone app under Profile › Health community: the group code or a personal code for you.',
    'code': 'Code',
    'join': 'Join',
    'badCode':
        'Invalid code. Check the 6 characters; upper or lower case does not matter.',
    'throttled': 'Too many wrong attempts. Try again in a minute.',
    'noGroupsTitle': 'You have not joined a group yet',
    'noGroupsBody': 'Enter the code from the group owner below.',
    'disclaimer':
        'Values come from the wristband and are not a diagnosis. In an emergency, call your local emergency number (112 in Europe).',
    'lastData': 'Last data {ago}',
  });

  static const ar = FamilyText._('ar', {
    'brandSub': 'العائلة',
    'loginTitle': 'دخول العائلة',
    'loginHeadline': 'تابع ما تشاركه عائلتك من المتصفح',
    'loginTagline':
        'انضم إلى مجموعة العائلة التي أُنشئت في تطبيق Bileklik على الهاتف، وشاهد القياسات التي يشاركها أعضاؤها معك.',
    'loginPoint1':
        'ترى فقط الأنواع التي يشاركها العضو مع هذه المجموعة، وهو وحده يختار ما يشاركه.',
    'loginPoint2':
        'إذا سمح العضو بذلك، تظهر تنبيهات الطوارئ خلال آخر 24 ساعة في الأعلى.',
    'loginPoint3': 'للقراءة فقط: لا يمكنك تغيير أي إعداد أو تنزيل البيانات.',
    'loginSub': 'سجّل الدخول بالبريد الإلكتروني وكلمة المرور لحساب العائلة.',
    'signIn': 'تسجيل الدخول',
    'noAccount': 'ليس لديك حساب؟',
    'register': 'إنشاء حساب عائلة',
    'clinicianLogin': 'دخول الطبيب أو الباحث',
    'familyQuestion': 'هل أنت من أفراد العائلة؟',
    'familyLogin': 'دخول العائلة',
    'registerTitle': 'إنشاء حساب عائلة',
    'registerIntro':
        'بحساب العائلة تنضم إلى مجموعة العائلة التي أنشأها قريبك في تطبيق Bileklik على الهاتف. احصل على الرمز من مالك المجموعة. إنشاء الحساب وحده لا يعرض أي بيانات.',
    'name': 'اسمك',
    'nameHint': 'يظهر هذا الاسم في مجموعاتك.',
    'errName': 'اكتب اسمك (40 حرفًا على الأكثر).',
    'terms':
        'قرأت سياسة الخصوصية. وأعلم أن البيانات التي أراها تُعرض فقط بإذن صاحبها وطوال مدة هذا الإذن.',
    'create': 'إنشاء الحساب',
    'haveAccount': 'لديك حساب؟ سجّل الدخول',
    'homeTitle': 'متابعة العائلة',
    'homeIntro':
        'البيانات التي يشاركها أعضاء مجموعتك معك. هم وحدهم يختارون ما يشاركونه؛ وهذه الصفحة للقراءة فقط.',
    'readOnly': 'للقراءة فقط',
    'alertsTitle': 'تنبيهات الطوارئ خلال آخر 24 ساعة',
    'alertsNone': 'لا توجد تنبيهات طوارئ خلال آخر 24 ساعة.',
    'alertsOn': 'تنبيهات الطوارئ مفعّلة',
    'alertsOff': 'تنبيهات الطوارئ متوقفة',
    'alertsOffBody':
        'هذا العضو لا يشارك تنبيهات الطوارئ مع المجموعة. هو وحده يمكنه تفعيلها.',
    'noShares': 'هذا العضو لا يشارك شيئًا مع هذه المجموعة بعد.',
    'noData': 'لم تصل بيانات للأنواع المشتركة خلال آخر 7 أيام.',
    'sharedTypes': 'ما يشاركه',
    'otherShared': 'ويشارك أيضًا: {list}',
    'unnamed': 'عضو بلا اسم',
    'owner': 'مالك المجموعة',
    'noOtherMembers': 'لم ينضم أحد غيرك إلى المجموعة بعد.',
    'memberCount': '{n} أعضاء',
    'leave': 'مغادرة المجموعة',
    'leaveTitle': 'مغادرة «{group}»؟',
    'leaveBody':
        'إذا غادرت فلن ترى بيانات الأعضاء بعد الآن. للعودة يجب إدخال الرمز مرة أخرى.',
    'cancel': 'إلغاء',
    'left': 'غادرت «{group}».',
    'joined': 'انضممت إلى «{group}».',
    'alreadyMember': 'أنت عضو في «{group}» بالفعل.',
    'joinTitle': 'الانضمام إلى مجموعة',
    'joinIntro':
        'يحصل مالك المجموعة على الرمز في تطبيق الهاتف من الملف الشخصي › مجتمع الصحة: رمز المجموعة أو رمز خاص بك.',
    'code': 'الرمز',
    'join': 'انضمام',
    'badCode': 'الرمز غير صالح. تحقّق من الأحرف الستة؛ حالة الأحرف لا تهم.',
    'throttled': 'محاولات خاطئة كثيرة. حاول مرة أخرى بعد دقيقة.',
    'noGroupsTitle': 'لم تنضم إلى أي مجموعة بعد',
    'noGroupsBody': 'اكتب الرمز الذي أعطاك إياه مالك المجموعة أدناه.',
    'disclaimer':
        'القيم مصدرها السوار وليست تشخيصًا. في حالة الطوارئ اتصل برقم الطوارئ المحلي.',
    'lastData': 'آخر بيانات {ago}',
  });

  static const de = FamilyText._('de', {
    'brandSub': 'Familie',
    'loginTitle': 'Familien-Anmeldung',
    'loginHeadline': 'Verfolgen Sie im Browser, was Ihre Familie teilt',
    'loginTagline':
        'Treten Sie der Familiengruppe aus der Bileklik-App bei und sehen Sie die Messwerte, die die Mitglieder mit Ihnen teilen.',
    'loginPoint1':
        'Sie sehen nur die Datentypen, die ein Mitglied mit dieser Gruppe teilt; was geteilt wird, entscheidet es selbst.',
    'loginPoint2':
        'Wenn das Mitglied es erlaubt, stehen Notfallhinweise der letzten 24 Stunden ganz oben.',
    'loginPoint3':
        'Nur lesen: Sie können keine Einstellungen ändern und keine Daten herunterladen.',
    'loginSub':
        'Melden Sie sich mit E-Mail und Passwort Ihres Familienkontos an.',
    'signIn': 'Anmelden',
    'noAccount': 'Noch kein Konto?',
    'register': 'Familienkonto erstellen',
    'clinicianLogin': 'Anmeldung für Ärzte und Forschende',
    'familyQuestion': 'Sind Sie ein Familienmitglied?',
    'familyLogin': 'Familien-Anmeldung',
    'registerTitle': 'Familienkonto erstellen',
    'registerIntro':
        'Mit einem Familienkonto treten Sie der Familiengruppe bei, die Ihr Angehöriger in der Bileklik-App angelegt hat. Den Code erhalten Sie vom Gruppeninhaber. Ein Konto allein zeigt noch keine Daten.',
    'name': 'Ihr Name',
    'nameHint': 'Unter diesem Namen erscheinen Sie in Ihren Gruppen.',
    'errName': 'Geben Sie Ihren Namen ein (höchstens 40 Zeichen).',
    'terms':
        'Ich habe die Datenschutzerklärung gelesen. Mir ist bewusst, dass ich Daten nur mit Erlaubnis der teilenden Person sehe und nur, solange diese Erlaubnis besteht.',
    'create': 'Konto erstellen',
    'haveAccount': 'Schon ein Konto? Anmelden',
    'homeTitle': 'Familienansicht',
    'homeIntro':
        'Daten, die Ihre Gruppenmitglieder mit Ihnen teilen. Was geteilt wird, entscheiden nur sie; diese Seite ist schreibgeschützt.',
    'readOnly': 'Nur lesen',
    'alertsTitle': 'Notfallhinweise der letzten 24 Stunden',
    'alertsNone': 'Keine Notfallhinweise in den letzten 24 Stunden.',
    'alertsOn': 'Notfallhinweise an',
    'alertsOff': 'Notfallhinweise aus',
    'alertsOffBody':
        'Dieses Mitglied teilt keine Notfallhinweise mit der Gruppe. Nur es selbst kann das einschalten.',
    'noShares': 'Dieses Mitglied teilt noch nichts mit dieser Gruppe.',
    'noData': 'Keine Daten zu den geteilten Typen in den letzten 7 Tagen.',
    'sharedTypes': 'Geteilt',
    'otherShared': 'Außerdem geteilt: {list}',
    'unnamed': 'Mitglied ohne Namen',
    'owner': 'Gruppeninhaber',
    'noOtherMembers': 'Außer Ihnen ist noch niemand beigetreten.',
    'memberCount': '{n} Mitglieder',
    'leave': 'Gruppe verlassen',
    'leaveTitle': '„{group}“ verlassen?',
    'leaveBody':
        'Danach sehen Sie die Daten der Mitglieder nicht mehr. Zum erneuten Beitritt müssen Sie den Code wieder eingeben.',
    'cancel': 'Abbrechen',
    'left': 'Sie haben „{group}“ verlassen.',
    'joined': 'Sie sind „{group}“ beigetreten.',
    'alreadyMember': 'Sie sind bereits Mitglied von „{group}“.',
    'joinTitle': 'Einer Gruppe beitreten',
    'joinIntro':
        'Der Gruppeninhaber findet den Code in der App unter Profil › Gesundheitsgemeinschaft: den Gruppencode oder einen persönlichen Code für Sie.',
    'code': 'Code',
    'join': 'Beitreten',
    'badCode':
        'Ungültiger Code. Prüfen Sie die 6 Zeichen; Groß- und Kleinschreibung spielt keine Rolle.',
    'throttled':
        'Zu viele Fehlversuche. Versuchen Sie es in einer Minute erneut.',
    'noGroupsTitle': 'Sie sind noch keiner Gruppe beigetreten',
    'noGroupsBody': 'Geben Sie unten den Code des Gruppeninhabers ein.',
    'disclaimer':
        'Die Werte stammen vom Armband und sind keine Diagnose. Rufen Sie im Notfall die 112 an.',
    'lastData': 'Letzte Daten {ago}',
  });
}
