import 'package:flutter_test/flutter_test.dart';
import 'package:rota_kamp/data/urun_veri_kaynagi.dart';
import 'package:rota_kamp/models/urun.dart';
import 'package:rota_kamp/utils/arama_normalizasyonu.dart';
import 'package:rota_kamp/utils/fiyat_bicimlendirici.dart';

void main() {
  group('Urun model ve JSON donusumu', () {
    test('fromJson ve toJson tum alanlari korur', () {
      const Map<String, dynamic> ornekJson = <String, dynamic>{
        'id': 1,
        'ad': 'Rota Duo Çadır',
        'kategori': 'Barınma',
        'fiyatKurus': 349900,
        'kisaAciklama': 'İki kişilik, kolay taşınabilir kamp çadırı.',
        'aciklama': 'Hafta sonu kamp planları için hazırlanmış temsili ürün.',
        'gorselYolu': 'assets/images/rota_duo_cadir.jpg',
        'oneCikan': true,
        'ozellikler': <String, String>{
          'Kapasite': '2 kişi',
          'Ağırlık': '2,4 kg',
        },
      };

      final Urun urun = Urun.fromJson(ornekJson);
      final Map<String, dynamic> cikti = urun.toJson();

      expect(cikti['id'], 1);
      expect(cikti['ad'], 'Rota Duo Çadır');
      expect(cikti['kategori'], 'Barınma');
      expect(cikti['fiyatKurus'], 349900);
      expect(cikti['kisaAciklama'], ornekJson['kisaAciklama']);
      expect(cikti['aciklama'], ornekJson['aciklama']);
      expect(cikti['gorselYolu'], 'assets/images/rota_duo_cadir.jpg');
      expect(cikti['oneCikan'], isTrue);
      expect(cikti['ozellikler'], <String, String>{
        'Kapasite': '2 kişi',
        'Ağırlık': '2,4 kg',
      });
    });

    test('negatif fiyat ve yinelenen kimlik yuklemede yakalanir', () {
      const String negatifFiyatJson = '''
      [
        {
          "id": 1,
          "ad": "Hatalı Ürün",
          "kategori": "Barınma",
          "fiyatKurus": -100,
          "kisaAciklama": "Kısa",
          "aciklama": "Uzun",
          "gorselYolu": "assets/images/rota_duo_cadir.jpg",
          "oneCikan": false,
          "ozellikler": {"Kapasite": "2 kişi"}
        }
      ]
      ''';

      expect(
        () => UrunVeriKaynagi.jsonMetnindenUrunleriCozumle(negatifFiyatJson),
        throwsA(isA<UrunVeriHatasi>()),
      );

      const String yinelenenIdJson = '''
      [
        {
          "id": 5,
          "ad": "Ürün A",
          "kategori": "Uyku",
          "fiyatKurus": 50000,
          "kisaAciklama": "Kısa",
          "aciklama": "Uzun",
          "gorselYolu": "assets/images/hafif_kamp_mati.jpg",
          "oneCikan": false,
          "ozellikler": {"Ağırlık": "500 g"}
        },
        {
          "id": 5,
          "ad": "Ürün B",
          "kategori": "Uyku",
          "fiyatKurus": 60000,
          "kisaAciklama": "Kısa",
          "aciklama": "Uzun",
          "gorselYolu": "assets/images/cep_kamp_yastigi.jpg",
          "oneCikan": false,
          "ozellikler": {"Ağırlık": "100 g"}
        }
      ]
      ''';

      expect(
        () => UrunVeriKaynagi.jsonMetnindenUrunleriCozumle(yinelenenIdJson),
        throwsA(isA<UrunVeriHatasi>()),
      );
    });
  });

  group('Kurus bicimlendirme ve Turkce arama normalizasyonu', () {
    test('kurusBicimlendir beklenen TL ciktisini uretir', () {
      expect(kurusBicimlendir(349900), '3.499,00 TL');
      expect(kurusBicimlendir(0), '0,00 TL');
      expect(kurusBicimlendir(105), '1,05 TL');
      expect(kurusBicimlendir(759700), '7.597,00 TL');
    });

    test('turkceAramaNormalize I/i ve Turkce harfleri tutarli cevirir', () {
      expect(turkceAramaNormalize('IŞIK'), 'ışık');
      expect(turkceAramaNormalize('İSTANBUL'), 'istanbul');
      expect(turkceAramaNormalize('ÇADIR'), 'çadır');
      expect(turkceAramaNormalize('  Kamp Mutfağı  '), 'kamp mutfağı');
      expect(
        turkceAramaNormalize('AYDINLATMA'),
        turkceAramaNormalize('Aydınlatma'),
      );
    });
  });
}
