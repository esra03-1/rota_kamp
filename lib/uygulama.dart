// PDF yönergesi gereği ekstra paket eklenmeden SDK içi material.dart kullanılır.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'controllers/sepet_yoneticisi.dart';
import 'data/urun_veri_kaynagi.dart';
import 'screens/ana_sayfa.dart';
import 'screens/sepet_sayfasi.dart';
import 'screens/urun_detay_sayfasi.dart';
import 'screens/urun_listesi_sayfasi.dart';
import 'theme/uygulama_temasi.dart';
import 'widgets/bos_durum.dart';

/// Uygulamada kullanılan named route sabitleri.
class RotaAdlari {
  RotaAdlari._();

  static const String anaSayfa = '/';
  static const String urunler = '/urunler';
  static const String urunDetay = '/urun-detay';
  static const String sepet = '/sepet';
}

/// Uygulamanın kök widget'ı: ortak sepet yöneticisinin sahibi ve rota dağıtıcısı.
class RotaKampUygulamasi extends StatefulWidget {
  const RotaKampUygulamasi({super.key, this.veriKaynagi, this.sepetYoneticisi});

  final UrunVeriKaynagi? veriKaynagi;
  final SepetYoneticisi? sepetYoneticisi;

  @override
  State<RotaKampUygulamasi> createState() => _RotaKampUygulamasiState();
}

class _RotaKampUygulamasiState extends State<RotaKampUygulamasi> {
  late final UrunVeriKaynagi _veriKaynagi;
  late final SepetYoneticisi _sepetYoneticisi;
  late final bool _sepetiBizOlusturduk;

  @override
  void initState() {
    super.initState();
    _veriKaynagi = widget.veriKaynagi ?? UrunVeriKaynagi();
    if (widget.sepetYoneticisi != null) {
      _sepetYoneticisi = widget.sepetYoneticisi!;
      _sepetiBizOlusturduk = false;
    } else {
      _sepetYoneticisi = SepetYoneticisi();
      _sepetiBizOlusturduk = true;
    }
  }

  @override
  void dispose() {
    if (_sepetiBizOlusturduk) {
      _sepetYoneticisi.dispose();
    }
    super.dispose();
  }

  Route<void> _rotaOlustur(RouteSettings settings) {
    switch (settings.name) {
      case RotaAdlari.anaSayfa:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (BuildContext context) => AnaSayfa(
            veriKaynagi: _veriKaynagi,
            sepetYoneticisi: _sepetYoneticisi,
          ),
        );
      case RotaAdlari.urunler:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (BuildContext context) => UrunListesiSayfasi(
            veriKaynagi: _veriKaynagi,
            sepetYoneticisi: _sepetYoneticisi,
          ),
        );
      case RotaAdlari.urunDetay:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (BuildContext context) =>
              UrunDetaySayfasi(sepetYoneticisi: _sepetYoneticisi),
        );
      case RotaAdlari.sepet:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (BuildContext context) =>
              SepetSayfasi(sepetYoneticisi: _sepetYoneticisi),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (BuildContext context) => Scaffold(
            appBar: AppBar(title: const Text('Sayfa Bulunamadı')),
            body: SafeArea(
              child: BosDurum(
                ikon: Icons.explore_off_outlined,
                baslik: 'İstenen sayfa bulunamadı',
                aciklama:
                    'Aradığın rota (${settings.name ?? 'bilinmeyen'}) uygulamada tanımlı değil.',
                butonMetni: 'Ana sayfaya dön',
                onButonTiklandi: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    RotaAdlari.anaSayfa,
                    (Route<dynamic> route) => false,
                  );
                },
              ),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rota Kamp',
      debugShowCheckedModeBanner: false,
      theme: UygulamaTemasi.olustur(),
      initialRoute: RotaAdlari.anaSayfa,
      onGenerateRoute: _rotaOlustur,
    );
  }
}
