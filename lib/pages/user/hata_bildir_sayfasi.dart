import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:saber/data/nextcloud/hata_bildir.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/tarus_bildirim.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// Hata bildir ekranı (kabuk mobil `screens/HataBildirScreen`): tür, başlık,
/// açıklama, isteğe bağlı ekran görüntüsü ve kayda eklenen bilgi satırı.
/// Kayıt sistem.tarus.tr Hata Panosu'nda `not.tarus.tr` altında görünür.
class HataBildirSayfasi extends StatefulWidget {
  const new({
    super.key,
    this.modul = 'Not Mobil',
    @visibleForTesting this.httpClient,
  });

  /// Bildirimin açıldığı ekran (Pusula'da "modül").
  final String modul;

  final http.Client? httpClient;

  @override
  State<HataBildirSayfasi> createState() => _HataBildirSayfasiState();
}

class _HataBildirSayfasiState extends State<HataBildirSayfasi> {
  final _baslik = TextEditingController();
  final _aciklama = TextEditingController();
  var _tur = HataBildirTuru.hata;
  var _cihaz = const HataBildirCihazi();
  Uint8List? _goruntu;
  var _goruntuTuru = 'image/png';
  var _gonderiliyor = false;

  @override
  void initState() {
    super.initState();
    HataBildirCihazi.oku().then((c) {
      if (mounted) setState(() => _cihaz = c);
    });
  }

  @override
  void dispose() {
    _baslik.dispose();
    _aciklama.dispose();
    super.dispose();
  }

  Future<void> _goruntuSec() async {
    final ust = TarusBildirim.of(context);
    try {
      final dosya = await FilePicker.pickFile(
        type: FileType.image,
        compressionQuality: 60,
      );
      final yol = dosya?.path;
      if (yol == null) return;
      final veri = await File(yol).readAsBytes();
      final uzanti = (dosya!.extension ?? 'png').toLowerCase();
      if (!mounted) return;
      setState(() {
        _goruntu = veri;
        _goruntuTuru = uzanti == 'jpg' || uzanti == 'jpeg'
            ? 'image/jpeg'
            : 'image/$uzanti';
      });
    } on Exception {
      ust.bildir(t.tarus.hataBildirimi.goruntuEklenemedi, .hata);
    }
  }

  bool get _gecerli =>
      _baslik.text.trim().isNotEmpty && _aciklama.text.trim().isNotEmpty;

