import 'package:flutter/foundation.dart';

import 'community.dart';

/// Veri paylaşılan karşı taraf: araştırma kurumu ya da hekim.
enum ConnectionKind { research, clinician }

/// Davet kodunun arkasındaki istek: kim, hangi amaçla, hangi verileri,
/// ne kadar süre istiyor. Kullanıcı açık rıza ekranında bunu görür.
///
/// Portala aktarımda FHIR R4 Consent: `performer` karşı taraf,
/// `provision.purpose` amaç, `provision.period` süre, `provision.class`
/// veri türleri olacak.
@immutable
class ConnectionOffer {
  const ConnectionOffer({
    required this.code,
    required this.kind,
    required this.name,
    required this.organization,
    required this.purpose,
    required this.requested,
    required this.duration,
    this.verified = true,
  });

  final String code;
  final ConnectionKind kind;

  /// Hekimin adı ya da çalışmanın adı.
  final String name;

  /// Hastane, klinik ya da kurum.
  final String organization;

  /// İsteğin amacı; sunucudan gelir, karşı tarafın yazdığı metindir.
  final String purpose;
  final Set<ShareScope> requested;

  /// Paylaşımın en uzun süresi; bitince kendiliğinden sona erer.
  final Duration duration;

  /// Hekim hesabı portal tarafından doğrulandı mı? Kendi kaydolan hekimde
  /// doğrulanana kadar false; açık rıza ekranı uyarır.
  final bool verified;
}

/// QR kodundan davet kodunu çıkarır. QR'da kodun kendisi ("DRK482") ya da
/// portal bağlantısı ("https://…/davet/DRK482", "…?code=DRK482") olabilir.
/// Kod 4–10 harf/rakamdır; değilse null. Hekim portalının kayıt sayfasındaki
/// QR karesinde yalnızca kodun kendisi yazar.
String? inviteCodeFromQr(String raw) {
  var text = raw.trim();
  final uri = Uri.tryParse(text);
  if (uri != null && uri.hasScheme && uri.host.isNotEmpty) {
    final segments = uri.pathSegments.where((s) => s.isNotEmpty);
    text =
        uri.queryParameters['code'] ?? (segments.isEmpty ? '' : segments.last);
  }
  final code = text.toUpperCase();
  if (!RegExp(r'^[A-Z0-9]{4,10}$').hasMatch(code)) return null;
  return code;
}

/// Kullanıcının onayladığı, süren bir paylaşım.
@immutable
class DataConnection {
  const DataConnection({
    required this.id,
    required this.offer,
    required this.scopes,
    required this.since,
    required this.until,
  });

  final String id;
  final ConnectionOffer offer;

  /// Kullanıcının istenenler arasından seçtikleri.
  final Set<ShareScope> scopes;
  final DateTime since;
  final DateTime until;
}

/// Hekim ve araştırma bağlantıları sunucusu. Şimdilik
/// [FakeConnectionServer]; portal arka ucu (ROADMAP 19) aynı arayüzü
/// uygulayacak.
abstract class ConnectionService extends ChangeNotifier {
  /// Süresi dolmamış bağlantılar, en yeni ilk.
  List<DataConnection> get connections;

  /// Davet kodunu çözer; geçersizse null.
  Future<ConnectionOffer?> lookup(String code);

  /// Açık rızayla bağlanır; yalnızca istenen türlerden seçilenler paylaşılır.
  Future<DataConnection> connect(ConnectionOffer offer, Set<ShareScope> scopes);

  /// Rızayı geri alır; paylaşım hemen durur.
  Future<void> disconnect(String id);

  /// Hesap silinirken: tüm rızaları geri alır. Portal hesabı silindiyse
  /// rızaları sunucu bitirmiştir; portal sürümü yalnızca listeyi boşaltır.
  Future<void> forgetAll() async {
    for (final c in [...connections]) {
      await disconnect(c.id);
    }
  }

  /// Listeyi sunucudan yeniler (sahte sunucuda bir şey yapmaz).
  Future<void> refresh() async {}

  /// Bağlı portalın adresi (ör. "bileklik-test.onrender.com"); sahte
  /// sunucuda null. Ekran, portal kodunun neden çalışmadığını buna göre
  /// söyler: demo sürümü hekim portalının kodlarını tanımaz.
  String? get serverName => null;
}

