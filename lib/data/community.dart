import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import 'location_share.dart';

/// Bir grupla paylaşılabilen veri türleri.
///
/// Portala aktarımda her biri FHIR R4 Consent kaynağındaki
/// `provision.class` (Observation kategorisi / LOINC) karşılığı olacak.
enum ShareScope {
  heartRate,
  spo2,
  sleep,
  activity,
  ecg,
  bloodPressure,
  stress,
  temperature,

  /// Solunum hızı.
  respiration,

  /// Elle girilen kilo, VKİ, yağ oranı ve kas kütlesi; yalnızca ayrıca
  /// seçilirse paylaşılır.
  body,
}

/// Kullanıcının bir gruba verdiği paylaşım izni (açık rıza).
///
/// KVKK gereği varsayılan boştur: kullanıcı türleri tek tek açar ve
/// izni istediği an geri alır. `grantedAt` iznin son değiştiği an.
@immutable
class ShareConsent {
  const ShareConsent({
    this.scopes = const {},
    this.grantedAt,
    this.alerts = false,
  });

  final Set<ShareScope> scopes;
  final DateTime? grantedAt;

  /// Paylaşılan türlerde acil bir durum olursa grup görsün (ayrı izin,
  /// varsayılan kapalı).
  final bool alerts;

  bool get isEmpty => scopes.isEmpty;

  /// Acil uyarı çıkarabilen türlerden en az biri paylaşılıyor.
  bool get canAlert => scopes.any(alertScopes.contains);

  /// Acil uyarı kurallarının baktığı türler.
  static const alertScopes = {
    ShareScope.heartRate,
    ShareScope.spo2,
    ShareScope.bloodPressure,
    ShareScope.temperature,
  };
}

/// Grup üyesinin paylaştığı türlerde portalın bulduğu acil durum (hekim
/// uyarılarıyla aynı kurallar: SpO2 10 dk %90 altı, nabız 10 dk 120 üstü ya
/// da 40 altı, tansiyon 180/120 ve üstü, ateş 38 °C ve üstü).
enum FamilyAlertKind {
  spo2Low,
  heartRateHigh,
  heartRateLow,
  bloodPressureCrisis,
  fever,
}

@immutable
class FamilyAlert {
  const FamilyAlert({
    required this.kind,
    required this.start,
    required this.end,
    required this.value,
    this.value2,
  });

  final FamilyAlertKind kind;
  final DateTime start;
  final DateTime end;

  /// En uç değer; tansiyonda sistolik, [value2] diastolik.
  final double value;
  final double? value2;
}

/// Grup üyesi. `shares`, bu üyenin grupla paylaştığı veri türleri.
@immutable
class GroupMember {
  const GroupMember({
    required this.id,
    required this.name,
    this.isMe = false,
    this.isOwner = false,
    this.pending = false,
    this.shares = const {},
    this.alertsOn = false,
    this.alerts = const [],
    this.location,
  });

  final String id;
  final String name;
  final bool isMe;
  final bool isOwner;

  /// Davet gönderildi, henüz katılmadı.
  final bool pending;
  final Set<ShareScope> shares;

  /// Üye acil uyarıların grupta görünmesine izin verdi.
  final bool alertsOn;

  /// Son 24 saatteki acil durumlar, yeniden eskiye (kendi üyeliğinde boş).
  final List<FamilyAlert> alerts;

  /// Üyenin kullanıcıyla paylaştığı son konum; paylaşmıyorsa null.
  final SharedLocation? location;

  GroupMember copyWith({
    bool? pending,
    Set<ShareScope>? shares,
    bool? alertsOn,
  }) => GroupMember(
    id: id,
    name: name,
    isMe: isMe,
    isOwner: isOwner,
    pending: pending ?? this.pending,
    shares: shares ?? this.shares,
    alertsOn: alertsOn ?? this.alertsOn,
    alerts: alerts,
    location: location,
  );
}

/// Aile ya da bakım grubu. Kullanıcı ya sahibidir ya da davetle katılmıştır.
@immutable
class CareGroup {
  const CareGroup({
    required this.id,
    required this.name,
    required this.ownedByMe,
    required this.inviteCode,
    required this.members,
    this.myConsent = const ShareConsent(),
  });

  final String id;
  final String name;
  final bool ownedByMe;

