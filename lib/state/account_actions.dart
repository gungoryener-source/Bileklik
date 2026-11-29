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

/// "Çıkış yap": bileklik bağlantısı kesilir, uygulama ilk açılış ekranına
/// döner. Ölçümler, kişisel bilgiler, eşleşme ve portal hesabı silinmez.
Future<void> signOut({
  required AppSettings settings,
  required DeviceController device,
}) async {
  await device.disconnect();
  await settings.signOut();
}
