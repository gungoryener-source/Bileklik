import 'dart:async';
import 'dart:math';

import 'package:bileklik/data/community.dart';
import 'package:bileklik/data/connections.dart';
import 'package:bileklik/data/email_account.dart';
import 'package:bileklik/data/feedback.dart';
import 'package:bileklik/data/fhir.dart';
import 'package:bileklik/data/health_store.dart';
import 'package:bileklik/data/models.dart';
import 'package:bileklik/data/portal.dart';
import 'package:bileklik/data/secrets.dart';
import 'package:bileklik/device/fake_device.dart';
import 'package:bileklik/main.dart';
import 'package:bileklik/state/account_actions.dart';
import 'package:bileklik/state/app_settings.dart';
import 'package:bileklik/state/device_controller.dart';
import 'package:bileklik/ui/screens/connections_screen.dart';
import 'package:bileklik/ui/screens/portal_account_screen.dart';
import 'package:bileklik_portal/portal.dart' as portal;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shelf/shelf.dart' as shelf;
import 'package:shared_preferences/shared_preferences.dart';

/// Bellekte çalışan gerçek portal ve ona bağlı HTTP istemcisi.
class _Backend {
  /// [justStarted] değilse sunucu saatlerdir açık sayılır; bulunamayan kod
  /// "yeniden başladı" diye yorumlanmaz.
  _Backend({bool justStarted = false}) {
    store.addAccount(
      const portal.Account(
        id: 'dr-1',
        role: portal.Role.clinician,
        name: 'Dr. Ayşe Kaya',
        organization: 'Kardiyoloji Polikliniği',
      ),
      'doctor',
    );
    var started = !justStarted;
    api = portal.PortalApi(
      store,
      random: Random(9),
      mailer: mailer,
      clock: () {
        if (started) {
          started = false;
          return DateTime.now().subtract(const Duration(hours: 3));
        }
        return DateTime.now();
      },
    );
  }

  final store = portal.MemoryPortalStore();
  final mailer = portal.MemoryMailer();
  late final portal.PortalApi api;

  /// Son e-postadaki 6 haneli kod.
  String lastCode() =>
      RegExp(r'\b(\d{6})\b').firstMatch(mailer.sent.last.text)!.group(1)!;
  bool offline = false;

  http.Client get client => MockClient((r) async {
    if (offline) throw http.ClientException('bağlantı yok');
    final response = await api.handler(
      shelf.Request(r.method, r.url, headers: r.headers, body: r.bodyBytes),
    );
    return http.Response.bytes(
      await response.read().expand((b) => b).toList(),
      response.statusCode,
      headers: response.headers,
    );
  });

  /// Hekim davet kodu üretir (portalın kendi API'siyle).
  Future<String> invite(List<String> scopes) async {
    final c = _DoctorClient(this);
    return c.invite(scopes);
  }
}

/// Testte hekim tarafını oynayan küçük istemci.
class _DoctorClient {
  _DoctorClient(this.backend);
  final _Backend backend;

  Future<String> invite(List<String> scopes) async {
    final r = await backend.client.post(
      Uri.parse('http://portal.test/invites'),
      headers: {
        'authorization': 'Bearer doctor',
        'content-type': 'application/json',
      },
      body:
          '{"purpose":"Ritim takibi","scopes":[${scopes.map((s) => '"$s"').join(',')}],"days":90}',
    );
    expect(r.statusCode, 201);
    return RegExp(r'"code":"([A-Z0-9]+)"').firstMatch(r.body)!.group(1)!;
  }
}

PortalClient _client(_Backend b, AppSettings settings) => PortalClient(
  baseUrl: Uri.parse('http://portal.test/'),
  httpClient: b.client,
  credentials: settings,
);

