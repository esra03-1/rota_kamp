/// Türkçe büyük/küçük harf farklarını tutarlı biçimde normalize eder.
///
/// Dart'ın varsayılan `toLowerCase()` çağrısı `I` harfini `i` yaptığı için,
/// küçük harfe çevirmeden önce Türkçe özel büyük harfler dönüştürülür.
String turkceAramaNormalize(String metin) {
  final String donusturulmus = metin
      .trim()
      .replaceAll('İ', 'i')
      .replaceAll('I', 'ı')
      .replaceAll('Ç', 'ç')
      .replaceAll('Ğ', 'ğ')
      .replaceAll('Ö', 'ö')
      .replaceAll('Ş', 'ş')
      .replaceAll('Ü', 'ü');
  return donusturulmus.toLowerCase();
}
