# Kalp Hastaligi Tahmin Uygulamasi - Kullanim Kilavuzu

Bu dokuman, backend gelistiricilerin Flutter mobil uygulamasini calistirmasi icin adim adim rehber niteligindedir.

---

## Gereksinimler

Baslamadan once asagidakilerin bilgisayarinizda kurulu olmasi gerekir:

### 1. Flutter SDK
- İndirme: https://docs.flutter.dev/get-started/install
- Windows icin: https://docs.flutter.dev/get-started/install/windows

### 2. Android Studio (Android icin)
- İndirme: https://developer.android.com/studio
- Kurulum sirasinda "Android Virtual Device" (AVD) secenegini isaretleyin

### 3. Git
- İndirme: https://git-scm.com/downloads

---

## Kurulum Adimlari

### Adim 1: Flutter Kurulumunu Dogrula

Terminal/Komut Satirini acin ve asagidaki komutu calistirin:

```bash
flutter doctor
```

Cikti soyle olmali (onemli kisimlar):
```
[✓] Flutter (Channel stable, ...)
[✓] Android toolchain
[✓] Android Studio
```

Eger hata varsa, `flutter doctor` size ne yapmaniz gerektigini soyleyecektir.

---

### Adim 2: Projeyi Acin

Proje klasorune gidin:

```bash
cd kalp_hastaligi_tahmin
```

---

### Adim 3: Bagimliliklari Yukleyin

```bash
flutter pub get
```

Bu komut, projenin ihtiyac duydugu tum paketleri indirir.

---

### Adim 4: API Adresini Ayarlayin (ONEMLI!)

`lib/core/constants/api_constants.dart` dosyasini acin:

```dart
class ApiConstants {
  static const String baseUrl = 'http://10.0.2.2:8000';  // <-- BURAYI DEGISTIRIN
  ...
}
```

#### Hangi Adresi Kullanmaliyim?

| Durum | Kullanilacak Adres |
|-------|-------------------|
| Android Emulator + Localhost Backend | `http://10.0.2.2:8000` |
| iOS Simulator + Localhost Backend | `http://localhost:8000` |
| Gercek Telefon (ayni WiFi aginda) | `http://192.168.X.X:8000` |
| Uzak Sunucu | `http://SUNUCU_IP:8000` |

#### Bilgisayarimin IP Adresini Nasil Bulurum?

**Windows:**
```bash
ipconfig
```
"IPv4 Address" satirindaki degeri kullanin (ornek: 192.168.1.100)

**Mac/Linux:**
```bash
ifconfig | grep "inet "
```

---

### Adim 5: Uygulamayi Calistirin

#### Secenek A: Android Emulator ile

1. Android Studio'yu acin
2. "Virtual Device Manager" (AVD Manager) acin
3. Bir emulator olusturun veya mevcut olanı baslatin
4. Terminal'de calistirin:

```bash
flutter run
```

#### Secenek B: Gercek Android Telefon ile

1. Telefonunuzda "Gelistirici Secenekleri"ni aktif edin:
   - Ayarlar > Telefon Hakkinda > "Yapi Numarasi"na 7 kez tiklayin
2. "USB Hata Ayiklama"yi acin:
   - Ayarlar > Gelistirici Secenekleri > USB Hata Ayiklama
3. Telefonu USB ile bilgisayara baglayin
4. Terminal'de calistirin:

```bash
flutter run
```

#### Secenek C: Web Tarayicida (Test icin)

```bash
flutter run -d chrome
```

---

## Uygulama Nasil Calisir?

### Ana Ekran
- Hasta bilgilerini girmek icin form
- AppBar'da API baglanti durumu ikonu:
  - Yesil: API baglantisi basarili
  - Kirmizi: API baglantisi yok
  - Turuncu: Kontrol ediliyor

