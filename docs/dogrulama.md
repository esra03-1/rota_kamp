# Doğrulama Kaydı

Bu dosya, geliştirme sırasında gerçekten çalıştırılan ortam ve proje kontrolleri ile kurulu araç eksikliği nedeniyle çalıştırılamayan adımları şeffaf biçimde kaydeder.

## 1. Ortam Kontrolü ve Kurulum Denemesi

| Araç | Durum | Gözlemlenen çıktı / konum |
|---|---|---|
| Flutter SDK | Kurulu değil (indirme ağ kesintisiyle yarıda kaldı) | Resmî `flutter/flutter` (`stable`, `--depth 1`) klonlaması ~18–45 KiB/s hızla ilerlerken 13 dk 50 sn sonra %81'de (`25.95 MiB`) `curl 18` bağlantı kopmasıyla kesildi. |
| Dart SDK | Kurulu değil | Flutter SDK ile birlikte gelecektir. |
| Android Studio / Android SDK | Kurulu değil (indirme ağ kesintisiyle yarıda kaldı) | `C:\Program Files\Android\openjdk\jdk-21.0.8` kurulu; resmî `commandlinetools-win-11076708_latest.zip` (146,4 MB) indirmesi 15 dk 25 sn sonra %44'te (`64.97 MB`) `curl 56: Connection was reset` ile kesildi. |
| Visual Studio Code | Kurulu | `1.149.0` (`C:\Users\esrag\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd`) |
| Git | Kurulu | `C:\Program Files\Git\cmd\git.exe` |
| GitHub CLI (`gh`) | Kurulu ve oturum açık | `esra03-1` hesabı (`repo` yetkisi aktif) |
| Disk Alanı | Yeterli | `C:` sürücüsünde ~514 GB boş alan |
| Python | Kurulu | `Python 3.13` + `Pillow 12.0.0` (doğrulama ve tente illüstrasyonu için kullanıldı) |

## 2. Başarıyla Doğrulanan Kontroller (Statik ve Varlık Kontrolleri)

- **JSON veri doğrulaması (`assets/data/urunler.json`)**: Geçerli UTF-8 JSON; 12 ürün, 4 kategoride 3'er ürün (`Barınma`, `Uyku`, `Aydınlatma`, `Kamp Mutfağı`), benzersiz pozitif kimlikler, negatif olmayan kuruş fiyatları, 3–4 teknik özellik.
- **Sayısal sepet senaryosu (veri tutarlılığı)**:
  - 2 × `Rota Duo Çadır` (`349900`) + 1 × `Patika Kafa Feneri` (`59900`) = `759700` (`7.597,00 TL`, adet `3`)
  - 1 × `Rota Duo Çadır` + 1 × `Patika Kafa Feneri` = `409800` (`4.098,00 TL`, adet `2`)
  - 1 × `Rota Duo Çadır` = `349900` (`3.499,00 TL`, adet `1`)
- **Asset ve `pubspec.yaml` eşleşmesi**: 1 JSON + 13 JPEG dosyası (toplam 14 asset) diskte mevcut, boş değil, büyük/küçük harf eşleşmesi tam ve tüm görseller Pillow ile hatasız okunabiliyor.
- **Bağımlılık ve analiz kuralı kontrolü**: `pubspec.yaml` içinde yalnızca Flutter SDK (`flutter`) ve SDK test paketi (`flutter_test`) var. `cupertino_icons`, `flutter_lints` veya başka hiçbir üçüncü taraf paket yok. 19 Dart dosyasının tamamında yalnızca `dart:`, `package:flutter/`, `package:flutter_test/` ve `package:rota_kamp/` importları kullanıldı.

## 3. Ortam Eksikliği Nedeniyle Çalıştırılamayan Komutlar

Aşağıdaki komutlar bu bilgisayarda Flutter SDK ve Android SDK/Emülatör kurulu olmadığı için **çalıştırılamamıştır**:

- `flutter --version` ve `dart --version`
- `flutter doctor -v`
- `dart format lib test`
- `flutter pub get` (bu nedenle `pubspec.lock` dosyası henüz oluşturulmadı)
- `flutter analyze`
- `flutter test` (`test/urun_ve_yardimcilar_test.dart`, `test/sepet_yoneticisi_test.dart`, `test/uygulama_akisi_test.dart`)
- `flutter build apk --debug`
- `flutter devices` ve `flutter run -d <android_cihaz_kimligi>`
- Gerçek Android emülatör/cihaz üzerinden 6 ekran görüntüsünün alınması (`docs/screenshots/01_ana_sayfa.png` … `06_bos_sepet.png`)

## 4. Kurulum Sonrası Doğrulama Adımları

Flutter SDK ve Android Studio (Android SDK + Emulator) kurulduktan sonra proje klasöründe sırasıyla şu komutlar çalıştırılmalıdır:

```powershell
cd rota_kamp
flutter --version
dart --version
flutter doctor -v
dart format lib test
flutter pub get
flutter analyze
flutter test
flutter build apk --debug
flutter devices
flutter run -d <gercek_android_cihaz_kimligi>
```

> Not: iOS derlemesi ve iOS testi yapılmamıştır; proje Android öncelikli geliştirilmiştir.
