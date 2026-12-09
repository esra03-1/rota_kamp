/// Katalogda yer alan tek bir kamp ekipmanını temsil eden veri modeli.
class Urun {
  const Urun({
    required this.id,
    required this.ad,
    required this.kategori,
    required this.fiyatKurus,
    required this.kisaAciklama,
    required this.aciklama,
    required this.gorselYolu,
    required this.oneCikan,
    required this.ozellikler,
  });

  final int id;
  final String ad;
  final String kategori;
  final int fiyatKurus;
  final String kisaAciklama;
  final String aciklama;
  final String gorselYolu;
  final bool oneCikan;
  final Map<String, String> ozellikler;

  /// JSON nesnesinden doğrulanmış bir [Urun] örneği oluşturur.
  factory Urun.fromJson(Map<String, dynamic> json) {
    final Object? idHam = json['id'];
    if (idHam is! int || idHam <= 0) {
      throw const FormatException(
        'Ürün kimliği (id) pozitif bir tamsayı olmalıdır.',
      );
    }

    final String ad = _zorunluMetinOku(json, 'ad');
    final String kategori = _zorunluMetinOku(json, 'kategori');
    final String kisaAciklama = _zorunluMetinOku(json, 'kisaAciklama');
    final String aciklama = _zorunluMetinOku(json, 'aciklama');
    final String gorselYolu = _zorunluMetinOku(json, 'gorselYolu');

    final Object? fiyatHam = json['fiyatKurus'];
    if (fiyatHam is! int || fiyatHam < 0) {
      throw FormatException(
        'Ürün fiyatı (fiyatKurus) negatif olmayan tamsayı olmalıdır (id: $idHam).',
      );
    }

    final Object? oneCikanHam = json['oneCikan'];
    if (oneCikanHam is! bool) {
      throw FormatException(
        'oneCikan alanı mantıksal (bool) değer olmalıdır (id: $idHam).',
      );
    }

    final Object? ozelliklerHam = json['ozellikler'];
    if (ozelliklerHam is! Map<String, dynamic>) {
      throw FormatException(
        'ozellikler alanı anahtar-değer eşlemesi olmalıdır (id: $idHam).',
      );
    }

    final Map<String, String> ozellikler = <String, String>{};
    for (final MapEntry<String, dynamic> giris in ozelliklerHam.entries) {
      final String anahtar = giris.key.trim();
      final Object? deger = giris.value;
      if (anahtar.isEmpty || deger is! String || deger.trim().isEmpty) {
        throw FormatException(
          'Ürün özellikleri geçerli metin çiftlerinden oluşmalıdır (id: $idHam).',
        );
      }
      ozellikler[anahtar] = deger.trim();
    }

    return Urun(
      id: idHam,
      ad: ad,
      kategori: kategori,
      fiyatKurus: fiyatHam,
      kisaAciklama: kisaAciklama,
      aciklama: aciklama,
      gorselYolu: gorselYolu,
      oneCikan: oneCikanHam,
      ozellikler: Map<String, String>.unmodifiable(ozellikler),
    );
  }

  /// [Urun] örneğini JSON uyumlu bir haritaya dönüştürür.
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'ad': ad,
      'kategori': kategori,
      'fiyatKurus': fiyatKurus,
      'kisaAciklama': kisaAciklama,
      'aciklama': aciklama,
      'gorselYolu': gorselYolu,
      'oneCikan': oneCikan,
      'ozellikler': Map<String, String>.from(ozellikler),
    };
  }

  static String _zorunluMetinOku(Map<String, dynamic> json, String alan) {
    final Object? deger = json[alan];
    if (deger is! String || deger.trim().isEmpty) {
      throw FormatException('Zorunlu "$alan" alanı eksik veya boş.');
    }
    return deger.trim();
  }
}
