# Pınar – Kişisel Proje Rehberi

**Rol:** Ekip lideri + Flutter (ilan, takas ve admin ekranları)
**Klasörün:** `mobile/` (Dönem 2) · `docs/` (şimdi)

> Önce [GitHub Rehberi](github-rehberi.md)'ni oku. Bu rehber "ne yapacağım?" sorusunun cevabı.

---

## 1. Rolün tek cümlede

Ekibin koordinasyonunu yapıyorsun ve uygulamanın **ilan, arama, takas ve yönetici (admin)** tarafındaki ekranlarından sorumlusun. Dönem 1'de bu ekranların gereksinimlerini, use case'lerini ve tasarımlarını, Dönem 2'de ise Flutter kodunu yazacaksın.

---

## 2. Senin alanındaki özellikler

| Özellik | Açıklama |
|---|---|
| İlan oluştur / düzenle / sil | Satış, takas, ücretsiz, "aranıyor" türleri; fotoğraf ekleme |
| İlan listesi ve detay | Ana sayfa, ilan kartları, detay sayfası |
| Arama ve filtre | Kategori, fiyat, durum, işlem türü, **ders kodu** |
| Favoriler | İlanı kaydetme |
| Takas teklifi akışı | Teklif ver → beklemede / kabul / red / iptal → tamamlandı |
| İşlemi tamamla | Satıldı / takas edildi / verildi |
| Kampüs buluşma noktası | Önceden tanımlı noktalardan seçim |
| Şikayet | İlan veya kullanıcı şikayet etme |
| Admin ekranları | Kullanıcı, ilan, şikayet ve kategori yönetimi |

**Gereksinim numaraların:** `FR-20` ile `FR-49` arası. Use case numaraların da aynı aralıkta (`UC-20`...). Böylece kimse aynı numarayı kullanmaz.

---

## 3. Dönem 1 görevlerin (sadece doküman, kod yok)

### 1. Görüşmeye kadar (26-27 Kasım)
- [ ] GitHub reposunu aç, ekibi collaborator olarak ekle
- [ ] Jira panosunu kur, bu rehberlerdeki görevleri kart olarak ekle
- [ ] Bölüm 1'i (problem, kapsam, benzer sistemler, önerilen çözüm) tamamla
- [ ] Kendi alanının **ham FR listesini** yaz (FR-20 – FR-49)
- [ ] 1. görüşmenin gündemini ve hocaya sorulacak soruları hazırla
- [ ] Görüşmeden sonra Meeting Minutes formunu doldurup `docs/toplantilar/` klasörüne ekle

### 2. Görüşmeye kadar (5-6 Aralık)
- [ ] FR'lerini son hâline getir: numaralı, öncelikli (Must / Should / Nice), kabul kriterli
- [ ] Kendi alanının **use case açıklamalarını** yaz (aktör, ön koşul, ana akış, alternatif akış, son koşul)
- [ ] **Activity diagram:** en az "ilan oluşturma" ve "takas teklifi akışı" (draw.io)
- [ ] Kendi ekranlarının **kaba wireframe'leri** (kâğıtta bile olur)
- [ ] Risk analizinin ilk taslağı
- [ ] Toplantı tutanağı

### 3. Görüşmeye kadar (15-16 Aralık)
- [ ] Takas ve ilan oluşturma için **sequence diagram** (Kişi 3 ile birlikte)
- [ ] Kendi ekranlarının **Figma mockup'ları** (ilan, takas, admin)
- [ ] **Navigasyon yapısı:** hangi ekrandan hangi ekrana geçiliyor (Kişi 2 ile ortak)
- [ ] **Bölüm 7:** WBS, Gantt chart, milestone'lar, risk analizi, Dönem 2 yol haritası
- [ ] **Bölüm 8:** sonuç bölümü
- [ ] Toplantı tutanağı

### 16-20 Aralık
- [ ] Hocanın düzeltmelerini dağıt, tüm raporu son kez oku
- [ ] İngilizce çeviriyi koordine et, PDF'i teslim et

---

## 4. Kiminle ne konuşacaksın?

| Kiminle? | Ne için? |
|---|---|
| **Kişi 2** | Ekranlar arası geçişler, ortak tasarım dili (renkler, butonlar) |
| **Kişi 3** | İlan ve takas için hangi API'ler gerekecek (sequence diagram) |
| **Kişi 4** | `listings` ve `exchange_offers` tablolarının alanları (ER diyagramı) |

---

## 5. Dönem 2'de ne yapacaksın?

Senin alanındaki ekranları Flutter ile kodlayacaksın. Önerilen sıra:

1. İlan listesi ve detay ekranı (önce sahte veriyle, sonra API'den)
2. İlan oluşturma formu + fotoğraf seçme (`image_picker`)
3. Arama ve filtre ekranı
4. Takas teklifi ekranları
5. Admin ekranları

---

## 6. Öğrenmen gerekenler (bu sırayla)

| # | Konu | Ne zaman? | Nereden? |
|---|---|---|---|
| 1 | Git temelleri | **Şimdi** | GitHub rehberi |
| 2 | draw.io ile use case ve activity diagram | **Şimdi** | draw.io içindeki UML şablonları |
| 3 | Figma temelleri (frame, bileşen, prototip) | **Şimdi** | Figma'nın kendi başlangıç eğitimleri |
| 4 | Flutter widget'ları tekrarı (`Column`, `ListView`, `Card`, formlar) | Tatil | docs.flutter.dev |
| 5 | Ekranlar arası geçiş (`go_router`) | Tatil | pub.dev'deki `go_router` sayfası |
| 6 | API'den veri çekme (`dio` veya `http`) | Dönem 2 başı | docs.flutter.dev → "Networking" |
| 7 | State management (`provider` veya `riverpod`) | Dönem 2 başı | docs.flutter.dev → "State management" |

---

## 7. Kurulum (tatilde, Dönem 2'den önce)

1. Flutter SDK'yı kur (docs.flutter.dev → Get started → macOS)
2. Android Studio'yu kur, bir Android emülatörü oluştur
3. Terminalde `flutter doctor` çalıştır, kırmızı satır kalmayana kadar düzelt
4. VS Code'a Flutter eklentisini kur

---

## 8. Dikkat edilecekler

- **Liderlik + ekran işi birlikte yoğun.** Bir işi yetiştiremeyeceğini düşünürsen erkenden ekiple paylaş.
- **FR numaralarını değiştirme.** Bir FR'yi silsen bile numarası boş kalsın, çünkü diğer bölümler o numaraya bağlı.
- **Diyagramlar FR'lerle uyumlu olmalı.** Use case'te olan bir özellik FR listesinde de olmalı.
- **Android emülatöründe** bilgisayardaki sunucuya `localhost` ile değil, `10.0.2.2` ile bağlanılır (Dönem 2).
