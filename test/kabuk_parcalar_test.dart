import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:logging/logging.dart';
import 'package:saber/components/baglam_menusu.dart';
import 'package:saber/components/home/delete_folder_button.dart';
import 'package:saber/components/home/delete_note_button.dart';
import 'package:saber/components/home/kategori_filtre_sekmeleri.dart';
import 'package:saber/components/home/kategori_rozeti.dart';
import 'package:saber/components/home/kategori_secim_dialog.dart';
import 'package:saber/components/home/new_folder_dialog.dart';
import 'package:saber/components/home/secim_cubugu.dart';
import 'package:saber/components/nextcloud/hesap_silme_dialog.dart';
import 'package:saber/components/settings/settings_dropdown.dart';
import 'package:saber/components/settings/settings_subtitle.dart';
import 'package:saber/components/settings/settings_switch.dart';
import 'package:saber/components/settings/tarus_tema_secici.dart';
import 'package:saber/data/file_manager/file_manager.dart';
import 'package:saber/data/flavor_config.dart';
import 'package:saber/data/nextcloud/hata_bildir.dart';
import 'package:saber/data/nextcloud/nextcloud_client_extension.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/data/sentry/sentry_init.dart';
import 'package:saber/data/tarus_tema.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/pages/home/settings.dart';
import 'package:saber/pages/logs.dart';
import 'package:saber/pages/user/hakkinda_sayfasi.dart';
import 'package:saber/pages/user/hata_bildir_sayfasi.dart';
import 'package:saber/pages/user/login.dart';
import 'package:saber/tarus/kategori.dart';
import 'package:saber/tarus/tarus_bildirim.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_tema_kur.dart';

import 'utils/test_mock_channel_handlers.dart';
import 'utils/test_user.dart';

/// Not'un ortak parçaları kabuk mobil ile aynı ölçü ve biçimde kalır
/// (kullanıcı kararı 2026-12-22). Kaynak: tarus-kabuk `mobil/components`
/// (`HesapDuzeni`, `Kart`, `AppModal`, `PencereParcalari`, `Dugme`,
/// `EmptyState`, `Notice`, `DilSatiri`, `BaglamMenusu`).

final _temalar = [TarusTema.varsayilan, TarusTema.bul('ocean')!];

Future<void> _kur(WidgetTester tester, TarusTema tema, Widget cocuk) async {
  tester.view
    ..physicalSize = const Size(390, 844)
    ..devicePixelRatio = 1
    ..padding = const FakeViewPadding(top: 47, bottom: 34)
    ..viewPadding = const FakeViewPadding(top: 47, bottom: 34);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(theme: TarusTemaKur.kur(tema), home: cocuk),
    ),
  );
  await tester.pumpAndSettle();
}

/// [pencere]yi `showDialog` ile açar.
Future<void> _ac(WidgetTester tester, TarusTema tema, Widget pencere) async {
  await _kur(tester, tema, const Scaffold());
  showDialog<void>(
    context: tester.element(find.byType(Scaffold)),
    builder: (_) => pencere,
  ).ignore();
  await tester.pumpAndSettle();
}

TextStyle _stil(WidgetTester tester, Finder yazi) => tester
    .renderObject<RenderParagraph>(
      find.descendant(of: yazi, matching: find.byType(RichText)).first,
    )
    .text
    .style!;

/// Pencerenin çizilen yüzeyi.
Finder get _yuzey => find
    .descendant(of: find.byType(Dialog), matching: find.byType(Material))
    .first;

/// Düğmenin çizilen yüzeyi.
Finder _dugmeYuzeyi(String ad) =>
    find.ancestor(of: find.text(ad), matching: find.byType(Material)).first;

/// [icinde] altında dolgusu ya da kenarı olan köşeli kutu (rozet).
Finder _kutu(Finder icinde) => find.descendant(
  of: icinde,
  matching: find.byWidgetPredicate((w) {
    if (w is! DecoratedBox) return false;
    final s = w.decoration;
    return s is BoxDecoration &&
        s.borderRadius != null &&
        (s.color != null || s.border != null);
  }),
);

