import 'package:flutter_test/flutter_test.dart';
import 'package:rota_kamp/controllers/sepet_yoneticisi.dart';
import 'package:rota_kamp/models/urun.dart';
import 'package:rota_kamp/utils/fiyat_bicimlendirici.dart';

Urun _ornekUrun({
  required int id,
  required String ad,
  required int fiyatKurus,
}) {
  return Urun(
    id: id,
    ad: ad,
    kategori: 'Barınma',
    fiyatKurus: fiyatKurus,
    kisaAciklama: 'Kısa açıklama',
    aciklama: 'Uzun açıklama',
    gorselYolu: 'assets/images/rota_duo_cadir.jpg',
    oneCikan: true,
    ozellikler: const <String, String>{'Kapasite': '2 kişi'},
  );
}

void main() {
  group('SepetYoneticisi', () {
    test(
      'ayni urun tekrar eklenince satir cogaltmaz ve toplam dogru hesaplanir',
      () {
        final SepetYoneticisi sepet = SepetYoneticisi();
        addTearDown(sepet.dispose);

        final Urun cadir = _ornekUrun(
          id: 1,
          ad: 'Rota Duo Çadır',
          fiyatKurus: 349900,
        );
        final Urun fener = _ornekUrun(
          id: 7,
          ad: 'Patika Kafa Feneri',
          fiyatKurus: 59900,
        );

        sepet.sepeteEkle(cadir);
        sepet.sepeteEkle(cadir);
        sepet.sepeteEkle(fener);

        expect(sepet.ogeler.length, 2);
        expect(sepet.toplamAdet, 3);
        expect(sepet.toplamFiyatKurus, 759700);
        expect(kurusBicimlendir(sepet.toplamFiyatKurus), '7.597,00 TL');

        expect(sepet.adetAzalt(cadir.id), SepetIslemSonucu.basarili);
        expect(sepet.toplamAdet, 2);
        expect(sepet.toplamFiyatKurus, 409800);
        expect(kurusBicimlendir(sepet.toplamFiyatKurus), '4.098,00 TL');

        sepet.urunuKaldir(fener.id);
        expect(sepet.toplamAdet, 1);
        expect(sepet.toplamFiyatKurus, 349900);
        expect(kurusBicimlendir(sepet.toplamFiyatKurus), '3.499,00 TL');

        sepet.sepetiTemizle();
        expect(sepet.bosMu, isTrue);
        expect(sepet.toplamAdet, 0);
        expect(sepet.toplamFiyatKurus, 0);
      },
    );

    test('1 ile 99 adet sinirlarini korur', () {
      final SepetYoneticisi sepet = SepetYoneticisi();
      addTearDown(sepet.dispose);

      final Urun kupa = _ornekUrun(
        id: 11,
        ad: 'Katlanır Kamp Kupası',
        fiyatKurus: 24900,
      );

      sepet.sepeteEkle(kupa);
      expect(sepet.adetAzalt(kupa.id), SepetIslemSonucu.minimumSinir);
      expect(sepet.urunAdedi(kupa.id), 1);

      for (int i = 1; i < SepetYoneticisi.maxAdet; i++) {
        expect(sepet.adetArtir(kupa.id), SepetIslemSonucu.basarili);
      }
      expect(sepet.urunAdedi(kupa.id), 99);
      expect(sepet.adetArtir(kupa.id), SepetIslemSonucu.maksimumSinir);
      expect(sepet.sepeteEkle(kupa), SepetIslemSonucu.maksimumSinir);
      expect(sepet.urunAdedi(kupa.id), 99);
    });
  });
}
