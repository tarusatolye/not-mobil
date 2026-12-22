import 'dart:async';

import 'package:flutter/material.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

enum TarusBildirimTuru { basari, hata, uyari, bilgi }

/// Kısa bildirim (kabuk `Notice`): ekranın üstünden iner, 2,6 saniye durur ve
/// kendiliğinden kapanır; X ile hemen kapanır. Alttan bildirim yok.
///
/// Pencere ya da sayfa kapanacaksa bağlam kaybolmadan [TarusBildirim.of] ile
/// alınır, iş bitince [bildir] çağrılır.
class TarusBildirim {
  new of(BuildContext context)
    : _katman = Overlay.of(context, rootOverlay: true);

  final OverlayState _katman;

  static const sure = Duration(milliseconds: 2600);

  static OverlayEntry? _acik;

  static void goster(
    BuildContext context,
    String metin, [
    TarusBildirimTuru tur = .bilgi,
  ]) => TarusBildirim.of(context).bildir(metin, tur);

  void bildir(String metin, [TarusBildirimTuru tur = .bilgi]) {
    if (!_katman.mounted) return;
    _kaldir(_acik);
    late final OverlayEntry giris;
    giris = OverlayEntry(
      builder: (_) => TarusBildirimKutusu(
        metin: metin,
        tur: tur,
        kapandi: () => _kaldir(giris),
      ),
    );
    _acik = giris;
    _katman.insert(giris);
  }

  static void _kaldir(OverlayEntry? giris) {
    if (giris == null || giris != _acik) return;
    _acik = null;
    giris
      ..remove()
      ..dispose();
  }
}

/// [TarusBildirim]in ekrandaki kutusu.
class TarusBildirimKutusu extends StatefulWidget {
  const new({
    super.key,
    required this.metin,
    required this.tur,
    required this.kapandi,
  });

  final String metin;
  final TarusBildirimTuru tur;
  final VoidCallback kapandi;

  @override
  State<TarusBildirimKutusu> createState() => _TarusBildirimKutusuState();
}

class _TarusBildirimKutusuState extends State<TarusBildirimKutusu>
    with SingleTickerProviderStateMixin {
  late final _hareket = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    reverseDuration: const Duration(milliseconds: 200),
  );
  late final Timer _zaman;

  @override
  void initState() {
    super.initState();
    _hareket.forward();
    _zaman = Timer(TarusBildirim.sure, _kapat);
  }

  Future<void> _kapat() async {
    _zaman.cancel();
    await _hareket.reverse().orCancel.then<void>(
      (_) => widget.kapandi(),
      onError: (_) {},
    );
  }

  @override
  void dispose() {
    _zaman.cancel();
    _hareket.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final (ikon, renk) = switch (widget.tur) {
      .basari => (TarusIkon.seciliDaire, r.successText),
      .hata => (TarusIkon.hata, r.dangerText),
      .uyari => (TarusIkon.uyari, r.warningText),
      .bilgi => (TarusIkon.hakkinda, r.accentText),
    };
    final koyu = Theme.brightnessOf(context) == Brightness.dark;
    return Positioned(
      top: MediaQuery.paddingOf(context).top + TarusOlcu.aralik,
      left: 16,
      right: 16,
      child: AnimatedBuilder(
        animation: _hareket,
        builder: (context, cocuk) => Transform.translate(
          offset: Offset(
            0,
            -140 * (1 - Curves.easeOutCubic.transform(_hareket.value)),
          ),
          child: cocuk,
        ),
        child: Semantics(
          container: true,
          liveRegion: true,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: r.modalBg,
              borderRadius: BorderRadius.circular(TarusOlcu.rKart),
              border: Border.all(color: r.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: koyu ? 0.3 : 0.16),
                  offset: const Offset(0, 6),
                  blurRadius: 14,
                ),
              ],
            ),
            child: Material(
              type: MaterialType.transparency,
              child: Padding(
                padding: const EdgeInsets.only(left: 14),
                child: Row(
                  children: [
                    Icon(ikon, size: 18, color: renk),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          widget.metin,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            height: 18 / 13,
                            color: r.text,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(TarusIkon.kapat, size: 15),
                      color: r.muted2,
                      tooltip: MaterialLocalizations.of(context)
                          .closeButtonTooltip,
                      onPressed: _kapat,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
