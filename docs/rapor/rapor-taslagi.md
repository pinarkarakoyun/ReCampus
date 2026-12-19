<!--
RECAMPUS – CS4001 Project I Final Report (Türkçe son hâli)
Kaynak: Google Docs raporu – bu dosya repodaki eşlenik kopyadır.
Son eşitleme: 19 Aralık 2026 (teslim edilecek İngilizce rapordaki değişiklikler işlendi)
-->

# **RECAMPUS: Üniversite Öğrencileri için Sürdürülebilir İkinci El Alım, Satım ve Takas Platformu**

# **1\. Proje Tanıtımı ve Genel Bakış**

## **1.1 Problem Tanımı, Motivasyon ve Proje Hedefleri**

### **Problem tanımı**

Üniversite öğrencileri her dönem sonunda ders kitabı, masa lambası, küçük ev eşyası ve kırtasiye gibi hâlâ kullanılabilir durumdaki ürünleri elinde tutar ya da atar. Southampton Üniversitesi'nde yapılan bir çalışma da benzer bir durumu aktarır: akademik yıl sonunda üniversiteden ayrılan öğrenciler, yeniden kullanılabilir durumdaki çok miktarda eşyayı elden çıkarır \[1\]. Aynı kampüste başka öğrenciler ise bu ürünlerin aynısını sıfırdan satın alabilir. Arz ve talep aynı kampüste bulunabilmesine rağmen iki tarafı buluşturan öğrenciye özel bir kanal yoktur.  
Mevcut genel ikinci el platformları (Letgo, Dolap, Sahibinden, Facebook Marketplace) bu ihtiyacı tam karşılamaz. Bu platformlarda kullanıcıların öğrenci olduğu doğrulanmaz, ders bazlı arama yapılamaz ve takas yalnızca mesajlaşarak, kayıt altına alınmadan yapılabilir.

### **Motivasyon**

> * **Maliyet:** Öğrenciler sınırlı bütçeyle yaşar. Ders kitabı ve yurt eşyası gibi geçici ihtiyaçlar için yeni ürün almak gereksiz bir masraftır. Konya'da 399 üniversite öğrencisiyle yapılan bir ankette fiyat odaklılık ile çevrim içi ikinci el ürünleri yeniden satın alma niyeti arasında anlamlı bir ilişki bulunmuştur \[2\].  
> * **Güven:** Genel platformlarda karşı tarafın kim olduğu bilinmez. Aynı üniversiteden doğrulanmış bir öğrenciyle kampüste elden alışveriş yapmak daha güvenlidir.  
> * **Sürdürülebilirlik:** Kullanılabilir eşyaların yeniden kullanılması atığı ve yeni üretim ihtiyacını azaltır (bkz. 1.5).  
> * **Para olmadan paylaşım:** Öğrencilerin bir kısmı ürününü satmak yerine takas etmek veya ücretsiz vermek ister. Mevcut platformlar bu işlemleri ayrı bir akış olarak desteklemez.

### **Proje hedefleri**

> 1. Üniversite öğrencileri arasında ikinci el ürün dolaşımını kolaylaştırmak.  
> 2. Satış, takas, ücretsiz verme ve "aranıyor" işlemlerini tek bir ilan yapısıyla desteklemek.  
> 3. Üniversite e-posta adresiyle doğrulanmış, güvenilir bir kampüs topluluğu oluşturmak.  
> 4. Ders ismine, fakülteye, bölüme ve kategoriye göre arama ile öğrencinin aradığı ürüne hızlı ulaşmasını sağlamak.  
> 5. Platformun sürdürülebilirlik etkisini tahmini iddialarla değil, gerçek işlem verisiyle (satılan, takas edilen, ücretsiz verilen ürün sayısı) göstermek.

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
> * Yalnızca Antalya'daki beş üniversite desteklenir; diğer şehirlerdeki üniversiteler kapsam dışıdır.  
> * İlk sürümde şifre sıfırlama yoktur; şifresini unutan öğrenci hesabını uygulama üzerinden kurtaramaz.

### **Üniversite kapsamı**

RECAMPUS ilk sürümde yalnızca Antalya'daki beş üniversitenin öğrencilerine açıktır: Akdeniz Üniversitesi, Alanya Alaaddin Keykubat Üniversitesi, Alanya Üniversitesi, Antalya Belek Üniversitesi ve Antalya Bilim Üniversitesi. Her üniversitenin e-posta alan adı ve bulunduğu şehir sistemde kayıtlıdır; kullanıcının üniversitesi kayıt olduğu e-postanın alan adından belirlenir. Kullanıcı varsayılan olarak beş üniversitenin tüm ilanlarını görür; ilanları bir veya birden fazla üniversite seçerek filtreleyebilir ve bu seçim hatırlanır. Örneğin Akdeniz Üniversitesi'ndeki bir öğrenci, Alanya'daki iki üniversitenin ilanlarını filtreden çıkarabilir. Şehir bilgisi veritabanında tutulduğu için sistem ileride başka şehirlerdeki üniversitelere genişletilebilir.

## **1.3 Arka Plan Araştırması ve Benzer Sistemler**

Türkiye'de öğrencilerin ikinci el ürün için kullandığı dört platform incelenmiştir: Letgo, Dolap, Sahibinden ve Facebook Marketplace. Konya'daki üniversite öğrencileriyle yapılan bir ankette en çok kullanılan platform Sahibinden olmuş, Letgo ve Dolap da belirtilen platformlar arasında yer almıştır \[2\]. Dördü de genel kitleye hitap eder; hiçbiri öğrenci doğrulaması, yapılandırılmış takas ve ders bazlı aramayı birlikte sunmaz.  
**Letgo** konum bazlı arama yapan genel bir ilan platformudur ve sonradan güvenli ödeme ve kargo hizmeti eklemiştir. "Ders kitabı" aramasında ilk sıralarda ücretli olarak öne çıkarılmış ve aramayla ilgisiz ilanlar görülmüştür. Ayrıca inceleme sırasında, bir süredir ilan vermemiş bazı kullanıcılardan ilan vermek için ücretli "vitamin" paketi istendiği görülmüştür; bu durum platformda ücretsiz ilan vermeyi sınırlamaktadır.  
**Dolap** kargo ile çalışan bir ikinci el uygulamasıdır. Ürün yüklemek ücretsizdir; satıştan komisyon alınır \[3\] ve kargo ücreti sipariş tutarına göre alıcı ya da satıcı tarafından ödenir veya ikisi arasında paylaşılır \[4\]. Arama sonuçları daha ilgilidir ancak üniversite, bölüm veya derse göre filtre yoktur.  
**Sahibinden** en geniş ilan platformudur. Araç ilanlarında e-Devlet doğrulaması vardır, ancak bu bir öğrenci doğrulaması değildir. Takas yalnızca ilanda "takasa uygun" notuyla belirtilebilir.  
**Facebook Marketplace** ücretsizdir ve elden teslime dayanır; ücretsiz ürünler için ayrı bir kategori vardır. Elden yapılan işlemlerde Facebook ödemeye karışmaz ve alıcı koruması sunmaz \[5\]. "Antalya, 65 km" filtresiyle yapılan aramada başka şehirlerden ilanların da listelendiği görülmüştür.

| Özellik | Letgo | Dolap | Sahibinden | FB Marketplace |
| :---- | :---- | :---- | :---- | :---- |
| Öğrenci doğrulaması | Yok | Yok | Yok (araçta e-Devlet) | Yok |
| Takas | Yalnızca mesajla | Ayrı akış yok | İlanda not olarak | Yalnızca mesajla |
| Ücretsiz verme | Yok | Yok | Yok | Ayrı kategori |
| "Aranıyor" ilanı | Yok | Yok | Yok | Yok |
| Ders ve bölüme göre arama | Yok | Yok | Yok | Yok |
| Teslim | Elden / kargo | Kargo | Elden / kargo | Elden, korumasız |
| Kullanıcıya maliyet | Ücretli ilan paketi (vitamin) | Komisyon \+ kargo | Ücretli seçenekler | Ücretsiz |
| Sürdürülebilirlik göstergesi | Yok | Yok | Yok | Yok |

## **1.4 Önerilen Çözüm ve Avantajları**

RECAMPUS, incelenen platformların bıraktığı boşluğu tek bir mobil uygulamada kapatır: yalnızca üniversite e-postası doğrulanmış kullanıcıların bulunduğu, satış, takas, ücretsiz verme ve "aranıyor" işlemlerini aynı ilan yapısıyla destekleyen bir kampüs pazar yeri.

| Avantaj | Nasıl sağlanır? | Karşıladığı eksik |
| :---- | :---- | :---- |
| Güvenilir topluluk | Kayıtta üniversite e-postasına doğrulama kodu gönderilir | Dört platformda da öğrenci doğrulaması yok |
| Parasız paylaşım | Takas teklifi durum akışı (beklemede, kabul, red, iptal) ve ayrı "ücretsiz" ilan türü | Takas ancak mesajla, kayıt dışı yapılabiliyor |
| İhtiyaca yönelik arama | Ders ismi, fakülte ve bölüm etiketi ile filtre; "aranıyor" ilanları | Genel aramalar ilgisiz sonuç getiriyor |
| Kampüste güvenli teslim | İlanda yazılan kampüs buluşma yeri ve uygulama içi mesajlaşma | Elden teslim korumasız; kargo masraflı |
| Ücretsiz kullanım | Komisyon, kargo ve öne çıkarma ücreti yok | Letgo ve Dolap'taki ücretler |
| Ölçülebilir sürdürülebilirlik | Sayaçlar gerçek işlem verisinden hesaplanır | Hiçbir platform etkiyi göstermiyor |
| Kişiselleştirilmiş keşif | Benzer ilan önerisi, otomatik kategori önerisi ve fotoğrafla ürün arama | — |

Sistem açısından RECAMPUS üç katmandan oluşur: Flutter mobil uygulama, NestJS REST API ve PostgreSQL veritabanı. Yapay zekâ özellikleri ayrı bir Python servisi olarak çalışır; bu servis devre dışı kalırsa uygulamanın temel işlevleri etkilenmez.

## **1.5 BM Sürdürülebilir Kalkınma Amaçları (UN SDG) Analizi**

RECAMPUS'un ele aldığı mühendislik problemi, kampüste hâlâ kullanılabilir durumdaki eşyaların atılabilmesi ve aynı ürünlerin başka öğrenciler tarafından yeniden satın alınabilmesidir. Bu doğrudan bir tüketim ve atık problemi olduğu için proje, Birleşmiş Milletler 2030 Gündemi'ndeki 17 Sürdürülebilir Kalkınma Amacı (Sustainable Development Goals, SDGs) \[6\] içinden ilişkili olanlara göre değerlendirilmiştir. Seçilen amaçlar aşağıda gerekçelendirilmiş, problem tanımına ve tasarım kararlarına etkisi açıklanmış ve 2.6'da ölçülebilir gereksinimlere dönüştürülmüştür.

### **İlgili SDG'ler ve gerekçeleri**

Aşağıdaki tablo, seçilen üç SDG'yi ve ilgili hedefleri projeyle ilişki düzeyine göre sıralar.

| SDG ve hedef | Projeyle ilişkisi | Projede nasıl karşılanır? | Düzey |
| :---- | :---- | :---- | :---- |
| SDG 12: Sorumlu Tüketim ve Üretim (Hedef 12.5, 12.8) | Hedef 12.5, 2030'a kadar atık oluşumunun önleme, azaltma, geri dönüşüm ve yeniden kullanım yoluyla önemli ölçüde azaltılmasını ister. RECAMPUS'un temel işlevi kullanılabilir eşyaların yeniden kullanılmasıdır. Hedef 12.8 ise sürdürülebilir yaşam tarzı konusunda farkındalığı kapsar. | Takas, ücretsiz verme ve "aranıyor" ilan türleri (FR-20, FR-27–29); gerçek işlem verisinden hesaplanan sürdürülebilirlik sayaçları (FR-51) | Birincil |
| SDG 11: Sürdürülebilir Şehirler ve Topluluklar (Hedef 11.6) | Hedef 11.6, kentlerin kişi başına düşen çevresel etkisinin, özellikle atık yönetimi açısından azaltılmasını ister. Dönem sonlarında kampüs ve yurt çevresinde biriken eşya atığı bu kapsamdadır. Amaç 11'in kapsayıcı ve güvenli topluluk vurgusu da doğrulanmış öğrenci topluluğuyla örtüşür. | Kampüste elden teslim ve Antalya'daki üniversitelerle sınırlı ilan listesi (FR-30, FR-34); üniversite e-postasıyla doğrulama (FR-02, FR-03); ücretsiz kullanım (NFR-15) | İkincil |
| SDG 13: İklim Eylemi (Hedef 13.3) | Yeniden kullanılan ürünler yeni üretim ve kargo kaynaklı emisyon ihtiyacını azaltabilir. Bu etki dolaylıdır ve proje kapsamında ölçülmez; bu nedenle sayısal emisyon iddiası yapılmamıştır. Hedef 13.3 iklim değişikliği konusunda farkındalığın artırılmasını kapsar. | Kargo yerine kampüste elden teslim (SR-04); fotoğrafların cihazda küçültülmesi (SR-05); sayaçlarla farkındalık (SR-03) | Dolaylı |

SDG 4 (Nitelikli Eğitim) de ders kitaplarına daha düşük maliyetle erişim sağlaması nedeniyle değerlendirilmiştir. Ancak RECAMPUS eğitimin niteliğini doğrudan etkilemediği ve bu etki ölçülemediği için SDG 4 seçilen amaçlar arasına alınmamıştır.

### **SDG'lerin problem tanımına, formülasyona ve çözüme etkisi**

* **Problem tanımı:** SDG 12 nedeniyle problem, öğrencilerin ucuz ürün bulması olarak değil, kullanılabilir ürünlerin kampüs içinde yeniden kullanılamaması olarak tanımlanmıştır. Bu yüzden projenin başarı ölçütü satış hacmi değil, yeniden kullanılan ürün sayısıdır (1.1, proje hedefi 5).  
* **Formülasyon:** Para gerektirmeyen dolaşım satışla aynı önemde ele alınmış; takas ve ücretsiz verme ayrı ilan türleri ve kayıt altına alınan bir takas teklifi akışı olarak gereksinimlere girmiştir (FR-20, FR-27–29). Etkinin tahmini değerlerle değil, gerçek işlem verisiyle gösterilmesi bir gereksinim olarak belirlenmiştir (FR-51, SR-02).  
* **Çözüm tasarımı:** SDG 11 ve SDG 13 doğrultusunda kargo kapsam dışı bırakılmış, teslim kampüste elden yapılacak şekilde tasarlanmış ve platform Antalya'daki üniversitelerle sınırlandırılmıştır (FR-30, FR-34). Fotoğrafların cihazda küçültülmesi gibi kaynak kullanımını azaltan kararlar 2.6'da gereksinim olarak tanımlanmıştır.

### **Olası sosyal, çevresel ve ekonomik etkiler**

Aşağıdaki tablo, projenin beklenen olumlu etkilerini, olası olumsuz etkilerini ve her olumsuz etki için tasarımda alınan önlemi gösterir.

| Boyut | Olumlu etki | Olası olumsuz etki | Alınan önlem |
| :---- | :---- | :---- | :---- |
| Çevresel | Kullanılabilir ürünler atılmaz; yeni ürün üretimi ve kargo ihtiyacı azalır. | Ürünler ucuzladığı için gereksiz alım artabilir (rebound etkisi). Sunucu ve fotoğraf depolama enerji tüketir. | Platformda reklam ve ücretli öne çıkarma yoktur; başarı satış hacmiyle değil, yeniden kullanım sayaçlarıyla ölçülür (SR-02, SR-06). Fotoğraf sayısı ve boyutu sınırlıdır ve fotoğraflar cihazda küçültülür (FR-21, SR-05). |
| Sosyal | Öğrenciler arasında güvene dayalı bir paylaşım topluluğu oluşur; bütçesi kısıtlı öğrenciler ihtiyaç duydukları ürünlere ücretsiz ya da düşük maliyetle ulaşır. | Yüz yüze buluşmalarda güvenlik riski oluşabilir. Alan adı sistemde kayıtlı olmayan üniversitelerin öğrencileri ve İngilizce arayüzü kullanamayanlar dışarıda kalabilir. Kişisel veriler kötüye kullanılabilir. | Yalnızca üniversite e-postası doğrulanmış kullanıcılar işlem yapar, buluşma yeri kampüste belirlenir ve e-posta ile telefon gösterilmez (SR-07, FR-30). Yeni üniversite alan adları veritabanına eklenebilir (V-02); arayüz dili bir varsayım olarak kabul edilmiştir (V-04). Kurallara uymayan hesaplar yönetici tarafından askıya alınır (FR-32). |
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

**Dış sistemler:** E-posta gönderim servisi (doğrulama kodu) ve yapay zekâ servisi (benzer ilan önerisi, kategori önerisi, fotoğrafla arama).

## **2.2 Fonksiyonel Gereksinimler**

Fonksiyonel gereksinimler sistemin kullanıcıya sunduğu işlevleri tanımlar. Gereksinimler sorumlu ekip üyesine göre gruplanmış ve numaralandırılmıştır. Her üyeye ayrılmış bir numara bloğu vardır (FR-01–19 Şevval, FR-20–49 Pınar, FR-50–59 Ada); böylece yeni gereksinimler numaralar değişmeden eklenebilir. Şu an kullanılan numaralar FR-01–08, FR-20–35 ve FR-50–53'tür. Öncelikler Must (zorunlu), Should (önemli) ve Nice (zaman kalırsa) olarak belirlenmiştir.

### **Kimlik, profil, iletişim (Şevval)**

