import 'package:flutter/material.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// Ayarlar bölüm başlığı (tarus bölüm etiketi).
class SettingsSubtitle extends StatelessWidget {
  const new({super.key, required this.subtitle});

  final String subtitle;

  @override
  Widget build(BuildContext context) => TarusBolumEtiketi(subtitle);
}

/// Ayarlar grubu (kabuk `HesapBolumu`): tek kartta, aralarında tam genişlikte
/// ince çizgi olan satırlar.
class AyarGrubu extends StatelessWidget {
  const new({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return TarusKart(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, c) in children.indexed) ...[
            if (i > 0) Divider(height: 1, color: r.border2),
            c,
          ],
        ],
      ),
    );
  }
}

/// Ayar/Hesap satırı (kabuk `HesapSatiri`): en az 52, 34 px köşe 10 ikon
/// kutusu, 13/600 başlık, 11 açıklama; sağda değer ve ok ya da [sag].
class const AyarSatiri({
  super.key,
  required final IconData ikon,
  required final String baslik,
  final String? aciklama,

  /// Açıklama yerine özel içerik (ör. depolama çubuğu).
  final Widget? alt,

  /// Sağda soluk değer («Modern Işık»).
  final String? deger,

  /// Değer ve ok yerine özel öğe (anahtar, bölümlü seçici).
  final Widget? sag,
  final VoidCallback? onTap,
  final VoidCallback? onLongPress,

  /// Hesabı sil gibi yıkıcı satır.
  final bool tehlike = false,

  /// Değer varsayılandan farklıysa başlık italik (Saber davranışı).
  final bool degisti = false,

  /// Dokunulan satırda sağda ileri oku.
  final bool ok = true,
}) extends StatelessWidget {
  static const ikonKutusu = 34.0;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return Semantics(
      button: onTap != null && sag == null,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: TarusOlcu.kart,
              vertical: 8,
            ),
            child: Row(
              spacing: 12,
              children: [
                Container(
                  width: ikonKutusu,
                  height: ikonKutusu,
                  decoration: BoxDecoration(
                    color: (tehlike ? r.danger : r.accent).withValues(
                      alpha: 0x12 / 0xFF,
                    ),
                    borderRadius: BorderRadius.circular(TarusOlcu.rMd),
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 100),
                    child: Icon(
                      ikon,
                      key: ValueKey(ikon),
                      size: 16,
                      color: tehlike ? r.dangerText : r.accentText,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        baslik,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.25,
                          fontWeight: FontWeight.w600,
                          fontStyle: degisti ? FontStyle.italic : null,
                          color: tehlike ? r.dangerText : r.text,
                        ),
                      ),
                      if (alt != null)
                        alt!
                      else if (aciklama != null && aciklama!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 1),
                          child: Text(
                            aciklama!,
                            style: TextStyle(
                              fontSize: 11,
                              height: 1.3,
                              color: r.muted,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (sag != null)
                  sag!
                else ...[
                  if (deger != null)
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * 0.4,
                      ),
                      child: Text(
                        deger!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.5, color: r.muted2),
                      ),
                    ),
                  if (ok && onTap != null)
                    Icon(TarusIkon.ileri, size: 15, color: r.muted),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
