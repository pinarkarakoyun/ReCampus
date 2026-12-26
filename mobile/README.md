# mobile/ — Flutter mobil uygulama

RECAMPUS'ın Flutter ile yazılan mobil uygulaması. Navigasyon, ana sayfa, ilan detayı, ilan formu ve arama çalışıyor; diğer ekranların içi henüz boş.

- **Sorumlular:** Pınar (ilan, arama, takas, admin ekranları) ve Şevval (giriş, profil, mesajlaşma, bildirim ekranları)
- **Rehberler:** [Pınar](../docs/rehberler/pinar-flutter.md) · [Şevval](../docs/rehberler/sevval-flutter.md)

## Çalıştırma

```bash
cd mobile
flutter pub get
flutter run
```

Göndermeden önce `flutter analyze` ve `flutter test` hatasız geçmeli.

## Klasörler

| Klasör | İçerik | Sahibi |
|---|---|---|
| `lib/core/` | Tema, router, oturum, ortak widget'lar | Ortak: değiştirmeden önce haber ver |
| `lib/features/home`, `listings`, `search`, `exchange`, `admin` | İlan, arama, takas, yönetici ekranları | Pınar |
| `lib/features/auth`, `profile`, `messages`, `notifications` | Giriş, profil, mesaj, bildirim ekranları | Şevval |

## Yeni ekran yazarken

1. Kendi ekranının dosyasını aç (ör. `lib/features/home/home_screen.dart`) ve `PlaceholderScreen` yerine gerçek içeriği yaz.
2. Başka ekrana geçerken adresi `AppRoutes`'tan al: `context.push(AppRoutes.listing(id))`.
3. Ekran metinleri İngilizce olmalı (NFR-16).

Giriş şu an sahte: butona basmak yeterli. Gerçek giriş API ile bağlanacak.

İlanlar da sahte veriden (`FakeListingRepository`) geliyor. API hazır olunca `ListingRepository` arayüzünü uygulayan yeni bir sınıf yazılıp `lib/app.dart` içinde değiştirilecek.
