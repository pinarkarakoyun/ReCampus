# Kişi 2 – Kişisel Proje Rehberi

**Rol:** Flutter (giriş, profil, mesajlaşma ve bildirim ekranları)
**Klasörün:** `mobile/` (Dönem 2) · `docs/` (şimdi)

> Önce [GitHub Rehberi](github-rehberi.md)'ni oku. Bu rehber "ne yapacağım?" sorusunun cevabı.

---

## 1. Rolün tek cümlede

Uygulamada **kullanıcının kendisiyle ve diğer kullanıcılarla ilgili** ekranlardan sorumlusun: kayıt olma, giriş yapma, profil, mesajlaşma ve bildirimler. Dönem 1'de bunların gereksinimlerini, use case'lerini ve tasarımlarını, Dönem 2'de Flutter kodunu yazacaksın.

---

## 2. Senin alanındaki özellikler

| Özellik | Açıklama |
|---|---|
| Kayıt ve giriş | E-posta + şifre ile kayıt, giriş, çıkış |
| Üniversite e-posta doğrulama | Öğrenciye kod gönderilir, kod girilince hesap onaylanır |
| Profil sayfası | Kullanıcının ilanları, puanı, sürdürülebilirlik sayaçları |
| Puanlama | İşlem tamamlandıktan sonra karşılıklı puan ve yorum |
| Mesajlaşma | İlan üzerinden iki kullanıcı arasında mesajlaşma |
| Bildirimler | Yeni mesaj, takas teklifi, durum değişikliği bildirimleri |

**Gereksinim numaraların:** `FR-01` ile `FR-19` arası. Use case numaraların da aynı aralıkta (`UC-01`...).

---

## 3. Dönem 1 görevlerin (sadece doküman, kod yok)

### 1. Görüşmeye kadar (26-27 Kasım)
- [ ] GitHub hesabı aç, kullanıcı adını Pınar'a gönder, daveti kabul et
- [ ] GitHub rehberini oku, `docs/` klasöründe ilk küçük PR'ını aç (ör. bir yazım düzeltmesi)
- [ ] Kendi alanının **ham FR listesini** yaz (FR-01 – FR-19)
- [ ] **Paydaşlar ve kullanıcılar** bölümüne katkı: öğrenci, admin ve diğer paydaşlar (Bölüm 2.1)

### 2. Görüşmeye kadar (5-6 Aralık)
- [ ] FR'lerini son hâline getir: numaralı, öncelikli, kabul kriterli
- [ ] Kendi alanının **use case açıklamalarını** yaz
- [ ] **Genel use case diyagramı:** tüm aktörler ve ana işlevler (herkesin use case'lerini tek diyagramda birleştir)
- [ ] **Activity diagram:** "kayıt + e-posta doğrulama" ve "mesaj gönderme"
- [ ] Kendi ekranlarının **kaba wireframe'leri**

### 3. Görüşmeye kadar (15-16 Aralık)
- [ ] Kendi ekranlarının **Figma mockup'ları**
- [ ] **Navigasyon yapısı** (Pınar ile ortak)
- [ ] **UI/UX kararlarının açıklaması** (Bölüm 5): renkler, yazı tipi, neden alt menü kullanıldı vb.
- [ ] Giriş akışı için **sequence diagram** (Kişi 3 ile birlikte)

---

## 4. Kiminle ne konuşacaksın?

| Kiminle? | Ne için? |
|---|---|
| **Pınar** | Ortak tasarım dili, navigasyon, alt menü yapısı |
| **Kişi 3** | Giriş, JWT ve e-posta doğrulama akışı nasıl çalışacak |
| **Kişi 4** | `users`, `messages`, `reviews`, `notifications` tablolarının alanları |

---

## 5. Dönem 2'de ne yapacaksın?

1. Giriş ve kayıt ekranları (önce sahte veriyle)
2. E-posta doğrulama kodu ekranı
3. Giriş anahtarını (JWT) telefonda güvenli saklama (`flutter_secure_storage`)
4. Profil ekranı
5. Mesajlaşma ekranları (ilk sürüm sayfa yenilemeli, canlı değil)
6. Bildirim listesi

---

## 6. Öğrenmen gerekenler (bu sırayla)

| # | Konu | Ne zaman? | Nereden? |
|---|---|---|---|
| 1 | Git temelleri | **Şimdi** | GitHub rehberi |
| 2 | Use case ve activity diagram (draw.io) | **Şimdi** | draw.io UML şablonları |
| 3 | Figma temelleri | **Şimdi** | Figma'nın kendi başlangıç eğitimleri |
| 4 | Dart dilinin temelleri | Tatil | dart.dev → "Language tour" |
| 5 | Flutter temelleri (widget, layout, form) | Tatil | docs.flutter.dev → "Get started" |
| 6 | Form doğrulama ve API'ye istek atma | Dönem 2 başı | docs.flutter.dev → "Forms", "Networking" |
| 7 | State management | Dönem 2 başı | docs.flutter.dev → "State management" |

Flutter'a yeni başlıyorsan dert etme: Dönem 1'de kod yok. Tatilde günde 1 saat ayırırsan Dönem 2'ye hazır başlarsın.

---

## 7. Kurulum (tatilde, Dönem 2'den önce)

1. Flutter SDK'yı kur (docs.flutter.dev → Get started)
2. Android Studio'yu kur, bir Android emülatörü oluştur
3. Terminalde `flutter doctor` çalıştır, sorunları düzelt
4. VS Code'a Flutter eklentisini kur

---

## 8. Dikkat edilecekler

- **Şifreler asla düz metin saklanmaz.** Bu sunucunun (Kişi 3) işi, ama ekranda şifreyi loglama veya bir yere yazdırma.
- **Gereksiz kişisel bilgi gösterme.** Profilde telefon numarası gibi bilgiler görünmemeli.
- **Pınar ile aynı Flutter dosyasını aynı anda düzenleme.** Ortak dosyalara (tema, router) dokunmadan önce haber ver.
