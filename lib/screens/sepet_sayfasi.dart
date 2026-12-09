// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../controllers/sepet_yoneticisi.dart';
import '../models/sepet_ogesi.dart';
import '../theme/uygulama_temasi.dart';
import '../uygulama.dart';
import '../utils/fiyat_bicimlendirici.dart';
import '../widgets/bos_durum.dart';

/// ListView.builder ile sepet satırlarını ve deneme alışveriş akışını sunan ekran.
class SepetSayfasi extends StatelessWidget {
  const SepetSayfasi({super.key, required this.sepetYoneticisi});

  final SepetYoneticisi sepetYoneticisi;

  Future<void> _temizlemeOnayiGoster(BuildContext context) async {
    final bool? onaylandi = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Sepeti temizle'),
          content: const Text(
            'Sepetteki tüm ürünler kaldırılacak. Devam etmek istiyor musun?',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Temizle'),
            ),
          ],
        );
      },
    );

    if (onaylandi == true) {
      sepetYoneticisi.sepetiTemizle();
    }
  }

  Future<void> _alisverisiSimuleEt(BuildContext context) async {
    final bool? onaylandi = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Deneme Alışverişi'),
          content: const Text(
            'Bu bir eğitim projesidir; gerçek sipariş veya ödeme işlemi yapılmaz. '
            'Onayladığında deneme sepeti boşaltılacaktır.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Onayla'),
            ),
          ],
        );
      },
    );

    if (onaylandi == true && context.mounted) {
      sepetYoneticisi.sepetiTemizle();
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Deneme alışverişi tamamlandı, sepet sıfırlandı.'),
          ),
        );
    }
  }

  void _adetArtir(BuildContext context, int urunId) {
    final SepetIslemSonucu sonuc = sepetYoneticisi.adetArtir(urunId);
    if (sonuc == SepetIslemSonucu.maksimumSinir) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Bir üründen en fazla 99 adet eklenebilir.'),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: sepetYoneticisi,
      builder: (BuildContext context, Widget? child) {
        final List<SepetOgesi> ogeler = sepetYoneticisi.ogeler;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Sepetim'),
            actions: <Widget>[
              if (!sepetYoneticisi.bosMu)
                TextButton(
                  onPressed: () => _temizlemeOnayiGoster(context),
                  child: const Text('Sepeti temizle'),
                ),
            ],
          ),
          body: SafeArea(
            child: sepetYoneticisi.bosMu
                ? BosDurum(
                    ikon: Icons.shopping_bag_outlined,
                    baslik: 'Sepetin henüz boş',
                    aciklama:
                        'Kamp ekipmanlarını inceleyip deneme sepetine ürün ekleyebilirsin.',
                    butonMetni: 'Ürünleri keşfet',
                    onButonTiklandi: () {
                      Navigator.pushNamed(context, RotaAdlari.urunler);
                    },
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    itemCount: ogeler.length,
                    itemBuilder: (BuildContext context, int index) {
                      final SepetOgesi oge = ogeler[index];
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index == ogeler.length - 1 ? 0 : 12,
                        ),
                        child: _SepetSatiri(
                          oge: oge,
                          onArtir: () => _adetArtir(context, oge.urun.id),
                          onAzalt: oge.adet > SepetYoneticisi.minAdet
                              ? () => sepetYoneticisi.adetAzalt(oge.urun.id)
                              : null,
                          onKaldir: () =>
                              sepetYoneticisi.urunuKaldir(oge.urun.id),
                          onDetayaGit: () {
                            Navigator.pushNamed(
                              context,
                              RotaAdlari.urunDetay,
                              arguments: oge.urun,
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
          bottomNavigationBar: sepetYoneticisi.bosMu
              ? null
              : Container(
                  decoration: const BoxDecoration(
                    color: UygulamaTemasi.kartZemin,
                    border: Border(
                      top: BorderSide(color: UygulamaTemasi.sinirRenk),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  'Toplam (${sepetYoneticisi.toplamAdet} ürün)',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: UygulamaTemasi.ikincilYazi,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Text(
                                kurusBicimlendir(
                                  sepetYoneticisi.toplamFiyatKurus,
                                ),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: UygulamaTemasi.anaYazi,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: () => _alisverisiSimuleEt(context),
                            child: const Text('Alışverişi simüle et'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }
}

class _SepetSatiri extends StatelessWidget {
  const _SepetSatiri({
    required this.oge,
    required this.onArtir,
    required this.onAzalt,
    required this.onKaldir,
    required this.onDetayaGit,
  });

  final SepetOgesi oge;
  final VoidCallback onArtir;
  final VoidCallback? onAzalt;
  final VoidCallback onKaldir;
  final VoidCallback onDetayaGit;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            GestureDetector(
              onTap: onDetayaGit,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 76,
                  height: 76,
                  color: UygulamaTemasi.zeminRenk,
                  child: Image.asset(
                    oge.urun.gorselYolu,
                    fit: BoxFit.cover,
                    errorBuilder: (
                      BuildContext context,
                      Object error,
                      StackTrace? stackTrace,
                    ) {
                      return const Icon(
                        Icons.terrain_outlined,
                        color: UygulamaTemasi.ikincilYazi,
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: GestureDetector(
                          onTap: onDetayaGit,
                          child: Text(
                            oge.urun.ad,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: UygulamaTemasi.anaYazi,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Ürünü kaldır',
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        onPressed: onKaldir,
                        icon: const Icon(
                          Icons.delete_outline,
                          size: 20,
                          color: UygulamaTemasi.ikincilYazi,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Birim: ${kurusBicimlendir(oge.urun.fiyatKurus)}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: UygulamaTemasi.ikincilYazi,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      Container(
                        decoration: BoxDecoration(
                          color: UygulamaTemasi.zeminRenk,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: UygulamaTemasi.sinirRenk),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            IconButton(
                              tooltip: 'Adeti azalt',
                              visualDensity: VisualDensity.compact,
                              onPressed: onAzalt,
                              icon: const Icon(Icons.remove, size: 18),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                              ),
                              child: Text(
                                '${oge.adet}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: UygulamaTemasi.anaYazi,
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: 'Adeti artır',
                              visualDensity: VisualDensity.compact,
                              onPressed: onArtir,
                              icon: const Icon(Icons.add, size: 18),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        kurusBicimlendir(oge.satirToplamiKurus),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: UygulamaTemasi.anaRenk,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
