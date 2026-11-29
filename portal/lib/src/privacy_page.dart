import 'dart:convert';

import 'package:shelf/shelf.dart';

import 'locale.dart';

/// Gizlilik politikası sayfası (`/gizlilik`, `/privacy`): herkese açık.
///
/// Google Play ve Health Connect incelemesi herkese açık bir gizlilik
/// politikası adresi ister. Metin uygulamadaki gizlilik ekranıyla
/// (`lib/l10n`, `privacy…` anahtarları) ve `docs/gizlilik-politikasi.md`
/// ile aynıdır; birini değiştirirken ötekileri de güncelleyin.
///
/// Dil: [PortalLocale] (`?lang=`, elle seçim, ülke, tarayıcı dili, İngilizce).
class PrivacyPage {
  const PrivacyPage._(this.title, this.draft, this.intro, this.sections);

  final String title;
  final String draft;
  final String intro;
  final List<(String, String)> sections;

  static PrivacyPage of(String lang) => switch (lang) {
    'en' => _en,
    'ar' => _ar,
    'de' => _de,
    _ => _tr,
  };

  static String _h(String s) => const HtmlEscape(
    HtmlEscapeMode(escapeLtGt: true, escapeQuot: true, escapeApos: true),
  ).convert(s);

  /// `GET /gizlilik` ve `GET /privacy`.
  static Response handle(Request r) {
    final lang = PortalLocale.of(r);
    final p = of(lang);
    final body = StringBuffer()
      ..write(PortalLocale.switcher(lang))
      ..write('<h1>${_h(p.title)}</h1>')
      ..write('<p class="note">${_h(p.draft)}</p>')
      ..write('<p>${_h(p.intro)}</p>');
    for (final (t, b) in p.sections) {
      body.write('<h2>${_h(t)}</h2><p>${_h(b)}</p>');
    }
    return Response.ok(
      '''<!doctype html>
<html lang="$lang" dir="${lang == 'ar' ? 'rtl' : 'ltr'}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="theme-color" content="#1F2E4D">
<title>${_h(p.title)} · Bileklik</title>
<style>
:root { color-scheme: dark; --fg: #FFFFFF; --muted: rgba(255,255,255,.75); --line: rgba(255,255,255,.18); --accent: #45D6B8; }
body { margin: 0; font: 17px/1.6 Manrope, "Segoe UI", system-ui, sans-serif; background: radial-gradient(55vmax 55vmax at 14% 10%, rgba(76,141,255,.28), transparent 70%), radial-gradient(55vmax 55vmax at 10% 88%, rgba(69,214,184,.16), transparent 70%), linear-gradient(180deg, #1F2E4D 0%, #34507A 45%, #0C1016 100%) fixed, #0C1016; color: var(--fg); -webkit-font-smoothing: antialiased; }
main { max-width: 760px; margin: 16px auto 48px; padding: 24px clamp(16px, 4vw, 36px) 40px; background: linear-gradient(135deg, rgba(255,255,255,.12), rgba(255,255,255,.02)), rgba(22,26,34,.62); border: 1px solid var(--line); border-radius: 28px; }
@media print { body { background: #fff; color: #000; } main { background: none; border: 0; } :root { --muted: #444; --accent: #0B6B58; } }
h1 { font-size: 1.8rem; margin: 16px 0; }
h2 { font-size: 1.2rem; margin: 28px 0 8px; }
a { color: var(--accent); }
${PortalLocale.switcherCss}
.note { border-inline-start: 4px solid var(--line); padding-inline-start: 12px; color: var(--muted); }
</style>
</head>
<body><main>$body</main></body>
</html>
''',
      headers: {
        'content-type': 'text/html; charset=utf-8',
        'content-security-policy':
            "default-src 'none'; style-src 'unsafe-inline'; base-uri 'none'; "
            "form-action 'none'; frame-ancestors 'none'",
        'x-content-type-options': 'nosniff',
        'referrer-policy': 'no-referrer',
      },
    );
  }

