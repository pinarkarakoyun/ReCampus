# RECAMPUS ♻️

**Üniversite öğrencileri için sürdürülebilir ikinci el alım, satım ve takas platformu.**

RECAMPUS, öğrencilerin üniversite e-postasıyla doğrulanmış bir kampüs topluluğu içinde ürünlerini satabildiği, takas edebildiği, ücretsiz verebildiği ve aradığı ürünü ilan edebildiği bir mobil uygulamadır.

Bu repo, Antalya Bilim Üniversitesi Bilgisayar Mühendisliği bitirme projesi (Graduation Project I ve II) kapsamında geliştirilmektedir.

---

## Proje durumu

| Dönem | Odak | Durum |
|---|---|---|
| **Dönem 1** (Graduation Project I) | Analiz, gereksinimler, tasarım, rapor. **Kod yok.** | 🟡 Devam ediyor |
| **Dönem 2** (Graduation Project II) | Uygulamanın geliştirilmesi, test, sunum | ⏳ Başlamadı |

**Dönem 1 rapor teslimi:** 20 Aralık 2026, 17:00

---

## Klasör yapısı

```
recampus/
├── mobile/      → Flutter mobil uygulama (Dönem 2)
├── backend/     → NestJS sunucu / REST API (Dönem 2)
├── ai/          → Python yapay zekâ servisi: benzer ilan önerisi (Dönem 2)
└── docs/        → Rapor, diyagramlar, toplantı notları, rehberler
    ├── hoca/          → Hocanın gönderdiği belgeler
    ├── rapor/         → Rapor taslağı
    ├── toplantilar/   → Meeting minutes şablonu ve doldurulmuş tutanaklar
    └── rehberler/     → GitHub rehberi ve kişisel görev rehberleri
```

---

## Teknolojiler

| Katman | Teknoloji |
|---|---|
| Mobil uygulama | Flutter (Dart), Android + iOS, demo Android'de |
| Sunucu | NestJS (Node.js + TypeScript), REST API |
| Veritabanı | PostgreSQL + TypeORM |
| Yapay zekâ | Python, FastAPI, scikit-learn (TF-IDF + cosine similarity) |
| Kimlik doğrulama | JWT + üniversite e-postası doğrulama kodu |
| Ekip araçları | GitHub, Jira, Figma, draw.io, Postman |

**Maliyet kuralı: 0 TL.** Ücretli hiçbir servis kullanılmaz.

---

## Ekip ve sorumluluklar

| Kişi | Alan | Rehber |
|---|---|---|
| Pınar (ekip lideri) | Flutter: ilan, takas, admin ekranları | [Rehber](docs/rehberler/pinar-flutter.md) |
| Kişi 2 | Flutter: giriş, profil, mesajlaşma, bildirim ekranları | [Rehber](docs/rehberler/kisi2-flutter.md) |
| Kişi 3 | NestJS sunucu ve API | [Rehber](docs/rehberler/kisi3-backend.md) |
| Kişi 4 | PostgreSQL veritabanı + yapay zekâ + test planı | [Rehber](docs/rehberler/kisi4-veritabani-ai.md) |

**Herkesin önce okuması gereken:** [GitHub Rehberi](docs/rehberler/github-rehberi.md)

---

## Önemli kurallar

1. `main` branch'ine **doğrudan yazılmaz**. Her iş kendi branch'inde yapılır ve Pull Request ile eklenir.
2. Her çalışmaya başlamadan önce `git pull` yapılır.
3. Gereksinimler numaralıdır (FR-01, NFR-01...). Use case, test ve diyagramlarda **aynı numaralar** kullanılır.
