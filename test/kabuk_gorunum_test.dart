import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:saber/components/home/new_note_button.dart';
import 'package:saber/components/home/preview_card.dart';
import 'package:saber/components/navbar/horizontal_navbar.dart';
import 'package:saber/components/settings/tarus_tema_secici.dart';
import 'package:saber/data/file_manager/file_manager.dart';
import 'package:saber/data/flavor_config.dart';
import 'package:saber/data/nextcloud/hata_bildir.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/data/tarus_tema.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/pages/editor/editor.dart';
import 'package:saber/pages/home/browse.dart';
import 'package:saber/pages/logs.dart';
import 'package:saber/pages/user/hakkinda_sayfasi.dart';
import 'package:saber/pages/user/hata_bildir_sayfasi.dart';
import 'package:saber/pages/user/login.dart';
import 'package:saber/tarus/kategori.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_renkler.dart';
import 'package:saber/tarus/tarus_tema_kur.dart';

import 'utils/test_mock_channel_handlers.dart';
import 'utils/test_user.dart';

/// Not, React Native kardeşleriyle (Pusula, Sistem, Posta, Arkiv Mobil) aynı
/// renk ve ölçüde kalır (kullanıcı kararı 2026-12-22).

/// Kaynak: tarus-kabuk `mobil/context/paletler.ts` 0.10.0 (`ORTAK`). Modern ve
/// Karanlık'ın üç vurgu alanı Not markasınındır. Kabuk paleti değişirse
/// `scripts/tarus_renkler_uret.py` çalıştırılır ve bu tablo elle güncellenir.
const _kabuk = <String, Map<String, String>>{
  'modern': {
    'bg': '#f1f5f9',
    'surface': '#e2e8f0',
    'card': '#ffffff',
    'card2': 'rgba(15,23,42,0.03)',
    'border': 'rgba(15,23,42,0.10)',
    'border2': 'rgba(15,23,42,0.06)',
    'barBg': 'rgba(255,255,255,0.97)',
    'textPrimary': '#0f172a',
    'textSecondary': '#475569',
    'textMuted': '#56687e',
    'accent': '#ac865a',
    'accentText': '#7a5c38',
    'actionPrimary': '#8a6a42',
    'success': '#047857',
    'warning': '#f59e0b',
    'danger': '#ef4444',
    'info': '#2563eb',
    'successText': '#065f46',
    'warningText': '#92400e',
    'dangerText': '#b91c1c',
    'infoText': '#1d4ed8',
    'dangerFill': '#dc2626',
    'successFill': '#047857',
    'modalBg': '#ffffff',
    'inputBg': 'rgba(15,23,42,0.04)',
  },
  'sage': {
    'bg': '#f3f7f4',
    'surface': '#e5eee8',
    'card': '#fbfdfb',
    'card2': 'rgba(28,78,51,0.025)',
    'border': 'rgba(27,67,45,0.10)',
    'border2': 'rgba(27,67,45,0.06)',
    'barBg': 'rgba(251,253,251,0.97)',
    'textPrimary': '#17231b',
    'textSecondary': '#4d6355',
    'textMuted': '#5f7465',
    'accent': '#287b52',
    'accentText': '#246e4a',
    'actionPrimary': '#287b52',
    'success': '#15803d',
    'warning': '#b7791f',
    'danger': '#c2413c',
    'info': '#2563eb',
    'successText': '#166534',
    'warningText': '#8a5a14',
    'dangerText': '#a8322e',
    'infoText': '#1d4ed8',
    'dangerFill': '#c2413c',
    'successFill': '#047857',
    'modalBg': '#ffffff',
    'inputBg': 'rgba(28,78,51,0.035)',
  },
  'karanlik': {
    'bg': '#050505',
    'surface': '#080808',
    'card': '#111111',
    'card2': 'rgba(255,255,255,0.02)',
    'border': 'rgba(255,255,255,0.07)',
    'border2': 'rgba(255,255,255,0.05)',
    'barBg': 'rgba(17,17,17,0.96)',
    'textPrimary': '#f3f4f6',
    'textSecondary': '#b8bcc4',
    'textMuted': '#8a8aaa',
    'accent': '#ac865a',
    'accentText': '#cdaa7e',
    'actionPrimary': '#8a6a42',
    'success': '#10b981',
    'warning': '#f59e0b',
    'danger': '#ef4444',
    'info': '#60a5fa',
    'successText': '#10b981',
    'warningText': '#f59e0b',
    'dangerText': '#f87171',
    'infoText': '#60a5fa',
    'dangerFill': '#dc2626',
    'successFill': '#047857',
    'modalBg': '#111111',
    'inputBg': 'rgba(255,255,255,0.05)',
  },
  'ocean': {
    'bg': '#0f172a',
    'surface': '#080C16',
    'card': '#1e293b',
    'card2': 'rgba(255,255,255,0.03)',
    'border': 'rgba(148,163,184,0.18)',
    'border2': 'rgba(148,163,184,0.10)',
    'barBg': 'rgba(30,41,59,0.97)',
    'textPrimary': '#f1f5f9',
    'textSecondary': '#c5d2e0',
    'textMuted': '#94a3b8',
    'accent': '#3b82f6',
    'accentText': '#7db5fb',
    'actionPrimary': '#2970e3',
    'success': '#10b981',
    'warning': '#f59e0b',
    'danger': '#ef4444',
    'info': '#60a5fa',
    'successText': '#34d399',
    'warningText': '#f59e0b',
    'dangerText': '#fca5a5',
    'infoText': '#7db5fb',
    'dangerFill': '#dc2626',
    'successFill': '#047857',
    'modalBg': '#1e293b',
    'inputBg': 'rgba(59,130,246,0.06)',
  },
  'sand': {
    'bg': '#f4ece0',
    'surface': '#e7dbc9',
    'card': '#fdf8f0',
    'card2': 'rgba(120,85,55,0.04)',
    'border': 'rgba(120,85,55,0.18)',
    'border2': 'rgba(120,85,55,0.10)',
    'barBg': 'rgba(253,248,240,0.97)',
    'textPrimary': '#2b221a',
    'textSecondary': '#6f5c46',
    'textMuted': '#7a674f',
    'accent': '#b45309',
    'accentText': '#92400e',
    'actionPrimary': '#b45309',
    'success': '#047857',
    'warning': '#b45309',
    'danger': '#b91c1c',
    'info': '#1d4ed8',
    'successText': '#065f46',
    'warningText': '#92400e',
    'dangerText': '#b91c1c',
    'infoText': '#1d4ed8',
    'dangerFill': '#b91c1c',
    'successFill': '#047857',
    'modalBg': '#fdf8f0',
    'inputBg': 'rgba(120,85,55,0.05)',
  },
  'sunset': {
    'bg': '#16100d',
    'surface': '#1e1613',
    'card': '#261d18',
    'card2': 'rgba(214,198,188,0.04)',
    'border': 'rgba(214,198,188,0.16)',
    'border2': 'rgba(214,198,188,0.09)',
    'barBg': 'rgba(38,29,24,0.97)',
    'textPrimary': '#f3ebe5',
    'textSecondary': '#c6b4a9',
    'textMuted': '#a59388',
    'accent': '#ea580c',
    'accentText': '#fb923c',
    'actionPrimary': '#d34200',
    'success': '#34d399',
    'warning': '#fbbf24',
    'danger': '#f43f5e',
    'info': '#60a5fa',
    'successText': '#34d399',
    'warningText': '#fbbf24',
    'dangerText': '#fb7185',
    'infoText': '#60a5fa',
    'dangerFill': '#e11d48',
    'successFill': '#047857',
    'modalBg': '#261d18',
    'inputBg': 'rgba(214,198,188,0.06)',
  },
  'forest': {
    'bg': '#0b1310',
    'surface': '#0f1a16',
    'card': '#16241e',
    'card2': 'rgba(180,200,190,0.04)',
    'border': 'rgba(180,200,190,0.16)',
    'border2': 'rgba(180,200,190,0.09)',
    'barBg': 'rgba(22,36,30,0.97)',
    'textPrimary': '#e9efec',
    'textSecondary': '#b0c2b8',
    'textMuted': '#859a8f',
    'accent': '#059669',
    'accentText': '#34d399',
    'actionPrimary': '#00865a',
    'success': '#34d399',
    'warning': '#facc15',
    'danger': '#f87171',
    'info': '#60a5fa',
    'successText': '#34d399',
    'warningText': '#facc15',
    'dangerText': '#f87171',
    'infoText': '#60a5fa',
    'dangerFill': '#dc2626',
    'successFill': '#047857',
    'modalBg': '#16241e',
    'inputBg': 'rgba(180,200,190,0.06)',
  },
  'violet': {
    'bg': '#0f0518',
    'surface': '#1a0a2e',
    'card': '#2a1248',
    'card2': 'rgba(232,121,249,0.06)',
    'border': 'rgba(232,121,249,0.30)',
    'border2': 'rgba(232,121,249,0.16)',
    'barBg': 'rgba(42,18,72,0.97)',
    'textPrimary': '#fdf4ff',
    'textSecondary': '#e9d5ff',
    'textMuted': '#c084fc',
    'accent': '#d946ef',
    'accentText': '#e879f9',
    'actionPrimary': '#c128d7',
    'success': '#34d399',
    'warning': '#fbbf24',
    'danger': '#fb7185',
    'info': '#7db5fb',
    'successText': '#34d399',
    'warningText': '#fbbf24',
    'dangerText': '#fb7185',
    'infoText': '#7db5fb',
    'dangerFill': '#e11d48',
    'successFill': '#047857',
    'modalBg': '#2a1248',
    'inputBg': 'rgba(232,121,249,0.08)',
  },
};

