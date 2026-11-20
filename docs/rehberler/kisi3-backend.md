# Kişi 3 – Kişisel Proje Rehberi

**Rol:** NestJS sunucu ve REST API
**Klasörün:** `backend/` (Dönem 2) · `docs/` (şimdi)

> Önce [GitHub Rehberi](github-rehberi.md)'ni oku. Bu rehber "ne yapacağım?" sorusunun cevabı.

---

## 1. Rolün tek cümlede

Uygulamanın **beynini** yapıyorsun. Telefondaki uygulama "ilanları getir", "takas teklifi gönder" gibi istekleri senin sunucuna yollar. Sunucu kuralları kontrol eder (bu kullanıcı öğrenci mi, bu ilanı silmeye yetkisi var mı?), veritabanıyla konuşur ve cevabı geri gönderir.

```
[Flutter uygulama] ──istek──▶ [NestJS API (SEN)] ──▶ [PostgreSQL]
                   ◀─cevap──                     ──▶ [Python AI servisi]
```

**Neden sen?** NestJS'in yapısı (modül, servis, controller, dependency injection) **Angular'a çok benzer**. Angular deneyimin burada doğrudan işe yarar.

---

## 2. Senin alanındaki işler

| İş | Açıklama |
|---|---|
| Sistem mimarisi | Hangi parça neyle konuşuyor, katmanlar |
| REST API tasarımı | Hangi adres (endpoint) ne yapar, ne alır, ne döner |
| Kimlik doğrulama | JWT, şifre hash'leme (bcrypt), e-posta doğrulama kodu |
| Yetkilendirme | Öğrenci ve admin rolleri |
| Güvenlik, hata yönetimi, performans | Rapordaki tasarım notları |
| Fonksiyonel olmayan gereksinimler | Performans, güvenlik, kullanılabilirlik, güvenilirlik |

**Numaraların:** `NFR-01` ve sonrası (fonksiyonel olmayan gereksinimler).

---

## 3. Dönem 1 görevlerin (sadece doküman, kod yok)

### 1. Görüşmeye kadar (26-27 Kasım)
- [ ] GitHub hesabı aç, kullanıcı adını Pınar'a gönder, daveti kabul et
- [ ] GitHub rehberini oku, `docs/` klasöründe ilk küçük PR'ını aç
- [ ] **Teknoloji seçimi ve gerekçeleri** (Bölüm 7.1): Flutter, NestJS, PostgreSQL, Python neden seçildi, alternatifleri neydi

### 2. Görüşmeye kadar (5-6 Aralık)
- [ ] **NFR'ler:** performans, güvenlik, kullanılabilirlik, güvenilirlik (NFR-01...)
- [ ] **Kısıtlar, varsayımlar, bağımlılıklar** (ör. "0 TL bütçe", "kullanıcıların üniversite e-postası var")
- [ ] **Dış arayüz gereksinimleri** (e-posta servisi, AI servisi)
- [ ] **Sistem mimarisi diyagramı** (ilk taslak)

### 3. Görüşmeye kadar (15-16 Aralık)
- [ ] **Modüller ve sorumlulukları** (auth, users, listings, exchange, messages, admin...)
- [ ] **UML class diagram** (Kişi 4'ün ER diyagramıyla uyumlu)
- [ ] **Sequence diagram'lar:** giriş (Kişi 2 ile), ilan oluşturma ve takas (Pınar ile)
- [ ] **API tanımları:** her endpoint için yöntem, adres, istek ve cevap örneği (aşağıdaki örneğe bak)
- [ ] **Güvenlik, hata yönetimi ve performans** tasarım notları

### API tanımı örneği (rapora bu formatta)

| Yöntem | Adres | Ne yapar? | Kim kullanabilir? |
|---|---|---|---|
| `POST` | `/auth/register` | Yeni kullanıcı kaydı | Herkes |
| `POST` | `/auth/verify-email` | E-posta doğrulama kodunu kontrol eder | Kayıt olan kullanıcı |
| `GET` | `/listings` | İlanları listeler (filtreli) | Giriş yapmış öğrenci |
| `POST` | `/listings` | Yeni ilan oluşturur | Giriş yapmış öğrenci |
| `POST` | `/exchange-offers` | Takas teklifi gönderir | Giriş yapmış öğrenci |
| `DELETE` | `/admin/listings/:id` | İlanı kaldırır | Admin |

---

## 4. Kiminle ne konuşacaksın?

| Kiminle? | Ne için? |
|---|---|
| **Pınar ve Kişi 2** | Ekranların hangi veriye ihtiyacı var, buna göre API tasarımı |
| **Kişi 4** | Class diagram ile ER diyagramının uyumu, AI servisinin API'si |

---

## 5. Dönem 2'de ne yapacaksın?

1. NestJS projesini kur, PostgreSQL'e bağla (TypeORM)
2. Kayıt, giriş, JWT, e-posta doğrulama
3. İlan API'leri (oluştur, listele, filtrele, sil) + fotoğraf yükleme
4. Takas teklifi ve mesajlaşma API'leri
5. Admin API'leri
6. AI servisine bağlantı
7. Postman ile API testleri, Jest ile birim testleri

---

## 6. Öğrenmen gerekenler (bu sırayla)

| # | Konu | Ne zaman? | Nereden? |
|---|---|---|---|
| 1 | Git temelleri | **Şimdi** | GitHub rehberi |
| 2 | REST API mantığı (GET, POST, PUT, DELETE, durum kodları) | **Şimdi** | MDN Web Docs → "HTTP" |
| 3 | Class ve sequence diagram (draw.io) | **Şimdi** | draw.io UML şablonları |
| 4 | NestJS temelleri (module, controller, service) | Tatil | docs.nestjs.com → "First steps" |
| 5 | TypeORM ile veritabanı bağlantısı | Tatil | docs.nestjs.com → "Database" |
| 6 | JWT ile kimlik doğrulama | Dönem 2 başı | docs.nestjs.com → "Authentication" |
| 7 | Postman ile API testi | Dönem 2 başı | Postman'ın kendi öğrenme merkezi |

---

## 7. Kurulum (tatilde, Dönem 2'den önce)

1. Node.js'in LTS sürümünü kur (nodejs.org)
2. NestJS CLI: `npm install -g @nestjs/cli`
3. PostgreSQL'i kur (Kişi 4 ile aynı sürüm olsun)
4. Postman'ı kur

---

## 8. Dikkat edilecekler

- **Veritabanı şifresi ve JWT anahtarı koda yazılmaz.** `.env` dosyasında durur ve `.env` GitHub'a yüklenmez (`.gitignore` engelliyor). Ekip için `.env.example` dosyası oluştur.
- **Şifreler hash'lenerek saklanır** (bcrypt). Düz metin asla.
- **Telefon uygulaması veritabanına doğrudan bağlanmaz**, her şey senin API'nden geçer.
- **Hata cevapları tutarlı olsun:** her hata aynı formatta dönsün, Flutter tarafı ona göre mesaj gösterir.