  static const _tr = PrivacyPage._(
    'Gizlilik politikası',
    'Taslak: Bu metin hukuk incelemesinden geçmedi. Veri sorumlusunun unvanı, adresi ve saklama süreleri yayından önce eklenecek.',
    'Bu metin, Bileklik uygulamasının ve portalının kişisel verilerinizi nasıl işlediğini 6698 sayılı Kişisel Verilerin Korunması Kanunu (KVKK) kapsamında anlatır.',
    [
      (
        'Hangi verileri işliyoruz?',
        'Bilekliğin ölçtükleri: nabız, kalp atış hızı değişkenliği (HRV), kandaki oksijen (SpO2), EKG, uyku, adım, egzersiz, vücut ısısı, stres ve tahmini tansiyon. Sizin girdikleriniz: yaş, boy, kilo, cinsiyet, vücut kompozisyonu ve hatırlatıcılar. Bilekliğin Bluetooth adresi. Adınız, TC kimlik numaranız ya da telefonunuz istenmez; portalda rastgele bir takma kimlikle tanınırsınız. E-posta adresinizi yalnızca isterseniz, hesabınıza başka telefondan girebilmek için verirsiniz; adres şifreli saklanır, yalnızca doğrulama ve giriş kodu göndermek için kullanılır ve sağlık verinizi görenlere gösterilmez. Tanıtım sitesindeki iş birliği formunu doldurursanız adınız, kurumunuz, e-postanız ve mesajınız yalnızca size dönmek için şifreli saklanır; sağlık verisiyle birleştirilmez. Ön kayıt formunda yalnızca e-postanız alınır ve uygulama mağazalara çıktığında tek bir duyuru için kullanılır.',
      ),
      (
        'Veriler nerede durur?',
        'Ölçümler telefonunuzda şifreli bir veritabanında durur; anahtarı telefonun güvenli bölgesindedir (iOS Keychain, Android Keystore). Bu veriler telefon yedeğine girmez. Portala yalnızca paylaşmayı seçtiğiniz türler gider ve orada da şifreli saklanır. Takma adınız, doğum tarihiniz ve profil resminiz yalnızca telefonda kalır; doğum tarihinizden hesaplanan yaş bilekliğe yazılır.',
      ),
      (
        'Neden işliyoruz?',
        'Ölçümlerinizi size göstermek; sizin seçtiğiniz hekim, araştırma kurumu ve aile üyeleriyle paylaşmak; isterseniz Apple Sağlık ya da Health Connect\'e yazmak. Verileriniz reklam için kullanılmaz ve satılmaz.',
      ),
      (
        'Hukuki sebep',
        'Sağlık verileri özel nitelikli kişisel veridir ve açık rızanızla işlenir (KVKK madde 6). Her paylaşım için ayrı rıza alınır: kiminle, hangi türlerin, ne kadar süreyle paylaşılacağını siz seçersiniz ve rızanızı istediğiniz an geri alırsınız.',
      ),
      (
        'Kimlerle paylaşılır?',
        'Yalnızca rıza verdiğiniz hekim, araştırma kurumu ya da aile grubu üyeleri, yalnızca seçtiğiniz türleri ve rıza süresince görür. Kilo ve vücut kompozisyonu gibi elle girdiğiniz değerler yalnızca “Vücut ölçüleri”ni ayrıca seçerseniz paylaşılır. Apple Sağlık ya da Health Connect\'e yalnızca seçtiğiniz türler yazılır; uygulama oradan veri okumaz. Geri bildirimler kimliğinize bağlanmaz. Hekiminize, paylaştığınız türlerde belirgin bir değişiklik olduğunda (örneğin SpO2 uzun süre düşükse ya da bir gündür veri gelmiyorsa) portal otomatik uyarı gösterir; bu uyarılar tanı değildir ve portaldaki verinizi silince onlar da silinir. Bir aile grubu için "Acil durumda grubu uyar"ı ayrıca açarsanız, o grupla paylaştığınız türlerdeki aynı uyarılar grup üyelerine de gösterilir. Gruplarda görünen adınızı siz yazarsınız; yalnızca o grupların üyeleri görür.',
      ),
      (
        'Konum',
        'Konum paylaşımı varsayılan olarak kapalıdır. Açarsanız telefonunuzun konumu yalnızca sizin seçtiğiniz grup üyelerine, yalnızca uygulama açıkken ve birkaç dakikada bir gönderilir; son konum ve zamanı dışında konum geçmişi tutulmaz. Paylaşım açıkken uygulamanın her ekranında bir gösterge görünür ve paylaşımı Profil > Sağlık topluluğu > Konum paylaşımı bölümünden istediğiniz an durdurabilirsiniz.',
      ),
      (
        'Yapay zeka',
        'Yapay zeka raporu ve sağlık asistanı Vita varsayılan olarak telefonda, kurallarla çalışır; veri dışarı gitmez. Yapay zeka rızası verirseniz rapor için haftalık özetler, asistan için de sorunuz, son mesajlarınız ve günün özet sayıları (uyku süresi, toparlanma, yük, nabız ortalaması, stres, adım, EKG ön değerlendirmesinin sonucu, yaş) takma kimliğinizle portalımıza gönderilir ve portal bunları yanıt üretmek için Anthropic\'in Claude yapay zeka hizmetine (ABD) iletir. Adınız, kimlik numaranız, cihaz adresiniz ve ham ölçümler gönderilmez. Rızayı istediğiniz an yapay zeka raporu ekranından geri alabilirsiniz. Yapay zeka teşhis koymaz ve ilaç önermez.',
      ),
      (
        'Erişim kayıtları',
        'Portalda verinize yapılan her erişim, reddedilen denemeler dahil, kaydedilir. Kimin ne zaman baktığını uygulamadan görebilirsiniz.',
      ),
      (
        'Ne kadar süre saklanır?',
        'Telefondaki veriler uygulamayı silene kadar kalır. Portaldaki ölçümler siz silene kadar kalır; paylaşım rızası bitince takipçi artık göremez. Erişim kayıtları yasal saklama yükümlülüğü nedeniyle silmeden sonra da tutulur.',
      ),
      (
        'Haklarınız',
        'KVKK madde 11 kapsamında verilerinizin işlenip işlenmediğini öğrenebilir, düzeltilmesini ya da silinmesini isteyebilir, rızanızı geri alabilirsiniz. Uygulamadan: paylaşımları Profil > Hekim ve araştırma kurumu ile Profil > Sağlık topluluğu bölümlerinden kaldırabilir, portaldaki verilerinizi Profil > Portal hesabı\'ndan silebilir, tüm verinizi Profil > Verilerimi dışa aktar ile FHIR dosyası olarak alabilirsiniz. Hesabınızı tamamen silmek için Profil > Kişisel bilgiler > Hesabı sil: telefondaki tüm veriler ve portaldaki hesabınız silinir, paylaşımlarınız biter.',
      ),
      (
        'İletişim',
        'Veri sorumlusunun unvanı, adresi ve başvuru yolu yayından önce burada yer alacak. Uygulama içinden Profil > Geri bildirim ile de bize yazabilirsiniz.',
      ),
    ],
  );