Map<String, Color> _alanlar(TarusRenkler r) => {
  'bg': r.bg,
  'surface': r.surface,
  'card': r.card,
  'card2': r.card2,
  'border': r.border,
  'border2': r.border2,
  'barBg': r.barBg,
  'textPrimary': r.text,
  'textSecondary': r.muted2,
  'textMuted': r.muted,
  'accent': r.accent,
  'accentText': r.accentText,
  'actionPrimary': r.actionPrimary,
  'success': r.success,
  'warning': r.warning,
  'danger': r.danger,
  'info': r.info,
  'successText': r.successText,
  'warningText': r.warningText,
  'dangerText': r.dangerText,
  'infoText': r.infoText,
  'dangerFill': r.dangerFill,
  'successFill': r.successFill,
  'modalBg': r.modalBg,
  'inputBg': r.inputBg,
};

/// `#rrggbb` ya da `rgba(r,g,b,a)`.
Color _coz(String css) {
  if (css.startsWith('#')) {
    return Color(0xFF000000 | int.parse(css.substring(1), radix: 16));
  }
  final p = css.substring(5, css.length - 1).split(',').map(num.parse).toList();
  return Color.fromARGB(
    (p[3] * 255).round(),
    p[0].toInt(),
    p[1].toInt(),
    p[2].toInt(),
  );
}

