> Bu dosya, Google Docs'taki "RECAMPUS – Graduation Project I Raporu (Taslak, TR)" belgesinin 9 Aralık 2026 tarihli kopyasıdır. Asıl çalışma Google Docs'ta yapılır; bu dosya repo'daki yedek ve referanstır.
> Bölümler hocanın "CS4001 Graduation Project I – Final Documentation Report" belgesindeki (docs/hoca) 1–8 numaralı başlıkları izler. Rapor Türkçe yazılır, teslimden önce İngilizceye çevrilir.

**3. danışman görüşmesi:** 15 Aralık 2026 Salı · **Final rapor teslimi:** 20 Aralık 2026, 17:00

## Bölüm durumu (9 Aralık)

| Bölüm | Durum | Sorumlu |
|---|---|---|
| 1. Proje Tanıtımı (1.1–1.5) | Hazır (1.5 SDG analizi 9 Aralık'ta eklendi) | Pınar |
| 2. SRS (2.1–2.6) | Hazır (2.6 sürdürülebilirlik gereksinimleri 9 Aralık'ta eklendi) | Herkes, Yaren |
| 3. Use Case Modelleme | Hazır | Şevval, Pınar, Ada |
| 4.1, 4.2, 4.5, 4.6 | Hazır | Yaren, Ada |
| 4.3 Class ve Sequence | Class hazır; sequence diyagramları Google Docs'a eklenecek | Yaren, Pınar, Şevval, Ada |
| 4.4 ER | Tablo ve kısıt listesi eklenecek | Ada |
| 4.7 Güvenlik, Hata, Performans | İndeksler eksik | Yaren, Ada |
| 5. Arayüz Tasarımı | Başlanmadı | Pınar, Şevval |
| 6. Test Planı | Başlanmadı | Ada, herkes |
| 7.1, 7.2, 7.5 | Hazır | Yaren, Pınar |
| 7.3 Gantt | Kilometre taşları hazır, Gantt görseli eksik | Pınar |
| 7.4 Risk | Başlanmadı | Şevval |
| 8. Sonuç ve Kaynakça | Başlanmadı | Pınar, Ada |

---

# **RECAMPUS: Üniversite Öğrencileri için Sürdürülebilir İkinci El Alım, Satım ve Takas Platformu**

# **1\. Proje Tanıtımı ve Genel Bakış**

## **1.1 Problem Tanımı, Motivasyon ve Proje Hedefleri**

### **Problem tanımı**

Üniversite öğrencileri her dönem sonunda ders kitabı, masa lambası, küçük ev eşyası ve kırtasiye gibi hâlâ kullanılabilir durumdaki ürünleri elinde tutar ya da atar. Aynı kampüste başka öğrenciler ise bu ürünlerin aynısını sıfırdan satın alır. Arz ve talep aynı kampüste olmasına rağmen iki tarafı buluşturan öğrenciye özel bir kanal yoktur.  
Mevcut genel ikinci el platformları (Letgo, Dolap, Sahibinden, Facebook Marketplace) bu ihtiyacı tam karşılamaz. Bu platformlarda kullanıcıların öğrenci olduğu doğrulanmaz, ders bazlı arama yapılamaz ve takas yalnızca mesajlaşarak, kayıt altına alınmadan yapılabilir.

### **Motivasyon**

> * **Maliyet:** Öğrenciler sınırlı bütçeyle yaşar. Ders kitabı ve yurt eşyası gibi geçici ihtiyaçlar için yeni ürün almak gereksiz bir masraftır.  
> * **Güven:** Genel platformlarda karşı tarafın kim olduğu bilinmez. Aynı üniversiteden doğrulanmış bir öğrenciyle kampüste elden alışveriş yapmak daha güvenlidir.  
> * **Sürdürülebilirlik:** Kullanılabilir eşyaların yeniden kullanılması atığı ve yeni üretim ihtiyacını azaltır (bkz. 1.5).  
> * **Para olmadan paylaşım:** Öğrencilerin bir kısmı ürününü satmak yerine takas etmek veya ücretsiz vermek ister. Mevcut platformlar bu işlemleri ayrı bir akış olarak desteklemez.

### **Proje hedefleri**

> 1. Üniversite öğrencileri arasında ikinci el ürün dolaşımını kolaylaştırmak.  
> 2. Satış, takas, ücretsiz verme ve "aranıyor" işlemlerini tek bir ilan yapısıyla desteklemek.  
> 3. Üniversite e-posta adresiyle doğrulanmış, güvenilir bir kampüs topluluğu oluşturmak.  
> 4. Ders ismine, fakülteye, bölüme ve kategoriye göre arama ile öğrencinin aradığı ürüne hızlı ulaşmasını sağlamak.  
> 5. Platformun sürdürülebilirlik etkisini tahmini iddialarla değil, gerçek işlem verisiyle (yeniden kullanılan, takas edilen, ücretsiz verilen ürün sayısı) göstermek.

## **1.2 Proje Kapsamı, Beklenen Çıktılar ve Sınırlamalar**

RECAMPUS, Flutter ile geliştirilen ve bir REST API üzerinden çalışan bir mobil uygulamadır. Kod Android ve iOS'u destekler; geliştirme, test ve demo Android üzerinde yapılır.

### **Kapsam**

![kapsam](gorseller/kapsam.png)  
Tüm özellikler tek bir mobil uygulamada sunulur ve aynı REST API'yi kullanır. Yapay zekâ özellikleri ayrı bir Python servisi üzerinden çalışır; bu servis devre dışı kalırsa temel pazar yeri işlevleri etkilenmez.

### **Beklenen çıktılar**

> * **Dönem 1:** Gereksinim, analiz ve tasarımı içeren bu rapor (SRS, use case ve UML diyagramları, veritabanı tasarımı, ekran tasarımları, test planı, proje planı).  
> * **Dönem 2:** Çalışan Flutter uygulaması, NestJS REST API, PostgreSQL veritabanı, Python öneri servisi, test sonuçları ve final sunumu.

### **Sınırlamalar (kapsam dışı)**

> * Uygulama içi ödeme ve kargo yoktur; teslim kampüste elden yapılır.  
> * Üniversite öğrenci bilgi sistemiyle entegrasyon yoktur; öğrencilik yalnızca e-posta alan adıyla doğrulanır.  
> * Uygulama mağazalarında (Google Play, App Store) yayın hedeflenmez.  
> * Mesajlar anlık iletilmez; uygulama yeni mesajları birkaç saniyede bir sunucudan sorgular (polling). Anlık mesajlaşma (WebSocket) zaman kalırsa eklenir.  
> * Uygulama yalnızca İngilizce arayüzle sunulur; çoklu dil desteği kapsam dışıdır.

### **Üniversite ve şehir kapsamı**

RECAMPUS tüm üniversitelere açıktır. Her üniversitenin e-posta alan adı ve bulunduğu şehir sistemde kayıtlıdır; kullanıcının üniversitesi kayıt olduğu e-postanın alan adından belirlenir. Kullanıcı varsayılan olarak kendi şehrindeki tüm üniversitelerin ilanlarını görür. Örneğin Antalya Bilim Üniversitesi öğrencisi, Akdeniz Üniversitesi'ndeki ilanları da görür. İlanlar ayrıca şehir ve üniversiteye göre filtrelenebilir.

## **1.3 Arka Plan Araştırması ve Benzer Sistemler**

Türkiye'de öğrencilerin ikinci el ürün için kullandığı dört platform incelenmiştir: Letgo, Dolap, Sahibinden ve Facebook Marketplace. Dördü de genel kitleye hitap eder; hiçbiri öğrenci doğrulaması, yapılandırılmış takas ve ders bazlı aramayı birlikte sunmaz.  
**Letgo** konum bazlı arama yapan genel bir ilan platformudur ve sonradan güvenli ödeme ve kargo hizmeti eklemiştir. "Ders kitabı" aramasında ilk sıralarda ücretli olarak öne çıkarılmış ve aramayla ilgisiz ilanlar görülmüştür. Ayrıca son altı ay içinde ilan vermemiş kullanıcılardan ilk ilanda ücretli "vitamin" paketi istenmektedir; bu durum platformda ücretsiz ilan vermeyi fiilen ortadan kaldırmaktadır.  
**Dolap** kargo ile çalışan bir ikinci el uygulamasıdır. Ürün yüklemek ücretsizdir; satıştan komisyon alınır ve kargo ücreti alıcı ya da satıcı tarafından ödenir. Arama sonuçları daha ilgilidir ancak üniversite, bölüm veya derse göre filtre yoktur.  
**Sahibinden** en geniş ilan platformudur. Araç ilanlarında e-Devlet doğrulaması vardır, ancak bu bir öğrenci doğrulaması değildir. Takas yalnızca ilanda "takasa uygun" notuyla belirtilebilir.  
**Facebook Marketplace** ücretsizdir ve elden teslime dayanır; ücretsiz ürünler için ayrı bir kategori vardır. Elden yapılan işlemlerde Facebook ödemeye karışmaz ve alıcı koruması sunmaz. "Antalya, 65 km" filtresiyle yapılan aramada başka şehirlerden ilanların da listelendiği görülmüştür.

| Özellik | Letgo | Dolap | Sahibinden | FB Marketplace |
| :---- | :---- | :---- | :---- | :---- |
| Öğrenci doğrulaması | Yok | Yok | Yok (araçta e-Devlet) | Yok |
| Takas | Yok | Yok | İlanda not olarak | Yalnızca mesajla |
| Ücretsiz verme | Yok | Yok | Yok | Ayrı kategori |
| "Aranıyor" ilanı | Yok | Yok | Yok | Yok |
| Ders ve bölüme göre arama | Yok | Yok | Yok | Yok |
| Teslim | Elden / kargo | Kargo | Elden / kargo | Elden, korumasız |
| Kullanıcıya maliyet | Ücretli ilan paketi (vitamin) | Komisyon \+ kargo | Ücretli seçenekler | Ücretsiz |
| Sürdürülebilirlik göstergesi | Yok | Yok | Yok | Yok |

## **1.4 Önerilen Çözüm ve Avantajları**

RECAMPUS, incelenen platformların bıraktığı boşluğu tek bir mobil uygulamada kapatır: yalnızca doğrulanmış öğrencilerin bulunduğu, satış, takas, ücretsiz verme ve "aranıyor" işlemlerini aynı ilan yapısıyla destekleyen bir kampüs pazar yeri.

| Avantaj | Nasıl sağlanır? | Karşıladığı eksik |
| :---- | :---- | :---- |
| Güvenilir topluluk | Kayıtta üniversite e-postasına doğrulama kodu gönderilir | Dört platformda da öğrenci doğrulaması yok |
| Parasız paylaşım | Takas teklifi durum akışı (beklemede, kabul, red, iptal, tamamlandı) ve ayrı "ücretsiz" ilan türü | Takas ancak mesajla, kayıt dışı yapılabiliyor |
| İhtiyaca yönelik arama | Ders ismi, fakülte ve bölüm etiketi ile filtre; "aranıyor" ilanları | Genel aramalar ilgisiz sonuç getiriyor |
| Kampüste güvenli teslim | İlanda yazılan kampüs buluşma yeri ve uygulama içi mesajlaşma | Elden teslim korumasız; kargo masraflı |
| Ücretsiz kullanım | Komisyon, kargo ve öne çıkarma ücreti yok | Letgo ve Dolap'ta artan ücretler |
| Ölçülebilir sürdürülebilirlik | Sayaçlar gerçek işlem verisinden hesaplanır | Hiçbir platform etkiyi göstermiyor |
| Kişiselleştirilmiş keşif | Benzer ilan önerisi, otomatik kategori önerisi ve fotoğrafla ürün arama | — |

Sistem açısından RECAMPUS üç katmandan oluşur: Flutter mobil uygulama, NestJS REST API ve PostgreSQL veritabanı. Yapay zekâ özellikleri ayrı bir Python servisi olarak çalışır; bu servis devre dışı kalırsa uygulamanın temel işlevleri etkilenmez.

## **1.5 BM Sürdürülebilir Kalkınma Amaçları (UN SDG) Analizi**

RECAMPUS'un ele aldığı mühendislik problemi, kampüste hâlâ kullanılabilir durumdaki eşyaların atılması ve aynı ürünlerin başka öğrenciler tarafından yeniden satın alınmasıdır. Bu doğrudan bir tüketim ve atık problemi olduğu için proje, Birleşmiş Milletler 2030 Gündemi'ndeki 17 Sürdürülebilir Kalkınma Amacı (Sustainable Development Goals, SDGs) içinden ilişkili olanlara göre değerlendirilmiştir. Seçilen amaçlar aşağıda gerekçelendirilmiş, problem tanımına ve tasarım kararlarına etkisi açıklanmış ve 2.6'da ölçülebilir gereksinimlere dönüştürülmüştür.

### **İlgili SDG'ler ve gerekçeleri**

Aşağıdaki tablo, seçilen üç SDG'yi ve ilgili hedefleri projeyle ilişki düzeyine göre sıralar.

| SDG ve hedef | Projeyle ilişkisi | Projede nasıl karşılanır? | Düzey |
| :---- | :---- | :---- | :---- |
| SDG 12: Sorumlu Tüketim ve Üretim (Hedef 12.5, 12.8) | Hedef 12.5, 2030'a kadar atık oluşumunun önleme, azaltma, geri dönüşüm ve yeniden kullanım yoluyla önemli ölçüde azaltılmasını ister. RECAMPUS'un temel işlevi kullanılabilir eşyaların yeniden kullanılmasıdır. Hedef 12.8 ise sürdürülebilir yaşam tarzı konusunda farkındalığı kapsar. | Takas, ücretsiz verme ve "aranıyor" ilan türleri (FR-20, FR-27–29); gerçek işlem verisinden hesaplanan sürdürülebilirlik sayaçları (FR-51) | Birincil |
| SDG 11: Sürdürülebilir Şehirler ve Topluluklar (Hedef 11.6) | Hedef 11.6, kentlerin kişi başına düşen çevresel etkisinin, özellikle atık yönetimi açısından azaltılmasını ister. Dönem sonlarında kampüs ve yurt çevresinde biriken eşya atığı bu kapsamdadır. Amaç 11'in kapsayıcı ve güvenli topluluk vurgusu da doğrulanmış öğrenci topluluğuyla örtüşür. | Kampüste elden teslim ve şehir bazlı ilan listesi (FR-30, FR-34); üniversite e-postasıyla doğrulama (FR-02, FR-03); ücretsiz kullanım (NFR-15) | İkincil |
| SDG 13: İklim Eylemi (Hedef 13.3) | Yeniden kullanılan ürünler yeni üretim ve kargo kaynaklı emisyon ihtiyacını azaltabilir. Bu etki dolaylıdır ve proje kapsamında ölçülmez; bu nedenle sayısal emisyon iddiası yapılmamıştır. Hedef 13.3 iklim değişikliği konusunda farkındalığın artırılmasını kapsar. | Kargo yerine kampüste elden teslim (SR-04); fotoğrafların cihazda küçültülmesi (SR-05); sayaçlarla farkındalık (SR-03) | Dolaylı |

SDG 4 (Nitelikli Eğitim) de ders kitaplarına daha düşük maliyetle erişim sağlaması nedeniyle değerlendirilmiştir. Ancak RECAMPUS eğitimin niteliğini doğrudan etkilemediği ve bu etki ölçülemediği için SDG 4 seçilen amaçlar arasına alınmamıştır.

### **SDG'lerin problem tanımına, formülasyona ve çözüme etkisi**

* **Problem tanımı:** SDG 12 nedeniyle problem, öğrencilerin ucuz ürün bulması olarak değil, kullanılabilir ürünlerin kampüs içinde yeniden kullanılamaması olarak tanımlanmıştır. Bu yüzden projenin başarı ölçütü satış hacmi değil, yeniden kullanılan ürün sayısıdır (1.1, proje hedefi 5).  
* **Formülasyon:** Para gerektirmeyen dolaşım satışla aynı önemde ele alınmış; takas ve ücretsiz verme ayrı ilan türleri ve kayıt altına alınan bir takas teklifi akışı olarak gereksinimlere girmiştir (FR-20, FR-27–29). Etkinin tahmini değerlerle değil, gerçek işlem verisiyle gösterilmesi bir kısıt olarak belirlenmiştir (FR-51, SR-02).  
* **Çözüm tasarımı:** SDG 11 ve SDG 13 doğrultusunda kargo kapsam dışı bırakılmış, teslim kampüste elden yapılacak şekilde tasarlanmış ve ilanlar varsayılan olarak kullanıcının şehriyle sınırlanmıştır (FR-30, FR-34). Fotoğrafların cihazda küçültülmesi gibi kaynak kullanımını azaltan kararlar 2.6'da gereksinim olarak tanımlanmıştır.

### **Olası sosyal, çevresel ve ekonomik etkiler**

Aşağıdaki tablo, projenin beklenen olumlu etkilerini, olası olumsuz etkilerini ve her olumsuz etki için tasarımda alınan önlemi gösterir.

| Boyut | Olumlu etki | Olası olumsuz etki | Alınan önlem |
| :---- | :---- | :---- | :---- |
| Çevresel | Kullanılabilir ürünler atılmaz; yeni ürün üretimi ve kargo ihtiyacı azalır. | Ürünler ucuzladığı için gereksiz alım artabilir (rebound etkisi). Sunucu ve fotoğraf depolama enerji tüketir. | Platformda reklam ve ücretli öne çıkarma yoktur; başarı satış hacmiyle değil, yeniden kullanım sayaçlarıyla ölçülür (SR-02, SR-06). Fotoğraf sayısı ve boyutu sınırlıdır ve fotoğraflar cihazda küçültülür (FR-21, SR-05). |
| Sosyal | Öğrenciler arasında güvene dayalı bir paylaşım topluluğu oluşur; bütçesi kısıtlı öğrenciler ihtiyaç duydukları ürünlere ücretsiz ya da düşük maliyetle ulaşır. | Yüz yüze buluşmalarda güvenlik riski oluşabilir. Alan adı sistemde kayıtlı olmayan üniversitelerin öğrencileri ve İngilizce arayüzü kullanamayanlar dışarıda kalabilir. Kişisel veriler kötüye kullanılabilir. | Yalnızca doğrulanmış öğrenciler işlem yapar, buluşma yeri kampüste belirlenir ve e-posta ile telefon gösterilmez (SR-07, FR-30). Yeni üniversite alan adları veritabanına eklenebilir (V-02); arayüz dili bir varsayım olarak kabul edilmiştir (V-04). Kurallara uymayan hesaplar yönetici tarafından askıya alınır (FR-32). |
| Ekonomik | Öğrencilerin ders kitabı ve yurt eşyası harcaması azalır; platform kullanıcıdan ücret almaz. | Kampüs çevresindeki kırtasiye ve ikinci el satıcılarının gelirini azaltabilir. Platformun gelir modeli olmadığı için uzun vadeli işletimi garanti değildir. | Proje akademik kapsamda ve şehir ölçeğinde çalıştığı için yerel satıcılara etkisi sınırlı kalır. Altyapı ücretsiz araçlarla kurulmuştur ve işletim maliyeti yoktur (K-01, NFR-15). |

# **2\. Yazılım Gereksinim Belirtimi (SRS)**

## **2.1 Paydaşlar ve Sistem Kullanıcıları**

Sistemin iki kullanıcı rolü vardır: öğrenci ve yönetici. Bir öğrenci aynı hesapla alıcı, satıcı, takasçı ve bağışçı olabilir.

| Paydaş | Tür | Sistemle ilişkisi | Beklentisi |
| :---- | :---- | :---- | :---- |
| Öğrenci | Kullanıcı | İlan verir, arar, mesajlaşır, takas teklif eder, puanlar | Güvenli, hızlı ve ücretsiz alışveriş |
| Yönetici (admin) | Kullanıcı | Kullanıcı, ilan ve kategori yönetir | Uygunsuz içeriği hızla kaldırabilmek |
| Üniversite | Dolaylı paydaş | E-posta alan adı ve şehir bilgisi sistemde kayıtlı | Kampüste güvenli ve sürdürülebilir bir ortam |
| Proje ekibi | Geliştirici | Sistemi tasarlar, geliştirir, test eder | Teslim edilebilir ve savunulabilir bir sistem |
| Danışman öğretim üyesi | Değerlendirici | Raporu ve sistemi değerlendirir | Gereksinimlere uygun, tutarlı bir proje |

**Dış sistemler:** E-posta gönderim servisi (doğrulama kodu) ve benzer ilan önerisi servisi.

## **2.2 Fonksiyonel Gereksinimler**

Fonksiyonel gereksinimler sistemin kullanıcıya sunduğu işlevleri tanımlar. Gereksinimler sorumlu ekip üyesine göre gruplanmış ve numaralandırılmıştır: FR-01–19 Şevval, FR-20–49 Pınar, FR-50–59 Ada. Öncelikler Must (zorunlu), Should (önemli) ve Nice (zaman kalırsa) olarak belirlenmiştir.

### **Kimlik, profil, iletişim (Şevval)**

| No | Gereksinim | Öncelik | Kabul kriterleri |
| :---- | :---- | :---- | :---- |
| FR-01 | Kullanıcı e-posta ve şifreyle kayıt olabilmelidir. | Must | • Kayıt formunda ad-soyad, üniversite e-posta adresi, fakülte, bölüm ve en az 8 karakterli şifre alanları zorunludur. • Girilen e-posta adresi sistemde daha önce kayıtlıysa kayıt reddedilir ve İngilizce hata mesajı gösterilir (NFR-16). • Şifre veritabanında düz metin olarak değil, bcrypt ile hash'lenmiş şekilde saklanır (NFR-01). • Form onaylandığında hesap "doğrulanmamış" durumda oluşturulur ve doğrulama kodu ekranına yönlendirilir. |
| FR-02 | Sistem yalnızca desteklenen üniversite alan adlarındaki e-postalarla kayda izin vermelidir. | Must | • Girilen e-posta adresinin alan adı (ör. `@ogr.antalya.edu.tr`), sistemde kayıtlı üniversite alan adlarıyla karşılaştırılır. • Genel e-posta sağlayıcıları (ör. `@gmail.com`) veya listede olmayan alan adları girildiğinde kayıt reddedilir ve geçerli bir üniversite e-postası girilmesi gerektiği İngilizce olarak belirtilir. • Alan adı eşleştiğinde kullanıcının üniversite ve şehir bilgisi ilgili üniversite kaydından otomatik atanır. |
| FR-03 | Sistem kayıt sonrası e-postaya doğrulama kodu göndermeli; kod girilmeden hesap etkinleşmemelidir. | Must | • Kayıt sonrasında kullanıcının üniversite e-posta adresine tek kullanımlık 6 haneli doğrulama kodu gönderilir. • E-posta doğrulaması tamamlanmadan kullanıcı giriş yapamaz, ilan veremez ve mesaj gönderemez. • Doğru kod geçerlilik süresi (10 dakika) içinde girildiğinde hesap "aktif" duruma geçer. • Art arda 5 hatalı denemeden sonra doğrulama geçici olarak kısıtlanır ve yeni kod talep etme seçeneği sunulur (NFR-05). |
| FR-04 | Kullanıcı giriş ve çıkış yapabilmelidir. | Must | • Aktif hesaba sahip kullanıcı doğru e-posta ve şifre ile giriş yaptığında sistem geçerli bir JWT token üretir (NFR-02) ve kullanıcıyı ana sayfaya yönlendirir. • E-posta veya şifre hatalıysa giriş reddedilir ve İngilizce hata mesajı gösterilir; 5 hatalı denemeden sonra kısa süreli bekleme uygulanır (NFR-05). • Askıya alınmış (FR-32) kullanıcıların girişi engellenir. • Kullanıcı çıkış yaptığında cihazdaki JWT oturum bilgisi silinir ve giriş ekranına yönlendirilir. |
| FR-05 | Kullanıcı profilini görüntüleyip düzenleyebilmelidir. | Must | • Profil ekranında kullanıcının adı-soyadı, üniversitesi, fakülte ve bölüm bilgisi ile isteğe bağlı profil fotoğrafı görüntülenir. • Profilde kullanıcının tamamlanan işlemlerinden hesaplanan **satılan**, **takas edilen** ve **ücretsiz verilen** ürün sayıları (FR-51) ile ortalama puanı ve aldığı yorumlar (FR-07) yer alır. • Telefon numarası veya açık adres gibi gereksiz kişisel bilgiler profilde gösterilmez (NFR-06). • Kullanıcı düzenleme ekranından profil fotoğrafını, fakülte ve bölüm bilgisini (sistemde tanımlı listeden) güncelleyebilir; e-posta ve üniversite bilgisi değiştirilemez. |
| FR-06 | Kullanıcı bir ilan üzerinden satıcıyla mesajlaşabilmelidir. | Must | • Kullanıcı aktif bir ilanın detay sayfasındaki mesajlaşma butonuna bastığında ilgili ilan üzerinden satıcıyla yeni bir sohbet başlatır veya mevcut sohbete yönlendirilir. • Boş mesaj gönderilemez; gönderilen her mesaj gönderen bilgisi ve zaman damgasıyla kaydedilir. • Açık olan sohbet ekranı yeni mesajları birkaç saniyede bir sunucudan sorgulayarak (polling) kronolojik sırada listeler. • Kullanıcı kendi oluşturduğu ilana mesaj gönderemez. |
| FR-07 | Tamamlanan işlemden sonra taraflar birbirini puanlayıp yorum yapabilmelidir. | Should | • Yalnızca durumu "satıldı", "takas edildi" veya "verildi" (FR-29) olarak tamamlanmış işlemlerde taraflar birbirini değerlendirebilir. • Değerlendirmede 1 ile 5 yıldız arasında puan seçimi zorunludur; metin yorumu ise isteğe bağlıdır. • Her kullanıcı aynı işlem için karşı tarafa yalnızca bir kez puan ve yorum gönderebilir; verilen puan kullanıcının profil ortalamasına otomatik yansır. |
| FR-08 | Kullanıcı yeni mesaj, teklif ve durum değişikliği için uygulama içi bildirim almalıdır. | Should | • Yeni mesaj geldiğinde, ilana takas teklifi yapıldığında, teklifin durumu değiştiğinde (FR-28) veya yönetici tarafından bir ilan kaldırıldığında (FR-32) uygulama içi bildirim oluşturulur. • Bildirimler ekranında İngilizce bildirim metni, zamanı ve okunma durumu listelenir; okunmamış bildirim sayısı simge üzerinde gösterilir. • Kullanıcı bildirime dokunduğunda bildirim "okundu" olarak işaretlenir ve ilgili mesaj veya ilan/teklif ekranına yönlendirilir. |

### **İlan, takas, yönetim (Pınar)**

| No | Gereksinim | Öncelik | Kabul kriterleri |
| :---- | :---- | :---- | :---- |
| FR-20 | Kullanıcı satış, takas, ücretsiz veya "aranıyor" türünde ilan oluşturabilmelidir. | Must | • Başlık, ilan türü, kategori ve ürün durumu zorunludur. • İlan türü "satış" ise fiyat zorunludur; diğer türlerde fiyat alanı gösterilmez. • Zorunlu bir alan boşsa ilan kaydedilmez ve eksik alan işaretlenir. • Kaydedilen ilan "yayında" durumunda ilan listesinde görünür. |
| FR-21 | Kullanıcı ilana birden fazla fotoğraf ekleyebilmelidir. | Must | • İlana en az 1, en fazla 5 fotoğraf eklenebilir; "aranıyor" ilanlarında fotoğraf isteğe bağlıdır. • Yalnızca JPG ve PNG kabul edilir; her fotoğraf en fazla 5 MB olabilir. • İlk fotoğraf kapak fotoğrafıdır ve listede gösterilir. • Kullanıcı yayınlamadan önce eklediği fotoğrafı silebilir. |
| FR-22 | Kullanıcı kendi ilanını düzenleyip silebilmelidir. | Must | • "Düzenle" ve "Sil" butonları yalnızca ilan sahibine görünür. • Düzenlemede FR-20'deki zorunlu alan kuralları geçerlidir; değişiklik detay sayfasında hemen görünür. • Silmeden önce onay istenir; silinen ilan listede, aramada ve favorilerde görünmez. • Silinen ilana gelmiş bekleyen takas teklifleri otomatik olarak iptal edilir. |
| FR-23 | Kullanıcı ilanları listeleyip ilan detayını görüntüleyebilmelidir. | Must | • Listede yalnızca "yayında" olan ilanlar, en yeniden eskiye sıralanır. • Her kartta kapak fotoğrafı, başlık, ilan türü, fiyat (satış ilanıysa) ve üniversite adı görünür. • Detay sayfasında tüm fotoğraflar, açıklama, kategori, ürün durumu ve ilan sahibinin adı ile puanı (FR-07) görünür. |
| FR-24 | Kullanıcı kategori, fiyat, durum ve işlem türüne göre arama ve filtreleme yapabilmelidir. | Must | • Kullanıcı başlık ve açıklamada anahtar kelimeyle arama yapabilir. • Filtreler birlikte kullanılabilir (ör. Kitap \+ Takas \+ Az kullanılmış). • Fiyat aralığı filtresi yalnızca satış ilanlarına uygulanır. • Sonuç yoksa "Sonuç bulunamadı" mesajı gösterilir; "Filtreleri temizle" ile tüm ilanlara dönülür. |
| FR-25 | Kullanıcı ilana ders ismi ve akademik alan (fakülte \> bölüm, ör. Mühendislik \> Bilgisayar Mühendisliği ya da yalnızca Mühendislik) ekleyebilmeli; ilanlar ders ismi, fakülte ve bölüme göre aranabilmelidir. | Should | • Ders ismi ve akademik alan isteğe bağlıdır. • Fakülte ve bölüm sistemde tanımlı listeden seçilir; bölüm seçmeden yalnızca fakülte seçilebilir. • Ders ismiyle arama yapılabilir; fakülte ve bölüme göre filtrelenebilir. |
| FR-26 | Kullanıcı ilanları favorilere ekleyebilmelidir. | Must | • Kalp ikonuna basınca ilan favorilere eklenir, tekrar basınca çıkarılır. • Kullanıcı kendi ilanını favorilere ekleyemez. • Favoriler profilde ayrı bir listede görünür. • Silinen veya tamamlanan ilan favori listesinden kalkar. |
| FR-27 | Kullanıcı takas ilanına kendi ilanını önererek takas teklifi gönderebilmelidir. | Must | • "Takas teklif et" butonu yalnızca takas ilanlarında görünür, kullanıcının kendi ilanında görünmez. • Kullanıcı kendi yayındaki ilanlarından birini seçer; hiç ilanı yoksa önce ilan oluşturması gerektiği söylenir. • Aynı ilana bekleyen teklifi varken ikinci teklif gönderemez. • Teklif iki tarafın teklif listesinde "beklemede" olarak görünür. |
| FR-28 | İlan sahibi takas teklifini kabul veya reddedebilmeli; teklif sahibi iptal edebilmelidir. | Must | • İlan sahibi gelen teklifleri, önerilen ilanla birlikte görür. • Kabul edilen teklif "kabul edildi" olur; aynı ilana gelmiş diğer bekleyen teklifler otomatik olarak "reddedildi" olur. • Teklif sahibi teklifini yalnızca "beklemede" durumundayken iptal edebilir. • Bir teklif kabul edilince, aynı ilanla verilmiş diğer bekleyen teklifler otomatik olarak iptal edilir. • Her durum değişikliğinde karşı tarafa bildirim gider (FR-08). |
| FR-29 | Kullanıcı ilanı satıldı, takas edildi, verildi veya bulundu olarak tamamlayabilmelidir. | Must | • Yalnızca ilan sahibi, istediği zaman tamamlayabilir. • Durum ilan türüne göre gelir: satış → satıldı, takas → takas edildi, ücretsiz → verildi, aranıyor → bulundu. • Tamamlanan ilan listede ve aramada görünmez; sahibinin profilinde "tamamlandı" olarak kalır ve düzenlenemez. • Kabul edilmiş takas teklifi olan ilan tamamlanınca iki taraftaki ilan da "takas edildi" olur. |
| FR-30 | Kullanıcı ilan oluştururken teslim için buluşma yerini metin olarak yazabilmelidir. | Should | • Alan isteğe bağlıdır, en fazla 100 karakterdir (ör. "Mühendislik fakültesi kantini"). • Yazılan yer ilan detayında görünür. • Taraflar buluşmayı mesajlaşma (FR-06) üzerinden netleştirir. |
| FR-31 | Kaldırıldı (şikayet özelliği danışman görüşmesinde kapsam dışı bırakıldı; numara başka bir gereksinime verilmez). | \- | \- |
| FR-32 | Yönetici kullanıcıları ve ilanları yönetebilmelidir. | Must | • Yönetici ekranlarına yalnızca yönetici rolündeki hesaplar girebilir. • Yönetici kullanıcı listesini görür, bir kullanıcıyı askıya alabilir ve tekrar aktif edebilir. • Askıya alınan kullanıcı giriş yapamaz, ilanları listede görünmez. • Yönetici herhangi bir ilanı sebep seçerek (uygunsuz içerik, yanlış kategori, yasaklı ürün) kaldırabilir; kaldırılan ilan listede görünmez ve sebep, sahibine giden bildirimde yazar. |
| FR-33 | Yönetici kategorileri ekleyip düzenleyebilmelidir. | Must | • Aynı isimde ikinci bir kategori eklenemez. • Eklenen kategori ilan formunda ve filtrelerde hemen görünür. • Kategori adı düzenlenince o kategorideki ilanlar yeni adla görünür. |
| FR-34 | Sistem varsayılan olarak kullanıcının şehrindeki tüm üniversitelerin ilanlarını göstermeli; kullanıcı ilanları şehir ve üniversiteye göre filtreleyebilmelidir. | Must | • Kullanıcı ilk açtığında kendi üniversitesinin şehrindeki tüm üniversitelerin ilanlarını görür. • Kullanıcı başka bir şehir ya da belirli bir üniversite seçerek filtreleyebilir. • Her ilan kartında ilanın üniversitesi görünür. |
| FR-35 | Kullanıcı ilanını "acil" olarak işaretleyebilmeli; kullanıcılar acil ilanları filtreleyebilmelidir. | Should | • Her ilan türü acil işaretlenebilir; kartta türle birlikte rozet görünür (Acil Aranıyor, Acil Satılık, Acil Takas). • Acil ilanlar listede normal ilanların üstünde gösterilir. • Kullanıcı "Sadece acil ilanlar" filtresiyle arama yapabilir. • Kullanıcı acil etiketinin süresini kendisi seçer (1, 3 veya 7 gün); süre dolunca etiket otomatik kalkar, kullanıcı isterse tekrar işaretleyebilir. |

### **Yapay zekâ ve sürdürülebilirlik (Ada)**

| No | Gereksinim | Öncelik | Kabul kriterleri |
| :---- | :---- | :---- | :---- |
| FR-50 | Sistem ilan detayında benzer ilanları önermelidir. | Must | En çok 5 benzer ve yayındaki ilan aynı kategoriye göre önerilir. İlanın kendisi, sahibinin kendi ilanları ve yayında olmayan ilanlar sonuçlardan çıkarılır. Eşleşme yoksa boş sonuç gösterilir; ilan detay sayfası kullanılabilir kalır.  |
| FR-51 | Sistem yeniden kullanılan, takas edilen ve ücretsiz verilen ürün sayılarını tamamlanan işlemlerden hesaplayıp göstermelidir. | Must | Sayaçlar yalnızca tamamlanan satış, takas ve ücretsiz verme işlemlerinden hesaplanır. Üç işlem türü ayrı sayılır; bekleyen veya iptal edilmiş işlemler sayılmaz. Tamamlanan aynı işlem sayaçlara yalnızca bir kez yansır.  |
| FR-52 | Sistem ilan başlığına göre kategori önerebilmelidir. | Must | Başlığa göre kategori önerilir; öğrenci öneriyi kabul edebilir veya değiştirebilir. Başlık boşsa ya da eşleşme bulunamazsa manuel kategori seçimi sunulur. Servis 3 saniyede yanıt vermezse öğrenci manuel seçimle devam eder.  |
| FR-53 | Kullanıcı bir ürünün fotoğrafını çekerek veya galeriden seçerek görsel olarak benzer ilanları arayabilmelidir. | Must | Öğrenci kameradan fotoğraf çeker veya galeriden JPG/PNG görsel seçer. En çok 10 yayındaki benzer ilan sonuçlarda gösterilir. Geçersiz görsel veya eşleşme bulunmaması durumunda uyarı/boş sonuç gösterilir; uygulama çalışmayı sürdürür.  |

## **2.3 Fonksiyonel Olmayan Gereksinimler (Yaren)**

Fonksiyonel olmayan gereksinimler, sistemin işlevlerini hangi kalite ölçütleriyle yerine getireceğini tanımlar. Sayısal hedefler Dönem 2'deki testlerle doğrulanacaktır. Her gereksinim için 2.2'deki tanımlara göre bir öncelik ve test edilebilir bir kabul kriteri belirlenmiştir; bu kriterler 6\. bölümdeki test planına girdi olacaktır.

| No | Kategori | Gereksinim | Öncelik | Kabul kriteri (ölçüm yöntemi) |
| ----- | ----- | ----- | ----- | ----- |
| NFR-01 | Güvenlik | Şifreler bcrypt ile hash'lenerek saklanmalı, hiçbir yerde düz metin tutulmamalıdır. | Must | Veritabanındaki kullanıcı tablosu incelenir. Tüm şifre alanları bcrypt hash'i ($2b$…) olmalı, düz metin şifre bulunmamalıdır. |
| NFR-02 | Güvenlik | Kimlik doğrulama JWT ile yapılmalı; token'ın geçerlilik süresi 24 saat olmalıdır. | Must | Giriş sonrası alınan token çözülerek geçerlilik süresinin 24 saat olduğu kontrol edilir. Süresi dolmuş bir token ile Postman'den istek atıldığında 401 hatası döner. |
| NFR-03 | Güvenlik | Yönetici işlemleri yalnızca admin rolüne sahip kullanıcılar tarafından yapılabilmelidir. | Must | Öğrenci hesabının token'ıyla Postman'den tüm yönetici endpoint'lerine istek atılır. Her biri 403 hatası ile reddedilir ve veride değişiklik olmaz. |
| NFR-04 | Güvenlik | API'ye gelen tüm veriler sunucu tarafında doğrulanmalıdır (boş alan, uzunluk, tür). | Must | Postman ile her endpoint'e boş, çok uzun ve yanlış türde veri gönderilir. API 400 hatası döner ve veritabanına kayıt yapılmaz. |
| NFR-05 | Güvenlik | Giriş ve doğrulama kodu denemeleri sınırlandırılmalıdır (15 dakika içinde 5 hatalı giriş denemesinden sonra hesap 15 dakika kilitlenir; doğrulama kodu için FR-03'teki sınır geçerlidir). | Must | Postman ile art arda 6 hatalı giriş denemesi yapılır. 6\. deneme reddedilir ve kilit süresince doğru şifreyle de giriş yapılamaz. |
| NFR-06 | Gizlilik | Profilde telefon numarası gibi gereksiz kişisel bilgiler gösterilmemeli; kişisel veriler KVKK'ya uygun bir aydınlatma metniyle işlenmelidir. Diğer kullanıcılar yalnızca ad, üniversite, bölüm ve puanı görebilir; e-posta adresi gösterilmez. | Must | Postman ile başka bir kullanıcının profil bilgisi istenir, cevapta e-posta ve telefon bulunmaz. Kayıt ekranında KVKK aydınlatma metninin gösterildiği kontrol edilir. |
| NFR-07 | Performans | 100 ilanlık veriyle ilan listesi yerel ağda 2 saniyeden kısa sürede yüklenmelidir. | Should | Veritabanına 100 örnek ilan eklenir ve Postman'den liste isteği 10 kez atılır. Tüm cevap süreleri 2 saniyenin altında olur. |
| NFR-08 | Performans | İlan başına fotoğraf sayısı ve boyutu sınırlandırılmalıdır (sınırlar için bkz. FR-21). | Must | Bir ilana 6\. fotoğraf ve 5 MB'tan büyük bir dosya yüklenmeye çalışılır. İki istek de reddedilir ve sunucudaki fotoğraf klasörüne dosya kaydedilmez. |
| NFR-09 | Kullanılabilirlik | Yeni bir kullanıcı kayıt sonrası ilk ilanını 3 dakikadan kısa sürede verebilmelidir. | Should | Uygulamayı ilk kez kullanan 5 öğrenciye "ilk ilanını ver" görevi verilir ve süre kronometreyle tutulur. En az 4'ü 3 dakikanın altında tamamlar. |
| NFR-10 | Kullanılabilirlik | Hata mesajları kullanıcının anlayacağı dilde olmalı ve neyin yanlış gittiğini ve kullanıcının ne yapması gerektiğini belirtmelidir. | Should | Use case'lerdeki istisna durumları uygulamada tek tek tetiklenir. Gösterilen her mesajın hem hatayı hem de yapılacak adımı içerdiği kontrol listesiyle doğrulanır. |
| NFR-11 | Güvenilirlik | Öneri servisi çalışmasa bile ilan detay sayfası öneriler olmadan açılabilmelidir. | Must | Python servisi kapatılır ve uygulamada ilan detayı açılır. Sayfa hatasız açılır, sadece benzer ilanlar bölümü görünmez. |
| NFR-12 | Güvenilirlik | API hataları tutarlı bir formatta dönmeli; mobil uygulama hata durumunda çökmemelidir. | Must | Postman ile hatalı istekler atılır, tüm cevapların aynı JSON yapısında olduğu kontrol edilir. Sunucu kapatılıp uygulamada işlem yapılır; uygulama kapanmaz, hata mesajı gösterir. |
| NFR-13 | Taşınabilirlik | Mobil uygulama aynı kod tabanıyla Android ve iOS'ta çalışabilmelidir; test ve demo Android'de yapılır. | Must | Depoda tek bir Flutter projesi olduğu kontrol edilir. Üretilen APK fiziksel bir Android telefona kurulur ve ana akışlar çalıştırılır. |
| NFR-14 | Sürdürülebilirlik (bakım) | Kod GitHub'da tutulmalı; her değişiklik bir Pull Request ve en az bir kişinin onayıyla eklenmelidir. | Should | GitHub'daki PR geçmişi incelenir. Ana dala eklenen her değişikliğin en az bir onayı bulunur. |
| NFR-15 | Maliyet | Sistem yalnızca ücretsiz araç ve servislerle geliştirilip çalıştırılmalıdır. | Must | 7.1'deki her teknoloji ve servisin lisans ve ücret durumu kontrol edilir. Toplam maliyet 0 TL'dir. |
| NFR-16 | Kullanılabilirlik | Uygulamanın tüm arayüz metinleri, hata mesajları ve bildirimleri İngilizce olmalıdır. | Must | Tüm ekranlar ve hata durumları kontrol listesiyle gezilir. Türkçe metin bulunmaz. |

## **2.4 Sistem Kısıtları, Varsayımlar ve Bağımlılıklar (Yaren)**

Bu bölüm, projenin hangi sınırlar içinde geliştirileceğini, doğru kabul edilen durumları ve sistemin çalışmak için ihtiyaç duyduğu dış parçaları tanımlar. Maddeler numaralandırılmıştır; "İlgili" sütunu her maddenin raporun hangi bölümüyle bağlantılı olduğunu gösterir.

### **Kısıtlar**

Projeyi sınırlayan ve ekibin değiştiremediği koşullar:

| No | Kısıt | İlgili |
| :---- | :---- | :---- |
| K-01 | Proje bütçesi 0 TL'dir; tüm araç ve servisler ücretsiz olmalıdır. | NFR-15, 7.1 |
| K-02 | Proje iki akademik dönemde tamamlanır: Dönem 1 analiz ve tasarım, Dönem 2 geliştirme ve test içindir. | 1.2 |
| K-03 | Ekip 4 kişiden oluşur ve her üye bir katmandan sorumludur. | 7.2 |
| K-04 | Ücretli sunucu kullanılmaz; sunucu bir ekip üyesinin dizüstü bilgisayarında çalışır. Test ve demo yalnızca Android cihazda yapılır. | NFR-13, 7.1 |
| K-05 | Üniversite bilgi sistemlerine erişim yoktur; öğrenci doğrulaması yalnızca e-posta alan adıyla yapılabilir. | FR-02, 1.2 |

### **Varsayımlar**

Doğru olduğu kabul edilen ve tasarımın dayandığı durumlar:

| No | Varsayım | İlgili |
| :---- | :---- | :---- |
| V-01 | Her öğrencinin aktif bir üniversite e-posta adresi vardır ve bu adrese gelen e-postalara erişebilir. | FR-01, FR-03 |
| V-02 | Desteklenen üniversitelerin e-posta alan adları ve şehirleri geliştirme ekibi tarafından veritabanına önceden eklenir. | FR-02, FR-34 |
| V-03 | Teslim ve ödeme kampüste yüz yüze yapılır; taraflar buluşma yerini kendi aralarında belirler. | FR-30, 1.2 |
| V-04 | Kullanıcılar İngilizce arayüzü kullanabilecek düzeyde İngilizce bilir. | NFR-16 |
| V-05 | Test ve demo sırasında telefon ile sunucu aynı yerel ağdadır. | NFR-07, 7.1 |

### **Bağımlılıklar**

Sistemin çalışmak için ihtiyaç duyduğu dış parçalar (bağlantı ayrıntıları için bkz. 2.5):

| No | Bağımlılık | Çalışmazsa ne olur? | İlgili |
| :---- | :---- | :---- | :---- |
| B-01 | SMTP e-posta servisi (Nodemailer ile) | Doğrulama kodu gönderilemez, yeni kayıtlar tamamlanamaz. Mevcut kullanıcılar etkilenmez. | FR-03 |
| B-02 | Python yapay zekâ servisi (FastAPI) | Benzer ilan, kategori önerisi ve fotoğrafla arama çalışmaz. Temel işlevler etkilenmez. | FR-50, FR-52, FR-53, NFR-11 |
| B-03 | Önceden eğitilmiş CNN modeli (ör. ResNet) ve scikit-learn kütüphanesi | Yapay zekâ servisi öneri üretemez. | FR-50, FR-53 |
| B-04 | PostgreSQL veritabanı ve sunucudaki fotoğraf klasörü | Sistem veri okuyamaz ve yazamaz; uygulama kullanılamaz. | 7.1 |
| B-05 | Flutter SDK, Node.js ve GitHub | Geliştirme ve kod birleştirme yapılamaz. | NFR-13, NFR-14 |

## **2.5 Dış Arayüz ve Entegrasyon Gereksinimleri (Yaren)**

Bu bölüm, sistemin kullanıcıyla ve dış servislerle nasıl haberleştiğini tanımlar. Mobil uygulama yalnızca REST API ile konuşur; veritabanına, e-posta servisine ve yapay zekâ servisine yalnızca API erişir. Ayrıntılı uç nokta listesi 4\. bölümdeki API tanımlarında verilecektir.

| No | Tür | Gereksinim | İlgili |
| :---- | :---- | :---- | :---- |
| DA-01 | Kullanıcı arayüzü | Kullanıcılar sisteme Flutter ile geliştirilen mobil uygulamadan erişir. Uygulama Android ve iOS için tek kod tabanından üretilir; tüm arayüz metinleri İngilizcedir. Ekran tasarımları 5\. bölümde verilecektir. | NFR-13, NFR-16, 5 |
| DA-02 | Kullanıcı arayüzü | Yönetici işlemleri aynı mobil uygulamada, yalnızca admin rolündeki kullanıcılara görünen ekranlardan yapılır; ayrı bir web paneli yoktur. | FR-32, FR-33, NFR-03 |
| DA-03 | Yazılım arayüzü | E-posta servisi: API, Nodemailer ile bir SMTP sunucusuna bağlanır ve kayıt sırasında 6 haneli doğrulama kodunu gönderir. Gönderim başarısız olursa kullanıcıya hata gösterilir ve kodu yeniden isteyebilir. | FR-03, B-01 |
| DA-04 | Yazılım arayüzü | Yapay zekâ servisi: API, Python (FastAPI) servisine JSON ile HTTP isteği gönderir. Benzer ilan önerisinde ilan kimliği, kategori önerisinde ilan başlığı, fotoğrafla aramada fotoğraf gönderilir; servis ilan kimlikleri ya da kategori adı döndürür. | FR-50, FR-52, FR-53, B-02 |
| DA-05 | Yazılım arayüzü | Veri saklama: API, PostgreSQL veritabanına TypeORM ile bağlanır. İlan fotoğrafları sunucudaki fotoğraf klasöründe saklanır; veritabanında yalnızca dosya yolu tutulur. | FR-21, B-04, 7.1 |
| DA-06 | İletişim | Mobil uygulama ile API arasındaki tüm istek ve cevaplar JSON formatındadır; fotoğraflar multipart/form-data ile yüklenir. | FR-21, NFR-12 |
| DA-07 | İletişim | Kimlik doğrulama gerektiren isteklerde JWT, "Authorization: Bearer" başlığında gönderilir. İletişim HTTPS ile yapılır; yalnızca yerel ağdaki test ve demo ortamında HTTP kullanılabilir. | NFR-02, V-05 |
| DA-08 | İletişim | Mesajlar ve bildirimler için uygulama birkaç saniyede bir API'yi sorgular (polling); WebSocket ile anlık mesajlaşma zaman kalırsa eklenir. | FR-06, FR-08, 1.2 |
| DA-09 | Entegrasyon | Yapay zekâ servisi 3 saniye içinde cevap vermezse veya çalışmıyorsa API öneri listesini boş döndürür ve isteğe devam eder; kullanıcı kategoriyi elle seçer. | NFR-11, FR-52 |

## **2.6 Sürdürülebilirlik Gereksinimleri ve Kısıtları (UN SDG)**

Bu bölüm, 1.5'te seçilen SDG'lerden türetilen mühendislik gereksinimlerini ve kısıtlarını tanımlar. SR-05 dışındaki maddeler 2.2–2.4'teki gereksinimlerin SDG açısından gruplanmasıdır ve yeni bir işlev eklemez; SR-05 bu analiz sonucunda eklenen yeni bir gereksinimdir. Öncelikler 2.2'deki tanımlara göre verilmiştir; kabul kriterleri 6\. bölümdeki test planına ve RTM'ye girdi olacaktır.

| No | Gereksinim / kısıt | SDG | Öncelik | Kabul kriteri | İlgili |
| :---- | :---- | :---- | :---- | :---- | :---- |
| SR-01 | Sistem satışın yanında takas, ücretsiz verme ve "aranıyor" ilan türlerini aynı ilan yapısıyla desteklemeli; para gerektirmeyen dolaşım satışla aynı görünürlükte sunulmalıdır. | 12.5 | Must | Dört ilan türü de ilan formunda seçilebilir, listede aynı kart yapısıyla görünür ve tür filtresiyle ayrı ayrı listelenebilir. | FR-20, FR-24, FR-27–29 |
| SR-02 | Sürdürülebilirlik etkisi yalnızca tamamlanan işlem verisinden hesaplanmalı; tahmini CO₂ veya atık miktarı gösterilmemelidir. | 12.5, 12.8 | Must | Test verisinde 3 satış ve 1 ücretsiz verme tamamlanır, 1 takas teklifi iptal edilir. Sayaçlar yalnızca tamamlanan 4 işlemi yansıtır; arayüzde tahmini çevresel değer bulunmaz. | FR-51, 1.1 (hedef 5\) |
| SR-03 | Sürdürülebilirlik sayaçları kullanıcı profilinde ve uygulama genelinde görünür olmalıdır. | 12.8 | Should | Profilde kullanıcının sayaçları görünür (FR-05); /stats/sustainability yanıtındaki platform toplamları uygulamada bir ekranda gösterilir. | FR-05, FR-51, 4.6 |
| SR-04 | Teslim kampüste elden yapılmalı, sistemde kargo seçeneği bulunmamalı ve varsayılan ilan listesi kullanıcının şehriyle sınırlanmalıdır. | 11.6, 13.3 | Must | Uygulamada kargo seçeneği yoktur. İlk açılışta listelenen ilanların tümü kullanıcının şehrindeki üniversitelere aittir. | FR-30, FR-34, 1.2 |
| SR-05 | Fotoğraflar sunucuya gönderilmeden önce cihazda küçültülmeli ve sıkıştırılmalıdır (uzun kenar en fazla 1280 piksel). | 12, 13 (dolaylı) | Should | 5 MB'lık bir JPG fotoğraf yüklendiğinde sunucuya kaydedilen dosyanın uzun kenarı 1280 pikseli, boyutu 1 MB'ı geçmez. | FR-21, NFR-08, MK-04 |
| SR-06 | Platform ücretsiz kalmalı; komisyon, ilan ücreti veya öne çıkarma ücreti alınmamalıdır. | 11 | Must | İlan verme, takas, mesajlaşma ve ilan tamamlama akışlarının hiçbir adımında ödeme istenmez. | NFR-15, K-01 |
| SR-07 | Yalnızca doğrulanmış öğrenciler işlem yapabilmeli ve kişisel iletişim bilgileri diğer kullanıcılara gösterilmemelidir. | 11 | Must | FR-03 ve NFR-06'nın kabul kriterleri sağlanır: doğrulanmamış hesap ilan veremez ve mesaj gönderemez; başka kullanıcının profilinde e-posta ve telefon bulunmaz. | FR-02, FR-03, NFR-06 |

# **3\. Sistem Analizi ve Use Case Modelleme**

## **3.1 Genel Use Case Diyagramı (Şevval)**

*![use-case-diagram](gorseller/use-case-diagram.png)*

***Şekil 3.1: RECAMPUS Genel Use Case Diyagramı.** Bu diyagram, RECAMPUS sistem sınırları içerisindeki temel işlevleri ve bu işlevlerin birincil kullanıcılar (Öğrenci, Yönetici) ile dış sistemler (E-posta Servisi, Yapay Zekâ Servisi) arasındaki etkileşimlerini göstermektedir. Zorunlu alt adımlar `<<include>>`, isteğe bağlı veya duruma göre tetiklenen genişletmeler ise `<<extend>>` ilişkileriyle modellenmiştir.* 

## **3.2 Use Case Açıklamaları**

## **Kimlik, profil, iletişim (Şevval)**

### **UC-01: Kayıt ve Üniversite E-posta Doğrulama**

| Alan | İçerik |
| :---- | :---- |
| **Aktör** | Öğrenci (İkincil aktör: E-posta Servisi) |
| **İlgili gereksinim** | FR-01, FR-02, FR-03 |
| **Ön koşul** | Kullanıcının sistemde aktif bir hesabı yoktur ve desteklenen bir üniversiteye ait geçerli bir e-posta adresine sahiptir. |
| **Tetikleyici** | Öğrenci uygulama giriş ekranında kayıt olma butonuna basar. |
| **Ana akış** | 1\. Sistem kayıt formunu (ad-soyad, üniversite e-posta adresi, fakülte, bölüm, şifre) gösterir. 2\. Öğrenci zorunlu alanları doldurur ve kayıt formunu onaylar. 3\. Sistem e-posta alan adının desteklenen üniversite listesinde olduğunu ve e-postanın daha önce kayıt edilmediğini doğrular. 4\. Sistem şifreyi bcrypt ile hash'leyerek kullanıcı kaydını "doğrulanmamış" durumda oluşturur ve e-posta adresine 6 haneli doğrulama kodu gönderir. 5\. Sistem doğrulama kodu giriş ekranını gösterir. 6\. Öğrenci e-postasına gelen 6 haneli doğrulama kodunu girer ve onay butonuna basar. 7\. Sistem kodun doğruluğunu ve 10 dakikalık geçerlilik süresini onaylar, hesabı "aktif" duruma getirir ve JWT oturum anahtarı oluşturur. 8\. Sistem öğrenciyi ana sayfaya yönlendirir. |
| **Alternatif akış** | **6a.** Doğrulama kodu e-postaya ulaşmazsa veya 10 dakikalık süresi dolarsa öğrenci yeni kod talep etme butonuna basar; sistem yeni bir 6 haneli kod üretip e-posta adresine gönderir. |
| **İstisnalar** | **3a.** Zorunlu alanlardan biri boşsa veya şifre en az 8 karakter kuralını sağlamıyorsa sistem eksik/hatalı alanı işaretleyerek İngilizce uyarı gösterir. **3b.** Girilen e-posta desteklenen üniversite alan adlarından birine ait değilse sistem kaydı reddeder ve geçerli bir üniversite e-postası girilmesi gerektiğini belirten İngilizce hata mesajı verir. **3c.** E-posta adresi sistemde zaten kayıtlıysa sistem İngilizce hata mesajı gösterir ve giriş ekranına yönlendirme sunar. **7a.** Öğrenci yanlış doğrulama kodu girerse sistem İngilizce hata mesajı gösterir; 5 hatalı denemede doğrulama işlemini geçici olarak kısıtlar. |
| **Son koşul** | Öğrencinin hesabı üniversite e-postasıyla doğrulanmış ve "aktif" durumda veritabanına kaydedilmiş, oturumu açılmış şekilde ana sayfaya erişim sağlanmıştır. |

### 

### **UC-06: Satıcıyla Mesajlaşma**

| Alan | İçerik |
| :---- | :---- |
| **Aktör** | Öğrenci (Alıcı/Teklif Sahibi ve Satıcı/İlan Sahibi) |
| **İlgili gereksinim** | FR-06, FR-08 |
| **Ön koşul** | Öğrenci giriş yapmış ve üniversite e-postasını doğrulamıştır; ilgili ilan "yayında" durumundadır ve öğrenci ilanın sahibi değildir. |
| **Tetikleyici** | Öğrenci ilan detay sayfasında mesajlaşma butonuna basar. |
| **Ana akış** | 1\. Sistem ilgili ilan ve iki kullanıcı arasında daha önce başlatılmış bir sohbet olup olmadığını kontrol eder. 2\. Sistem ilana bağlı mesajlaşma ekranını ve varsa önceki mesaj geçmişini kronolojik sırada gösterir. 3\. Öğrenci mesaj alanına iletisini yazar ve gönder butonuna basar. 4\. Sistem mesaj içeriğinin boş olmadığını doğrular ve mesajı gönderen bilgisi ile zaman damgasıyla veritabanına kaydeder. 5\. Sistem satıcı için uygulama içi yeni mesaj bildirimi oluşturur ve gönderilen mesajı sohbet ekranında listeler. 6\. Sohbet ekranı açık olduğu sürece uygulama birkaç saniyede bir sunucuyu sorgulayarak (polling) karşı taraftan gelen yeni mesajları ekranda günceller. |
| **Alternatif akış** | **1a.** Öğrenci daha önce başlattığı bir sohbete mesajlar sekmesinden dokunarak girerse doğrudan 2\. adımdan devam edilir. **6a.** Karşı taraf sohbet ekranında değilse gelen mesajı uygulama içi bildirime (FR-08) veya mesajlar sekmesine dokunduğunda görüntüler. |
| **İstisnalar** | **4a.** Öğrenci boş veya yalnızca boşluk karakterlerinden oluşan bir mesaj göndermeye çalışırsa mesaj gönderilmez ve kaydedilmez. **4b.** İlan yayından kaldırılmış veya silinmişse sistem yeni mesaj gönderimini engeller ve İngilizce bilgilendirme uyarısı gösterir. **4c.** Ağ veya sunucu bağlantısı kesilirse sistem İngilizce hata mesajı verir ve yazılan metni korur. |
| **Son koşul** | Mesaj ilgili sohbet kaydı altında veritabanına kaydedilmiş, karşı taraf için bildirim oluşturulmuş ve mesaj geçmişinde görüntülenebilir hâle gelmiştir. |

### **İlan, takas, yönetim (Pınar)**

#### **UC-20: İlan Oluştur (Create Listing)**

| Alan | İçerik |
| :---- | :---- |
| Aktör | Öğrenci (birincil), Yapay zekâ servisi (ikincil) |
| İlgili gereksinim | FR-20, FR-21, FR-25, FR-30, FR-35, FR-52 |
| Ön koşul | Öğrenci giriş yapmış, e-postası doğrulanmış ve hesabı askıda değil. |
| Tetikleyici | Öğrenci "İlan Ver" butonuna basar. |
| Ana akış | 1\. Sistem ilan formunu gösterir. 2\. Öğrenci ilan türünü seçer. 3\. Öğrenci başlık ve açıklama girer. 4\. Sistem başlığa göre kategori önerir (FR-52); öğrenci öneriyi kabul eder ya da değiştirir. 5\. Öğrenci ürün durumunu ve (satış ilanıysa) fiyatı girer. 6\. Öğrenci 1-5 fotoğraf ekler. 7\. Öğrenci "Yayınla"ya basar. 8\. Sistem alanları kontrol eder ve ilanı "yayında" olarak kaydeder. 9\. Sistem ilan detay sayfasını gösterir. |
| Alternatif akış | 2a. Takas, ücretsiz veya aranıyor seçilirse fiyat alanı gizlenir. 2b. "Aranıyor" seçilirse fotoğraf isteğe bağlıdır; 6\. adım atlanabilir. 4a. Yapay zekâ servisi çalışmıyorsa öneri gösterilmez; öğrenci kategoriyi listeden seçer (NFR-11). 5a. Öğrenci ders ismi ve fakülte/bölüm ekler. 5b. Öğrenci buluşma yerini yazar. 5c. Öğrenci ilanı acil işaretler ve süresini (1, 3 veya 7 gün) seçer. |
| İstisnalar | 6a. Dosya JPG/PNG değilse ya da 5 MB'tan büyükse yüklenmez ve sebebi gösterilir. 6b. Altıncı fotoğraf eklenmeye çalışılırsa eklenmez. 8a. Zorunlu alan eksikse hata mesajı gösterilir, form korunur. 8b. Bağlantı hatasında ilan kaydedilmez, form korunur. |
| Son koşul | İlan "yayında" durumunda kaydedilmiş ve listede görünüyor; acil işaretlendiyse rozetiyle görünüyor. |

#### **UC-27: Takas Teklifi Gönder (Send Exchange Offer)**

| Alan | İçerik |
| :---- | :---- |
| Aktör | Öğrenci (teklif veren); ilan sahibi bildirimi alır. |
| İlgili gereksinim | FR-27, FR-08 |
| Ön koşul | Öğrenci giriş yapmış. İlan "takas" türünde, yayında ve başka bir kullanıcıya ait. |
| Tetikleyici | Öğrenci ilan detayında "Takas teklif et" butonuna basar. |
| Ana akış | 1\. Sistem öğrencinin yayındaki ilanlarını listeler. 2\. Öğrenci önermek istediği ilanı seçer. 3\. Öğrenci "Gönder"e basar. 4\. Sistem bu ilana bekleyen teklifi olmadığını ve ilanın hâlâ yayında olduğunu kontrol eder. 5\. Sistem teklifi "beklemede" olarak kaydeder. 6\. Sistem ilan sahibine bildirim gönderir. 7\. Teklif iki tarafın teklif listesinde görünür. |
| Alternatif akış | 2a. Öğrenci vazgeçip pencereyi kapatırsa teklif oluşmaz. 2b. Öğrenci, başka tekliflerde de önerdiği bir ilanı seçebilir; tekliflerden biri kabul edilince aynı ilanla verilmiş diğer bekleyen teklifler otomatik olarak iptal edilir. |
| İstisnalar | 1a. Öğrencinin yayında ilanı yoksa "Önce bir ilan oluşturun" mesajı ve "İlan Ver" bağlantısı gösterilir. 4a. Bu ilana bekleyen teklifi varsa gönderim reddedilir. 4b. İlan bu arada silindiyse ya da tamamlandıysa teklif gönderilemez. |
| Son koşul | Teklif "beklemede" durumunda ve ilan sahibi bildirim almış. Akış UC-28 (Respond to Exchange Offer) ile devam eder. |

#### **UC-32: Kullanıcıları ve İlanları Yönet (Manage Users & Listings)**

| Alan | İçerik |
| :---- | :---- |
| Aktör | Yönetici |
| İlgili gereksinim | FR-32, NFR-03 |
| Ön koşul | Yönetici, yönetici rolüne sahip bir hesapla giriş yapmış. |
| Tetikleyici | Yönetici admin panelini açar. |
| Ana akış | 1\. Sistem paneli gösterir (Kullanıcılar, İlanlar, Kategoriler). 2\. Yönetici "Kullanıcılar"ı seçer; sistem listeyi ad, e-posta, üniversite ve durum bilgisiyle gösterir. 3\. Yönetici bir kullanıcıyı arar ve seçer. 4\. Yönetici "Askıya al"a basar. 5\. Sistem onay ister. 6\. Yönetici onaylar. 7\. Sistem kullanıcıyı "askıda" yapar ve ilanlarını listeden gizler. 8\. Kullanıcı listede "askıda" olarak görünür. |
| Alternatif akış | 4a. Kullanıcı zaten askıdaysa yönetici "Aktif et"e basar; kullanıcının ilanları tekrar görünür. 2a. Yönetici "İlanlar"ı seçer, bir ilanı bulur ve "Kaldır"a basar. Sistem kaldırma sebebini sorar (uygunsuz içerik, yanlış kategori, yasaklı ürün). Yönetici sebebi seçip onaylar; sistem ilanı gizler ve sebebi içeren bir bildirimi ilan sahibine gönderir. |
| İstisnalar | 1a. Yönetici olmayan bir hesap panele girmeye çalışırsa erişim reddedilir. 4b. Yönetici kendi hesabını askıya alamaz. 6a. Yönetici onayı iptal ederse hiçbir değişiklik yapılmaz. |
| Son koşul | Kullanıcının ya da ilanın durumu güncellenmiş ve değişiklik hemen geçerli. |

### **Yapay zekâ (Ada)**

*UC-50: Benzer İlanları Görüntüle*

| *Alan* | *İçerik* |
| :---- | :---- |
| *Aktör* | *Öğrenci (birincil); RECAMPUS öneri servisi (ikincil).* |
| *İlgili gereksinim* | *FR-50* |
| *Ön koşul* | *Öğrenci giriş yapmıştır; görüntülenen ilan yayındadır.* |
| *Tetikleyici* | *Öğrenci ilan detayını açar.* |
| *Ana akış* | *1\. Sistem ilan bilgilerini ve kategori bilgisini alır. 2\. Öneri servisine ilan kimliğini gönderir. 3\. Servis aynı kategori ve metin benzerliğine göre aday ilanları sıralar. 4\. En çok 5 uygun, yayındaki ilan “Benzer ilanlar” bölümünde gösterilir. 5\. Öğrenci seçtiği ilanın detayını açar.* |
| *Alternatif akış* | *3a. Benzer ilan bulunamazsa boş sonuç gösterilir. 4a. Öğrenci öneri açmadan ilan detayında kalabilir.* |
| *İstisnalar* | *2a. Servis 3 saniyede yanıt vermez veya erişilemezse öneriler gösterilmeden ilan detayı açılır (NFR-11). 3b. Yayında olmayan, aynı ilan veya kullanıcının kendi ilanı sonuçlardan çıkarılır.* |
| *Son koşul* | *Benzer ilanlar listelenmiştir veya önerisiz durumda ilan detay sayfası kullanılabilir kalmıştır.* |

***UC-53: Fotoğrafla Ürün Ara***

| *Alan* | *İçerik* |
| :---- | :---- |
| *Aktör* | *Öğrenci (birincil); RECAMPUS API ve görsel arama servisi (ikincil).* |
| *İlgili gereksinim* | *FR-53, NFR-11* |
| *Ön koşul* | *Öğrenci giriş yapmıştır; cihaz kamerasına izin verilmiştir veya galeride uygun bir görsel vardır.* |
| *Tetikleyici* | *Öğrenci arama ekranında fotoğrafla arama seçeneğine dokunur.* |
| *Ana akış* | *1\. Sistem kamerayla çekim veya galeriden seçim seçeneklerini gösterir. 2\. Öğrenci ürün görseli seçer. 3\. Sistem dosya türünü ve boyutunu doğrular. 4\. Görsel API üzerinden arama servisine gönderilir. 5\. Servis önceden hesaplanmış görsel özellikleriyle benzer ilanları karşılaştırır. 6\. En çok 10 yayındaki benzer ilan gösterilir. 7\. Öğrenci bir sonucu açar.* |
| *Alternatif akış* | *1a. Öğrenci kamera yerine galeriden görsel seçer. 6a. Eşleşme yoksa yeni arama veya metinle arama seçeneği sunulur.* |
| *İstisnalar* | *2a. Seçim iptal edilirse arama başlamaz. 3a. Desteklenmeyen dosya veya boyutta açıklayıcı hata gösterilir. 4a. Servis 3 saniyede yanıt vermezse hata/yeniden deneme seçeneği gösterilir; diğer işlevler çalışır.* |
| *Son koşul* | *Benzer ilan sonuçları gösterilmiştir, eşleşme bulunmadığı belirtilmiştir veya arama güvenli biçimde sonlandırılmıştır.* |

## **3.3 Activity Diyagramları (Pınar, Şevval)**

![kayit-activity](gorseller/kayit-activity.png)

***Şekil 3.2: Kayıt ve Üniversite E-posta Doğrulama Aktivite Diyagramı***  
Bu diyagram, öğrencinin kayıt formunu doldurmasından üniversite e-posta alan adı doğrulamasına, tek kullanımlık doğrulama kodunun onaylanmasına ve hesabın aktif edilmesine kadar geçen iş akışını Öğrenci ve Sistem kulvarları (swimlanes) arasında göstermektedir.   
![create-listing-activity](gorseller/create-listing-activity.png)

***Şekil 3.3: Create Listing (UC-20) activity diyagramı***  
Diyagram, öğrencinin ilan oluşturma akışını öğrenci, sistem ve yapay zekâ servisi kulvarlarında gösterir. Sistem başlığa göre kategori önerir. Servis yanıt vermezse öğrenci kategoriyi listeden seçer (NFR-11). Zorunlu alanlar eksikse ilan kaydedilmez ve öğrenci formu düzelterek tekrar yayınlar.

![exchange-offer-activity](gorseller/exchange-offer-activity.png)

***Şekil 3.4: Exchange Offer (UC-27, UC-28) activity diyagramı***  
Diyagram, takas teklifinin gönderilmesinden ilanların "takas edildi" olarak tamamlanmasına kadar olan akışı teklif veren, sistem ve ilan sahibi kulvarlarında gösterir. Sistem, teklif verenin yayında ilanı olmadığında ya da aynı ilana bekleyen bir teklifi olduğunda teklifi reddeder. İlan sahibi teklifi kabul ettiğinde, ilgili diğer bekleyen teklifler otomatik olarak iptal edilir.

# **4\. Yazılım Tasarım Dokümanı (SDD)**

## **4.1 Sistem Mimarisi ve Mimari Kararlar (Yaren)**

RECAMPUS, istemci–sunucu yapısında üç katmandan oluşur: Flutter mobil uygulama, NestJS REST API ve PostgreSQL veritabanı. Yapay zekâ özellikleri ayrı bir Python servisinde çalışır. Şekil 4.1 bu parçaları ve aralarındaki bağlantıları gösterir; diyagram etiketleri İngilizcedir.

![system-architecture](gorseller/system-architecture.png)

***Şekil 4.1: RECAMPUS System Architecture (ilk taslak)***  
Diyagram, mobil uygulamanın sunucudaki REST API ile ve API'nin veritabanı, fotoğraf klasörü, yapay zekâ servisi ve e-posta servisiyle nasıl haberleştiğini gösterir. Telefon veritabanına ya da diğer servislere doğrudan bağlanmaz; her istek REST API'den geçer ve kimlik doğrulama JWT ile yapılır. Düz oklar zorunlu bağlantıları, kesikli ok ise isteğe bağlı yapay zekâ bağlantısını gösterir; bu servis çalışmasa da temel işlevler sürer (NFR-11). Sunucu tarafındaki parçalar demo sırasında bir ekip üyesinin dizüstü bilgisayarında çalışır (K-04).

### **Mimari kararlar**

Aşağıdaki kararlar Şekil 4.1'deki yapıyı belirler; gerekçeler 7.1'deki teknoloji seçimlerine ve 2\. bölümdeki gereksinimlere dayanır:

| No | Karar | Gerekçe | İlgili |
| :---- | :---- | :---- | :---- |
| MK-01 | Katmanlı istemci–sunucu yapısı: mobil uygulama veritabanına doğrudan bağlanmaz, tüm istekler REST API'den geçer. | Yetki kontrolü ve girdi doğrulaması tek bir yerde, sunucuda yapılır; veritabanı bilgileri telefonda bulunmaz. | NFR-03, NFR-04, DA-06 |
| MK-02 | Yapay zekâ özellikleri ana API'den ayrı bir Python (FastAPI) servisinde çalışır. | TF-IDF, cosine similarity ve önceden eğitilmiş CNN modelleri için gereken kütüphaneler Python'da hazırdır; servis çalışmazsa temel işlevler etkilenmez. | 7.1, NFR-11, DA-09 |
| MK-03 | Kimlik doğrulama oturum (session) yerine JWT ile yapılır. | Durumsuz (stateless) ve mobil istemciye uygundur; sunucu oturum bilgisi tutmaz. | 7.1, NFR-02, DA-07 |
| MK-04 | Fotoğraflar sunucudaki uploads klasöründe saklanır; veritabanında yalnızca dosya yolu tutulur. | Maliyetsizdir; bulut depolama servisleri 0 TL bütçeyi aşar. | 7.1, K-01, DA-05 |
| MK-05 | Tüm sunucu parçaları tek bir dizüstü bilgisayarda çalışır; telefon aynı yerel ağdan bağlanır. | Bulut barındırma ücreti yoktur ve demo için yeterlidir. | 7.1, K-04, V-05 |
| MK-06 | Yeni mesajlar anlık bağlantı yerine birkaç saniyede bir sorgulanır (polling). | Kurulumu daha basittir; WebSocket ile anlık mesajlaşma zaman kalırsa eklenir. | 1.2, FR-06, DA-08 |

## **4.2 Modüller ve Sorumlulukları (Yaren)**

Sistem dört ana bileşenden oluşur: Flutter mobil uygulama, NestJS REST API, PostgreSQL veritabanı ve Python yapay zekâ servisi (Şekil 4.1). Bu bölüm, iş kurallarının bulunduğu NestJS API'nin modüllerini tanımlar. Her modül kendi controller'ı (endpoint'ler) ve service'iyle (iş kuralları) gelecek dönem doğrudan bir klasöre karşılık gelir. API, Python servisine yalnızca AI modülü üzerinden bağlanır (MK-01, MK-02).

| Module | Responsibility | Main entities (ER) | Related FRs |
| :---- | :---- | :---- | :---- |
| Auth | Kayıt, üniversite alan adı kontrolü, e-posta doğrulama kodu, giriş, JWT üretimi, giriş deneme sınırı | User, University | FR-01–04 |
| Users | Profil görüntüleme ve düzenleme, kullanıcının kendi ilanları, puan ve yorum | User, Review | FR-05, FR-07 |
| Listings | İlan oluşturma, düzenleme, silme, listeleme, arama ve filtre, ders/fakülte etiketi, kategori listesi, favori, ilanı tamamlama, buluşma yeri, şehir/üniversite filtresi, acil işareti | Listing, ListingImage, Category, Favorite | FR-20–26, FR-29, FR-30, FR-34, FR-35 |
| Exchange | Takas teklifi gönderme, kabul, ret, iptal | ExchangeOffer | FR-27, FR-28 |
| Messaging | İlan üzerinden sohbet ve mesajlar (polling) | Conversation, Message | FR-06 |
| Notifications | Uygulama içi bildirimler, okundu işareti | Notification | FR-08 |
| Admin | Kullanıcı askıya alma, ilan kaldırma, kategori yönetimi | User, Listing, Category | FR-32, FR-33 |
| Sustainability | Tamamlanan işlemlerden yeniden kullanım sayaçlarını hesaplama (SDG 12 göstergeleri, bkz. 1.5 ve SR-02) | Listing | FR-51 |
| AI | Python servisine istek iletme, 3 saniye zaman aşımı, servis çalışmazsa boş sonuç | — | FR-50, FR-52, FR-53 |

## **4.3 Class ve Sequence Diyagramları (Yaren, Pınar, Şevval, Ada)**

Bu bölümde sistemin ana sınıfları ve önemli iş akışlarında bileşenler arasındaki mesajlaşma gösterilmiştir. Sequence diyagramlarındaki katılımcılar Şekil 4.1'deki mimariyle aynı adlandırılmıştır: Student, Mobile App, API (NestJS), Database, AI Service ve gerektiğinde Email Service. Düz oklar istekleri, kesik oklar yanıtları, alt çerçeveleri ise koşula bağlı alternatif akışları gösterir.

### **Class diyagramı (Yaren)**

![class-diagram](gorseller/class-diagram.png)  
***Şekil 4.2: RECAMPUS backend class diyagramı***  
Şekil 4.2, NestJS API'deki varlık sınıflarını, alanlarını, metotlarını ve aralarındaki ilişkileri gösterir. Sınıflar 4.4'teki ER diyagramının tablolarına karşılık gelir; yabancı anahtarlar burada çokluk bilgisi taşıyan ilişki çizgileriyle gösterilmiştir. Metotlar gereksinimlerdeki iş kurallarını karşılar; örneğin ExchangeOffer'ın accept() ve reject() metotları takas teklifine yanıt vermeyi (FR-28) sağlar.

### **Sequence diyagramları**

![create-listing-sequence](../diyagramlar/create-listing-sequence.png)  
***Şekil 4.3: Create Listing (UC-20) sequence diyagramı***  
Diyagram, öğrencinin ilan oluşturma isteğinin mobil uygulama, API, yapay zekâ servisi ve veritabanı arasında hangi sırayla işlendiğini gösterir. Öğrenci başlığı girdiğinde API yapay zekâ servisinden kategori önerisi ister (FR-52); servis 3 saniye içinde yanıt vermezse öğrenciye kategori listesi gösterilir ve akış devam eder (NFR-11). "Yayınla" isteğinde API alanları ve fotoğrafları doğrular (FR-20, FR-21). Doğrulama başarılıysa fotoğraflar sunucudaki klasöre kaydedilir ve ilan "yayında" durumunda veritabanına eklenir; başarısızsa 400 hatası döner ve form verileri korunur.  
![exchange-offer-sequence](../diyagramlar/exchange-offer-sequence.png)  
***Şekil 4.4: Send Exchange Offer (UC-27) sequence diyagramı***  
Diyagram, takas teklifinin gönderilmesini gösterir. Uygulama önce öğrencinin yayındaki ilanlarını getirir; öğrencinin yayında ilanı yoksa önce ilan oluşturması istenir (FR-27). Teklif gönderildiğinde API, ilanın hâlâ yayında olduğunu ve öğrencinin bu ilana bekleyen bir teklifi olmadığını kontrol eder. Kontroller başarılıysa teklif "beklemede" durumunda kaydedilir ve ilan sahibi için bildirim oluşturulur (FR-08); başarısızsa 409 hatası döner. Teklifin kabul veya reddedilmesi UC-28 kapsamındadır.

## **4.4 Veritabanı Tasarımı ve ER Diyagramı**

RECAMPUS veritabanındaki temel varlıklar ve ilişkiler Şekil 4.4’te gösterilmiştir.

***Şekil 4.4. RECAMPUS ER diyagramı***

![er-diagram](gorseller/er-diagram.png)

## **4.5 Yapay Zekâ Özelliklerinin Çalışma Yöntemi**

Üç özelliğin nasıl çalışacağı adım adım açıklanmıştır:

| Özellik | Yöntem |
| :---- | :---- |
| Benzer ilan önerisi | İlan başlığı ve açıklaması TF-IDF ile vektöre çevrilir. Sistem cosine similarity ile aynı kategorideki en benzer, yayındaki ilanları sıralar. |
| Otomatik kategori önerisi | İlan başlığı kategori adları ve anahtar kelimelerle eşleştirilir. En uygun kategori önerilir; öğrenci kabul edebilir veya başka kategori seçebilir. |
| Fotoğrafla ürün arama | Fotoğraf, önceden eğitilmiş bir CNN (ör. ResNet) ile özellik vektörüne çevrilir ve ilan görsellerinin vektörleriyle cosine similarity kullanılarak karşılaştırılır. Modeli yeniden eğitmek gerekmez. |

Yapay zekâ servisi çalışmadığında temel uygulama işlevleri çalışmaya devam eder (NFR-11).

## **4.6 API Tanımları (Yaren)**

Mobil uygulama sunucuyla yalnızca aşağıdaki REST endpoint'leri üzerinden haberleşir (DA-06). İstek ve yanıtlar JSON formatındadır; fotoğraflar multipart/form-data ile gönderilir. "Auth: Yes" olan isteklerde JWT, Authorization: Bearer başlığında gönderilir (DA-07); "Admin" olanlar yalnızca admin rolüne açıktır (NFR-03). Endpoint'ler 4.2'deki modüllere göre gruplanmıştır. Hatalar tek tip formatta döner (NFR-12, bkz. 4.7).

### **Mobil uygulama → API**

| Module | Method | Endpoint | Description | Auth | Related FR |
| :---- | :---- | :---- | :---- | :---- | :---- |
| Auth | POST | /auth/register | Yeni hesap oluşturur, alan adını kontrol eder, doğrulama kodu gönderir | No | FR-01, FR-02 |
| Auth | POST | /auth/verify-email | 6 haneli kodu doğrular, hesabı aktif eder | No | FR-03 |
| Auth | POST | /auth/resend-code | Yeni doğrulama kodu gönderir | No | FR-03 |
| Auth | POST | /auth/login | Giriş yapar, JWT döner | No | FR-04 |
| Users | GET | /users/me | Kendi profilini getirir | Yes | FR-05 |
| Users | PATCH | /users/me | Profil fotoğrafı, fakülte ve bölümü günceller | Yes | FR-05 |
| Users | GET | /users/:id | Başka kullanıcının profili: ad, üniversite, bölüm, puan, sayaçlar; e-posta yok | Yes | FR-05, FR-07, NFR-06 |
| Users | GET | /users/me/listings?status= | Kullanıcının kendi ilanları | Yes | FR-27, FR-29 |
| Users | GET | /users/me/favorites | Favori ilanlar | Yes | FR-26 |
| Users | POST | /reviews | Tamamlanan işlem için puan ve yorum verir | Yes | FR-07 |
| Listings | GET | /listings | İlanları filtreyle listeler (tür, kategori, fiyat, durum, şehir, üniversite, ders, fakülte, acil, sayfa) | Yes | FR-23, FR-24, FR-25, FR-34, FR-35 |
| Listings | GET | /listings/:id | İlan detayı | Yes | FR-23 |
| Listings | POST | /listings | Yeni ilan oluşturur (1–5 fotoğraf) | Yes | FR-20, FR-21, FR-30, FR-35 |
| Listings | PATCH | /listings/:id | İlanı düzenler (yalnızca sahibi) | Yes | FR-22 |
| Listings | DELETE | /listings/:id | İlanı siler, bekleyen teklifleri iptal eder | Yes | FR-22 |
| Listings | PATCH | /listings/:id/status | İlanı tamamlar: sold / exchanged / given / found | Yes | FR-29 |
| Listings | POST / DELETE | /listings/:id/favorite | Favoriye ekler / çıkarır | Yes | FR-26 |
| Listings | GET | /categories | Kategori listesi | Yes | FR-20, FR-24 |
| Exchange | POST | /exchange-offers | Takas teklifi gönderir (status: pending) | Yes | FR-27 |
| Exchange | GET | /exchange-offers?box=incoming\|outgoing | Gelen ve giden teklifler | Yes | FR-27, FR-28 |
| Exchange | PATCH | /exchange-offers/:id/status | Kabul, ret ya da iptal: accepted / rejected / cancelled | Yes | FR-28 |
| Messaging | POST | /conversations | İlan için sohbet başlatır ya da var olanı döner | Yes | FR-06 |
| Messaging | GET | /conversations | Sohbet listesi | Yes | FR-06 |
| Messaging | GET | /conversations/:id/messages?after= | Yeni mesajları getirir (polling) | Yes | FR-06 |
| Messaging | POST | /conversations/:id/messages | Mesaj gönderir | Yes | FR-06 |
| Notifications | GET | /notifications | Bildirimler ve okunmamış sayısı | Yes | FR-08 |
| Notifications | PATCH | /notifications/:id/read | Bildirimi okundu yapar | Yes | FR-08 |
| Admin | GET | /admin/users | Kullanıcı listesi | Admin | FR-32 |
| Admin | PATCH | /admin/users/:id/status | Kullanıcıyı askıya alır / aktif eder | Admin | FR-32 |
| Admin | PATCH | /admin/listings/:id/remove | İlanı sebep belirterek kaldırır (status: removed) | Admin | FR-32 |
| Admin | POST / PATCH | /admin/categories, /admin/categories/:id | Kategori ekler / düzenler | Admin | FR-33 |
| Sustainability | GET | /stats/sustainability | Yeniden kullanılan, takas edilen ve ücretsiz verilen ürün sayaçları | Yes | FR-51 |
| AI | GET | /categories/suggest?title= | Başlığa göre kategori önerir | Yes | FR-52 |
| AI | GET | /listings/:id/similar | En çok 5 benzer ilan | Yes | FR-50 |
| AI | POST | /search/image | Fotoğrafla en çok 10 benzer ilan arar | Yes | FR-53 |

### **API → dış sistemler**

Aşağıdaki servislere yalnızca API erişir; mobil uygulama bu servislere doğrudan bağlanmaz (MK-01). Yapay zekâ servisi 3 saniyede yanıt vermezse istek boş sonuçla devam eder (DA-03, DA-04, DA-09).

| From → To | Method | Endpoint / Protocol | Description | Related |
| :---- | :---- | :---- | :---- | :---- |
| API → AI Service | POST | /suggest-category | Başlığa göre kategori önerisi | FR-52 |
| API → AI Service | POST | /similar-listings | Benzer ilanların kimlikleri | FR-50 |
| API → AI Service | POST | /search-image | Fotoğrafa en benzer ilanların kimlikleri | FR-53 |
| API → Email Service | SMTP (Nodemailer) | — | 6 haneli doğrulama kodu e-postası | FR-03 |

### **Örnek 1: Giriş (POST /auth/login)**

`// Request`  
`{ "email": "ayse.yilmaz@ogr.antalya.edu.tr", "password": "********" }`

`// 200 OK`  
`{`  
  `"accessToken": "eyJhbGciOiJIUzI1NiIs...",`  
  `"expiresIn": 86400,`  
  `"user": { "id": 12, "fullName": "Ayşe Yılmaz", "role": "student", "university": "Antalya Bilim University" }`  
`}`

`// 401 Unauthorized`  
`{ "statusCode": 401, "message": "Email or password is incorrect. Please try again.", "error": "Unauthorized" }`

### **Örnek 2: İlan oluşturma (POST /listings, multipart/form-data)**

`// Request fields`  
`{ "title": "Calculus Textbook", "description": "Used for one semester", "listingType": "sale",`  
  `"categoryId": 3, "productCondition": "good", "price": 150, "courseName": "MATH101",`  
  `"meetingPlace": "Engineering cafeteria", "isUrgent": false, "photos": ["<file1.jpg>"] }`

`// 201 Created`  
`{`  
  `"id": 245, "title": "Calculus Textbook", "listingType": "sale", "status": "active", "price": 150,`  
  `"category": { "id": 3, "name": "Books" },`  
  `"images": ["/uploads/listings/245/1.jpg"], "createdAt": "2026-12-04T13:45:00Z"`  
`}`

`// 400 Bad Request`  
`{ "statusCode": 400, "message": ["title should not be empty"], "error": "Bad Request" }`

## **4.7 Güvenlik, Hata Yönetimi ve Performans (Yaren, Ada)**

Bu bölüm, 2.3'teki güvenlik, güvenilirlik ve performans gereksinimlerinin hangi modülde ve hangi yöntemle karşılandığını açıklar. Sınırlar ve ölçümler 2.3'te verilmiştir; burada yalnızca tasarım kararları yer alır.

### **Güvenlik**

* **Şifre saklama:** Kayıt sırasında Auth modülü şifreyi hash'ler ve yalnızca hash'i User.passwordHash alanına yazar. Kullanıcı bilgisi API yanıtına dönüştürülürken bu alan çıkarılır; böylece hash bile istemciye gönderilmez (NFR-01).  
* **Token kontrolü:** 4.6'da kimlik doğrulama gerektiren tüm endpoint'ler bir JWT guard'ından geçer. Token kullanıcının kimliğini ve rolünü taşır. Guard token'ı doğruladıktan sonra kullanıcıyı isteğe ekler; servisler kullanıcı bilgisini oradan alır (NFR-02, MK-03).  
* **Rol ve sahiplik kontrolü:** Yönetici endpoint'leri /admin altında toplanır ve bir rol guard'ı ile yalnızca admin rolüne açılır. İlan düzenleme ve silme gibi işlemlerde Listings modülü, ilanın sahibini isteği yapan kullanıcıyla karşılaştırır (NFR-03, FR-22).  
* **Girdi doğrulama:** Her endpoint'in istek gövdesi bir DTO sınıfıyla tanımlanır. Global doğrulama katmanı tanımsız alanları atar ve kuralları uygular; hatalı istek servise ulaşmadan reddedilir. Veritabanı erişimi TypeORM üzerinden parametreli sorgularla yapılır (NFR-04).  
* **Deneme sınırı:** Hatalı giriş ve doğrulama kodu denemelerinin sayısı ile kilit bitiş zamanı, doğrulama koduyla birlikte Auth modülünde, API'nin belleğinde e-posta adresine göre tutulur. Sistem tek bir sunucuda çalıştığı için bu yeterlidir (MK-05); sunucu yeniden başlarsa kullanıcı yeni kod ister (FR-03). Kilit süresince gelen giriş isteği, şifre kontrol edilmeden reddedilir (NFR-05).

### **Hata yönetimi**

* **Merkezi hata yakalama:** Tüm modüllerdeki hatalar tek bir global hata filtresinde yakalanır ve 4.6'daki ortak yapıya dönüştürülür. Beklenmeyen hatalarda teknik ayrıntılar (stack trace, SQL) istemciye gönderilmez, yalnızca sunucu loguna yazılır (NFR-12).  
* **Yapay zekâ servisine tek kapı:** Python servisine yalnızca AI modülü bağlanır (4.2). Zaman aşımı veya bağlantı hatası bu modülde yakalanır ve çağıran modüle boş sonuç döner; böylece Listings gibi modüllerin servisin durumunu bilmesi gerekmez (NFR-11, DA-09).  
* **Mobil uygulamada tek istek katmanı:** Flutter uygulamasındaki tüm API çağrıları tek bir HTTP istemci katmanından geçer. Bu katman ortak hata yapısını okuyup ekranda mesaj olarak gösterir, ağ hatalarını ayrıca ele alır ve 401 hatasında kullanıcıyı giriş ekranına yönlendirir (NFR-12, NFR-02).  
* **Hata mesajlarının kaynağı:** Mesaj metinleri sunucuda, hata yanıtının message alanında yazılır ve uygulama bunları doğrudan gösterir. Böylece metinler tek yerde tutulur ve dil kuralı tek yerden denetlenir (NFR-10, NFR-16).

### **Performans**

* **Sayfalama ve hafif liste yanıtı:** İlan listesi ve arama sorguları veritabanında sayfa sayfa çalışır; tüm ilanlar belleğe alınmaz. Liste yanıtı yalnızca kartta gereken alanları ve kapak fotoğrafını içerir; ayrıntılar ilan detayı açıldığında ayrı bir istekle gelir (NFR-07, FR-23).  
* **Fotoğraf yükleme:** Yükleme sınırları, multipart isteği okunurken ve dosya diske yazılmadan önce kontrol edilir. Fotoğraflar uploads klasöründen statik dosya olarak sunulur; veritabanında yalnızca dosya yolu tutulur (NFR-08, MK-04).  
* **Veritabanı indeksleri:** \[Ada dolduracak: sık aranan ve filtrelenen alanlara eklenecek indeksler\] (NFR-07)

# **5\. Kullanıcı Arayüzü Tasarımı**

## **5.1 Wireframe'ler (Pınar, Şevval)**

## **5.2 Navigasyon Yapısı (Şevval)**

## **5.3 UI/UX Tasarım Kararları (Şevval)**

# **6\. Test ve Doğrulama Planı**

## **6.1 Test Stratejisi (Ada)**

## **6.2 Test Case'leri (Herkes)**

## **6.3 Doğrulama Yaklaşımı (Ada)**

## **6.4 Gereksinim İzlenebilirlik Matrisi – RTM (Ada)**

\[Ada dolduracak: RTM'ye 2.6'daki sürdürülebilirlik gereksinimleri (SR-01–SR-07) de satır olarak eklenecek; böylece SDG'lerin tasarım ve test planlarıyla bağlantısı görünür.\]

# **7\. Proje Yönetimi ve Uygulama Planı**

## **7.1 Önerilen Teknolojiler ve Gerekçeleri**

Sistem, ücretsiz ve açık kaynaklı araçlarla kurulur; proje bütçesi 0 TL'dir. Mobil uygulama veritabanına doğrudan bağlanmaz, tüm istekler REST API üzerinden geçer.

| Katman | Teknoloji | Gerekçe | Değerlendirilen alternatif |
| :---- | :---- | :---- | :---- |
| Mobil uygulama | Flutter (Dart) | Tek kod tabanıyla Android ve iOS; ekipte Flutter eğitimi olan üye var | Ionic \+ Angular: web bilgisini kullanır ama daha az "native" his verir |
| Sunucu | NestJS (Node.js, TypeScript) | Modüler yapısı Angular'a benzer; ekipte Angular deneyimi var | Express: daha basit ama yapıyı elle kurmak gerekir |
| Veritabanı | PostgreSQL \+ TypeORM | Veriler ilişkisel (ilan, kullanıcı, teklif); ücretsiz; ER tasarımına uygun | Firebase: Cloud Storage artık Blaze (kullanıldıkça öde) planı gerektiriyor ([Firebase](https://firebase.google.com/docs/storage/faqs-storage-changes-announced-sept-2024)); Firestore ilişkisel değil |
| Yapay zekâ | Python, FastAPI, scikit-learn | TF-IDF, cosine similarity ve görsel arama için önceden eğitilmiş CNN modelleri (ör. ResNet) hazır; ücretli API gerekmez | Ücretli LLM API'leri: 0 TL kuralına aykırı |
| Kimlik doğrulama | JWT, bcrypt, e-posta doğrulama kodu | Standart, durumsuz (stateless) ve mobil istemciye uygun | Oturum (session) tabanlı doğrulama |
| E-posta | Nodemailer \+ SMTP | Doğrulama kodu için yeterli, ücretsiz | Hazır e-posta servisleri |
| Fotoğraf depolama | Sunucudaki uploads klasörü | Maliyetsiz; veritabanında yalnızca dosya yolu tutulur | Bulut depolama servisleri |
| Test | Flutter test, Jest, Postman | Her katmanın kendi test aracı | Yalnızca elle test |
| Ekip araçları | GitHub, Figma, draw.io | Ortak kod, ekran ve UML tasarımı | — |

Sunum, sunucunun dizüstü bilgisayarda çalıştırılması ve telefonun aynı ağ üzerinden bağlanmasıyla yapılır; bulut barındırma ücreti yoktur.

## **7.2 İş Kırılım Yapısı (WBS) ve Görev Dağılımı**

Proje, iki döneme yayılan iş paketlerine bölünmüştür: birinci dönem analiz ve tasarımı, ikinci dönem geliştirme ve testi kapsar. Her iş paketinin sorumlusu ve çıktısı aşağıdaki iş kırılım yapısında (WBS) verilmiştir.

| Kod | İş paketi | Sorumlu | Çıktı |
| :---- | :---- | :---- | :---- |
| **1** | **Dönem 1: Analiz ve Tasarım** |  |  |
| 1.1 | Proje tanımı, benzer sistemler ve SDG analizi | Pınar | Bölüm 1 |
| 1.2 | Gereksinim analizi (SRS) | Herkes (FR'ler sahibine göre), Yaren (NFR) | Bölüm 2 |
| 1.3 | Use case modelleme | Şevval, Pınar, Ada | Bölüm 3 |
| 1.4 | Sistem tasarımı (SDD) | Yaren, Ada, Pınar, Şevval | Bölüm 4 |
| 1.5 | Arayüz tasarımı | Pınar, Şevval | Bölüm 5 |
| 1.6 | Test planı | Ada, herkes | Bölüm 6 |
| 1.7 | Proje planı ve sonuç | Pınar, Şevval, Ada | Bölüm 7–8 |
| 1.8 | Düzeltmeler, çeviri ve teslim | Herkes | Final rapor |
| **2** | **Dönem 2: Geliştirme ve Test** |  |  |
| 2.1 | Geliştirme ortamı kurulumu ve öğrenme | Herkes | Herkesin bilgisayarında çalışan proje iskeleti |
| 2.2 | Kimlik doğrulama (Auth) | Yaren (API), Şevval (ekranlar) | Kayıt, e-posta doğrulama, giriş |
| 2.3 | İlan ve profil (Listings, Users) | Yaren, Pınar, Şevval | İlan oluşturma ve listeleme, profil |
| 2.4 | Arama, filtre ve mesajlaşma (Messaging) | Yaren, Pınar, Şevval | Arama ekranı, mesajlaşma (polling) |
| 2.5 | Takas, bildirim ve puanlama (Exchange, Notifications) | Yaren, Pınar, Şevval | Takas teklifleri, bildirimler, puanlama |
| 2.6 | Yapay zekâ servisi (AI) | Ada | Benzer ilan, kategori önerisi, fotoğrafla arama |
| 2.7 | Yönetici paneli ve sürdürülebilirlik sayaçları (Admin, Sustainability) | Pınar, Yaren, Ada | Admin ekranları, sayaçlar |
| 2.8 | Sistem testi ve hata düzeltme | Ada, herkes | Test sonuçları |
| 2.9 | Final rapor, demo ve sunum | Herkes | Sunum, Android demo |

Görevler teknolojiye göre bölünmüştür; herkes bir katmanı derinlemesine öğrenir. 

| Kişi | Alan | Rapordaki başlıca bölümleri |
| :---- | :---- | :---- |
| Pınar | Flutter: ilan, takas, admin ekranları | Bölüm 1, FR-20–49, Bölüm 5 (kendi ekranları), Bölüm 7 ve 8 |
| Şevval | Flutter: giriş, profil, mesajlaşma, bildirim ekranları | 2.1, FR-01–19, genel use case diyagramı, Bölüm 5 (UI/UX kararları) |
| Yaren | NestJS sunucu ve API | 7.1, NFR'ler, mimari, class ve sequence diyagramları, API tanımları |
| Ada | PostgreSQL \+ yapay zekâ \+ test planı | FR-50–59, ER diyagramı, Bölüm 6 (test planı, RTM), kaynakça |

## **7.3 Zaman Planı, Kilometre Taşları ve Gantt Şeması (Pınar)**

Proje takvimi Şekil 7.1'deki Gantt şemasında gösterilmiştir. Birinci dönemin son iki haftası (4–17 Ocak) ve ikinci dönemin son iki haftası sınav dönemi olduğu için bu haftalara proje işi planlanmamıştır. Dönemler arasındaki beş haftalık tatil, geliştirme ortamının kurulmasına ve kullanılacak teknolojilerin öğrenilmesine ayrılmıştır.  
\[Buraya recampus-gantt.png eklenecek\]  
***Şekil 7.1: RECAMPUS proje zaman planı (Gantt şeması)***  
Mavi çubuklar birinci dönemin analiz ve tasarım işlerini, turuncu çubuklar ikinci dönemin geliştirme işlerini, kırmızı işaretler ise danışman görüşmelerini ve rapor teslimini gösterir. İş paketi numaraları 7.2'deki WBS ile aynıdır.  
Projenin kilometre taşları aşağıda verilmiştir:

| \# | Kilometre taşı | Tarih | Durum |
| :---- | :---- | :---- | :---- |
| M1 | 1\. danışman görüşmesi | 24 Kasım 2026 | Tamamlandı |
| M2 | 2\. danışman görüşmesi | 1 Aralık 2026 | Tamamlandı |
| M3 | 3\. danışman görüşmesi | 15 Aralık 2026 | Planlandı |
| M4 | Dönem 1 final rapor teslimi | 20 Aralık 2026 | Planlandı |
| M5 | Geliştirme ortamı hazır | 21 Şubat 2027 | Planlandı |
| M6 | Temel akış çalışıyor (kayıt, giriş, ilan oluşturma) | 21 Mart 2027 | Planlandı |
| M7 | Takas, mesajlaşma ve bildirimler tamamlandı | 18 Nisan 2027 | Planlandı |
| M8 | Yapay zekâ özellikleri entegre edildi | 2 Mayıs 2027 | Planlandı |
| M9 | Tüm Must gereksinimler tamamlandı, sistem testi bitti | 16 Mayıs 2027 | Planlandı |
| M10 | Final rapor, demo ve sunum | 23 Mayıs 2027 | Planlandı |

## **7.4 Risk Analizi (Şevval)**

## **7.5 Gelecek Dönem Uygulama Yol Haritası (Pınar)**

İkinci dönem 22 Şubat 2027'de başlar ve 15 hafta sürer. Son iki hafta sınav dönemi olduğu için geliştirme 13 haftaya planlanmıştır. Önce temel akış (kayıt ve ilan), ardından takas ve mesajlaşma, sonra yapay zekâ özellikleri geliştirilir; böylece Must gereksinimler öncelikli olarak tamamlanır. Backend sütunundaki modül adları 4.2 ile aynıdır.

| Hafta | Backend (Yaren) | Mobil (Pınar) | Mobil (Şevval) | Veritabanı / AI / Test (Ada) | Hafta sonunda çalışan |
| :---- | :---- | :---- | :---- | :---- | :---- |
| Ara tatil (18 Oca – 21 Şub) | NestJS proje iskeleti, modül klasörleri | Flutter proje iskeleti, navigasyon | Flutter öğrenme, tema | PostgreSQL kurulumu, şema | Herkesin bilgisayarında proje açılıyor |
| 1–2 (22 Şub – 7 Mar) | Auth modülü (kayıt, doğrulama, JWT) | Ana sayfa iskeleti | Kayıt, doğrulama ve giriş ekranları | Tablolar, örnek veri | Kayıt ve giriş |
| 3–4 (8 – 21 Mar) | Listings modülü (ilan, fotoğraf, kategori) | İlan oluşturma, listeleme ve detay ekranları, fotoğraf küçültme (SR-05) | Profil ekranları | Kategori verisi | İlan verme ve görüntüleme |
| 5–6 (22 Mar – 4 Nis) | Listings arama ve filtre, Messaging modülü | Arama ve filtre, favoriler, acil işareti | Mesajlaşma ekranları | Index'ler, ilk test case'ler | Arama ve mesajlaşma |
| 7–8 (5 – 18 Nis) | Exchange ve Notifications modülleri, Users (puanlama) | Takas teklifleri, ilan durumları | Bildirimler, puanlama | Entegrasyon testleri | Takas akışı uçtan uca |
| 9–10 (19 Nis – 2 May) | AI modülü (Python servisine bağlantı) | Benzer ilanlar, fotoğrafla arama ekranı | Formda kategori önerisi | TF-IDF ve CNN ile görsel arama | Yapay zekâ özellikleri |
| 11 (3 – 9 May) | Admin ve Sustainability modülleri | Admin ekranları | Arayüz düzeltmeleri | Sürdürülebilirlik sayaçları | Tüm Must gereksinimler |
| 12 (10 – 16 May) | Hata düzeltme | Hata düzeltme | Hata düzeltme | Sistem testi (Android) | Test edilmiş sürüm |
| 13 (17 – 23 May) | Demo provası, rapor | Rapor, sunum | Rapor, sunum | Test sonuçları raporu | Final sunum hazır |

# **8\. Sonuç ve Kaynakça**

## **8.1 Özet (Pınar)**

## **8.2 Beklenen Zorluklar ve Sonraki Adımlar (Pınar)**

## **8.3 Kaynakça (Ada)**

\[Ada dolduracak: kaynakçaya 1.5'teki SDG analizinin kaynağı eklenecek, ör. United Nations, "Transforming our world: the 2030 Agenda for Sustainable Development," A/RES/70/1, 2015.\]
