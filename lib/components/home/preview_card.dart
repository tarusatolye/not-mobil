import 'dart:async';

import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:saber/components/canvas/inner_canvas.dart';
import 'package:saber/components/canvas/invert_widget.dart';
import 'package:saber/components/home/kategori_rozeti.dart';
import 'package:saber/components/home/sync_indicator.dart';
import 'package:saber/data/file_manager/file_manager.dart';
import 'package:saber/data/is_this_a_test.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/data/routes.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/pages/editor/editor.dart';
import 'package:saber/tarus/kategori.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

class PreviewCard extends StatefulWidget {
  new({
    required this.filePath,
    required this.toggleSelection,
    required this.selected,
    required this.isAnythingSelected,
  }) : super(key: ValueKey('PreviewCard$filePath'));

  final String filePath;
  final bool selected;
  final bool isAnythingSelected;
  final void Function(String, bool) toggleSelection;

  @override
  State<PreviewCard> createState() => _PreviewCardState();
}

class _PreviewCardState extends State<PreviewCard> {
  final expanded = ValueNotifier(false);
  final thumbnail = _ThumbnailState();

  @override
  void initState() {
    fileWriteSubscription = FileManager.fileWriteStream.stream.listen(
      fileWriteListener,
    );

    expanded.value = widget.selected;
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final imageFile = FileManager.getFile(
      '${widget.filePath}${Editor.extension}.p',
    );
    if (isThisATest) {
      // Avoid FileImages in tests
      thumbnail.image = imageFile.existsSync()
          ? MemoryImage(imageFile.readAsBytesSync())
          : null;
    } else {
      thumbnail.image = FileImage(imageFile);
    }
  }

  StreamSubscription? fileWriteSubscription;
  void fileWriteListener(FileOperation event) {
    if (event.filePath != widget.filePath) return;
    if (event.type == .delete) {
      thumbnail.image = null;
    } else if (event.type == .write) {
      thumbnail.image?.evict();
      thumbnail.markAsChanged();
    } else {
      throw Exception('Unknown file operation type: ${event.type}');
    }
  }

  void _toggleCardSelection() {
    expanded.value = !expanded.value;
    widget.toggleSelection(widget.filePath, expanded.value);
  }

