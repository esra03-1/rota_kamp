import 'package:flutter/foundation.dart';

import '../models/sepet_ogesi.dart';
import '../models/urun.dart';

/// Sepet güncelleme işlemlerinin sonucunu bildirir.
enum SepetIslemSonucu { basarili, maksimumSinir, minimumSinir, bulunamadi }

/// Uygulama oturumu boyunca sepet durumunu yöneten ortak state sınıfı.
class SepetYoneticisi extends ChangeNotifier {
  static const int minAdet = 1;
  static const int maxAdet = 99;

  final List<SepetOgesi> _ogeler = <SepetOgesi>[];

  List<SepetOgesi> get ogeler => List<SepetOgesi>.unmodifiable(_ogeler);

  bool get bosMu => _ogeler.isEmpty;

  /// Farklı ürün çeşidini değil, sepetteki tüm ürünlerin toplam adedini döndürür.
  int get toplamAdet {
    int toplam = 0;
    for (final SepetOgesi oge in _ogeler) {
      toplam += oge.adet;
    }
    return toplam;
  }

  /// Tüm satırların kuruş cinsinden toplam tutarını hesaplar.
  int get toplamFiyatKurus {
    int toplam = 0;
    for (final SepetOgesi oge in _ogeler) {
      toplam += oge.satirToplamiKurus;
    }
    return toplam;
  }

  int urunAdedi(int urunId) {
    final int indeks = _ogeler.indexWhere(
      (SepetOgesi o) => o.urun.id == urunId,
    );
    if (indeks == -1) {
      return 0;
    }
    return _ogeler[indeks].adet;
  }

  SepetIslemSonucu sepeteEkle(Urun urun) {
    final int indeks = _ogeler.indexWhere(
      (SepetOgesi o) => o.urun.id == urun.id,
    );
    if (indeks == -1) {
      _ogeler.add(SepetOgesi(urun: urun, adet: minAdet));
      notifyListeners();
      return SepetIslemSonucu.basarili;
    }

    final SepetOgesi mevcut = _ogeler[indeks];
    if (mevcut.adet >= maxAdet) {
      return SepetIslemSonucu.maksimumSinir;
    }

    _ogeler[indeks] = mevcut.kopyala(adet: mevcut.adet + 1);
    notifyListeners();
    return SepetIslemSonucu.basarili;
  }

  SepetIslemSonucu adetArtir(int urunId) {
    final int indeks = _ogeler.indexWhere(
      (SepetOgesi o) => o.urun.id == urunId,
    );
    if (indeks == -1) {
      return SepetIslemSonucu.bulunamadi;
    }

    final SepetOgesi mevcut = _ogeler[indeks];
    if (mevcut.adet >= maxAdet) {
      return SepetIslemSonucu.maksimumSinir;
    }

    _ogeler[indeks] = mevcut.kopyala(adet: mevcut.adet + 1);
    notifyListeners();
    return SepetIslemSonucu.basarili;
  }

  SepetIslemSonucu adetAzalt(int urunId) {
    final int indeks = _ogeler.indexWhere(
      (SepetOgesi o) => o.urun.id == urunId,
    );
    if (indeks == -1) {
      return SepetIslemSonucu.bulunamadi;
    }

    final SepetOgesi mevcut = _ogeler[indeks];
    if (mevcut.adet <= minAdet) {
      return SepetIslemSonucu.minimumSinir;
    }

    _ogeler[indeks] = mevcut.kopyala(adet: mevcut.adet - 1);
    notifyListeners();
    return SepetIslemSonucu.basarili;
  }

  void urunuKaldir(int urunId) {
    final int oncekiUzunluk = _ogeler.length;
    _ogeler.removeWhere((SepetOgesi o) => o.urun.id == urunId);
    if (_ogeler.length != oncekiUzunluk) {
      notifyListeners();
    }
  }

  void sepetiTemizle() {
    if (_ogeler.isEmpty) {
      return;
    }
    _ogeler.clear();
    notifyListeners();
  }
}
