// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../controllers/sepet_yoneticisi.dart';
import '../theme/uygulama_temasi.dart';

/// AppBar üzerinde toplam ürün adedini rozetle gösteren ortak sepet butonu.
class SepetIkonu extends StatelessWidget {
  const SepetIkonu({
    super.key,
    required this.sepetYoneticisi,
    required this.onTap,
  });

  final SepetYoneticisi sepetYoneticisi;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: sepetYoneticisi,
      builder: (BuildContext context, Widget? child) {
        final int toplamAdet = sepetYoneticisi.toplamAdet;
        return IconButton(
          tooltip: 'Sepet',
          onPressed: onTap,
          icon: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              const Icon(Icons.shopping_bag_outlined, size: 26),
              if (toplamAdet > 0)
                Positioned(
                  right: -6,
                  top: -6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    decoration: BoxDecoration(
                      color: UygulamaTemasi.vurguRenk,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: UygulamaTemasi.zeminRenk,
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      toplamAdet > 99 ? '99+' : '$toplamAdet',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
