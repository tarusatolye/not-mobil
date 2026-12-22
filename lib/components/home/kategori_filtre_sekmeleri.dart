import 'package:flutter/material.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/kategori.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_olcu.dart';

/// Notlar listesinde kategorilere göre süzme yapan sekme çubuğu
/// (STANDARTLAR-MOBIL.md §7 «Sayfa Sekmeleri / Segmented Control»).
class KategoriFiltreSekmeleri extends StatelessWidget {
  const new({
    super.key,
    required this.seciliKategori,
    required this.onKategoriDegisti,
    required this.toplamSayi,
    required this.ozelSayisi,
    required this.sirketSayisi,
    required this.projeSayisi,
  });

  final NotKategorisi? seciliKategori;
  final ValueChanged<NotKategorisi?> onKategoriDegisti;
  final int toplamSayi;
  final int ozelSayisi;
  final int sirketSayisi;
  final int projeSayisi;

  @override
  Widget build(BuildContext context) {
    final sekmeler = <(NotKategorisi?, String, int)>[
      (null, t.tarus.kategori.tumu, toplamSayi),
      (NotKategorisi.ozel, NotKategorisi.ozel.etiket, ozelSayisi),
      (NotKategorisi.sirket, NotKategorisi.sirket.etiket, sirketSayisi),
      (NotKategorisi.proje, NotKategorisi.proje.etiket, projeSayisi),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: TarusOlcu.sayfaYatay,
        vertical: 6,
      ),
      child: Row(
        spacing: 8,
        children: [
          for (final (kategori, baslik, sayi) in sekmeler)
            TarusSuzgec(
              etiket: '$baslik $sayi',
              secili: seciliKategori == kategori,
              onTap: () => onKategoriDegisti(kategori),
            ),
        ],
      ),
    );
  }
}
