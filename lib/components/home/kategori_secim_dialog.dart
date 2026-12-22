import 'package:flutter/material.dart';
import 'package:saber/components/home/proje_bagla_dialog.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/kategori.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// Notun kategorisini (Özel / Şirket İçi / Proje) belirleme diyaloğu
/// (Web `HomeDashboard.tsx` kategori modalı karşılığı).
class KategoriSecimDialog extends StatefulWidget {
  const new({super.key, required this.filePath, this.onSaved});

  final String filePath;
  final VoidCallback? onSaved;

  @override
  State<KategoriSecimDialog> createState() => _KategoriSecimDialogState();
}

class _KategoriSecimDialogState extends State<KategoriSecimDialog> {
  late NotKategorisi _seciliKategori;
  late final String? _mevcutProje;
  bool _kaydediliyor = false;

  @override
  void initState() {
    super.initState();
    final mevcut = notKategorisiAl(widget.filePath);
    _seciliKategori = mevcut.kategori;
    _mevcutProje = mevcut.projeAdi;
  }

  String get _notAdi {
    final temiz = kanonikNotYolu(widget.filePath);
    final idx = temiz.lastIndexOf('/');
    return idx >= 0 ? temiz.substring(idx + 1) : temiz;
  }

  Future<void> _kaydet() async {
    // Proje kategorisi Pusula projesi seçmeyi gerektirir (sunucu projeId ister):
    // proje seçiciye geçilir, bağ orada kurulur.
    if (_seciliKategori == NotKategorisi.proje) {
      final gezgin = Navigator.of(context);
      gezgin.pop();
      await ProjeBaglaDialog.dialogAc(
        gezgin.context,
        existingPath: widget.filePath,
        unselectNotes: widget.onSaved ?? () {},
      );
      return;
    }

    setState(() => _kaydediliyor = true);

    await kategoriDegistir(notYolu: widget.filePath, kategori: _seciliKategori);

    if (mounted) {
      Navigator.of(context).pop();
      widget.onSaved?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final k = t.tarus.kategori;

    return TarusDialog(
      title: Text(k.belirle),
      altBaslik: _notAdi,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          for (final kategori in NotKategorisi.values)
            TarusSecenekSatiri(
              ad: kategori.etiket,
              ikon: kategoriIkonu(kategori),
              secili: _seciliKategori == kategori,
              onTap: () => setState(() => _seciliKategori = kategori),
            ),
          if (_seciliKategori == NotKategorisi.proje)
            Text(
              _mevcutProje?.isNotEmpty ?? false
                  ? k.bagliProje(proje: _mevcutProje!)
                  : k.projeyeBagla,
              style: TextStyle(fontSize: 12, height: 16 / 12, color: r.muted),
            ),
        ],
      ),
      actions: [
        TarusDialogDugmesi(
          onPressed: _kaydediliyor ? null : () => Navigator.of(context).pop(),
          isCancelAction: true,
          child: Text(t.tarus.vazgec),
        ),
        TarusDialogDugmesi(
          onPressed: _kaydediliyor ? null : _kaydet,
          isDefaultAction: true,
          child: Text(
            _kaydediliyor
                ? k.kaydediliyor
                : _seciliKategori == NotKategorisi.proje
                ? k.projeSec
                : k.kaydet,
          ),
        ),
      ],
    );
  }
}