  /// Gruba katılmak için paylaşılan 6 karakterlik kod.
  final String inviteCode;
  final List<GroupMember> members;

  /// Kullanıcının bu grupla ne paylaştığı.
  final ShareConsent myConsent;

  /// Katılmış üyeler (davet bekleyenler hariç).
  int get memberCount => members.where((m) => !m.pending).length;

  CareGroup copyWith({List<GroupMember>? members, ShareConsent? myConsent}) =>
      CareGroup(
        id: id,
        name: name,
        ownedByMe: ownedByMe,
        inviteCode: inviteCode,
        members: members ?? this.members,
        myConsent: myConsent ?? this.myConsent,
      );
}

enum CommunityMessageKind {
  /// Biri kullanıcıyı grubuna davet etti; kabul ya da ret bekler.
  invite,

  /// Davet edilen kişi kullanıcının grubuna katıldı.
  memberJoined,
}

@immutable
class CommunityMessage {
  const CommunityMessage({
    required this.id,
    required this.kind,
    required this.from,
    required this.groupName,
    required this.time,
    this.groupId,
    this.answered = false,
  });

  final String id;
  final CommunityMessageKind kind;
  final String from;
  final String groupName;
  final String? groupId;
  final DateTime time;

  /// Davet yanıtlandı (kabul ya da ret).
  final bool answered;
}

/// Sağlık topluluğu sunucusu: portal adresi varsa `PortalCommunityService`
/// (`portal.dart`), yoksa [FakeCommunityServer].
abstract class CommunityService extends ChangeNotifier {
  List<CareGroup> get myGroups;
  List<CareGroup> get joinedGroups;

  /// En yeni ilk.
  List<CommunityMessage> get messages;
  int get unreadCount;

  CareGroup? group(String id);

  /// Sunucudan yeniden okur (sahte sunucuda bir şey yapmaz).
  Future<void> refresh() async {}

  /// Son yenilemede sunucuya ulaşılamadı (sahte sunucuda hep false).
  bool get unreachable => false;

  /// Gruplarda görünen ad; kullanıcı yazar, boş olabilir.
  String get displayName;

  /// Adı değiştirir; üye olunan gruplarda da güncellenir.
  Future<void> setDisplayName(String name);

  Future<CareGroup> createGroup(String name);

  /// Bir kişiyi davet eder; üye "davet bekleniyor" olarak eklenir. Davet
  /// edilenin katılmak için gireceği kodu döner (portalda kişiye özel).
  Future<String> invite(String groupId, String name);
  Future<void> removeMember(String groupId, String memberId);

  /// Kullanıcının bu grupla paylaştığı türleri günceller.
  Future<void> setConsent(String groupId, Set<ShareScope> scopes);

  /// Acil uyarıların bu grupta görünmesine izin verir ya da kapatır.
  Future<void> setAlerts(String groupId, {required bool on});

  /// Tüm gruplardaki üyelerin acil durumları, yeniden eskiye. Aynı kişi
  /// birden çok grupta ise bir kez.
  List<({CareGroup group, GroupMember member, FamilyAlert alert})>
  get familyAlerts {
    final seen = <String>{};
    final out = <({CareGroup group, GroupMember member, FamilyAlert alert})>[];
    for (final g in [...myGroups, ...joinedGroups]) {
      for (final m in g.members) {
        for (final a in m.alerts) {
          final key = '${m.name}|${a.kind.name}|${a.start.toIso8601String()}';
          if (seen.add(key)) out.add((group: g, member: m, alert: a));
        }
      }
    }
    return out..sort((a, b) => b.alert.end.compareTo(a.alert.end));
  }

  // Konum paylaşımı. Varsayılan kapalı; kullanıcı grup ya da kişi seçerek
  // açar, istediği an kapatır. Ayar bellekte tutulur: uygulama yeniden
  // açılınca paylaşım kapalı başlar.
  final _locationTo = <String, Set<String>>{};
  SharedLocation? _myLocation;
  LocationProblem? _locationProblem;

  /// Konumun gösterildiği üyeler, gruba göre (yalnızca hâlâ var olanlar).
  Map<String, Set<String>> get locationShares => {
    for (final e in _locationTo.entries)
      if (group(e.key) case final g?)
        e.key: {
          for (final m in g.members)
            if (!m.isMe && !m.pending && e.value.contains(m.id)) m.id,
        },
  }..removeWhere((_, v) => v.isEmpty);