### Form Alanlari
| Alan | Aciklama |
|------|----------|
| Yas | 20-100 arasi |
| Cinsiyet | Kadin/Erkek |
| Gogus Agrisi Tipi | 4 secenek |
| Dinlenme Kan Basinci | 80-200 mmHg |
| Kolesterol | 100-400 mg/dl |
| Aclik Kan Sekeri | >120 mg/dl mi? |
| Dinlenme EKG | 3 secenek |
| Maks Kalp Atisi | 60-220 bpm |
| Egzersizde Gogus Agrisi | Var/Yok |
| ST Depresyon | 0-6 arasi |
| ST Segment Egimi | 3 secenek |
| Damar Sayisi (opsiyonel) | 0-4 |
| Thalassemia (opsiyonel) | 4 secenek |

### Sonuc Ekrani
- Risk seviyesi (Dusuk/Yuksek)
- Hastalik olasiligi yuzdesi
- Saglik onerileri listesi

---

## Sik Karsilasilan Sorunlar

### Sorun 1: "API baglantisi kurulamadi" hatasi

**Cozum:**
1. Backend sunucunuzun calistigini kontrol edin
2. `http://SUNUCU_IP:8000/health` adresini tarayicida test edin
3. API adresini dogru ayarladiginizdan emin olun
4. Firewall ayarlarini kontrol edin (8000 portu acik olmali)

### Sorun 2: Emulator'de baglanti yok

**Cozum:**
- Android Emulator icin `10.0.2.2` adresini kullanin (localhost degil!)
- Bu ozel IP, emulator'un host makineye baglanmasini saglar

### Sorun 3: Gercek telefonda baglanti yok

**Cozum:**
1. Telefon ve bilgisayar ayni WiFi aginda olmali
2. Bilgisayarin yerel IP adresini kullanin (192.168.X.X)
3. Backend'in 0.0.0.0 adresinde dinlediginden emin olun:
   ```bash
   uvicorn main:app --host 0.0.0.0 --port 8000
   ```

### Sorun 4: "flutter: command not found" hatasi

**Cozum:**
Flutter SDK'yi PATH'e ekleyin:
- Windows: Sistem Ortam Degiskenleri > Path > Flutter/bin klasorunu ekle
- Mac/Linux: `~/.bashrc` veya `~/.zshrc` dosyasina ekleyin:
  ```bash
  export PATH="$PATH:/FLUTTER_YOLU/flutter/bin"
  ```

### Sorun 5: Gradle build hatasi

**Cozum:**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

---

## Proje Yapisi

```
lib/
├── core/
│   └── constants/
│       └── api_constants.dart    <-- API ADRESINI BURADAN DEGISTIRIN
├── domain/                        # İs mantigi katmani
├── data/                          # Veri katmani (API istekleri)
└── presentation/                  # Arayuz katmani
    ├── screens/                   # Ekranlar
    ├── widgets/                   # Yeniden kullanilabilir bilesenler
    └── providers/                 # State yonetimi
```

---

## Faydali Komutlar

```bash
# Bagimliliklari yukle
flutter pub get

# Uygulamayi calistir
flutter run

# Bagli cihazlari listele
flutter devices

# Temizle ve yeniden derle
flutter clean && flutter pub get && flutter run

# Release APK olustur
flutter build apk --release

# Debug modunda belirli cihazda calistir
flutter run -d CIHAZ_ID
```

---

## Backend API Test

Uygulamayi calistirmadan once backend'in calistigini dogrulayin:

```bash
# Saglik kontrolu
curl http://localhost:8000/health

# Test tahmini
curl -X POST http://localhost:8000/test
```

Beklenen cevap:
```json
{
  "status": "healthy",
  "model_loaded": true
}
```

---

## İletisim

Sorun yasarsaniz:
1. Backend sunucusunun calistigini kontrol edin
2. API adresinin dogru oldugunu kontrol edin
3. `flutter doctor` komutunu calistirip sonucu paylasın

---

## Hizli Baslangiç Kontrol Listesi

- [ ] Flutter kuruldu (`flutter doctor` basarili)
- [ ] Android Studio / Emulator kuruldu
- [ ] `flutter pub get` calistirildi
- [ ] API adresi `api_constants.dart` dosyasinda ayarlandi
- [ ] Backend sunucusu calisiyor (`/health` endpoint'i cevap veriyor)
- [ ] `flutter run` ile uygulama baslatildi
