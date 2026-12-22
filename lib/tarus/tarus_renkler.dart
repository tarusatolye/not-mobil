import 'dart:math' as math;

import 'package:flutter/material.dart';

part 'tarus_renkler_veri.dart';

/// tarus kabuk renk token'ları: kabuk mobil `context/paletler.ts` ile aynı
/// palet (Pusula, Sistem, Posta, Arkiv Mobil); katman, kademeli kenarlık ve
/// gölge token'ları (`ovl`, `bdr`, `elev`) web `tarus.css`'ten. Değerler
/// `tarus_renkler_veri.dart`'ta üretilir, elle seçilmez.
///
/// Hangi renk nerede (`paletler.ts` başındaki kural):
/// - [accent]: kenarlık, seçim işareti, soluk dolgu (saydam)
/// - [accentText]: vurgulu YAZI ve İKON (kart, zemin ve %14 vurgu üstünde ≥ 4,5)
/// - [actionPrimary]: üstünde BEYAZ yazı/ikon olan dolgu (≥ 4,5)
/// - [successText], [warningText], [dangerText], [infoText]: durum YAZISI ve İKONU
/// - [success], [warning], [danger], [info]: nokta, çubuk, kenarlık, soluk dolgu
/// - [dangerFill]: üstünde beyaz yazı olan yıkıcı düğme ve sayı rozeti
/// - [successFill]: üstünde beyaz ikon olan olumlu dolgu
///
/// Widget'lar renkleri `TarusRenkler.of(context)` ile okur; Material
/// `ColorScheme` yalnız hazır Material bileşenleri içindir.
@immutable
class TarusRenkler extends ThemeExtension<TarusRenkler> {
  const new({
    required this.bg,
    required this.surface,
    required this.card,
    required this.card2,
    required this.border,
    required this.border2,
    required this.barBg,
    required this.text,
    required this.muted2,
    required this.muted,
    required this.accent,
    required this.accentText,
    required this.actionPrimary,
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
    required this.successText,
    required this.warningText,
    required this.dangerText,
    required this.infoText,
    required this.dangerFill,
    required this.successFill,
    required this.modalBg,
    required this.inputBg,
    required this.ovl1,
    required this.ovl2,
    required this.ovl3,
    required this.ovl4,
    required this.ovl5,
    required this.bdr1,
    required this.bdr2,
    required this.bdr3,
    required this.elev1,
    required this.elev2,
  });

  /// `--bg`: sayfa zemini.
  final Color bg;

  /// `--surface`: kenar çubuğu ve ikincil yüzey.
  final Color surface;

  /// `--card`: kart yüzeyi.
  final Color card;

  /// `--card-2`: kart içi hafif katman.
  final Color card2;

  /// `--border`, `--border-2`: kart ve ayırıcı kenarlığı.
  final Color border, border2;

  /// Üst çubuk ve yüzen alt çubuğun zemini (kart rengi, %97 opak).
  final Color barBg;

  /// `--text`: ana metin.
  final Color text;

  /// `--muted2`: ikincil metin (açıklama, pasif sekme).
  final Color muted2;

  /// `--muted`: soluk metin (meta, ipucu).
  final Color muted;

  /// Temanın vurgu rengi: kenarlık, seçim işareti, soluk dolgu.
  final Color accent;

  /// Vurgulu yazı ve ikon.
  final Color accentText;

  /// Üstünde beyaz yazı ya da ikon olan vurgu dolgusu (birincil düğme).
  final Color actionPrimary;

  /// Durum renkleri: nokta, çubuk, kenarlık, soluk dolgu.
  final Color success, warning, danger, info;

  /// Durum yazısı ve ikonu.
  final Color successText, warningText, dangerText, infoText;

  /// Üstünde beyaz yazı ya da ikon olan durum dolgusu.
  final Color dangerFill, successFill;

  /// `--modal-bg`: pencere ve alt sayfa yüzeyi.
  final Color modalBg;

  /// `--input-bg`: form alanı zemini.
  final Color inputBg;

  /// `--ovl-1..5`: üst üste binen saydam katmanlar (hover, basılı, iskelet).
  final Color ovl1, ovl2, ovl3, ovl4, ovl5;

  /// `--bdr-1..3`: kademeli kenarlıklar.
  final Color bdr1, bdr2, bdr3;

  /// `--elev-1`, `--elev-2`: yükselti gölgeleri.
  final List<BoxShadow> elev1, elev2;

  /// Üst çubuğun opak zemini: kabuk `AppHeader` gibi [barBg], altından kayan
  /// liste görünmesin diye sayfa zeminiyle birleştirilmiş.
  Color get ustCubukZemini => Color.alphaBlend(barBg, bg);

  /// Soluk vurgu zemini (kabuk `accentSoft`): boş durum ikonu, seçili seçenek.
  Color get accentSoft =>
      accent.withValues(alpha: card.computeLuminance() > 0.5 ? 0.12 : 0.18);