| No | Gereksinim | Öncelik | Kabul kriterleri |
| :---- | :---- | :---- | :---- |
| FR-01 | Kullanıcı e-posta ve şifreyle kayıt olabilmelidir. | Must | • Kayıt formunda ad-soyad, üniversite e-posta adresi, fakülte, bölüm ve en az 8 karakterli şifre alanları zorunludur. • Girilen e-posta adresi sistemde daha önce kayıtlıysa kayıt reddedilir ve İngilizce hata mesajı gösterilir (NFR-16). • Şifre veritabanında düz metin olarak değil, bcrypt ile hash'lenmiş şekilde saklanır (NFR-01). • Form onaylandığında hesap "doğrulanmamış" durumda oluşturulur ve doğrulama kodu ekranına yönlendirilir. |
| FR-02 | Sistem yalnızca desteklenen üniversite alan adlarındaki e-postalarla kayda izin vermelidir. | Must | • Girilen e-posta adresinin alan adı (ör. `@std.antalya.edu.tr`), sistemde kayıtlı üniversite alan adlarıyla karşılaştırılır. • Genel e-posta sağlayıcıları (ör. `@gmail.com`) veya listede olmayan alan adları girildiğinde kayıt reddedilir ve geçerli bir üniversite e-postası girilmesi gerektiği İngilizce olarak belirtilir. • Alan adı eşleştiğinde kullanıcının üniversite ve şehir bilgisi ilgili üniversite kaydından otomatik atanır. |
| FR-03 | Sistem kayıt sonrası e-postaya doğrulama kodu göndermeli; kod girilmeden hesap etkinleşmemelidir. | Must | • Kayıt sonrasında kullanıcının üniversite e-posta adresine tek kullanımlık 6 haneli doğrulama kodu gönderilir. • E-posta doğrulaması tamamlanmadan kullanıcı giriş yapamaz, ilan veremez ve mesaj gönderemez. • Doğru kod geçerlilik süresi (10 dakika) içinde girildiğinde hesap "aktif" duruma geçer. • Art arda 5 hatalı denemeden sonra doğrulama geçici olarak kısıtlanır ve yeni kod talep etme seçeneği sunulur (NFR-05). |
| FR-04 | Kullanıcı giriş ve çıkış yapabilmelidir. | Must | • Aktif hesaba sahip kullanıcı doğru e-posta ve şifre ile giriş yaptığında sistem geçerli bir JWT token üretir (NFR-02) ve kullanıcıyı ana sayfaya yönlendirir. • E-posta veya şifre hatalıysa giriş reddedilir ve İngilizce hata mesajı gösterilir; 15 dakika içinde 5 hatalı denemeden sonra giriş, doğru şifreyle bile 15 dakika engellenir (NFR-05). • Askıya alınmış (FR-32) kullanıcıların girişi engellenir. • Kullanıcı çıkış yaptığında cihazdaki JWT oturum bilgisi silinir ve giriş ekranına yönlendirilir. |
| FR-05 | Kullanıcı profilini görüntüleyip düzenleyebilmelidir. | Must | • Profil ekranında kullanıcının adı-soyadı, üniversitesi, fakülte ve bölüm bilgisi ile isteğe bağlı profil fotoğrafı görüntülenir. • Profilde kullanıcının tamamlanan işlemlerinden hesaplanan **satılan**, **takas edilen** ve **ücretsiz verilen** ürün sayıları (FR-51) ile ortalama puanı ve aldığı yorumlar (FR-07) yer alır. • Telefon numarası veya açık adres gibi gereksiz kişisel bilgiler profilde gösterilmez (NFR-06). • Kullanıcı düzenleme ekranından profil fotoğrafını, fakülte ve bölüm bilgisini (sistemde tanımlı listeden) güncelleyebilir; e-posta ve üniversite bilgisi değiştirilemez. |
| FR-06 | Kullanıcı bir ilan üzerinden satıcıyla mesajlaşabilmelidir. | Must | • Kullanıcı aktif bir ilanın detay sayfasındaki mesajlaşma butonuna bastığında ilgili ilan üzerinden satıcıyla yeni bir sohbet başlatır veya mevcut sohbete yönlendirilir. • Boş mesaj gönderilemez; gönderilen her mesaj gönderen bilgisi ve zaman damgasıyla kaydedilir. • Açık olan sohbet ekranı yeni mesajları birkaç saniyede bir sunucudan sorgulayarak (polling) kronolojik sırada listeler. • Kullanıcı kendi oluşturduğu ilana mesaj gönderemez. |
| FR-07 | Tamamlanan işlemden sonra taraflar birbirini puanlayıp yorum yapabilmelidir. | Should | • Yalnızca durumu "satıldı", "takas edildi" veya "verildi" (FR-29) olarak tamamlanmış işlemlerde taraflar birbirini değerlendirebilir. • Değerlendirmede 1 ile 5 yıldız arasında puan seçimi zorunludur; metin yorumu ise isteğe bağlıdır. • Her kullanıcı aynı işlem için karşı tarafa yalnızca bir kez puan ve yorum gönderebilir; verilen puan kullanıcının profil ortalamasına otomatik yansır. |
| FR-08 | Kullanıcı yeni mesaj, teklif ve durum değişikliği için uygulama içi bildirim almalıdır. | Should | • Yeni mesaj geldiğinde, ilana takas teklifi yapıldığında, teklifin durumu değiştiğinde (FR-28) veya yönetici tarafından bir ilan kaldırıldığında (FR-32) uygulama içi bildirim oluşturulur. • Bildirimler ekranında İngilizce bildirim metni, zamanı ve okunma durumu listelenir; okunmamış bildirim sayısı simge üzerinde gösterilir. • Kullanıcı bildirime dokunduğunda bildirim "okundu" olarak işaretlenir ve ilgili mesaj veya ilan/teklif ekranına yönlendirilir. |

### **İlan, takas, yönetim (Pınar)**

