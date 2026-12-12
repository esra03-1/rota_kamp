// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../controllers/sepet_yoneticisi.dart';
import '../models/urun.dart';
import '../theme/uygulama_temasi.dart';
import '../uygulama.dart';
import '../utils/fiyat_bicimlendirici.dart';
import '../widgets/bos_durum.dart';
import '../widgets/sepet_ikonu.dart';

/// Named route argümanıyla taşınan ürünün ayrıntılarını gösteren ekran.
class UrunDetaySayfasi extends StatelessWidget {
  const UrunDetaySayfasi({super.key, required this.sepetYoneticisi});

  final SepetYoneticisi sepetYoneticisi;

  void _sepeteEkle(BuildContext context, Urun urun) {
    final SepetIslemSonucu sonuc = sepetYoneticisi.sepeteEkle(urun);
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
    // Route Arguments gerçek RouteSettings.arguments alanından okunur ve doğrulanır.
    final Object? arguman = ModalRoute.of(context)?.settings.arguments;
    if (arguman is! Urun) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ürün Detayı')),
        body: SafeArea(
          child: BosDurum(
            ikon: Icons.info_outline,
            baslik: 'Ürün bilgisi bulunamadı',
            aciklama:
                'Bu ekran geçerli bir ürün seçimi gerektirir. Lütfen katalogdan bir ürün seçerek tekrar deneyin.',
            butonMetni: 'Geri dön',
            onButonTiklandi: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                Navigator.pushReplacementNamed(context, RotaAdlari.anaSayfa);
              }
            },
          ),
        ),
      );
    }

    final Urun urun = arguman;

    return Scaffold(
      appBar: AppBar(
        title: Text(urun.kategori),
        actions: <Widget>[
          SepetIkonu(
            sepetYoneticisi: sepetYoneticisi,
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
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: AspectRatio(
                  aspectRatio: 1.25,
                  child: Container(
                    color: UygulamaTemasi.kartZemin,
                    child: Image.asset(
                      urun.gorselYolu,
                      fit: BoxFit.cover,
                      errorBuilder: (
                        BuildContext context,
                        Object error,
                        StackTrace? stackTrace,
                      ) {
                        return const Center(
                          child: Icon(
                            Icons.terrain_outlined,
                            size: 64,
                            color: UygulamaTemasi.ikincilYazi,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: UygulamaTemasi.yumusakYesil,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  urun.kategori,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: UygulamaTemasi.anaRenk,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                urun.ad,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: UygulamaTemasi.anaYazi,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                kurusBicimlendir(urun.fiyatKurus),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: UygulamaTemasi.anaRenk,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                urun.kisaAciklama,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: UygulamaTemasi.anaYazi,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                urun.aciklama,
                style: const TextStyle(
                  fontSize: 14,
                  color: UygulamaTemasi.ikincilYazi,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Teknik Özellikler',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: UygulamaTemasi.anaYazi,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: urun.ozellikler.entries.map((
                      MapEntry<String, String> ozellik,
                    ) {
                      final bool sonOge =
                          ozellik.key == urun.ozellikler.keys.last;
                      return Column(
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    ozellik.key,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: UygulamaTemasi.ikincilYazi,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    ozellik.value,
                                    textAlign: TextAlign.end,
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
                          if (!sonOge) const Divider(height: 8),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: UygulamaTemasi.kartZemin,
          border: Border(top: BorderSide(color: UygulamaTemasi.sinirRenk)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Demo fiyatı',
                        style: TextStyle(
                          fontSize: 12,
                          color: UygulamaTemasi.ikincilYazi,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        kurusBicimlendir(urun.fiyatKurus),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: UygulamaTemasi.anaYazi,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton.icon(
                  onPressed: () => _sepeteEkle(context, urun),
                  icon: const Icon(Icons.add_shopping_cart, size: 18),
                  label: const Text('Sepete ekle'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
