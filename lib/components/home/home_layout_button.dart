import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:stow_codecs/stow_codecs.dart';

class const HomeLayoutButton({super.key}) extends HookWidget {
  void _openDialog(BuildContext context) async {
    final selection = await showDialog<HomeLayout>(
      context: context,
      builder: (context) => _HomeLayoutDialog(selected: stows.homeLayout.value),
    );
    if (selection == null) return;
    stows.homeLayout.value = selection;
  }

  @override
  Widget build(BuildContext context) {
    final homeLayout = useValueListenable(stows.homeLayout);
    return TarusUstCubukEylemi(
      etiket: t.home.layout.layout,
      onPressed: () => _openDialog(context),
      ikon: homeLayout.ikon,
    );
  }
}

class _HomeLayoutDialog extends StatelessWidget {
  const new({required this.selected});

  final HomeLayout selected;

  @override
  Widget build(BuildContext context) {
    return TarusDialog(
      title: Text(t.home.layout.layout),
      content: Column(
        mainAxisSize: .min,
        children: [
          for (final option in HomeLayout.values)
            TarusListeSatiri(
              ad: switch (option) {
                .masonryGrid => t.home.layout.masonryGrid,
                .simpleGrid => t.home.layout.simpleGrid,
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

enum HomeLayout({
  /// Whether the preview card should fill its available vertical space
  required final bool fillVertical,
}) {
  masonryGrid(fillVertical: false),
  simpleGrid(fillVertical: true);

  static const codec = EnumCodec(values);

  IconData get ikon => switch (this) {
    .masonryGrid => TarusIkon.duzenDuvar,
    .simpleGrid => TarusIkon.duzenIzgara,
  };
}