  Future<void> _gonder() async {
    final ust = TarusBildirim.of(context);
    final m = t.tarus.hataBildirimi;
    setState(() => _gonderiliyor = true);
    try {
      await HataBildir.gonder(
        baslik: _baslik.text,
        aciklama: _aciklama.text,
        tur: _tur,
        modul: widget.modul,
        cihaz: _cihaz,
        goruntu: _goruntu,
        goruntuTuru: _goruntuTuru,
        httpClient: widget.httpClient,
      );
      ust.bildir(switch (_tur) {
        .hata => m.hataGonderildi,
        .fikir => m.fikirGonderildi,
        .diger => m.gonderildi,
      }, .basari);
      if (mounted) Navigator.of(context).pop();
    } on HataBildirHatasi catch (e) {
      ust.bildir(e.mesaj, .hata);
    } finally {
      if (mounted) setState(() => _gonderiliyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final m = t.tarus.hataBildirimi;
    final bagli = HataBildir.bagliMi;
    const aralik = SizedBox(height: 16);

    Widget etiket(String metin) => Padding(
      padding: const .only(bottom: 7),
      child: Text(
        metin,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: r.muted2,
        ),
      ),
    );

    OutlineInputBorder kenar(Color renk, [double kalinlik = 1]) =>
        OutlineInputBorder(
          borderRadius: const .all(.circular(TarusOlcu.rHap)),
          borderSide: BorderSide(color: renk, width: kalinlik),
        );
    // Satır 21: tek satırlık kutu 21 + 2 × 13,5 = 48, çok satırlık
    // 6 × 21 + 2 × 12 = 150 çizilir.
    const satir = 21 / 16;
    final alanYazisi = TextStyle(fontSize: 16, height: satir, color: r.text);
    InputDecoration alan(String ornek, double dikey) => InputDecoration(
      hintText: ornek,
      hintStyle: TextStyle(fontSize: 16, height: satir, color: r.muted),
      isDense: true,
      counterText: '',
      contentPadding: .symmetric(horizontal: 12, vertical: dikey),
      border: kenar(r.border),
      enabledBorder: kenar(r.border),
      focusedBorder: kenar(r.accent, 1.5),
    );

    return Scaffold(
      appBar: TarusUstCubuk(baslik: t.tarus.hataBildir),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const .fromLTRB(16, 16, 16, 40),
            children: [
              if (!bagli) ...[
                Row(
                  crossAxisAlignment: .start,
                  spacing: 10,
                  children: [
                    Icon(TarusIkon.uyari, size: 18, color: r.warningText),
                    Expanded(
                      child: Text(
                        m.onceBaglan,
                        style: TextStyle(
                          fontSize: 13,
                          color: r.warningText,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
                aralik,
              ],
              Row(
                spacing: 10,
                children: [
                  for (final (tur, ad, ikon, renk) in [
                    (
                      HataBildirTuru.hata,
                      m.turHata,
                      TarusIkon.hataBildir,
                      r.danger,
                    ),
                    (
                      HataBildirTuru.fikir,
                      m.turFikir,
                      TarusIkon.fikir,
                      r.warning,
                    ),
                    (HataBildirTuru.diger, m.turDiger, TarusIkon.mesaj, r.info),
                  ])
                    Expanded(
                      child: _TurDugmesi(
                        etiket: ad,
                        ikon: ikon,
                        renk: renk,
                        secili: _tur == tur,
                        onTap: () => setState(() => _tur = tur),
                      ),
                    ),
                ],
              ),
              aralik,
              etiket(m.baslik),
              TextField(
                controller: _baslik,
                maxLength: 120,
                textInputAction: TextInputAction.next,
                onChanged: (_) => setState(() {}),
                style: alanYazisi,
                decoration: alan(switch (_tur) {
                  .hata => m.baslikHata,
                  .fikir => m.baslikFikir,
                  .diger => m.baslikGenel,
                }, 13.5),
              ),
              aralik,
              etiket(_tur == .hata ? m.aciklamaHata : m.aciklama),
              TextField(
                controller: _aciklama,
                minLines: 6,
                maxLines: null,
                onChanged: (_) => setState(() {}),
                style: alanYazisi,
                decoration: alan(switch (_tur) {
                  .hata => m.ornekHata,
                  .fikir => m.ornekFikir,
                  .diger => m.ornekGenel,
                }, 12),
              ),
              aralik,
              etiket(m.goruntu),
              if (_goruntu != null)
                Align(
                  alignment: .centerLeft,
                  child: _GoruntuOnizleme(
                    veri: _goruntu!,
                    onKaldir: () => setState(() => _goruntu = null),
                  ),
                )
              else
                OutlinedButton.icon(
                  onPressed: _goruntuSec,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const .fromHeight(TarusOlcu.birincilDugme),
                    tapTargetSize: .shrinkWrap,
                    backgroundColor: Colors.transparent,
                    foregroundColor: r.text,
                    side: BorderSide(color: r.border),
                    textStyle: _dugmeYazisi(context, 13.5, FontWeight.w600),
                  ),
                  icon: Icon(TarusIkon.gorsel, size: 16, color: r.muted2),
                  label: Text(m.goruntuEkle),
                ),
              aralik,
              Text(
                m.kayda(bilgi: _cihaz.satir(widget.modul)),
                style: TextStyle(fontSize: 11.5, color: r.muted),
              ),
              aralik,
              Opacity(
                opacity: bagli && _gecerli && !_gonderiliyor ? 1 : 0.5,
                child: FilledButton.icon(
                  onPressed: bagli && _gecerli && !_gonderiliyor
                      ? _gonder
                      : null,
                  style: FilledButton.styleFrom(
                    minimumSize: const .fromHeight(TarusOlcu.birincilDugme),
                    tapTargetSize: .shrinkWrap,
                    disabledBackgroundColor: r.actionPrimary,
                    disabledForegroundColor: Colors.white,
                    textStyle: _dugmeYazisi(context, 14, FontWeight.w700),
                  ),
                  icon: _gonderiliyor
                      ? const TarusMetinCarki()
                      : const Icon(TarusIkon.gonder, size: 16),
                  label: Text(m.gonder),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static TextStyle _dugmeYazisi(
    BuildContext context,
    double boyut,
    FontWeight agirlik,
  ) =>
      TextTheme.of(context).labelLarge!
          .copyWith(fontSize: boyut, fontWeight: agirlik);
}

/// Tür seçeneği (kabuk `secenek`): 48 yükseklik, köşe 14; seçiliyken türün
/// rengi kenarda, ikonda ve %10 zeminde.
class const _TurDugmesi({
  required final String etiket,
  required final IconData ikon,
  required final Color renk,
  required final bool secili,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    const kose = BorderRadius.all(Radius.circular(TarusOlcu.rHap));
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: secili,
      child: Material(
        color: secili ? renk.withValues(alpha: 0x1a / 0xFF) : r.card,
        shape: RoundedRectangleBorder(
          borderRadius: kose,
          side: BorderSide(color: secili ? renk : r.border),
        ),
        child: InkWell(
          borderRadius: kose,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: TarusOlcu.birincilDugme,
            ),
            child: Row(
              mainAxisAlignment: .center,
              spacing: 8,
              children: [
                Icon(ikon, size: 16, color: secili ? renk : r.muted2),
                Flexible(
                  child: Text(
                    etiket,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: secili ? r.text : r.muted2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Eklenen ekran görüntüsü: 120×200, sağ üstte kaldır düğmesi.
class const _GoruntuOnizleme({
  required final Uint8List veri,
  required final VoidCallback onKaldir,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    const kose = BorderRadius.all(Radius.circular(TarusOlcu.rLg));
    return Stack(
      children: [
        Container(
          width: 120,
          height: 200,
          foregroundDecoration: BoxDecoration(
            borderRadius: kose,
            border: Border.all(color: r.border),
          ),
          child: ClipRRect(
            borderRadius: kose,
            child: Image.memory(veri, fit: .cover),
          ),
        ),
        // Çizilen daire 28, dokunma alanı 40.
        Positioned(
          top: 0,
          right: 0,
          child: IconButton(
            tooltip: t.tarus.hataBildirimi.goruntuKaldir,
            onPressed: onKaldir,
            icon: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: .circle,
                color: r.modalBg,
                border: Border.all(color: r.border),
              ),
              child: Icon(TarusIkon.kapat, size: 14, color: r.text),
            ),
            style: IconButton.styleFrom(tapTargetSize: .shrinkWrap),
          ),
        ),
      ],
    );
  }
}
