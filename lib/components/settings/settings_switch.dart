import 'package:flutter/material.dart';
import 'package:saber/components/settings/settings_subtitle.dart';
import 'package:saber/pages/home/settings.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:stow/stow.dart';

/// Ayarlar satırı: açma/kapama. Basılı tutunca varsayılana döndürme sorar.
class SettingsSwitch extends StatefulWidget {
  const new({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconBuilder,
    required this.pref,
    this.afterChange,
  }) : assert(
         icon == null || iconBuilder == null,
         'Cannot set both icon and iconBuilder',
       );

  final String title;
  final String? subtitle;
  final IconData? icon;
  final IconData? Function(bool)? iconBuilder;

  final Stow<dynamic, bool, dynamic> pref;
  final ValueChanged<bool>? afterChange;

  @override
  State<SettingsSwitch> createState() => _SettingsSwitchState();
}

class _SettingsSwitchState extends State<SettingsSwitch> {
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
    final icon =
        widget.icon ??
        widget.iconBuilder?.call(widget.pref.value) ??
        TarusIkon.ayarlar;

    void degistir(bool deger) => widget.pref.value = deger;
    return MergeSemantics(
      child: AyarSatiri(
        ikon: icon,
        baslik: widget.title,
        aciklama: widget.subtitle,
        degisti: widget.pref.value != widget.pref.defaultValue,
        onTap: () => degistir(!widget.pref.value),
        onLongPress: () => SettingsPage.showResetDialog(
          context: context,
          pref: widget.pref,
          prefTitle: widget.title,
        ),
        // Anahtar satırı uzatmaz; dokunma alanı bütün satırdır.
        sag: SizedBox(
          height: 32,
          child: FittedBox(
            child: Switch(value: widget.pref.value, onChanged: degistir),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    widget.pref.removeListener(onChanged);
    super.dispose();
  }
}
