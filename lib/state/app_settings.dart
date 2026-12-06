import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/portal.dart';
import '../data/secrets.dart';

/// Saat gösterimi: telefonun/dilin alışkanlığı, 24 saat ya da 12 saat (ÖÖ/ÖS).
enum ClockFormat { system, h24, h12 }

/// Ölçü birimleri: metrik (km, °C) ya da ABD (mil, °F).
enum UnitSystem { metric, imperial }

/// Kişisel bilgilerdeki cinsiyet; bileklik kaloriyi buna göre hesaplar.
enum Sex { female, male }

/// [birth] doğum tarihindeki kişinin [now] anındaki yaşı.
int ageOn(DateTime birth, DateTime now) {
  var age = now.year - birth.year;
  if (now.month < birth.month ||
      (now.month == birth.month && now.day < birth.day)) {
    age--;
  }
  return age;
}

/// Kullanıcının uygulama tercihleri (dil, saat biçimi, birimler, takma
/// algılaması). Telefonda saklanır.
///
/// Uygulama yalnızca koyu Cam temasında çalışır. Eski sürümlerin kaydettiği
/// `theme_mode` değeri okunmaz; olduğu yerde kalması bir şeyi bozmaz.
class AppSettings extends ChangeNotifier implements PortalCredentials {
  AppSettings._(
    this._prefs,
    this._secrets,
    this._language,
    this._chosen, {
    bool? profileAsked,
    this._clock = ClockFormat.system,
    this._units = UnitSystem.metric,
    this._wearDetection = true,
    this._heightCm,
    this._patientId,
    this._portalToken,
    this._lastPortalUpload,
    this._recoveryCode,
    this._aiConsentAt,
  }) : _profileAsked = profileAsked ?? _chosen;

  /// Kaydedilmiş tercihleri okur; yoksa telefonun dili.
  ///
  /// Portal oturum anahtarı [secrets] içinde durur. Eski sürümlerin düz
  /// tercihlere yazdığı anahtar oraya taşınır ve tercihlerden silinir.
  static Future<AppSettings> load({SecretStore? secrets}) async {
    final prefs = await SharedPreferences.getInstance();
    final s = secrets ?? MemorySecretStore();
    var token = await s.read(_portalTokenKey);
    final recovery = await s.read(_recoveryKey);
    final legacyToken = prefs.getString(_portalTokenKey);
    if (legacyToken != null) {
      token ??= legacyToken;
      await s.write(_portalTokenKey, token);
      await prefs.remove(_portalTokenKey);
    }
    return AppSettings._(
      prefs,
      s,
      prefs.getString(_languageKey),
      prefs.getBool(_chosenKey) ?? false,
      // Eski sürümden gelen (dili zaten seçmiş) kullanıcıya sorulmaz.
      profileAsked:
          prefs.getBool(_profileAskedKey) ?? prefs.getBool(_chosenKey),
      clock:
          _byName(ClockFormat.values, prefs.getString(_clockKey)) ??
          ClockFormat.system,
      units:
          _byName(UnitSystem.values, prefs.getString(_unitsKey)) ??
          UnitSystem.metric,
      wearDetection: prefs.getBool(_wearKey) ?? true,
      heightCm: prefs.getInt(_heightKey),
      patientId: prefs.getString(_patientIdKey),
      portalToken: token,
      recoveryCode: recovery,
      lastPortalUpload: switch (prefs.getInt(_portalUploadKey)) {
        null => null,
        final ms => DateTime.fromMillisecondsSinceEpoch(ms),
      },
      aiConsentAt: switch (prefs.getInt(_aiConsentKey)) {
        null => null,
        final ms => DateTime.fromMillisecondsSinceEpoch(ms),
      },
    );
  }

  static T? _byName<T extends Enum>(List<T> values, String? name) {
    for (final v in values) {
      if (v.name == name) return v;
    }
    return null;
  }

  /// Testler ve önizleme için saklamasız tercihler: Türkçe, dil seçilmiş.
  AppSettings.memory({
    String? language = 'tr',
    bool languageChosen = true,
    bool? profileAsked,
    ClockFormat clock = ClockFormat.system,
    UnitSystem units = UnitSystem.metric,
    int? heightCm,
  }) : this._(
         null,
         null,
         language,
         languageChosen,
         profileAsked: profileAsked,
         clock: clock,
         units: units,
         heightCm: heightCm,
       );

