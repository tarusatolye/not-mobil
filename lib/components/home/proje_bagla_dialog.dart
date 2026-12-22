import 'dart:async';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/projeler.dart';
import 'package:saber/tarus/tarus_bildirim.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_renkler.dart';

class ProjeBaglaDialog extends StatefulWidget {
  const new({
    super.key,
    required this.existingPath,
    required this.unselectNotes,
    this.projelerArayici,
  });

  final String existingPath;
  final void Function() unselectNotes;

  /// Testlerde özel liste döndürmek için
  final Future<List<PusulaProjesi>> Function(String arama)? projelerArayici;

  static Future<void> dialogAc(
    BuildContext context, {
    required String existingPath,
    required void Function() unselectNotes,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => ProjeBaglaDialog(
        existingPath: existingPath,
        unselectNotes: unselectNotes,
      ),
    );
  }

  @override
  State<ProjeBaglaDialog> createState() => _ProjeBaglaDialogState();
}

class _ProjeBaglaDialogState extends State<ProjeBaglaDialog> {
  final TextEditingController _aramaController = TextEditingController();
  List<PusulaProjesi> _projeler = [];
  bool _yukleniyor = true;
  String _aramaMetni = '';
  Timer? _aramaZamanlayici;

  @override
  void initState() {
    super.initState();
    _aramaController.addListener(_aramaMetniDegisti);
    _projeleriYukle();
  }

  @override
  void dispose() {
    _aramaZamanlayici?.cancel();
    _aramaController.dispose();
    super.dispose();
  }

  Future<void> _projeleriYukle([String arama = '']) async {
    setState(() => _yukleniyor = true);
    try {
      final sonuclar = widget.projelerArayici != null
          ? await widget.projelerArayici!(arama)
          : await fetchPusulaProjects(arama: arama);
      if (mounted) {
        setState(() {
          _projeler = sonuclar;
          _yukleniyor = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _yukleniyor = false);
      }
    }
  }

  void _aramaMetniDegisti() {
    final deger = _aramaController.text;
    if (deger.trim().toLowerCase() == _aramaMetni) return;
    setState(() => _aramaMetni = deger.trim().toLowerCase());
    _aramaZamanlayici?.cancel();
    _aramaZamanlayici = Timer(const Duration(milliseconds: 300), () {
      _projeleriYukle(deger.trim());
    });
  }

  Future<void> _projeSec(PusulaProjesi proje) async {
    final etiket = projeEtiketi(proje);
    await projeBagla(
      notYolu: widget.existingPath,
      projeId: proje.id,
      proje: proje,
    );
    _kapat(t.tarus.proje.baglandi(proje: etiket));
  }

  void _kapat(String bildirim) {
    if (!mounted) return;
    final ust = TarusBildirim.of(context);
    Navigator.of(context).pop();
    widget.unselectNotes();
    ust.bildir(bildirim, .basari);
  }

  Future<void> _baglantiyiKaldir() async {
    await projeBagiKaldir(notYolu: widget.existingPath);
    _kapat(t.tarus.proje.bagiKaldirildi);
  }

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final dosyaAdi = p.basename(widget.existingPath);
    final bagliProje = notunProjesi(widget.existingPath);

    final gorunenProjeler = _aramaMetni.isEmpty
        ? _projeler
        : _projeler.where((p) {
            final etiket = projeEtiketi(p).toLowerCase();
            return etiket.contains(_aramaMetni);
          }).toList();

    return TarusDialog(
      title: Text(t.tarus.proje.bagla),
      altBaslik: dosyaAdi,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Mevcut bağlı proje varsa göster
          if (bagliProje != null && bagliProje.isNotEmpty) ...[
            Row(
              spacing: 8,
              children: [
                Icon(TarusIkon.proje, size: 16, color: r.accentText),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.tarus.proje.bagliProje,
                        style: TextStyle(fontSize: 12, color: r.muted),
                      ),
                      Text(
                        bagliProje,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: r.text),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(TarusIkon.sil, size: 16),
                  tooltip: t.tarus.proje.bagiKaldir,
                  onPressed: _baglantiyiKaldir,
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],

          // Arama kutusu
          TarusMetinAlani(
            controller: _aramaController,
            ipucu: t.tarus.proje.aramaYerTutucu,
            focusOrder: const NumericFocusOrder(1),
            textInputAction: TextInputAction.search,
          ),
          const SizedBox(height: 10),

          // Proje listesi
          SizedBox(
            height: 220,
            child: _yukleniyor
                ? const Center(child: TarusMetinCarki())
                : gorunenProjeler.isEmpty
                ? Center(
                    child: Text(
                      t.tarus.proje.bulunamadi,
                      style: TextStyle(fontSize: 12.5, color: r.muted),
                    ),
                  )
                : ListView(
                    children: [
                      for (final p in gorunenProjeler)
                        TarusListeSatiri(
                          ad: projeEtiketi(p),
                          ikon: TarusIkon.proje,
                          secili: projeEtiketi(p) == bagliProje,
                          onTap: () => _projeSec(p),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
