# RECAMPUS – Graduation Project I Raporu (Taslak, TR)

> Bu dosya raporun Türkçe taslağıdır. Son hâli İngilizceye çevrilecektir.
> Canlı taslak (birlikte düzenlenen doküman): https://claude.ai/artifact/PU2FM5ZT48mkVyuLax4LYp
> Bölümler hocanın "Graduation Project I – Final Documentation Report" belgesindeki 1-8 numaralı başlıkları izler.

**Teslim:** 20 Aralık 2026, 17:00

---

## Görüşmelere göre bölüm durumu

| Bölüm | 1. Görüşme (26-27 Kas) | 2. Görüşme (5-6 Ara) | 3. Görüşme (15-16 Ara) |
|---|---|---|---|
| 1. Introduction & Overview | Biter | | |
| 2. SRS | Başlar | Biter | |
| 3. Use Case Modeling | | Biter | |
| 4. SDD | | Başlar | Biter |
| 5. UI Design | | Başlar | Biter |
| 6. Testing Plan | | | Biter |
| 7. Project Management | Başlar | | Biter |
| 8. Conclusion & References | | | Biter |

---

# 1. Proje Tanıtımı ve Genel Bakış

## 1.1 Problem Tanımı, Motivasyon ve Proje Hedefleri

### Problem tanımı

Üniversite öğrencileri her dönem sonunda ders kitabı, masa lambası, küçük ev eşyası ve kırtasiye gibi hâlâ kullanılabilir durumdaki ürünleri elinde tutar ya da atar. Aynı kampüste başka öğrenciler ise bu ürünlerin aynısını sıfırdan satın alır. Arz ve talep aynı kampüste olmasına rağmen iki tarafı buluşturan öğrenciye özel bir kanal yoktur.

Mevcut genel ikinci el platformları (Letgo, Dolap, Sahibinden, Facebook Marketplace) bu ihtiyacı tam karşılamaz. Bu platformlarda kullanıcıların öğrenci olduğu doğrulanmaz, ders bazlı arama yapılamaz ve takas yalnızca mesajlaşarak, kayıt altına alınmadan yapılabilir.

### Motivasyon

- **Maliyet:** Öğrenciler sınırlı bütçeyle yaşar. Ders kitabı ve yurt eşyası gibi geçici ihtiyaçlar için yeni ürün almak gereksiz bir masraftır.
- **Güven:** Genel platformlarda karşı tarafın kim olduğu bilinmez. Aynı üniversiteden doğrulanmış bir öğrenciyle kampüste elden alışveriş yapmak daha güvenlidir.
- **Sürdürülebilirlik:** Kullanılabilir eşyaların yeniden kullanılması atığı ve yeni üretim ihtiyacını azaltır.
- **Para olmadan paylaşım:** Öğrencilerin bir kısmı ürününü satmak yerine takas etmek veya ücretsiz vermek ister. Mevcut platformlar bu işlemleri ayrı bir akış olarak desteklemez.

### Proje hedefleri

1. Üniversite öğrencileri arasında ikinci el ürün dolaşımını kolaylaştırmak.
2. Satış, takas, ücretsiz verme ve "aranıyor" işlemlerini tek bir ilan yapısıyla desteklemek.
3. Üniversite e-posta adresiyle doğrulanmış, güvenilir bir kampüs topluluğu oluşturmak.
4. Ders koduna ve kategoriye göre arama ile öğrencinin aradığı ürüne hızlı ulaşmasını sağlamak.
5. Platformun sürdürülebilirlik etkisini tahmini iddialarla değil, gerçek işlem verisiyle (yeniden kullanılan, takas edilen, ücretsiz verilen ürün sayısı) göstermek.

## 1.2 Proje Kapsamı, Beklenen Çıktılar ve Sınırlamalar

*Taslak yazılacak. Alınan kararlar:*