  /// Konum en az bir kişiyle paylaşılıyor.
  bool get sharingLocation => locationShares.isNotEmpty;

  /// Konumu gören farklı kişiler (aynı kişi iki grupta ise bir kez).
  Set<String> get locationViewers => {
    for (final e in locationShares.entries)
      for (final m in group(e.key)!.members)
        if (e.value.contains(m.id)) m.name,
  };

  /// Gönderilen son konum; paylaşım kapalıyken null.
  SharedLocation? get myLocation => sharingLocation ? _myLocation : null;

  /// Konum son denemede alınamadıysa nedeni.
  LocationProblem? get locationProblem => _locationProblem;

  /// [groupId] grubunda konumu görecek üyeleri belirler; boş küme o grupta
  /// paylaşımı kapatır.
  Future<void> setLocationShare(String groupId, Set<String> memberIds) async {
    if (memberIds.isEmpty) {
      _locationTo.remove(groupId);
    } else {
      _locationTo[groupId] = {...memberIds};
    }
    if (!sharingLocation) _myLocation = null;
    notifyListeners();
  }

  /// Tüm konum paylaşımını kapatır.
  Future<void> stopLocationSharing() async {
    _locationTo.clear();
    _myLocation = null;
    _locationProblem = null;
    notifyListeners();
  }

  /// Telefonun son konumunu paylaşılan kişilere gönderir. Sahte sunucuda
  /// bellekte kalır; portal karşılığı henüz yok.
  Future<void> updateMyLocation(SharedLocation location) async {
    if (!sharingLocation) return;
    _myLocation = location;
    _locationProblem = null;
    notifyListeners();
  }

  void reportLocationProblem(LocationProblem problem) {
    _locationProblem = problem;
    notifyListeners();
  }

  /// Konumunu kullanıcıyla paylaşan üyeler, en yeni konum önce. Aynı kişi
  /// birden çok grupta ise bir kez.
  List<({CareGroup group, GroupMember member, SharedLocation location})>
  get sharedWithMe {
    final seen = <String>{};
    final out =
        <({CareGroup group, GroupMember member, SharedLocation location})>[];
    for (final g in [...myGroups, ...joinedGroups]) {
      for (final m in g.members) {
        final loc = m.location;
        if (m.isMe || m.pending || loc == null) continue;
        if (seen.add(m.name)) out.add((group: g, member: m, location: loc));
      }
    }
    return out..sort((a, b) => b.location.time.compareTo(a.location.time));
  }

  /// Kodla katılır; kod geçersizse null.
  Future<CareGroup?> joinWithCode(String code);
  Future<void> answerInvite(String messageId, {required bool accept});

  /// Sahibiyse grubu siler, üyeyse gruptan ayrılır. Paylaşım izni de biter.
  Future<void> leave(String groupId);

  /// Hesap silinirken: kurduğu grupları siler, katıldıklarından çıkar.
  /// Portal hesabı silindiyse bunu sunucu yapmıştır; portal sürümü yalnızca
  /// listeyi boşaltır.
  Future<void> forgetAll() async {
    for (final g in [...myGroups, ...joinedGroups]) {
      await leave(g.id);
    }
  }

  void markAllRead();
}

/// Bellekte çalışan sahte sunucu. Davet edilen kişiler [acceptDelay] sonra
/// kendiliğinden katılır; böylece demo ve testlerde akış görülür.
class FakeCommunityServer extends CommunityService {
  FakeCommunityServer({
    this.latency = const Duration(milliseconds: 400),
    this.acceptDelay = const Duration(seconds: 4),
    Random? random,
    DateTime Function()? clock,
    bool seed = true,
  }) : _random = random ?? Random(),
       _now = clock ?? DateTime.now {
    if (seed) _seed();
  }

  final Duration latency;

  /// null ise davetliler kendiliğinden katılmaz.
  final Duration? acceptDelay;
  final Random _random;
  final DateTime Function() _now;

  final _mine = <CareGroup>[];
  final _joined = <CareGroup>[];
  final _messages = <CommunityMessage>[];

  /// Sunucuda bekleyen, başkalarına ait gruplar (kodla katılınabilir).
  final _others = <String, CareGroup>{};
  final _timers = <Timer>[];
  var _read = 0;
  var _ids = 0;