  static const _languageKey = 'language';
  static const _chosenKey = 'language_chosen';
  static const _profileAskedKey = 'profile_setup_asked';
  static const _clockKey = 'clock_format';
  static const _unitsKey = 'unit_system';
  static const _wearKey = 'wear_detection';
  static const _heightKey = 'height_cm';
  static const _patientIdKey = 'fhir_patient_id';
  static const _portalTokenKey = 'portal_token';
  static const _recoveryKey = 'portal_recovery_code';
  static const _portalUploadKey = 'portal_last_upload';
  static const _communityReadKey = 'community_read_until';
  static const _communityNameKey = 'community_display_name';
  static const _aiConsentKey = 'ai_report_consent_at';
  static const _signedOutPatientKey = 'signed_out_patient';
  static const _signedOutEmailKey = 'signed_out_email';
  static const _nicknameKey = 'profile_nickname';
  static const _birthKey = 'profile_birth_date';
  static const _sexKey = 'profile_sex';
  static const _photoKey = 'profile_photo';
  static const _emailKey = 'account_email';

  final SharedPreferences? _prefs;
  final SecretStore? _secrets;
  String? _recoveryCode;
  String? _language;
  bool _chosen;
  ClockFormat _clock;
  UnitSystem _units;
  bool _wearDetection;
  int? _heightCm;
  String? _patientId;
  String? _portalToken;
  DateTime? _lastPortalUpload;
  DateTime? _aiConsentAt;

  /// Yapay zeka raporu için açık rızanın verildiği an; verilmediyse ya da
  /// geri alındıysa null. Bu rıza hekim/aile paylaşımından ayrıdır.
  DateTime? get aiConsentAt => _aiConsentAt;

  /// Rızayı verir ([at] anıyla) ya da null ile geri alır.
  Future<void> setAiConsent(DateTime? at) async {
    _aiConsentAt = at;
    notifyListeners();
    final p = _prefs;
    if (p == null) return;
    if (at == null) {
      await p.remove(_aiConsentKey);
    } else {
      await p.setInt(_aiConsentKey, at.millisecondsSinceEpoch);
    }
  }

  /// Portalın verdiği oturum anahtarı; hesap açılınca saklanır.
  @override
  String? get portalToken => _portalToken;

  @override
  Future<void> setPortalToken(String? token) async {
    _portalToken = token;
    await _secrets?.write(_portalTokenKey, token);
  }

  /// Portal hesabının kurtarma kodu; kullanıcı görsün ve yazsın diye
  /// güvenli depoda tutulur.
  @override
  String? get recoveryCode => _recoveryCode;

  @override
  Future<void> setRecoveryCode(String? code) async {
    _recoveryCode = code;
    await _secrets?.write(_recoveryKey, code);
    notifyListeners();
  }

  /// Kurtarılan hesabın kimliği bu telefona geçer.
  @override
  Future<void> setPatientId(String id) async {
    _patientId = id;
    await _prefs?.setString(_patientIdKey, id);
    notifyListeners();
  }

  /// Mikrosaniyeyle saklanır: bildirimin zamanıyla birebir karşılaştırılır.
  @override
  DateTime? get communityReadUntil {
    final us = _prefs?.getInt(_communityReadKey) ?? _communityRead;
    return us == null ? null : DateTime.fromMicrosecondsSinceEpoch(us);
  }

  int? _communityRead;

  @override
  Future<void> setCommunityReadUntil(DateTime t) async {
    _communityRead = t.microsecondsSinceEpoch;
    await _prefs?.setInt(_communityReadKey, t.microsecondsSinceEpoch);
  }

  String? _communityName;

  /// Aile gruplarında görünen ad (kullanıcı yazar; boş olabilir).
  @override
  String get communityName =>
      _prefs?.getString(_communityNameKey) ?? _communityName ?? '';

  @override
  Future<void> setCommunityName(String name) async {
    _communityName = name;
    await _prefs?.setString(_communityNameKey, name);
  }

  /// Portala son başarılı yüklemenin anı.
  @override
  DateTime? get lastPortalUpload => _lastPortalUpload;

