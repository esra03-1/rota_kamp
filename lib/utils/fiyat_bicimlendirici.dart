/// Kuruş cinsinden tamsayı tutarı Türk Lirası biçimine dönüştürür.
///
/// Örnekler:
/// - `349900` -> `3.499,00 TL`
/// - `0` -> `0,00 TL`
/// - `105` -> `1,05 TL`
String kurusBicimlendir(int fiyatKurus) {
  final bool negatif = fiyatKurus < 0;
  final int mutlakKurus = fiyatKurus.abs();
  final int lira = mutlakKurus ~/ 100;
  final int kurus = mutlakKurus % 100;

  final String liraStr = lira.toString();
  final StringBuffer binlikTampon = StringBuffer();

  for (int i = 0; i < liraStr.length; i++) {
    final int kalan = liraStr.length - i;
    binlikTampon.write(liraStr[i]);
    if (kalan > 1 && kalan % 3 == 1) {
      binlikTampon.write('.');
    }
  }

  final String kurusStr = kurus.toString().padLeft(2, '0');
  final String isaret = negatif ? '-' : '';
  return '$isaret$binlikTampon,$kurusStr TL';
}
