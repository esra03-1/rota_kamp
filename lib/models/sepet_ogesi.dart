import 'urun.dart';

/// Sepetteki tek bir ürün satırını ve seçili adedini temsil eder.
class SepetOgesi {
  const SepetOgesi({
    required this.urun,
    required this.adet,
  });

  final Urun urun;
  final int adet;

  /// Satır toplamı kuruş cinsinden tamsayı olarak hesaplanır.
  int get satirToplamiKurus => urun.fiyatKurus * adet;

  SepetOgesi kopyala({int? adet}) {
    return SepetOgesi(
      urun: urun,
      adet: adet ?? this.adet,
    );
  }
}