  @override
  Future<void> setLastPortalUpload(DateTime t) async {
    _lastPortalUpload = t;
    await _prefs?.setInt(_portalUploadKey, t.millisecondsSinceEpoch);
  }

  /// FHIR dışa aktarımındaki takma hasta kimliği (UUID). Kişisel bilgi
  /// taşımaz; ilk istendiğinde üretilir ve telefonda saklanır, böylece aynı
  /// kişinin dosyaları portalda birleşebilir.
  @override
  String get patientId {
    final existing = _patientId;
    if (existing != null) return existing;
    final r = Random.secure();
    final b = List<int>.generate(16, (_) => r.nextInt(256));
    b[6] = (b[6] & 0x0F) | 0x40;
    b[8] = (b[8] & 0x3F) | 0x80;
    final h = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
    final id =
        '${h.substring(0, 8)}-${h.substring(8, 12)}-${h.substring(12, 16)}-'
        '${h.substring(16, 20)}-${h.substring(20)}';
    _patientId = id;
    _prefs?.setString(_patientIdKey, id);
    return id;
  }

  // ------------------------------------------------------ kişisel bilgiler
  // Telefonda saklanır, portala gitmez. Doğum tarihi ve cinsiyet bileklik
  // bağlanınca kişisel bilgi komutuyla (0x02) bilekliğe de yazılır.

  String? _nickname;
  DateTime? _birthDate;
  Sex? _sex;
  Uint8List? _photo;
  bool _personalLoaded = false;

  void _loadPersonal() {
    if (_personalLoaded) return;
    _personalLoaded = true;
    final p = _prefs;
    if (p == null) return;
    _nickname = p.getString(_nicknameKey);
    _birthDate = DateTime.tryParse(p.getString(_birthKey) ?? '');
    _sex = _byName(Sex.values, p.getString(_sexKey));
    final photo = p.getString(_photoKey);
    if (photo != null) {
      try {
        _photo = base64Decode(photo);
      } on FormatException {
        _photo = null;
      }
    }
  }

  /// Takma ad; boşsa null.
  String? get nickname {
    _loadPersonal();
    return _nickname;
  }

  Future<void> setNickname(String? v) async {
    _loadPersonal();
    final t = v?.trim();
    _nickname = t == null || t.isEmpty ? null : t;
    notifyListeners();
    final p = _prefs;
    if (p == null) return;
    if (_nickname == null) {
      await p.remove(_nicknameKey);
    } else {
      await p.setString(_nicknameKey, _nickname!);
    }
  }

  /// Doğum tarihi (yalnızca gün); girilmediyse null.
  DateTime? get birthDate {
    _loadPersonal();
    return _birthDate;
  }

  Future<void> setBirthDate(DateTime d) async {
    _loadPersonal();
    _birthDate = DateTime(d.year, d.month, d.day);
    notifyListeners();
    final iso =
        '${d.year.toString().padLeft(4, '0')}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
    await _prefs?.setString(_birthKey, iso);
  }

  Sex? get sex {
    _loadPersonal();
    return _sex;
  }

  Future<void> setSex(Sex v) async {
    _loadPersonal();
    _sex = v;
    notifyListeners();
    await _prefs?.setString(_sexKey, v.name);
  }

  /// Profil resmi (küçültülmüş JPEG baytları); yoksa null.
  Uint8List? get photo {
    _loadPersonal();
    return _photo;
  }

  Future<void> setPhoto(Uint8List? bytes) async {
    _loadPersonal();
    _photo = bytes;
    notifyListeners();
    final p = _prefs;
    if (p == null) return;
    if (bytes == null) {
      await p.remove(_photoKey);
    } else {
      await p.setString(_photoKey, base64Encode(bytes));
    }
  }

  String? _accountEmail;

  /// Portal hesabına bağlı, teyitli e-posta (başka telefonda girişte
  /// kullanılır); yoksa null.
  @override
  String? get accountEmail => _prefs?.getString(_emailKey) ?? _accountEmail;

  @override
  Future<void> setAccountEmail(String? email) async {
    _accountEmail = email;
    notifyListeners();
    final p = _prefs;
    if (p == null) return;
    if (email == null) {
      await p.remove(_emailKey);
    } else {
      await p.setString(_emailKey, email);
    }
  }

  // ------------------------------------------------------- oturum ve silme

