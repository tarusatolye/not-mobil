import 'package:flutter/material.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// tarus 8 kanonik tema (STANDARTLAR §9 Seçenek 3).
///
/// Kimlik, ad ve sıra kabuk mobil `ThemeContext.tsx` `TEMALAR` ile aynı;
/// renkler [renkler] üzerinden kabuk paletinden gelir, burada yazılmaz.
/// Tema yalnız uygulama kabuğunu boyar; not sayfasının kendisi Saber'in
/// karanlık mod kuralıyla çizilir.
class TarusTema {
  const new({required this.id, required this.acik});

  final String id;

  /// Açık (light) tema mı.
  final bool acik;

  /// Etkin dilde tema adı (kabuk `kabuk.tema.<id>.ad`).
  String get ad => switch (id) {
    'modern' => t.tarus.temalar.modern.ad,
    'sage' => t.tarus.temalar.sage.ad,
    'karanlik' => t.tarus.temalar.karanlik.ad,
    'ocean' => t.tarus.temalar.ocean.ad,
    'sand' => t.tarus.temalar.sand.ad,
    'sunset' => t.tarus.temalar.sunset.ad,
    'forest' => t.tarus.temalar.forest.ad,
    'violet' => t.tarus.temalar.violet.ad,
    _ => id,
  };

  /// Etkin dilde kısa açıklama (kabuk `kabuk.tema.<id>.aciklama`).
  String get aciklama => switch (id) {
    'modern' => t.tarus.temalar.modern.aciklama,
    'sage' => t.tarus.temalar.sage.aciklama,
    'karanlik' => t.tarus.temalar.karanlik.aciklama,
    'ocean' => t.tarus.temalar.ocean.aciklama,
    'sand' => t.tarus.temalar.sand.aciklama,
    'sunset' => t.tarus.temalar.sunset.aciklama,
    'forest' => t.tarus.temalar.forest.aciklama,
    'violet' => t.tarus.temalar.violet.aciklama,
    _ => '',
  };

  /// Temanın renkleri: tek kaynak `tarus_renkler_veri.dart` (kabuk paleti).
  TarusRenkler get renkler => TarusRenkler.tema(id);

  Brightness get parlaklik => acik ? Brightness.light : Brightness.dark;

  /// Material 3 renk şeması: yüzeyler tarus token'ları. Material `primary`yi
  /// hem yazı/ikon hem dolgu yaptığı için okunur vurgu ([TarusRenkler.accentText])
  /// verilir; üstündeki renk açık temada beyaz, koyu temada zemindir.
  ColorScheme get renkSemasi {
    final r = renkler;
    final ustu = acik ? Colors.white : r.bg;
    final temel = ColorScheme.fromSeed(
      seedColor: r.accent,
      brightness: parlaklik,
    );
    return temel.copyWith(
      primary: r.accentText,
      onPrimary: ustu,
      error: r.dangerText,
      onError: ustu,
      surface: r.bg,
      onSurface: r.text,
      onSurfaceVariant: r.muted2,
      surfaceContainerLowest: r.bg,
      surfaceContainerLow: r.surface,
      surfaceContainer: r.card,
      surfaceContainerHigh: r.card,
      surfaceContainerHighest: Color.alphaBlend(r.border, r.card),
      surfaceTint: r.accent,
      outline: r.muted,
      outlineVariant: r.border,
    );
  }

  /// Kimliği bilinmiyorsa null (boş = sistem).
  static TarusTema? bul(String id) {
    for (final tema in hepsi) {
      if (tema.id == id) return tema;
    }
    return null;
  }

  /// Varsayılan tema kimliği: kayıt yokken Modern (kullanıcı kararı
  /// 2026-10-04; web ve `tarus-kabuk/mobil` `VARSAYILAN_TEMA` ile aynı).
  static const varsayilanId = 'modern';

  /// Kayıt yokken ya da kimlik bilinmiyorsa kullanılan tema (Modern Işık).
  static TarusTema get varsayilan => bul(varsayilanId)!;

  /// Kayıtlı kimliği temaya çevirir; boş ya da bilinmeyen kimlik Modern olur.
  static TarusTema coz(String id) => bul(id) ?? varsayilan;

  static const hepsi = <TarusTema>[
    TarusTema(id: 'modern', acik: true),
    TarusTema(id: 'sage', acik: true),
    TarusTema(id: 'karanlik', acik: false),
    TarusTema(id: 'ocean', acik: false),
    TarusTema(id: 'sand', acik: true),
    TarusTema(id: 'sunset', acik: false),
    TarusTema(id: 'forest', acik: false),
    TarusTema(id: 'violet', acik: false),
  ];
}