| No | Gereksinim | Öncelik | Kabul kriterleri |
| :---- | :---- | :---- | :---- |
| FR-20 | Kullanıcı satış, takas, ücretsiz veya "aranıyor" türünde ilan oluşturabilmelidir. | Must | • Başlık, ilan türü, kategori ve ürün durumu zorunludur. Ürün durumu seçenekleri: Yeni (New), Az kullanılmış (Like new), İyi (Good), Orta (Fair). • İlan türü "satış" ise fiyat zorunludur; diğer türlerde fiyat alanı gösterilmez. • Zorunlu bir alan boşsa ilan kaydedilmez ve eksik alan işaretlenir. • Kaydedilen ilan "yayında" durumunda ilan listesinde görünür. |
| FR-21 | Kullanıcı ilana birden fazla fotoğraf ekleyebilmelidir. | Must | • İlana en az 1, en fazla 5 fotoğraf eklenebilir; "aranıyor" ilanlarında fotoğraf isteğe bağlıdır. • Yalnızca JPG ve PNG kabul edilir; her fotoğraf en fazla 5 MB olabilir. • İlk fotoğraf kapak fotoğrafıdır ve listede gösterilir. • Kullanıcı yayınlamadan önce eklediği fotoğrafı silebilir. |
| FR-22 | Kullanıcı kendi ilanını düzenleyip silebilmelidir. | Must | • "Düzenle" ve "Sil" butonları yalnızca ilan sahibine görünür. • Düzenlemede FR-20'deki zorunlu alan kuralları geçerlidir; değişiklik detay sayfasında hemen görünür. • Silmeden önce onay istenir; silinen ilan listede, aramada ve favorilerde görünmez. • Silinen ilana gelmiş bekleyen takas teklifleri otomatik olarak iptal edilir. |
| FR-23 | Kullanıcı ilanları listeleyip ilan detayını görüntüleyebilmelidir. | Must | • Listede yalnızca "yayında" olan ilanlar, en yeniden eskiye sıralanır. • Her kartta kapak fotoğrafı, başlık, ilan türü, fiyat (satış ilanıysa) ve üniversite adı görünür. • Detay sayfasında tüm fotoğraflar, açıklama, kategori, ürün durumu ve ilan sahibinin adı ile puanı (FR-07) görünür. |
| FR-24 | Kullanıcı kategori, fiyat, durum ve işlem türüne göre arama ve filtreleme yapabilmelidir. | Must | • Kullanıcı başlık ve açıklamada anahtar kelimeyle arama yapabilir. • Filtreler birlikte kullanılabilir (ör. Kitap \+ Takas \+ Az kullanılmış). • Fiyat aralığı filtresi yalnızca satış ilanlarına uygulanır. • Sonuç yoksa "Sonuç bulunamadı" mesajı gösterilir; "Filtreleri temizle" ile tüm ilanlara dönülür. |
| FR-25 | Kullanıcı ilana ders ismi ve akademik alan (fakülte \> bölüm, ör. Mühendislik \> Bilgisayar Mühendisliği ya da yalnızca Mühendislik) ekleyebilmeli; ilanlar ders ismi, fakülte ve bölüme göre aranabilmelidir. | Should | • Ders ismi ve akademik alan isteğe bağlıdır. • Fakülte ve bölüm sistemde tanımlı listeden seçilir; bölüm seçmeden yalnızca fakülte seçilebilir. • Ders ismiyle arama yapılabilir; fakülte ve bölüme göre filtrelenebilir. |
| FR-26 | Kullanıcı ilanları favorilere ekleyebilmelidir. | Must | • Kalp ikonuna basınca ilan favorilere eklenir, tekrar basınca çıkarılır. • Kullanıcı kendi ilanını favorilere ekleyemez. • Favoriler profilde ayrı bir listede görünür. • Silinen veya tamamlanan ilan favori listesinden kalkar. |
| FR-27 | Kullanıcı takas ilanına kendi ilanını önererek takas teklifi gönderebilmelidir. | Must | • "Takas teklif et" butonu yalnızca takas ilanlarında görünür, kullanıcının kendi ilanında görünmez. • Kullanıcı kendi yayındaki ilanlarından birini seçer; hiç ilanı yoksa önce ilan oluşturması gerektiği söylenir. • Aynı ilana bekleyen teklifi varken ikinci teklif gönderemez. • Teklif iki tarafın teklif listesinde "beklemede" olarak görünür. |
| FR-28 | İlan sahibi takas teklifini kabul veya reddedebilmeli; teklif sahibi beklemedeki teklifini iptal edebilmelidir. Kabul edilmiş bir teklifi, takas tamamlanmadan önce iki taraf da iptal edebilmelidir. | Must | • İlan sahibi gelen teklifleri, önerilen ilanla birlikte görür. • Kabul edilen teklif "kabul edildi" olur; aynı ilana gelmiş diğer bekleyen teklifler otomatik olarak "reddedildi" olur. • Teklif sahibi "beklemede" olan teklifini iptal edebilir. "Kabul edildi" durumundaki teklifi ise takas tamamlanmadan önce iki taraf da iptal edebilir. • Bir teklif kabul edilince, aynı ilanla verilmiş diğer bekleyen teklifler otomatik olarak iptal edilir. • Bir teklif kabul edildikten sonra iki ilan da yeni teklif alamaz ve yeni tekliflerde kullanılamaz. Kabul edilmiş teklif iptal edilirse iki ilan da yeniden yeni tekliflere açılır. • Her durum değişikliğinde karşı tarafa bildirim gider (FR-08). |
| FR-29 | Kullanıcı ilanı satıldı, takas edildi, verildi veya bulundu olarak tamamlayabilmelidir. | Must | • Yalnızca ilan sahibi, istediği zaman tamamlayabilir. • Durum ilan türüne göre gelir: satış → satıldı, takas → takas edildi, ücretsiz → verildi, aranıyor → bulundu. • Tamamlanan ilan listede ve aramada görünmez; sahibinin profilinde "tamamlandı" olarak kalır ve düzenlenemez. • Kabul edilmiş takas teklifi olan ilan tamamlanınca iki taraftaki ilan da "takas edildi" olur. • Satış veya ücretsiz ilanda ilan sahibi, ilan hakkında kendisiyle mesajlaşan kullanıcılar arasından karşı tarafı seçer (FR-06). Takasta karşı taraf, kabul edilen teklifi veren kullanıcıdır. Bu iki kullanıcı daha sonra birbirini değerlendirebilir (FR-07). |
| FR-30 | Kullanıcı ilan oluştururken teslim için buluşma yerini metin olarak yazabilmelidir. | Should | • Alan isteğe bağlıdır, en fazla 100 karakterdir (ör. "Mühendislik fakültesi kantini"). • Yazılan yer ilan detayında görünür. • Taraflar buluşmayı mesajlaşma (FR-06) üzerinden netleştirir. |
| FR-31 | Kaldırıldı (şikayet özelliği danışman görüşmesinde kapsam dışı bırakıldı; numara başka bir gereksinime verilmez). | \- | \- |
| FR-32 | Yönetici kullanıcıları ve ilanları yönetebilmelidir. | Must | • Yönetici ekranlarına yalnızca yönetici rolündeki hesaplar girebilir. • Yönetici kullanıcı listesini görür, bir kullanıcıyı askıya alabilir ve tekrar aktif edebilir. • Askıya alınan kullanıcı giriş yapamaz ve açık oturumuna devam edemez; ilanları listede görünmez. • Yönetici herhangi bir ilanı sebep seçerek (yasaklı ürün, spam veya tekrarlanan ilan, uygunsuz içerik, diğer) kaldırabilir; kaldırılan ilan listede görünmez ve sebep, sahibine giden bildirimde yazar. |
| FR-33 | Yönetici kategorileri ekleyip düzenleyebilmelidir. | Must | • Aynı isimde ikinci bir kategori eklenemez. • Eklenen kategori ilan formunda ve filtrelerde hemen görünür. • Kategori adı düzenlenince o kategorideki ilanlar yeni adla görünür. |
| FR-34 | Sistem varsayılan olarak desteklenen tüm üniversitelerin (Antalya'daki beş üniversite) ilanlarını göstermeli; kullanıcı ilanları bir veya birden fazla üniversiteye göre filtreleyebilmelidir. | Must | • Kullanıcı ilk açtığında desteklenen beş üniversitenin tüm ilanlarını görür. • Kullanıcı bir veya birden fazla üniversite seçerek filtreleyebilir; uygulama bu seçimi bir sonraki açılışta hatırlar. • Her ilan kartında ilanın üniversitesi görünür. |
| FR-35 | Kullanıcı ilanını "acil" olarak işaretleyebilmeli; kullanıcılar acil ilanları filtreleyebilmelidir. | Should | • Her ilan türü acil işaretlenebilir; kartta türle birlikte rozet görünür (Acil Aranıyor, Acil Satılık, Acil Takas, Acil Ücretsiz). • Acil ilanlar listede normal ilanların üstünde gösterilir. • Kullanıcı "Sadece acil ilanlar" filtresiyle arama yapabilir. • Kullanıcı acil etiketinin süresini kendisi seçer (1, 3 veya 7 gün); süre dolunca etiket otomatik kalkar, kullanıcı isterse tekrar işaretleyebilir. |

### **Yapay zekâ ve sürdürülebilirlik (Ada)**

| No | Gereksinim | Öncelik | Kabul kriterleri |
| :---- | :---- | :---- | :---- |
| FR-50 | Sistem ilan detayında benzer ilanları önermelidir. | Must | En çok 5 benzer ve yayındaki ilan aynı kategoriye göre önerilir. İlanın kendisi, sahibinin kendi ilanları ve yayında olmayan ilanlar sonuçlardan çıkarılır. Eşleşme yoksa boş sonuç gösterilir; ilan detay sayfası kullanılabilir kalır.  |
| FR-51 | Sistem yeniden kullanılan, takas edilen ve ücretsiz verilen ürün sayılarını tamamlanan işlemlerden hesaplayıp göstermelidir. | Must | Sayaçlar yalnızca tamamlanan satış, takas ve ücretsiz verme işlemlerinden hesaplanır. Üç işlem türü ayrı sayılır; bekleyen veya iptal edilmiş işlemler sayılmaz. Tamamlanan aynı işlem sayaçlara yalnızca bir kez yansır. Tamamlanan bir takas, iki tarafın profil sayacına 1'er, platform toplamına ise 2 ekler; çünkü iki ürün yeniden kullanılmış olur.  |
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
| NFR-06 | Gizlilik | Profilde telefon numarası gibi gereksiz kişisel bilgiler gösterilmemeli; kişisel veriler KVKK'ya \[7\] uygun bir aydınlatma metniyle işlenmelidir. Diğer kullanıcılar yalnızca ad, üniversite, bölüm, puan, yorumlar ve sürdürülebilirlik sayaçlarını görebilir; e-posta adresi gösterilmez. | Must | Postman ile başka bir kullanıcının profil bilgisi istenir, cevapta e-posta ve telefon bulunmaz. Kayıt ekranında KVKK aydınlatma metninin gösterildiği kontrol edilir. |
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
| K-03 | Ekip 4 kişiden oluşur ve her üyenin bir ana sorumluluk alanı vardır; Flutter uygulamasında iki üye çalışır. | 7.2 |
| K-04 | Ücretli sunucu kullanılmaz; sunucu bir ekip üyesinin dizüstü bilgisayarında çalışır. Test ve demo yalnızca Android cihazda yapılır. | NFR-13, 7.1 |
| K-05 | Üniversite bilgi sistemlerine erişim yoktur; öğrenci doğrulaması yalnızca e-posta alan adıyla yapılabilir. | FR-02, 1.2 |

### **Varsayımlar**

Doğru olduğu kabul edilen ve tasarımın dayandığı durumlar:

| No | Varsayım | İlgili |
| :---- | :---- | :---- |
| V-01 | Her öğrencinin aktif bir üniversite e-posta adresi vardır ve bu adrese gelen e-postalara erişebilir. | FR-01, FR-03 |
| V-02 | Desteklenen üniversitelerin e-posta alan adları ve şehirleri geliştirme ekibi tarafından veritabanına önceden eklenir; ilk sürümde Antalya'daki beş üniversite eklenir. | FR-02, FR-34 |
| V-03 | Teslim ve ödeme kampüste yüz yüze yapılır; taraflar buluşma yerini kendi aralarında belirler. | FR-30, 1.2 |
| V-04 | Kullanıcılar İngilizce arayüzü kullanabilecek düzeyde İngilizce bilir. | NFR-16 |
| V-05 | Test ve demo sırasında telefon ile sunucu aynı yerel ağdadır. | NFR-07, 7.1 |

### **Bağımlılıklar**

Sistemin çalışmak için ihtiyaç duyduğu dış parçalar (bağlantı ayrıntıları için bkz. 2.5):

| No | Bağımlılık | Çalışmazsa ne olur? | İlgili |
| :---- | :---- | :---- | :---- |
| B-01 | SMTP e-posta servisi (Nodemailer ile) | Doğrulama kodu gönderilemez, yeni kayıtlar tamamlanamaz. Mevcut kullanıcılar etkilenmez. | FR-03 |
| B-02 | Python yapay zekâ servisi (FastAPI) | Benzer ilan, kategori önerisi ve fotoğrafla arama çalışmaz. Temel işlevler etkilenmez. | FR-50, FR-52, FR-53, NFR-11 |
| B-03 | Önceden eğitilmiş CNN modeli (ör. ResNet), bu modeli çalıştıran PyTorch ve torchvision kütüphaneleri ve scikit-learn kütüphanesi | Yapay zekâ servisi öneri üretemez. | FR-50, FR-53 |
| B-04 | PostgreSQL veritabanı ve sunucudaki fotoğraf klasörü | Sistem veri okuyamaz ve yazamaz; uygulama kullanılamaz. | 7.1 |
| B-05 | Flutter SDK, Node.js ve GitHub | Geliştirme ve kod birleştirme yapılamaz. | NFR-13, NFR-14 |

## **2.5 Dış Arayüz ve Entegrasyon Gereksinimleri (Yaren)**

Bu bölüm, sistemin kullanıcıyla ve dış servislerle nasıl haberleştiğini tanımlar. Mobil uygulama yalnızca REST API ile konuşur; veritabanına, e-posta servisine ve yapay zekâ servisine yalnızca API erişir. Ayrıntılı uç nokta listesi 4\. bölümdeki API tanımlarında verilecektir.

| No | Tür | Gereksinim | İlgili |
| :---- | :---- | :---- | :---- |
| DA-01 | Kullanıcı arayüzü | Kullanıcılar sisteme Flutter ile geliştirilen mobil uygulamadan erişir. Uygulama Android ve iOS için tek kod tabanından üretilir; tüm arayüz metinleri İngilizcedir. Ekran tasarımları 5\. bölümde verilecektir. | NFR-13, NFR-16, 5 |
| DA-02 | Kullanıcı arayüzü | Yönetici işlemleri aynı mobil uygulamada, yalnızca admin rolündeki kullanıcılara görünen ekranlardan yapılır; ayrı bir web paneli yoktur. | FR-32, FR-33, NFR-03 |
| DA-03 | Yazılım arayüzü | E-posta servisi: API, Nodemailer ile bir SMTP sunucusuna bağlanır ve kayıt sırasında 6 haneli doğrulama kodunu gönderir. Gönderim başarısız olursa kullanıcıya hata gösterilir ve kodu yeniden isteyebilir. | FR-03, B-01 |
| DA-04 | Yazılım arayüzü | Yapay zekâ servisi: API, Python (FastAPI) servisine JSON ile HTTP isteği gönderir. Benzer ilan önerisinde görüntülenen ilanın ve aynı kategorideki yayındaki ilanların başlık ve açıklamaları, kategori önerisinde ilan başlığı ve güncel kategori adları, fotoğrafla aramada ise fotoğraf ve yayındaki ilanların kayıtlı görsel vektörleri gönderilir. Servis ilan kimlikleri ya da kategori adı döndürür. Bir ilan fotoğrafı yüklendiğinde servis fotoğrafın görsel vektörünü de hesaplar ve API bu vektörü veritabanına kaydeder. | FR-50, FR-52, FR-53, B-02 |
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
| SR-04 | Teslim kampüste elden yapılmalı, sistemde kargo seçeneği bulunmamalı ve platform Antalya'daki üniversitelerle sınırlı olmalıdır. | 11.6, 13.3 | Must | Uygulamada kargo seçeneği yoktur. Listelenen ilanların tümü Antalya'daki beş üniversiteden birine aittir. | FR-30, FR-34, 1.2 |
| SR-05 | Fotoğraflar sunucuya gönderilmeden önce cihazda küçültülmeli ve sıkıştırılmalıdır (uzun kenar en fazla 1280 piksel). | 12, 13 (dolaylı) | Should | 5 MB'lık bir JPG fotoğraf yüklendiğinde sunucuya kaydedilen dosyanın uzun kenarı 1280 pikseli, boyutu 1 MB'ı geçmez. | FR-21, NFR-08, MK-04 |
| SR-06 | Platform ücretsiz kalmalı; komisyon, ilan ücreti veya öne çıkarma ücreti alınmamalıdır. | 11 | Must | İlan verme, takas, mesajlaşma ve ilan tamamlama akışlarının hiçbir adımında ödeme istenmez. | NFR-15, K-01 |
| SR-07 | Yalnızca üniversite e-postası doğrulanmış kullanıcılar işlem yapabilmeli ve kişisel iletişim bilgileri diğer kullanıcılara gösterilmemelidir. | 11 | Must | FR-03 ve NFR-06'nın kabul kriterleri sağlanır: doğrulanmamış hesap ilan veremez ve mesaj gönderemez; başka kullanıcının profilinde e-posta ve telefon bulunmaz. | FR-02, FR-03, NFR-06 |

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
| Alternatif akış | 2a. Takas, ücretsiz veya aranıyor seçilirse fiyat alanı gizlenir. 2b. "Aranıyor" seçilirse fotoğraf isteğe bağlıdır; 6\. adım atlanabilir. 4a. Yapay zekâ servisi çalışmıyorsa öneri gösterilmez; öğrenci kategoriyi listeden seçer (FR-52, DA-09). 5a. Öğrenci ders ismi ve fakülte/bölüm ekler. 5b. Öğrenci buluşma yerini yazar. 5c. Öğrenci ilanı acil işaretler ve süresini (1, 3 veya 7 gün) seçer. |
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

#### **UC-28: Takas Teklifine Yanıt Ver (Respond to Exchange Offer)**

| Alan | İçerik |
| :---- | :---- |
| Aktör | Öğrenci (ilan sahibi); öğrenci (teklif veren) |
| İlgili gereksinim | FR-28, FR-08 |
| Ön koşul | Öğrenci giriş yapmış ve takas ilanlarından birine gelmiş "beklemede" bir teklif var. |
| Tetikleyici | İlan sahibi gelen teklifler listesini açar. |
| Ana akış | 1\. Sistem gelen teklifleri önerilen ilanlarla birlikte gösterir.2\. İlan sahibi bir teklifte "Kabul et"i seçer.3\. Sistem teklifi "kabul edildi" yapar.4\. Sistem aynı ilana gelen diğer bekleyen teklifleri "reddedildi" yapar.5\. Sistem aynı önerilen ilanla verilmiş diğer bekleyen teklifleri iptal eder.6\. Sistem her durum değişikliğini karşı tarafa bildirir.7\. Taraflar buluşmayı mesajlaşarak ayarlar. |
| Alternatif akış | 2a. İlan sahibi "Reddet"i seçer. Teklif "reddedildi" olur ve teklif veren bildirim alır.2b. İlan sahibi yanıt vermeden önce teklif veren teklifi iptal eder. Teklif "iptal edildi" olur ve ilan sahibi bildirim alır.7a. Takas tamamlanmadan önce taraflardan biri kabul edilmiş teklifi iptal eder. Teklif "iptal edildi" olur, karşı taraf bildirim alır ve iki ilan da yeniden yeni tekliflere açılır. |
| İstisnalar | 2c. Teklif reddedilmiş veya iptal edilmişse ya da takas tamamlanmışsa teklif iptal edilemez. |
| Son koşul | Teklif "kabul edildi", "reddedildi" veya "iptal edildi" durumunda ve karşı taraf bilgilendirilmiş. Buluşmadan sonra ilan tamamlanır (FR-29). Teklif kabul edilmiş durumdayken iki ilan da yeni teklif alamaz ve yeni tekliflerde kullanılamaz. |

#### **UC-32: Kullanıcıları ve İlanları Yönet (Manage Users & Listings)**

| Alan | İçerik |
| :---- | :---- |
| Aktör | Yönetici |
| İlgili gereksinim | FR-32, NFR-03 |
| Ön koşul | Yönetici, yönetici rolüne sahip bir hesapla giriş yapmış. |
| Tetikleyici | Yönetici admin panelini açar. |
| Ana akış | 1\. Sistem paneli gösterir (Kullanıcılar, İlanlar, Kategoriler). 2\. Yönetici "Kullanıcılar"ı seçer; sistem listeyi ad, e-posta, üniversite ve durum bilgisiyle gösterir. 3\. Yönetici bir kullanıcıyı arar ve seçer. 4\. Yönetici "Askıya al"a basar. 5\. Sistem onay ister. 6\. Yönetici onaylar. 7\. Sistem kullanıcıyı "askıda" yapar ve ilanlarını listeden gizler. 8\. Kullanıcı listede "askıda" olarak görünür. |
| Alternatif akış | 4a. Kullanıcı zaten askıdaysa yönetici "Aktif et"e basar; kullanıcının ilanları tekrar görünür. 2a. Yönetici "İlanlar"ı seçer, bir ilanı bulur ve "Kaldır"a basar. Sistem kaldırma sebebini sorar (yasaklı ürün, spam veya tekrarlanan ilan, uygunsuz içerik, diğer). Yönetici sebebi seçip onaylar; sistem ilanı gizler ve sebebi içeren bir bildirimi ilan sahibine gönderir. |
| İstisnalar | 1a. Yönetici olmayan bir hesap panele girmeye çalışırsa erişim reddedilir. 4b. Yönetici kendi hesabını askıya alamaz. 6a. Yönetici onayı iptal ederse hiçbir değişiklik yapılmaz. |
| Son koşul | Kullanıcının ya da ilanın durumu güncellenmiş ve değişiklik hemen geçerli. |

### 

### 

### **Yapay zekâ (Ada)**

*UC-50: Benzer İlanları Görüntüle*

| *Alan* | *İçerik* |
| :---- | :---- |
| *Aktör* | *Öğrenci (birincil); RECAMPUS öneri servisi (ikincil).* |
| *İlgili gereksinim* | *FR-50* |
| *Ön koşul* | *Öğrenci giriş yapmıştır; görüntülenen ilan yayındadır.* |
| *Tetikleyici* | *Öğrenci ilan detayını açar.* |
| *Ana akış* | *1\. Sistem ilan bilgilerini ve kategori bilgisini alır. 2\. Öneri servisine ilanın ve aynı kategorideki yayındaki ilanların başlık ve açıklamalarını gönderir. 3\. Servis aynı kategori ve metin benzerliğine göre aday ilanları sıralar. 4\. En çok 5 uygun, yayındaki ilan “Benzer ilanlar” bölümünde gösterilir. 5\. Öğrenci seçtiği ilanın detayını açar.* |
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
| *Ana akış* | *1\. Sistem kamerayla çekim veya galeriden seçim seçeneklerini gösterir. 2\. Öğrenci ürün görseli seçer. 3\. Sistem dosya türünü ve boyutunu doğrular. 4\. API, görseli ve yayındaki ilanların kayıtlı görsel vektörlerini arama servisine gönderir. 5\. Servis önceden hesaplanmış görsel özellikleriyle benzer ilanları karşılaştırır. 6\. En çok 10 yayındaki benzer ilan gösterilir. 7\. Öğrenci bir sonucu açar.* |
| *Alternatif akış* | *1a. Öğrenci kamera yerine galeriden görsel seçer. 6a. Eşleşme yoksa yeni arama veya metinle arama seçeneği sunulur.* |
| *İstisnalar* | *2a. Seçim iptal edilirse arama başlamaz. 3a. Desteklenmeyen dosya veya boyutta açıklayıcı hata gösterilir. 4a. Servis 3 saniyede yanıt vermezse hata/yeniden deneme seçeneği gösterilir; diğer işlevler çalışır.* |
| *Son koşul* | *Benzer ilan sonuçları gösterilmiştir, eşleşme bulunmadığı belirtilmiştir veya arama güvenli biçimde sonlandırılmıştır.* |

## **3.3 Activity Diyagramları (Pınar, Şevval)**

![kayit-activity](gorseller/kayit-activity.png)

***Şekil 3.2: Kayıt ve Üniversite E-posta Doğrulama Aktivite Diyagramı***  
Bu diyagram, öğrencinin kayıt formunu doldurmasından üniversite e-posta alan adı doğrulamasına, tek kullanımlık doğrulama kodunun onaylanmasına ve hesabın aktif edilmesine kadar geçen iş akışını Öğrenci ve Sistem kulvarları (swimlanes) arasında göstermektedir.   
![create-listing-activity](gorseller/create-listing-activity.png)

***Şekil 3.3: Create Listing (UC-20) activity diyagramı***  
Diyagram, öğrencinin ilan oluşturma akışını öğrenci, sistem ve yapay zekâ servisi kulvarlarında gösterir. Sistem başlığa göre kategori önerir. Servis yanıt vermezse öğrenci kategoriyi listeden seçer (FR-52, DA-09). Zorunlu alanlar eksikse ilan kaydedilmez ve öğrenci formu düzelterek tekrar yayınlar.

![exchange-offer-activity](gorseller/exchange-offer-activity.png)

***Şekil 3.4: Exchange Offer (UC-27, UC-28) activity diyagramı***  
Diyagram, takas teklifinin gönderilmesinden ilanların "takas edildi" olarak tamamlanmasına kadar olan akışı teklif veren, sistem ve ilan sahibi kulvarlarında gösterir. Sistem, teklif verenin yayında ilanı olmadığında ya da aynı ilana bekleyen bir teklifi olduğunda teklifi reddeder. İlan sahibi teklifi kabul ettiğinde aynı ilana gelen diğer bekleyen teklifler otomatik olarak reddedilir; teklif verenin aynı ilanla başka ilanlara verdiği bekleyen teklifler ise iptal edilir.

# **4\. Yazılım Tasarım Dokümanı (SDD)**

## **4.1 Sistem Mimarisi ve Mimari Kararlar (Yaren)**

RECAMPUS, istemci–sunucu yapısında üç katmandan oluşur: Flutter mobil uygulama, NestJS REST API ve PostgreSQL veritabanı. Yapay zekâ özellikleri ayrı bir Python servisinde çalışır. Şekil 4.1 bu parçaları ve aralarındaki bağlantıları gösterir; diyagram etiketleri İngilizcedir.

![system-architecture](gorseller/system-architecture.png)

***Şekil 4.1: RECAMPUS System Architecture***  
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
| Listings | İlan oluşturma, düzenleme, silme, listeleme, arama ve filtre, ders/fakülte etiketi, kategori listesi, favori, ilanı tamamlama, buluşma yeri, üniversite filtresi, acil işareti | Listing, ListingImage, Category, Favorite | FR-20–26, FR-29, FR-30, FR-34, FR-35 |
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

***![create-listing-sequence](gorseller/create-listing-sequence.png)***  
***Şekil 4.3: Create Listing (UC-20) sequence diyagramı***  
   Diyagram, öğrencinin ilan oluşturma isteğinin mobil uygulama, API, yapay zekâ servisi ve veritabanı arasında hangi sırayla işlendiğini gösterir. Öğrenci başlığı girdiğinde API yapay zekâ servisinden kategori önerisi ister (FR-52); servis 3 saniye içinde yanıt vermezse öğrenciye kategori listesi gösterilir ve akış devam eder (FR-52, DA-09). "Yayınla" isteğinde API alanları ve fotoğrafları doğrular (FR-20, FR-21). Doğrulama başarılıysa fotoğraflar sunucudaki klasöre kaydedilir ve ilan "yayında" durumunda veritabanına eklenir; başarısızsa 400 hatası döner ve form verileri korunur.

***![exchange-offer-sequence](gorseller/exchange-offer-sequence.png)***  
***Şekil 4.4: Send Exchange Offer (UC-27) sequence diyagramı***  
   Diyagram, takas teklifinin gönderilmesini gösterir. Uygulama önce öğrencinin yayındaki ilanlarını getirir; öğrencinin yayında ilanı yoksa önce ilan oluşturması istenir (FR-27). Teklif gönderildiğinde API, ilanın hâlâ yayında olduğunu ve öğrencinin bu ilana bekleyen bir teklifi olmadığını kontrol eder. Kontroller başarılıysa teklif "beklemede" durumunda kaydedilir ve ilan sahibi için bildirim oluşturulur (FR-08); başarısızsa 409 hatası döner. Teklifin kabul veya reddedilmesi UC-28 kapsamındadır.

**![image-search-sequence](gorseller/image-search-sequence.png)**  
***Şekil 4.5: Fotoğrafla ürün arama (UC-53) sequence diyagramı.***  
   Öğrenci bir ürün fotoğrafı seçtiğinde mobil uygulama dosya türünü ve boyutunu doğrular, ardından fotoğrafı JWT ile API’ye gönderir. API, yayındaki ilanların görsel vektörlerini alır; Python yapay zekâ servisi önceden eğitilmiş ResNet ile fotoğrafı vektöre çevirip cosine similarity kullanarak en fazla 10 eşleşmeyi sıralar. Eşleşme bulunmazsa boş sonuç ve metin arama seçeneği gösterilir; servis yanıt vermez veya 3 saniyeyi aşarsa yeniden deneme/metin arama sunulur ve temel uygulama işlevleri kullanılabilir kalır (FR-53, NFR-11).

![login-sequence](gorseller/login-sequence.png)  
**Şekil 4.6: Login (FR-04) Sequence Diyagramı.** Bu diyagram, öğrencinin e-posta ve şifresiyle giriş yapma sürecinde Mobil Uygulama (`Mobile App`), NestJS API ve PostgreSQL Veritabanı arasındaki mesajlaşma sırasını göstermektedir (FR-04). Bilgiler doğrulandığında 24 saat geçerli JWT oturum anahtarı döndürülür (NFR-02); hatalı şifre durumunda `401 Unauthorized`, art arda 5 hatalı deneme aşıldığında ise `429 Too Many Requests` yanıtı ile 15 dakikalık geçici kısıtlama uygulanır (NFR-05). 

## **4.4 Veritabanı Tasarımı ve ER Diyagramı**

***![er-diagram](gorseller/er-diagram.png)***

***Şekil 4.7. RECAMPUS ER diyagramı***

Diyagram, RECAMPUS veritabanındaki temel varlıkları ve ilişkileri Chen gösterimiyle gösterir: varlıklar dikdörtgen, nitelikler elips, ilişkiler eşkenar dörtgen olarak çizilmiş ve her ilişkinin çokluğu çizgilerin üzerine yazılmıştır (1 veya N). Bir kullanıcı tek bir üniversiteye bağlıdır ve birden çok ilan oluşturabilir; her ilan bir kategoriye aittir ve bir veya daha fazla fotoğrafı vardır. Takas teklifi iki ilanı birbirine bağlar: hedef ilan ve teklif verenin önerdiği ilan. "Completed with" ilişkisi, satış veya ücretsiz ilan tamamlanırken ilan sahibinin seçtiği karşı tarafı saklar (FR-29). "Reviewed in" ilişkisi ise her değerlendirmeyi tamamlanan işlemin ilanına bağlar; böylece iki taraf birbirini yalnızca bir kez değerlendirebilir (FR-07).

| Tablo / sınıf | PK, FK ve temel alanlar | Önemli kısıtlar |
| ----- | ----- | ----- |
| **UNIVERSITIES (University)** | PK: id name, email\_domain, city | email\_domain benzersiz olmalıdır; kullanıcı e-postasının üniversite alan adıyla eşleşmesini sağlar. |
| **USERS (User)** | PK: id FK: university\_id → UNIVERSITIES.id email, password\_hash, full\_name, faculty, department, profile\_photo, role, account\_status, email\_verified | email benzersiz olmalıdır ve üniversite alan adı doğrulanmalıdır. role: student/admin; account\_status: active/suspended. |
| **CATEGORIES (Category)** | PK: id name | Kategori adı benzersiz olmalıdır (FR-33). |
| **LISTINGS (Listing)** | PK: id FK: user\_id → USERS.id; category\_id → CATEGORIES.id; completed\_with\_user\_id → USERS.id (isteğe bağlı) title, description, listing\_type, status, product\_condition, price, course\_name, faculty, department, meeting\_place, is\_urgent, urgent\_until, created\_at | listing\_type: sale/exchange/free/wanted. status: active/sold/exchanged/given/found/removed/deleted; “aranıyor” ilanı bulunduğunda found olur. Fiyat yalnızca sale için zorunludur. meeting\_place isteğe bağlı, en çok 100 karakterlik serbest metindir. Acil süre 1, 3 veya 7 gündür. Silinen ilan "deleted" durumuyla tabloda kalır; böylece ilana ait teklifler, sohbetler ve değerlendirmeler geçerliliğini korur. Tamamlanan ilanlar silinemez, bu yüzden sayaçlar değişmez (FR-22, FR-51). completed\_with\_user\_id, satış veya ücretsiz ilan tamamlanırken ilan sahibinin seçtiği karşı tarafı saklar. Takasta karşı tarafı kabul edilen teklif belirler (FR-29). |
| **LISTING\_IMAGES (ListingImage)** | PK: id FK: listing\_id → LISTINGS.id image\_path, image\_vector | Normal ilanlarda 1–5 fotoğraf; wanted ilanında fotoğraf isteğe bağlıdır. JPG/PNG, fotoğraf başına en çok 5 MB; ilk fotoğraf kapak olur (FR-21). image\_vector, fotoğraf yüklendiğinde yapay zekâ servisi tarafından hesaplanır ve fotoğrafla aramada kullanılır (FR-53); servis yanıt vermezse boş kalır. |
| **FAVORITES (Favorite)** | PK: id FK: user\_id → USERS.id; listing\_id → LISTINGS.id | Aynı kullanıcı-ilan çifti bir kez tutulur. Kullanıcı kendi ilanını favorileyemez; silinen veya tamamlanan ilan favorilerden çıkar (FR-26). |
| **CONVERSATIONS (Conversation)** | PK: id FK: listing\_id → LISTINGS.id; buyer\_id, seller\_id → USERS.id | Sohbet bir ilan ve iki kullanıcı arasındadır. Kendi ilanına mesaj gönderilemez; aynı ilan için mevcut sohbet yeniden kullanılır (FR-06). |
| **MESSAGES (Message)** | PK: id FK: conversation\_id → CONVERSATIONS.id; sender\_id → USERS.id message\_text, is\_read, created\_at | Boş mesaj kaydedilmez; mesaj gönderen ve zaman damgası ile saklanır (FR-06). is\_read alanı alıcı sohbeti açtığında true olur; Messages ekranındaki okunmamış mesaj göstergesi bu alandan hesaplanır. |
| **EXCHANGE\_OFFERS (ExchangeOffer)** | PK: id FK: listing\_id → hedef LISTINGS.id; offered\_listing\_id → önerilen LISTINGS.id; offerer\_id → USERS.id status, created\_at | status: pending/accepted/rejected/cancelled. Hedef ilan aktif bir takas ilanı olmalıdır; aynı hedef ilana ikinci bekleyen teklif gönderilemez (FR-27–28). Bir teklif kabul edilmiş durumdayken iki ilanı da yeni teklif alamaz ve yeni tekliflerde kullanılamaz (FR-28). |
| **REVIEWS (Review)** | PK: id FK: listing\_id → LISTINGS.id; reviewer\_id, reviewee\_id → USERS.id rating, comment | Yalnızca tamamlanmış satış, takas veya ücretsiz verme için değerlendirme yapılır. Değerlendiren ve değerlendirilen, o işlemin iki tarafı olmalıdır (FR-29). rating zorunlu ve 1–5; comment isteğe bağlıdır. Aynı kullanıcı aynı ilan için yalnızca bir kez değerlendirme yapabilir; (reviewer\_id, listing\_id) çifti benzersizdir (FR-07). |
| **NOTIFICATIONS (Notification)** | PK: id FK: user\_id → USERS.id notification\_type, message, is\_read, created\_at | Yeni mesaj, teklif, teklif/durum değişikliği veya yönetici işlemi için uygulama içi bildirim saklanır; kullanıcı bildirimi okundu olarak işaretleyebilir (FR-08). |

## **Tablo 4.1: ER diyagramını tamamlayan tablo alanları ve kısıtlar**

Tablo 4.1, ER diyagramını tamamlar. ER sütun adları snake\_case, class diagramındaki property adları camelCase’tir (ör. email\_domain / emailDomain); varlık adları class diagramındaki sınıf adlarıyla eşleştirilmiştir.

## **4.5 Yapay Zekâ Özelliklerinin Çalışma Yöntemi**

Üç özelliğin nasıl çalışacağı adım adım açıklanmıştır:

| Özellik | Yöntem |
| :---- | :---- |
| Benzer ilan önerisi | İlan başlığı ve açıklaması TF-IDF \[8\] ile vektöre çevrilir. Sistem cosine similarity \[9\] ile aynı kategorideki en benzer, yayındaki ilanları sıralar. |
| Otomatik kategori önerisi | İlan başlığı kategori adlarıyla eşleştirilir. En uygun kategori önerilir; öğrenci kabul edebilir veya başka kategori seçebilir. |
| Fotoğrafla ürün arama | Fotoğraf, önceden eğitilmiş bir CNN (ör. ResNet \[10\]) ile özellik vektörüne çevrilir ve ilan görsellerinin vektörleriyle cosine similarity kullanılarak karşılaştırılır. Modeli yeniden eğitmek gerekmez. |

Yapay zekâ servisi çalışmadığında temel uygulama işlevleri çalışmaya devam eder (NFR-11).

## **4.6 API Tanımları (Yaren)**

Mobil uygulama sunucuyla yalnızca aşağıdaki REST endpoint'leri üzerinden haberleşir (DA-06). İstek ve yanıtlar JSON formatındadır; fotoğraflar multipart/form-data ile gönderilir. "Auth: Yes" olan isteklerde JWT, Authorization: Bearer başlığında gönderilir (DA-07); "Admin" olanlar yalnızca admin rolüne açıktır (NFR-03). Endpoint'ler 4.2'deki modüllere göre gruplanmıştır. Hatalar tek tip formatta döner (NFR-12, bkz. 4.7).

### 

### 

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
| Users | POST | /reviews | Tamamlanan işlem için puan ve yorum verir; yalnızca işlemin iki tarafı birbirini değerlendirebilir | Yes | FR-07 |
| Listings | GET | /listings | İlanları filtreyle listeler (tür, kategori, fiyat, durum, üniversite (birden fazla seçilebilir), ders, fakülte, acil, sayfa) | Yes | FR-23, FR-24, FR-25, FR-34, FR-35 |
| Listings | GET | /listings/:id | İlan detayı | Yes | FR-23 |
| Listings | POST | /listings | Yeni ilan oluşturur (1–5 fotoğraf) | Yes | FR-20, FR-21, FR-30, FR-35 |
| Listings | PATCH | /listings/:id | İlanı düzenler (yalnızca sahibi) | Yes | FR-22 |
| Listings | DELETE | /listings/:id | İlanı siler, bekleyen teklifleri iptal eder | Yes | FR-22 |
| Listings | PATCH | /listings/:id/status | İlanı tamamlar: sold / exchanged / given / found; satış veya ücretsiz ilanda istek karşı tarafı da içerir | Yes | FR-29 |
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
| API → AI Service | POST | /image-vector | Yüklenen ilan fotoğrafının görsel vektörü | FR-53 |

### **Örnek 1: Giriş (POST /auth/login)**

`// Request`  
`{ "email": "ayse.yilmaz@std.antalya.edu.tr", "password": "********" }`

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
* **Token kontrolü:** 4.6'da kimlik doğrulama gerektiren tüm endpoint'ler bir JWT guard'ından geçer. Token kullanıcının kimliğini ve rolünü taşır. Guard token'ı doğruladıktan sonra hesabın durumunu veritabanından kontrol eder ve askıya alınmış hesaplardan gelen istekleri 401 hatasıyla reddeder; böylece askıya alma hemen geçerli olur (FR-32). Ardından kullanıcıyı isteğe ekler; servisler kullanıcı bilgisini oradan alır (NFR-02, MK-03).  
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
* **Veritabanı indeksleri:** İlanları filtreleme ve sıralamada sık kullanılan status, category\_id, listing\_type ve created\_at alanlarına sorguları hızlandırmak için indeks eklenir. Gereksiz indekslerden kaçınılır (NFR-07).  
* **Yapay zekâ zaman aşımı:** Yapay zekâ istekleri en fazla 3 saniye bekletilir. Bu süre aşılırsa istek sonlandırılır; ilan listeleme ve arama gibi diğer işlevler çalışmayı sürdürür (NFR-11).  
  


# **5\. Kullanıcı Arayüzü Tasarımı**

## **5.1 Wireframe'ler (Pınar, Şevval)**

Bu bölümde uygulamanın ana ekranlarının wireframe'leri yer almaktadır. Wireframe'ler Figma'da, 360×800 piksellik Android ekran boyutunda, gri tonlar ve tek bir vurgu rengiyle hazırlanmıştır. Ekranlarda tekrar eden parçalar (ilan kartı, alt menü, üst bar, buton, giriş kutusu ve rozetler) ortak bileşen olarak tasarlandığı için tüm ekranlar tutarlı görünür. Fotoğraflar gri kutularla temsil edilmiştir ve tüm ekran metinleri İngilizcedir (NFR-16).

![wf-1-home-listing-detail](gorseller/wf-1-home-listing-detail.png)  
Şekil 5.1: Ana sayfa ve ilan detayı (alıcı ve ilan sahibi görünümü)  
Ana sayfada ilanlar iki sütunlu kartlarla listelenir ve acil ilanlar kırmızı rozetle en üstte gösterilir (FR-23, FR-35). Arama kutusundaki kamera ikonu fotoğrafla aramayı açar (FR-53); "Universities" filtresiyle bir veya birden fazla üniversite seçilebilir (FR-34). İlan detayında alıcı ilan sahibine mesaj gönderebilir, ilanı favorilere ekleyebilir ve benzer ilanları görebilir (FR-06, FR-26, FR-50); takas ilanlarında buton çubuğuna "Offer Exchange" eklenir (FR-27). İlan sahibi aynı sayfada ilanını düzenleyebilir, silebilir ve türüne göre tamamlayabilir (FR-22, FR-29).

![wf-2-create-listing](gorseller/wf-2-create-listing.png)  
Şekil 5.2: İlan oluşturma ve düzenleme formu  
Form ilan türü seçimiyle başlar (FR-20); fiyat alanı yalnızca satış ilanlarında görünür. Kullanıcı en fazla 5 fotoğraf ekler (FR-21) ve başlığı girdiğinde sistem kategori önerir (FR-52). Ders ismi ve akademik alan isteğe bağlıdır (FR-25), buluşma yeri ise serbest metin olarak girilir (FR-30). İlan acil olarak işaretlenip 1, 3 veya 7 günlük süre seçilebilir (FR-35). Aynı form "Edit" ile açıldığında alanlar dolu gelir ve buton "Save changes" olur (FR-22).

![wf-3-search](gorseller/wf-3-search.png)  
Şekil 5.3: Arama sonuçları, filtreler ve fotoğrafla arama  
Kullanıcı anahtar kelimeyle arama yapar; uygulanan filtreler sonuçların üstünde çip olarak görünür ve tek dokunuşla kaldırılabilir (FR-24). Filtre ekranında üniversite (çoklu seçim, FR-34), ilan türü, kategori, ürün durumu, fiyat aralığı (yalnızca satış ilanları), fakülte ve bölüm (FR-25) ile acil ilan filtresi (FR-35) bulunur. Fotoğrafla aramada kullanıcı kameradan ya da galeriden görsel seçer ve en fazla 10 benzer ilan listelenir (FR-53).

![wf-4-my-listings-exchange](gorseller/wf-4-my-listings-exchange.png)  
Şekil 5.4: İlanlarım, takas teklifi gönderme ve gelen teklifler  
"My listings" ekranında her ilanın türüne uygun bir tamamlama butonu bulunur: Mark as Sold, Mark as Exchanged, Mark as Found veya Mark as Given (FR-29). Kullanıcı takas teklifi gönderirken kendi aktif ilanlarından birini seçer (FR-27). Gelen teklifler kabul veya reddedilebilir; bir teklif kabul edildiğinde aynı ilana gelen diğer bekleyen teklifler otomatik olarak reddedilir (FR-28). Gönderilen bekleyen teklifler "Sent" sekmesinden iptal edilebilir. Kabul edilmiş bir teklifi, takas tamamlanana kadar iki taraf da iptal edebilir (FR-28).

![wf-5-admin](gorseller/wf-5-admin.png)  
Şekil 5.5: Yönetici paneli: kullanıcılar, ilan kaldırma ve kategoriler  
Yönetici paneli, admin rolündeki kullanıcıya Profile ekranından açılır (DA-02). Yönetici kullanıcıları askıya alabilir, ilanları sebep belirterek kaldırabilir ve kategorileri yönetebilir (FR-32, FR-33). Geri alınamayan işlemler kırmızı butonla ve onay penceresiyle yapılır; yönetici kendi hesabını askıya alamaz ve aynı isimde ikinci bir kategori eklenemez.

![wf-6-auth](gorseller/wf-6-auth.png)

**Şekil 5.6:** Kimlik doğrulama ve kayıt süreci tel kafes (wireframe) tasarımları: *Log in* (Giriş Yap), *Sign up* (Kayıt Ol) ve *Verify email* (E-posta Doğrula) ekranları.

Şekil 5.6, platforma erişimi yalnızca üniversite e-postası doğrulanmış kullanıcılarla sınırlandırmak amacıyla tasarlanan kimlik doğrulama ve kayıt akışını göstermektedir (**FR-01**–**FR-04**). *Log in* ekranı, kurumsal e-posta adresi ve parola ile oturum açma işlemini sağlar (**FR-04**). *Sign up* ekranı; kullanıcının ad-soyad bilgisini, desteklenen üniversitelere ait e-posta adresini (FR-02), fakülte ve bölüm seçimlerini (FR-01) ve açık KVKK Aydınlatma Metni onayını (**NFR-06**) toplar. Kayıt işleminin ardından *Verify email* ekranı, kurumsal e-posta adresine gönderilen ve belirli bir süre geçerli olan 6 haneli tek kullanımlık doğrulama kodu aracılığıyla hesap sahipliğini doğrular (**FR-03**).

![wf-7-profile](gorseller/wf-7-profile.png)

**Şekil 5.7:** Kullanıcı profili yönetimi tel kafes tasarımları: *Profile* (Profil) ve *Edit Profile* (Profili Düzenle) ekranları.

Şekil 5.7, kullanıcı profili yönetimi gereksinimlerini karşılayan arayüz görünümlerini sunmaktadır (**FR-05**). *Profile ekranında öğrencinin bölüm bilgisi, doğrulanmış üniversite öğrencisi rozeti, ortalama puan ve yorum sayısı (FR-07), satılan, takas edilen ve ücretsiz verilen ürün sayaçları (FR-51) ile aktif ilanlar ve tamamlanan ilanları birbirinden ayıran sekmeli yapı yer almaktadır.* *Edit Profile* ekranında kullanıcı profil fotoğrafını ve sistemde tanımlı listeden fakülte ve bölüm bilgisini güncelleyebilir. Üniversite e-postası ve üniversite bilgisi kayıt sırasında doğrulandığı için salt okunurdur ve değiştirilemez.

![wf-8-messaging-notifications](gorseller/wf-8-messaging-notifications.png)

**Şekil 5.8:** Uygulama içi mesajlaşma ve bildirim tel kafes tasarımları: *Messages* (Mesajlar), *Chat* (Sohbet) ve *Notifications* (Bildirimler) ekranları.

Şekil 5.8, uygulama içi iletişim ve uyarı arayüzlerini göstermektedir (**FR-06**, **FR-08**). *Messages* ekranı, alıcı ve satıcı arasındaki aktif sohbetleri son mesaj önizlemeleri, zaman damgaları ve okunmamış mesaj göstergeleriyle listeler (**FR-06**). Bir sohbet dizisi seçildiğinde açılan *Chat* ekranı, öğrencilerin kampüs içi buluşma planlarken işlem bağlamını kaybetmemesi için ilgili ilanın özet şeridini sohbetin üst kısmına sabitler (**FR-06**). Son olarak *Notifications* ekranı; gelen yeni mesajlar, takas teklifi güncellemeleri ve yönetici tarafından kaldırılan ilanlarla ilgili bildirimleri okunma durumlarıyla birlikte listeler (**FR-08**).

## **5.2 Navigasyon Yapısı (Şevval)**

![navigation-map](gorseller/navigation-map.png)  
**Şekil 5.9: RECAMPUS Uygulama Navigasyon Yapısı.** Bu diyagram, açılış ve kimlik doğrulama ekranlarından ana alt gezinme çubuğuna (Bottom Navigation Bar) geçişi ve uygulama içerisindeki tüm temel ekranlar arasındaki yönlendirme akışını göstermektedir. Yönetici paneline (`Admin Panel`) erişim yalnızca `admin` rolüne sahip hesaplar için görünür kılınmıştır (NFR-03). 

## **5.3 UI/UX Tasarım Kararları (Şevval)**

RECAMPUS arayüzü tasarlanırken öğrencilerin ilanlara en az dokunuşla ulaşması, kişisel verilerin korunması ve tüm ekranlarda tutarlı bir deneyim sunulması hedeflenmiştir. Alınan temel UI/UX kararları ve gerekçeleri Tablo 5.1'de özetlenmiştir.

**Tablo 5.1: RECAMPUS UI/UX Tasarım Kararları ve Gerekçeleri**

| Tasarım Kararı | Gerekçe | İlgili Gereksinim |
| :---- | :---- | :---- |
| **5 sekmeli alt gezinme çubuğu (Bottom Navigation)** | Ana sayfa, arama, ilan ekleme, mesajlar ve profil gibi en sık kullanılan ekranlara tek dokunuşla erişim sağlanır. | NFR-09 |
| **Ortada vurgulu "+" (İlan Ver) butonu** | Platformun temel eylemi olan ilan oluşturma sürecini öne çıkarır ve yeni kullanıcının 3 dakikanın altında ilk ilanını vermesini destekler. | FR-20, NFR-09 |
| **Otomatik doldurulan kategori önerisi** | İlan başlığı girildiğinde yapay zekâ önerisi seçili gelir; kullanıcı isterse tek dokunuşla değiştirebilir. Form doldurma süresi kısalır. | FR-52, NFR-09 |
| **İlan kartlarında kırmızı "Acil" rozeti ve üstte gösterim** | Acil satılık, takas veya aranıyor ilanlarının listede hemen fark edilmesini ve hızlı sonuç alınmasını sağlar. | FR-35 |
| **Kayıtta KVKK metni ve gizlilik odaklı profil** | Telefon numarası, açık adres ve e-posta adresi diğer kullanıcılara gösterilmez; yalnızca üniversite, fakülte/bölüm, puan ve sürdürülebilirlik sayaçları sunulur. | FR-05, NFR-06 |
| **Bölüm seçimi için hiyerarşik liste (Fakülte → Bölüm)** | Kullanıcının serbest metin yazarken yapabileceği yazım hatalarını önler ve fakülte/bölüm bazlı filtrelemenin tutarlı çalışmasını sağlar. | FR-01, FR-25 |
| **Yönlendirici hata ve boş durum mesajları** | Hatalı giriş, eşleşme bulunamaması veya ağ kesintisi gibi durumlarda kullanıcıya ne yapması gerektiğini açıkça söyleyen İngilizce mesajlar gösterilir. | NFR-10, NFR-16 |

# **6\. Test ve Doğrulama Planı**

## **6.1 Test Stratejisi (Ada)**

| Test türü | Kapsam | Araç | Sorumlu |
| ----- | ----- | ----- | ----- |
| Birim testi | Mobil uygulamadaki birimler ve arayüz mantığı | Flutter test | İlgili mobil geliştirici |
| Birim testi | NestJS API modülleri, servisler ve doğrulama kuralları | Jest | İlgili backend geliştirici |
| Birim testi | Python yapay zekâ servisindeki fonksiyonlar ve sonuçlar | pytest | İlgili yapay zekâ geliştirici |
| Entegrasyon testi | API uç noktalarının istek ve yanıtları; servislerin API ile haberleşmesi | Postman | Backend geliştirici |
| Sistem testi | Kayıt, giriş, ilan oluşturma ve arama gibi uçtan uca akışlar | Postman ve mobil uygulamada elle kontrol | Proje ekibi |

## **6.2 Test Case'leri (Herkes)**

### **Kimlik, profil, iletişim (Şevval)** 

Aşağıdaki test case'ler FR-01–08 için 2.2'deki kabul kriterlerinden türetilmiştir. Test ID'ler `TC-[FR]-[sıra]` biçimindedir. 

| Test ID | Related FR | Description | Preconditions | Steps | Expected result |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **TC-01-01** | FR-01 | Geçerli bilgilerle kayıt olma | Kullanıcı kayıt ekranında | 1\. Ad-soyad, geçerli üniversite e-postası, fakülte, bölüm ve 8 karakterli şifre gir. 2\. KVKK aydınlatma metninin okunduğunu belirten kutuyu işaretle ve "Sign Up"a dokun. | Hesap "doğrulanmamış" durumda kaydedilir, şifre bcrypt ile hash'lenir ve doğrulama kodu ekranı açılır. |
| **TC-01-02** | FR-01 | Eksik alan veya kısa şifreyle kayıt olmaya çalışma | Kullanıcı kayıt ekranında | 1\. Ad-soyadı boş bırak ve şifreye 5 karakter gir. 2\. "Sign Up"a dokun. | Kayıt reddedilir, eksik ve hatalı alanlar işaretlenir ve İngilizce uyarı mesajı gösterilir. |
| **TC-01-03** | FR-01 | Sistemde kayıtlı e-posta ile tekrar kayıt olma | ayse@std.antalya.edu.tr adresi sistemde kayıtlı | 1\. Aynı e-posta adresiyle kayıt formunu doldur. 2\. "Sign Up"a dokun. | Kayıt reddedilir, e-postanın kayıtlı olduğunu belirten İngilizce hata mesajı gösterilir ve giriş ekranına yönlendirme sunulur. |
| **TC-02-01** | FR-02 | Desteklenen üniversite alan adıyla kayıt olma | Akdeniz Üniversitesi alan adı veritabanında kayıtlı | 1\. @ogr.akdeniz.edu.tr uzantılı e-posta ile kayıt ol. | E-posta alan adı doğrulanır ve kullanıcının üniversite ile şehir bilgisi otomatik atanır. |
| **TC-02-02** | FR-02 | Genel e-posta sağlayıcısıyla kayıt olmaya çalışma | Kullanıcı kayıt ekranında | 1\. ogrenci@gmail.com adresiyle kayıt formunu gönder. | Kayıt reddedilir ve geçerli bir üniversite e-postası girilmesi gerektiğini belirten İngilizce hata mesajı gösterilir. |
| **TC-03-01** | FR-03 | Geçerli 6 haneli doğrulama koduyla hesabı etkinleştirme | Kullanıcı kayıt olmuş ve 10 dakika dolmamış | 1\. E-postaya gelen 6 haneli kodu gir. 2\. "Verify"a dokun. | Hesap "aktif" duruma geçer, JWT token üretilir ve kullanıcı ana sayfaya yönlendirilir. |
| **TC-03-02** | FR-03 | Yanlış doğrulama kodu ve 5 hatalı deneme sınırı | Kullanıcı doğrulama ekranında | 1\. Art arda 5 kez yanlış 6 haneli kod gir. | İlk denemelerde İngilizce hata mesajı gösterilir; 5\. hatalı denemeden sonra doğrulama geçici olarak kısıtlanır ve yeni kod talep etme seçeneği sunulur. |
| **TC-03-03** | FR-03 | Süresi dolmuş kod ve yeni kod talep etme | Doğrulama kodunun gönderilmesinin üzerinden 10 dakikadan fazla geçmiş | 1\. Eski kodu girmeyi dene. 2\. "Resend Code" bağlantısına dokun ve gelen yeni kodu gir. | Eski kod reddedilir; yeni gönderilen 6 haneli kodla hesap başarıyla etkinleştirilir. |
| **TC-04-01** | FR-04 | Aktif hesapla giriş ve çıkış yapma | Kullanıcının hesabı aktif ve doğrulanmış | 1\. Doğru e-posta ve şifreyle "Log In"e dokun. 2\. Profil ekranından "Log Out"a dokun. | Girişte 24 saat geçerli JWT üretilir ve ana sayfa açılır; çıkışta cihazdaki oturum bilgisi silinir ve giriş ekranına dönülür. |
| **TC-04-02** | FR-04 | Hatalı şifreyle giriş ve 5 deneme sonrası kilitlenme | Kullanıcının hesabı aktif | 1\. Yanlış şifreyle 5 kez giriş dene. 2\. 6\. denemede doğru şifreyle giriş yapmayı dene. | Hatalı denemelerde İngilizce uyarı gösterilir; 5 hatalı denemeden sonra 15 dakikalık geçici bekleme uygulanır ve doğru şifreyle de giriş engellenir. |
| **TC-04-03** | FR-04 | Doğrulanmamış veya askıya alınmış hesapla giriş yapma | Doğrulanmamış bir hesap ve yönetici tarafından askıya alınmış bir hesap var | 1\. Doğrulanmamış hesapla giriş yapmayı dene. 2\. Askıya alınmış hesapla giriş yapmayı dene. | Her iki giriş de reddedilir ve hesap durumuyla ilgili İngilizce bilgilendirme mesajı gösterilir. |
| **TC-05-01** | FR-05 | Profil görüntüleme ve kişisel bilgi gizliliği | Öğrencinin tamamlanmış işlemleri ve aldığı yorumlar var | 1\. Kendi profilini aç. 2\. Başka bir öğrencinin profilini aç. | Ad-soyad, üniversite, fakülte/bölüm, sayaçlar ve puan görünür; telefon numarası, açık adres ve başka kullanıcıların e-posta adresi gösterilmez. |
| **TC-05-02** | FR-05 | Profil bilgilerini düzenleme | Öğrenci kendi profil ekranında | 1\. "Edit Profile"a dokun. 2\. Profil fotoğrafını, fakülte ve bölümünü değiştirip kaydet. 3\. E-posta ve üniversite alanlarını değiştirmeyi dene. | Fotoğraf, fakülte ve bölüm güncellenir; e-posta ve üniversite alanları değiştirilemez. |
| **TC-06-01** | FR-06 | İlan üzerinden satıcıyla mesajlaşma | Öğrenci A giriş yapmış; Öğrenci B'nin yayında ilanı var | 1\. A, B'nin ilan detayında "Message Seller"a dokunur. 2\. Mesaj yazıp gönderir. 3\. B sohbet ekranını açar. | Mesaj gönderen ve zaman damgasıyla kaydedilir; polling ile B'nin sohbet ekranında kronolojik sırada görünür. |
| **TC-06-02** | FR-06 | Boş mesaj veya kendi ilanına mesaj göndermeye çalışma | Öğrencinin yayında kendi ilanı var | 1\. Kendi ilanının detayını aç. 2\. Başka bir sohbette yalnızca boşluk karakteri yazıp göndermeye çalış. | Kendi ilanında mesaj gönderme butonu görünmez; boş mesaj gönderilmez ve kaydedilmez. |
| **TC-07-01** | FR-07 | Tamamlanan işlem sonrası puan ve yorum verme | A ve B arasındaki satış işlemi "satıldı" olarak tamamlanmış | 1\. A, işlem sonrasında değerlendirme ekranını açar. 2\. 5 yıldız ve yorum yazıp gönderir. 3\. B'nin profilini açar. | Puan ve yorum kaydedilir ve B'nin profilindeki ortalama puana otomatik yansır. |
| **TC-07-02** | FR-07 | Aynı işlem için ikinci kez değerlendirme yapmaya çalışma | A, tamamlanan işlem için B'ye zaten puan vermiş | 1\. Aynı işlem için tekrar puan vermeyi dene. | İkinci kez puan ve yorum gönderilmesine izin verilmez. |
| **TC-08-01** | FR-08 | Uygulama içi bildirimleri listeleme ve okundu işaretleme | Öğrenciye yeni mesaj ve takas teklifi bildirimi gelmiş | 1\. Bildirim ziline dokunarak bildirimler ekranını aç. 2\. Okunmamış bir bildirime dokun. | Bildirimler İngilizce metin ve zaman bilgisiyle listelenir; dokunulan bildirim "okundu" olarak işaretlenir ve ilgili mesaj/teklif ekranına yönlendirilir. |

### **İlan, takas, yönetim (Pınar)**

Aşağıdaki test case'ler FR-20–35 için 2.2'deki kabul kriterlerinden türetilmiştir. Test ID'ler TC-\<FR\>-\<sıra\> biçimindedir; FR-31 kaldırıldığı için test case'i yoktur. Must gereksinimlerde hata durumları için ek test case'ler yazılmıştır.

| Test ID | Related FR | Description | Preconditions | Steps | Expected result |
| :---- | :---- | :---- | :---- | :---- | :---- |
| TC-20-01 | FR-20 | Geçerli verilerle satış ilanı oluşturma | Öğrenci giriş yapmış ve e-postası doğrulanmış | 1\. "New Listing"e dokun. 2\. İlan türü olarak "Sale" seç. 3\. Başlık, kategori, ürün durumu ve fiyat (150) gir. 4\. 1 fotoğraf ekle. 5\. "Publish"e dokun. | İlan "yayında" durumunda kaydedilir ve ilan listesinde görünür. |
| TC-20-02 | FR-20 | Başlık boşken ilan yayınlamaya çalışma | Öğrenci giriş yapmış | 1\. "New Listing"e dokun. 2\. Başlığı boş bırakıp diğer zorunlu alanları doldur. 3\. "Publish"e dokun. | İlan kaydedilmez, başlık alanı eksik olarak işaretlenir ve form korunur. |
| TC-20-03 | FR-20 | Takas ilanında fiyat alanının gizlenmesi | Öğrenci giriş yapmış | 1\. "New Listing"e dokun. 2\. İlan türü olarak "Exchange" seç. 3\. Zorunlu alanları doldurup "Publish"e dokun. | Fiyat alanı formda görünmez; ilan fiyatsız olarak "yayında" kaydedilir. |
| TC-21-01 | FR-21 | İlana birden fazla fotoğraf ekleme | Öğrenci ilan formunda | 1\. 3 JPG fotoğraf ekle. 2\. İkinci fotoğrafı sil. 3\. İlanı yayınla. | İlan 2 fotoğrafla kaydedilir; ilk fotoğraf listede kapak olarak gösterilir. |
| TC-21-02 | FR-21 | Geçersiz fotoğraf yüklemeye çalışma | Öğrenci ilan formunda, 5 fotoğraf eklenmiş | 1\. 6\. fotoğrafı eklemeye çalış. 2\. 5 fotoğraftan birini silip yerine 6 MB'lık bir PNG ekle. 3\. Bir GIF dosyası ekle. | Üç dosya da eklenmez ve her biri için sebep gösterilir. |
| TC-21-03 | FR-21 | "Aranıyor" ilanını fotoğrafsız yayınlama | Öğrenci giriş yapmış | 1\. "Wanted" türünde ilan formunu doldur. 2\. Fotoğraf eklemeden "Publish"e dokun. | İlan fotoğrafsız olarak "yayında" kaydedilir. |
| TC-22-01 | FR-22 | Kendi ilanını düzenleme | Öğrencinin yayında bir ilanı var | 1\. İlan detayını aç. 2\. "Edit"e dokun. 3\. Başlığı değiştir ve kaydet. | Yeni başlık detay sayfasında hemen görünür. |
| TC-22-02 | FR-22 | Bekleyen takas teklifi olan ilanı silme | Öğrencinin takas ilanına gelmiş "beklemede" bir teklif var | 1\. İlan detayında "Delete"e dokun. 2\. Onay penceresinde onayla. | İlan listede, aramada ve favorilerde görünmez; bekleyen teklif "iptal edildi" olur. |
| TC-22-03 | FR-22 | Başkasının ilanında düzenleme ve silme butonlarının gizlenmesi | Öğrenci giriş yapmış | 1\. Başka bir kullanıcının ilan detayını aç. | "Edit" ve "Delete" butonları görünmez. |
| TC-23-01 | FR-23 | İlan listesinin görüntülenmesi | Sistemde yayında, tamamlanmış ve silinmiş ilanlar var | 1\. Ana sayfayı aç. | Yalnızca "yayında" ilanlar en yeniden eskiye sıralı görünür. Her kartta kapak fotoğrafı, başlık, ilan türü, fiyat (satış ilanıysa) ve üniversite adı yer alır. |
| TC-23-02 | FR-23 | İlan detayının görüntülenmesi | Yayında, 3 fotoğraflı bir satış ilanı var | 1\. Listeden ilana dokun. | Detay sayfasında 3 fotoğraf, açıklama, kategori, ürün durumu, ilan sahibinin adı ve puanı görünür. |
| TC-24-01 | FR-24 | Anahtar kelime ve birleşik filtreyle arama | Farklı kategori, tür ve durumda ilanlar var | 1\. Arama ekranında "calculus" yaz. 2\. Books, Exchange ve Like new filtrelerini seç. | Yalnızca başlığında veya açıklamasında "calculus" geçen ve üç filtreye de uyan ilanlar listelenir. |
| TC-24-02 | FR-24 | Sonuç bulunmayan arama | Öğrenci arama ekranında | 1\. Eşleşmeyecek bir kelime ara. 2\. "Clear filters"a dokun. | "No results found" mesajı görünür; filtre temizlenince tüm yayındaki ilanlar listelenir. |
| TC-25-01 | FR-25 | Ders ismi ve akademik alanla ilan oluşturup arama | Öğrenci giriş yapmış | 1\. İlan formunda ders ismine "MATH101" yaz. 2\. Akademik alan olarak Engineering \> Computer Engineering seç ve ilanı yayınla. 3\. Arama ekranında "MATH101" ara. 4\. Fakülte filtresinde Engineering seç. | İlan hem ders ismi aramasında hem de fakülte filtresinde listelenir. Fakülte bölüm seçmeden de seçilebilir. |
| TC-26-01 | FR-26 | İlanı favorilere ekleme ve çıkarma | Öğrenci başka bir kullanıcının ilan detayında | 1\. Kalp ikonuna dokun. 2\. Profilde favoriler listesini aç. 3\. İlana dönüp kalp ikonuna tekrar dokun. | İlan önce favoriler listesinde görünür, ikinci dokunuştan sonra listeden kalkar. |
| TC-26-02 | FR-26 | Kendi ilanını favorilere eklemeye çalışma | Öğrencinin yayında bir ilanı var | 1\. Kendi ilanının detayını aç. | Kalp ikonu görünmez; ilan favorilere eklenemez. |
| TC-26-03 | FR-26 | Tamamlanan ilanın favorilerden kalkması | Öğrenci A, öğrenci B'nin ilanını favorilere eklemiş | 1\. Öğrenci B ilanını "satıldı" olarak tamamlar. 2\. Öğrenci A favoriler listesini açar. | İlan öğrenci A'nın favoriler listesinde görünmez. |
| TC-27-01 | FR-27 | Takas teklifi gönderme | Öğrenci A'nın yayında bir ilanı var; öğrenci B'nin yayında bir takas ilanı var | 1\. A, B'nin ilan detayında "Offer Exchange"e dokunur. 2\. Kendi ilanlarından birini seçer. 3\. "Send"e dokunur. | Teklif iki tarafın teklif listesinde "beklemede" olarak görünür; B bildirim alır. |
| TC-27-02 | FR-27 | Yayında ilanı olmadan teklif göndermeye çalışma | Öğrencinin yayında hiç ilanı yok | 1\. Başka bir kullanıcının takas ilanında "Offer Exchange"e dokun. | Teklif penceresi yerine "Create a listing first" mesajı ve "New Listing" bağlantısı gösterilir. |
| TC-27-03 | FR-27 | Aynı ilana ikinci teklif göndermeye çalışma | Öğrencinin bir takas ilanına "beklemede" teklifi var | 1\. Aynı ilanda "Offer Exchange"e dokun ve başka bir ilanını seçip gönder. | İkinci teklif gönderilmez ve sebebi gösterilir; teklif listesinde tek teklif kalır. |
| TC-28-01 | FR-28 | Takas teklifini kabul etme | B'nin takas ilanına A ve C'den "beklemede" teklifler var | 1\. B gelen teklifler listesini açar. 2\. A'nın teklifini kabul eder. | A'nın teklifi "kabul edildi", C'nin teklifi otomatik olarak "reddedildi" olur. A ve C bildirim alır. |
| TC-28-02 | FR-28 | Kabul edilen teklifte önerilen ilanın diğer tekliflerinin iptali | A, aynı ilanını hem B'nin hem D'nin takas ilanına teklif etmiş; iki teklif de "beklemede" | 1\. B, A'nın teklifini kabul eder. 2\. D gelen teklifler listesini açar. | A'nın D'ye verdiği teklif otomatik olarak "iptal edildi" olur ve D bildirim alır. |
| TC-28-03 | FR-28 | Takas teklifini reddetme | B'nin ilanına A'dan "beklemede" teklif var | 1\. B teklifi reddeder. | Teklif "reddedildi" olur ve A bildirim alır. |
| TC-28-04 | FR-28 | Bekleyen ve kabul edilmiş teklifi iptal etme | A'nın biri "beklemede", biri "kabul edildi" durumunda iki teklifi var | 1\. A giden teklifler listesini açar. 2\. Bekleyen teklifi iptal eder. 3\. Kabul edilmiş teklifi iptal eder. | Bekleyen teklif "iptal edildi" olur ve ilan sahibi bildirim alır. Kabul edilmiş teklif de "iptal edildi" olur, karşı taraf bildirim alır ve iki ilan da yeniden yeni tekliflere açılır. |
| TC-29-01 | FR-29 | Satış ilanını tamamlama | Öğrencinin yayında bir satış ilanı var ve başka bir öğrenci bu ilan hakkında mesaj göndermiş | 1\. İlan detayında "Mark as Sold"a dokun. 2\. Karşı taraf olarak bu öğrenciyi seç. | İlan "satıldı" olur; listede ve aramada görünmez. Sahibinin profilinde "tamamlandı" olarak kalır ve "Edit" butonu görünmez. Seçilen öğrenci karşı taraf olarak kaydedilir. |
| TC-29-02 | FR-29 | Kabul edilmiş takası tamamlama | A ile B arasında "kabul edildi" durumunda bir takas teklifi var | 1\. B, takas ilanında "Mark as Exchanged"e dokunur. | Hem B'nin ilanı hem de A'nın önerdiği ilan "takas edildi" olur. |
| TC-29-03 | FR-29 | "Aranıyor" ilanını tamamlama | Öğrencinin yayında bir "aranıyor" ilanı var | 1\. İlan detayında "Mark as Found"a dokun. | İlan "bulundu" olur ve listeden kalkar. Buton adı ilan türüne göre değişir (ücretsiz ilanda "Mark as Given"). |
| TC-30-01 | FR-30 | Buluşma yeri girme | Öğrenci ilan formunda | 1\. Buluşma yeri alanına 120 karakterlik bir metin yapıştırmaya çalış. 2\. "Engineering cafeteria" yaz ve ilanı yayınla. 3\. İlan detayını aç. | Alan en fazla 100 karakter kabul eder. Yazılan buluşma yeri ilan detayında görünür. |
| TC-32-01 | FR-32 | Kullanıcıyı askıya alma | Yönetici giriş yapmış; öğrenci A'nın yayında ilanları var ve oturumu açık | 1\. Admin → Users ekranında A'yı bul. 2\. "Suspend"e dokun ve onayla. 3\. A ile giriş yapmayı dene. 4\. A'nın askıya alınmadan önce aldığı token ile GET /users/me isteği gönder. | A listede "askıda" görünür, ilanları listede görünmez ve girişi engellenir. Eski token ile gönderilen istek 401 hatasıyla reddedilir. |
| TC-32-02 | FR-32 | İlanı sebep belirterek kaldırma | Yönetici giriş yapmış | 1\. Admin → Listings ekranında bir ilan seç. 2\. "Remove"a dokun, sebep olarak "Prohibited item" seç ve onayla. | İlan listede görünmez; ilan sahibine sebebi içeren bir bildirim gider. |
| TC-32-03 | FR-32 | Öğrenci hesabının yönetici ekranlarına erişememesi | Öğrenci rolünde bir hesapla giriş yapılmış | 1\. Uygulama menülerini kontrol et. | Admin menüsü görünmez; yönetici ekranlarına erişilemez (API tarafı NFR-03 testinde doğrulanır). |
| TC-32-04 | FR-32 | Yöneticinin kendi hesabını askıya almaya çalışması | Yönetici giriş yapmış | 1\. Admin → Users ekranında kendi hesabını aç. | "Suspend" seçeneği görünmez ya da işlem reddedilir; hesap aktif kalır. |
| TC-33-01 | FR-33 | Yeni kategori ekleme | Yönetici giriş yapmış | 1\. Admin → Categories ekranında "Add"e dokun. 2\. "Sports Equipment" yazıp kaydet. 3\. Öğrenci hesabıyla ilan formunu ve filtreleri aç. | Yeni kategori ilan formunda ve filtrelerde hemen görünür. |
| TC-33-02 | FR-33 | Aynı isimde kategori eklemeye çalışma | "Books" kategorisi zaten var | 1\. "Books" adında yeni kategori eklemeye çalış. | Kategori eklenmez ve sebebi gösterilir. |
| TC-33-03 | FR-33 | Kategori adını düzenleme | "Books" kategorisinde ilanlar var | 1\. Kategori adını "Textbooks" olarak değiştir. 2\. Bu kategorideki bir ilanı aç. | İlan yeni kategori adıyla görünür. |
| TC-34-01 | FR-34 | Varsayılan ilan listesi | Beş üniversitenin her birinde yayında ilanlar var | 1\. Uygulamayı açıp ana sayfaya git. | Beş üniversitenin ilanları birlikte görünür. Her kartta üniversite adı yer alır. |
| TC-34-02 | FR-34 | Birden fazla üniversiteye göre filtreleme | TC-34-01 ile aynı | 1\. Üniversite filtresinde yalnızca Akdeniz Üniversitesi ve Antalya Bilim Üniversitesi'ni seç. 2\. Uygulamayı kapatıp yeniden aç. | Yalnızca iki seçili üniversitenin ilanları görünür; Alanya'daki üniversitelerin ilanları görünmez. Uygulama yeniden açıldığında seçim korunur. |
| TC-35-01 | FR-35 | İlanı acil işaretleme ve filtreleme | Öğrenci ilan formunda; listede acil olmayan ilanlar var | 1\. Satış ilanı oluştur, acil olarak işaretle ve süre olarak 3 gün seç. 2\. Ana sayfayı aç. 3\. "Urgent only" filtresini seç. | Kartta "Urgent Sale" rozeti görünür ve ilan normal ilanların üstünde yer alır. Filtrede yalnızca acil ilanlar listelenir. |
| TC-35-02 | FR-35 | Acil etiketinin süresinin dolması | 1 gün süreli acil bir ilan var | 1\. Test ortamında tarihi 1 gün ileri al (ya da ilanın acil bitiş zamanını geçmişe çek). 2\. Listeyi yenile. | Rozet kalkar ve ilan normal sıraya döner; sahibi ilanı tekrar acil işaretleyebilir. |

### 

### **NFR test case'leri (Yaren)**

Aşağıdaki test case'ler NFR-01–16 için 2.3'teki kabul kriterlerinden (ölçüm yöntemi) türetilmiştir. Test ID'ler TC-NFR\<no\>-\<sıra\> biçimindedir.

| Test ID | Related NFR | Description | Preconditions | Steps | Expected result |
| :---- | :---- | :---- | :---- | :---- | :---- |
| TC-NFR01-01 | NFR-01 | Şifrelerin bcrypt hash'i olarak saklanması | Kayıtlı bir kullanıcı var | 1\. Bilinen bir şifreyle kayıt ol. 2\. PostgreSQL'de USERS tablosunu aç. 3\. password\_hash sütununu incele. | Değer bir bcrypt hash'idir ("\$2b\$" ile başlar); düz şifre veritabanında hiçbir yerde bulunmaz. |
| TC-NFR02-01 | NFR-02 | JWT'nin 24 saat geçerli olması | Doğrulanmış kullanıcı | 1\. Postman ile giriş yap. 2\. Token'ı çözüp başlangıç (iat) ve bitiş (exp) zamanını karşılaştır. 3\. Süresi dolmuş bir token ile GET /users/me isteği at. | Fark 24 saattir; süresi dolmuş token ile istek 401 döner. |
| TC-NFR03-01 | NFR-03 | Yönetici endpoint'lerinin öğrenciyi reddetmesi | Öğrenci hesabıyla giriş yapılmış | 1\. Öğrencinin token'ıyla tüm /admin isteklerini at. 2\. İlgili verileri kontrol et. | Her istek 403 döner; veride değişiklik olmaz. |
| TC-NFR04-01 | NFR-04 | Sunucunun hatalı veriyi reddetmesi | Öğrenci hesabıyla giriş yapılmış | 1\. Başlığı boş bir ilanla POST /listings isteği at. 2\. Çok uzun başlıkla tekrar at. 3\. Fiyat alanına metin yazarak tekrar at. | Her istek 400 döner; ilan kaydedilmez. |
| TC-NFR05-01 | NFR-05 | Hatalı girişlerden sonra hesabın kilitlenmesi | Doğrulanmış kullanıcı | 1\. 15 dakika içinde 6 kez yanlış şifreyle giriş dene. 2\. Doğru şifreyle giriş yap. | 6\. deneme reddedilir; kilit süresi bitene kadar doğru şifreyle de giriş yapılamaz. |
| TC-NFR06-01 | NFR-06 | Profilde özel bilgilerin gizlenmesi | İki kullanıcı: A ve B | 1\. A olarak giriş yap. 2\. B'nin profilini iste (GET /users/:id). 3\. Kayıt ekranını aç. | Cevapta yalnızca ad, üniversite, bölüm ve puan vardır; e-posta ve telefon yoktur. Kayıt ekranında KVKK aydınlatma metni gösterilir. |
| TC-NFR07-01 | NFR-07 | İlan listesinin hızlı yüklenmesi | Veritabanında 100 örnek ilan; telefon ve sunucu aynı yerel ağda | 1\. Postman ile GET /listings isteğini 10 kez at. 2\. Cevap sürelerini kaydet. | 10 cevabın tamamı 2 saniyenin altındadır. |
| TC-NFR08-01 | NFR-08 | Fotoğraf sınırlarının uygulanması | 5 fotoğraflı bir ilan | 1\. 6\. fotoğrafı eklemeyi dene. 2\. 5 MB'tan büyük bir dosya yüklemeyi dene. | İki istek de reddedilir; uploads klasörüne dosya kaydedilmez. |
| TC-NFR09-01 | NFR-09 | Yeni kullanıcının hızlıca ilan verebilmesi | Uygulamayı ilk kez kullanan, kayıtlı 5 öğrenci | 1\. Her birine "ilk ilanını ver" görevi ver. 2\. Süreyi kronometreyle tut. | 5 kişiden en az 4'ü görevi 3 dakikanın altında tamamlar. |
| TC-NFR10-01 | NFR-10 | Hata mesajlarının anlaşılır olması | Uygulama kurulu | 1\. Use case'lerdeki istisna durumlarını tek tek tetikle (yanlış şifre, büyük fotoğraf, boş alan vb.). 2\. Her mesajı kontrol listesiyle incele. | Her mesaj hem sorunu hem de kullanıcının ne yapması gerektiğini belirtir. |
| TC-NFR11-01 | NFR-11 | Yapay zekâ servisi olmadan ilan detayının açılması | Python servisi kapalı | 1\. Uygulamada herhangi bir ilanın detayını aç. | Sayfa hatasız açılır; yalnızca benzer ilanlar bölümü görünmez. |
| TC-NFR12-01 | NFR-12 | Hataların tutarlı olması ve uygulamanın çökmemesi | Uygulama kurulu | 1\. Postman ile birkaç hatalı istek at. 2\. API'yi kapat ve uygulamada bir işlem yap. | Tüm hata cevapları aynı JSON yapısındadır; uygulama hata mesajı gösterir, kapanmaz. |
| TC-NFR13-01 | NFR-13 | Uygulamanın tek kod tabanıyla Android'de çalışması | APK oluşturulmuş | 1\. Depoda tek bir Flutter projesi olduğunu kontrol et. 2\. APK'yı fiziksel bir Android telefona kur. 3\. Ana akışları çalıştır. | Depoda tek proje vardır; tüm ana akışlar telefonda çalışır. |
| TC-NFR14-01 | NFR-14 | Değişikliklerin onaylı PR ile eklenmesi | GitHub deposu | 1\. Ana dala eklenmiş PR'ları incele. | Eklenen her değişikliğin en az bir onayı vardır. |
| TC-NFR15-01 | NFR-15 | Sistemin maliyetinin sıfır olması | 7.1'deki teknoloji listesi | 1\. Her teknoloji ve servisin lisans ve ücret durumunu kontrol et. | Hepsi ücretsizdir; toplam maliyet 0 TL'dir. |
| TC-NFR16-01 | NFR-16 | Arayüz metinlerinin tamamının İngilizce olması | Uygulama kurulu | 1\. Kontrol listesiyle tüm ekranları ve hata durumlarını gez. | Hiç Türkçe metin bulunmaz. |

### **Yapay zekâ ve sürdürülebilirlik (Ada)**

| Test ID | Gereksinim | Açıklama | Ön koşul | Adımlar | Beklenen sonuç |
| ----- | ----- | ----- | ----- | ----- | ----- |
| TC-50-01 | FR-50 | Benzer ilan önerilerini görüntüleme | Kullanıcı giriş yapmıştır; sistemde aynı veya benzer kategoride yayımlanmış ilanlar vardır. | 1\. Bir ilanı aç. 2\. Benzer ilanlar bölümünü görüntüle. | İlanla benzer yayımlanmış ilanlar listelenir; mevcut ilan öneri listesinde yer almaz. |
| TC-50-02 | FR-50 | Benzer ilan bulunmaması | Kullanıcı giriş yapmıştır; seçilen ilanla eşleşen başka yayımlanmış ilan yoktur. | 1\. İlanı aç. 2\. Benzer ilanlar bölümünü görüntüle. | Uygun ilan yok durumu gösterilir; uygulamanın diğer işlevleri çalışmaya devam eder. |
| TC-51-01 | FR-51 | Sayaçların yalnızca tamamlanan işlemleri sayması | Test verisinde 3 satış ve 1 ücretsiz verme ilanı tamamlanmıştır; 1 takas teklifi iptal edilmiş, 1 takas teklifi beklemededir. | 1\. GET /stats/sustainability isteği gönder. 2\. Tamamlanmış satış ilanlarından birini tekrar tamamlamayı dene. 3\. İsteği tekrar gönder. | Sayaçlar 3 satış, 0 takas ve 1 ücretsiz verme gösterir; iptal edilen ve bekleyen teklifler sayılmaz. Tamamlanmış ilan ikinci kez tamamlanamaz ve sayaçlar değişmez. |
| TC-51-02 | FR-51 | Sayaçların profilde ve platform genelinde gösterilmesi | A kullanıcısının 2 satış ve 1 takas işlemi tamamlanmıştır. | 1\. A'nın profilini aç. 2\. Uygulamadaki sürdürülebilirlik ekranını aç. | Profilde A'nın sayaçları (2 satış, 1 takas, 0 ücretsiz verme) görünür. Platform ekranında /stats/sustainability yanıtındaki toplamlar görünür ve takas bu toplamda 2 ürün olarak sayılır; tahmini CO₂ veya atık değeri gösterilmez. |
| TC-52-01 | FR-52 | İlan başlığına göre kategori önerme | Kullanıcı ilan oluşturma ekranındadır; başlık girmek için gerekli alan açıktır. | 1\. Anlamlı bir ilan başlığı gir. 2\. Kategori önerisini iste. | Sistem başlığa uygun bir kategori önerir; kullanıcı öneriyi seçebilir veya kategoriyi elle belirleyebilir. |
| TC-52-02 | FR-52 | Kategori önerisi üretilememesi | Kullanıcı ilan oluşturma ekranındadır; AI servisi yanıt vermiyordur veya uygun öneri üretemiyordur. | 1\. Bir başlık gir. 2\. Kategori önerisini iste. | İstek 3 saniyeyi aşarsa öneri olmadan devam edilir ve kullanıcı kategoriyi elle seçebilir. |
| TC-53-01 | FR-53 | Fotoğrafla ilan arama | Sistemde yayımlanmış ilan fotoğrafları vardır; kullanıcı arama ekranındadır. | 1\. Bir ürün fotoğrafı yükle. 2\. Fotoğrafla aramayı başlat. | Yüklenen fotoğrafa görsel olarak benzeyen yayımlanmış ilanlar sonuçlarda gösterilir. |
| TC-53-02 | FR-53 | Fotoğrafla eşleşme bulunamaması | Kullanıcı arama ekranındadır; yükleyebileceği geçerli bir fotoğrafı vardır ancak benzer ilan yoktur. | 1\. Fotoğrafı yükle. 2\. Fotoğrafla aramayı başlat. | Sonuç bulunamadığı belirtilir; kullanıcı metinle arama seçeneğini kullanabilir. |
| TC-SR01-01 | SR-01 | Dört ilan türünün aynı kart yapısını kullanması | Her türden birer yayında ilan var | 1\. İlan formunu aç ve tür seçeneklerini kontrol et. 2\. Ana sayfayı aç ve dört kartı karşılaştır. 3\. Sırayla her türe göre filtrele. | Dört tür de seçilebilir. Kartlar aynı yapıdadır ve her tür ayrı ayrı listelenebilir. |
| TC-SR04-01 | SR-04 | Kargo seçeneğinin bulunmaması ve yalnızca Antalya'daki üniversiteler | Beş üniversitenin her birinde yayında ilan var | 1\. İlan formunu, detay sayfasını ve tamamlama adımını kontrol et. 2\. Listedeki her ilanın üniversitesini kontrol et. | Kargo seçeneği görünmez. Her ilan beş üniversiteden birine aittir. |
| TC-SR05-01 | SR-05 | Fotoğrafların cihazda küçültülüp sıkıştırılması | Uzun kenarı 1280 pikselden büyük, yaklaşık 5 MB'lık bir JPG fotoğraf | 1\. Bu fotoğrafla ilan oluştur. 2\. uploads klasörüne kaydedilen dosyayı aç, piksel ölçüsünü ve boyutunu kontrol et. | Uzun kenar en fazla 1280 piksel, dosya en fazla 1 MB'tır. |
| TC-SR06-01 | SR-06 | Ödeme istenmemesi | Yayında ilanları olan iki öğrenci | 1\. İlan yayınla. 2\. Takas teklifi gönder ve kabul et. 3\. Mesaj gönder. 4\. Bir ilanı tamamla. | Hiçbir adımda komisyon, ilan ücreti, öne çıkarma ücreti veya ödeme ekranı görünmez. |

## 

## **6.3 Doğrulama Yaklaşımı (Ada)**

   Gereksinimler, 6.2’de tanımlanan test senaryolarının beklenen sonuçlarıyla karşılaştırılmasıyla doğrulanacaktır. FR-50–FR-53 kapsamındaki yapay zekâ özelliklerinde benzer ilan, kategori önerisi ve fotoğrafla arama sonuçları ilgili test senaryolarına göre kontrol edilecektir. İşlevsel olmayan gereksinimler ise raporda belirtilen ölçüm koşulları kullanılarak değerlendirilecektir; örneğin yapay zekâ isteğinin 3 saniye içinde yanıtlanması ve servis yanıt vermediğinde temel ilan işlevlerinin çalışmayı sürdürmesi kontrol edilecektir. Test sonuçları başarılı, başarısız veya engellendi olarak kaydedilecek; başarısız senaryolar düzeltilip yeniden çalıştırılacaktır.

## **6.4 Gereksinim İzlenebilirlik Matrisi – RTM (Ada)**

| Gereksinim | İlgili FR/NFR | Tasarım bileşeni / API | 6.2’deki test case’ler | Durum |
| ----- | ----- | ----- | ----- | ----- |
| SR-01 | FR-20, FR-24, FR-27–29 | Listings, Exchange; `POST /listings`, `GET /listings`, `/exchange-offers`, `/listings/:id/status` | TC-20-01, TC-20-03, TC-24-01, TC-27-01, TC-29-01–03, TC-SR01-01 | Planlanan testlerle kapsanıyor |
| SR-02 | FR-51, FR-29 | Sustainability, Listings; `GET /stats/sustainability`, `/listings/:id/status` | TC-27-01, TC-28-03, TC-29-01–03, TC-51-01 | Planlanan testlerle kapsanıyor |
| SR-03 | FR-05, FR-51 | Users, Sustainability; `GET /users/:id`, `GET /stats/sustainability` | TC-05-01, TC-51-02 | Planlanan testlerle kapsanıyor |
| SR-04 | FR-30, FR-34 | Listings; `POST /listings`, `GET /listings` | TC-30-01, TC-34-01, TC-34-02, TC-SR04-01 | Planlanan testlerle kapsanıyor |
| SR-05 | FR-21, NFR-08 | Mobil fotoğraf işleme, Listings; `POST /listings` | TC-21-01, TC-21-02, TC-NFR08-01, TC-SR05-01 | Planlanan testlerle kapsanıyor |
| SR-06 | NFR-15, K-01 | Listings, Exchange, Messaging | TC-NFR15-01, TC-20-01, TC-27-01, TC-06-01, TC-29-01, TC-SR06-01 | Planlanan testlerle kapsanıyor |
| SR-07 | FR-02, FR-03, NFR-06 | Auth, Users, Listings, Messaging; `/auth/verify-email`, `/users/:id` | TC-02-01, TC-02-02, TC-03-01–03, TC-05-01, TC-NFR06-01 | Planlanan testlerle kapsanıyor |

Tablo 6.1, her fonksiyonel ve fonksiyonel olmayan gereksinimi tasarım bileşenlerine, API endpoint'lerine ve planlanan test case'lere bağlar. Yukarıdaki tablo aynı bağlantıları sürdürülebilirlik gereksinimleri için gösterir.

**Tablo 6.1: Fonksiyonel ve fonksiyonel olmayan gereksinimler için izlenebilirlik matrisi**

| Gereksinim | Özet | Tasarım bileşeni / API | 6.2’deki test case’ler |
| ----- | ----- | ----- | ----- |
| FR-01 | E-posta ve şifreyle kayıt | Auth; POST /auth/register | TC-01-01, TC-01-02, TC-01-03 |
| FR-02 | Yalnızca desteklenen üniversite alan adları | Auth; POST /auth/register | TC-02-01, TC-02-02 |
| FR-03 | E-posta doğrulama kodu | Auth; POST /auth/verify-email, POST /auth/resend-code | TC-03-01, TC-03-02, TC-03-03 |
| FR-04 | Giriş ve çıkış | Auth; POST /auth/login | TC-04-01, TC-04-02, TC-04-03 |
| FR-05 | Profil görüntüleme ve düzenleme | Users; GET /users/me, PATCH /users/me, GET /users/:id | TC-05-01, TC-05-02 |
| FR-06 | Satıcıyla mesajlaşma | Messaging; POST /conversations, GET /conversations, GET /conversations/:id/messages, POST /conversations/:id/messages | TC-06-01, TC-06-02 |
| FR-07 | Puan ve yorum | Users; GET /users/:id, POST /reviews | TC-07-01, TC-07-02 |
| FR-08 | Uygulama içi bildirimler | Notifications; GET /notifications, PATCH /notifications/:id/read | TC-08-01 |
| FR-20 | İlan oluşturma | Listings; POST /listings, GET /categories | TC-20-01, TC-20-02, TC-20-03 |
| FR-21 | İlan fotoğrafları | Listings; POST /listings | TC-21-01, TC-21-02, TC-21-03 |
| FR-22 | Kendi ilanını düzenleme ve silme | Listings; PATCH /listings/:id, DELETE /listings/:id | TC-22-01, TC-22-02, TC-22-03 |
| FR-23 | İlan listesi ve detayı | Listings; GET /listings, GET /listings/:id | TC-23-01, TC-23-02 |
| FR-24 | Arama ve filtreleme | Listings; GET /listings, GET /categories | TC-24-01, TC-24-02 |
| FR-25 | Ders ismi ve akademik alan | Listings; GET /listings | TC-25-01 |
| FR-26 | Favoriler | Listings; GET /users/me/favorites, POST/DELETE /listings/:id/favorite | TC-26-01, TC-26-02, TC-26-03 |
| FR-27 | Takas teklifi gönderme | Exchange; GET /users/me/listings, POST /exchange-offers, GET /exchange-offers | TC-27-01, TC-27-02, TC-27-03 |
| FR-28 | Teklifi kabul, ret veya iptal etme | Exchange; GET /exchange-offers, PATCH /exchange-offers/:id/status | TC-28-01, TC-28-02, TC-28-03, TC-28-04 |
| FR-29 | İlanı tamamlama | Listings; GET /users/me/listings, PATCH /listings/:id/status | TC-29-01, TC-29-02, TC-29-03 |
| FR-30 | Buluşma yeri | Listings; POST /listings | TC-30-01 |
| FR-32 | Yönetici: kullanıcılar ve ilanlar | Admin; GET /admin/users, PATCH /admin/users/:id/status, PATCH /admin/listings/:id/remove | TC-32-01, TC-32-02, TC-32-03, TC-32-04 |
| FR-33 | Yönetici: kategoriler | Admin; POST/PATCH /admin/categories, /admin/categories/:id | TC-33-01, TC-33-02, TC-33-03 |
| FR-34 | Üniversite filtresi | Listings; GET /listings | TC-34-01, TC-34-02 |
| FR-35 | Acil işareti | Listings; GET /listings, POST /listings | TC-35-01, TC-35-02 |
| FR-50 | Benzer ilanlar | AI; GET /listings/:id/similar | TC-50-01, TC-50-02 |
| FR-51 | Sürdürülebilirlik sayaçları | Sustainability; GET /stats/sustainability | TC-51-01, TC-51-02 |
| FR-52 | Kategori önerisi | AI; GET /categories/suggest | TC-52-01, TC-52-02 |
| FR-53 | Fotoğrafla arama | AI; POST /search/image | TC-53-01, TC-53-02 |
| NFR-01 | Şifrelerin hash'lenmesi | Auth modülü; USERS.password\_hash | TC-NFR01-01 |
| NFR-02 | 24 saatlik JWT | Auth modülü; JWT guard (MK-03, DA-07) | TC-NFR02-01 |
| NFR-03 | Admin rolü kontrolü | Admin modülü; /admin endpoint'lerinde rol guard'ı | TC-NFR03-01 |
| NFR-04 | Sunucu tarafında doğrulama | Global doğrulama katmanı; DTO sınıfları (MK-01) | TC-NFR04-01 |
| NFR-05 | Deneme sınırı | Auth modülü; deneme sınırı (POST /auth/login, POST /auth/verify-email) | TC-NFR05-01 |
| NFR-06 | Gizlilik ve KVKK metni | Users modülü (GET /users/:id); kayıt ekranı (Şekil 5.6) | TC-NFR06-01 |
| NFR-07 | İlan listesi yükleme süresi | Listings modülü; sayfalama ve indeksler (GET /listings) | TC-NFR07-01 |
| NFR-08 | Fotoğraf sınırları | Listings modülü; yükleme sınırları (POST /listings, MK-04) | TC-NFR08-01 |
| NFR-09 | 3 dakikada ilk ilan | İlan formu ve navigasyon (Şekil 5.2 ve 5.9, Tablo 5.1) | TC-NFR09-01 |
| NFR-10 | Anlaşılır hata mesajları | Sunucu hata mesajları; uygulamada tek istek katmanı | TC-NFR10-01 |
| NFR-11 | Yapay zekâ servisi olmadan çalışma | AI modülü; 3 saniye zaman aşımı (MK-02, DA-09) | TC-NFR11-01 |
| NFR-12 | Tutarlı hatalar, çökmeme | Global hata filtresi; uygulamada tek istek katmanı | TC-NFR12-01 |
| NFR-13 | Android ve iOS kod tabanı | Flutter mobil uygulama (DA-01) | TC-NFR13-01 |
| NFR-14 | Onaylı pull request'ler | GitHub iş akışı (7.1, B-05) | TC-NFR14-01 |
| NFR-15 | Sıfır maliyet | Teknoloji seçimleri (7.1, MK-04, MK-05) | TC-NFR15-01 |
| NFR-16 | İngilizce arayüz | Tüm uygulama ekranları; sunucu hata mesajları (DA-01) | TC-NFR16-01 |

# **7\. Proje Yönetimi ve Uygulama Planı**

## **7.1 Önerilen Teknolojiler ve Gerekçeleri**

Sistem, ücretsiz ve açık kaynaklı araçlarla kurulur; proje bütçesi 0 TL'dir. Mobil uygulama veritabanına doğrudan bağlanmaz, tüm istekler REST API üzerinden geçer.

| Katman | Teknoloji | Gerekçe | Değerlendirilen alternatif |
| :---- | :---- | :---- | :---- |
| Mobil uygulama | Flutter (Dart) \[11\] | Tek kod tabanıyla Android ve iOS; ekipte Flutter eğitimi olan üye var | Ionic \+ Angular: web bilgisini kullanır ama daha az "native" his verir |
| Sunucu | NestJS (Node.js, TypeScript) \[12\] | Modüler yapısı Angular'a benzer; ekipte Angular deneyimi var | Express: daha basit ama yapıyı elle kurmak gerekir |
| Veritabanı | PostgreSQL \+ TypeORM \[13\], \[14\] | Veriler ilişkisel (ilan, kullanıcı, teklif); ücretsiz; ER tasarımına uygun | Firebase: Cloud Storage artık Blaze (kullanıldıkça öde) planı gerektiriyor; Firestore ilişkisel değil |
| Yapay zekâ | Python, FastAPI \[15\], scikit-learn \[8\], \[9\], PyTorch ve torchvision | TF-IDF, cosine similarity ve görsel arama için önceden eğitilmiş CNN modelleri (ör. ResNet) hazır; ücretli API gerekmez | Ücretli LLM API'leri: 0 TL kuralına aykırı |
| Kimlik doğrulama | JWT \[16\], bcrypt, e-posta doğrulama kodu | Standart, durumsuz (stateless) ve mobil istemciye uygun | Oturum (session) tabanlı doğrulama |
| E-posta | Nodemailer \+ SMTP \[17\] | Doğrulama kodu için yeterli, ücretsiz | Hazır e-posta servisleri |
| Fotoğraf depolama | Sunucudaki uploads klasörü | Maliyetsiz; veritabanında yalnızca dosya yolu tutulur | Bulut depolama servisleri |
| Test | Flutter test \[11\], Jest \[18\], pytest \[19\], Postman \[20\] | Her katmanın kendi test aracı | Yalnızca elle test |
| Ekip araçları | GitHub \[21\], Figma \[22\], draw.io \[23\] | Ortak kod, ekran ve UML tasarımı | — |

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
| Yaren | NestJS sunucu ve API | 7.1, NFR'ler (2.3), sistem mimarisi (4.1), modüller (4.2), class diyagramı, API tanımları (4.6), güvenlik, hata yönetimi ve performans (4.7), NFR test case'leri (6.2) |
| Ada | PostgreSQL \+ yapay zekâ \+ test planı | FR-50–59, ER diyagramı, Bölüm 6 (test planı, RTM), kaynakça |

## **7.3 Zaman Planı, Kilometre Taşları ve Gantt Şeması (Pınar)**

Proje takvimi Şekil 7.1'deki Gantt şemasında gösterilmiştir. Birinci dönemin son iki haftası (4–17 Ocak) ve ikinci dönemin son iki haftası sınav dönemi olduğu için bu haftalara proje işi planlanmamıştır. Dönemler arasındaki beş haftalık tatil, geliştirme ortamının kurulmasına ve kullanılacak teknolojilerin öğrenilmesine ayrılmıştır.  
![gantt-chart](gorseller/gantt-chart.png)  
***Şekil 7.1: RECAMPUS proje zaman planı (Gantt şeması)***  
Mavi çubuklar birinci dönemin analiz ve tasarım işlerini, turuncu çubuklar ikinci dönemin geliştirme işlerini, kırmızı işaretler ise danışman görüşmelerini ve rapor teslimini gösterir. İş paketi numaraları 7.2'deki WBS ile aynıdır.  
Projenin kilometre taşları aşağıda verilmiştir:

| \# | Kilometre taşı | Tarih | Durum |
| :---- | :---- | :---- | :---- |
| M1 | 1\. danışman görüşmesi | 24 Kasım 2026 | Tamamlandı |
| M2 | 2\. danışman görüşmesi | 1 Aralık 2026 | Tamamlandı |
| M3 | 3\. danışman görüşmesi | 15 Aralık 2026 | Tamamlandı |
| M4 | Dönem 1 final rapor teslimi | 20 Aralık 2026 | Planlandı |
| M5 | Geliştirme ortamı hazır | 21 Şubat 2027 | Planlandı |
| M6 | Temel akış çalışıyor (kayıt, giriş, ilan oluşturma) | 21 Mart 2027 | Planlandı |
| M7 | Takas, mesajlaşma ve bildirimler tamamlandı | 18 Nisan 2027 | Planlandı |
| M8 | Yapay zekâ özellikleri entegre edildi | 2 Mayıs 2027 | Planlandı |
| M9 | Tüm Must gereksinimler tamamlandı, sistem testi bitti | 16 Mayıs 2027 | Planlandı |
| M10 | Final rapor, demo ve sunum | 23 Mayıs 2027 | Planlandı |

## **7.4 Risk Analizi (Şevval)**

Proje geliştirme ve demo sürecinde karşılaşılabilecek teknik, operasyonel ve takvim kaynaklı riskler belirlenmiş; her bir risk olasılık ve etki düzeyine göre değerlendirilerek önleyici tedbirler ve B planları Tablo 7.1'de tanımlanmıştır.

**Tablo 7.1: RECAMPUS Proje Risk Analizi ve Azaltma Planı**

| Risk ID | Risk Tanımı | Olasılık | Etki | Azaltma Stratejisi ve B Planı | İlgili |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **R-01** | **Yapay zekâ servisinin yavaş yanıt vermesi veya devre dışı kalması: Python (FastAPI) servisinin kategori önerisi, benzer ilan veya fotoğrafla arama sırasında 3 saniyeyi aşması ya da yanıt vermemesi.** | **Orta** | **Orta** | **NestJS** AI **modülünde 3 saniyelik zaman aşımı uygulanır; servis yanıt vermezse boş sonuç döndürülür ve öğrenci manuel kategori seçimiyle temel pazar yeri işlevlerini kesintisiz kullanmaya devam eder.** | **B-02, DA-09, NFR-11** |
| **R-02** | **Doğrulama e-postalarının gecikmesi veya spam klasörüne düşmesi: Ücretsiz SMTP sunucusunun gönderim sınırına takılması ya da üniversite e-posta sunucularının 6 haneli doğrulama kodunu engellemesi.** | **Orta** | **Yüksek** | **Doğrulama ekranında spam klasörü uyarısı ve yeni kod isteme (**Resend Code**) seçeneği sunulur; desteklenen üniversite e-posta adresleriyle 1–2. haftada erken test yapılır.** | **B-01, FR-03, DA-03** |
| **R-03** | **Yerel ağ ve tek dizüstü bilgisayar bağımlılığı: Sunucu bileşenlerinin (NestJS, PostgreSQL, Python servisi,** uploads**) çalıştığı ekip bilgisayarında demo sırasında ağ kesintisi veya IP değişimi yaşanması.** | **Düşük** | **Yüksek** | **Demo için sabit yerel ağ/kişisel erişim noktası yapılandırılır, veritabanı ve fotoğraf klasörünün düzenli yedeği alınır ve 13\. haftada tam demo provası gerçekleştirilir.** | **K-04, V-05, MK-05** |
| **R-04** | **Yeni teknolojilerin öğrenme eğrisi ve takvim sıkışması: Flutter, NestJS ve TypeORM kurulumu ile öğrenme sürecinin uzayarak 13 haftalık geliştirme takvimini geciktirmesi.** | **Orta** | **Yüksek** | **Dönem arası 5 haftalık tatil (**WBS 2.1**) kurulum ve prototiplere ayrılır; 4.6'daki API uç noktaları erken sabitlenir ve önce** Must **öncelikli gereksinimler tamamlanır.** | **K-02, WBS 2.1, 7.5** |
| **R-05** | **Kod birleştirme çakışmaları ve entegrasyon hataları: Dört ekip üyesinin mobil, sunucu ve yapay zekâ katmanlarında eşzamanlı geliştirdiği kodların birleştirilirken uyumsuzluk çıkarması.** | **Orta** | **Orta** | **GitHub üzerinde özellik dalları (feature branch) kullanılır, her değişiklik en az bir ekip üyesinin Pull Request onayıyla ana dala eklenir ve haftalık entegrasyon kontrolleri yapılır.** | **K-03, NFR-14** |
| **R-06** | **Yüksek boyutlu fotoğrafların ağ ve disk yükü oluşturması: Kullanıcıların büyük boyutlu görseller yükleyerek yerel ağ aktarımını yavaşlatması ve sunucu disk alanını doldurması.** | **Düşük** | **Orta** | **Fotoğraflar sunucuya gönderilmeden önce cihazda uzun kenarı en fazla 1280 piksel olacak şekilde sıkıştırılır; sunucuda ilan başına en fazla 5 fotoğraf ve 5 MB sınırı uygulanır.** | **FR-21, NFR-08, SR-05** |
| **R-07** | **Üniversite e-posta alt alan adı farklılıkları: Antalya'daki beş üniversitenin farklı öğrenci e-posta uzantıları (**@ogr...**,** @std...**) nedeniyle geçerli öğrencilerin kayıtta reddedilmesi.** | **Düşük** | **Orta** | Geliştirme başında beş üniversitenin gerçek öğrenci e-posta uzantıları kontrol edilir. Bir üniversite birden fazla uzantı kullanıyorsa UNIVERSITIES tablosundaki tek email\_domain alanı, her uzantı için bir satır tutan ayrı bir tabloya taşınır. | **FR-02, V-02** |

## **7.5 Gelecek Dönem Uygulama Yol Haritası (Pınar)**

İkinci dönem 22 Şubat 2027'de başlar ve 15 hafta sürer. Son iki hafta sınav dönemi olduğu için geliştirme 13 haftaya planlanmıştır. Önce temel akış (kayıt ve ilan), ardından takas ve mesajlaşma, sonra yapay zekâ özellikleri geliştirilir; böylece Must gereksinimler öncelikli olarak tamamlanır. Backend sütunundaki modül adları 4.2 ile aynıdır.

| Hafta | Backend (Yaren) | Mobil (Pınar) | Mobil (Şevval) | Veritabanı / AI / Test (Ada) | Hafta sonunda çalışan |
| :---- | :---- | :---- | :---- | :---- | :---- |
| Ara tatil (18 Oca – 21 Şub) | NestJS proje iskeleti, modül klasörleri | Flutter proje iskeleti, navigasyon | Flutter öğrenme, tema | PostgreSQL kurulumu, şema | Herkesin bilgisayarında proje açılıyor |
| 1–2 (22 Şub – 7 Mar) | Auth modülü (kayıt, doğrulama, JWT) | Ana sayfa iskeleti | Kayıt, doğrulama ve giriş ekranları | Tablolar, örnek veri | Kayıt ve giriş |
| 3–4 (8 – 21 Mar) | Listings modülü (ilan, fotoğraf, kategori) | İlan oluşturma, listeleme ve detay ekranları, fotoğraf küçültme (SR-05) | Profil ekranları | Kategori verisi | İlan verme ve görüntüleme |
| 5–6 (22 Mar – 4 Nis) | Listings arama ve filtre, Messaging modülü | Arama ve filtre, favoriler, acil işareti | Mesajlaşma ekranları | Index'ler, ilk test case'ler | Arama ve mesajlaşma |
| 7–8 (5 – 18 Nis) | Exchange ve Notifications modülleri, Users (puanlama) | Takas teklifleri, ilan durumları | Bildirimler, puanlama | Entegrasyon testleri | Takas akışı uçtan uca |
| 9–10 (19 Nis – 2 May) | AI modülü (Python servisine bağlantı) | Benzer ilanlar, fotoğrafla arama ekranı | Formda kategori önerisi | TF-IDF ve CNN (PyTorch \[24\]) ile görsel arama | Yapay zekâ özellikleri |
| 11 (3 – 9 May) | Admin ve Sustainability modülleri | Admin ekranları | Arayüz düzeltmeleri | Sürdürülebilirlik sayaçları | Tüm Must gereksinimler |
| 12 (10 – 16 May) | Hata düzeltme | Hata düzeltme | Hata düzeltme | Sistem testi (Android) | Test edilmiş sürüm |
| 13 (17 – 23 May) | Demo provası, rapor | Rapor, sunum | Rapor, sunum | Test sonuçları raporu | Final sunum hazır |

# **8\. Sonuç ve Kaynakça**

## **8.1 Özet (Pınar)**

RECAMPUS, Antalya'daki beş üniversitenin öğrencilerinin kullanılabilir durumdaki eşyalarını satabildiği, takas edebildiği, ücretsiz verebildiği ve aradıkları ürünler için ilan açabildiği bir mobil platformdur. Projenin amacı, kampüste hâlâ kullanılabilir olan ürünlerin atılmasını önlemek ve öğrenciler arasında güvenilir, ücretsiz bir paylaşım kanalı oluşturmaktır. Proje bu nedenle başta SDG 12 olmak üzere ilgili Sürdürülebilir Kalkınma Amaçlarına göre değerlendirilmiş ve sürdürülebilirlik etkisi tahmini değerlerle değil, gerçek işlem verisiyle ölçülecek şekilde tasarlanmıştır (1.5, 2.6).  
Bu dönem sistemin analiz, tasarım ve planlama aşamaları tamamlanmıştır. Gereksinim belirtiminde 27 fonksiyonel, 16 fonksiyonel olmayan ve 7 sürdürülebilirlik gereksinimi tanımlanmış, her biri öncelik ve kabul kriteriyle ilişkilendirilmiştir. Sistem analizi kapsamında genel use case diyagramı, sekiz ana use case için ayrıntılı açıklamalar ve üç activity diyagramı hazırlanmıştır. Tasarım aşamasında Flutter, NestJS, PostgreSQL ve Python yapay zekâ servisinden oluşan mimari; class, sequence ve ER diyagramları ile REST API tanımları ortaya konmuş, kullanıcı arayüzü Figma'da wireframe olarak tasarlanmıştır.  
Test planında birim, entegrasyon ve sistem testlerinden oluşan bir strateji, 85 test case ve gereksinimleri tasarım bileşenleri ile testlere bağlayan izlenebilirlik matrisi hazırlanmıştır. Proje yönetimi bölümünde iş kırılım yapısı, Gantt şeması, risk analizi ve ikinci dönem için 13 haftalık uygulama yol haritası tanımlanmıştır. Böylece sistem, ikinci dönemde doğrudan geliştirmeye geçilebilecek şekilde hazırdır.

## **8.2 Beklenen Zorluklar ve Sonraki Adımlar (Pınar)**

İkinci dönemde karşılaşılması en olası zorluklar 7.4'teki risk analizinde belirlenmiştir. En kritik risk, ekibin Flutter, NestJS ve TypeORM ile ilk kez uçtan uca bir proje geliştirecek olmasıdır (R-04). Öğrenme sürecinin uzaması 13 haftalık geliştirme takvimini sıkıştırabileceği için dönem arası kurulum ve prototiplere ayrılmış, Must öncelikli gereksinimler takvimin başına yerleştirilmiştir. İkinci önemli zorluk, doğrulama e-postalarının gecikmesi veya spam klasörüne düşmesidir (R-02). Platformun tamamı üniversite e-postasıyla doğrulamaya dayandığı için bu akış, beş üniversitenin alan adlarıyla geliştirmenin ilk haftalarında test edilecektir (R-07). Son olarak yapay zekâ servisinin yavaş yanıt vermesi ya da devre dışı kalması (R-01) 3 saniyelik zaman aşımıyla sınırlandırılmıştır; servis çalışmasa bile temel pazar yeri işlevleri kesintisiz kalacaktır.  
Rapor danışman geri bildirimlerine göre düzeltilip 20 Aralık'ta teslim edildikten sonra, 18 Ocak – 21 Şubat arasındaki dönem arası geliştirme ortamının kurulumu ve teknolojilerin öğrenilmesi için kullanılacaktır (WBS 2.1). Bu sürede proje iskeletleri ve veritabanı hazırlanacak, 4.6'daki API uç noktaları sabitlenecektir. İkinci dönem 22 Şubat'ta kimlik doğrulama modülüyle başlayacak; ilan, arama ve mesajlaşma, takas ve bildirim, yapay zekâ ve yönetici işlevleri 7.5'teki sırayla geliştirilecek, son haftalarda sistem testi ve final demosu yapılacaktır.

## **8.3 Kaynakça (Ada)**

\[1\] I. Williams and L. Powell, “Sustainable resource management by students at higher education institutions,” Detritus, vol. 6, pp. 11–24, 2019, doi: 10.31025/2611-4135/2019.13813.

\[2\] V. Ö. Akgün and A. Mezde, “The impact of consumer motivation on repurchase in online second-hand shopping experience: An application on aimed at measuring university student tendencies,” Third Sector Social Economic Review, vol. 59, no. 4, pp. 2643–2666, 2024, doi: 10.15659/3.sektor-sosyal-ekonomi.24.11.2555.

\[3\] Dolap, “Dolap’ta alıcı hizmet bedeli & Satıcı komisyonu.” \[Online\]. Available: https\://dolap-help.freshdesk.com/support/solutions/articles/150000041487. \[Accessed: Dec. 19, 2026\].

\[4\] Dolap, “Kargo gönderim ücretini kim öder?” \[Online\]. Available: https\://dolap-help.freshdesk.com/support/solutions/articles/150000088294. \[Accessed: Dec. 19, 2026\].

\[5\] Facebook Help Center, “Facebook Marketplace’te Alışveriş Koruması nasıl çalışır?” \[Online\]. Available: https\://www\.facebook.com/help/228307904608701. \[Accessed: Dec. 19, 2026\].

\[6\] United Nations, “Transforming our world: the 2030 Agenda for Sustainable Development,” UN General Assembly Resolution A/RES/70/1, 2015\. \[Online\]. Available: https\://sdgs.un.org/2030agenda. \[Accessed: Dec. 11, 2026\].

\[7\] Republic of Türkiye, “Personal Data Protection Law,” Law No. 6698, Official Gazette, no. 29677, Apr. 7, 2016\. \[Online\]. Available: https\://www\.kvkk.gov.tr/Icerik/6649/Personal-Data-Protection-Law. \[Accessed: Dec. 19, 2026\].

\[8\] scikit-learn developers, “TfidfVectorizer.” \[Online\]. Available: https\://scikit-learn.org/stable/modules/generated/sklearn.feature\_extraction.text.TfidfVectorizer.html. \[Accessed: Dec. 11, 2026\].

\[9\] scikit-learn developers, “Cosine Similarity.” \[Online\]. Available: https\://scikit-learn.org/stable/modules/generated/sklearn.metrics.pairwise.cosine\_similarity.html. \[Accessed: Dec. 11, 2026\].

\[10\] K. He, X. Zhang, S. Ren, and J. Sun, “Deep Residual Learning for Image Recognition,” in *Proc. IEEE Conf. Computer Vision and Pattern Recognition (CVPR)*, 2016, pp. 770–778, doi: 10.1109/CVPR.2016.90.

\[11\] Flutter, “Flutter Documentation.” \[Online\]. Available: https\://docs.flutter.dev/. \[Accessed: Dec. 11, 2026\].

\[12\] NestJS, “NestJS Documentation.” \[Online\]. Available: https\://docs.nestjs.com/. \[Accessed: Dec. 11, 2026\].

\[13\] PostgreSQL Global Development Group, “PostgreSQL Documentation.” \[Online\]. Available: https\://www\.postgresql.org/docs/. \[Accessed: Dec. 11, 2026\].

\[14\] TypeORM, “TypeORM Documentation.” \[Online\]. Available: https\://typeorm.io/docs/. \[Accessed: Dec. 11, 2026\].

\[15\] FastAPI, “FastAPI Documentation.” \[Online\]. Available: https\://fastapi.tiangolo.com/. \[Accessed: Dec. 11, 2026\].

\[16\] M. Jones, J. Bradley, and N. Sakimura, “JSON Web Token (JWT),” RFC 7519, May 2015\. \[Online\]. Available: https\://www\.rfc-editor.org/rfc/rfc7519. \[Accessed: Dec. 11, 2026\].

\[17\] Nodemailer, “Nodemailer Documentation: SMTP Transport.” \[Online\]. Available: https\://nodemailer.com/smtp.html. \[Accessed: Dec. 11, 2026\].

\[18\] Jest, “Jest Documentation.” \[Online\]. Available: https\://jestjs.io/docs/getting-started. \[Accessed: Dec. 11, 2026\].

\[19\] pytest developers, “pytest Documentation.” \[Online\]. Available: https\://docs.pytest.org/en/stable/. \[Accessed: Dec. 11, 2026\].

\[20\] Postman, “Postman Documentation.” \[Online\]. Available: https\://learning.postman.com/docs/. \[Accessed: Dec. 11, 2026\].

\[21\] GitHub, “GitHub Docs.” \[Online\]. Available: https\://docs.github.com/. \[Accessed: Dec. 11, 2026\].

\[22\] Figma, “Figma Help Center.” \[Online\]. Available: https\://help.figma.com/. \[Accessed: Dec. 11, 2026\].

\[23\] draw.io, “draw.io Documentation.” \[Online\]. Available: https\://www\.drawio.com/docs/. \[Accessed: Dec. 11, 2026\].

\[24\] PyTorch Contributors, “ResNet,” Torchvision Documentation. \[Online\]. Available: https\://docs.pytorch.org/vision/stable/models/resnet.html. \[Accessed: Dec. 19, 2026\].