  /// Demoda kodla katılmak için kullanılabilen grup kodu.
  static const demoCode = 'KAYA24';

  void _seed() {
    final now = _now();
    // Elif nabız paylaşıyor ve acil uyarıya izin verdi: davet kabul edilince
    // demo grubunda bir yüksek nabız uyarısı görünür.
    final elif = CareGroup(
      id: 'g-elif',
      name: 'Elif',
      ownedByMe: false,
      inviteCode: 'ELIF7Q',
      members: [
        GroupMember(
          id: 'm-elif',
          name: 'Elif',
          isOwner: true,
          shares: {ShareScope.heartRate, ShareScope.sleep, ShareScope.activity},
          alertsOn: true,
          // Elif konumunu bu grupla paylaşıyor (Kadıköy, 8 dk önce).
          location: SharedLocation(
            latitude: 40.9903,
            longitude: 29.0290,
            time: now.subtract(const Duration(minutes: 8)),
            accuracyMeters: 20,
          ),
          alerts: [
            FamilyAlert(
              kind: FamilyAlertKind.heartRateHigh,
              start: now.subtract(const Duration(hours: 2, minutes: 20)),
              end: now.subtract(const Duration(hours: 2)),
              value: 138,
            ),
          ],
        ),
      ],
    );
    _others[elif.inviteCode] = elif;
    _others[demoCode] = CareGroup(
      id: 'g-kaya',
      name: 'Kaya ailesi',
      ownedByMe: false,
      inviteCode: demoCode,
      members: [
        GroupMember(
          id: 'm-ahmet',
          name: 'Ahmet',
          isOwner: true,
          shares: const {ShareScope.heartRate, ShareScope.bloodPressure},
          location: SharedLocation(
            latitude: 41.0430,
            longitude: 29.0050,
            time: now.subtract(const Duration(minutes: 35)),
            accuracyMeters: 40,
          ),
        ),
        const GroupMember(
          id: 'm-zeynep',
          name: 'Zeynep',
          shares: {ShareScope.sleep},
        ),
      ],
    );
    _messages.add(
      CommunityMessage(
        id: 'msg-elif',
        kind: CommunityMessageKind.invite,
        from: 'Elif',
        groupName: elif.name,
        groupId: elif.id,
        time: now.subtract(const Duration(hours: 3)),
      ),
    );
  }

  @override
  List<CareGroup> get myGroups => List.unmodifiable(_mine);
  @override
  List<CareGroup> get joinedGroups => List.unmodifiable(_joined);
  @override
  List<CommunityMessage> get messages => List.unmodifiable(
    _messages.toList()..sort((a, b) => b.time.compareTo(a.time)),
  );
  @override
  int get unreadCount => max(0, _messages.length - _read);

  @override
  CareGroup? group(String id) {
    for (final g in [..._mine, ..._joined]) {
      if (g.id == id) return g;
    }
    return null;
  }

  Future<void> _wait() =>
      latency == Duration.zero ? Future.value() : Future.delayed(latency);

  String _id(String prefix) => '$prefix-${++_ids}';

