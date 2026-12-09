# Doğrulama Kaydı

Bu dosya, `rota_kamp` projesi üzerinde gerçek ortamda çalıştırılan araç, analiz, test, derleme ve Android emülatör kontrollerinin sonuçlarını kaydeder.

## 9 Aralık 2026 — Devralma Denetimi

- Yerel repo ve uzak `main` başlangıçta aynı `c9a814f` commit'indeydi; çalışma ağacı temizdi. GitHub CLI depoyu `PUBLIC` olarak doğruladı.
- Yönergenin beş sayfası metin ve görüntü olarak incelendi. Sayfa 2–3 JSON simülasyonu ve yerel asset yönetimini içeriyor; sayfa 3–4 demo API kaynaklarını açıklıyor. Yerel JSON + `Image.asset` çözümünü yasaklayan açık bir madde yok; bu kapsam korundu.
- İlk durumda ADB cihazı açılmıştı fakat emülatörün Windows pencere tanıtıcısı yoktu. Mevcut AVD, `adb emu kill` ile kontrollü kapatılıp Android Studio'nun **More Actions → Virtual Device Manager** ekranından açıldı. Veri silinmedi ve yeni AVD oluşturulmadı.
- Yeni pencere monitör dışında kaldığından, emülatör kapatılarak `emulator-user.ini` içindeki yalnızca pencere konumu `(120, 60)` ve ölçeği `0.300000` yapıldı. Device Manager'dan yeniden açılan gerçek telefon penceresinde Rota Kamp ana sayfası görsel olarak incelendi; kullanıcı da pencereyi gördüğünü doğruladı. `-gpu host` parametresi zorlanmadı.
- Flutter `3.50.2`, Dart `3.14.2` yeniden komutla doğrulandı. Gradle `9.5.0`, AGP `9.3.1`, Kotlin `2.4.20` değerleri kurulu Flutter SDK'nin `gradle_utils.dart` şablon varsayılanlarıyla eşleşiyor; Android derleme yapılandırması değiştirilmedi.
- Sepet rozeti toplamı `99+` olarak kesmek yerine tam adet gösterecek şekilde düzeltildi. 99 çadır + 1 fener için `100`, azaltma sonrası `99` gösterimini sınayan widget testi eklendi.
- Ana sayfa kategorileri dar ekranda veya 1.3 ve üzeri yazı ölçeğinde tek sütuna geçer; kategori adlarının dar sütunlarda bölünmesi giderildi.
- Son kod üzerinde `flutter pub get`, `dart format lib test` (19 dosya, değişiklik yok), `flutter analyze` (sorun yok), `flutter test` (10/10) ve `flutter build apk --debug` başarılı. APK mevcut `emulator-5554` cihazına `adb install -r` ile yüklendi.
- ADB ile canlı akış: Barınma kategorisi 3 ürün; `iki` araması 1 doğru ürün; detay, iki kez ekleme ve ekranlar arasında 2/3 rozetleri; 2 çadır + 1 fener için `7.597,00 TL`, azaltınca `4.098,00 TL`, fener kaldırılınca `3.499,00 TL`; deneme alışverişi onayı, boş sepet ve kataloğa dönüş doğrulandı.
- Son APK'de uçuş modu açıkken soğuk açılış; `wm size 840x1600` ve `font_scale 1.35` ile ana sayfa, kategori, arama/klavye, detay ve sepete ekleme kontrol edildi. Ekran görüntüleri görsel olarak incelendi; kategori adları tek sütunda okunaklı. Logcat'te `RenderFlex overflowed`, `EXCEPTION CAUGHT`, `Unable to load asset` bulunmadı. Test sonunda ekran `1080×2400`, yazı ölçeği `1.0`, uçuş modu kapalı durumuna döndü.
- Uçuş modunda tam 12 ürün kataloğu ayrıca baştan sona kaydırıldı; Flutter kayıtlarında asset veya yerleşim hatası oluşmadı. Android cihaz modeli `sdk_gphone64_x86_64`, Android `14`, API `34` olarak ADB ile yeniden doğrulandı.
- Teslimdeki altı PNG, gerçek `adb exec-out screencap -p` çıktılarıyla yenilendi; dosyalar açılarak incelendi. Masaüstü pencere görünürlüğü bu cihaz görüntülerinden ayrı doğrulandı.
- Soğuk açılışta ADB UI ağacının hazır olmasını beklemek gerektiği görüldü; geçici kontrol betiğinde önceki ağaç dosyasına güvenmek yerine başarılı güncel döküm beklendi. Bu durum uygulama testi başarısı olarak sayılmadı.

Aşağıdaki bölümler ilk doğrulama kayıtlarını ve gereksinimlerin karşılıklarını içerir; bu başlık devralma sırasında yeniden yapılan kontrolleri ayırır.

## 1. Doğrulanan Geliştirme Ortamı

| Araç | Durum | Gerçek sürüm / konum |
|---|---|---|
| Flutter SDK | Kurulu ve doğrulandı | `Flutter 3.50.2` (channel `stable`, revision `7ba05ddf9b`, `C:\dev\flutter`) |
| Dart SDK | Kurulu ve doğrulandı | `Dart 3.14.2` (stable, Flutter ile gelen yerleşik SDK) |
| Java JDK | Kurulu ve doğrulandı | OpenJDK `21.0.8` (`C:\Program Files\Android\openjdk\jdk-21.0.8`) |
| Android Studio IDE | Kurulu ve doğrulandı | Android Studio `2026.2.3.6` (`AI-262.10968.63.2623.17128235`, `C:\Program Files\Android\Android Studio`, mevcut SDK yolu `C:\Users\esrag\AppData\Local\Android\Sdk`) |
| Android SDK & Emulator | Kurulu ve doğrulandı | `C:\Users\esrag\AppData\Local\Android\Sdk` (`platform-tools`, `android-35`, `android-36`, `build-tools 35.0.0 & 36.0.0`, `emulator 37.3.10.0`, `system-images;android-34;google_apis;x86_64`) |
| Android Sanal Cihaz | Çalışıyor ve doğrulandı | `rota_kamp_api34` — `sdk gphone64 x86 64` (`emulator-5554`, Pixel 6, Android 14 / API 34, `1080×2400`) |
| Visual Studio Code | Kurulu | `1.149.0` (`C:\Users\esrag\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd`) |
| Git / GitHub CLI | Kurulu ve oturum açık | `git` ve `gh` (`esra03-1` hesabı) |

