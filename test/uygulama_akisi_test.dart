// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rota_kamp/controllers/sepet_yoneticisi.dart';
import 'package:rota_kamp/data/urun_veri_kaynagi.dart';
import 'package:rota_kamp/models/urun.dart';
import 'package:rota_kamp/uygulama.dart';

class _TestAssetBundle extends CachingAssetBundle {
  _TestAssetBundle(this._jsonMetni);

  final String _jsonMetni;

  @override
  Future<ByteData> load(String key) async {
    throw FlutterError('Test asset bulunamadı: $key');
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    if (key == UrunVeriKaynagi.varsayilanAssetYolu) {
      return _jsonMetni;
    }
    throw FlutterError('Test asset bulunamadı: $key');
  }
}

const String _ornekKatalogJson = '''
[
  {
    "id": 1,
    "ad": "Rota Duo Çadır",
    "kategori": "Barınma",
    "fiyatKurus": 349900,
    "kisaAciklama": "İki kişilik kamp çadırı.",
    "aciklama": "Hafta sonu kampları için temsili çadır.",
    "gorselYolu": "assets/images/rota_duo_cadir.jpg",
    "oneCikan": true,
    "ozellikler": {"Kapasite": "2 kişi", "Ağırlık": "2,4 kg"}
  },
  {
    "id": 3,
    "ad": "Orman Kamp Tentesi",
    "kategori": "Barınma",
    "fiyatKurus": 129900,
    "kisaAciklama": "Güneş ve yağıştan koruyan tente.",
    "aciklama": "Kamp alanında gölgelik oluşturur.",
    "gorselYolu": "assets/images/orman_kamp_tentesi.jpg",
    "oneCikan": false,
    "ozellikler": {"Ölçü": "300 x 300 cm"}
  },
  {
    "id": 7,
    "ad": "Patika Kafa Feneri",
    "kategori": "Aydınlatma",
    "fiyatKurus": 59900,
    "kisaAciklama": "Çadır ve gece yürüyüşü için kafa feneri.",
    "aciklama": "Hafif LED kafa feneri.",
    "gorselYolu": "assets/images/patika_kafa_feneri.jpg",
    "oneCikan": true,
    "ozellikler": {"Işık gücü": "350 lümen"}
  }
]
''';

void main() {
  testWidgets('sepet rozeti 99 uzerinde de toplam adedi tam gosterir', (
    WidgetTester tester,
  ) async {
    final SepetYoneticisi sepet = SepetYoneticisi();
    addTearDown(sepet.dispose);
    final List<Urun> urunler = UrunVeriKaynagi.jsonMetnindenUrunleriCozumle(
      _ornekKatalogJson,
    );
    for (int i = 0; i < 99; i++) {
      sepet.sepeteEkle(urunler.first);
    }
    sepet.sepeteEkle(urunler.last);
    await tester.pumpWidget(
      RotaKampUygulamasi(
        veriKaynagi: UrunVeriKaynagi(
          assetBundle: _TestAssetBundle(_ornekKatalogJson),
        ),
        sepetYoneticisi: sepet,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('100'), findsOneWidget);
    expect(find.text('99+'), findsNothing);
    sepet.adetAzalt(urunler.first.id);
    await tester.pump();
    expect(find.text('99'), findsOneWidget);
  });

  group('Route Arguments ve arama + kategori filtresi', () {
    testWidgets('gecerli Urun argumani detay ekranini acar', (
      WidgetTester tester,
    ) async {
      final SepetYoneticisi sepet = SepetYoneticisi();
      addTearDown(sepet.dispose);
      final UrunVeriKaynagi veriKaynagi = UrunVeriKaynagi(
        assetBundle: _TestAssetBundle(_ornekKatalogJson),
      );

      final List<Urun> urunler = UrunVeriKaynagi.jsonMetnindenUrunleriCozumle(
        _ornekKatalogJson,
      );
      final Urun cadir = urunler.first;

      await tester.pumpWidget(
        RotaKampUygulamasi(veriKaynagi: veriKaynagi, sepetYoneticisi: sepet),
      );
      await tester.pumpAndSettle();

      final NavigatorState navigator = tester.state(find.byType(Navigator));
      navigator.pushNamed(RotaAdlari.urunDetay, arguments: cadir);
      await tester.pumpAndSettle();

      expect(find.text('Rota Duo Çadır'), findsOneWidget);
      expect(find.text('Teknik Özellikler'), findsOneWidget);
      expect(find.text('2 kişi'), findsOneWidget);
    });

    testWidgets('eksik veya gecersiz arguman detay ekraninda cokme yaratmaz', (
      WidgetTester tester,
    ) async {
      final SepetYoneticisi sepet = SepetYoneticisi();
      addTearDown(sepet.dispose);
      final UrunVeriKaynagi veriKaynagi = UrunVeriKaynagi(
        assetBundle: _TestAssetBundle(_ornekKatalogJson),
      );

      await tester.pumpWidget(
        RotaKampUygulamasi(veriKaynagi: veriKaynagi, sepetYoneticisi: sepet),
      );
      await tester.pumpAndSettle();

      final NavigatorState navigator = tester.state(find.byType(Navigator));
      navigator.pushNamed(RotaAdlari.urunDetay, arguments: 'gecersiz_deger');
      await tester.pumpAndSettle();

      expect(find.text('Ürün bilgisi bulunamadı'), findsOneWidget);
      expect(find.text('Geri dön'), findsOneWidget);
    });

    testWidgets('arama ve kategori filtresi birlikte calisir', (
      WidgetTester tester,
    ) async {
      final SepetYoneticisi sepet = SepetYoneticisi();
      addTearDown(sepet.dispose);
      final UrunVeriKaynagi veriKaynagi = UrunVeriKaynagi(
        assetBundle: _TestAssetBundle(_ornekKatalogJson),
      );

      await tester.pumpWidget(
        RotaKampUygulamasi(veriKaynagi: veriKaynagi, sepetYoneticisi: sepet),
      );
      await tester.pumpAndSettle();

      final NavigatorState navigator = tester.state(find.byType(Navigator));
      navigator.pushNamed(RotaAdlari.urunler, arguments: 'Barınma');
      await tester.pumpAndSettle();

      expect(find.text('Rota Duo Çadır'), findsOneWidget);
      expect(find.text('Orman Kamp Tentesi'), findsOneWidget);
      expect(find.text('Patika Kafa Feneri'), findsNothing);

      await tester.enterText(find.byType(TextField), 'ÇADIR');
      await tester.pumpAndSettle();

      expect(find.text('Rota Duo Çadır'), findsOneWidget);
      expect(find.text('Orman Kamp Tentesi'), findsNothing);
      expect(find.text('Patika Kafa Feneri'), findsNothing);
    });
  });
}
