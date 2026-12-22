import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:saber/components/settings/settings_subtitle.dart';
import 'package:saber/pages/home/settings.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:stow/stow.dart';

/// Ayarlar satırı: sağda seçili değer ve ok; dokununca seçim penceresi.
class SettingsDropdown<T> extends StatefulWidget {
  const new({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconBuilder,
    required this.pref,
    required this.options,
    this.afterChange,
  }) : assert(
         icon == null || iconBuilder == null,
         'Cannot set both icon and iconBuilder',
       );

  final String title;
  final String? subtitle;
  final IconData? icon;
  final IconData? Function(T)? iconBuilder;

  final Stow<dynamic, T, dynamic> pref;
  final List<ToggleButtonsOption<T>> options;
  final ValueChanged<T>? afterChange;

  int? indexOf(T value) {
    for (int i = 0; i < options.length; i++) {
      if (options[i].value == value) return i;
    }
    return null;
  }

  @override
  State<SettingsDropdown> createState() => _SettingsDropdownState<T>();
}

class _SettingsDropdownState<T> extends State<SettingsDropdown<T>> {
  @override
  void initState() {
    widget.pref.addListener(onChanged);
    super.initState();
  }

  void onChanged() {
    widget.afterChange?.call(widget.pref.value);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (widget.indexOf(widget.pref.value) == null) {
      if (kDebugMode)
        throw Exception(
          'SettingsDropdown (${widget.pref.key}): Value ${widget.pref.value} is not in the list of values, set it to ${widget.options.first.value}?',
        );
      widget.pref.value = widget.options.first.value;
    }

    final secili = widget.options.firstWhere(
      (option) => option.value == widget.pref.value,
    );
    return AyarSatiri(
      ikon:
          widget.icon ??
          widget.iconBuilder?.call(widget.pref.value) ??
          TarusIkon.ayarlar,
      baslik: widget.title,
      // Açıklama yalnız seçili değeri söylüyorsa sağdaki değer yeter.
      aciklama: widget.subtitle == secili.ad ? null : widget.subtitle,
      deger: secili.ad,
      degisti: widget.pref.value != widget.pref.defaultValue,
      onTap: _sec,
      onLongPress: () => SettingsPage.showResetDialog(
        context: context,
        pref: widget.pref,
        prefTitle: widget.title,
      ),
    );
  }

  /// Seçim penceresi (kabuk `DilSatiri`): açılır menü değil, ortada pencere.
  Future<void> _sec() => showDialog<void>(
    context: context,
    builder: (context) => TarusDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          for (final option in widget.options)
            TarusSecenekSatiri(
              ad: option.ad,
              ikon: option.ikon,
              secili: option.value == widget.pref.value,
              onTap: () {
                Navigator.of(context).pop();
                widget.pref.value = option.value;
              },
            ),
        ],
      ),
    ),
  );

  @override
  void dispose() {
    widget.pref.removeListener(onChanged);
    super.dispose();
  }
}
