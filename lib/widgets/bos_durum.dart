// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/uygulama_temasi.dart';

/// Boş liste, arama sonucu bulunamaması veya hata durumları için ortak görünüm.
class BosDurum extends StatelessWidget {
  const BosDurum({
    super.key,
    required this.ikon,
    required this.baslik,
    required this.aciklama,
    this.butonMetni,
    this.onButonTiklandi,
  });

  final IconData ikon;
  final String baslik;
  final String aciklama;
  final String? butonMetni;
  final VoidCallback? onButonTiklandi;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: UygulamaTemasi.yumusakYesil,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(ikon, size: 36, color: UygulamaTemasi.anaRenk),
              ),
              const SizedBox(height: 16),
              Text(
                baslik,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: UygulamaTemasi.anaYazi,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                aciklama,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: UygulamaTemasi.ikincilYazi,
                  height: 1.4,
                ),
              ),
              if (butonMetni != null && onButonTiklandi != null) ...<Widget>[
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: onButonTiklandi,
                  child: Text(butonMetni!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