Color _ustunde(Color ust, double alfa, Color alt) =>
    Color.alphaBlend(ust.withValues(alpha: alfa), alt);

Future<void> _kur(
  WidgetTester tester,
  TarusTema tema,
  Widget cocuk, {
  double yaziOlcegi = 1,
  double genislik = 390,
}) async {
  tester.view
    ..physicalSize = Size(genislik, 844)
    ..devicePixelRatio = 1
    ..padding = const FakeViewPadding(top: 47, bottom: 34)
    ..viewPadding = const FakeViewPadding(top: 47, bottom: 34);
  tester.platformDispatcher.textScaleFactorTestValue = yaziOlcegi;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(theme: TarusTemaKur.kur(tema), home: cocuk),
    ),
  );
  await tester.pumpAndSettle();
}

/// Kabuk `AppHeader`: çizilen çubuk 47 güvenli alan + 54, kart zemini, altta
/// 1 px kenarlık; yalnız sayfa adı, eylemlerin çizilen yüzeyi 44.
void _ustCubukDenetle(
  WidgetTester tester,
  TarusTema tema,
  String baslik, {
  required int eylem,
  bool geri = false,
}) {
  final r = tema.renkler;
  final yuzeyBul = find
      .descendant(of: find.byType(AppBar), matching: find.byType(Material))
      .first;
  expect(tester.getRect(yuzeyBul), const Rect.fromLTWH(0, 0, 390, 47 + 54));
  final yuzey = tester.widget<Material>(yuzeyBul);
  expect(yuzey.color, r.ustCubukZemini);
  expect(yuzey.shape, Border(bottom: BorderSide(color: r.border)));

  final yazilar = find.descendant(
    of: find.byType(AppBar),
    matching: find.byType(Text),
  );
  expect(tester.widgetList<Text>(yazilar).map((w) => w.data), [baslik]);
  expect(
    find.descendant(
      of: find.byType(AppBar),
      matching: find.byType(TarusNotIsareti),
    ),
    findsNothing,
  );
  final yazi = tester.renderObject<RenderParagraph>(
    find.descendant(of: yazilar, matching: find.byType(RichText)),
  );
  final stil = yazi.text.style!;
  expect((stil.fontSize, stil.fontWeight), (17, FontWeight.w700));
  expect(yazi.didExceedMaxLines, isFalse, reason: 'ad kesilmez');
  expect(tester.getRect(yazilar).left, geri ? 14 + 44 + 4 : 14);
  expect(tester.getRect(yazilar).center.dy, moreOrLessEquals(47 + 27));

  final dugmeler = find.descendant(
    of: find.byType(AppBar),
    matching: find.byType(IconButton),
  );
  expect(dugmeler, findsNWidgets(eylem + (geri ? 1 : 0)));
  for (var i = 0; i < dugmeler.evaluate().length; i++) {
    final dugme = dugmeler.at(i);
    final cizilen = find.descendant(of: dugme, matching: find.byType(Material));
    expect(tester.getSize(cizilen), const Size.square(44));
    expect(tester.getSize(dugme), const Size.square(44));
    expect(
      tester.widget<Material>(cizilen).shape,
      isA<OutlinedBorder>().having((s) => s.side, 'side', BorderSide.none),
    );
    final ikon = find.descendant(of: dugme, matching: find.byType(Icon));
    final geriOku = tester.widget<Icon>(ikon).icon == TarusIkon.ustGeri;
    expect(tester.getSize(ikon), Size.square(geriOku ? 24 : 20));
  }
  final sag = [
    for (var i = geri ? 1 : 0; i < dugmeler.evaluate().length; i++)
      tester.getRect(dugmeler.at(i)),
  ];
  if (sag.isNotEmpty) expect(sag.last.right, 390 - 14);
  for (var i = 1; i < sag.length; i++) {
    expect(sag[i].left - sag[i - 1].right, 8);
  }
}

