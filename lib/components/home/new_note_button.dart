import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:saber/data/file_manager/file_manager.dart';
import 'package:saber/data/routes.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/pages/editor/editor.dart';
import 'package:saber/tarus/tarus_bildirim.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// «Ekle» (kabuk mobil `AltCubuk` `hizliEkle`): sekmelerle aynı boyda; simge
/// yerine birincil renkte küçük kutu içinde beyaz artı, altında etiketi.
/// Çubuğun (kenar rayında rayın) içinde durur, dışına taşmaz. Dokununca
/// «Yeni not» ve «Not içeri aktar» seçeneklerini ortalı pencerede açar.
class const YeniNotDugmesi({
  super.key,

  /// Yeni notun oluşturulacağı klasör; null ise kök.
  final String? klasor,
}) extends StatelessWidget {
  /// Artının kutusu (sekme simgesiyle aynı yükseklik).
  static const kutu = Size(32, 21);

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return Tooltip(
      message: t.home.tooltips.newNote,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        label: t.home.tooltips.newNote,
        excludeSemantics: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => menuyuAc(context, klasor),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: kutu.width,
                  height: kutu.height,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: r.actionPrimary,
                    borderRadius: BorderRadius.circular(TarusOlcu.rSm),
                  ),
                  child: const Icon(
                    TarusIkon.ekleKalin,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  t.tarus.ekle,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                    color: r.accentText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// «Oluştur» penceresi: ortalı, iki sütunlu seçenek ızgarası (Arkiv eylem
  /// menüsü). Alttan açılan sayfa kullanılmaz (ekosistem standardı).
  static Future<void> menuyuAc(BuildContext context, String? klasor) {
    return showDialog<void>(
      context: context,
      builder: (pencere) {
        final r = TarusRenkler.of(pencere);
        return TarusDialog(
          title: Text(t.tarus.olustur),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TarusSecenekDugmesi(
                      ikon: TarusIkon.yeniNot,
                      etiket: t.home.create.newNote,
                      onTap: () {
                        Navigator.of(pencere).pop();
                        yeniNot(context, klasor);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TarusSecenekDugmesi(
                      ikon: TarusIkon.notIceAktar,
                      etiket: t.home.create.importNote,
                      onTap: () {
                        Navigator.of(pencere).pop();
                        iceAktar(context, klasor);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '${t.home.create.importNote}: .sbn2, .sbn, .sba, .pdf',
                style: TextStyle(fontSize: 11.5, color: r.muted),
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<void> yeniNot(BuildContext context, String? klasor) async {
    if (klasor == null || klasor.isEmpty || klasor == '/') {
      await context.push(RoutePaths.edit);
    } else {
      final yol = await FileManager.newFilePath('$klasor/');
      if (!context.mounted) return;
      await context.push(RoutePaths.editFilePath(yol));
    }
  }

  static Future<void> iceAktar(BuildContext context, String? klasor) async {
    final file = await FilePicker.pickFile(type: FileType.any);
    if (file == null) return;

    final filePath = file.path;
    final fileName = file.name;
    if (filePath == null) return;
    final kucuk = filePath.toLowerCase();

    if (kucuk.endsWith('.sbn') ||
        kucuk.endsWith('.sbn2') ||
        kucuk.endsWith('.sba')) {
      final path = await FileManager.importFile(filePath, '${klasor ?? ''}/');
      if (path == null) return;
      if (!context.mounted) return;
      await context.push(RoutePaths.editFilePath(path));
    } else if (kucuk.endsWith('.pdf')) {
      if (!Editor.canRasterPdf) return;
      final adi = fileName.substring(0, fileName.length - '.pdf'.length);
      final sbnFilePath = await FileManager.suffixFilePathToMakeItUnique(
        '${klasor ?? ''}/$adi',
      );
      if (!context.mounted) return;
      await context.push(RoutePaths.editImportPdf(sbnFilePath, filePath));
    } else {
      if (context.mounted) {
        TarusBildirim.goster(context, t.home.invalidFormat, .hata);
      }
      throw 'Invalid file type';
    }
  }
}