  static const _en = PrivacyPage._(
    'Privacy policy',
    'Draft: this text has not been reviewed by a lawyer. The data controller\'s name, address and retention periods will be added before release.',
    'This text explains how the Bileklik app and portal process your personal data under the Turkish Personal Data Protection Law No. 6698 (KVKK).',
    [
      (
        'What data do we process?',
        'What the wristband measures: heart rate, heart rate variability (HRV), blood oxygen (SpO2), ECG, sleep, steps, workouts, body temperature, stress and estimated blood pressure. What you enter: age, height, weight, sex, body composition and reminders. The wristband\'s Bluetooth address. We don\'t ask for your name, national ID number or phone; on the portal you are known by a random pseudonym. You give your email address only if you want to sign in to your account from another phone; it is stored encrypted, used only to send verification and sign-in codes, and not shown to those who see your health data. If you fill in the partnership form on our website, your name, organisation, email and message are stored encrypted only so we can reply; they are never combined with health data. The pre-registration form takes only your email, used for a single announcement when the app reaches the stores.',
      ),
      (
        'Where is the data kept?',
        'Measurements are kept on your phone in an encrypted database whose key lives in the phone\'s secure area (iOS Keychain, Android Keystore). This data is not included in phone backups. Only the types you choose to share go to the portal, where they are also stored encrypted. Your nickname, date of birth and profile picture stay on your phone; the age calculated from your date of birth is written to the wristband.',
      ),
      (
        'Why do we process it?',
        'To show you your measurements; to share them with the doctors, research institutions and family members you choose; and, if you want, to write them to Apple Health or Health Connect. Your data is not used for advertising and is not sold.',
      ),
      (
        'Legal basis',
        'Health data is a special category of personal data and is processed with your explicit consent (KVKK Article 6). Each sharing needs its own consent: you choose who sees which types and for how long, and you can withdraw consent at any time.',
      ),
      (
        'Who is it shared with?',
        'Only the doctors, research institutions or family group members you consent to, only the types you choose and only for the consent period. Values you enter yourself, such as weight and body composition, are shared only if you separately choose “Body measurements”. Only the types you choose are written to Apple Health or Health Connect; the app does not read data from them. Feedback is not linked to your identity. When something stands out in the types you share (for example SpO2 stays low or no data has arrived for a day), the portal shows your doctor an automatic alert; these alerts are not a diagnosis and are deleted when you delete your portal data. If you also turn on “Alert the group in an emergency” for a family group, the same alerts for the types you share with that group are shown to its members. You choose the name shown in your groups; only members of those groups see it.',
      ),
      (
        'Location',
        'Location sharing is off by default. If you turn it on, your phone\'s location is sent only to the group members you choose, only while the app is open and every few minutes; apart from the last location and its time, no location history is kept. While sharing is on, an indicator is shown on every screen of the app, and you can stop sharing at any time under Profile > Health community > Location sharing.',
      ),
      (
        'Artificial intelligence',
        'The AI report and the health assistant Vita work on your phone with rules by default; no data leaves the phone. If you give AI consent, weekly summaries for the report, and for the assistant your question, your recent messages and the day\'s summary numbers (sleep time, recovery, load, average heart rate, stress, steps, the result of the ECG pre-assessment, age), are sent to our portal under your pseudonym, and the portal passes them to Anthropic\'s Claude AI service (USA) to produce an answer. Your name, ID number, device address and raw measurements are not sent. You can withdraw consent at any time on the AI report screen. The AI does not diagnose or recommend medication.',
      ),
      (
        'Access log',
        'Every access to your data on the portal, including refused attempts, is logged. You can see in the app who looked and when.',
      ),
      (
        'How long is it kept?',
        'Data on your phone stays until you delete the app. Measurements on the portal stay until you delete them; when a consent ends, that follower can no longer see them. Access logs are kept after deletion because of legal retention duties.',
      ),
      (
        'Your rights',
        'Under KVKK Article 11 you can ask whether your data is processed, ask for it to be corrected or deleted, and withdraw consent. In the app you can remove sharing under Profile > Doctors and research and Profile > Health community, delete your portal data under Profile > Portal account, and get all your data as a FHIR file under Profile > Export my data. To delete your account completely, go to Profile > Personal info > Delete account: all data on the phone and your portal account are deleted and your sharing ends.',
      ),
      (
        'Contact',
        'The data controller\'s name, address and how to make a request will appear here before release. You can also write to us in the app under Profile > Feedback.',
      ),
    ],
  );

