# Hekim portalında kod üret, telefon kodla bağlansın

Hekim, hekim portalındaki hasta kaydı için bir davet kodu üretir. Hasta bu
kodu Bileklik uygulamasına yazar (ya da QR karesini okutur), kimin hangi
verileri istediğini görür, paylaşacaklarını kendisi seçip açık rıza verir.
Portal o anda kaydı hastanın bilekliğine bağlar. Uygulama `PORTAL_URL`
verilmeden derlenirse sahte sunucuyla çalışır (demo kodu `DRK482`).

## Kurallar

- Hekim kodu 7 karakter, 24 saat geçerli ve **tek kullanımlık**: bir telefon
  bağlanınca kod silinir. İkinci telefon aynı kodla bağlanamaz ("kod
  geçersiz, kullanılmış ya da süresi dolmuş").
- Araştırma kurumu kodu çalışmaya katılan herkes için ortaktır, 30 gün geçerli.
- Hatalı kod denemesi hesap başına dakikada 10 ile sınırlı; sonra uygulama
  "bir dakika bekleyin" der.
- Hasta paylaşacağı türleri seçer; istenmeyen tür seçilemez. Bağlantıyı
  istediği an kaldırır (Bağlantı > Bağlantıyı kaldır); portalda kayıt
  "Rıza bitti" olur ve yeni veri gelmez.
- Her rıza ve geri alma erişim kaydına (AuditEvent) yazılır.

## Deneme adımları

Gerekenler: test portalı (`docs/topluluk-canli.md` içindeki Render
kurulumu) ve o portala bağlı bir uygulama. Uygulama için iki yol var:
`PORTAL_URL` depo değişkeniyle derlenmiş APK ya da test portalındaki web
sürümü `https://<adres>/uygulama/`.

1. Bilgisayarda `https://<adres>/panel` açın. Test portalında demo hekim
   hesabı vardır: `demo@bileklik.app` / `demo-sifre-2026`. Kendiniz
   kaydolursanız hesap "doğrulanmadı" görünür ve telefonda uyarı çıkar;
   doğrulamak için sunucuda `dart run bin/server.dart --verify-clinician=<e-posta>`.
2. Kısa yol: **Davet oluştur** penceresinde hastanın adını ve soyadını,
   amacı ve istenen verileri yazıp **Davet kodu oluştur**'a basın. Ad
   soyad yazılınca kayıt açılır ve kod o kayda bağlanır; doğrudan 4. adıma
   geçin. Ad soyad yalnızca hekime görünür, telefona gönderilmez.
   Uzun yol: soldan **Yeni hasta**, ad ve soyad yazıp kaydedin.
3. Kayıt sayfasında **Bilekliğe bağla** bölümünde istenen verileri ve
   süreyi seçip **Davet kodu oluştur**'a basın. Kod büyük harflerle ve QR
   karesi olarak görünür, altında ne zamana kadar geçerli olduğu yazar.
4. Telefonda **Profil > Hekim ve araştırma kurumu > Davet kodu gir**
   (ya da **QR kodu tara** ile ekrandaki kareyi okutun).
5. Telefonda hekimin adı, amaç ve istenen veriler görünür. Paylaşmak
   istediklerinizi seçin, rıza kutusunu işaretleyin, **Onayla ve bağlan**.
6. Portal sayfası kod beklerken 10 saniyede bir kendiliğinden yenilenir.
   Telefon bağlanınca "Telefon bağlandı" yazar, durum **Bağlı** olur;
   **Verileri gör** ve **Rapor oluştur** açılır. Veri, telefon ölçüm
   yükledikçe gelir.
7. Ad soyad sonradan **Kaydı düzenle** ile düzeltilir. Adsız kodla bağlanmış
   eski bir hasta listede takma kimlikle (ör. `b070c0b3`) görünür; hasta
   sayfasındaki **Ad soyad ekle** ile ona kayıt açılır.
8. **Kaydı sil** ("SİL" yazarak onaylanır) kaydı, notları ve bekleyen kodu
   siler; bağlı bileklik varsa bu hekime verilen rıza biter ve hasta
   listeden çıkar. Telefondaki veri silinmez.
9. Geri alma: telefonda bağlantıya dokunup **Bağlantıyı kaldır**. Portalda
   kayıt "Rıza bitti" olur.

## Kod telefonda çalışmıyorsa

- **Hekim ve araştırma kurumu** ekranının üstünde "Bu uygulama sürümü portala
  bağlı değil (demo)" yazıyorsa APK `PORTAL_URL` olmadan derlenmiştir; demo
  yalnızca `DRK482` kodunu tanır. Actions > Android APK > Run workflow'da
  dalı seçip "Portal adresi" kutusuna test portalının adresini
  (`https://bileklik-test.onrender.com/`) yazın; ya da bir kez `PORTAL_URL`
  depo değişkenini ekleyin, sonraki bütün APK'lar portala bağlı çıkar. Doğru sürümde ekranda "Sunucu:
  <adres>" yazar ve bu adres portalı açtığınız adresle aynı olmalıdır.
- Claude'daki portal demo sayfası (artifact) tarayıcının içinde çalışır;
  orada üretilen kodu telefon göremez. Kodu Render'daki test portalında
  üretin.
- "Sunucuya ulaşılamadı": ücretsiz sunucu uykudaysa uyanması 30-50 sn
  sürer; uygulama 60 sn bekler. Önce portal sayfasını açıp sunucuyu
  uyandırın. Sunucu uyuyup uyanınca bellekteki kodlar silinir; yeni kod
  üretin.
- "Kod geçersiz, kullanılmış ya da süresi dolmuş": kod 24 saati geçti ya da
  başka telefonda kullanıldı. Yeni kod üretin.

Ek denemeler: aynı kodu ikinci bir telefona yazın (reddedilir); kod
beklerken **Davet kodu oluştur** ile yenisini üretin (eskisi geçersiz olur).

Not: ücretsiz Render planında sunucu uyuyunca bellekteki hesaplar ve
kayıtlar sıfırlanır; deneme aynı oturumda yapılmalıdır. Kalıcılık için
`docs/topluluk-canli.md` içindeki disk ve `PORTAL_KEY` adımları.