  String? _signedOutPatient;
  String? _signedOutEmail;

  /// Çıkış yapılan hesabın e-postası; çıkış yapılmadıysa null. İlk açılış
  /// ekranı buna göre "giriş yap" ya da "yeni hesap aç" sorar.
  String? get signedOutEmail =>
      _prefs?.getString(_signedOutEmailKey) ?? _signedOutEmail;

  String? get _signedOutId =>
      _prefs?.getString(_signedOutPatientKey) ?? _signedOutPatient;

  /// Çıkış yapıldı ve henüz hiçbir hesaba girilmedi: portal istemcisi bu
  /// sırada hesap açmaz, yükleyici veri göndermez.
  @override
  bool get signedOut => _signedOutId != null && _portalToken == null;

  /// Gerçek çıkış yalnızca e-posta bağlıyken yapılır; yoksa hesaba geri
  /// dönülemezdi. E-posta yokken çıkış [leave] olur.
  bool get canSignOut => accountEmail != null;

  /// E-posta bağlı değilken "Çıkış": hesap bu telefonda kalır (anahtar,
  /// kurtarma kodu, takma kimlik silinmez), yalnızca giriş ekranına
  /// dönülür. Yeniden açılınca "Başla" ile aynı hesap sürer.
  Future<void> leave() async {
    _chosen = false;
    notifyListeners();
    await _prefs?.setBool(_chosenKey, false);
  }

  /// "Çıkış yap": hesap bağı kesilir. Portal oturum anahtarı, kurtarma kodu,
  /// takma kimlik ve e-posta bu telefondan kalkar; aynı hesaba ancak
  /// e-postayla girilerek dönülür. Ölçümler, kişisel bilgiler ve eşleşme
  /// silinmez: aynı hesaba dönülürse kaldığı yerden sürer, başka hesaba
  /// geçilirse [finishSignIn] ya da yeni hesapta [eraseAll] temizler.
  Future<void> signOut() async {
    final email = accountEmail;
    if (email == null) {
      throw StateError('E-posta bağlı değilken çıkış yapılamaz');
    }
    final id = patientId;
    _signedOutPatient = id;
    _signedOutEmail = email;
    _portalToken = null;
    _recoveryCode = null;
    _patientId = null;
    _accountEmail = null;
    _chosen = false;
    notifyListeners();
    await _secrets?.write(_portalTokenKey, null);
    await _secrets?.write(_recoveryKey, null);
    final p = _prefs;
    if (p == null) return;
    await p.setString(_signedOutPatientKey, id);
    await p.setString(_signedOutEmailKey, email);
    await p.remove(_patientIdKey);
    await p.remove(_emailKey);
    await p.setBool(_chosenKey, false);
  }

  /// Çıkıştan sonra e-postayla girildi. Aynı hesapsa true döner, telefondaki
  /// veriler kalır. Başka hesapsa önceki kişinin kişisel bilgileri ve
  /// portal yükleme zamanı silinir ve false döner; çağıran ölçümleri ve
  /// eşleşmeyi de siler. Çıkış yapılmamışsa bir şey yapmaz, true döner.
  Future<bool> finishSignIn() async {
    final previous = _signedOutId;
    if (previous == null) return true;
    // Portalsız (sahte) girişte kimlik gelmez; aynı e-posta aynı hesaptır.
    if (_patientId == null && accountEmail == signedOutEmail) {
      await setPatientId(previous);
    }
    final same = _patientId == previous;
    if (!same) await _clearPersonal();
    _signedOutPatient = null;
    _signedOutEmail = null;
    notifyListeners();
    await _prefs?.remove(_signedOutPatientKey);
    await _prefs?.remove(_signedOutEmailKey);
    return same;
  }

  /// Kişiye ait tercihler (hesap ve oturum dışında).
  Future<void> _clearPersonal() async {
    _nickname = null;
    _birthDate = null;
    _sex = null;
    _photo = null;
    _heightCm = null;
    _personalLoaded = true;
    _lastPortalUpload = null;
    _aiConsentAt = null;
    _communityRead = null;
    _communityName = null;
    // Telefona yeni gelen kişiye kişisel bilgileri sorulur.
    _profileAsked = false;
    final p = _prefs;
    if (p == null) return;
    await p.setBool(_profileAskedKey, false);
    for (final k in [
      _nicknameKey,
      _birthKey,
      _sexKey,
      _photoKey,
      _heightKey,
      _portalUploadKey,
      _aiConsentKey,
      _communityReadKey,
      _communityNameKey,
    ]) {
      await p.remove(k);
    }
  }

