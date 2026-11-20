# RECAMPUS GitHub Rehberi

> Bu rehber Git ve GitHub'ı **hiç kullanmamış** biri için yazıldı. Sırayla oku, her adımı bir kez kendin dene.

---

## İçindekiler

1. Git ve GitHub nedir?
2. Bilmen gereken 7 kelime
3. İlk kurulum (bir kez yapılır)
4. Repoyu bilgisayarına indirmek
5. Her gün yapacağın çalışma akışı
6. Pull Request açmak ve onaylamak
7. Kim hangi klasörde çalışır?
8. Branch ve commit isimleri
9. Sık karşılaşılan sorunlar
10. Altın kurallar
11. Kopya kâğıdı

---

## 1. Git ve GitHub nedir?

**Git**, bilgisayarındaki bir programdır. Projendeki her değişikliği kaydeder. İstersen geçmişteki herhangi bir hâle geri dönebilirsin. Oyunlardaki "kayıt noktaları" gibi düşün.

**GitHub** ise bir web sitesidir. Projenin internette duran **ortak kopyasını** tutar. Ekipteki herkes kendi bilgisayarında çalışır ve değişikliklerini GitHub'daki bu ortak kopyaya gönderir.

```
 Senin bilgisayarın         GitHub (internet)          Arkadaşının bilgisayarı
 ┌──────────────┐   push    ┌──────────────┐   pull    ┌──────────────┐
 │  recampus/   │ ────────▶ │  recampus    │ ────────▶ │  recampus/   │
 │              │ ◀──────── │  (ortak)     │ ◀──────── │              │
 └──────────────┘   pull    └──────────────┘   push    └──────────────┘
```

**Neden lazım?** 4 kişi aynı projede çalışıyor. Dosyaları WhatsApp'tan "son_hali_v3_gercek_son.zip" diye göndermek yerine herkes aynı yerden çalışır ve kimin neyi değiştirdiği her zaman görünür.

---

## 2. Bilmen gereken 7 kelime

