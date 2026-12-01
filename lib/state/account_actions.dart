import '../data/community.dart';
import '../data/connections.dart';
import '../data/portal.dart';
import 'app_settings.dart';
import 'device_controller.dart';

/// "Hesabı sil": geri alınamaz.
///
/// Sıra önemli: önce portal. Portalda hesap varsa ve sunucuya
/// ulaşılamazsa [ConnectionUnavailable] fırlar ve telefonda hiçbir şey
/// silinmez; aksi halde portalda sahipsiz veri ve süren rızalar kalırdı.
/// Sonra rızalar ve gruplar (portal yoksa sahte sunucuda tek tek), bileklik
/// eşleşmesi, ölçümler ve en son tercihler silinir; uygulama ilk açılış
/// ekranına döner.
Future<void> deleteAccount({
  required AppSettings settings,
  required DeviceController device,
  required ConnectionService connections,
  required CommunityService community,
  PortalAccountService? portal,
}) async {
  await portal?.deleteAccount();
  await connections.forgetAll();
  await community.forgetAll();
  await device.forgetDevice();
  device.store.clearAll();
  await settings.eraseAll();
}

/// "Çıkış yap": bileklik bağlantısı kesilir, hesap bağı (portal oturumu,
/// takma kimlik, e-posta) telefondan kalkar ve uygulama ilk açılış ekranına
/// döner. Ölçümler, kişisel bilgiler ve eşleşme silinmez; aynı hesaba
/// e-postayla dönülünce kaldığı yerden sürer ([finishSignIn]).
Future<void> signOut({
  required AppSettings settings,
  required DeviceController device,
}) async {
  await device.disconnect();
  await settings.signOut();
}

/// Çıkıştan sonra e-postayla girildi. Başka bir hesaba girildiyse önceki
/// kişinin ölçümleri ve bileklik eşleşmesi bu telefondan silinir; yeni
/// hesaba yüklenmesinler. Aynı hesapsa true döner.
Future<bool> finishSignIn({
  required AppSettings settings,
  required DeviceController device,
}) async {
  final same = await settings.finishSignIn();
  if (!same) {
    await device.forgetDevice();
    device.store.clearAll();
  }
  return same;
}

/// Çıkıştan sonra "yeni hesap": önceki hesabın telefondaki ölçümleri,
/// kişisel bilgileri ve eşleşmesi silinir. Portaldaki hesabına dokunulmaz;
/// e-postayla yeniden girilebilir.
Future<void> startNewAccount({
  required AppSettings settings,
  required DeviceController device,
  ConnectionService? connections,
  CommunityService? community,
}) async {
  await device.forgetDevice();
  device.store.clearAll();
  await settings.eraseAll();
  // Bellekte kalan önceki hesabın bağlantı ve grup listeleri yenilenir.
  for (final refresh in [?connections?.refresh, ?community?.refresh]) {
    try {
      await refresh();
    } on Object {
      // Sunucuya ulaşılamaması yeni hesabı durdurmaz.
    }
  }
}