  /// "Hesabı sil"in telefon tarafı: tüm tercihler, kişisel bilgiler, portal
  /// oturum anahtarı ve kurtarma kodu silinir, yeni takma kimlik üretilir.
  /// Uygulama ilk açılış ekranına döner. Veritabanı anahtarı kalır (açık
  /// veritabanı onunla çalışır; içi ayrıca boşaltılır).
  Future<void> eraseAll() async {
    await _prefs?.clear();
    await _secrets?.write(_portalTokenKey, null);
    await _secrets?.write(_recoveryKey, null);
    _portalToken = null;
    _recoveryCode = null;
    _patientId = null;
    _lastPortalUpload = null;
    _aiConsentAt = null;
    _heightCm = null;
    _communityRead = null;
    _communityName = null;
    _nickname = null;
    _birthDate = null;
    _sex = null;
    _photo = null;
    _accountEmail = null;
    _signedOutPatient = null;
    _signedOutEmail = null;
    _personalLoaded = true;
    _clock = ClockFormat.system;
    _units = UnitSystem.metric;
    _wearDetection = true;
    _language = null;
    _chosen = false;
    _profileAsked = false;
    notifyListeners();
  }

  /// Boy (cm); VKİ hesabı için. Bileklik bağlı değilken de bilinsin diye
  /// telefonda saklanır.
  int? get heightCm => _heightCm;

  Future<void> setHeight(int cm) async {
    if (cm == _heightCm) return;
    _heightCm = cm;
    notifyListeners();
    await _prefs?.setInt(_heightKey, cm);
  }

  ClockFormat get clock => _clock;
  UnitSystem get units => _units;

  /// Takma algılaması açık mı; bileklik her bağlantıda bu değeri alır.
  bool get wearDetection => _wearDetection;

  Future<void> setClock(ClockFormat v) async {
    if (v == _clock) return;
    _clock = v;
    notifyListeners();
    await _prefs?.setString(_clockKey, v.name);
  }

  Future<void> setUnits(UnitSystem v) async {
    if (v == _units) return;
    _units = v;
    notifyListeners();
    await _prefs?.setString(_unitsKey, v.name);
  }

  Future<void> setWearDetection(bool v) async {
    if (v == _wearDetection) return;
    _wearDetection = v;
    notifyListeners();
    await _prefs?.setBool(_wearKey, v);
  }

  /// Seçilen dil kodu (tr, en, ar, de); null ise telefonun dili.
  String? get language => _language;

  /// MaterialApp'e verilecek dil; null ise sistem dili kullanılır.
  Locale? get locale => _language == null ? null : Locale(_language!);

  /// İlk açılışta dil seçildi mi.
  bool get languageChosen => _chosen;

  bool _profileAsked;

  /// İlk açılışta kişisel bilgiler soruldu mu (kaydedildi ya da "Şimdi
  /// değil" dendi). Hesap silinince ya da telefona başka bir hesap gelince
  /// yeniden sorulur; aynı hesaba dönüşte sorulmaz.
  bool get profileAsked => _profileAsked;

  Future<void> setProfileAsked() async {
    if (_profileAsked) return;
    _profileAsked = true;
    notifyListeners();
    await _prefs?.setBool(_profileAskedKey, true);
  }

  /// Dili değiştirir; null telefonun diline döner. Seçim yapılmış sayılır;
  /// [choose] false ise yalnızca dil uygulanır (ilk açılışta e-postayla
  /// giriş sürerken), giriş ekranı açık kalır.
  Future<void> setLanguage(String? code, {bool choose = true}) async {
    if (code == _language && (_chosen || !choose)) return;
    _language = code;
    if (choose) _chosen = true;
    notifyListeners();
    final p = _prefs;
    if (p == null) return;
    if (code == null) {
      await p.remove(_languageKey);
    } else {
      await p.setString(_languageKey, code);
    }
    if (choose) await p.setBool(_chosenKey, true);
  }
}
