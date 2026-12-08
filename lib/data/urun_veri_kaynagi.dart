import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/urun.dart';

/// Yerel katalog verisi okunurken veya doğrulanırken oluşan hataları temsil eder.
class UrunVeriHatasi implements Exception {
  const UrunVeriHatasi(this.mesaj);

  final String mesaj;

  @override
  String toString() => mesaj;
}

/// Yerel JSON dosyasından ürün listesini okuyan ve doğrulayan veri kaynağı.
class UrunVeriKaynagi {
  UrunVeriKaynagi({AssetBundle? assetBundle})
      : _assetBundle = assetBundle ?? rootBundle;

  static const String varsayilanAssetYolu = 'assets/data/urunler.json';

  static const List<String> kategoriler = <String>[
    'Barınma',
    'Uyku',
    'Aydınlatma',
    'Kamp Mutfağı',
  ];

  final AssetBundle _assetBundle;

  Future<List<Urun>> urunleriYukle({
    String assetYolu = varsayilanAssetYolu,
  }) async {
    final String hamJson;
    try {
      hamJson = await _assetBundle.loadString(assetYolu);
    } on FlutterError {
      throw const UrunVeriHatasi(
        'Ürün veri dosyasına erişilemedi. Lütfen uygulama varlıklarını kontrol edin.',
      );
    }

    return jsonMetnindenUrunleriCozumle(hamJson);
  }

  /// Ham JSON metnini çözümler, şema ve benzersiz kimlik doğrulaması yapar.
  static List<Urun> jsonMetnindenUrunleriCozumle(String hamJson) {
    final Object? cozumlenmis;
    try {
      cozumlenmis = jsonDecode(hamJson);
    } on FormatException {
      throw const UrunVeriHatasi(
        'Ürün listesi geçerli bir JSON biçiminde değil.',
      );
    }

    if (cozumlenmis is! List<dynamic> || cozumlenmis.isEmpty) {
      throw const UrunVeriHatasi(
        'Ürün listesi boş veya beklenen dizi yapısında değil.',
      );
    }

    final List<Urun> urunler = <Urun>[];
    final Set<int> gorulenIdler = <int>{};

    for (final Object? oge in cozumlenmis) {
      if (oge is! Map<String, dynamic>) {
        throw const UrunVeriHatasi(
          'Ürün kayıtlarından biri geçerli bir nesne yapısında değil.',
        );
      }

      final Urun urun;
      try {
        urun = Urun.fromJson(oge);
      } on FormatException catch (hata) {
        throw UrunVeriHatasi('Ürün verisi doğrulanamadı: ${hata.message}');
      }

      if (!gorulenIdler.add(urun.id)) {
        throw UrunVeriHatasi(
          'Yinelenen ürün kimliği tespit edildi (id: ${urun.id}).',
        );
      }
      urunler.add(urun);
    }

    return List<Urun>.unmodifiable(urunler);
  }
}
