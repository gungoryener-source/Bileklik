# Portal verisini ücretsiz veritabanında tutma (Neon)

Render'ın ücretsiz planı portalı 15 dakika boşta kalınca uyutur ve her yeni
yayında yeniden başlatır. Portal veriyi bellekte tuttuğu için hesaplar,
hekim doğrulamaları, kayıt/davet kodları, bağlantılar, aile grupları ve
ölçümler o anda silinir. `DATABASE_URL` verilince portal her değişikliği
harici bir PostgreSQL veritabanına yazar ve açılışta oradan geri yükler.
Render ücretsiz planda kalır, disk gerekmez.

## Neden Neon

- Ücretsiz katmanı süresiz, kredi kartı istemez; yaklaşık 0,5 GB yer verir.
  Deneme verisi (`PORTAL_DEMO=1`) bunun yaklaşık 11 MB'ını kullanır.
- Boşta kalınca kendisi uyur, ilk bağlantıda bir iki saniyede uyanır; proje
  silinmez ya da durdurulmaz. (Supabase'in ücretsiz projesi bir hafta
  kullanılmazsa duraklatılır ve elle açılması gerekir.)
- Frankfurt bölgesi var; Render servisimiz de Frankfurt'ta, gecikme düşük.
- Standart PostgreSQL: ileride başka bir sağlayıcıya ya da kendi sunucumuza
  aynı adresle geçilir.

## Ne saklanır

Tabloda (`portal_events`) yalnızca sıra numarası ve şifreli satır vardır.
Her satır `PORTAL_KEY` ile AES-256-GCM şifrelidir (dosyalı depoyla aynı
biçim); Neon ne hasta verisini ne adları ne de oturum anahtarlarını görür.
Oturum anahtarlarının ve şifrelerin yalnızca özeti yazılır. Hasta verisi ya
da hesap silinince ilgili satırlar veritabanından da silinir.

Kalıcı olanlar: hesaplar (hasta, hekim, araştırma, aile), şifreler, hekim
doğrulaması, e-posta teyidi durumu, askıya alma, davet ve kayıt kodları,
hasta kayıtları ve notları, bağlantılar/rızalar ve geri alınmaları, aile
grupları ve üyelikleri, uyarılar, erişim (denetim) kayıtları, ölçümler, geri
bildirimler ve site başvuruları.

Kalıcı olmayanlar (bilerek bellekte): panel oturumları (sunucu uyuyup
uyanınca hekim yeniden giriş yapar), e-posta teyit bağlantıları ve telefona
giden 6 haneli e-posta kodları (kısa ömürlü; süresi geçerse "yeniden gönder"
ile yenisi istenir), hatalı deneme sayaçları.

## Kurulum (bir kez, yaklaşık 10 dakika)

### 1. Neon'da veritabanı açın

1. https://neon.tech adresine gidin, **Sign up** ile (GitHub ya da Google
   hesabıyla) kaydolun. Plan sorarsa **Free**.
2. **Create project**: ad `bileklik`, PostgreSQL sürümü varsayılan,
   bölge (Region) **AWS Europe Central 1 (Frankfurt)**. **Create**.
3. Açılan sayfada **Connect** (ya da Dashboard > Connection string)
   düğmesine basın. **Connection pooling** kapalı olsun (doğrudan bağlantı;
   adreste `-pooler` geçmemeli). Adres şuna benzer:

   ```
   postgresql://neondb_owner:XXXXXXXX@ep-ornek-123456.eu-central-1.aws.neon.tech/neondb?sslmode=require&channel_binding=require
   ```

   **Copy** ile kopyalayın. Bu adres şifre içerir; kimseyle paylaşmayın,
   depoya yazmayın.

### 2. Render'a iki değer ekleyin

1. https://dashboard.render.com > **bileklik-test** servisi > **Environment**.
2. **Add Environment Variable**:
   - Key `DATABASE_URL`, Value: Neon'dan kopyaladığınız adres.