| Kelime | Ne demek? | Benzetme |
|---|---|---|
| **Repository (repo)** | Projenin klasörü (GitHub'daki ortak kopya) | Ortak Google Drive klasörü |
| **Clone** | Repoyu ilk kez bilgisayarına indirmek | Drive klasörünü bilgisayara indirmek |
| **Branch** | Ana projeden ayrılmış kendi çalışma kopyan | Dosyanın "kopyasını al"ıp onun üzerinde çalışmak |
| **Commit** | Yaptığın değişiklikleri bir açıklamayla kaydetmek | Oyunda "kaydet" |
| **Push** | Kaydettiklerini GitHub'a göndermek | Dosyayı Drive'a yüklemek |
| **Pull** | GitHub'daki son değişiklikleri bilgisayarına almak | Drive'daki yeni dosyaları indirmek |
| **Pull Request (PR)** | "Benim branch'imdeki işi ana projeye ekleyin" isteği | Google Docs'taki "öneri modu" |

**`main`** = Projenin asıl, temiz hâli. Herkes onu temel alır. **Kimse `main`'e doğrudan yazmaz.**

---

## 3. İlk kurulum (bir kez yapılır)

### 3.1 GitHub hesabı
- github.com adresinden ücretsiz hesap aç (varsa atla).
- Kullanıcı adını Pınar'a gönder, seni repoya **collaborator** olarak ekleyecek.
- GitHub'dan gelen **davet e-postasını kabul et**. Kabul etmeden repoyu göremezsin.

### 3.2 Git'i kur
- **Mac:** Terminal'i aç ve `git --version` yaz. Git yoksa Mac sana kurmayı önerir, "Yükle"ye bas.
- **Windows:** git-scm.com adresinden indirip kur. Kurulumdaki ayarları varsayılan bırakabilirsin.

### 3.3 Git'e kendini tanıt
Terminale (Windows'ta "Git Bash") şunları yaz. Tırnak içini kendi bilgilerinle değiştir:

```bash
git config --global user.name "Adın Soyadın"
git config --global user.email "github@hesabindaki.mail"
```

Bunu bir kez yaparsın. Commit'lerinde bu isim görünür.

### 3.4 GitHub'a giriş (şifre yerine token)
GitHub artık terminalde normal şifreyi kabul etmiyor. İki kolay yol var:

- **En kolayı: GitHub Desktop.** desktop.github.com adresinden kur, GitHub hesabınla giriş yap. Komut yazmadan da her şeyi yapabilirsin.
- **Terminal kullanacaksan:** İlk `git push` yaptığında Mac ve Windows genelde bir giriş penceresi açar. Açmazsa GitHub'da *Settings → Developer settings → Personal access tokens* bölümünden bir token oluşturup şifre sorulan yere onu yapıştırırsın.

⚠️ **Token'ını hiçbir dosyaya yazma ve kimseyle paylaşma.** Şifre gibi düşün.

---

## 4. Repoyu bilgisayarına indirmek (bir kez)

GitHub'da repo sayfasına git, yeşil **Code** butonuna bas, HTTPS bağlantısını kopyala. Sonra:

```bash
cd Documents                      # Projeyi koymak istediğin klasöre git
git clone <kopyaladığın-bağlantı>  # Repoyu indir
cd recampus                       # Proje klasörüne gir
```

Artık bilgisayarında `recampus` klasörü var.

---

## 5. Her gün yapacağın çalışma akışı

Örnek: Ekran tasarımı notlarını ekleyeceksin.

### Adım 1: Güncel hâli al
```bash
git checkout main      # Ana projeye geç
git pull               # Başkalarının eklediği son değişiklikleri indir
```

### Adım 2: Kendi branch'ini aç
```bash
git checkout -b docs/ekran-tasarimlari
```
"Ekran tasarımları için kendime bir kopya açıyorum" demek. Artık yaptığın her şey bu kopyada, `main` etkilenmiyor.

### Adım 3: Çalış
Dosyalarını düzenle, yeni dosya ekle. Normal bilgisayar kullanır gibi.

### Adım 4: Ne değişti, bak
```bash
git status
```
Kırmızı dosyalar = değişti ama henüz kaydedilmedi.

### Adım 5: Kaydet (commit)
```bash
git add .
git commit -m "Giriş ve profil ekranlarının wireframe'leri eklendi"
```
- `git add .` → "Bu değişikliklerin hepsini kayda hazırla."
- `git commit -m "..."` → "Bu açıklamayla kaydet."

### Adım 6: GitHub'a gönder (push)
```bash
git push origin docs/ekran-tasarimlari
```

### Adım 7: Pull Request aç
Bir sonraki bölümde anlatılıyor.

---

## 6. Pull Request açmak ve onaylamak

### PR açmak (işi yapan kişi)
1. GitHub'da repo sayfasına git. Sarı bir kutu ve **"Compare & pull request"** butonu göreceksin, ona bas.
2. **Başlık:** Ne yaptığını kısaca yaz. Örnek: "Giriş ekranı wireframe'leri"
3. **Açıklama:** Ne değişti, neye dikkat edilmeli, 1-3 cümle.
4. Sağdaki **Reviewers** kısmından bir arkadaşını seç.
5. **Create pull request**'e bas.

### PR'ı kontrol etmek (reviewer)
1. PR sayfasında **Files changed** sekmesine bak.
2. Sorun yoksa **Review changes → Approve**.
3. Sorun varsa satırın yanındaki **+** ile yorum yaz, **Request changes** seç.

### Birleştirmek (merge)
Onay gelince PR sayfasında **Merge pull request → Confirm merge**. Sonra **Delete branch** diyerek işi biten branch'i sil.

Artık senin işin `main`'de. Diğerleri `git pull` yapınca görecek.

**Kural:** Kimse kendi PR'ını onaylamaz. En az bir kişi baktıktan sonra merge edilir.

---

## 7. Kim hangi klasörde çalışır?

Herkes **çoğunlukla kendi klasöründe** çalışır. Böylece birbirinizin dosyasını bozma ihtimali düşer.

| Klasör | Kim? | Ne zaman? |
|---|---|---|
| `mobile/` | Pınar + Kişi 2 (Flutter) | Dönem 2 |
| `backend/` | Kişi 3 (NestJS) | Dönem 2 |
| `ai/` | Kişi 4 (Python) | Dönem 2 |
| `docs/` | Herkes | **Şimdi (Dönem 1)** |

**Dönem 1'de herkes sadece `docs/` klasöründe çalışacak.** Bu, Git'i küçük ve güvenli işlerle öğrenmek için iyi bir fırsat.

`mobile/` klasöründe iki kişi çalışacağı için Dönem 2'de **aynı dosyayı aynı anda düzenlememeye** dikkat edin. Herkes kendi ekranlarının dosyalarında çalışsın, ortak dosyalara (tema, router) dokunmadan önce birbirinize haber verin.

---

## 8. Branch ve commit isimleri

### Branch isimleri
`tür/kısa-açıklama` şeklinde, küçük harf, Türkçe karakter kullanmadan, boşluk yerine tire:

| Tür | Ne için? | Örnek |
|---|---|---|
| `docs/` | Rapor, diyagram, belge | `docs/use-case-takas` |
| `feature/` | Yeni özellik (Dönem 2) | `feature/ilan-listesi-ekrani` |
| `fix/` | Hata düzeltme (Dönem 2) | `fix/giris-hatasi` |

### Commit mesajları
- Ne yaptığını **açıkça** yaz: ✅ `"Takas use case açıklaması eklendi"` ❌ `"güncelleme"`, `"asdf"`
- Bir commit = bir mantıklı iş. Her şeyi tek commit'e doldurma.

---

## 9. Sık karşılaşılan sorunlar

### "rejected... fetch first" hatası
GitHub'da senin bilgisayarında olmayan yeni değişiklikler var.
```bash
git pull
git push
```

### "Merge conflict" (çakışma)
İki kişi aynı dosyanın aynı satırını değiştirmiş. Dosyayı açtığında şöyle bir şey görürsün:
```
<<<<<<< HEAD
Senin yazdığın satır
=======
Arkadaşının yazdığı satır
>>>>>>> main
```
1. Hangisinin kalacağına karar ver (gerekirse arkadaşına sor).
2. `<<<<<<<`, `=======`, `>>>>>>>` satırlarını sil, doğru metni bırak.
3. Kaydet, sonra:
```bash
git add .
git commit -m "Çakışma çözüldü"
```
**Panik yapma.** VS Code bu çakışmaları renkli gösterir ve "Accept Current / Accept Incoming" butonları sunar.

### Yanlış branch'te çalıştım
Henüz commit yapmadıysan:
```bash
git stash                         # Değişiklikleri geçici olarak kenara koy
git checkout doğru-branch-adı     # Doğru branch'e geç
git stash pop                     # Değişiklikleri geri getir
```

### Ne yaptığımı bilmiyorum, her şey karıştı
Hiçbir şeyi silmeden önce gruba yaz. Git'te neredeyse her şey geri alınabilir, yeter ki rastgele komut deneme.

---

## 10. Altın kurallar

1. **`main`'e asla doğrudan push yapma.** Her iş kendi branch'inde.
2. **Çalışmaya başlamadan önce `git pull`.**
3. **Küçük ve sık commit.** Günün sonunda tek dev commit değil.
4. **Şifre, token, `.env` dosyası GitHub'a yüklenmez.** (`.gitignore` bunları zaten engelliyor.)
5. **Kendi PR'ını kendin onaylama.**
6. **Takıldığında 15 dakikadan fazla tek başına uğraşma, gruba sor.**

---

## 11. Kopya kâğıdı

```bash
# Güncel hâli al
git checkout main
git pull

# Yeni iş için branch aç
git checkout -b docs/is-adi

# Durum kontrol
git status

# Kaydet
git add .
git commit -m "Ne yaptığımın açıklaması"

# Gönder
git push origin docs/is-adi

# → GitHub'da Pull Request aç → onay → merge
```