  static const _ar = PrivacyPage._(
    'سياسة الخصوصية',
    'مسودة: لم تتم مراجعة هذا النص قانونيًا. سيُضاف اسم المسؤول عن البيانات وعنوانه ومدد الاحتفاظ قبل النشر.',
    'يوضح هذا النص كيف يعالج تطبيق Bileklik وبوابته بياناتك الشخصية وفق قانون حماية البيانات الشخصية التركي رقم 6698 (KVKK).',
    [
      (
        'ما البيانات التي نعالجها؟',
        'ما يقيسه السوار: نبض القلب وتقلبه (HRV) وأكسجين الدم (SpO2) وتخطيط القلب والنوم والخطوات والتمارين وحرارة الجسم والتوتر وضغط الدم التقديري. ما تدخله أنت: العمر والطول والوزن والجنس وتكوين الجسم والتذكيرات. عنوان البلوتوث للسوار. لا نطلب اسمك أو رقم هويتك أو هاتفك؛ تُعرف في البوابة باسم مستعار عشوائي. تعطي بريدك الإلكتروني فقط إذا أردت تسجيل الدخول إلى حسابك من هاتف آخر؛ يُحفظ مشفّرًا، ويُستخدم فقط لإرسال رموز التحقق والدخول، ولا يُعرض لمن يرون بياناتك الصحية. إذا ملأت نموذج الشراكة على موقعنا، يُحفظ اسمك وجهتك وبريدك الإلكتروني ورسالتك مشفّرة فقط للرد عليك، ولا تُدمج مع البيانات الصحية. نموذج التسجيل المسبق يأخذ بريدك الإلكتروني فقط، ويُستخدم لإعلان واحد عند وصول التطبيق إلى المتاجر.',
      ),
      (
        'أين تُحفظ البيانات؟',
        'تُحفظ القياسات على هاتفك في قاعدة بيانات مشفرة، ومفتاحها في المنطقة الآمنة للهاتف (iOS Keychain وAndroid Keystore). لا تدخل هذه البيانات في نسخ الهاتف الاحتياطية. لا يُرسل إلى البوابة إلا الأنواع التي تختار مشاركتها، وتُحفظ هناك مشفرة أيضًا. يبقى اسمك المستعار وتاريخ ميلادك وصورة ملفك الشخصي على هاتفك فقط؛ ويُكتب العمر المحسوب من تاريخ ميلادك في السوار.',
      ),
      (
        'لماذا نعالجها؟',
        'لعرض قياساتك عليك، ومشاركتها مع الأطباء ومؤسسات البحث وأفراد العائلة الذين تختارهم، وكتابتها في Apple Health أو Health Connect إن رغبت. لا تُستخدم بياناتك للإعلانات ولا تُباع.',
      ),
      (
        'الأساس القانوني',
        'البيانات الصحية فئة خاصة من البيانات الشخصية وتُعالج بموافقتك الصريحة (المادة 6 من KVKK). كل مشاركة تحتاج إلى موافقة مستقلة: تختار من يرى أي الأنواع ولأي مدة، ويمكنك سحب موافقتك في أي وقت.',
      ),
      (
        'مع من تُشارك؟',
        'فقط مع الأطباء أو مؤسسات البحث أو أفراد مجموعة العائلة الذين توافق عليهم، وللأنواع التي تختارها فقط وطوال مدة الموافقة. القيم التي تدخلها بنفسك مثل الوزن وتكوين الجسم لا تُشارك إلا إذا اخترت «قياسات الجسم» صراحةً. لا يُكتب في Apple Health أو Health Connect إلا ما تختاره، ولا يقرأ التطبيق منهما. الملاحظات لا ترتبط بهويتك. عندما يظهر تغيّر واضح في الأنواع التي تشاركها (مثلًا انخفاض SpO2 لفترة طويلة أو عدم وصول بيانات منذ يوم)، تعرض البوابة على طبيبك تنبيهًا تلقائيًا؛ هذه التنبيهات ليست تشخيصًا وتُحذف عند حذف بياناتك من البوابة. إذا فعّلت أيضًا «نبّه المجموعة في حالة طارئة» لمجموعة عائلية، تظهر التنبيهات نفسها للأنواع التي تشاركها مع تلك المجموعة لأعضائها. أنت من يختار الاسم الظاهر في مجموعاتك، ولا يراه إلا أعضاء تلك المجموعات.',
      ),
      (
        'الموقع',
        'مشاركة الموقع متوقفة افتراضيًا. إذا فعّلتها، يُرسل موقع هاتفك فقط إلى أعضاء المجموعة الذين تختارهم، وفقط أثناء فتح التطبيق وكل بضع دقائق؛ ولا يُحتفظ بسجل للمواقع سوى آخر موقع ووقته. أثناء المشاركة يظهر مؤشر في كل شاشة من التطبيق، ويمكنك إيقاف المشاركة في أي وقت من الملف الشخصي > مجتمع الصحة > مشاركة الموقع.',
      ),
      (
        'الذكاء الاصطناعي',
        'يعمل تقرير الذكاء الاصطناعي والمساعد الصحي Vita افتراضيًا على هاتفك وفق قواعد، ولا تغادر أي بيانات الهاتف. إذا منحت موافقة الذكاء الاصطناعي، تُرسل إلى بوابتنا باسمك المستعار ملخصات أسبوعية للتقرير، وللمساعد سؤالك ورسائلك الأخيرة وأرقام اليوم الموجزة (مدة النوم، التعافي، الحمل، متوسط النبض، التوتر، الخطوات، نتيجة التقييم الأولي لتخطيط القلب، العمر)، وتنقلها البوابة إلى خدمة Claude للذكاء الاصطناعي من Anthropic (الولايات المتحدة) لإعداد الإجابة. لا يُرسل اسمك أو رقم هويتك أو عنوان جهازك أو القياسات الخام. يمكنك سحب الموافقة في أي وقت من شاشة تقرير الذكاء الاصطناعي. لا يقدّم الذكاء الاصطناعي تشخيصًا ولا يوصي بأدوية.',
      ),
      (
        'سجل الوصول',
        'يُسجَّل كل وصول إلى بياناتك في البوابة، بما في ذلك المحاولات المرفوضة. يمكنك أن ترى في التطبيق من اطلع ومتى.',
      ),
      (
        'كم مدة الاحتفاظ؟',
        'تبقى البيانات على هاتفك حتى تحذف التطبيق. تبقى القياسات في البوابة حتى تحذفها؛ وعند انتهاء الموافقة لا يعود المتابع يراها. تُحفظ سجلات الوصول بعد الحذف بسبب التزامات الاحتفاظ القانونية.',
      ),
      (
        'حقوقك',
        'بموجب المادة 11 من KVKK يمكنك أن تسأل إن كانت بياناتك تُعالج، وأن تطلب تصحيحها أو حذفها، وأن تسحب موافقتك. في التطبيق يمكنك إزالة المشاركة من الملف الشخصي > الأطباء ومؤسسات البحث والملف الشخصي > مجتمع الصحة، وحذف بياناتك في البوابة من الملف الشخصي > حساب البوابة، والحصول على جميع بياناتك كملف FHIR من الملف الشخصي > تصدير بياناتي. لحذف حسابك بالكامل انتقل إلى الملف الشخصي > المعلومات الشخصية > حذف الحساب: تُحذف جميع البيانات على الهاتف وحسابك في البوابة وتنتهي مشاركاتك.',
      ),
      (
        'التواصل',
        'سيظهر هنا قبل النشر اسم المسؤول عن البيانات وعنوانه وطريقة تقديم الطلب. يمكنك أيضًا مراسلتنا من التطبيق عبر الملف الشخصي > الملاحظات.',
      ),
    ],
  );

