import 'package:flutter/material.dart';
import 'package:saber/components/settings/settings_button.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/data/tarus_tema.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// Ayarlar › Görünüm «Tema» satırı: seçili temanın adı, dokununca
/// [TarusTemaSecici] penceresi.
class const TarusTemaSatiri({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: stows.tarusTema,
    builder: (context, kayit, _) => SettingsButton(
      title: t.tarus.ayar.tema,
      deger: TarusTema.coz(kayit).ad,
      icon: TarusIkon.tema,
      onPressed: () => TarusTemaSecici.goster(context),
    ),
  );
}

/// Tema penceresi (kabuk mobil `TemaSecici` ile aynı): ortada, sekiz satır,
/// solda temanın kendi zemini, kartı ve vurgusuyla örnek. Alttan sayfa yok.
class const TarusTemaSecici({super.key}) extends StatelessWidget {
  static Future<void> goster(BuildContext context) => showDialog<void>(
    context: context,
    builder: (_) => const TarusTemaSecici(),
  );

  @override
  Widget build(BuildContext context) {
    final secili = TarusTema.coz(stows.tarusTema.value).id;
    return TarusDialog(
      title: Text(t.tarus.ayar.tema),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final tema in TarusTema.hepsi)
            TarusListeSatiri(
              ad: tema.ad,
              alt: tema.aciklama,
              on: _Ornek(tema.renkler),
              secili: secili == tema.id,
              onTap: () {
                stows.tarusTema.value = tema.id;
                Navigator.of(context).pop();
              },
            ),
        ],
      ),
    );
  }
}

/// 40×30 örnek: solda kart, sağda zemin ve vurgu çizgisi.
class const _Ornek(final TarusRenkler renkler) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 30,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: renkler.bg,
      borderRadius: BorderRadius.circular(8),
    ),
    foregroundDecoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: TarusRenkler.of(context).border),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(child: ColoredBox(color: renkler.card)),
        Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: 14,
              height: 5,
              margin: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                color: renkler.accent,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
