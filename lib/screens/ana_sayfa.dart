// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../controllers/sepet_yoneticisi.dart';
import '../data/urun_veri_kaynagi.dart';
import '../models/urun.dart';
import '../theme/uygulama_temasi.dart';
import '../uygulama.dart';
import '../widgets/bos_durum.dart';
import '../widgets/sepet_ikonu.dart';
import '../widgets/urun_karti.dart';

/// Uygulamanın giriş ekranı: yerel banner, kategoriler ve öne çıkan ekipmanlar.
class AnaSayfa extends StatefulWidget {
  const AnaSayfa({
    super.key,
    required this.veriKaynagi,
    required this.sepetYoneticisi,
  });

  final UrunVeriKaynagi veriKaynagi;
  final SepetYoneticisi sepetYoneticisi;

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  late Future<List<Urun>> _urunlerFuture;

  static const List<_KategoriOgesi> _kategoriler = <_KategoriOgesi>[
    _KategoriOgesi(ad: 'Barınma', ikon: Icons.cabin_outlined),
    _KategoriOgesi(ad: 'Uyku', ikon: Icons.bedtime_outlined),
    _KategoriOgesi(ad: 'Aydınlatma', ikon: Icons.flashlight_on_outlined),
    _KategoriOgesi(ad: 'Kamp Mutfağı', ikon: Icons.coffee_outlined),
  ];

  @override
  void initState() {
    super.initState();
    _urunlerFuture = widget.veriKaynagi.urunleriYukle();
  }

  void _yenidenYukle() {
    setState(() {
      _urunlerFuture = widget.veriKaynagi.urunleriYukle();
    });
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rota Kamp'),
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Bir sonraki rotana hazırlan.',
                style: TextStyle(
                  fontSize: 15,
                  color: UygulamaTemasi.ikincilYazi,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              _BannerAlani(
                onKesfetTiklandi: () {
                  Navigator.pushNamed(context, RotaAdlari.urunler);
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Kategoriler',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: UygulamaTemasi.anaYazi,
                ),
              ),
              const SizedBox(height: 12),
              _KategoriBolumu(
                kategoriler: _kategoriler,
                onKategoriSecildi: (String kategori) {
                  Navigator.pushNamed(
                    context,
                    RotaAdlari.urunler,
                    arguments: kategori,
                  );
                },
              ),
              const SizedBox(height: 24),
              Row(
                children: <Widget>[
                  const Expanded(
                    child: Text(
                      'Öne çıkan ekipmanlar',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: UygulamaTemasi.anaYazi,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, RotaAdlari.urunler);
                    },
                    child: const Text('Tüm ürünleri gör'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              FutureBuilder<List<Urun>>(
                future: _urunlerFuture,
                builder:
                    (BuildContext context, AsyncSnapshot<List<Urun>> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (snapshot.hasError) {
                    return BosDurum(
                      ikon: Icons.error_outline,
                      baslik: 'Ürünler yüklenemedi',
                      aciklama: snapshot.error.toString(),
                      butonMetni: 'Tekrar dene',
                      onButonTiklandi: _yenidenYukle,
                    );
                  }

                  final List<Urun> tumUrunler = snapshot.data ?? <Urun>[];
                  final List<Urun> oneCikanlar =
                      tumUrunler.where((Urun u) => u.oneCikan).toList();

                  if (oneCikanlar.isEmpty) {
                    return const BosDurum(
                      ikon: Icons.inventory_2_outlined,
                      baslik: 'Öne çıkan ürün yok',
                      aciklama:
                          'Tüm kataloğu incelemek için ürünler ekranına geçebilirsin.',
                    );
                  }

                  return LayoutBuilder(
                    builder:
                        (BuildContext context, BoxConstraints constraints) {
                      final double genislik = constraints.maxWidth;
                      final int sutunSayisi =
                          genislik < 340 ? 1 : (genislik >= 700 ? 3 : 2);
                      final double kartGenisligi =
                          (genislik - ((sutunSayisi - 1) * 12)) / sutunSayisi;
                      final double yaziOlcegi = MediaQuery.textScalerOf(
                        context,
                      ).scale(1.0).clamp(1.0, 2.0);
                      final double kartYuksekligi =
                          (kartGenisligi / 1.15) + (156 * yaziOlcegi);

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: oneCikanlar.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: sutunSayisi,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: kartYuksekligi,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          final Urun urun = oneCikanlar[index];
                          return UrunKarti(
                            urun: urun,
                            onDetayaGit: () {
                              Navigator.pushNamed(
                                context,
                                RotaAdlari.urunDetay,
                                arguments: urun,
                              );
                            },
                            onSepeteEkle: () => _sepeteEkleVeBildir(urun),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BannerAlani extends StatelessWidget {
  const _BannerAlani({required this.onKesfetTiklandi});

  final VoidCallback onKesfetTiklandi;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Material(
        color: UygulamaTemasi.anaRenk,
        child: InkWell(
          onTap: onKesfetTiklandi,
          child: SizedBox(
            height: 176,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                Image.asset(
                  'assets/images/banner_kamp.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (
                    BuildContext context,
                    Object error,
                    StackTrace? stackTrace,
                  ) {
                    return Container(
                      color: UygulamaTemasi.anaRenk,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.landscape_outlined,
                        size: 56,
                        color: Colors.white54,
                      ),
                    );
                  },
                ),
                // Banner üzerindeki metnin her ekranda okunaklı kalması için koyu geçiş.
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: <Color>[Color(0x2615241D), Color(0xCC15241D)],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        'Kamp ve Doğa Ekipmanları',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Hafta sonu rotaları için temel ekipman seçkisi',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Color(0xFFE7EDE9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _KategoriOgesi {
  const _KategoriOgesi({required this.ad, required this.ikon});

  final String ad;
  final IconData ikon;
}

class _KategoriBolumu extends StatelessWidget {
  const _KategoriBolumu({
    required this.kategoriler,
    required this.onKategoriSecildi,
  });

  final List<_KategoriOgesi> kategoriler;
  final ValueChanged<String> onKategoriSecildi;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double yaziOlcegi = MediaQuery.textScalerOf(context).scale(1.0);
        // Dar ekranda veya büyük yazıda kategori adlarını rahat okunur tut.
        final int sutun = constraints.maxWidth >= 600
            ? 4
            : (constraints.maxWidth < 340 || yaziOlcegi >= 1.3 ? 1 : 2);
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: kategoriler.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: sutun,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 64,
          ),
          itemBuilder: (BuildContext context, int index) {
            final _KategoriOgesi kategori = kategoriler[index];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onKategoriSecildi(kategori.ad),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: UygulamaTemasi.yumusakYesil,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          kategori.ikon,
                          size: 20,
                          color: UygulamaTemasi.anaRenk,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          kategori.ad,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: UygulamaTemasi.anaYazi,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
