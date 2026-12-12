// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../controllers/sepet_yoneticisi.dart';
import '../data/urun_veri_kaynagi.dart';
import '../models/urun.dart';
import '../theme/uygulama_temasi.dart';
import '../uygulama.dart';
import '../utils/arama_normalizasyonu.dart';
import '../widgets/bos_durum.dart';
import '../widgets/sepet_ikonu.dart';
import '../widgets/urun_karti.dart';

/// Arama, kategori filtresi ve GridView.builder kullanan tam katalog ekranı.
class UrunListesiSayfasi extends StatefulWidget {
  const UrunListesiSayfasi({
    super.key,
    required this.veriKaynagi,
    required this.sepetYoneticisi,
  });

  final UrunVeriKaynagi veriKaynagi;
  final SepetYoneticisi sepetYoneticisi;

  @override
  State<UrunListesiSayfasi> createState() => _UrunListesiSayfasiState();
}

class _UrunListesiSayfasiState extends State<UrunListesiSayfasi> {
  static const String _tumuEtiketi = 'Tümü';

  late Future<List<Urun>> _urunlerFuture;
  final TextEditingController _aramaKontrolcusu = TextEditingController();

  String _seciliKategori = _tumuEtiketi;
  String _aramaMetni = '';
  bool _routeArgumaniOkundu = false;

