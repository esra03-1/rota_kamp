# Rota Kamp — Kamp ve Doğa Ekipmanları Mini Kataloğu

Rota Kamp, beş günlük temel Flutter eğitimi kapsamında geliştirilmiş çevrimdışı bir kamp ve doğa ekipmanları mini katalog uygulamasıdır. Uygulama; temel Flutter widget yapısını, named route navigasyonunu, Route Arguments kullanımını, yerel JSON modellemesini ve oturum içi basit sepet state yönetimini sade ve okunabilir bir yapıyla gösterir.

## Özellikler

- **Ana Sayfa**: Yerel kamp banner'ı, dört etkileşimli kategori (`Barınma`, `Uyku`, `Aydınlatma`, `Kamp Mutfağı`), öne çıkan ekipmanlar ve ortak sepet rozeti.
- **Ekipman Kataloğu (Ürün Listesi)**: `GridView.builder` ile duyarlı ızgara, Türkçe harf uyumlu (`I/ı`, `İ/i`) metin araması ve kategori filtresinin birlikte çalışması, sonuç sayacı ve filtre sıfırlama.
- **Ürün Detayı**: `RouteSettings.arguments` üzerinden taşınan ürün bilgisi, teknik özellikler tablosu, sabit alt fiyat/sepete ekle çubuğu ve geçersiz argüman koruması.
- **Deneme Sepeti**: `ListView.builder` ile satır listesi, 1–99 adet sınırları, satır ve genel toplamların kuruş bazlı tamsayı hesabı, onaylı sepet temizleme ve deneme alışverişi diyaloğu.

## Ortam ve Sürüm Bilgisi

- **Flutter SDK**: Henüz bu makinede doğrulanmadı (kurulum sonrası `flutter --version` çıktısı buraya eklenmelidir).
- **Dart SDK**: Henüz bu makinede doğrulanmadı (`pubspec.yaml` hedef aralığı: `>=3.2.0 <4.0.0`).
- **Doğrulanan Android cihaz / emülatör**: Henüz doğrulanmadı (ortamda Android Studio / Android SDK kurulu değil).
- **Kontrol edilen kurulu araç**: Visual Studio Code `1.149.0`, Git, GitHub CLI.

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

Teknik kontrolleri çalıştırmak için:

```bash
dart format lib test
flutter analyze
flutter test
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

- **Yerel JSON ve çevrimdışı çalışma**: Eğitim yönergesinde yer alan harici demo API adresleri yerine, dersin JSON simülasyonu ve `Image.asset` hedeflerine uygun olarak tüm ürün verileri `assets/data/urunler.json` dosyasından, tüm görseller ise `assets/images/` klasöründen çevrimdışı yüklenir.
- **Temsili veriler ve deneme sepeti**: Ürün isimleri, teknik özellikler ve fiyatlar eğitim amaçlı temsili değerlerdir. Gerçek ödeme, kullanıcı hesabı veya sunucu kaydı yoktur. Sepet yalnızca uygulama oturumu boyunca bellekte tutulur; uygulama tamamen kapatılıp yeniden açıldığında sıfırlanması beklenen davranıştır.

## Ekran Görüntüleri

Gerçek Android cihaz veya emülatör erişimi henüz kurulmadığı için ekran görüntüleri alınmamıştır. Uygulama çalıştırıldıktan sonra aşağıdaki 6 ekran görüntüsü `docs/screenshots/` klasörüne kaydedilip bu bölüme göreli bağlantılarla eklenmelidir:

1. `docs/screenshots/01_ana_sayfa.png`
2. `docs/screenshots/02_urun_listesi.png`
3. `docs/screenshots/03_arama_ve_filtre.png`
4. `docs/screenshots/04_urun_detay.png`
5. `docs/screenshots/05_dolu_sepet.png`
6. `docs/screenshots/06_bos_sepet.png`

Emülatör açıkken ekran görüntüsü almak için (örnek):

```bash
adb exec-out screencap -p > docs/screenshots/01_ana_sayfa.png
```

## Doğrulama Durumu

- **Doğrulandı**: Klasör yapısı, sıfır üçüncü taraf bağımlılık, 12 ürünlük JSON şeması, 14 asset dosyasının `pubspec.yaml` ile birebir eşleşmesi, sayısal sepet senaryosu verileri ve public GitHub deposu (`https://github.com/esra03-1/rota_kamp`).
- **Tamamlanmadı**: Flutter SDK ve Android SDK/Emülatör kurulumu mevcut ağ hızındaki kesintiler (~20–150 KB/s) nedeniyle tamamlanamadığından `flutter pub get` (`pubspec.lock`), `flutter analyze`, `flutter test`, `flutter build apk --debug`, Android cihaz/emülatör çalıştırması ve gerçek ekran görüntüleri henüz doğrulanmamıştır. Ayrıntılar için [docs/dogrulama.md](docs/dogrulama.md) dosyasına bakabilirsiniz.

## Geliştirici

Esra Gögebakan
