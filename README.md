# Rota Kamp — Kamp ve Doğa Ekipmanları Mini Kataloğu

Rota Kamp, beş günlük temel Flutter eğitimi kapsamında geliştirilmiş çevrimdışı bir kamp ve doğa ekipmanları mini katalog uygulamasıdır. Uygulama; temel Flutter widget yapısını, named route navigasyonunu, Route Arguments kullanımını, yerel JSON modellemesini ve oturum içi basit sepet state yönetimini sade ve okunabilir bir yapıyla gösterir.

## Özellikler

- **Ana Sayfa**: Yerel kamp banner'ı, dört etkileşimli kategori (`Barınma`, `Uyku`, `Aydınlatma`, `Kamp Mutfağı`), öne çıkan ekipmanlar ve ortak sepet rozeti.
- **Ekipman Kataloğu (Ürün Listesi)**: `GridView.builder` ile duyarlı ızgara, Türkçe harf uyumlu (`I/ı`, `İ/i`) metin araması ve kategori filtresinin birlikte çalışması, sonuç sayacı ve filtre sıfırlama.
- **Ürün Detayı**: `RouteSettings.arguments` üzerinden taşınan ürün bilgisi, teknik özellikler tablosu, sabit alt fiyat/sepete ekle çubuğu ve geçersiz argüman koruması.
- **Deneme Sepeti**: `ListView.builder` ile satır listesi, 1–99 adet sınırları, satır ve genel toplamların kuruş bazlı tamsayı hesabı, onaylı sepet temizleme ve deneme alışverişi diyaloğu.

## Ortam ve Sürüm Bilgisi

- **Flutter SDK**: `3.50.2` (channel `stable`, revision `7ba05ddf9b`)
- **Dart SDK**: `3.14.2` (stable, `windows_x64`)
- **Doğrulanan Android cihaz / emülatör**: `sdk gphone64 x86 64` (`emulator-5554`, Pixel 6, Android 14 / API 34, `1080×2400`)
- **Kontrol edilen araçlar**: Visual Studio Code `1.149.0`, Android Studio `2026.2.3.6` (`C:\Program Files\Android\Android Studio`), OpenJDK `21.0.8`, Android SDK (`C:\Users\esrag\AppData\Local\Android\Sdk` — `platform-tools`, `android-35`, `android-36`, `emulator`), Git, GitHub CLI.

## Gereken Araçlar

- Flutter SDK ve Dart SDK
- Visual Studio Code
- Android Studio (Android SDK ve Emulator için)
- Android Emulator veya fiziksel Android cihaz

> Uygulama üçüncü taraf hiçbir Dart/Flutter paketi kullanmaz; yalnızca Flutter SDK (`material.dart`, `services.dart`, `foundation.dart`) ve testler için SDK içi `flutter_test` kullanılır.

## Kurulum ve Çalıştırma

```bash
git clone https://github.com/esra03-1/rota_kamp.git
cd rota_kamp
flutter pub get
flutter devices
flutter run
```

Mevcut Windows emülatörünü açmak için Android Studio Welcome ekranında
**More Actions → Virtual Device Manager → rota_kamp_api34 → ▶** yolunu kullanın.
Telefon penceresinin başlığı `Android Emulator - rota_kamp_api34:5554` olur.
Cihaz listede görünüyor fakat telefon penceresi yoksa ikinci bir emülatör
başlatmayın; mevcut cihazı durdurup Device Manager üzerinden tekrar açın.
Bu projede pencere ekran içine sığacak şekilde %30 ölçekle doğrulandı.

Teknik kontrolleri çalıştırmak için:

```bash
dart format lib test
flutter analyze
flutter test
flutter build apk --debug
```

## Klasör Yapısı

