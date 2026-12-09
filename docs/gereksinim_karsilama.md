# Yönerge Gereksinim Karşılama Tablosu

Aşağıdaki tablo, eğitim yönergesindeki maddelerin `rota_kamp` projesindeki karşılıklarını ve gerçek doğrulama kanıtlarını listeler.

| Yönergedeki madde | Uygulamadaki karşılık | Doğrulama kanıtı |
|---|---|---|
| Flutter ve Dart | `rota_kamp/` Flutter projesi (`lib/`, `test/`, `android/`, `pubspec.yaml`, `pubspec.lock`) | **Doğrulandı.** `Flutter 3.50.2` / `Dart 3.14.2`, `flutter analyze` (0 sorun), `flutter test` (10/10), `flutter build apk --debug` başarılı. |
| VS Code ve Android ortamı | `README.md` kurulum ve çalıştırma adımları | **Doğrulandı.** VS Code `1.149.0`, Android Studio `2026.2.3.6`, OpenJDK `21.0.8`, Android SDK 35/36 ve `emulator-5554` (Android 14 / API 34) ile doğrulandı. |
| Ekstra paket yok | `pubspec.yaml` yalnızca `flutter` ve `flutter_test` (SDK) içerir; `cupertino_icons` ve `flutter_lints` kaldırıldı. | **Doğrulandı.** `flutter pub get` ile oluşan `pubspec.lock` ve 19 Dart dosyasında üçüncü taraf paket yok. |
| Temel widget'lar | `Text`, `Container`, `Row`, `Column`, `Padding`, `Expanded`, `Card`, `FilledButton`, `OutlinedButton`, `TextButton`, `IconButton` | **Doğrulandı.** `lib/screens/` ve `lib/widgets/` dosyalarında ve çalışan Android uygulamasında doğrulandı. |
| Stateless / Stateful | `UrunKarti`, `SepetIkonu`, `BosDurum`, `UrunDetaySayfasi`, `SepetSayfasi` (`StatelessWidget`); `RotaKampUygulamasi`, `AnaSayfa`, `UrunListesiSayfasi` (`StatefulWidget`) | **Doğrulandı.** Kaynak kodda açık ayrım mevcut. |
| Ana sayfa, ürün listesi, detay | `lib/screens/ana_sayfa.dart`, `urun_listesi_sayfasi.dart`, `urun_detay_sayfasi.dart` (ve `sepet_sayfasi.dart`) | **Doğrulandı.** `docs/screenshots/01_ana_sayfa.png` … `06_bos_sepet.png` gerçek Android emülatör görüntüleri. |
| Navigator ve Route | `lib/uygulama.dart` içinde `RotaAdlari` (`/`, `/urunler`, `/urun-detay`, `/sepet`), `onGenerateRoute`, `MaterialPageRoute`, `Navigator.pushNamed` / `pop` | **Doğrulandı.** `test/uygulama_akisi_test.dart` ve Android emülatörde ekranlar arası geçiş + geri tuşu ile doğrulandı. |
| Route Arguments | Ürün detayına `Urun`, ürün listesine isteğe bağlı başlangıç `kategori` argümanı `Navigator.pushNamed(..., arguments: ...)` ile gönderilir; hedefte `ModalRoute.of(context)?.settings.arguments` ile okunup doğrulanır. | **Doğrulandı.** Geçerli ve geçersiz argüman widget testleri (`test/uygulama_akisi_test.dart`) geçti; emülatörde detay ekranı açıldı (`04_urun_detay.png`). |
| JSON simülasyonu | `assets/data/urunler.json` ve `lib/data/urun_veri_kaynagi.dart` (`rootBundle.loadString` + `jsonDecode`, hata/yeniden deneme) | **Doğrulandı.** 12 ürün, 4 kategori × 3 ürün; uçuş modunda emülatörde çevrimdışı yüklendi. |
| Model, `fromJson` / `toJson` | `lib/models/urun.dart` (`Urun.fromJson`, `Urun.toJson`) | **Doğrulandı.** `test/urun_ve_yardimcilar_test.dart` dönüşüm ve hata yakalama testleri geçti. |
| `ListView.builder` | `lib/screens/sepet_sayfasi.dart` içinde sepet satırları `ListView.builder` ile oluşturulur. | **Doğrulandı.** Dolu sepet ekranında (`05_dolu_sepet.png`) canlı doğrulandı. |
| `GridView` | `lib/screens/urun_listesi_sayfasi.dart` (`GridView.builder` + `LayoutBuilder`) ve `ana_sayfa.dart` | **Doğrulandı.** Emülatörde 2 sütun ızgara (`02_urun_listesi.png`) ve 1.35× yazı ölçeğinde taşmasız görünüm doğrulandı. |
| `Image.asset` | `banner_kamp.jpg` ve 12 yerel ürün görseli `Image.asset` + `errorBuilder` ile gösterilir. | **Doğrulandı.** Uçuş modunda emülatörde tüm görseller hatasız yüklendi. |
| Arama ve filtreleme | `lib/screens/urun_listesi_sayfasi.dart` (`TextField` + `ChoiceChip` + `turkceAramaNormalize`) | **Doğrulandı.** Widget testi geçti ve emülatörde `Barınma` + `iki` birleşik filtresi (`03_arama_ve_filtre.png`) doğrulandı. |
| Basit state güncelleme | `lib/controllers/sepet_yoneticisi.dart` (`ChangeNotifier`), `ListenableBuilder`, `setState` | **Doğrulandı.** `test/sepet_yoneticisi_test.dart` (1–99 sınırları) ve emülatörde `7.597,00 TL` → `4.098,00 TL` → `3.499,00 TL` senaryosu doğrulandı. |
| Klasör düzeni | `lib/{models,data,controllers,screens,widgets,theme,utils}`, `assets/{data,images}`, `test/`, `docs/`, `android/` | **Doğrulandı.** |
| Asset yönetimi | `pubspec.yaml` içindeki 14 asset kaydı diskteki dosyalarla birebir eşleşir. | **Doğrulandı.** |
| README | `README.md` (proje adı, açıklama, `Flutter 3.50.2` / `Dart 3.14.2`, çalıştırma adımları, 6 ekran görüntüsü, doğrulanan kontroller) | **Doğrulandı.** |
| Public GitHub URL | `https://github.com/esra03-1/rota_kamp` | **Doğrulandı.** Public depo ve anonim erişim doğrulandı. |
| Ekran görüntüleri | `docs/screenshots/01_ana_sayfa.png` … `06_bos_sepet.png` | **Doğrulandı.** 6 gerçek Android emülatör görüntüsü oluşturuldu ve görsel olarak incelendi. |

## Devralma denetimi — 9 Aralık 2026

Yönergenin tüm beş sayfası yeniden okundu. Güncel kaynak kodu ve teslim kanıtları yukarıdaki maddelerle eşleştirildi. Son doğrulama: Flutter 3.50.2 / Dart 3.14.2, analiz sorunsuz, 10/10 test ve debug APK başarılı. Android 14 API 34 üzerinde arama/kategori, named route detay, sayısal sepet, simülasyon, çevrimdışı katalog ve 840×1600 / 1.35 yazı ölçeği kontrol edildi. Gerçek Windows telefon penceresinin görünürlüğü kullanıcı tarafından da doğrulandı. Ayrıntılı yeni kanıtlar [doğrulama kaydının devralma bölümünde](dogrulama.md) yer alır.