3. Bir daha **Add Environment Variable**:
   - Key `PORTAL_KEY`, Value kutusunun yanındaki **Generate** düğmesine
     basın (Render rastgele bir anahtar üretir). Generate yoksa en az 32
     karakterlik rastgele bir metin yazın.
   - Bu anahtar veriyi açan tek anahtardır. Değeri bir yere (ör. parola
     yöneticisi) kopyalayın. Kaybolur ya da değişirse veritabanındaki veri
     açılamaz ve portal açılışta hata verir.
4. **Save Changes** (ya da **Save, rebuild, and deploy**). Render servisi
   yeniden başlatır.

Mevcut `PORTAL_DEMO=1`, `PORTAL_ADMIN_TOKEN`, `PORTAL_HTTPS` gibi değerlere
dokunmayın. Uygulamadaki `PORTAL_URL` aynı kalır.

### 3. Çalıştığını görün

1. Render > bileklik-test > **Logs**. Açılışta şu satır çıkmalı:
   `Portal verisi veritabanında (ep-….neon.tech, N kayıt).`
   İlk açılışta N küçük olur; deneme verisi bir kez kurulur.
2. Panelde hekim kaydı açın ya da telefondan bir kodla bağlanın.
3. Render'da **Manual Deploy > Restart service** (ya da 15 dakikadan uzun
   bekleyin). Yeniden açılınca günlükte kayıt sayısı artmış olmalı;
   hesaplar, kodlar ve bağlantılar yerinde durmalı.
4. İsterseniz Neon > **Tables** bölümünde `portal_events` tablosunu
   görürsünüz; satırlar okunamaz şifreli metindir, bu doğrudur.

## Sorun giderme

- Günlükte `DATABASE_URL verildi ama PORTAL_KEY yok`: 2.3 adımı eksik.
- `Portal deposu çözülemedi … anahtar yanlış`: `PORTAL_KEY` değiştirilmiş.
  Eski değeri geri koyun. Baştan başlamak isterseniz Neon'da
  `DROP TABLE portal_events;` çalıştırın (tüm portal verisi silinir).
- `Veritabanına yazılamadı (… deneme)`: Neon'a geçici olarak ulaşılamadı;
  portal kendisi yeniden dener, yazımlar sırayla bekler. Sürekli tekrar
  ediyorsa `DATABASE_URL` adresini kontrol edin.
- Açılışta Neon'a hiç ulaşılamazsa portal boş veriyle açılmaz, hata verip
  durur; Render yeniden dener.
- Neon'un ücretsiz yeri dolarsa yazımlar hata verir; Neon > **Usage**
  bölümünden izleyin.

## Nasıl çalışır (geliştirici)

- `EncryptedPortalStore` olayları bellekte tutar ve her değişikliği şifreli
  bir satır olarak bir `EventLog`'a ekler (`portal/lib/src/event_log.dart`).
  `PORTAL_DATA` verilince `FileEventLog` (eski davranış), `DATABASE_URL`
  verilince `PostgresEventLog` (`portal/lib/src/postgres_log.dart`).
  `DATABASE_URL` öncelikli; ikisi de yoksa ve `PORTAL_DEMO=1` ise bellekte.
- Yazımlar sıraya alınır, art arda gelenler tek sorguda yazılır. Bağlantı
  koparsa yeniden bağlanıp aynı işi tekrar dener; sıra numarası sabit
  olduğundan satır iki kez yazılmaz. Silmede yalnızca çıkan satırlar silinir.
- Render yeni sürüm yayınlarken SIGTERM gönderir; sunucu bekleyen yazımları
  bitirip (en çok 20 sn) kapanır.
- Uzak veritabanında TLS sertifikası her zaman doğrulanır (`sslmode=require`
  dahil); kendi imzalı sertifika için `sslmode=no-verify`, yerelde
  `sslmode=disable`.
- `PORTAL_KEY`: base64 olarak 32 bayt veriyorsa olduğu gibi
  (`dart run bin/server.dart --new-key`), değilse metnin SHA-256 özeti.
- Testler: `portal/test/persistent_store_test.dart`. Gerçek PostgreSQL
  testleri `TEST_DATABASE_URL` verilince çalışır; CI'da postgres hizmetiyle
  çalışır. Yerelde:
  `TEST_DATABASE_URL=postgres://postgres@localhost:5432/postgres dart test`.
