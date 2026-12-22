import 'package:flutter/material.dart';
import 'package:saber/components/settings/settings_subtitle.dart';

/// Ayarlar satırı: dokununca bir eylem ya da sayfa açar (sağda ok).
class SettingsButton extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    this.subtitle,
    required this.icon,
    required this.onPressed,
    this.deger,
    this.tehlike = false,
    this.ok = true,
  });

  final String title;
  final String? subtitle;

  /// Sağda, okun solunda seçili değer.
  final String? deger;

  /// Hesabı sil gibi yıkıcı satır.
  final bool tehlike;
  final IconData icon;
  final VoidCallback? onPressed;

  /// Sağda ileri oku göster.
  final bool ok;

  @override
  Widget build(BuildContext context) => AyarSatiri(
    ikon: icon,
    baslik: title,
    aciklama: subtitle,
    deger: deger,
    tehlike: tehlike,
    ok: ok,
    onTap: onPressed,
  );
}
