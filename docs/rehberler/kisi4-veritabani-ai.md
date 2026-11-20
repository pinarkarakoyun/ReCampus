# Kişi 4 – Kişisel Proje Rehberi

**Rol:** PostgreSQL veritabanı + yapay zekâ (benzer ilan önerisi) + test planı
**Klasörün:** `ai/` (Dönem 2) · `docs/` (şimdi)

> Önce [GitHub Rehberi](github-rehberi.md)'ni oku. Bu rehber "ne yapacağım?" sorusunun cevabı.

---

## 1. Rolün tek cümlede

Uygulamanın **verilerinin nasıl saklanacağını** tasarlıyorsun, **benzer ilan önerisi** yapan küçük yapay zekâ servisini yapıyorsun ve projenin **nasıl test edileceğini** planlıyorsun.

---

## 2. Senin alanındaki işler

### Veritabanı
Hangi tablolar olacak, her tabloda hangi alanlar var, tablolar birbirine nasıl bağlı.

Planlanan çekirdek tablolar: `users`, `universities`, `categories`, `listings`, `listing_images`, `favorites`, `conversations`, `messages`, `exchange_offers`, `reviews`, `reports`, `notifications`.

**Önemli tasarım kararı:** Satış, takas, ücretsiz ve "aranıyor" ilanları **tek** `listings` tablosunda durur, `listing_type` alanıyla ayrılır.

### Yapay zekâ: benzer ilan önerisi
Bir kullanıcı bir ilana baktığında ona benzeyen ilanlar gösterilir.

**Nasıl çalışır? (basitçe)**
1. Her ilanın başlığı ve açıklaması sayılara çevrilir (**TF-IDF**: bir kelime bu ilanda ne kadar önemli?)
2. İki ilanın sayıları ne kadar benziyorsa ilanlar o kadar benzer kabul edilir (**cosine similarity**)
3. En benzer 5 ilan döndürülür

Örnek: "Calculus 1 ders kitabı" ilanına bakan birine "Calculus 2 kitabı" ve "Lineer Cebir kitabı" önerilir.

Opsiyonel (zaman kalırsa): otomatik kategori önerisi, fiyat aralığı önerisi.

### Sürdürülebilirlik sayaçları
Yeniden kullanılan, takas edilen ve ücretsiz verilen ürün sayısı. Bunlar uydurma değil, veritabanındaki gerçek işlemlerden hesaplanır.

### Test planı
Hangi özelliğin nasıl test edileceği ve hangi gereksinimin hangi testle doğrulandığı.

**Gereksinim numaraların:** `FR-50` ile `FR-59` arası (öneri ve sayaçlar). Test numaraları: `TC-01`, `TC-02`...

---

## 3. Dönem 1 görevlerin (sadece doküman, kod yok)

### 1. Görüşmeye kadar (26-27 Kasım)
- [ ] GitHub hesabı aç, kullanıcı adını Pınar'a gönder, daveti kabul et
- [ ] GitHub rehberini oku, `docs/` klasöründe ilk küçük PR'ını aç
- [ ] Kendi alanının **ham FR listesi** (FR-50 – FR-59)

### 2. Görüşmeye kadar (5-6 Aralık)
- [ ] **ER diyagramı** (ilk taslak): tablolar, alanlar, ilişkiler (draw.io)
- [ ] Kendi FR'lerin için use case açıklaması ("benzer ilanları görüntüle")
- [ ] Yapay zekâ yaklaşımının kısa açıklaması (TF-IDF + cosine similarity, neden bu yöntem)

### 3. Görüşmeye kadar (15-16 Aralık)
- [ ] **ER diyagramının son hâli + tablo açıklamaları:** her alanın tipi, birincil/yabancı anahtarlar, kısıtlar (ör. "e-posta benzersiz olmalı")
- [ ] **Test stratejisi:** unit, integration, system test ne demek ve projede nasıl uygulanacak
- [ ] **Test case'ler:** ana FR'ler için (aşağıdaki örneğe bak)
- [ ] **Requirements Traceability Matrix (RTM):** her FR'nin hangi tasarım parçasına ve hangi teste bağlı olduğu
- [ ] **Kaynakça:** herkesin kullandığı kaynakları topla

### Test case örneği (rapora bu formatta)

| Test No | Gereksinim | Adımlar | Beklenen sonuç |
|---|---|---|---|
| TC-01 | FR-02 | Üniversite dışı e-postayla kayıt olmayı dene | "Sadece üniversite e-postası kabul edilir" hatası |
| TC-02 | FR-20 | Başlık, fiyat ve fotoğrafla ilan oluştur | İlan listede görünür |

### RTM örneği

| Gereksinim | Use case | Tasarım (class / API) | Test |
|---|---|---|---|
| FR-02 | UC-02 | `AuthService`, `POST /auth/register` | TC-01 |
| FR-20 | UC-20 | `ListingService`, `POST /listings` | TC-02 |

⚠️ RTM için herkesin FR numaralarını **değiştirmeden** kullanması şart. Biri numara değiştirirse RTM bozulur.

---

## 4. Kiminle ne konuşacaksın?

| Kiminle? | Ne için? |
|---|---|
| **Kişi 3** | ER diyagramı ile class diagram uyumu, AI servisinin API'si |
| **Pınar** | İlan ve takas tabloları |
| **Kişi 2** | Kullanıcı, mesaj ve bildirim tabloları |
| **Herkes** | Test case'ler için FR listeleri |

---

## 5. Dönem 2'de ne yapacaksın?

1. Veritabanı şemasının Kişi 3 ile birlikte kurulması (TypeORM)
2. Sunum için 50-100 örnek ilan (öneriler az veriyle zayıf kalır)
3. Python + FastAPI ile öneri servisi
4. Sürdürülebilirlik sayaçlarının hesaplanması
5. Test planındaki testlerin uygulanması ve sonuçların raporlanması

---

## 6. Öğrenmen gerekenler (bu sırayla)

| # | Konu | Ne zaman? | Nereden? |
|---|---|---|---|
| 1 | Git temelleri | **Şimdi** | GitHub rehberi |
| 2 | ER diyagramı (varlık, ilişki, 1-N, N-N) | **Şimdi** | Veritabanı dersi notları + draw.io ER şablonları |
| 3 | Test türleri ve test case yazımı | **Şimdi** | Yazılım mühendisliği dersi notları |
| 4 | PostgreSQL temelleri | Tatil | postgresql.org → Documentation → Tutorial |
| 5 | TF-IDF ve cosine similarity | Tatil | scikit-learn.org → `TfidfVectorizer`, `cosine_similarity` |
| 6 | FastAPI ile küçük bir API | Dönem 2 başı | fastapi.tiangolo.com → Tutorial |

---

## 7. Kurulum (tatilde, Dönem 2'den önce)

1. PostgreSQL'i kur (Kişi 3 ile aynı sürüm olsun)
2. Python 3'ü kur, sanal ortam aç: `python3 -m venv .venv`
3. Paketler: `pip install scikit-learn fastapi uvicorn`

---

## 8. Dikkat edilecekler

- **ER diyagramı ile class diagram uyumlu olmalı.** Hoca diyagramlar arasındaki tutarlılığa özellikle bakıyor.
- **Sürdürülebilirlik sayaçları gerçek veriden hesaplanır.** "Şu kadar ton atık önlendi" gibi uydurma rakamlar raporda yer almasın.
- **Yapay zekâ çekirdek özelliklere bağlı değil.** AI servisi çalışmasa bile uygulama çalışmaya devam etmeli. Bunu raporda da belirt.