  Timer? _refreshThumbnailTimer;
  void _refreshThumbnailAfterDelay() {
    _refreshThumbnailTimer?.cancel();
    _refreshThumbnailTimer = Timer(const Duration(milliseconds: 500), () {
      thumbnail.image?.evict();
      thumbnail.markAsChanged();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = TarusRenkler.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final transitionDuration = Duration(
      milliseconds: disableAnimations ? 0 : 300,
    );
    final invert = theme.brightness == .dark && stows.editorAutoInvert.value;
    const kose = TarusOlcu.rKart;
    const icKose = Radius.circular(kose - 1);

    final Widget card = MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.isAnythingSelected ? _toggleCardSelection : null,
        onSecondaryTap: _toggleCardSelection,
        onLongPress: _toggleCardSelection,
        child: Stack(
          children: [
            Column(
              mainAxisSize: stows.homeLayout.value.fillVertical ? .max : .min,
              children: [
                Flexible(
                  fit: stows.homeLayout.value.fillVertical ? .tight : .loose,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        top: kose,
                        child: ColoredBox(
                          color: invert
                              ? r.card
                              : InnerCanvas.defaultBackgroundColor,
                        ),
                      ),
                      ListenableBuilder(
                        listenable: thumbnail,
                        builder: (context, _) => AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: ConstrainedBox(
                            key: ValueKey(thumbnail.updateCount),
                            constraints: const BoxConstraints(
                              minWidth: double.infinity,
                              minHeight: 100,
                            ),
                            child: ClipRRect(
                              borderRadius: const .only(
                                topLeft: icKose,
                                topRight: icKose,
                              ),
                              child: thumbnail.doesImageExist
                                  ? _KartKagidi(
                                      kart: invert ? r.card : null,
                                      child: Image(
                                        image: thumbnail.image!,
                                        alignment: .topCenter,
                                        fit: .cover,
                                      ),
                                    )
                                  : const _FallbackThumbnail(),
                            ),
                          ),
                        ),
                      ),
                      SyncIndicator(filePath: widget.filePath),
                    ],
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: r.bdr1)),
                  ),
                  child: Padding(
                    padding: const .fromLTRB(12, 8, 12, 10),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListenableBuilder(
                            listenable: Listenable.merge([
                              stows.notKategorileri,
                              stows.notProjeleri,
                            ]),
                            builder: (context, _) {
                              final bilgi = notKategorisiAl(widget.filePath);
                              return Padding(
                                padding: const .only(bottom: 6),
                                child: KategoriRozeti(bilgi: bilgi),
                              );
                            },
                          ),
                          Text(
                            widget.filePath.substring(
                              widget.filePath.lastIndexOf('/') + 1,
                            ),
                            maxLines: 2,
                            overflow: .ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                              color: r.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned.fill(
              child: ValueListenableBuilder(
                valueListenable: expanded,
                builder: (context, expanded, child) => AnimatedOpacity(
                  opacity: expanded ? 1 : 0,
                  duration: const Duration(milliseconds: 150),
                  child: IgnorePointer(ignoring: !expanded, child: child!),
                ),
                child: GestureDetector(
                  onTap: _toggleCardSelection,
                  child: ColoredBox(
                    color: r.accent.withValues(
                      alpha: TarusOlcu.seciliZeminAlfa,
                    ),
                    child: Align(
                      alignment: .topLeft,
                      child: Padding(
                        padding: const .all(8),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: r.actionPrimary,
                            shape: .circle,
                            border: Border.all(color: r.card, width: 2),
                          ),
                          child: const Padding(
                            padding: .all(3),
                            child: Icon(
                              TarusIkon.tamam,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return ValueListenableBuilder(
      valueListenable: expanded,
      builder: (context, expanded, _) {
        return OpenContainer(
          clipBehavior: Clip.antiAlias,
          closedColor: r.card,
          closedShape: RoundedRectangleBorder(
            side: BorderSide(
              color: expanded
                  ? r.accent.withValues(alpha: TarusOlcu.seciliKenarAlfa)
                  : r.border,
            ),
            borderRadius: const .all(.circular(kose)),
          ),
          closedElevation: 0,
          closedBuilder: (context, action) => card,
          openColor: r.bg,
          openBuilder: (context, action) => Editor(path: widget.filePath),
          transitionDuration: transitionDuration,
          routeSettings: RouteSettings(
            name: RoutePaths.editFilePath(widget.filePath),
          ),
          onClosed: (_) => _refreshThumbnailAfterDelay(),
        );
      },
    );
  }

  @override
  void dispose() {
    _refreshThumbnailTimer?.cancel();
    fileWriteSubscription?.cancel();
    super.dispose();
  }
}

/// Koyu temada çevrilmiş önizleme: kağıt simsiyah değil, kartın renginde
/// görünür. `screen` siyahı [kart] rengine taşır, açık mürekkebi korur; not
/// dosyası ve kayıtlı önizleme değişmez. [kart] null ise kağıt olduğu gibi.
class const _KartKagidi({
  required final Color? kart,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (kart == null) return child;
    return ColorFiltered(
      colorFilter: ColorFilter.mode(kart!, BlendMode.screen),
      child: InvertWidget(child: child),
    );
  }
}

class const _FallbackThumbnail() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return ColoredBox(
      color: r.card,
      child: Center(
        child: Text(
          t.home.noPreviewAvailable,
          style: TextTheme.of(context).bodyMedium
              ?.copyWith(color: r.muted, fontStyle: FontStyle.italic),
          textAlign: .center,
        ),
      ),
    );
  }
}

class _ThumbnailState extends ChangeNotifier {
  var updateCount = 0;
  ImageProvider? _image;

  void markAsChanged() {
    ++updateCount;
    notifyListeners();
  }

  ImageProvider? get image => _image;
  set image(ImageProvider? image) {
    _image = image;
    markAsChanged();
  }

  bool get doesImageExist => switch (image) {
    (final FileImage fileImage) => fileImage.file.existsSync(),
    null => false,
    _ => true,
  };
}
