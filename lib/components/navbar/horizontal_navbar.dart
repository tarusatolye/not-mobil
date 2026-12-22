import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:saber/components/home/new_note_button.dart';
import 'package:saber/components/navbar/responsive_navbar.dart';
import 'package:saber/data/routes.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// Telefonda yüzen alt çubuk; ölçü ve düzen kabuk mobil `AltCubuk` ile aynı:
/// Hızlı Bakış, Notlar, ortada «Ekle» (yeni not), Beyaz tahta, Ayarlar.
/// Çubuğun dışına taşan düğme yok (STANDARTLAR-MOBIL §14).
class const HorizontalNavbar({
  super.key,
  final int selectedIndex = 0,
  final ValueChanged<int>? onDestinationSelected,

  /// «Ekle» ile oluşturulan notun klasörü (Notlar sekmesindeki konum).
  final String? klasor,
}) extends StatelessWidget {
  /// Çubuğun kendi yüksekliği (dış boşluk hariç): kenarlık 2, çubuk dolgusu
  /// 12, sekme dolgusu 16, simge 21, ara 3, etiket 12.
  static const yukseklik = 66.0;

  /// Seçili zeminin en çok genişliği: sekme sayısı değişse de aynı kalır.
  static const hucreGenisligi = 68.0;

  /// Çubuğun altındaki boşluk (kabuk `altCubukAltBosluk`): çubuk, ev çubuğu
  /// alanına biner; Android'de üç düğmeli gezinme (inset > 32) örtülmez.
  static double altBosluk(double inset, TargetPlatform platform) {
    if (platform == TargetPlatform.android) {
      return inset > 32 ? inset : math.max(inset - 12, 8);
    }
    return math.max(inset - 18, 8);
  }

  /// İçeriğin alt çubuğun altında kalmaması için ekranın altında
  /// (güvenli alan hariç) bırakılacak yükseklik.
  static double clearanceHeightOf(BuildContext context) {
    if (ResponsiveNavbar.isLargeScreen) return 0;
    MediaQuery.sizeOf(context); // boyut değişince yeniden hesapla
    final inset = MediaQuery.paddingOf(context).bottom;
    return TarusOlcu.altCubukAralik +
        yukseklik +
        altBosluk(inset, Theme.of(context).platform) -
        inset +
        TarusOlcu.aralik;
  }

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final routes = HomeRoutes.routes;
    final acik = Theme.brightnessOf(context) == Brightness.light;

    Widget hucre(Widget cocuk) => Expanded(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: hucreGenisligi),
          child: SizedBox.expand(child: cocuk),
        ),
      ),
    );
    Widget sekme(int i) => hucre(
      _Sekme(
        route: routes[i],
        secili: i == selectedIndex,
        onTap: () => onDestinationSelected?.call(i),
      ),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        TarusOlcu.sayfaYatay,
        TarusOlcu.altCubukAralik,
        TarusOlcu.sayfaYatay,
        altBosluk(
          MediaQuery.paddingOf(context).bottom,
          Theme.of(context).platform,
        ),
      ),
      child: Container(
        height: yukseklik,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: r.barBg,
          borderRadius: BorderRadius.circular(TarusOlcu.rAltCubuk),
          border: Border.all(color: r.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: acik ? 0.10 : 0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Semantics(
          explicitChildNodes: true,
          container: true,
          child: Row(
            children: [
              sekme(0),
              sekme(1),
              hucre(YeniNotDugmesi(klasor: klasor)),
              sekme(2),
              sekme(3),
            ],
          ),
        ),
      ),
    );
  }
}

class const _Sekme({
  required final HomeRoute route,
  required final bool secili,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final renk = secili ? r.accentText : r.muted;
    final radius = BorderRadius.circular(22);
    return MergeSemantics(
      child: Semantics(
        selected: secili,
        button: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: secili ? null : onTap,
            borderRadius: radius,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              decoration: BoxDecoration(
                // Pusula Mobil: `${accent}18`
                color: secili
                    ? r.accent.withValues(alpha: 0x18 / 0xFF)
                    : Colors.transparent,
                borderRadius: radius,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(route.ikon, size: 21, color: renk),
                  const SizedBox(height: 3),
                  Text(
                    route.label,
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.2,
                      fontWeight: secili ? FontWeight.w700 : FontWeight.w500,
                      color: renk,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