  @override
  void initState() {
    super.initState();
    _urunlerFuture = widget.veriKaynagi.urunleriYukle();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_routeArgumaniOkundu) {
      _routeArgumaniOkundu = true;
      final Object? arguman = ModalRoute.of(context)?.settings.arguments;
      if (arguman is String && UrunVeriKaynagi.kategoriler.contains(arguman)) {
        _seciliKategori = arguman;
      }
    }
  }

  @override
  void dispose() {
    _aramaKontrolcusu.dispose();
    super.dispose();
  }

  void _yenidenYukle() {
    setState(() {
      _urunlerFuture = widget.veriKaynagi.urunleriYukle();
    });
  }

  void _filtreleriSifirla() {
    _aramaKontrolcusu.clear();
    setState(() {
      _seciliKategori = _tumuEtiketi;
      _aramaMetni = '';
    });
  }

  bool get _aktifFiltreVarMi =>
      _seciliKategori != _tumuEtiketi || _aramaMetni.trim().isNotEmpty;

  List<Urun> _urunleriFiltrele(List<Urun> urunler) {
    final String normalizeSorgu = turkceAramaNormalize(_aramaMetni);

    return urunler.where((Urun urun) {
      final bool kategoriUygun =
          _seciliKategori == _tumuEtiketi || urun.kategori == _seciliKategori;
      if (!kategoriUygun) {
        return false;
      }

      if (normalizeSorgu.isEmpty) {
        return true;
      }

      final String normalizeAd = turkceAramaNormalize(urun.ad);
      final String normalizeAciklama = turkceAramaNormalize(urun.kisaAciklama);
      return normalizeAd.contains(normalizeSorgu) ||
          normalizeAciklama.contains(normalizeSorgu);
    }).toList();
  }

  void _sepeteEkleVeBildir(Urun urun) {
    final SepetIslemSonucu sonuc = widget.sepetYoneticisi.sepeteEkle(urun);
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    if (sonuc == SepetIslemSonucu.maksimumSinir) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Bu üründen en fazla 99 adet eklenebilir.'),
        ),
      );
      return;
    }

    final NavigatorState navigator = Navigator.of(context);
    messenger.showSnackBar(
      SnackBar(
        content: Text('${urun.ad} sepete eklendi.'),
        action: SnackBarAction(
          label: 'Sepete git',
          onPressed: () {
            if (navigator.mounted) {
              navigator.pushNamed<void>(RotaAdlari.sepet);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> tumKategoriler = <String>[
      _tumuEtiketi,
      ...UrunVeriKaynagi.kategoriler,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ekipman Kataloğu'),
        actions: <Widget>[
          SepetIkonu(
            sepetYoneticisi: widget.sepetYoneticisi,
            onTap: () {
              Navigator.pushNamed(context, RotaAdlari.sepet);
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                controller: _aramaKontrolcusu,
                textInputAction: TextInputAction.search,
                onChanged: (String deger) {
                  setState(() {
                    _aramaMetni = deger;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Ürün adı veya açıklama ara...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _aramaMetni.isNotEmpty
                      ? IconButton(
                          tooltip: 'Aramayı temizle',
                          onPressed: () {
                            _aramaKontrolcusu.clear();
                            setState(() {
                              _aramaMetni = '';
                            });
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
                ),
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: tumKategoriler.length,
                separatorBuilder: (BuildContext context, int index) =>
                    const SizedBox(width: 8),
                itemBuilder: (BuildContext context, int index) {
                  final String kategori = tumKategoriler[index];
                  final bool secili = _seciliKategori == kategori;
                  return ChoiceChip(
                    label: Text(kategori),
                    selected: secili,
                    onSelected: (bool deger) {
                      if (deger) {
                        setState(() {
                          _seciliKategori = kategori;
                        });
                      }
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: FutureBuilder<List<Urun>>(
                future: _urunlerFuture,
                builder:
                    (BuildContext context, AsyncSnapshot<List<Urun>> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return BosDurum(
                      ikon: Icons.error_outline,
                      baslik: 'Katalog yüklenemedi',
                      aciklama: snapshot.error.toString(),
                      butonMetni: 'Tekrar dene',
                      onButonTiklandi: _yenidenYukle,
                    );
                  }

                  final List<Urun> tumUrunler = snapshot.data ?? <Urun>[];
                  final List<Urun> filtrelenmis = _urunleriFiltrele(tumUrunler);

                  return Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                '${filtrelenmis.length} ürün gösteriliyor',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: UygulamaTemasi.ikincilYazi,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            if (_aktifFiltreVarMi)
                              TextButton(
                                onPressed: _filtreleriSifirla,
                                child: const Text('Filtreleri sıfırla'),
                              ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: filtrelenmis.isEmpty
                            ? BosDurum(
                                ikon: Icons.search_off_outlined,
                                baslik: 'Aramana uygun ürün bulunamadı',
                                aciklama:
                                    'Farklı bir anahtar kelime deneyebilir veya aktif filtreleri temizleyebilirsin.',
                                butonMetni: 'Filtreleri sıfırla',
                                onButonTiklandi: _filtreleriSifirla,
                              )
                            : LayoutBuilder(
                                builder: (
                                  BuildContext context,
                                  BoxConstraints constraints,
                                ) {
                                  final double genislik =
                                      constraints.maxWidth - 32;
                                  final int sutunSayisi = genislik < 340
                                      ? 1
                                      : (genislik >= 700 ? 3 : 2);
                                  final double kartGenisligi =
                                      (genislik - ((sutunSayisi - 1) * 12)) /
                                          sutunSayisi;
                                  final double yaziOlcegi =
                                      MediaQuery.textScalerOf(context)
                                          .scale(1.0)
                                          .clamp(1.0, 2.0);
                                  final double kartYuksekligi =
                                      (kartGenisligi / 1.15) +
                                          (156 * yaziOlcegi);

                                  return GridView.builder(
                                    padding: const EdgeInsets.fromLTRB(
                                      16,
                                      8,
                                      16,
                                      24,
                                    ),
                                    itemCount: filtrelenmis.length,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: sutunSayisi,
                                      crossAxisSpacing: 12,
                                      mainAxisSpacing: 12,
                                      mainAxisExtent: kartYuksekligi,
                                    ),
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      final Urun urun = filtrelenmis[index];
                                      return UrunKarti(
                                        urun: urun,
                                        onDetayaGit: () {
                                          Navigator.pushNamed(
                                            context,
                                            RotaAdlari.urunDetay,
                                            arguments: urun,
                                          );
                                        },
                                        onSepeteEkle: () =>
                                            _sepeteEkleVeBildir(urun),
                                      );
                                    },
                                  );
                                },
                              ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