void main() {
  test('paylaşım türlerinin kodları portalla aynı', () {
    for (final s in ShareScope.values) {
      expect(
        fhirCodesFor(s),
        portal.ShareScope.byName(s.name)!.codes,
        reason: s.name,
      );
    }
    expect(portal.ShareScope.values, hasLength(ShareScope.values.length));
  });

  test('hesap açılır, davet çözülür, bağlanılır ve kaldırılır', () async {
    final b = _Backend();
    final settings = AppSettings.memory();
    final service = PortalConnectionService(_client(b, settings));

    expect(await service.lookup('YOKBOYLE'), isNull);
    expect(settings.portalToken, hasLength(64), reason: 'ilk istekte kayıt');
    expect(b.store.account(settings.patientId)!.role, portal.Role.patient);

    final code = await b.invite(['heartRate', 'ecg']);
    final offer = (await service.lookup(code.toLowerCase()))!;
    expect(offer.name, 'Dr. Ayşe Kaya');
    expect(offer.organization, 'Kardiyoloji Polikliniği');
    expect(offer.kind, ConnectionKind.clinician);
    expect(offer.requested, {ShareScope.heartRate, ShareScope.ecg});
    expect(offer.duration, const Duration(days: 90));

    final c = await service.connect(offer, {ShareScope.heartRate});
    expect(c.scopes, {ShareScope.heartRate});
    expect(service.connections, hasLength(1));
    expect(service.sharedScopes, {ShareScope.heartRate});

    await service.disconnect(c.id);
    expect(service.connections, isEmpty);
  });

  test(
    'hekim kodu iki telefonda: ikinci telefon kullanılmış kodla bağlanamaz',
    () async {
      final b = _Backend();
      final first = PortalConnectionService(_client(b, AppSettings.memory()));
      final second = PortalConnectionService(_client(b, AppSettings.memory()));
      final code = await b.invite(['heartRate']);

      // İkisi de kodu açar; önce onaylayan bağlanır.
      final o1 = (await first.lookup(code))!;
      final o2 = (await second.lookup(code))!;
      await first.connect(o1, {ShareScope.heartRate});
      await expectLater(
        second.connect(o2, {ShareScope.heartRate}),
        throwsA(isA<ConnectionCodeGone>()),
      );
      expect(await second.lookup(code), isNull);
      expect(second.connections, isEmpty);
    },
  );

  test(
    'sunucu yeni açıldıysa bulunamayan kod ConnectionServerRestarted',
    () async {
      final b = _Backend(justStarted: true);
      final service = PortalConnectionService(_client(b, AppSettings.memory()));
      // Bellekteki portal az önce açıldı: kod yoksa nedeni büyük olasılıkla bu.
      await expectLater(
        service.lookup('ESKIKOD'),
        throwsA(
          isA<ConnectionServerRestarted>().having((e) => e.minutes, 'dk', 0),
        ),
      );
    },
  );

  test('çok hatalı kod denenince ConnectionThrottled', () async {
    final b = _Backend();
    final service = PortalConnectionService(_client(b, AppSettings.memory()));
    for (var i = 0; i < portal.PortalApi.inviteFailuresPerMinute; i++) {
      expect(await service.lookup('YANLIS$i'), isNull);
    }
    await expectLater(
      service.lookup('YANLIS'),
      throwsA(isA<ConnectionThrottled>()),
    );
  });

  test('oturum anahtarı güvenli depoda; eski sürümünkü taşınır', () async {
    SharedPreferences.setMockInitialValues({'portal_token': 'eski'});
    final secrets = MemorySecretStore();
    final settings = await AppSettings.load(secrets: secrets);
    expect(settings.portalToken, 'eski');
    expect(secrets.values['portal_token'], 'eski');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('portal_token'), isNull);

    await settings.setPortalToken('yeni');
    expect(secrets.values['portal_token'], 'yeni');
    expect((await AppSettings.load(secrets: secrets)).portalToken, 'yeni');
  });

  test('geri bildirim anahtarsız gider; hesap açılmaz', () async {
    final b = _Backend();
    final settings = AppSettings.memory();
    await PortalFeedbackService(_client(b, settings)).send(
      FeedbackTopic.bug,
      ' Senkron takılıyor ',
      context: const FeedbackContext(
        appVersion: '0.1.0',
        platform: 'android',
        locale: 'tr',
      ),
    );
    final saved = b.store.feedback().single;
    expect(saved.category, portal.FeedbackCategory.bug);
    expect(saved.message, 'Senkron takılıyor');
    expect(saved.platform, 'android');
    expect(settings.portalToken, isNull, reason: 'kimliğe bağlanmadı');
  });

  test('yalnızca paylaşılan türler yüklenir; bağlantı yoksa hiçbiri', () async {
    final b = _Backend();
    final settings = AppSettings.memory();
    final client = _client(b, settings);
    final service = PortalConnectionService(client);
    final now = DateTime(2026, 10, 20, 12);
    final store = MemoryHealthStore()
      ..addMeasurements([
        Measurement(
          MetricType.heartRate,
          now.subtract(const Duration(hours: 1)),
          70,
        ),
        Measurement(
          MetricType.spo2,
          now.subtract(const Duration(hours: 1)),
          97,
        ),
        Measurement(
          MetricType.weight,
          now.subtract(const Duration(hours: 1)),
          80,
        ),
      ]);
    final uploader = PortalUploader(
      client: client,
      connections: service,
      store: store,
      clock: () => now,
    );
    addTearDown(uploader.dispose);

    expect(await uploader.uploadNow(), 0);
    expect(
      settings.portalToken,
      isNull,
      reason: 'bağlantı yokken hesap bile açılmaz',
    );

    final code = await b.invite(['heartRate', 'spo2']);
    await service.connect((await service.lookup(code))!, {
      ShareScope.heartRate,
    });
    expect(await uploader.uploadNow(), 1);
    final saved = b.store.observations(settings.patientId);
    expect(saved.map((o) => o.code), ['8867-4']);
    expect(settings.lastPortalUpload, now);

    // İkinci yükleme aynı kaydı tekrar yazmaz.
    expect(await uploader.uploadNow(), 1);
    expect(b.store.observations(settings.patientId), hasLength(1));
  });

  test('ölçümler parça parça gider; durum ve hata tutulur', () async {
    final b = _Backend();
    final settings = AppSettings.memory();
    final client = _client(b, settings);
    final service = PortalConnectionService(client);
    final now = DateTime(2026, 10, 20, 12);
    final store = MemoryHealthStore()
      ..addMeasurements([
        for (var i = 1; i <= 5; i++)
          Measurement(
            MetricType.heartRate,
            now.subtract(Duration(minutes: i)),
            60.0 + i,
          ),
      ]);
    final uploader = PortalUploader(
      client: client,
      connections: service,
      store: store,
      chunkSize: 2,
      clock: () => now,
    );
    addTearDown(uploader.dispose);
    final code = await b.invite(['heartRate']);
    await service.connect((await service.lookup(code))!, {
      ShareScope.heartRate,
    });

    expect(await uploader.uploadNow(), 5);
    expect(b.store.observations(settings.patientId), hasLength(5));
    expect(uploader.lastSuccess, now);
    expect(uploader.lastCount, 5);
    expect(uploader.lastError, isNull);

    b.offline = true;
    expect(await uploader.uploadNow(), 0);
    expect(uploader.lastError, isA<ConnectionUnavailable>());
    expect(uploader.busy, isFalse);
  });

  test('sunucuya ulaşılamazsa ConnectionUnavailable', () async {
    final b = _Backend()..offline = true;
    final service = PortalConnectionService(_client(b, AppSettings.memory()));
    await expectLater(
      service.lookup('ABC1234'),
      throwsA(isA<ConnectionUnavailable>()),
    );
  });

  testWidgets('kod girilince sunucu hatası ayrı mesajla gösterilir', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final b = _Backend()..offline = true;
    final settings = AppSettings.memory();
    final controller = DeviceController(
      FakeDevice(random: Random(5)),
      store: MemoryHealthStore(),
    );
    await tester.pumpWidget(
      BileklikApp(
        controller: controller,
        settings: settings,
        connections: PortalConnectionService(_client(b, settings)),
      ),
    );
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator).first)
        .push(
          MaterialPageRoute<void>(builder: (_) => const ConnectionsScreen()),
        );
    await tester.pumpAndSettle();
    expect(find.text('Sunucu: portal.test'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.pin_outlined));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'ABC1234');
    await tester.pump();
    await tester.runAsync(() async {
      await tester.tap(find.widgetWithText(FilledButton, 'Devam'));
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pumpAndSettle();
    expect(find.textContaining('Sunucuya ulaşılamadı'), findsOneWidget);
    expect(
      find.text(
        'Bu kod geçersiz, kullanılmış ya da süresi dolmuş. Hekiminizden yeni kod isteyin.',
      ),
      findsNothing,
    );
  });

  test('kurtarma koduyla hesap yeni telefona geçer', () async {
    final b = _Backend();
    final oldPhone = AppSettings.memory();
    final oldService = PortalConnectionService(_client(b, oldPhone));
    final code = await PortalAccountService(_client(b, oldPhone))
        .recoveryCode();
    expect(code, oldPhone.recoveryCode);
    final offer = (await oldService.lookup(await b.invite(['heartRate'])))!;
    await oldService.connect(offer, {ShareScope.heartRate});

    // Yeni telefon önce kendi (boş) hesabını açmış olsun.
    final newPhone = AppSettings.memory();
    final newService = PortalConnectionService(_client(b, newPhone));
    await newService.refresh();
    final emptyId = newPhone.patientId;
    var refreshed = false;
    final account = PortalAccountService(
      _client(b, newPhone),
      onRecovered: () async {
        refreshed = true;
        await newService.refresh();
      },
    );

    expect(await account.recover('AAAA-BBBB-CCCC-DDDD'), isFalse);
    expect(newPhone.patientId, emptyId);

    expect(await account.recover(code.toLowerCase()), isTrue);
    expect(newPhone.patientId, oldPhone.patientId);
    expect(newPhone.portalToken, isNot(oldPhone.portalToken));
    expect(newPhone.recoveryCode, isNot(code));
    expect(refreshed, isTrue);
    expect(newService.connections.single.offer.name, 'Dr. Ayşe Kaya');

    // Eski telefonun anahtarı artık geçmez.
    await expectLater(
      oldService.refresh(),
      throwsA(isA<ConnectionUnavailable>()),
    );
  });

  test('kodu olmayan eski hesap ilk istekte yeni kod alır', () async {
    final b = _Backend();
    final settings = AppSettings.memory();
    final client = _client(b, settings);
    await PortalConnectionService(client).refresh();
    await settings.setRecoveryCode(null);
    final code = await PortalAccountService(client).recoveryCode();
    expect(code, matches(RegExp(r'^[A-Z2-9]{4}(-[A-Z2-9]{4}){3}$')));
    expect(settings.recoveryCode, code);
  });

  testWidgets('portal hesabı ekranı kodu gösterir, geçersiz kodu bildirir', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final b = _Backend();
    final settings = AppSettings.memory();
    final client = _client(b, settings);
    await tester.pumpWidget(
      BileklikApp(
        controller: DeviceController(
          FakeDevice(random: Random(5)),
          store: MemoryHealthStore(),
        ),
        settings: settings,
        connections: PortalConnectionService(client),
        account: PortalAccountService(client),
      ),
    );
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      unawaited(
        tester
            .state<NavigatorState>(find.byType(Navigator).first)
            .push(
              MaterialPageRoute<void>(
                builder: (_) => const PortalAccountScreen(),
              ),
            ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    final code = settings.recoveryCode!;
    expect(find.text(code), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'AAAA-BBBB-CCCC-DDDD');
    await tester.pump();
    final restore = find.text('Geri yükle').last;
    await tester.ensureVisible(restore);
    await tester.tap(restore);
    await tester.pumpAndSettle();
    // Onay penceresi.
    await tester.runAsync(() async {
      await tester.tap(find.widgetWithText(FilledButton, 'Geri yükle'));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    expect(
      find.text('Kod geçersiz ya da daha önce kullanılmış.'),
      findsOneWidget,
    );
    expect(settings.recoveryCode, code);
  });

  test('aile grubu portal üzerinden: kişiye özel kod, rıza ve yükleme', () async {
    final b = _Backend();
    final mePhone = AppSettings.memory();
    final sisterPhone = AppSettings.memory();
    final mine = PortalCommunityService(_client(b, mePhone));
    final hers = PortalCommunityService(_client(b, sisterPhone));

    final g = await mine.createGroup('  Kaya ailesi ');
    expect(g.name, 'Kaya ailesi');
    expect(g.ownedByMe, isTrue);
    expect(g.inviteCode, hasLength(6));
    expect(mine.myGroups, hasLength(1));

    final code = await mine.invite(g.id, 'Ablam');
    expect(code, isNot(g.inviteCode));
    expect(mine.group(g.id)!.members.last.pending, isTrue);

    expect(await hers.joinWithCode('YOKKOD'), isNull);
    final joined = (await hers.joinWithCode(code.toLowerCase()))!;
    expect(joined.ownedByMe, isFalse);
    expect(hers.joinedGroups.single.id, g.id);
    expect(joined.members.firstWhere((m) => m.isMe).name, 'Ablam');

    // Sahibe katılım bildirimi gelir; okununca rozet söner.
    await mine.refresh();
    expect(mine.messages.single.from, 'Ablam');
    expect(mine.messages.single.kind, CommunityMessageKind.memberJoined);
    expect(mine.unreadCount, 1);
    mine.markAllRead();
    await Future<void>.delayed(Duration.zero);
    expect(mine.unreadCount, 0);

    // Paylaşım rızası: abla nabzını paylaşır, yükleyici yalnızca onu gönderir.
    await hers.setConsent(g.id, {ShareScope.heartRate});
    expect(hers.sharedScopes, {ShareScope.heartRate});
    expect(hers.group(g.id)!.myConsent.grantedAt, isNotNull);
    await mine.refresh();
    expect(
      mine.group(g.id)!.members.firstWhere((m) => m.name == 'Ablam').shares,
      {ShareScope.heartRate},
    );

    final now = DateTime(2026, 10, 20, 12);
    final uploader = PortalUploader(
      client: _client(b, sisterPhone),
      connections: PortalConnectionService(_client(b, sisterPhone)),
      community: hers,
      store: MemoryHealthStore()
        ..addMeasurements([
          Measurement(
            MetricType.heartRate,
            now.subtract(const Duration(hours: 1)),
            70,
          ),
          Measurement(
            MetricType.spo2,
            now.subtract(const Duration(hours: 1)),
            97,
          ),
        ]),
      clock: () => now,
    );
    addTearDown(uploader.dispose);
    expect(await uploader.uploadNow(), 1);
    expect(b.store.observations(sisterPhone.patientId).map((o) => o.code), [
      '8867-4',
    ]);

    // Sahip üyeyi çıkarır; abla için grup kalmaz.
    final sisterMember = mine
        .group(g.id)!
        .members
        .firstWhere((m) => m.name == 'Ablam');
    await mine.removeMember(g.id, sisterMember.id);
    await hers.refresh();
    expect(hers.joinedGroups, isEmpty);
    expect(hers.sharedScopes, isEmpty);

    await mine.leave(g.id);
    expect(mine.myGroups, isEmpty);
  });

  test(
    'grup koduyla iki telefon: görünen adlar, ad değişikliği ve ayrılma',
    () async {
      final b = _Backend();
      final yener = PortalCommunityService(_client(b, AppSettings.memory()));
      final elif = PortalCommunityService(_client(b, AppSettings.memory()));
      await yener.setDisplayName(' Yener ');
      expect(yener.displayName, 'Yener');
      await elif.setDisplayName('Elif');

      final g = await yener.createGroup('Ailem');
      final joined = (await elif.joinWithCode(g.inviteCode))!;
      expect(joined.inviteCode, '', reason: 'grup kodu yalnızca sahibine');
      expect(joined.members.firstWhere((m) => m.isOwner).name, 'Yener');

      await yener.refresh();
      expect(yener.group(g.id)!.members.map((m) => m.name), ['Yener', 'Elif']);
      expect(yener.messages.single.from, 'Elif');

      // Ad sonradan değişince üye olunan gruplarda da değişir.
      await elif.setDisplayName('Elif K.');
      await yener.refresh();
      expect(yener.group(g.id)!.members.last.name, 'Elif K.');

      // Paylaşım varsayılan kapalı; ayrılınca üye listeden çıkar.
      expect(yener.group(g.id)!.members.last.shares, isEmpty);
      await elif.leave(g.id);
      await yener.refresh();
      expect(yener.group(g.id)!.members, hasLength(1));
    },
  );

  test(
    'sunucu anahtarı unutursa hesap yeniden açılır; ulaşılamazsa uyarı',
    () async {
      final b = _Backend();
      final phone = AppSettings.memory();
      await PortalCommunityService(_client(b, phone)).refresh();

      // Test portalı yeniden başladı: bellek boş.
      final fresh = _Backend();
      final restarted = PortalCommunityService(_client(fresh, phone));
      await restarted.refresh();
      expect(fresh.store.account(phone.patientId), isNotNull);
      expect(fresh.store.accountByToken(phone.portalToken!), isNotNull);
      expect(restarted.unreachable, isFalse);

      fresh.offline = true;
      await expectLater(
        restarted.refresh(),
        throwsA(isA<ConnectionUnavailable>()),
      );
      expect(restarted.unreachable, isTrue);
      fresh.offline = false;
      await restarted.refresh();
      expect(restarted.unreachable, isFalse);
    },
  );

  test(
    'portaldaki veriler silinir; rızalar ve grup paylaşımları biter',
    () async {
      final b = _Backend();
      final settings = AppSettings.memory();
      final client = _client(b, settings);
      final service = PortalConnectionService(client);
      final community = PortalCommunityService(client);
      final now = DateTime(2026, 10, 20, 12);
      final uploader = PortalUploader(
        client: client,
        connections: service,
        store: MemoryHealthStore()
          ..addMeasurements([
            Measurement(
              MetricType.heartRate,
              now.subtract(const Duration(hours: 1)),
              70,
            ),
            Measurement(
              MetricType.heartRate,
              now.subtract(const Duration(hours: 2)),
              72,
            ),
          ]),
        clock: () => now,
      );
      addTearDown(uploader.dispose);
      await service.connect(
        (await service.lookup(await b.invite(['heartRate'])))!,
        {ShareScope.heartRate},
      );
      final g = await community.createGroup('Ev');
      await community.setConsent(g.id, {ShareScope.sleep});
      expect(await uploader.uploadNow(), 2);

      var refreshed = 0;
      final account = PortalAccountService(
        client,
        onRecovered: () async {
          refreshed++;
          await service.refresh();
          await community.refresh();
        },
      );
      expect(await account.eraseData(), 2);
      expect(b.store.observations(settings.patientId), isEmpty);
      expect(refreshed, 1);
      expect(service.connections, isEmpty);
      expect(community.sharedScopes, isEmpty);
    },
  );

  test(
    'hesabı sil: portal hesabı biter; portala ulaşılamazsa hiçbir şey silinmez',
    () async {
      final b = _Backend();
      final settings = AppSettings.memory();
      final client = _client(b, settings);
      final service = PortalConnectionService(client);
      final community = PortalCommunityService(client);
      final account = PortalAccountService(client);
      final code = await b.invite(['heartRate']);
      await service.connect((await service.lookup(code))!, {
        ShareScope.heartRate,
      });
      final id = settings.patientId;
      final store = MemoryHealthStore()
        ..addMeasurements([
          Measurement(MetricType.heartRate, DateTime(2026, 11, 1), 70),
        ]);
      final device = DeviceController(FakeDevice(), store: store);
      await settings.setNickname('Yener');

      Future<void> delete() => deleteAccount(
        settings: settings,
        device: device,
        connections: service,
        community: community,
        portal: account,
      );

      b.offline = true;
      await expectLater(delete(), throwsA(isA<ConnectionUnavailable>()));
      expect(store.latest(MetricType.heartRate), isNotNull);
      expect(settings.portalToken, isNotNull);
      expect(settings.nickname, 'Yener');
      expect(service.connections, hasLength(1));
      expect(b.store.account(id), isNotNull);

      b.offline = false;
      await delete();
      expect(b.store.account(id), isNull);
      expect(
        b.store.consentsForPatient(id).every((c) => c.revokedAt != null),
        isTrue,
      );
      expect(service.connections, isEmpty);
      expect(store.latest(MetricType.heartRate), isNull);
      expect(settings.portalToken, isNull);
      expect(settings.nickname, isNull);
      expect(settings.languageChosen, isFalse);
      // Yeni hesap açılırsa eski kimlik kullanılmaz.
      expect(settings.patientId, isNot(id));
    },
  );

  test('e-postayla kayıt ve yeni telefonda e-postayla giriş', () async {
    final b = _Backend();
    final oldPhone = AppSettings.memory();
    final oldClient = _client(b, oldPhone);
    final connections = PortalConnectionService(oldClient);
    final code = await b.invite(['heartRate']);
    await connections.connect((await connections.lookup(code))!, {
      ShareScope.heartRate,
    });
    final email = PortalEmailAccountService(oldClient);

    await expectLater(
      email.requestLink('yok', lang: 'tr'),
      throwsA(isA<EmailInvalid>()),
    );
    await email.requestLink('Yener@Example.com', lang: 'tr');
    expect(b.mailer.sent.last.to, 'yener@example.com');
    // Sabit kod kapalıyken ekranda kod söylenmez.
    expect(email.demoCode, isNull);
    await expectLater(
      email.requestLink('yener@example.com'),
      throwsA(isA<EmailTooSoon>()),
    );
    expect(await email.confirmLink(b.lastCode()), 'yener@example.com');
    expect(oldPhone.accountEmail, 'yener@example.com');

    // Yeni telefon: önce kendi boş hesabını açmış olabilir.
    final newPhone = AppSettings.memory();
    final newClient = _client(b, newPhone);
    final newConnections = PortalConnectionService(newClient);
    await newConnections.refresh();
    final emptyId = newPhone.patientId;
    expect(newConnections.connections, isEmpty);
    final login = PortalEmailAccountService(
      newClient,
      onLoggedIn: newConnections.refresh,
    );
    await login.requestLogin('yener@example.com', lang: 'en');
    expect(b.mailer.sent.last.subject, 'Your Bileklik sign-in code');
    expect(await login.login('yener@example.com', '999999'), isFalse);
    expect(await login.login('yener@example.com', b.lastCode()), isTrue);
    expect(newPhone.patientId, oldPhone.patientId);
    expect(newPhone.accountEmail, 'yener@example.com');
    expect(newConnections.connections, hasLength(1));
    // Boş hesap silindi; eski telefonun anahtarı artık geçmez.
    expect(b.store.account(emptyId), isNull);
    await expectLater(
      connections.refresh(),
      throwsA(isA<ConnectionUnavailable>()),
    );

    await login.unlink();
    expect(newPhone.accountEmail, isNull);
    expect(b.store.account(newPhone.patientId)!.email, isNull);
  });

  test('çıkıştan sonra hesap açılmaz, veri gitmez; aynı e-postayla aynı '
      'hesaba dönülür', () async {
    final b = _Backend();
    final settings = AppSettings.memory();
    final client = _client(b, settings);
    final connections = PortalConnectionService(client);
    final now = DateTime(2026, 12, 1, 12);
    final store = MemoryHealthStore()
      ..addMeasurements([
        Measurement(
          MetricType.heartRate,
          now.subtract(const Duration(hours: 1)),
          70,
        ),
      ]);
    final uploader = PortalUploader(
      client: client,
      connections: connections,
      store: store,
      clock: () => now,
    );
    addTearDown(uploader.dispose);
    final code = await b.invite(['heartRate']);
    await connections.connect((await connections.lookup(code))!, {
      ShareScope.heartRate,
    });
    final email = PortalEmailAccountService(
      client,
      onLoggedIn: connections.refresh,
    );
    await email.requestLink('yener@example.com', lang: 'tr');
    await email.confirmLink(b.lastCode());
    final id = settings.patientId;
    final accounts = b.store.accounts().length;

    await settings.signOut();
    expect(settings.signedOut, isTrue);
    expect(settings.portalToken, isNull);
    expect(settings.accountEmail, isNull);

    // Önbellekte eski rıza dursa da yükleyici göndermez, istemci yeni hesap
    // açmaz.
    expect(await uploader.uploadNow(), 0);
    await expectLater(
      connections.refresh(),
      throwsA(isA<ConnectionUnavailable>()),
    );
    expect(b.store.accounts(), hasLength(accounts));
    expect(b.store.observations(id), isEmpty);

    await email.requestLogin(settings.signedOutEmail!, lang: 'tr');
    expect(await email.login('yener@example.com', b.lastCode()), isTrue);
    expect(await settings.finishSignIn(), isTrue);
    expect(settings.patientId, id);
    expect(settings.signedOut, isFalse);
    expect(settings.signedOutEmail, isNull);
    expect(await uploader.uploadNow(), 1);
    expect(b.store.observations(id), hasLength(1));
  });
}