/// Sunucuya ulaşılamadı ya da sunucu beklenmeyen bir yanıt verdi. Ekran
/// kullanıcıya "kod geçersiz" yerine bunu söyler.
class ConnectionUnavailable implements Exception {
  const ConnectionUnavailable([this.detail]);
  final String? detail;

  @override
  String toString() => 'ConnectionUnavailable(${detail ?? ''})';
}

/// Kod bağlanırken artık geçerli değil: süresi doldu ya da başka bir
/// telefon kullandı (hekim kodu tek kullanımlıktır).
class ConnectionCodeGone extends ConnectionUnavailable {
  const ConnectionCodeGone() : super('kod geçersiz');
}

/// Kod bulunamadı ve bellekte çalışan test portalı yakın zamanda yeniden
/// başladı: kod ondan önce üretildiyse silinmiştir.
class ConnectionServerRestarted extends ConnectionUnavailable {
  const ConnectionServerRestarted(this.minutes)
    : super('sunucu yeniden başladı');

  /// Sunucu kaç dakikadır açık.
  final int minutes;
}

/// Portal çok fazla hatalı kod denemesi gördü; bir dakika sonra yeniden.
class ConnectionThrottled extends ConnectionUnavailable {
  const ConnectionThrottled() : super('çok fazla deneme');
}

/// Bellekte çalışan sahte sunucu. Demoda iki kod çalışır:
/// [doctorCode] (hekim) ve [researchCode] (araştırma çalışması).
class FakeConnectionServer extends ConnectionService {
  FakeConnectionServer({
    this.latency = const Duration(milliseconds: 500),
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now;

  final Duration latency;
  final DateTime Function() _now;
  final _list = <DataConnection>[];
  var _ids = 0;

  static const doctorCode = 'DRK482';
  static const researchCode = 'RTM2026';

  // Ad ve kurum karşı tarafın kendi yazdığı veridir; çevrilmez.
  static const _offers = {
    doctorCode: ConnectionOffer(
      code: doctorCode,
      kind: ConnectionKind.clinician,
      name: 'Dr. Ayşe Kaya',
      organization: 'Kardiyoloji Polikliniği',
      purpose:
          'Ritim bozukluğu takibi için nabız ve EKG kayıtlarınızı kontrol '
          'muayenelerinden önce görmek istiyorum.',
      requested: {
        ShareScope.heartRate,
        ShareScope.ecg,
        ShareScope.spo2,
        ShareScope.bloodPressure,
      },
      duration: Duration(days: 365),
    ),
    researchCode: ConnectionOffer(
      code: researchCode,
      kind: ConnectionKind.research,
      name: 'Uzaktan ritim izleme çalışması',
      organization: 'Kalp Sağlığı Araştırma Merkezi',
      purpose:
          'Giyilebilir cihaz verisinin atriyal fibrilasyonu erken fark '
          'etmedeki başarısını ölçen gözlemsel bir çalışma. Veriler '
          'kimliksizleştirilerek incelenir.',
      requested: {
        ShareScope.heartRate,
        ShareScope.ecg,
        ShareScope.sleep,
        ShareScope.activity,
        ShareScope.stress,
      },
      duration: Duration(days: 180),
    ),
  };

  Future<void> _wait() =>
      latency == Duration.zero ? Future.value() : Future.delayed(latency);

  @override
  List<DataConnection> get connections {
    final now = _now();
    return List.unmodifiable(
      _list.where((c) => c.until.isAfter(now)).toList()
        ..sort((a, b) => b.since.compareTo(a.since)),
    );
  }

  @override
  Future<ConnectionOffer?> lookup(String code) async {
    await _wait();
    return _offers[code.trim().toUpperCase()];
  }

  @override
  Future<DataConnection> connect(
    ConnectionOffer offer,
    Set<ShareScope> scopes,
  ) async {
    assert(scopes.isNotEmpty && offer.requested.containsAll(scopes));
    await _wait();
    // Aynı davet ikinci kez onaylanırsa eski rıza yenisiyle değişir.
    _list.removeWhere((c) => c.offer.code == offer.code);
    final now = _now();
    final c = DataConnection(
      id: 'c-${++_ids}',
      offer: offer,
      scopes: Set.unmodifiable(scopes.intersection(offer.requested)),
      since: now,
      until: now.add(offer.duration),
    );
    _list.add(c);
    notifyListeners();
    return c;
  }

  @override
  Future<void> disconnect(String id) async {
    await _wait();
    _list.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