  String _code() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    return List.generate(6, (_) => chars[_random.nextInt(chars.length)]).join();
  }

  static const _me = GroupMember(id: 'me', name: '', isMe: true);

  void _replace(String id, CareGroup Function(CareGroup) update) {
    for (final list in [_mine, _joined]) {
      final i = list.indexWhere((g) => g.id == id);
      if (i >= 0) list[i] = update(list[i]);
    }
  }

  var _displayName = '';

  @override
  String get displayName => _displayName;

  @override
  Future<void> setDisplayName(String name) async {
    await _wait();
    _displayName = name.trim();
    notifyListeners();
  }

  @override
  Future<CareGroup> createGroup(String name) async {
    await _wait();
    final g = CareGroup(
      id: _id('g'),
      name: name.trim(),
      ownedByMe: true,
      inviteCode: _code(),
      members: [
        GroupMember(id: _me.id, name: _me.name, isMe: true, isOwner: true),
      ],
    );
    _mine.add(g);
    notifyListeners();
    return g;
  }

  @override
  Future<String> invite(String groupId, String name) async {
    await _wait();
    final member = GroupMember(id: _id('m'), name: name.trim(), pending: true);
    _replace(groupId, (g) => g.copyWith(members: [...g.members, member]));
    notifyListeners();
    final code = group(groupId)?.inviteCode ?? '';
    final delay = acceptDelay;
    if (delay == null) return code;
    _timers.add(
      Timer(delay, () {
        final g = group(groupId);
        if (g == null || !g.members.any((m) => m.id == member.id)) return;
        _replace(
          groupId,
          (g) => g.copyWith(
            members: [
              for (final m in g.members)
                m.id == member.id
                    ? m.copyWith(
                        pending: false,
                        shares: {ShareScope.heartRate, ShareScope.activity},
                      )
                    : m,
            ],
          ),
        );
        _messages.add(
          CommunityMessage(
            id: _id('msg'),
            kind: CommunityMessageKind.memberJoined,
            from: member.name,
            groupName: g.name,
            groupId: g.id,
            time: _now(),
          ),
        );
        notifyListeners();
      }),
    );
    return code;
  }

  @override
  Future<void> removeMember(String groupId, String memberId) async {
    await _wait();
    _replace(
      groupId,
      (g) => g.copyWith(
        members: g.members.where((m) => m.id != memberId).toList(),
      ),
    );
    notifyListeners();
  }

  @override
  Future<void> setConsent(String groupId, Set<ShareScope> scopes) async {
    await _wait();
    final before = group(groupId)?.myConsent.alerts ?? false;
    final consent = ShareConsent(
      scopes: Set.unmodifiable(scopes),
      grantedAt: scopes.isEmpty ? null : _now(),
      alerts: before && scopes.isNotEmpty,
    );
    _replace(
      groupId,
      (g) => g.copyWith(
        myConsent: consent,
        members: [
          for (final m in g.members) m.isMe ? m.copyWith(shares: scopes) : m,
        ],
      ),
    );
    notifyListeners();
  }

  @override
  Future<void> setAlerts(String groupId, {required bool on}) async {
    await _wait();
    _replace(groupId, (g) {
      final c = g.myConsent;
      final alerts = on && c.canAlert;
      return g.copyWith(
        myConsent: ShareConsent(
          scopes: c.scopes,
          grantedAt: c.grantedAt,
          alerts: alerts,
        ),
        members: [
          for (final m in g.members) m.isMe ? m.copyWith(alertsOn: alerts) : m,
        ],
      );
    });
    notifyListeners();
  }

  CareGroup _join(CareGroup g) {
    final joined = g.copyWith(members: [...g.members, _me]);
    _joined.add(joined);
    return joined;
  }

  @override
  Future<CareGroup?> joinWithCode(String code) async {
    await _wait();
    final key = code.trim().toUpperCase();
    final g = _others[key];
    if (g == null) return null;
    final existing = group(g.id);
    if (existing != null) return existing;
    final joined = _join(g);
    // Bu gruba ait bekleyen davet varsa yanıtlanmış sayılır.
    _answer((m) => m.groupId == g.id);
    notifyListeners();
    return joined;
  }

  void _answer(bool Function(CommunityMessage) test) {
    for (var i = 0; i < _messages.length; i++) {
      final m = _messages[i];
      if (m.kind == CommunityMessageKind.invite && !m.answered && test(m)) {
        _messages[i] = CommunityMessage(
          id: m.id,
          kind: m.kind,
          from: m.from,
          groupName: m.groupName,
          groupId: m.groupId,
          time: m.time,
          answered: true,
        );
      }
    }
  }

  @override
  Future<void> answerInvite(String messageId, {required bool accept}) async {
    await _wait();
    final msg = _messages.firstWhere((m) => m.id == messageId);
    if (accept) {
      final g = _others.values.where((g) => g.id == msg.groupId).firstOrNull;
      if (g != null && group(g.id) == null) _join(g);
    }
    _answer((m) => m.id == messageId);
    notifyListeners();
  }

  @override
  Future<void> leave(String groupId) async {
    await _wait();
    _mine.removeWhere((g) => g.id == groupId);
    _joined.removeWhere((g) => g.id == groupId);
    notifyListeners();
  }

  @override
  void markAllRead() {
    if (_read == _messages.length) return;
    _read = _messages.length;
    notifyListeners();
  }

  @override
  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    super.dispose();
  }
}
