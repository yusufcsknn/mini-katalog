# Mini Katalog Uygulaması

Flutter ile geliştirilmiş, FakeStore API'sini kullanan mini e-ticaret katalog uygulaması.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet |
|-----------|-------------|-------|
| ![Ana Sayfa](ss1.png) | ![Ürün Detayı](ss2.png) | ![Sepet](ss3.png) |

## Özellikler

- 🏠 **Ana Sayfa** — Banner + Arama çubuğu + Kategori filtreleri + GridView ürün listesi
- 📋 **Ürün Detayı** — Ürün görseli, açıklama, puan, özellikler
- 🛒 **Sepet** — Ürün ekle/çıkar, toplam tutar, sipariş onayı
- 🔍 **Arama & Filtreleme** — Gerçek zamanlı ürün arama ve kategoriye göre filtreleme
- 🌐 **API Entegrasyonu** — FakeStore API'den ürün verisi çekme (offline fallback mevcut)

## Kullanılan Teknolojiler

- **Flutter** 3.44.1
- **Dart** 3.12.1
- **material.dart** (varsayılan)
- **http** paketi (API istekleri)
- **cached_network_image** (görsel önbellekleme)

## Proje Klasör Yapısı

```
lib/
├── main.dart              # Uygulama giriş noktası
├── models/                # Veri modelleri
│   ├── product.dart       # Ürün modeli (fromJson/toJson)
│   └── cart.dart          # Sepet modeli
├── screens/               # Sayfa bileşenleri
│   ├── home_screen.dart   # Ana sayfa
│   ├── detail_screen.dart # Ürün detay sayfası
│   └── cart_screen.dart   # Sepet sayfası
├── widgets/               # Yeniden kullanılabilir widget'lar
│   └── product_card.dart  # Ürün kartı
└── data/                  # Veri servisleri
    └── api_service.dart   # API servis katmanı
```

## Çalıştırma Adımları

```bash
# Bağımlılıkları yükle
flutter pub get

# Chrome'da çalıştır (önerilen)
flutter run -d chrome

# Windows'ta çalıştır
flutter run -d windows

# Android emülatörde çalıştır
flutter run -d android
```

## Flutter Sürümü

```
Flutter 3.44.1 • channel stable
Dart 3.12.1
```

## Öğrenilen Konular

- Stateless & Stateful Widget kullanımı
- Navigator.push / pop ile sayfa geçişleri
- Route Arguments ile sayfalar arası veri taşıma
- ListView.builder ve GridView.builder
- JSON veri modeli (fromJson/toJson)
- HTTP ile API entegrasyonu
- setState() ile state güncelleme
- FakeStore API kullanımı