- **Platform:** Flutter ile mobil uygulama (Android + iOS destekli kod, demo ve test Android'de).
- **Kapsamdaki özellik grupları:** Çekirdek pazar yeri (kayıt, e-posta doğrulama, profil, ilan, arama/filtre, ders kodu), iletişim ve takas (mesajlaşma, takas teklifi akışı, "aranıyor" ilanları, işlemi tamamlama), güven ve yönetim (şikayet, puanlama, yönetici paneli, bildirimler), sürdürülebilirlik sayaçları.
- **Yönetici paneli:** Mobil uygulamanın içinde, admin rolüyle giriş yapınca açılır.
- **Yapay zekâ:** Benzer ilan önerisi (TF-IDF + cosine similarity) ana özellik. Otomatik kategori önerisi ve fiyat aralığı önerisi opsiyonel.
- **Kapsam dışı:** Uygulama içi ödeme ve kargo (teslim kampüste elden), üniversite öğrenci bilgi sistemi entegrasyonu.

## 1.3 Arka Plan Araştırması ve Benzer Sistemler

*Taslak yazılacak. Karşılaştırma tablosu (ekipçe kontrol edilecek):*

| Özellik | Letgo | Dolap | Sahibinden | FB Marketplace | RECAMPUS |
|---|---|---|---|---|---|
| Öğrenci doğrulaması | Yok | Yok | Yok (araçta e-Devlet) | Yok | Üniversite e-postası |
| Takas | Yok | Yok | İlanda "takasa uygun" notu | Yalnızca mesajla | Teklif + durum akışı |
| Ücretsiz verme | Özel akış yok | Yok | Yok | Ayrı kategori | Ayrı ilan türü |
| "Aranıyor" ilanı | Yok | Yok | Yok | Yok | Var |
| Ders koduna göre arama | Yok | Yok | Yok | Yok | Var |
| Teslim | Konuma göre / kargo | Kargo odaklı | Elden / kargo | Elden, korumasız | Kampüste tanımlı buluşma noktaları |
| Kullanıcıya maliyet | Ücretli öne çıkarma | Komisyon + kargo | Ücretli seçenekler | Ücretsiz | Ücretsiz |
| Sürdürülebilirlik göstergesi | Yok | Yok | Yok | Yok | Gerçek veriyle |

## 1.4 Önerilen Çözüm ve Avantajları

*Taslak yazılacak.*

# 2. Yazılım Gereksinim Belirtimi (SRS)

## 2.1 Paydaşlar ve Kullanıcılar

*Taslak yazılacak.*

## 2.2 Fonksiyonel Gereksinimler (ilk liste)

*Herkes kendi alanının FR'lerini ekleyecek. Numaralandırma: FR-01, FR-02...*

# 3. Sistem Analizi ve Use Case Modelleme

*2. görüşmeye kadar.*

# 4. Yazılım Tasarım Dokümanı (SDD)

*2. ve 3. görüşmeye kadar.*

# 5. Kullanıcı Arayüzü Tasarımı

*2. ve 3. görüşmeye kadar.*

# 6. Test ve Doğrulama Planı

*3. görüşmeye kadar.*

# 7. Proje Yönetimi ve Uygulama Planı

## 7.1 Teknolojiler

| Katman | Teknoloji | Neden? |
|---|---|---|
| Mobil | Flutter (Dart) | Tek kodla Android + iOS; ekipte Flutter eğitimi olan var |
| Sunucu | NestJS (TypeScript) | Angular'a benzer düzenli yapı; ekipte Angular deneyimi var |
| Veritabanı | PostgreSQL + TypeORM | Veriler birbirine bağlı (ilişkisel); ücretsiz; ER tasarımına uygun |
| Yapay zekâ | Python + FastAPI + scikit-learn | ML kütüphaneleri en olgun dil; ücretli API gerekmez |
| Kimlik doğrulama | JWT + bcrypt + e-posta kodu | Standart ve savunması kolay |

## 7.2 Görev dağılımı (teknolojiye göre)

| Kişi | Alan |
|---|---|
| Pınar (lider) | Flutter: ilan, takas, admin ekranları |
| Kişi 2 | Flutter: giriş, profil, mesajlaşma, bildirim ekranları |
| Kişi 3 | NestJS sunucu ve API |
| Kişi 4 | PostgreSQL veritabanı + yapay zekâ + test planı |

# 8. Sonuç ve Kaynaklar

*3. görüşmeye kadar.*
