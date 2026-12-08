# Yönerge Gereksinim Karşılama Tablosu

Aşağıdaki tablo, eğitim yönergesindeki maddelerin `rota_kamp` projesindeki karşılıklarını ve mevcut doğrulama durumunu açıkça ayırarak listeler.

| Yönergedeki madde | Uygulamadaki karşılık | Durum ve doğrulama kanıtı |
|---|---|---|
| Flutter ve Dart | `rota_kamp/` Flutter proje yapısı, `lib/`, `test/`, `android/`, `pubspec.yaml` | **Kodlandı; SDK doğrulaması bekleniyor.** Ortamda Flutter/Dart SDK kurulu olmadığı için sürüm çıktısı ve Android çalıştırması alınamadı. |
| VS Code ve Android ortamı | `README.md` kurulum ve çalıştırma adımları | **Kısmen doğrulandı.** VS Code `1.149.0` kurulu; Android Studio, Android SDK ve emülatör bu makinede kurulu değil. |
| Ekstra paket yok | `pubspec.yaml` yalnızca `flutter` ve `flutter_test` (SDK) içerir; `cupertino_icons` ve `flutter_lints` kaldırıldı. | **Doğrulandı (statik inceleme).** `pubspec.yaml`, `analysis_options.yaml` ve 19 Dart dosyasında üçüncü taraf paket/import yok. |
| Temel widget'lar | `Text`, `Container`, `Row`, `Column`, `Padding`, `Expanded`, `Card`, `FilledButton`, `OutlinedButton`, `TextButton`, `IconButton` | **Kodlandı.** `lib/screens/` ve `lib/widgets/` dosyalarında kullanıldı. |
| Stateless / Stateful | `UrunKarti`, `SepetIkonu`, `BosDurum`, `UrunDetaySayfasi`, `SepetSayfasi` (`StatelessWidget`); `RotaKampUygulamasi`, `AnaSayfa`, `UrunListesiSayfasi` (`StatefulWidget`) | **Kodlandı.** İlgili widget sınıflarında ayrım açıkça görünür. |
| Ana sayfa, ürün listesi, detay | `lib/screens/ana_sayfa.dart`, `urun_listesi_sayfasi.dart`, `urun_detay_sayfasi.dart` (ve ek olarak `sepet_sayfasi.dart`) | **Kodlandı; ekran görüntüsü bekleniyor.** Emülatör olmadığı için canlı ekran görüntüsü alınamadı. |
| Navigator ve Route | `lib/uygulama.dart` içinde `RotaAdlari` (`/`, `/urunler`, `/urun-detay`, `/sepet`), `onGenerateRoute`, `MaterialPageRoute`, `Navigator.pushNamed` / `pop` | **Kodlandı; widget testi yazıldı (`test/uygulama_akisi_test.dart`).** `flutter test` Flutter SDK kurulumu sonrası çalıştırılmalı. |
| Route Arguments | Ürün detayına `Urun`, ürün listesine isteğe bağlı başlangıç `kategori` argümanı `Navigator.pushNamed(..., arguments: ...)` ile gönderilir; hedefte `ModalRoute.of(context)?.settings.arguments` ile okunur ve tür kontrolünden geçer. | **Kodlandı; geçersiz argüman testi yazıldı (`test/uygulama_akisi_test.dart`).** |
| JSON simülasyonu | `assets/data/urunler.json` ve `lib/data/urun_veri_kaynagi.dart` (`rootBundle.loadString` + `jsonDecode`, hata/yeniden deneme akışı) | **Doğrulandı (JSON şema ve içerik kontrolü).** 12 ürün, 4 kategori × 3 ürün, benzersiz kimlikler doğrulandı. |
| Model, `fromJson` / `toJson` | `lib/models/urun.dart` (`Urun.fromJson`, `Urun.toJson`) | **Kodlandı; birim testi yazıldı (`test/urun_ve_yardimcilar_test.dart`).** |
| `ListView.builder` | `lib/screens/sepet_sayfasi.dart` içinde sepet satırları `ListView.builder` ile oluşturulur. | **Kodlandı.** |
| `GridView` | `lib/screens/urun_listesi_sayfasi.dart` (tembel `GridView.builder` + `LayoutBuilder`) ve `ana_sayfa.dart` (öne çıkanlar) | **Kodlandı.** Dar ekranda tek sütun, telefonda 2 sütun, geniş ekranda 3 sütun. |
| `Image.asset` | `banner_kamp.jpg` ve 12 yerel ürün görseli `Image.asset` + `errorBuilder` ile gösterilir. | **Doğrulandı (dosya ve çözünürlük kontrolü).** 13 JPEG dosyası diskte mevcut ve okunabilir. |
| Arama ve filtreleme | `lib/screens/urun_listesi_sayfasi.dart` (`TextField` + `ChoiceChip` + `turkceAramaNormalize`) | **Kodlandı; birim ve widget testi yazıldı.** |
| Basit state güncelleme | `lib/controllers/sepet_yoneticisi.dart` (`ChangeNotifier`), `ListenableBuilder`, `setState` | **Kodlandı; birim testi ve sayısal senaryo kontrolü hazır (`test/sepet_yoneticisi_test.dart`).** |
| Klasör düzeni | `lib/{models,data,controllers,screens,widgets,theme,utils}`, `assets/{data,images}`, `test/`, `docs/`, `android/` | **Doğrulandı.** |
| Asset yönetimi | `pubspec.yaml` içindeki 14 asset kaydı diskteki dosya adlarıyla birebir (büyük/küçük harf dahil) eşleşir. | **Doğrulandı (otomatik betik kontrolü).** |
| README | `README.md` (proje adı, kısa açıklama, ortam/sürüm durumu, çalıştırma adımları, kapsam kararları) | **Hazırlandı; Flutter sürümü, GitHub URL'i ve ekran görüntüleri kullanıcı adımı sonrası güncellenecek.** |
| Public GitHub URL | `https://github.com/esra03-1/rota_kamp` | **Doğrulandı.** Public repo oluşturuldu, proje yüklendi ve anonim erişim kontrol edildi. |
| Ekran görüntüleri | `docs/screenshots/` klasörü hazırlandı. | **Tamamlanmadı.** Android emülatör/cihaz ortamı kurulup uygulama çalıştırıldıktan sonra 6 gerçek görüntü alınmalı. |
