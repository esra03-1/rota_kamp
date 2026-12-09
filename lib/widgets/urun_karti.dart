// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/urun.dart';
import '../theme/uygulama_temasi.dart';
import '../utils/fiyat_bicimlendirici.dart';

/// Katalog ve ana sayfada kullanılan yeniden kullanılabilir ürün kartı.
class UrunKarti extends StatelessWidget {
  const UrunKarti({
    super.key,
    required this.urun,
    required this.onDetayaGit,
    required this.onSepeteEkle,
  });

  final Urun urun;
  final VoidCallback onDetayaGit;
  final VoidCallback onSepeteEkle;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onDetayaGit,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            AspectRatio(
              aspectRatio: 1.15,
              child: Container(
                color: UygulamaTemasi.zeminRenk,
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
                        size: 40,
                        color: UygulamaTemasi.ikincilYazi,
                      ),
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: UygulamaTemasi.yumusakYesil,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        urun.kategori,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: UygulamaTemasi.anaRenk,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      urun.ad,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: UygulamaTemasi.anaYazi,
                        height: 1.25,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            kurusBicimlendir(urun.fiyatKurus),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: UygulamaTemasi.anaRenk,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Tooltip(
                          message: 'Sepete ekle',
                          child: Material(
                            color: UygulamaTemasi.anaRenk,
                            borderRadius: BorderRadius.circular(10),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: onSepeteEkle,
                              child: const SizedBox(
                                width: 34,
                                height: 34,
                                child: Icon(
                                  Icons.add_shopping_cart,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
