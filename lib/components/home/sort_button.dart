import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:stow_codecs/stow_codecs.dart';

class const BrowseSortButton({super.key}) extends HookWidget {
  void _openDialog(BuildContext context) async {
    final selection = await showDialog<SortMetric>(
      context: context,
      builder: (context) => _SortDialog(selected: stows.browseSortMetric.value),
    );
    if (selection == null) return;
    stows.browseSortMetric.value = selection;
  }

  @override
  Widget build(BuildContext context) {
    final sortMetric = useValueListenable(stows.browseSortMetric);
    return TarusUstCubukEylemi(
      etiket: t.home.sort.sortBy,
      onPressed: () => _openDialog(context),
      ikon: sortMetric.ikon,
    );
  }
}

class _SortDialog extends StatelessWidget {
  const new({required this.selected});

  final SortMetric selected;

  @override
  Widget build(BuildContext context) {
    return TarusDialog(
      title: Text(t.home.sort.sortBy),
      content: Column(
        mainAxisSize: .min,
        children: [
          for (final option in SortMetric.values)
            TarusListeSatiri(
              ad: switch (option) {
                .nameAToZ => t.home.sort.nameAToZ,
                .nameZToA => t.home.sort.nameZToA,
                .lastModifiedNewToOld => t.home.sort.lastModifiedNewToOld,
                .lastModifiedOldToNew => t.home.sort.lastModifiedOldToNew,
              },
              ikon: option.ikon,
              secili: option == selected,
              onTap: () => context.pop(option),
            ),
        ],
      ),
    );
  }
}

enum SortMetric {
  nameAToZ,
  nameZToA,
  lastModifiedNewToOld,
  lastModifiedOldToNew;

  static const codec = EnumCodec(values);

  IconData get ikon => switch (this) {
    .nameAToZ => TarusIkon.siralaAZ,
    .nameZToA => TarusIkon.siralaZA,
    .lastModifiedNewToOld => TarusIkon.siralaYeni,
    .lastModifiedOldToNew => TarusIkon.siralaEski,
  };
}