List<File> _kaynaklar() => [
  for (final f in Directory('lib').listSync(recursive: true))
    if (f is File && f.path.endsWith('.dart') && !f.path.contains('.g.dart')) f,
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupMockPathProvider();
  disableSentryForTesting();
  FlavorConfig.setup();
  setUpAll(() => FileManager.init(shouldWatchRootDirectory: false));
  setUp(() async {
    await LocaleSettings.setLocaleRaw('tr');
    stows.lastStorageQuota.value = TestUser.getQuota();
  });
  tearDown(() {
    stows.lastStorageQuota.value = null;
    stows.locale.value = stows.locale.defaultValue;
  });

  group('Ayarlar ve Hesap satırı kabuk `HesapSatiri` ile aynı', () {
    testWidgets('ölçü ve renkler', (tester) async {
      for (final tema in _temalar) {
        final r = tema.renkler;
        for (final tehlike in [false, true]) {
          await _kur(
            tester,
            tema,
            Scaffold(
              body: Column(
                children: [
                  AyarSatiri(
                    ikon: TarusIkon.tema,
                    baslik: 'Tema',
                    aciklama: 'Görünüm',
                    deger: 'Modern Işık',
                    tehlike: tehlike,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          );
          final satir = tester.getRect(find.byType(AyarSatiri));
          expect(satir.height, 52);
          final kutu = _kutu(find.byType(AyarSatiri));
          expect(tester.getRect(kutu), const Rect.fromLTWH(14, 9, 34, 34));
          final sus = tester.widget<DecoratedBox>(kutu).decoration;
          expect(
            sus,
            BoxDecoration(
              color: (tehlike ? r.danger : r.accent).withValues(
                alpha: 0x12 / 0xFF,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
          );
          final ikon = tester.widget<Icon>(find.byIcon(TarusIkon.tema));
          expect(ikon.size, 16);
          expect(ikon.color, tehlike ? r.dangerText : r.accentText);
          final baslik = _stil(tester, find.text('Tema'));
          expect(
            (baslik.fontSize, baslik.fontWeight, baslik.color),
            (13, FontWeight.w600, tehlike ? r.dangerText : r.text),
          );
          expect(tester.getRect(find.text('Tema')).left, 14 + 34 + 12);
          final aciklama = _stil(tester, find.text('Görünüm'));
          expect((aciklama.fontSize, aciklama.color), (11, r.muted));
          final deger = _stil(tester, find.text('Modern Işık'));
          expect((deger.fontSize, deger.color), (12.5, r.muted2));
          final ok = find.byIcon(TarusIkon.ileri);
          expect(tester.getSize(ok), const Size.square(15));
          expect(tester.widget<Icon>(ok).color, r.muted);
          expect(tester.getRect(ok).right, 390 - 14);
        }
      }
    });

    testWidgets('Ayarlar ve Hesap yalnız bu satırı kullanır', (tester) async {
      await _kur(tester, TarusTema.varsayilan, const SettingsPage());
      final gorulen = <String>{};
      for (var i = 0; i < 12; i++) {
        expect(find.byType(ListTile), findsNothing);
        expect(find.byType(SwitchListTile), findsNothing);
        for (final s in tester.widgetList<AyarSatiri>(
          find.byType(AyarSatiri),
        )) {
          gorulen.add(s.baslik);
        }
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -400));
        await tester.pumpAndSettle();
      }
      expect(gorulen, containsAll(['Tema', 'Hata bildir', 'Hakkında']));

      // Oturumsuz Ayarlar kotayı siler; bilinmeyen kotada çubuk hep döner.
      stows.lastStorageQuota.value = TestUser.getQuota();
      await _kur(
        tester,
        TarusTema.varsayilan,
        const NcLoginPage(forceCurrentStep: .done),
      );
      expect(find.byType(ListTile), findsNothing);
      expect(find.byType(AyarSatiri), findsWidgets);
      await tester.scrollUntilVisible(
        find.text('Hesabı sil'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        tester
            .widget<AyarSatiri>(find.widgetWithText(AyarSatiri, 'Hesabı sil'))
            .tehlike,
        isTrue,
      );
    });

    testWidgets('anahtar satırı bütünüyle dokunulur ve 52 kalır', (
      tester,
    ) async {
      await _kur(
        tester,
        TarusTema.varsayilan,
        Scaffold(
          body: Column(
            children: [
              SettingsSwitch(
                title: 'Gri',
                icon: TarusIkon.griTon,
                pref: stows.preferGreyscale,
              ),
            ],
          ),
        ),
      );
      final satir = find.byType(AyarSatiri);
      final once = stows.preferGreyscale.value;
      addTearDown(() => stows.preferGreyscale.value = once);
      expect(tester.getSize(satir).height, 52);
      await tester.tapAt(tester.getTopLeft(satir) + const Offset(70, 10));
      await tester.pumpAndSettle();
      expect(stows.preferGreyscale.value, !once);
    });

    testWidgets('bölüm: 11/700 etiket, tam genişlikte ince çizgi', (
      tester,
    ) async {
      final tema = TarusTema.varsayilan;
      await _kur(
        tester,
        tema,
        const Scaffold(
          body: Column(
            children: [
              TarusBolumEtiketi('Görünüm'),
              AyarGrubu(
                children: [
                  AyarSatiri(ikon: TarusIkon.tema, baslik: 'Bir'),
                  AyarSatiri(ikon: TarusIkon.tema, baslik: 'İki'),
                ],
              ),
            ],
          ),
        ),
      );
      final e = _stil(tester, find.text('GÖRÜNÜM'));
      expect(
        (e.fontSize, e.fontWeight, e.letterSpacing, e.color),
        (11, FontWeight.w700, 0.4, tema.renkler.muted),
      );
      expect(tester.getRect(find.text('GÖRÜNÜM')).left, 2);
      final cizgi = tester.widget<Divider>(find.byType(Divider));
      expect((cizgi.color, cizgi.indent), (tema.renkler.border2, null));
    });

    testWidgets('çıkış düğmesi kabuk `HesapCikisDugmesi`', (tester) async {
      for (final tema in _temalar) {
        final r = tema.renkler;
        await _kur(tester, tema, const NcLoginPage(forceCurrentStep: .done));
        await tester.scrollUntilVisible(
          find.text('Oturumu kapat'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        final yuzeyBul = _dugmeYuzeyi('Oturumu kapat');
        final yuzey = tester.widget<Material>(yuzeyBul);
        expect(tester.getSize(yuzeyBul).height, 48);
        expect(yuzey.color, Colors.transparent);
        final bicim = yuzey.shape! as RoundedRectangleBorder;
        expect(bicim.borderRadius, BorderRadius.circular(14));
        expect(bicim.side.color, r.border);
        final yazi = _stil(tester, find.text('Oturumu kapat'));
        expect(
          (yazi.fontSize, yazi.fontWeight, yazi.color),
          (14, FontWeight.w700, r.text),
        );
        expect(tester.getSize(find.byIcon(TarusIkon.cikis)).height, 17);
      }
    });

    testWidgets('çıkış onayı temizken nötr, not kaybolacaksa kırmızı', (
      tester,
    ) async {
      final eskiKok = FileManager.documentsDirectory;
      final eskiHttp = HttpOverrides.current;
      final kok = Directory.systemTemp.createTempSync('not-cikis');
      HttpOverrides.global = null;
      // Yerel sahte sunucu: yalnız kök klasör var, yani yerel not eşitlenmemiş.
      final sunucu = (await tester.runAsync(
        () => HttpServer.bind(InternetAddress.loopbackIPv4, 0),
      ))!;
      sunucu.listen((istek) {
        istek.response
          ..statusCode = istek.method == 'PROPFIND' ? 207 : 404
          ..headers.contentType = ContentType('application', 'xml')
          ..write(
            istek.method == 'PROPFIND'
                ? '<?xml version="1.0"?><d:multistatus xmlns:d="DAV:">'
                      '<d:response><d:href>/remote.php/webdav/Saber/</d:href>'
                      '<d:propstat><d:prop><d:resourcetype><d:collection/>'
                      '</d:resourcetype></d:prop>'
                      '<d:status>HTTP/1.1 200 OK</d:status></d:propstat>'
                      '</d:response></d:multistatus>'
                : '',
          )
          ..close();
      });
      FileManager.documentsDirectory = kok.path;
      NextcloudClientExtension.testSunucusu = Uri.parse(
        'http://127.0.0.1:${sunucu.port}',
      );
      addTearDown(() async {
        stows.username.value = '';
        stows.ncPassword.value = '';
        NextcloudClientExtension.testSunucusu = null;
        FileManager.documentsDirectory = eskiKok;
        HttpOverrides.global = eskiHttp;
        await sunucu.close(force: true);
        kok.deleteSync(recursive: true);
      });

      Future<void> dene(
        TarusTema tema, {
        required String baslik,
        required String dugme,
        required bool kirmizi,
      }) async {
        final r = tema.renkler;
        await _kur(tester, tema, const NcLoginPage(forceCurrentStep: .done));
        await tester.scrollUntilVisible(
          find.text('Oturumu kapat'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('Oturumu kapat'));
        // Denetim gerçek dosya ve ağ işi yapar; bekleme penceresi kapanana
        // kadar gerçek zamanda ilerlenir.
        final cik = find.widgetWithText(FilledButton, dugme);
        for (var i = 0; i < 100 && cik.evaluate().isEmpty; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump(const Duration(milliseconds: 50));
        }
        await tester.pumpAndSettle();
        final pencere = find.byType(Dialog);
        expect(
          find.descendant(of: pencere, matching: find.text(baslik)),
          findsWidgets,
        );
        final zemin = tester
            .widget<Material>(
              find.descendant(of: cik, matching: find.byType(Material)).first,
            )
            .color;
        expect(
          zemin,
          kirmizi ? r.danger.withValues(alpha: 0x14 / 0xFF) : r.actionPrimary,
        );
        final ikon = tester.widget<Icon>(
          find.descendant(of: pencere, matching: find.byType(Icon)).first,
        );
        expect(ikon.color, kirmizi ? r.warningText : r.accentText);
      }

      for (final tema in _temalar) {
        // Cihazda not yok: kaybolacak bir şey yok.
        await dene(
          tema,
          baslik: 'Oturumu kapat',
          dugme: 'Oturumu kapat',
          kirmizi: false,
        );
        final not = File('${kok.path}/a.sbn2')..writeAsStringSync('x');
        // Sunucuya ulaşılamadı (oturum bilgisi yok).
        await dene(
          tema,
          baslik: 'Eşitleme denetlenemedi',
          dugme: 'Yine de çık',
          kirmizi: true,
        );
        // Sunucuya ulaşıldı, not orada yok.
        stows.username.value = 'pusula-42';
        stows.ncPassword.value = 'deneme';
        await dene(
          tema,
          baslik: 'Eşitlenmemiş değişiklik var',
          dugme: 'Yine de çık',
          kirmizi: true,
        );
        stows.username.value = '';
        stows.ncPassword.value = '';
        not.deleteSync();
      }
      // HTTP istemcisinin boşta bağlantı sayacı bitsin.
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    });

    testWidgets('seçenekli satır pencereyle seçilir (kabuk `DilSatiri`)', (
      tester,
    ) async {
      final tema = TarusTema.varsayilan;
      await _kur(
        tester,
        tema,
        Scaffold(
          body: SettingsDropdown(
            title: 'Dil',
            pref: stows.locale,
            options: const [
              ToggleButtonsOption('', Text('Otomatik')),
              ToggleButtonsOption('tr', Text('Türkçe')),
            ],
          ),
        ),
      );
      expect(find.text('Otomatik'), findsOneWidget);
      await tester.tap(find.text('Dil'));
      await tester.pumpAndSettle();
      expect(find.byType(TarusDialog), findsOneWidget);
      final yuzeyler = [
        for (final ad in ['Otomatik', 'Türkçe'])
          find
              .descendant(
                of: find.widgetWithText(TarusSecenekSatiri, ad),
                matching: find.byType(Material),
              )
              .first,
      ];
      for (final (i, y) in yuzeyler.indexed) {
        final m = tester.widget<Material>(y);
        expect(tester.getSize(y).height, 52);
        expect(m.color, i == 0 ? tema.renkler.accentSoft : tema.renkler.card);
        final b = m.shape! as RoundedRectangleBorder;
        expect(b.borderRadius, BorderRadius.circular(14));
        expect(
          b.side.color,
          i == 0 ? tema.renkler.accent : tema.renkler.border,
        );
      }
      await tester.tap(find.text('Türkçe'));
      await tester.pumpAndSettle();
      expect(stows.locale.value, 'tr');
      expect(find.byType(TarusDialog), findsNothing);
    });
  });

  testWidgets('boş durum kabuk `EmptyState` ile aynı', (tester) async {
    for (final tema in _temalar) {
      final r = tema.renkler;
      await _kur(
        tester,
        tema,
        const Scaffold(
          body: TarusBosDurum(baslik: 'Henüz not yok', aciklama: 'Ekleyin'),
        ),
      );
      final kutu = _kutu(find.byType(TarusBosDurum));
      expect(tester.getSize(kutu), const Size.square(56));
      expect(
        tester.widget<DecoratedBox>(kutu).decoration,
        BoxDecoration(
          color: r.accent.withValues(alpha: tema.acik ? 0.12 : 0.18),
          borderRadius: BorderRadius.circular(18),
        ),
      );
      final ikon = tester.widget<Icon>(find.byType(Icon));
      expect((ikon.size, ikon.color), (24, r.accentText));
      final b = _stil(tester, find.text('Henüz not yok'));
      expect((b.fontSize, b.fontWeight), (15, FontWeight.w700));
      expect(
        tester.getRect(find.text('Henüz not yok')).top,
        tester.getRect(kutu).bottom + 4 + 8,
      );
      final a = _stil(tester, find.text('Ekleyin'));
      expect((a.fontSize, a.height, a.color), (14, 20 / 14, r.muted2));
    }
  });

  group('pencere kabuk `AppModal` ile aynı', () {
    testWidgets('köşe, başlık, bölmeler', (tester) async {
      for (final tema in _temalar) {
        final r = tema.renkler;
        await _ac(
          tester,
          tema,
          TarusDialog(
            title: const Text('Klasör ekle'),
            altBaslik: 'Notlar',
            content: const Text('Gövde'),
            actions: [
              TarusDialogDugmesi(onPressed: () {}, child: const Text('Vazgeç')),
              TarusDialogDugmesi(onPressed: () {}, child: const Text('Kaydet')),
            ],
          ),
        );
        final yuzey = tester.widget<Material>(_yuzey);
        final kare = tester.getRect(_yuzey);
        expect((kare.left, kare.right), (20, 370));
        expect(yuzey.color, r.modalBg);
        expect(yuzey.elevation, 24);
        final bicim = yuzey.shape! as RoundedRectangleBorder;
        expect(bicim.borderRadius, BorderRadius.circular(24));
        expect(bicim.side.color, r.border);
        expect(
          tester.widget<ModalBarrier>(find.byType(ModalBarrier).last).color,
          Colors.black.withValues(alpha: 0.7),
        );

        final baslik = _stil(tester, find.text('Klasör ekle'));
        expect(
          (baslik.fontSize, baslik.fontWeight, baslik.height, baslik.color),
          (17, FontWeight.w700, 22 / 17, r.text),
        );
        final baslikYeri = tester.getRect(find.text('Klasör ekle'));
        expect(baslikYeri.topLeft, kare.topLeft + const Offset(20, 16));
        final bilgi = _stil(tester, find.text('Notlar'));
        expect((bilgi.fontSize, bilgi.color), (12, r.muted));
        expect(tester.getRect(find.text('Notlar')).top, baslikYeri.bottom + 4);

        final kapat = find.descendant(
          of: find.byType(IconButton),
          matching: find.byType(Material),
        );
        expect(
          tester.getRect(kapat),
          Rect.fromLTWH(kare.right - 10 - 44, kare.top + 5, 44, 44),
        );
        expect(tester.getSize(find.byIcon(TarusIkon.kapat)).height, 20);

        final govde = _stil(tester, find.text('Gövde'));
        expect((govde.fontSize, govde.color), (14, r.text));
        // Başlık 16 + 22 + 4 + 16 + 12; gövde üst boşluğu 12.
        expect(
          tester.getRect(find.text('Gövde')).topLeft,
          kare.topLeft + const Offset(20, 70 + 12),
        );
        // Altlık: ayırıcı, 12 üst boşluk, 48 düğmeler, ara 8, alt boşluk 16.
        final vazgec = tester.getRect(_dugmeYuzeyi('Vazgeç'));
        final kaydet = tester.getRect(_dugmeYuzeyi('Kaydet'));
        expect((vazgec.height, kaydet.height), (48, 48));
        expect(kaydet.left - vazgec.right, 8);
        expect(kare.bottom - kaydet.bottom, 16);
        expect(
          kaydet.top - tester.getRect(find.text('Gövde')).bottom,
          moreOrLessEquals(16 + 12, epsilon: 1),
        );
      }
    });

    testWidgets('geniş ekranda en çok 420', (tester) async {
      await _ac(
        tester,
        TarusTema.varsayilan,
        const TarusDialog(title: Text('A'), content: Text('B')),
      );
      tester.view.physicalSize = const Size(1024, 844);
      await tester.pumpAndSettle();
      expect(tester.getSize(_yuzey).width, 420);
    });

    testWidgets('alan etiketi kutunun üstünde (kabuk `GirisAlani`)', (
      tester,
    ) async {
      final tema = TarusTema.varsayilan;
      await _ac(
        tester,
        tema,
        NewFolderDialog(createFolder: (_) {}, doesFolderExist: (_) => false),
      );
      final etiket = find.text(t.home.newFolder.folderName);
      final alan = find.byType(TextField);
      final susleme = tester.widget<TextField>(alan).decoration!;
      expect(susleme.labelText, isNull);
      expect(susleme.prefixIcon, isNull);
      final e = _stil(tester, etiket);
      expect((e.fontSize, e.color), (12, tema.renkler.muted));
      expect(tester.getRect(etiket).bottom, tester.getRect(alan).top - 6);
      expect(tester.getSize(alan).height, 44);
      expect(tester.widget<TextField>(alan).style!.fontSize, 15);
      final kenar = susleme.enabledBorder! as OutlineInputBorder;
      expect(kenar.borderRadius, BorderRadius.circular(12));
      expect(kenar.borderSide.color, tema.renkler.border);
      // Ekran okuyucu alan adını yine söyler.
      expect(
        find.bySemanticsLabel(RegExp(t.home.newFolder.folderName)),
        findsOneWidget,
      );
    });

    testWidgets('seçim satırı kabuk `ListeSatiri`', (tester) async {
      final tema = TarusTema.varsayilan;
      await _ac(tester, tema, const TarusTemaSecici());
      final satirlar = find.byType(TarusListeSatiri);
      expect(satirlar, findsNWidgets(TarusTema.hepsi.length));
      expect(tester.getSize(satirlar.first).height, greaterThanOrEqualTo(44));
      expect(_stil(tester, find.text(tema.ad)).fontWeight, FontWeight.w700);
      expect(tester.getSize(find.byIcon(TarusIkon.tamam)).height, 16);
    });
  });

  testWidgets('onay kabuk `Notice.confirm` ile aynı', (tester) async {
    for (final tema in _temalar) {
      final r = tema.renkler;
      await _ac(
        tester,
        tema,
        TarusOnay(
          baslik: 'Silinsin mi?',
          mesaj: 'Geri alınamaz.',
          renk: r.dangerText,
          dugmeler: [
            TarusDialogDugmesi(onPressed: () {}, child: const Text('Vazgeç')),
            TarusDialogDugmesi(
              isDestructiveAction: true,
              onPressed: () {},
              child: const Text('Sil'),
            ),
          ],
        ),
      );
      final bicim = tester.widget<Material>(_yuzey).shape!;
      expect(
        (bicim as RoundedRectangleBorder).borderRadius,
        BorderRadius.circular(24),
      );
      final b = _stil(tester, find.text('Silinsin mi?'));
      expect((b.fontSize, b.fontWeight), (17, FontWeight.w700));
      expect(b.letterSpacing ?? 0, 0);
      final m = _stil(tester, find.text('Geri alınamaz.'));
      expect((m.fontSize, m.height), (13.5, 20 / 13.5));
      final daire = find.byWidgetPredicate(
        (w) =>
            w is Container &&
            (w.decoration as BoxDecoration?)?.shape == BoxShape.circle,
      );
      expect(tester.getSize(daire), const Size.square(52));
      expect(
        (tester.widget<Container>(daire).decoration! as BoxDecoration).color,
        r.dangerText.withValues(alpha: 0x24 / 0xFF),
      );
      final vazgec = tester.getRect(_dugmeYuzeyi('Vazgeç'));
      final sil = tester.getRect(_dugmeYuzeyi('Sil'));
      expect((vazgec.height, sil.height), (46, 46));
      expect(sil.left - vazgec.right, 10);
      expect(
        tester.widget<Material>(_dugmeYuzeyi('Sil')).color,
        r.danger.withValues(alpha: 0x14 / 0xFF),
      );
      expect(_stil(tester, find.text('Sil')).color, r.dangerText);
    }
  });

  testWidgets('etkin olmayan pencere düğmesi rengini korur, soluklaşır', (
    tester,
  ) async {
    for (final tema in _temalar) {
      final r = tema.renkler;
      await _kur(
        tester,
        tema,
        const Scaffold(
          body: TarusDugmeSirasi([
            TarusDialogDugmesi(
              isDestructiveAction: true,
              onPressed: null,
              child: Text('Sil'),
            ),
            TarusDialogDugmesi(onPressed: null, child: Text('Kaydet')),
          ]),
        ),
      );
      for (final (ad, zemin, yazi) in [
        ('Sil', r.danger.withValues(alpha: 0x14 / 0xFF), r.dangerText),
        ('Kaydet', r.actionPrimary, Colors.white),
      ]) {
        expect(tester.widget<Material>(_dugmeYuzeyi(ad)).color, zemin);
        expect(_stil(tester, find.text(ad)).color, yazi);
        final soluk = tester.widget<Opacity>(
          find
              .ancestor(of: find.text(ad), matching: find.byType(Opacity))
              .first,
        );
        expect(soluk.opacity, 0.55);
      }
    }
  });

  group('silme penceresi kabuk onayı', () {
    void onayMi(WidgetTester tester, TarusTema tema, String baslik, String m) {
      expect(find.byType(TarusOnay), findsOneWidget);
      expect(find.text(baslik), findsOneWidget);
      expect(find.text(m), findsOneWidget);
      final ikon = tester.widget<Icon>(
        find
            .descendant(of: find.byType(Dialog), matching: find.byType(Icon))
            .first,
      );
      expect((ikon.icon, ikon.color), (TarusIkon.sil, tema.renkler.dangerText));
      expect(find.text('Vazgeç'), findsOneWidget);
      expect(find.text('Sil'), findsOneWidget);
    }

    testWidgets('not: yalnız ad yazar, kutusuz siler', (tester) async {
      final eskiKok = FileManager.documentsDirectory;
      final kok = Directory.systemTemp.createTempSync('not-sil');
      FileManager.documentsDirectory = kok.path;
      addTearDown(() {
        FileManager.documentsDirectory = eskiKok;
        kok.deleteSync(recursive: true);
      });
      final not = File('${kok.path}/Klasör/Saha notu.sbn2')
        ..createSync(recursive: true);
      final kalan = File('${kok.path}/Klasör/Keşif.sbn2')..createSync();
      var birakildi = 0;
      final tema = TarusTema.varsayilan;
      Widget dugme(List<String> yollar) => Scaffold(
        body: DeleteNoteButton(
          filesToDelete: yollar,
          unselectNotes: () => birakildi++,
        ),
      );

      await _kur(tester, tema, dugme(['/a', '/b/c', '/d']));
      await tester.tap(find.byType(DeleteNoteButton));
      await tester.pumpAndSettle();
      onayMi(tester, tema, 'Seçilenleri sil', '3 not kalıcı olarak silinecek.');

      await _kur(tester, tema, dugme(['/Klasör/Saha notu']));
      await tester.tap(find.byType(DeleteNoteButton));
      await tester.pumpAndSettle();
      onayMi(tester, tema, 'Notu sil', '“Saha notu” kalıcı olarak silinecek.');
      expect(find.byType(Checkbox), findsNothing);

      await tester.tap(find.text('Vazgeç'));
      await tester.pumpAndSettle();
      expect((not.existsSync(), birakildi), (true, 0));

      await tester.tap(find.byType(DeleteNoteButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sil'));
      for (var i = 0; i < 100 && birakildi == 0; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.pumpAndSettle();
      expect((not.existsSync(), kalan.existsSync()), (false, true));
      expect(birakildi, 1);
      expect(find.byType(TarusOnay), findsNothing);
    });

    testWidgets(
      'dolu klasör kutu işaretlenmeden silinmez, boş klasör silinir',
      (tester) async {
        final tema = TarusTema.varsayilan;
        for (final bos in [false, true]) {
          final silinen = <String>[];
          await _kur(tester, tema, const Scaffold());
          DeleteFolderButton.dialogAc(
            tester.element(find.byType(Scaffold)),
            folderName: 'Projeler',
            deleteFolder: (ad) async => silinen.add(ad),
            isFolderEmpty: (_) async => bos,
          ).ignore();
          await tester.pumpAndSettle();
          onayMi(
            tester,
            tema,
            'Klasörü sil',
            bos
                ? '“Projeler” silinecek.'
                : '“Projeler” ve içindekiler silinecek.',
          );
          if (bos) {
            expect(find.byType(Checkbox), findsNothing);
          } else {
            await tester.tap(find.text('Sil'));
            await tester.pumpAndSettle();
            expect(silinen, isEmpty);
            await tester.tap(find.byType(Checkbox));
            await tester.pumpAndSettle();
          }
          await tester.tap(find.text('Sil'));
          await tester.pumpAndSettle();
          expect(silinen, ['Projeler']);
          expect(find.byType(TarusOnay), findsNothing);
        }
      },
    );
  });

  testWidgets('pencere ve basılı tutma menüsü düğmeleri Inter', (tester) async {
    void denetle(Iterable<String> adlar) {
      for (final ad in adlar) {
        final s = _stil(
          tester,
          find.descendant(
            of: find.byWidgetPredicate((w) => w is ButtonStyleButton),
            matching: find.text(ad),
          ),
        );
        expect(
          (s.fontFamily, s.fontSize, s.fontWeight),
          (tarusYaziTipi, 14, FontWeight.w700),
          reason: ad,
        );
      }
    }

    TarusDialogDugmesi d(String ad, {bool sil = false}) => TarusDialogDugmesi(
      isDestructiveAction: sil,
      onPressed: () {},
      child: Text(ad),
    );
    await _ac(
      tester,
      TarusTema.varsayilan,
      TarusDialog(
        title: const Text('A'),
        content: const SizedBox(),
        actions: [d('Vazgeç'), d('Öteki'), d('Sil', sil: true), d('Son')],
      ),
    );
    denetle(['Vazgeç', 'Öteki', 'Sil', 'Son']);

    await _kur(tester, TarusTema.varsayilan, const Scaffold(key: Key('ekran')));
    BaglamMenusu.menuyuAc(
      tester.element(find.byKey(const Key('ekran'))),
      'Notlar',
    ).ignore();
    await tester.pumpAndSettle();
    denetle(['Vazgeç', 'Hata bildir']);
    // Kabuk `BaglamMenusu`: ayrı bir biçim değil, ortak pencere.
    expect(find.byType(TarusDialog), findsOneWidget);
  });

  group('kart gölgesiz, rozet kutusuz, seçim soluk', () {
    testWidgets('kart gölgesi yok', (tester) async {
      await _kur(
        tester,
        TarusTema.varsayilan,
        const Scaffold(body: TarusKart(child: Text('kart'))),
      );
      for (final w in tester.widgetList<DecoratedBox>(
        find.descendant(
          of: find.byType(TarusKart),
          matching: find.byType(DecoratedBox),
        ),
      )) {
        expect((w.decoration as BoxDecoration).boxShadow, isNull);
      }
      for (final tema in TarusTema.hepsi) {
        expect(TarusTemaKur.kur(tema).cardTheme.elevation, 0);
      }
      // Kart gölgesi (`elev1`) yalnız çizimin üstünde yüzen kilit düğmesinde.
      expect(
        [
          for (final f in _kaynaklar())
            if (!f.path.contains('tarus_renkler') &&
                f.readAsStringSync().contains('elev1'))
              f.path,
        ],
        ['lib/components/canvas/hud/canvas_gesture_lock_btn.dart'],
      );
    });

    testWidgets('kategori rozeti kutusuz yazı', (tester) async {
      for (final kategori in NotKategorisi.values) {
        await _kur(
          tester,
          TarusTema.varsayilan,
          Scaffold(
            body: KategoriRozeti(bilgi: NotKategoriBilgisi(kategori: kategori)),
          ),
        );
        expect(find.text(kategori.etiket), findsOneWidget);
        expect(_kutu(find.byType(KategoriRozeti)), findsNothing);
      }
    });

    testWidgets('kayıt düzeyi kutusuz, durum renginde', (tester) async {
      logsHistory.add(LogRecord(Level.WARNING, 'uyarı iletisi', 'deneme'));
      await _kur(tester, TarusTema.varsayilan, const LogsPage());
      final duzey = find.text('WARNING').first;
      expect(
        _stil(tester, duzey).color,
        TarusTema.varsayilan.renkler.warningText,
      );
      expect(
        find.ancestor(of: duzey, matching: _kutu(find.byType(LogsPage))),
        findsNothing,
      );
    });

    testWidgets('Hata bildir uyarısı kutusuz', (tester) async {
      final once = stows.ncPassword.value;
      stows.ncPassword.value = '';
      addTearDown(() => stows.ncPassword.value = once);
      await _kur(tester, TarusTema.varsayilan, const HataBildirSayfasi());
      final uyari = find.textContaining('önce Pusula');
      expect(
        _stil(tester, uyari).color,
        TarusTema.varsayilan.renkler.warningText,
      );
      expect(
        find.ancestor(
          of: uyari,
          matching: _kutu(find.byType(HataBildirSayfasi)),
        ),
        findsNothing,
      );
    });

    testWidgets('süzgeç kabuk `Cip`: seçili soluk vurgu', (tester) async {
      for (final tema in _temalar) {
        final r = tema.renkler;
        NotKategorisi? secilen;
        for (final secili in [null, ...NotKategorisi.values]) {
          await _kur(
            tester,
            tema,
            Scaffold(
              body: KategoriFiltreSekmeleri(
                seciliKategori: secili,
                onKategoriDegisti: (k) => secilen = k,
                toplamSayi: 6,
                ozelSayisi: 3,
                sirketSayisi: 2,
                projeSayisi: 1,
              ),
            ),
          );
          for (final (kategori, ad) in [
            (null, 'Tümü 6'),
            (NotKategorisi.ozel, 'Özel 3'),
            (NotKategorisi.sirket, 'Şirket İçi 2'),
            (NotKategorisi.proje, 'Proje 1'),
          ]) {
            final on = kategori == secili;
            final y = _dugmeYuzeyi(ad);
            final m = tester.widget<Material>(y);
            final b = m.shape! as RoundedRectangleBorder;
            expect(tester.getSize(y).height, 32);
            expect(b.borderRadius, BorderRadius.circular(16));
            expect(
              m.color,
              on ? r.accent.withValues(alpha: 0x24 / 0xFF) : r.card,
            );
            expect(
              b.side.color,
              on ? r.accent.withValues(alpha: 0x55 / 0xFF) : r.border,
            );
            final s = _stil(tester, find.text(ad));
            expect((s.fontSize, s.color), (12, on ? r.accentText : r.text));
          }
        }
        await tester.tap(find.text('Özel 3'));
        expect(secilen, NotKategorisi.ozel);
      }
    });

    testWidgets('bölümlü seçici ve kategori seçimi dolu renk değil', (
      tester,
    ) async {
      final r = TarusTema.varsayilan.renkler;
      await _kur(
        tester,
        TarusTema.varsayilan,
        Scaffold(
          body: TarusSecmeli<int>(
            value: 1,
            options: const [
              ToggleButtonsOption(1, Text('A')),
              ToggleButtonsOption(2, Text('B')),
            ],
            onChange: (_) {},
          ),
        ),
      );
      final parca = tester.widget<AnimatedContainer>(
        find.ancestor(
          of: find.text('A'),
          matching: find.byType(AnimatedContainer),
        ),
      );
      expect(
        (parca.decoration! as BoxDecoration).color,
        r.accent.withValues(alpha: 0x14 / 0xFF),
      );

      await _ac(
        tester,
        TarusTema.varsayilan,
        const KategoriSecimDialog(filePath: '/deneme'),
      );
      final secili = find.descendant(
        of: find.widgetWithText(TarusSecenekSatiri, 'Özel'),
        matching: find.byType(Material),
      );
      expect(tester.widget<Material>(secili.first).color, r.accentSoft);
    });

    test('kart solunda renkli şerit yok', () {
      // Yalnız kenar rayındaki ağaç bölmesinin nötr ayırıcısı.
      final serit = RegExp(
        r'Border(Directional)?\(\s*(left|start):\s*BorderSide\(([^)]*)\)',
      );
      expect(
        [
          for (final f in _kaynaklar())
            for (final m in serit.allMatches(f.readAsStringSync()))
              (f.path, m[3]),
        ],
        [('lib/components/navbar/vertical_navbar.dart', 'color: r.bdr1')],
      );
    });
  });

  group('kısa bildirim kabuk `Notice` gibi üstte', () {
    testWidgets('yer, ölçü, süre ve kapatma', (tester) async {
      for (final tema in _temalar) {
        final r = tema.renkler;
        await _kur(tester, tema, const Scaffold());
        final baglam = tester.element(find.byType(Scaffold));
        for (final (tur, ikon, renk) in [
          (TarusBildirimTuru.basari, TarusIkon.seciliDaire, r.successText),
          (TarusBildirimTuru.hata, TarusIkon.hata, r.dangerText),
          (TarusBildirimTuru.uyari, TarusIkon.uyari, r.warningText),
          (TarusBildirimTuru.bilgi, TarusIkon.hakkinda, r.accentText),
        ]) {
          TarusBildirim.goster(baglam, 'Kaydedildi', tur);
          await tester.pumpAndSettle();
          // Yenisi eskisinin yerine geçer.
          expect(find.byType(TarusBildirimKutusu), findsOneWidget);
          final i = tester.widget<Icon>(find.byIcon(ikon));
          expect((i.size, i.color), (18, renk));
        }
        final kutu = _kutu(find.byType(TarusBildirimKutusu));
        final kare = tester.getRect(kutu);
        expect((kare.top, kare.left, kare.right), (47 + 8, 16, 390 - 16));
        final sus =
            tester.widget<DecoratedBox>(kutu).decoration as BoxDecoration;
        expect(sus.color, r.modalBg);
        expect(sus.borderRadius, BorderRadius.circular(14));
        expect(sus.border, Border.all(color: r.border));
        final y = _stil(tester, find.text('Kaydedildi'));
        expect(
          (y.fontSize, y.height, y.color, y.fontFamily),
          (13, 18 / 13, r.text, tarusYaziTipi),
        );
        expect(
          tester.getSemantics(find.text('Kaydedildi')),
          isSemantics(isLiveRegion: true),
        );

        await tester.pump(const Duration(milliseconds: 2200));
        expect(find.text('Kaydedildi'), findsOneWidget);
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pumpAndSettle();
        expect(find.byType(TarusBildirimKutusu), findsNothing);

        TarusBildirim.goster(baglam, 'Kapatılacak');
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(TarusIkon.kapat));
        await tester.pumpAndSettle();
        expect(find.byType(TarusBildirimKutusu), findsNothing);
      }
    });

    testWidgets('pencere kapanınca da görünür', (tester) async {
      await _ac(
        tester,
        TarusTema.varsayilan,
        const TarusDialog(title: Text('A'), content: Text('B')),
      );
      final ust = TarusBildirim.of(tester.element(find.text('B')));
      Navigator.of(tester.element(find.text('B'))).pop();
      await tester.pumpAndSettle();
      ust.bildir('Bağlandı');
      await tester.pumpAndSettle();
      expect(find.text('Bağlandı'), findsOneWidget);
    });

    test('uygulamada SnackBar yok', () {
      expect([
        for (final f in _kaynaklar())
          if (RegExp(r'\bSnackBar\(|ScaffoldMessenger')
              .hasMatch(f.readAsStringSync()))
            f.path,
      ], isEmpty);
    });
  });

  testWidgets('Hata bildir türü açıklamanın ilk satırında', (tester) async {
    stows.url.value = 'https://not.ornek.test/';
    stows.ncPassword.value = 'nes_deneme_belirteci_12345678901234';
    addTearDown(() {
      stows.url.value = stows.url.defaultValue;
      stows.ncPassword.value = stows.ncPassword.defaultValue;
    });
    // Pano Türkçe: uygulama İngilizce de olsa satır aynı.
    for (final (dil, tur, beklenen) in [
      ('tr', 'Hata', 'ayrıntı'),
      ('tr', 'Fikir', 'Tür: Fikir\nayrıntı'),
      ('tr', 'Diğer', 'Tür: Diğer\nayrıntı'),
      ('en', 'Idea', 'Tür: Fikir\nayrıntı'),
    ]) {
      await LocaleSettings.setLocaleRaw(dil);
      Map<String, dynamic>? govde;
      final istemci = MockClient((istek) async {
        govde = jsonDecode(istek.body) as Map<String, dynamic>;
        return http.Response('{}', 201);
      });
      await _kur(
        tester,
        TarusTema.varsayilan,
        HataBildirSayfasi(httpClient: istemci),
      );
      await tester.tap(find.text(tur));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).at(0), 'başlık');
      await tester.enterText(find.byType(TextField).at(1), ' ayrıntı ');
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(govde!['description'], beklenen);
      expect(govde!.keys, isNot(contains('kind')));
    }
  });

  group('metinler uygulamanın dilinde', () {
    testWidgets('İngilizcede Türkçe kalmaz', (tester) async {
      await LocaleSettings.setLocaleRaw('en');
      final turkce = RegExp('[çğıöşüÇĞİÖŞÜ]');
      void denetle(List<String> beklenen) {
        for (final b in beklenen) {
          expect(find.text(b), findsWidgets, reason: b);
        }
        for (final w in tester.widgetList<Text>(find.byType(Text))) {
          final s = w.data ?? w.textSpan?.toPlainText() ?? '';
          expect(s, isNot(contains(turkce)));
        }
      }

      final tema = TarusTema.varsayilan;
      await _kur(tester, tema, const Scaffold(key: Key('ekran')));
      BaglamMenusu.menuyuAc(
        tester.element(find.byKey(const Key('ekran'))),
        'Hızlı Bakış',
      ).ignore();
      await tester.pumpAndSettle();
      denetle(['Report a problem', 'Cancel']);
      await tester.tap(find.widgetWithText(FilledButton, 'Report a problem'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Screen: Overview'), findsOneWidget);
      denetle(['Bug', 'Idea', 'Other']);

      await _kur(
        tester,
        tema,
        Scaffold(
          body: KategoriFiltreSekmeleri(
            seciliKategori: null,
            onKategoriDegisti: (_) {},
            toplamSayi: 1,
            ozelSayisi: 1,
            sirketSayisi: 0,
            projeSayisi: 0,
          ),
        ),
      );
      denetle(['All 1', 'Private 1', 'Internal 0', 'Project 0']);

      await _ac(tester, tema, const KategoriSecimDialog(filePath: '/deneme'));
      denetle(['Category and project', 'Private', 'Save', 'Cancel']);

      await _ac(tester, tema, HesapSilmeDialog(onSilindi: () async {}));
      denetle(['Delete account', "Can't sign in?", 'Continue', 'Cancel']);

      await _kur(
        tester,
        tema,
        Scaffold(
          bottomNavigationBar: SecimCubugu(
            selectedFiles: ValueNotifier(['/deneme']),
          ),
        ),
      );
      denetle(['1 selected']);

      await _kur(tester, tema, const HakkindaSayfasi());
      final lisans = find.textContaining('is built on the open source');
      await tester.scrollUntilVisible(
        lisans,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(lisans, findsOneWidget);
    });

    test('kayda giden ekran adı Türkçe kalır', () async {
      await LocaleSettings.setLocaleRaw('en');
      expect(HataBildir.ekranAdi('browse'), 'Notlar');
      expect(HataBildir.gorunenEkranAdi('browse'), 'Notes');
      expect(HataBildir.gorunenEkranAdi('Hesap'), 'Account');
      expect(HataBildir.gorunenEkranAdi('Bilinmeyen'), 'Bilinmeyen');
    });

    test('arayüz kodunda çevrilmemiş Türkçe metin yok', () {
      // Kayda giden ekran adları, harf eşlemeleri ve sürüm notları.
      const bilincli = {
        'lib/main.dart',
        'lib/data/locales.dart',
        'lib/data/nextcloud/hata_bildir.dart',
        'lib/pages/home/home.dart',
        'lib/tarus/not_aramasi.dart',
        'lib/tarus/surum_notlari.dart',
      };
      final metin = RegExp('''['"][^'"]*[çğıöşüÇĞİÖŞÜ][^'"]*['"]''');
      // Kod içi eşlemeler, geliştirici iletileri.
      final kod = RegExp(
        r"^\s*//|log\.|'[ıİğĞşŞüÜöÖçÇ]'|_iptalMetinleri|sağlanmalıdır",
      );
      expect([
        for (final f in _kaynaklar())
          if (!bilincli.contains(f.path))
            for (final (i, s) in f.readAsLinesSync().indexed)
              if (metin.hasMatch(s) && !kod.hasMatch(s))
                '${f.path}:${i + 1}: ${s.trim()}',
      ], isEmpty);
    });
  });
}