/// [bulucu] içindeki, köşesi [kose] olan ilk [Container].
Finder _koseli(Finder bulucu, double kose) => find
    .descendant(
      of: bulucu,
      matching: find.byWidgetPredicate(
        (w) =>
            w is Container &&
            w.decoration is BoxDecoration &&
            (w.decoration! as BoxDecoration).borderRadius ==
                BorderRadius.circular(kose),
      ),
    )
    .first;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupMockPathProvider();
  FlavorConfig.setup();
  setUpAll(() => LocaleSettings.setLocaleRaw('tr'));
  // Kota bilinmezken Hesap'taki çubuk sürekli döner (pumpAndSettle bitmez).
  setUp(() => stows.lastStorageQuota.value = TestUser.getQuota());
  tearDown(() => stows.lastStorageQuota.value = null);
  tearDown(() => stows.tarusTema.value = TarusTema.varsayilanId);

  group('renkler', () {
    test('sekiz temanın paleti kabukla aynı', () {
      expect(TarusTema.hepsi.map((t) => t.id), _kabuk.keys);
      for (final tema in TarusTema.hepsi) {
        final alanlar = _alanlar(tema.renkler);
        for (final MapEntry(:key, :value) in _kabuk[tema.id]!.entries) {
          expect(alanlar[key], _coz(value), reason: '${tema.id} $key');
        }
      }
    });

    test('yazı, ikon ve dolgular en az 4,5', () {
      for (final tema in TarusTema.hepsi) {
        final r = tema.renkler;
        void yeterli(String ad, Color a, Color b) => expect(
          TarusRenkler.kontrast(a, b),
          greaterThanOrEqualTo(4.5),
          reason: '${tema.id} $ad',
        );
        for (final z in [r.card, r.bg]) {
          yeterli('text', r.text, z);
          yeterli('muted2', r.muted2, z);
          yeterli('muted', r.muted, z);
          yeterli('accentText', r.accentText, z);
          yeterli('successText', r.successText, z);
          yeterli('warningText', r.warningText, z);
          yeterli('dangerText', r.dangerText, z);
          yeterli('infoText', r.infoText, z);
          yeterli('marka adı', TarusRenkler.markaAdi(tema.parlaklik), z);
          yeterli('%14 vurgu', r.accentText, _ustunde(r.accent, 0.14, z));
          for (final k in NotKategorisi.values) {
            final renk = KategoriRenkleri.renk(k, isDark: !tema.acik);
            yeterli('kategori', r.okunur(renk), _ustunde(renk, 0.16, z));
          }
        }
        yeterli('actionPrimary', Colors.white, r.actionPrimary);
        yeterli('dangerFill', Colors.white, r.dangerFill);
        yeterli('successFill', Colors.white, r.successFill);
        final s = tema.renkSemasi;
        yeterli('onPrimary', s.onPrimary, s.primary);
        yeterli('onError', s.onError, s.error);
      }
    });

    test('üst çubuk kart renginde, düğme actionPrimary', () {
      for (final tema in TarusTema.hepsi) {
        final r = tema.renkler;
        final theme = TarusTemaKur.kur(tema);
        expect(
          theme.appBarTheme.backgroundColor,
          Color.alphaBlend(r.barBg, r.bg),
          reason: tema.id,
        );
        expect(
          theme.filledButtonTheme.style!.backgroundColor!.resolve({}),
          r.actionPrimary,
          reason: tema.id,
        );
      }
    });
  });

  group('alt çubuk', () {
    for (final olcek in [1.0, 1.5]) {
      testWidgets(
        '«Ekle» çubuğun içinde, sekmelerle aynı boyda (yazı $olcek)',
        (tester) async {
          for (final tema in TarusTema.hepsi) {
            await _kur(
              tester,
              tema,
              const Scaffold(
                body: Align(
                  alignment: Alignment.bottomCenter,
                  child: HorizontalNavbar(),
                ),
              ),
              yaziOlcegi: olcek,
            );
            final r = tema.renkler;
            final cubukBul = _koseli(find.byType(HorizontalNavbar), 28);
            final cubuk = tester.getRect(cubukBul);
            expect(cubuk.height, 66);
            expect(cubuk.left, 12);
            expect(cubuk.bottom, 844 - 34, reason: 'Android, inset 34');
            expect(
              (tester.widget<Container>(cubukBul).decoration! as BoxDecoration)
                  .color,
              r.barBg,
            );

            final dugme = tester.getRect(find.byType(YeniNotDugmesi));
            final kutuBul = _koseli(find.byType(YeniNotDugmesi), 8);
            final kutu = tester.getRect(kutuBul);
            final sekme = tester.getRect(
              find.ancestor(
                of: find.text(t.home.tabs.browse),
                matching: find.byType(InkWell),
              ),
            );
            for (final x in [dugme, kutu, tester.getRect(find.text('Ekle'))]) {
              expect(x.top, greaterThanOrEqualTo(cubuk.top), reason: tema.id);
              expect(
                x.bottom,
                lessThanOrEqualTo(cubuk.bottom),
                reason: tema.id,
              );
            }
            expect(dugme.height, sekme.height);
            expect(dugme.width, moreOrLessEquals(sekme.width, epsilon: 0.01));
            expect(dugme.top, sekme.top);
            expect(kutu.size, const Size(32, 21));
            expect(
              (tester.widget<Container>(kutuBul).decoration! as BoxDecoration)
                  .color,
              r.actionPrimary,
            );
            final simge = tester.getRect(
              find
                  .descendant(
                    of: find.ancestor(
                      of: find.text(t.home.tabs.browse),
                      matching: find.byType(InkWell),
                    ),
                    matching: find.byType(Icon),
                  )
                  .first,
            );
            expect(kutu.top, moreOrLessEquals(simge.top, epsilon: 0.5));
            expect(
              tester.widget<Text>(find.text('Ekle')).style!.fontSize,
              tester
                  .widget<Text>(find.text(t.home.tabs.browse))
                  .style!
                  .fontSize,
            );
          }
        },
      );
    }

    test('alt boşluk kabuk `altCubukAltBosluk` ile aynı', () {
      const ios = TargetPlatform.iOS, android = TargetPlatform.android;
      expect(HorizontalNavbar.altBosluk(34, ios), 16);
      expect(HorizontalNavbar.altBosluk(0, ios), 8);
      expect(HorizontalNavbar.altBosluk(24, android), 12);
      expect(HorizontalNavbar.altBosluk(48, android), 48);
    });
  });

  testWidgets('giriş ekranı kabuk `GirisEkrani` ölçülerinde', (tester) async {
    for (final tema in TarusTema.hepsi) {
      await _kur(tester, tema, const NcLoginPage(forceCurrentStep: .nc));
      final r = tema.renkler;
      expect(
        tester.getSize(find.byType(TarusNotIsareti)),
        const Size.square(64),
      );
      final kartBul = _koseli(find.byType(NcLoginPage), 16);
      final kart = tester.getRect(kartBul);
      expect(kart.left, 32);
      expect(kart.width, 326);
      final susleme =
          tester.widget<Container>(kartBul).decoration! as BoxDecoration;
      expect(susleme.color, r.card);
      expect(susleme.border, Border.all(color: r.border));
      expect(susleme.boxShadow, isNull);

      final alanlar = find.byType(TextField);
      expect(alanlar, findsNWidgets(2));
      for (var i = 0; i < 2; i++) {
        final alan = tester.getRect(alanlar.at(i));
        expect(alan.height, 44);
        // Çizilen kutu da 44: `constraints` yalnız yeri büyütür, kutuyu değil.
        final kutu = find.descendant(
          of: alanlar.at(i),
          matching: find.byWidgetPredicate(
            (w) => w.runtimeType.toString() == '_BorderContainer',
          ),
        );
        expect(tester.getSize(kutu).height, 44);
        expect(alan.left, kart.left + 1 + 24);
        final w = tester.widget<TextField>(alanlar.at(i));
        expect(w.style!.fontSize, 15);
        final ornek = find.text(w.decoration!.hintText!);
        expect(
          tester.renderObject<RenderParagraph>(ornek).text.style!.fontSize,
          15,
        );
        expect(
          (w.decoration!.enabledBorder! as OutlineInputBorder).borderRadius,
          BorderRadius.circular(12),
        );
      }
      final dugme = find.byType(FilledButton);
      expect(tester.getSize(dugme).height, 48);
      expect(kart.bottom - tester.getRect(dugme).bottom, 24 + 1);
      expect(
        tester
            .widget<Material>(
              find.descendant(of: dugme, matching: find.byType(Material)),
            )
            .color,
        r.actionPrimary,
      );
      final yazi = tester
          .widget<FilledButton>(dugme)
          .style!
          .textStyle!
          .resolve({})!;
      expect(
        (yazi.fontFamily, yazi.fontSize, yazi.fontWeight),
        (tarusYaziTipi, 14, FontWeight.w700),
      );
      final baslik = tester.widget<Text>(find.text('Giriş Yapın')).style!;
      expect((baslik.fontSize, baslik.fontWeight), (14, FontWeight.w800));
      final etiket = tester.widget<Text>(find.text('E-posta')).style!;
      expect((etiket.fontSize, etiket.fontWeight), (12, FontWeight.w700));
      // Kartın altında açıklama yok (gizlilik Hakkında'da).
      expect(find.textContaining('Gizlilik', findRichText: true), findsNothing);
    }
  });

  group('üst çubuk kabuk `AppHeader` ile aynı', () {
    for (final tema in ['modern', 'karanlik', 'ocean'].map(TarusTema.bul)) {
      testWidgets('Notlar: beş eylem (${tema!.id})', (tester) async {
        BrowsePage.overrideChildren = DirectoryChildren(const [], const []);
        addTearDown(() => BrowsePage.overrideChildren = null);
        await _kur(tester, tema, const BrowsePage());
        _ustCubukDenetle(tester, tema, 'Notlar', eylem: 5);
        for (final ikon in [
          TarusIkon.ara,
          TarusIkon.yeniKlasor,
          TarusIkon.esitle,
        ]) {
          expect(find.byIcon(ikon), findsOneWidget);
        }
      });

      testWidgets('alt sayfalar (${tema.id})', (tester) async {
        for (final (sayfa, ad, eylem) in [
          (const HataBildirSayfasi(), 'Hata bildir', 0),
          (const HakkindaSayfasi(), 'Hakkında', 0),
          (const NcLoginPage(forceCurrentStep: .done), 'Hesap', 0),
          (const LogsPage(), 'Kayıtlar', 2),
        ]) {
          await _kur(tester, tema, const Scaffold(key: Key('kok')));
          Navigator.of(tester.element(find.byKey(const Key('kok'))))
              .push(MaterialPageRoute<void>(builder: (_) => sayfa))
              .ignore();
          await tester.pumpAndSettle();
          _ustCubukDenetle(tester, tema, ad, eylem: eylem, geri: true);
          await tester.tap(find.byIcon(TarusIkon.ustGeri));
          await tester.pumpAndSettle();
          expect(find.byKey(const Key('kok')), findsOneWidget, reason: ad);
          await tester.pumpWidget(const SizedBox());
        }
      });
    }

    testWidgets('dar telefonda (360) beş eylemin yanında ada yer kalır', (
      tester,
    ) async {
      BrowsePage.overrideChildren = DirectoryChildren(const [], const []);
      addTearDown(() => BrowsePage.overrideChildren = null);
      await _kur(
        tester,
        TarusTema.varsayilan,
        const BrowsePage(),
        genislik: 360,
      );
      // Test yazı tipi Inter'den geniş; «Notlar» Inter 17/700 ile 49,5,
      // 1,3 yazı ölçeğinde 64,3.
      final ad = tester.renderObject<RenderParagraph>(find.text('Notlar'));
      expect(ad.constraints.maxWidth, greaterThanOrEqualTo(65));
      expect(
        tester.getRect(find.byType(IconButton).first).left,
        greaterThanOrEqualTo(tester.getRect(find.text('Notlar')).right),
      );
    });

    testWidgets('alt satır yalnız bilgi verilince, 11,5 soluk', (tester) async {
      final tema = TarusTema.varsayilan;
      Future<void> kur(String? alt) => _kur(
        tester,
        tema,
        Scaffold(
          body: CustomScrollView(
            slivers: [TarusSayfaUstu(baslik: 'Notlar', altBaslik: alt)],
          ),
        ),
      );
      await kur(null);
      _ustCubukDenetle(tester, tema, 'Notlar', eylem: 0);
      await kur('12 not');
      final stil = tester.widget<Text>(find.text('12 not')).style!;
      expect((stil.fontSize, stil.color), (11.5, tema.renkler.muted));
      expect(tester.getRect(find.text('Notlar')).top, greaterThan(47));
      expect(tester.getRect(find.text('12 not')).bottom, lessThan(47 + 54));
    });
  });

  group('Hata bildir kabuk `HataBildirScreen` ile aynı', () {
    setUp(() {
      stows.url.value = 'https://not.ornek.test/';
      stows.username.value = 'pusula';
      stows.ncPassword.value = 'nes_deneme_belirteci_12345678901234';
    });
    tearDown(() {
      stows.url.value = stows.url.defaultValue;
      stows.username.value = stows.username.defaultValue;
      stows.ncPassword.value = stows.ncPassword.defaultValue;
    });

    /// Alanın çizilen kutusu (`constraints` yalnız ayrılan yeri büyütür).
    double kutu(WidgetTester tester, int i) => tester
        .getSize(
          find.descendant(
            of: find.byType(TextField).at(i),
            matching: find.byWidgetPredicate(
              (w) => w.runtimeType.toString() == '_BorderContainer',
            ),
          ),
        )
        .height;

    testWidgets('düzen ve ölçüler', (tester) async {
      for (final tema in TarusTema.hepsi) {
        await _kur(tester, tema, const HataBildirSayfasi(modul: 'Hesap'));
        final r = tema.renkler;
        final turler = [
          for (final (ad, renk) in [
            ('Hata', r.danger),
            ('Fikir', r.warning),
            ('Diğer', r.info),
          ])
            (
              find
                  .ancestor(of: find.text(ad), matching: find.byType(Material))
                  .first,
              renk,
            ),
        ];
        for (final (i, (bul, renk)) in turler.indexed) {
          final kare = tester.getRect(bul);
          expect(kare.height, 48);
          expect(kare.width, moreOrLessEquals((390 - 32 - 20) / 3));
          expect(kare.top, 47 + 54 + 16);
          final yuzey = tester.widget<Material>(bul);
          final kenar = (yuzey.shape! as RoundedRectangleBorder);
          expect(kenar.borderRadius, BorderRadius.circular(14));
          expect(kenar.side.color, i == 0 ? renk : r.border);
          if (i != 0) expect(yuzey.color, r.card);
        }

        // Etiketler kutunun üstünde, örnek yazı içinde.
        for (final (i, etiket, ornek, boy) in [
          (0, 'Başlık', 'Kısaca ne oldu?', 48.0),
          (
            1,
            'Açıklama: hangi ekranda, ne yaparken?',
            'Adım adım anlatın',
            150.0,
          ),
        ]) {
          final alan = tester.getRect(find.byType(TextField).at(i));
          expect(kutu(tester, i), boy, reason: etiket);
          expect(alan.height, boy, reason: etiket);
          expect(tester.getRect(find.text(etiket)).bottom, alan.top - 7);
          final e = tester.widget<Text>(find.text(etiket)).style!;
          expect((e.fontSize, e.fontWeight), (12, FontWeight.w600));
          final o = tester.renderObject<RenderParagraph>(find.text(ornek));
          expect(o.text.style!.fontSize, 16);
          expect(o.text.style!.color, r.muted);
        }
        expect(find.text('Ekran görüntüsü (isteğe bağlı)'), findsOneWidget);
        for (final ad in ['Görüntü ekle', 'Gönder']) {
          final cizilen = find
              .ancestor(of: find.text(ad), matching: find.byType(Material))
              .first;
          expect(tester.getSize(cizilen), const Size(390 - 32, 48), reason: ad);
        }
        expect(find.text('Görüntü ekle'), findsOneWidget);
        final bilgi = find.textContaining('Kayda eklenir: Not Mobil ');
        expect(tester.widget<Text>(bilgi).data, contains(HataBildir.surum));
        expect(tester.widget<Text>(bilgi).data, endsWith(' · Ekran: Hesap'));
        expect(tester.widget<Text>(bilgi).style!.fontSize, 11.5);
        expect(
          tester.getRect(bilgi).bottom,
          lessThan(tester.getRect(find.text('Gönder')).top),
        );
        expect(find.textContaining('Sürüm'), findsNothing);
      }
    });

    testWidgets('tür seçimi metinleri değiştirir; gövdede yalnız sunucunun '
        'kabul ettiği alanlar', (tester) async {
      final govdeler = <Map<String, dynamic>>[];
      final istemci = MockClient((istek) async {
        govdeler.add(jsonDecode(istek.body) as Map<String, dynamic>);
        return http.Response('{"durum":"iletildi"}', 201);
      });
      for (final (tur, baslik, aciklama, bitti) in [
        (
          'Hata',
          'Kısaca ne oldu?',
          'Adım adım anlatın',
          'Hata bildirimi gönderildi.',
        ),
        (
          'Fikir',
          'Önerinizin başlığı',
          'Fikrinizi anlatın',
          'Öneriniz gönderildi.',
        ),
        (
          'Diğer',
          'Kısa başlık',
          'Ne olduğunu anlatın',
          'Bildiriminiz gönderildi.',
        ),
      ]) {
        await _kur(tester, TarusTema.varsayilan, const Scaffold());
        Navigator.of(tester.element(find.byType(Scaffold)))
            .push(
              MaterialPageRoute<void>(
                builder: (_) => HataBildirSayfasi(httpClient: istemci),
              ),
            )
            .ignore();
        await tester.pumpAndSettle();
        await tester.tap(find.text(tur));
        await tester.pumpAndSettle();
        expect(find.text(baslik), findsOneWidget);
        expect(find.text(aciklama), findsOneWidget);
        expect(
          tester.getSemantics(find.text(tur)),
          isSemantics(isChecked: true, isInMutuallyExclusiveGroup: true),
        );

        final gonder = find.byType(FilledButton);
        expect(tester.widget<FilledButton>(gonder).onPressed, isNull);
        await tester.enterText(find.byType(TextField).at(0), ' $tur kaydı ');
        await tester.enterText(find.byType(TextField).at(1), 'ayrıntı');
        await tester.pumpAndSettle();
        await tester.tap(gonder);
        await tester.pumpAndSettle();
        expect(find.text(bitti), findsOneWidget);
        expect(find.byType(HataBildirSayfasi), findsNothing);
        await tester.pumpWidget(const SizedBox());
      }
      expect(govdeler.map((g) => g['title']), [
        'Hata kaydı',
        'Fikir kaydı',
        'Diğer kaydı',
      ]);
      // Türün ayrı alanı YOK: not `server/app.js` bilmediği alanı atıyor,
      // pusula `notlar/views.py` türü 'bug' yazıyor. Seçilen tür açıklamanın
      // ilk satırında gider (`kabuk_parcalar_test.dart`).
      for (final g in govdeler) {
        expect(g.keys, {
          'title',
          'description',
          'module',
          'screenshot',
          'meta',
        });
      }
    });

    testWidgets('bağlı değilken uyarı kalır, gönderilmez', (tester) async {
      stows.ncPassword.value = '';
      await _kur(tester, TarusTema.varsayilan, const HataBildirSayfasi());
      expect(find.textContaining('önce Pusula'), findsOneWidget);
      await tester.enterText(find.byType(TextField).at(0), 'a');
      await tester.enterText(find.byType(TextField).at(1), 'b');
      await tester.pumpAndSettle();
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull,
      );
    });

    test('kayıt bilgisi satırı', () {
      expect(
        const HataBildirCihazi(
          surum: '15',
          ad: 'Samsung SM-X200',
        ).satir('Not Mobil'),
        allOf(
          startsWith('Not Mobil ${HataBildir.surum} · '),
          endsWith(' 15 · Samsung SM-X200'),
        ),
      );
    });
  });

  testWidgets('hesap profili kabuk `HesapDuzeni` ölçülerinde', (tester) async {
    stows.username.value = 'elifkaya';
    stows.gorunenAd.value = 'Elif Kaya';
    stows.eposta.value = 'elif@ornek.test';
    addTearDown(() {
      stows.username.value = stows.username.defaultValue;
      stows.gorunenAd.value = stows.gorunenAd.defaultValue;
      stows.eposta.value = stows.eposta.defaultValue;
    });
    const ust = 47.0 + 54;
    for (final tema in TarusTema.hepsi) {
      await _kur(tester, tema, const NcLoginPage(forceCurrentStep: .done));
      final r = tema.renkler;
      final kapak = find.byWidgetPredicate(
        (w) => w is SvgPicture && w.fit == BoxFit.fill,
      );
      expect(tester.getRect(kapak), const Rect.fromLTWH(0, ust, 390, 275));

      final resim = find.byType(TarusKisiResmi);
      final kirpma = find.descendant(
        of: resim,
        matching: find.byType(ClipRRect),
      );
      expect(tester.getSize(kirpma), const Size.square(132));
      expect(
        tester.widget<ClipRRect>(kirpma).borderRadius,
        BorderRadius.circular(22),
      );
      final cerceve = find
          .ancestor(of: resim, matching: find.byType(DecoratedBox))
          .first;
      expect(
        tester.getRect(cerceve),
        const Rect.fromLTWH((390 - 144) / 2, ust + 275 - 190, 144, 144),
      );
      final susleme =
          tester.widget<DecoratedBox>(cerceve).decoration as BoxDecoration;
      expect(susleme.borderRadius, BorderRadius.circular(26));
      expect(susleme.border, Border.all(color: r.bg, width: 4));

      final ad = tester.widget<Text>(find.text('Elif Kaya')).style!;
      expect((ad.fontSize, ad.fontWeight), (32, FontWeight.w800));
      expect(
        tester.getRect(find.text('Elif Kaya')).top,
        tester.getRect(cerceve).bottom + 10,
      );
      // Hap rozet yok: kabuk alt satırı.
      final alt = tester.widget<Text>(find.text('Pusula hesabı')).style!;
      expect(
        (alt.fontSize, alt.fontWeight, alt.color),
        (14, FontWeight.w700, r.accentText),
      );
      expect(find.text('PUSULA HESABI'), findsNothing);
      expect(find.text('elif@ornek.test'), findsOneWidget);
    }
    // Ad sonradan gelince ekran yenilenir.
    stows.gorunenAd.value = 'Elif Demir';
    await tester.pumpAndSettle();
    expect(find.text('Elif Demir'), findsOneWidget);
  });

  testWidgets('girişte üst çubuk yok; geri oku yerleşimi itmez', (
    tester,
  ) async {
    final tema = TarusTema.varsayilan;
    List<Rect> yerler() => [
      tester.getRect(find.byType(TarusNotIsareti)),
      tester.getRect(find.textContaining('tarus Not', findRichText: true)),
      tester.getRect(_koseli(find.byType(NcLoginPage), 16)),
    ];

    // Açılıştaki giriş: geri yok.
    await _kur(tester, tema, const NcLoginPage(forceCurrentStep: .nc));
    expect(find.byType(AppBar), findsNothing);
    expect(find.byType(TarusGeriDugmesi), findsNothing);
    final kok = yerler();
    // İşaretin üstü ile kartın altı güvenli alanın (47 üst, 34 alt) ortasında.
    expect(
      (kok.first.top + kok.last.bottom) / 2,
      moreOrLessEquals((47 + 844 - 34) / 2, epsilon: 0.5),
    );
    expect(kok.first.center.dx, 195);
    expect(kok.last.center.dx, 195);

    // Uygulama içinden açılan giriş.
    await _kur(tester, tema, const Scaffold(key: Key('kok')));
    Navigator.of(tester.element(find.byKey(const Key('kok'))))
        .push(
          MaterialPageRoute<void>(
            builder: (_) => const NcLoginPage(forceCurrentStep: .nc),
          ),
        )
        .ignore();
    await tester.pumpAndSettle();
    expect(find.byType(AppBar), findsNothing);
    expect(find.text('Giriş yap'), findsNothing);
    expect(yerler(), kok);
    final yuzeyBul = find.descendant(
      of: find.byType(TarusGeriDugmesi),
      matching: find.byType(Material),
    );
    expect(tester.getRect(yuzeyBul), const Rect.fromLTWH(14, 47 + 5, 44, 44));
    final yuzey = tester.widget<Material>(yuzeyBul);
    expect(yuzey.color, Colors.transparent);
    expect((yuzey.shape! as OutlinedBorder).side, BorderSide.none);
    await tester.tap(find.byType(TarusGeriDugmesi));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('kok')), findsOneWidget);
  });

  testWidgets('tema penceresi ortada, sekiz satır', (tester) async {
    await _kur(
      tester,
      TarusTema.varsayilan,
      const Scaffold(body: TarusTemaSatiri()),
    );
    await tester.tap(find.byType(TarusTemaSatiri));
    await tester.pumpAndSettle();
    final pencere = tester.getRect(
      find
          .descendant(of: find.byType(Dialog), matching: find.byType(Material))
          .first,
    );
    // Güvenli alanın (47 üst, 34 alt) ortası.
    expect(
      pencere.center.dy,
      moreOrLessEquals((47 + 844 - 34) / 2, epsilon: 1),
    );
    for (final tema in TarusTema.hepsi) {
      expect(
        find.descendant(
          of: find.byType(TarusTemaSecici),
          matching: find.text(tema.ad),
        ),
        findsOneWidget,
      );
    }
    await tester.tap(find.text('Kahve'));
    await tester.pumpAndSettle();
    expect(stows.tarusTema.value, 'sand');
    expect(find.byType(TarusTemaSecici), findsNothing);
  });

  test('kişi resmi köşesi kabuk `KisiResmi` ile aynı', () {
    expect(TarusKisiResmi.kose(88), 16);
    expect(TarusKisiResmi.kose(44), 16);
    expect(TarusKisiResmi.kose(36), 14);
    expect(TarusKisiResmi.basHarfler('ilker ışık'), 'İI');
    expect(TarusKisiResmi.basHarfler(''), '?');
  });

  testWidgets('koyu temada not önizlemesi simsiyah değil, kart renginde', (
    tester,
  ) async {
    await tester.runAsync(() async {
      await FileManager.init(shouldWatchRootDirectory: false);
      // Beyaz kağıtlı kayıtlı önizleme.
      final kayit = ui.PictureRecorder();
      Canvas(kayit).drawColor(Colors.white, BlendMode.src);
      final resim = await kayit.endRecording().toImage(40, 40);
      final png = await resim.toByteData(format: ui.ImageByteFormat.png);
      final dosya = FileManager.getFile('/dolu${Editor.extension}.p');
      await dosya.create(recursive: true);
      await dosya.writeAsBytes(png!.buffer.asUint8List());
    });
    final tema = TarusTema.bul('ocean')!;
    for (final yol in ['/dolu', '/bos']) {
      await _kur(
        tester,
        tema,
        Center(
          child: RepaintBoundary(
            key: const Key('kart'),
            child: SizedBox(
              width: 170,
              height: 200,
              child: PreviewCard(
                filePath: yol,
                toggleSelection: (_, _) {},
                selected: false,
                isAnythingSelected: false,
              ),
            ),
          ),
        ),
      );
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
      });
      await tester.pumpAndSettle();
      final sinir = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(const Key('kart')),
      );
      final piksel = await tester.runAsync(() async {
        final resim = await sinir.toImage();
        final veri = (await resim.toByteData())!;
        final i = (20 * resim.width + 20) * 4;
        return Color.fromARGB(
          255,
          veri.getUint8(i),
          veri.getUint8(i + 1),
          veri.getUint8(i + 2),
        );
      });
      expect(piksel, tema.renkler.card, reason: yol);
    }
  });
}
