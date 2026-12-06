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
   kaydolursanız hesap "doğrulanmadı" başlar ve yönetici doğrulayana kadar
   davet kodu üretemez. Doğrulama `https://<adres>/admin` sayfasından
   yapılır (aşağıda "Hekim hesabını doğrulama").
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
kayıtlar sıfırlanır; deneme aynı oturumda yapılmalıdır. Ücretsiz planda
kalıcılık için `DATABASE_URL` + `PORTAL_KEY` (`docs/portal-veritabani.md`).

## Hekim hesabını doğrulama

Kendi kaydolan hekim ya da araştırma kurumu hesabı "doğrulanmadı" başlar.
Bu hesap panele girer ve hasta kaydı açar, ama **davet ve hasta kodu
üretemez** (panel ve `POST /invites` 403 döner). Hasta tarafında da
doğrulanmamış hesabın davet ekranında uyarı çıkar.

1. **Render'da yönetici anahtarını tanımlayın:** portal servisinin
   *Environment* sekmesinde `PORTAL_ADMIN_TOKEN` değişkenine en az 16
   karakterlik, tahmin edilemez bir değer yazın (ör. bir parola
   yöneticisinin ürettiği 32 karakter) ve kaydedin. Render servisi yeniden
   başlatır. Anahtar yoksa ya da kısaysa `/admin` kapalıdır.
2. `https://<adres>/admin` adresini açın, anahtarı yazıp **Giriş yap**.
3. **Doğrulama bekleyen** listesinde hekimin adı, kurumu, diploma
   tescil/sicil numarası ve e-postasının teyit edilip edilmediği görünür.
   Sicil numarasını resmi kaynaktan (ör. Türk Tabipleri Birliği ya da
   Sağlık Bakanlığı kaydı) kontrol edin, sonra **Doğrula**'ya basın.
   Hekim sayfayı yenileyince davet kodu üretebilir.
4. Gerekirse **Doğrulamayı geri al**: hesap yeni davet üretemez, hastaların
   verdiği rızalar sürer.

### Üyeleri yönetme

`/admin` sayfasında dört sekme var: **Hekimler ve kurumlar**, **Hasta
hesapları** (takma kimlikli, ad yok), **Aile hesapları** ve **Gruplar**. Üstteki
kutu ad, e-posta, kurum ya da kimliğe göre süzer. Her hesapta:

- **Askıya al / Askıyı kaldır:** askıdaki hesap panele ve uygulamayla portala
  giremez (açık oturumu hemen kapanır); verisi, rızaları ve kayıtları silinmez.
- **Yönet:** ad, kurum, uzmanlık, sicil no ve e-posta düzenlenir (hasta
  hesabında düzenlenecek bilgi yoktur).
- **Sil:** onay sayfası neyin silineceğini sayılarla yazar ve **SİL**
  yazılmasını ister; geri alınamaz.
  - Hasta: ölçümler ve uyarılar silinir, verdiği rızalar sona erer, sahibi
    olduğu gruplar silinir.
  - Hekim ve kurum: onlara verilen rızalar sona erer; hasta kayıtları,
    notları, görevleri, uyarıları ve davet kodları silinir. Hastaların
    bileklik verisi kalır.
  - Aile: rızaları biter, grup üyelikleri kalkar.
  - Hepsinde oturum anahtarları, şifre ve kurtarma kodu silinir. Erişim
    kayıtları yasal saklama için kalır.
- Gruplar sekmesinde grup da aynı onayla silinir; üyelerin hesapları kalır.

Silinen hasta uygulamayı yeniden açarsa telefon yeni ve boş bir hesap açar.

### E-posta teyidi

Kayıtta hekime 48 saat geçerli, tek kullanımlık bir teyit bağlantısı
gider; **Hesabım** sayfasından yeniden istenebilir. Yönetici listesinde
e-postanın teyitli olup olmadığı görünür; doğrulamadan önce bakın.

- **Geçici sabit kod (2026-12-06):** `RESEND_API_KEY` yokken uygulamanın
  e-posta kodu (Kişisel bilgiler > E-posta ve "Hesabım var: e-postayla giriş
  yap") her zaman **123456**; uygulama da ekranda bunu söyler. Anahtar
  eklenince kendiliğinden gerçek koda döner. Elle kapatmak için Render'da
  `PORTAL_FIXED_EMAIL_CODE=off` (6 haneli başka bir değer o kodu yapar).
  Uyarı: açıkken e-posta adresini bilen herkes o hastanın hesabına girebilir;
  gerçek hastalarla kullanmadan önce kapatın.
- **Gerçek e-posta için** Render'da iki değişken daha: `RESEND_API_KEY`
  (resend.com hesabından) ve `PORTAL_MAIL_FROM` (ör.
  `Bileklik <portal@alanadiniz.com>`; Resend'de doğrulanmış alan adından
  olmalı). İsteğe bağlı `PORTAL_PUBLIC_URL` (ör.
  `https://bileklik-portal.onrender.com`) bağlantının adresini sabitler.
- Bu değişkenler yoksa e-posta gönderilmez; bağlantı Render'ın **Logs**
  sekmesine `[e-posta]` satırıyla yazılır. Deneme için oradan kopyalanıp
  hekime iletilebilir.

### Şifremi unuttum

Hekim ve aile giriş sayfalarında **Şifremi unuttum** bağlantısı var
(`/panel/forgot`). E-posta yazılır, adrese 6 haneli kod gider; kod ve yeni
şifreyle şifre değişir, açık oturumlar kapanır, hesaba "şifreniz değişti"
e-postası gider.

- Hesap olup olmadığı belli edilmez: her e-postaya aynı sayfa döner.
- Kod 15 dakika geçerli, 5 yanlış denemede düşer; aynı adrese 30 saniyede
  bir ve saatte en çok 5 istek.
- **E-posta gönderilmezken (RESEND_API_KEY yok):** kod Render **Logs**'a
  `[e-posta]` satırıyla düşer ve `/admin` > hesabın sayfasında
  "Şifre sıfırlama kodu" kutusunda 15 dakika görünür. Sayfa kişiye
  "kodu portal yöneticisinden isteyin" der. Kişiyi tanıdıktan sonra kodu
  ona iletin.
- **Sabit kod yok (bilerek):** uygulamanın e-posta kodundaki gibi
  kendiliğinden 123456 olmaz, çünkü hekim hesabı hastaların sağlık verisini
  açar ve demo hekim adresi herkesçe bilinir. İsterseniz Render'da
  `PORTAL_FIXED_RESET_CODE=123456` verin: kod sabitlenir ve sayfada yazar.
  Açıkken e-posta adresini bilen herkes o hekimin şifresini değiştirip
  panele girebilir; gerçek hastalarla kullanmadan önce silin. Resend
  eklenince kendiliğinden kapanır.

### Dikkat

Ücretsiz Render'daki test portalı verileri bellekte tutar: servis uyuyup
uyanınca hesaplar ve doğrulamalar silinir, hekimin yeniden kaydolması
gerekir. Kalıcı kullanım için `DATABASE_URL` + `PORTAL_KEY` (ücretsiz Neon,
`docs/portal-veritabani.md`) ya da diskli planda `PORTAL_KEY` /
`PORTAL_DATA` (`docs/topluluk-canli.md`). Kalıcı depoda sunucu
komutu da çalışır: `dart run bin/server.dart --verify-clinician=<e-posta>`.