```text
rota_kamp/
  lib/
    main.dart                     # Uygulama giriş noktası
    uygulama.dart                 # MaterialApp, named routes ve ortak SepetYoneticisi sahibi
    models/                       # Urun (fromJson/toJson) ve SepetOgesi modelleri
    data/                         # UrunVeriKaynagi (rootBundle ile yerel JSON okuma ve doğrulama)
    controllers/                  # SepetYoneticisi (ChangeNotifier tabanlı ortak sepet state'i)
    screens/                      # AnaSayfa, UrunListesiSayfasi, UrunDetaySayfasi, SepetSayfasi
    widgets/                      # UrunKarti, SepetIkonu, BosDurum
    theme/                        # UygulamaTemasi (doğa temalı Material 3 paleti)
    utils/                        # kurusBicimlendir ve turkceAramaNormalize yardımcıları
  assets/
    data/urunler.json             # 12 temsili kamp ekipmanı verisi
    images/                       # Banner ve 12 ürünün yerel JPEG görselleri
  test/                           # Model, yardımcı, sepet ve widget/route testleri
  docs/                           # Doğrulama kaydı, demo akışı, görsel kaynakları ve ekran görüntüleri
  android/                        # Android uygulama yapılandırması
```

## Veri ve Kapsam Kararları

- **Yerel JSON ve çevrimdışı çalışma**: Eğitim yönergesinde yer alan harici demo API adresleri yerine, dersin JSON simülasyonu ve `Image.asset` hedeflerine uygun olarak tüm ürün verileri `assets/data/urunler.json` dosyasından, tüm görseller ise `assets/images/` klasöründen çevrimdışı yüklenir. Uçuş modunda (internet olmadan) çalıştığı emülatörde doğrulanmıştır.
- **Temsili veriler ve deneme sepeti**: Ürün isimleri, teknik özellikler ve fiyatlar eğitim amaçlı temsili değerlerdir. Gerçek ödeme, kullanıcı hesabı veya sunucu kaydı yoktur. Sepet yalnızca uygulama oturumu boyunca bellekte tutulur; uygulama tamamen kapatılıp yeniden açıldığında sıfırlanması beklenen davranıştır.

## Ekran Görüntüleri

Tüm ekran görüntüleri Android 14 (API 34) emülatöründe (`emulator-5554`) çalışan gerçek uygulamadan alınmıştır.

| Ana Sayfa | Ürün Listesi | Arama ve Filtre |
|---|---|---|
| ![Ana Sayfa](docs/screenshots/01_ana_sayfa.png) | ![Ürün Listesi](docs/screenshots/02_urun_listesi.png) | ![Arama ve Filtre](docs/screenshots/03_arama_ve_filtre.png) |

| Ürün Detayı | Dolu Sepet (3 ürün — 7.597,00 TL) | Boş Sepet |
|---|---|---|
| ![Ürün Detayı](docs/screenshots/04_urun_detay.png) | ![Dolu Sepet](docs/screenshots/05_dolu_sepet.png) | ![Boş Sepet](docs/screenshots/06_bos_sepet.png) |

## Doğrulanan Kontroller

- `flutter pub get`: Başarılı (yalnızca Flutter SDK ve `flutter_test` geçişli bağımlılıkları; gerçek `pubspec.lock` üretildi).
- `dart format lib test`: 19 dosya biçimlendirildi.
- `flutter analyze`: **No issues found!**
- `flutter test`: **10/10 test geçti** (`Urun.fromJson/toJson`, hata yakalama, kuruş biçimlendirme, Türkçe arama normalizasyonu, sepet 1–99 sınırları ve sayısal senaryo, 100 adet rozetinin güncellenmesi, Route Arguments + geçersiz argüman koruması, birleşik arama/kategori).
- `flutter build apk --debug`: `build\app\outputs\flutter-apk\app-debug.apk` başarıyla derlendi.
- **Android 14 (`emulator-5554`) canlı doğrulama**: Ana sayfa, 4 kategori, 12 ürün, `GridView.builder`, birleşik arama + Türkçe `İ/i` eşleşmesi, Route Arguments detay ekranı, 2 × Rota Duo Çadır + 1 × Patika Kafa Feneri (`7.597,00 TL` → `4.098,00 TL` → `3.499,00 TL`), deneme alışverişi onayı ve boş sepet, klavye açık görünüm, 1.35× büyük yazı ölçeği ve uçuş modunda çevrimdışı açılış doğrulandı.

Ayrıntılı doğrulama kayıtları için [docs/dogrulama.md](docs/dogrulama.md) ve [docs/gereksinim_karsilama.md](docs/gereksinim_karsilama.md) dosyalarına bakabilirsiniz.

## Geliştirici

Esra Gögebakan