> Not: Android Studio Setup Wizard mevcut `C:\Users\esrag\AppData\Local\Android\Sdk` yolu korunarak tamamlanmış ve `flutter config --android-studio-dir="C:\Program Files\Android\Android Studio"` ile Flutter yapılandırmasına bağlanmıştır. iOS derlemesi ve iOS testi yapılmamıştır.

## 2. Otomatik Analiz, Test ve Derleme Kontrolleri

| Komut | Sonuç | Özet çıktı |
|---|---|---|
| `flutter pub get` | **Geçti** | 25 SDK/test geçişli bağımlılık çözümlendi, `pubspec.lock` üretildi. Üçüncü taraf paket yok. |
| `dart format lib test` | **Geçti** | 19 Dart dosyası standart biçime getirildi. |
| `flutter analyze` | **Geçti** | `No issues found! (ran in 8.4s)` |
| `flutter test` | **Geçti** | `00:03 +9: All tests passed!` (`sepet_yoneticisi_test.dart`, `urun_ve_yardimcilar_test.dart`, `uygulama_akisi_test.dart`). |
| `flutter build apk --debug` | **Geçti** | `√ Built build\app\outputs\flutter-apk\app-debug.apk` |
| `flutter devices` | **Geçti** | `sdk gphone64 x86 64 (mobile) • emulator-5554 • android-x64 • Android 14 (API 34) (emulator)` |

### İlk Testte Yakalanıp Düzeltilen Sorunlar
- İlk `flutter test` çalıştırmasında `UrunKarti` alt bölümünde `6.0 px` `RenderFlex` taşması tespit edildi; `ana_sayfa.dart` ve `urun_listesi_sayfasi.dart` içindeki kart yüksekliği formülü `(kartGenisligi / 1.15) + (156 * yaziOlcegi)` olarak güncellenerek giderildi.
- `flutter analyze` uyarısı olan 2 `prefer_const_constructors`, 1 gereksiz `dart:typed_data` importu ve Flutter 3.47+ `material.dart` deprecation uyarısı (PDF yönergesi ekstra paket eklemeden `material.dart` istediği için açıklamalı `// ignore: deprecated_member_use` ile) giderildi.
- Flutter 3.50.2'nin Gradle 9.5.0 / AGP 9.3.1 gereksinimi için `android/` klasörü resmî Flutter 3.50.2 Android şablonuyla güncellendi.

## 3. Gerçek Android Cihaz / Emülatör (`emulator-5554`) Üzerinde Doğrulanan Akışlar

- **Kurulum ve açılış**: `adb -s emulator-5554 install -r build\app\outputs\flutter-apk\app-debug.apk` → `Success`, uygulama hatasız açıldı.
- **Ana sayfa (`01_ana_sayfa.png`)**: Başlık, boş sepet ikonu, giriş metni, yerel kamp banner'ı (`banner_kamp.jpg`), 4 kategori ve öne çıkan ekipman kartları doğrulandı.
- **Ürün listesi (`02_urun_listesi.png`)**: 12 ürün, `GridView.builder` 2 sütun görünümü, 4 kategori + `Tümü` chipleri ve ürün görselleri (tente illüstrasyonu dahil) doğrulandı.
- **Arama ve kategori filtresi (`03_arama_ve_filtre.png`)**: `Barınma` seçiliyken `iki` aramasıyla Türkçe `İ → i` normalizasyonu üzerinden yalnızca `Rota Duo Çadır` listelendi; klavye açıkken taşma olmadığı görüldü.
- **Ürün detayı (`04_urun_detay.png`)**: `Rota Duo Çadır` kartına dokunularak `RouteSettings.arguments` ile detay ekranı açıldı; büyük görsel, açıklamalar, teknik özellikler ve sabit alt `Sepete ekle` çubuğu doğrulandı.
- **Sayısal sepet senaryosu (`05_dolu_sepet.png`)**:
  - 2 × `Rota Duo Çadır` + 1 × `Patika Kafa Feneri` → **3 ürün, `7.597,00 TL`** (emülatör ekranında doğrulandı).
  - Çadır 1 azaltıldı → **2 ürün, `4.098,00 TL`** (emülatör ekranında doğrulandı).
  - Fener silindi → **1 ürün, `3.499,00 TL`** (emülatör ekranında doğrulandı).
- **Deneme alışverişi ve boş sepet (`06_bos_sepet.png`)**: `Alışverişi simüle et` → `Deneme Alışverişi` onay diyaloğu → `Onayla` sonrası sepet sıfırlandı, “Sepetin henüz boş” ve `Ürünleri keşfet` butonu doğrulandı.
- **Çevrimdışı çalışma ve büyük yazı ölçeği**: Uçuş modu (`airplane-mode enable`) ve `font_scale = 1.35` ile soğuk başlatmada JSON ve tüm görseller internet olmadan yüklendi; `adb logcat -d -s flutter` çıktısında sıfır hata/taşma görüldü.