  /// Marka adının («tarus **Not**») sayfa zemininde okunur tonu; tema
  /// vurgusundan bağımsız (kabuk `markaAdRengi`).
  static Color markaAdi(Brightness parlaklik) =>
      tema(parlaklik == Brightness.light ? 'modern' : 'karanlik').accentText;

  /// Kategori rengini temanın kartında okunur yapar: tonu korur, açık temada
  /// koyulaştırır, koyu temada açar (kabuk `okunurRenk`). Durum renkleri için
  /// değil; onların `successText` gibi kendi alanı var.
  Color okunur(Color renk) {
    final hedef = card.computeLuminance() > 0.5 ? Colors.black : Colors.white;
    // Kendi renginin %16'sı üstündeki etiket en zor zemindir.
    final zeminler = [
      for (final z in [card, bg])
        Color.alphaBlend(renk.withValues(alpha: 0.16), z),
    ];
    for (var k = 0; k < 20; k++) {
      final aday = Color.lerp(renk, hedef, k / 20)!;
      if (zeminler.every((z) => kontrast(aday, z) >= 4.5)) return aday;
    }
    return hedef;
  }

  /// WCAG kontrast oranı (opak renkler için).
  static double kontrast(Color a, Color b) {
    final x = a.computeLuminance(), y = b.computeLuminance();
    return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
  }

  /// Kimliği bilinen temanın token'ları; bilinmiyorsa Modern.
  static TarusRenkler tema(String id) =>
      _temaRenkleri[id] ?? _temaRenkleri['modern']!;

  /// Temadaki token'lar; tema uzantısı yoksa (testte çıplak ThemeData)
  /// parlaklığa göre Modern ya da Karanlık.
  static TarusRenkler of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<TarusRenkler>() ??
        tema(theme.brightness == Brightness.dark ? 'karanlik' : 'modern');
  }

  @override
  TarusRenkler copyWith({Color? accent}) => TarusRenkler(
    bg: bg,
    surface: surface,
    card: card,
    card2: card2,
    border: border,
    border2: border2,
    barBg: barBg,
    text: text,
    muted2: muted2,
    muted: muted,
    accent: accent ?? this.accent,
    accentText: accentText,
    actionPrimary: actionPrimary,
    success: success,
    warning: warning,
    danger: danger,
    info: info,
    successText: successText,
    warningText: warningText,
    dangerText: dangerText,
    infoText: infoText,
    dangerFill: dangerFill,
    successFill: successFill,
    modalBg: modalBg,
    inputBg: inputBg,
    ovl1: ovl1,
    ovl2: ovl2,
    ovl3: ovl3,
    ovl4: ovl4,
    ovl5: ovl5,
    bdr1: bdr1,
    bdr2: bdr2,
    bdr3: bdr3,
    elev1: elev1,
    elev2: elev2,
  );

  @override
  TarusRenkler lerp(TarusRenkler? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return TarusRenkler(
      bg: l(bg, other.bg),
      surface: l(surface, other.surface),
      card: l(card, other.card),
      card2: l(card2, other.card2),
      border: l(border, other.border),
      border2: l(border2, other.border2),
      barBg: l(barBg, other.barBg),
      text: l(text, other.text),
      muted2: l(muted2, other.muted2),
      muted: l(muted, other.muted),
      accent: l(accent, other.accent),
      accentText: l(accentText, other.accentText),
      actionPrimary: l(actionPrimary, other.actionPrimary),
      success: l(success, other.success),
      warning: l(warning, other.warning),
      danger: l(danger, other.danger),
      info: l(info, other.info),
      successText: l(successText, other.successText),
      warningText: l(warningText, other.warningText),
      dangerText: l(dangerText, other.dangerText),
      infoText: l(infoText, other.infoText),
      dangerFill: l(dangerFill, other.dangerFill),
      successFill: l(successFill, other.successFill),
      modalBg: l(modalBg, other.modalBg),
      inputBg: l(inputBg, other.inputBg),
      ovl1: l(ovl1, other.ovl1),
      ovl2: l(ovl2, other.ovl2),
      ovl3: l(ovl3, other.ovl3),
      ovl4: l(ovl4, other.ovl4),
      ovl5: l(ovl5, other.ovl5),
      bdr1: l(bdr1, other.bdr1),
      bdr2: l(bdr2, other.bdr2),
      bdr3: l(bdr3, other.bdr3),
      elev1: BoxShadow.lerpList(elev1, other.elev1, t) ?? other.elev1,
      elev2: BoxShadow.lerpList(elev2, other.elev2, t) ?? other.elev2,
    );
  }
}

/// Kağıt (not sayfası) renkleri: temadan bağımsız, dışa aktarmayla aynı
/// (kullanıcı kararı 2026-10-07). Satır/ızgara çizgisi ve Quill başlıkları
/// hangi tema seçili olursa olsun bu renklerle çizilir; not dosyası değişmez.
abstract final class TarusKagit {
  /// Satır, ızgara ve nokta deseni (`EditorExporterTheme` primary).
  static const cizgi = Colors.blue;

  /// Kenar çizgisi ve Quill başlık rengi (`EditorExporterTheme` secondary).
  static const kenar = Colors.red;
}
