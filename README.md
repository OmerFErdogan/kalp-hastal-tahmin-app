# Kalp Hastaligi Tahmin Uygulamasi

Makine ogrenmesi tabanli kalp hastaligi risk tahmini yapan Flutter mobil uygulamasi.

## Ozellikler

- Hasta verilerini form ile toplama
- Backend API ile kalp hastaligi risk tahmini
- Yuzdelik olasilik gosterimi
- Kisisellestirilmis saglik onerileri
- API baglanti durumu kontrolu

## Ekran Goruntuleri

| Ana Ekran | Sonuc Ekrani |
|-----------|--------------|
| Form alanlari | Risk seviyesi ve oneriler |

## Gereksinimler

- Flutter SDK 3.7.2+
- Android Studio / VS Code
- Backend API sunucusu (Python FastAPI)

## Kurulum

### 1. Bagimliliklari yukle

```bash
flutter pub get
```

### 2. API adresini ayarla

`lib/core/constants/api_constants.dart` dosyasini ac:

```dart
class ApiConstants {
  static const String baseUrl = 'http://10.0.2.2:8000';  // Burayi degistir
}
```

| Platform | Adres |
|----------|-------|
| Android Emulator | `http://10.0.2.2:8000` |
| iOS Simulator | `http://localhost:8000` |
| Gercek Cihaz | `http://192.168.X.X:8000` |

### 3. Uygulamayi calistir

```bash
flutter run
```

## Proje Yapisi

```
lib/
├── core/
│   ├── constants/          # API sabitleri
│   └── errors/             # Hata siniflari
├── domain/
│   ├── entities/           # Is nesneleri
│   └── repositories/       # Repository arayuzleri
├── data/
│   ├── models/             # JSON modelleri
│   ├── datasources/        # API istemcisi
│   └── repositories/       # Repository implementasyonlari
└── presentation/
    ├── providers/          # State yonetimi (Provider)
    ├── screens/            # Ekranlar
    └── widgets/            # Yeniden kullanilabilir widgetlar
```

## API Endpointleri

| Method | Endpoint | Aciklama |
|--------|----------|----------|
| GET | `/health` | API saglik kontrolu |
| POST | `/predict` | Kalp hastaligi tahmini |
| POST | `/test` | Ornek veri ile test |

## Kullanilan Teknolojiler

- **Flutter** - Cross-platform UI framework
- **Provider** - State yonetimi
- **HTTP** - API istekleri
- **Clean Architecture** - Katmanli mimari

## Hizli Test

Backend calisiyorsa, uygulamayi actiginda AppBar'daki bulut ikonu yesil olmali.

```bash
# Backend saglik kontrolu
curl http://localhost:8000/health
```

## Detayli Dokumantasyon

Adim adim kurulum ve sorun giderme icin:
[KULLANIM_KILAVUZU.md](KULLANIM_KILAVUZU.md)


