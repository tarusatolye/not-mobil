import 'package:flutter/material.dart';
import 'package:saber/data/file_manager/file_manager.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/pages/editor/editor.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_renkler.dart';

class DeleteNoteButton extends StatelessWidget {
  const new({
    super.key,
    required this.filesToDelete,
    required this.unselectNotes,
  });

  final List<String> filesToDelete;
  final void Function() unselectNotes;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: EdgeInsets.zero,
      tooltip: t.home.deleteNote,
      onPressed: () async {
        await showDialog(
          context: context,
          builder: (context) => _DeleteNoteDialog(
            filesToDelete: filesToDelete,
            unselectNotes: unselectNotes,
          ),
        );
      },
      icon: const Icon(TarusIkon.sil),
    );
  }
}

/// Kabuk onayı: tek notta adı, çoklu seçimde sayısı yazılır.
class const _DeleteNoteDialog({
  required final List<String> filesToDelete,
  required final void Function() unselectNotes,
}) extends StatelessWidget {
  Future<void> _sil(BuildContext context) async {
    await Future.wait([
      for (final String filePath in filesToDelete)
        Future.value(
          FileManager.doesFileExist(filePath + Editor.extensionOldJson),
        ).then(
          (oldExtension) => FileManager.deleteFile(
            filePath +
                (oldExtension ? Editor.extensionOldJson : Editor.extension),
          ),
        ),
    ]);
    if (context.mounted) Navigator.of(context).pop();
    unselectNotes();
  }

  @override
  Widget build(BuildContext context) {
    final metin = t.home.deleteNoteDialog;
    final tek = filesToDelete.length == 1;
    return TarusOnay(
      baslik: tek ? metin.titleOne : metin.titleMany,
      mesaj: tek
          ? metin.messageOne(f: filesToDelete.single.split('/').last)
          : metin.messageMany(n: filesToDelete.length),
      ikon: TarusIkon.sil,
      renk: TarusRenkler.of(context).dangerText,
      dugmeler: [
        TarusDialogDugmesi(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.common.cancel),
        ),
        TarusDialogDugmesi(
          onPressed: () => _sil(context),
          isDestructiveAction: true,
          child: Text(metin.delete),
        ),
      ],
    );
  }
}
