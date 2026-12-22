import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:saber/components/theming/dynamic_material_app.dart';
import 'package:saber/data/flavor_config.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/data/tarus_tema.dart';
import 'package:saber/i18n/strings.g.dart';

/// tarus 8 tema: kabuktaki TemaSecici ile aynı kimlik/sıra, tarus.css değerleri.
void main() {
  test('kimlik ve sıra ortak TemaSecici ile aynı', () {
    expect(TarusTema.hepsi.map((t) => t.id), [
      'modern',
      'sage',
      'karanlik',
      'ocean',
      'sand',
      'sunset',
      'forest',
      'violet',
    ]);
    expect(TarusTema.hepsi.where((t) => t.acik).map((t) => t.id), [
      'modern',
      'sage',
      'sand',
    ]);
  });

  test('renkler kabuk paletinden, ad etkin dilde', () async {
    final karanlik = TarusTema.bul('karanlik')!;
    expect(karanlik.renkler.bg, const Color(0xFF050505));
    expect(karanlik.renkler.accent, const Color(0xFFAC865A));
    expect(TarusTema.bul('violet')!.renkler.accent, const Color(0xFFD946EF));
    await LocaleSettings.setLocaleRaw('tr');
    expect(TarusTema.bul('sand')!.ad, 'Kahve');
    await LocaleSettings.setLocaleRaw('en');
    expect(TarusTema.bul('sand')!.ad, 'Coffee');
    expect(TarusTema.bul('yok'), isNull);
  });

  test('renk şeması vurguyu ve yüzeyleri taşır', () {
    for (final t in TarusTema.hepsi) {
      final s = t.renkSemasi;
      expect(s.brightness, t.parlaklik, reason: t.id);
      final r = t.renkler;
      expect(s.primary, r.accentText, reason: t.id);
      expect(s.surface, r.bg, reason: t.id);
      expect(s.onSurface, r.text, reason: t.id);
      expect(s.error, r.dangerText, reason: t.id);
    }
  });

  group('uygulama teması', () {
    setUpAll(FlavorConfig.setup);

    Future<ExplicitlyThemedApp> uygulama(WidgetTester tester) async {
      final router = GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => const Text('hi'))],
      );
      await tester.pumpWidget(
        TranslationProvider(
          child: DynamicMaterialApp(title: 'title', router: router),
        ),
      );
      return tester.widget<ExplicitlyThemedApp>(
        find.byType(ExplicitlyThemedApp),
      );
    }

    testWidgets('varsayılan: kayıt yokken Modern Işık', (tester) async {
      expect(stows.tarusTema.defaultValue, 'modern');
      final app = await uygulama(tester);
      final modern = TarusTema.bul('modern')!;
      expect(app.themeMode, ThemeMode.light);
      expect(app.theme.colorScheme.surface, modern.renkler.bg);
      expect(app.theme.colorScheme.primary, modern.renkler.accentText);
    });

    testWidgets('boş ya da bilinmeyen kayıt Modern açılır', (tester) async {
      addTearDown(() => stows.tarusTema.value = stows.tarusTema.defaultValue);
      for (final kayit in ['', 'yok']) {
        stows.tarusTema.value = kayit;
        final app = await uygulama(tester);
        expect(app.themeMode, ThemeMode.light, reason: kayit);
        expect(
          app.theme.colorScheme.surface,
          TarusTema.varsayilan.renkler.bg,
          reason: kayit,
        );
      }
    });

    testWidgets('seçili tema modu ve renkleri belirler', (tester) async {
      stows.tarusTema.value = 'forest';
      addTearDown(() => stows.tarusTema.value = stows.tarusTema.defaultValue);
      final app = await uygulama(tester);
      final orman = TarusTema.bul('forest')!;
      expect(app.themeMode, ThemeMode.dark);
      expect(app.darkTheme!.colorScheme.primary, orman.renkler.accentText);
      expect(app.theme.colorScheme.surface, orman.renkler.bg);
    });
  });

  test('kabuktaki tema sırasıyla eşleşir (kabuk deposu yanında ise)', () {
    final kabuk = File('../kabuk/mobil/context/ThemeContext.tsx');
    if (!kabuk.existsSync()) return; // CI'da kabuk yok
    final idler = RegExp(r"id: '(\w+)', +ad:")
        .allMatches(kabuk.readAsStringSync())
        .map((m) => m[1])
        .toList();
    expect(TarusTema.hepsi.map((t) => t.id).toList(), idler);
  });
}