  static const _de = PrivacyPage._(
    'Datenschutzerklärung',
    'Entwurf: Dieser Text wurde noch nicht juristisch geprüft. Name und Anschrift des Verantwortlichen sowie Speicherfristen werden vor der Veröffentlichung ergänzt.',
    'Dieser Text erklärt, wie die Bileklik-App und das Portal Ihre personenbezogenen Daten nach dem türkischen Datenschutzgesetz Nr. 6698 (KVKK) verarbeiten.',
    [
      (
        'Welche Daten verarbeiten wir?',
        'Was das Armband misst: Herzfrequenz, Herzfrequenzvariabilität (HRV), Blutsauerstoff (SpO2), EKG, Schlaf, Schritte, Training, Körpertemperatur, Stress und geschätzter Blutdruck. Was Sie eingeben: Alter, Größe, Gewicht, Geschlecht, Körperzusammensetzung und Erinnerungen. Die Bluetooth-Adresse des Armbands. Name, Ausweisnummer oder Telefon werden nicht abgefragt; im Portal sind Sie unter einem zufälligen Pseudonym bekannt. Ihre E-Mail-Adresse geben Sie nur an, wenn Sie sich von einem anderen Telefon bei Ihrem Konto anmelden möchten; sie wird verschlüsselt gespeichert, nur zum Senden von Bestätigungs- und Anmeldecodes verwendet und denen, die Ihre Gesundheitsdaten sehen, nicht angezeigt. Wenn Sie das Partnerformular auf unserer Website ausfüllen, werden Name, Organisation, E-Mail und Nachricht nur für unsere Antwort verschlüsselt gespeichert und nie mit Gesundheitsdaten verknüpft. Das Vorregistrierungsformular nimmt nur Ihre E-Mail-Adresse auf; sie wird für eine einzige Mitteilung verwendet, sobald die App in den Stores ist.',
      ),
      (
        'Wo werden die Daten gespeichert?',
        'Die Messwerte liegen auf Ihrem Telefon in einer verschlüsselten Datenbank; der Schlüssel liegt im geschützten Bereich des Telefons (iOS Keychain, Android Keystore). Diese Daten sind nicht Teil von Telefon-Backups. Ins Portal gehen nur die Datentypen, die Sie teilen möchten; auch dort werden sie verschlüsselt gespeichert. Spitzname, Geburtsdatum und Profilbild bleiben auf Ihrem Telefon; das daraus berechnete Alter wird ins Armband geschrieben.',
      ),
      (
        'Wozu verarbeiten wir sie?',
        'Um Ihnen Ihre Messwerte anzuzeigen, sie mit den von Ihnen gewählten Ärzten, Forschungseinrichtungen und Familienmitgliedern zu teilen und sie auf Wunsch in Apple Health oder Health Connect zu schreiben. Ihre Daten werden weder für Werbung genutzt noch verkauft.',
      ),
      (
        'Rechtsgrundlage',
        'Gesundheitsdaten sind besondere personenbezogene Daten und werden mit Ihrer ausdrücklichen Einwilligung verarbeitet (KVKK Art. 6). Jede Freigabe braucht eine eigene Einwilligung: Sie wählen, wer welche Datentypen wie lange sieht, und können die Einwilligung jederzeit widerrufen.',
      ),
      (
        'Mit wem wird geteilt?',
        'Nur mit den Ärzten, Forschungseinrichtungen oder Mitgliedern einer Familiengruppe, denen Sie zustimmen, nur die gewählten Datentypen und nur für die Dauer der Einwilligung. Selbst eingegebene Werte wie Gewicht und Körperzusammensetzung werden nur geteilt, wenn Sie „Körpermaße“ ausdrücklich auswählen. In Apple Health oder Health Connect werden nur die gewählten Datentypen geschrieben; die App liest dort nichts. Feedback wird nicht mit Ihrer Identität verknüpft. Fällt in den geteilten Datentypen etwas auf (zum Beispiel bleibt die SpO2 lange niedrig oder seit einem Tag kommen keine Daten), zeigt das Portal Ihrem Arzt einen automatischen Hinweis; diese Hinweise sind keine Diagnose und werden mit Ihren Portaldaten gelöscht. Wenn Sie für eine Familiengruppe zusätzlich „Gruppe im Notfall benachrichtigen“ einschalten, sehen deren Mitglieder dieselben Hinweise zu den mit der Gruppe geteilten Datentypen. Den in Ihren Gruppen angezeigten Namen legen Sie selbst fest; nur die Mitglieder dieser Gruppen sehen ihn.',
      ),
      (
        'Standort',
        'Die Standortfreigabe ist standardmäßig aus. Wenn Sie sie einschalten, wird der Standort Ihres Telefons nur an die von Ihnen gewählten Gruppenmitglieder gesendet, nur solange die App geöffnet ist und alle paar Minuten; außer dem letzten Standort und seiner Zeit wird kein Standortverlauf gespeichert. Solange die Freigabe läuft, ist auf jedem Bildschirm der App ein Hinweis zu sehen, und Sie können sie jederzeit unter Profil > Gesundheitsgemeinschaft > Standortfreigabe beenden.',
      ),
      (
        'Künstliche Intelligenz',
        'Der KI-Bericht und der Gesundheitsassistent Vita arbeiten standardmäßig regelbasiert auf Ihrem Telefon; es verlassen keine Daten das Telefon. Wenn Sie in die KI-Nutzung einwilligen, werden für den Bericht Wochenzusammenfassungen und für den Assistenten Ihre Frage, Ihre letzten Nachrichten und die Tageskennzahlen (Schlafdauer, Erholung, Belastung, Durchschnittspuls, Stress, Schritte, Ergebnis der EKG-Vorabeinschätzung, Alter) pseudonymisiert an unser Portal gesendet; das Portal leitet sie zur Beantwortung an den KI-Dienst Claude von Anthropic (USA) weiter. Name, Ausweisnummer, Geräteadresse und Rohmesswerte werden nicht gesendet. Sie können die Einwilligung jederzeit im Bildschirm KI-Bericht widerrufen. Die KI stellt keine Diagnosen und empfiehlt keine Medikamente.',
      ),
      (
        'Zugriffsprotokoll',
        'Jeder Zugriff auf Ihre Daten im Portal wird protokolliert, auch abgelehnte Versuche. In der App sehen Sie, wer wann zugegriffen hat.',
      ),
      (
        'Wie lange wird gespeichert?',
        'Daten auf dem Telefon bleiben, bis Sie die App löschen. Messwerte im Portal bleiben, bis Sie sie löschen; endet eine Einwilligung, sieht die betreffende Person sie nicht mehr. Zugriffsprotokolle werden wegen gesetzlicher Aufbewahrungspflichten auch nach dem Löschen aufbewahrt.',
      ),
      (
        'Ihre Rechte',
        'Nach KVKK Art. 11 können Sie Auskunft verlangen, ob Ihre Daten verarbeitet werden, deren Berichtigung oder Löschung verlangen und Ihre Einwilligung widerrufen. In der App können Sie Freigaben unter Profil > Ärzte und Forschung sowie Profil > Gesundheitsgemeinschaft entfernen, Ihre Portaldaten unter Profil > Portal-Konto löschen und alle Daten unter Profil > Meine Daten exportieren als FHIR-Datei erhalten. Um Ihr Konto vollständig zu löschen: Profil > Persönliche Daten > Konto löschen. Alle Daten auf dem Telefon und Ihr Portalkonto werden gelöscht, Ihre Freigaben enden.',
      ),
      (
        'Kontakt',
        'Name und Anschrift des Verantwortlichen und der Weg für Anfragen werden vor der Veröffentlichung hier ergänzt. Sie können uns auch in der App unter Profil > Feedback schreiben.',
      ),
    ],
  );
}
