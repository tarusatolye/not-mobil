import 'package:flutter/material.dart';
import 'package:saber/tarus/kategori.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// Not kartlarında kategori: kutusuz ikon ve yazı, kategorinin okunur
/// renginde (STANDARTLAR §9 «Kategorik renkler»).
class KategoriRozeti extends StatelessWidget {
  const new({super.key, this.bilgi, this.filePath})
    : assert(
        bilgi != null || filePath != null,
        'bilgi veya filePath sağlanmalıdır',
      );

  final NotKategoriBilgisi? bilgi;
  final String? filePath;

  @override
  Widget build(BuildContext context) {
    final effectiveBilgi =
        bilgi ??
        (filePath != null
            ? notKategorisiAl(filePath!)
            : const NotKategoriBilgisi(kategori: NotKategorisi.ozel));
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final renk = KategoriRenkleri.renk(effectiveBilgi.kategori, isDark: isDark);
    final yazi = TarusRenkler.of(context).okunur(renk);
    final ikon = kategoriIkonu(effectiveBilgi.kategori);

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Icon(ikon, size: 12, color: yazi),
        Flexible(
          child: Text(
            effectiveBilgi.etiket,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              height: 1.2,
              fontWeight: FontWeight.w600,
              color: yazi,
            ),
          ),
        ),
      ],
    );
  }
}
