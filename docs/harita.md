# Harita (şimdilik kapalı)

28 Kasım 2026'da harita uygulamadan geçici olarak kaldırıldı; Google
Haritalar anahtarı (`MAPS_API_KEY`) henüz oluşturulmadı.

Şu an:

- `CamMap.enabled` (`lib/ui/widgets/cam_map.dart`) `false`. Egzersiz
  sekmesinde harita zemini yerine seçilen spor türünün simgesi görünür;
  GPS / iç mekan seçici, hedef, GO ve spor türü düğmeleri aynen çalışır.
- Konum paylaşımı ekranında harita yok. Paylaşım ayarları, kimlerle
  paylaşıldığı, son gönderim ve "benimle paylaşanlar" listesi (son konum
  zamanıyla) aynen çalışır.
- `google_maps_flutter` paketi `pubspec.yaml`'dan, iOS'taki `GoogleMaps`
  başlatması `AppDelegate.swift`'ten ve `GMSApiKey` `Info.plist`'ten
  çıkarıldı. APK ve iOS derlemesi anahtarsız çalışır.
- CI'daki `MAPS_API_KEY` / `IOS_MAPS_API_KEY` adımları ve Android
  manifestindeki anahtar satırı zararsız olduğu için yerinde bırakıldı;
  `--dart-define=GOOGLE_MAPS` şu an hiçbir şeyi değiştirmez.
- Gizlilik metninden (uygulama, portal, `docs/gizlilik-politikasi.md`)
  Google Haritalar paragrafı çıkarıldı.

## Kodla çizilmiş haritayı açmak

`CamMap.enabled` değerini `true` yapın. Egzersiz'de ve konum paylaşımında
kodla çizilmiş koyu harita (`CityPainter`) ve kişi iğneleri görünür; anahtar
gerekmez.

## Google Haritalar'a dönmek

Harita kaldırılmadan önceki kod git geçmişinde ("Harita şimdilik
kapalı" commit'inin bir öncesi). Dönmek için:

1. `pubspec.yaml`'a `google_maps_flutter` ekleyin; `CamMap`'te anahtar
   varken (`--dart-define=GOOGLE_MAPS=true`, mobil) `GoogleMap` çizin,
   yoksa çizilmiş zemini gösterin. Konum ekranındaki "haritada göster"
   dokunuşu da `GoogleMapController` ile geri gelir.
2. iOS: `AppDelegate.swift`'e `GMSServices.provideAPIKey` ve `Info.plist`'e
   `GMSApiKey = $(MAPS_API_KEY)` geri eklenir.
3. Anahtarı Google Cloud'da oluşturun (Maps SDK for Android / iOS), paket
   adı `com.bileklik.bileklik` ve imza SHA-1 ile kısıtlayın, GitHub gizli
   değeri `MAPS_API_KEY` (iOS için `IOS_MAPS_API_KEY`) olarak kaydedin.
4. Gizlilik metnine Google Haritalar paragrafını geri ekleyin (üç yer).
