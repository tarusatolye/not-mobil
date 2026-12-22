import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// tarus Not marka işareti (plaka `#AC865A`, beyaz defter sayfası glifi;
/// `ozluk/tarus-kabuk/marka/marka.json`, `assets/icon/icon.svg`).
class const TarusNotIsareti({super.key, final double boyut = 40})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/icon/icon.svg',
    width: boyut,
    height: boyut,
    excludeFromSemantics: true,
  );
}

/// Profil resmi (kabuk mobil `KisiResmi`): köşesi yuvarlatılmış kare (boyutun
/// %38'i, en çok 16), resim yoksa ya da açılmazsa birincil renk üstünde
/// beyaz baş harfler. [ad] null ise (oturum kapalı) kişi ikonu.
class const TarusKisiResmi({
  super.key,
  required final String? ad,
  final Uint8List? resim,
  final double boyut = 36,

  /// Verilmezse [kose] kuralı.
  final double? koseYaricapi,
}) extends StatelessWidget {
  static double kose(double boyut) =>
      math.min(16, (boyut * 0.38).roundToDouble());

  static String basHarfler(String ad) {
    final parcalar = ad.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    final harfler = parcalar.take(2).map((p) => p.characters.first).join();
    if (harfler.isEmpty) return '?';
    return harfler.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final yedek = ColoredBox(
      color: TarusRenkler.of(context).actionPrimary,
      child: Center(
        child: ad == null
            ? Icon(TarusIkon.kullanici, color: Colors.white, size: boyut * 0.5)
            : Text(
                basHarfler(ad!),
                textScaler: TextScaler.noScaling,
                style: TextStyle(
                  fontSize: (boyut * 0.36).roundToDouble(),
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  color: Colors.white,
                ),
              ),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(koseYaricapi ?? kose(boyut)),
      child: SizedBox.square(
        dimension: boyut,
        child: resim == null
            ? yedek
            : Image.memory(
                resim!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => yedek,
              ),
      ),
    );
  }
}

/// tarus şirket işareti (kabuk `TarusIsareti`, metin rengini alır).
class const TarusIsareti({
  super.key,
  final double boyut = 20,
  final Color? renk,
}) extends StatelessWidget {
  static const _svg =
      '<svg viewBox="0 0 1080 1080" xmlns="http://www.w3.org/2000/svg">'
      '<polygon points="26,334 1054,129 1054,849 972,849 972,237 45,417"/>'
      '<polygon points="292,26 375,26 375,238 292,254"/>'
      '<polygon points="375,377 375,1053 292,1053 292,393"/>'
      '<polygon points="715,311 715,849 632,849 632,329"/></svg>';

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    _svg,
    width: boyut,
    height: boyut,
    colorFilter: ColorFilter.mode(
      renk ?? TarusRenkler.of(context).text,
      BlendMode.srcIn,
    ),
    excludeFromSemantics: true,
  );
}

/// Standart kart (kabuk `Kart`): `--card`, 1 px `--border`, köşe 14, gölge
/// yok. Seçiliyken Pusula `selectionStyle` (vurgu %14 zemin
/// katmanı + %45 kenarlık).
class TarusKart extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.onSecondaryTap,
    this.secili = false,
    this.padding = EdgeInsets.zero,
    this.renk,
    this.kose = TarusOlcu.rKart,
    this.icerigiBoya = true,
  });

  final Widget child;
  final VoidCallback? onTap, onLongPress, onSecondaryTap;
  final bool secili;

  /// Seçiliyken vurgu katmanı içeriğin üstüne de düşer. Not önizlemesi
  /// taşıyan kartlarda false: vurgu zemine karışır, önizleme renkleri
  /// (mürekkep, kağıt) değişmez.
  final bool icerigiBoya;
  final EdgeInsetsGeometry padding;
  final Color? renk;
  final double kose;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final radius = BorderRadius.circular(kose);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        color: secili && !icerigiBoya
            ? Color.alphaBlend(
                r.accent.withValues(alpha: TarusOlcu.seciliZeminAlfa),
                renk ?? r.card,
              )
            : renk ?? r.card,
        borderRadius: radius,
        border: Border.all(
          color: secili
              ? r.accent.withValues(alpha: TarusOlcu.seciliKenarAlfa)
              : r.border,
        ),
      ),
      foregroundDecoration: secili && icerigiBoya
          ? BoxDecoration(
              color: r.accent.withValues(alpha: TarusOlcu.seciliZeminAlfa),
              borderRadius: radius,
            )
          : null,
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          onSecondaryTap: onSecondaryTap,
          borderRadius: radius,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Bölüm etiketi metnini büyük harfe çevirir (Türkçe İ/I kurallarıyla).
String bolumMetni(String metin) {
  final tr = LocaleSettings.currentLocale.languageCode == 'tr';
  return (tr ? metin.replaceAll('i', 'İ').replaceAll('ı', 'I') : metin)
      .toUpperCase();
}

/// Bölüm etiketi (Ayarlar grupları, liste bölümleri): kardeş uygulamalardaki
/// gibi BÜYÜK HARF, 11 px / 700, harf aralığı 0,4, `--muted`. Türkçede
/// i→İ, ı→I dönüşümü [bolumMetni] ile yapılır.
class const TarusBolumEtiketi(
  final String metin, {
  super.key,
  final Widget? eylem,
  final EdgeInsetsGeometry padding = const EdgeInsets.fromLTRB(2, 16, 2, 8),
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                bolumMetni(metin),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: r.muted,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ),
          ?eylem,
        ],
      ),
    );
  }
}

/// Boş durum (kabuk `EmptyState`): 56 px soluk vurgu kutusunda ikon,
/// 15/700 başlık, 14/20 açıklama, isteğe bağlı eylem; aralar 8.
class TarusBosDurum extends StatelessWidget {
  const new({
    super.key,
    this.ikon = TarusIkon.notlar,
    required this.baslik,
    this.aciklama,
    this.eylem,
  });

  final IconData ikon;
  final String baslik;
  final String? aciklama;
  final Widget? eylem;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: r.accentSoft,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: SizedBox.square(
                  dimension: 56,
                  child: Icon(ikon, size: 24, color: r.accentText),
                ),
              ),
            ),
            Text(
              baslik,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: r.text,
              ),
            ),
            if (aciklama != null)
              Text(
                aciklama!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 20 / 14,
                  color: r.muted2,
                ),
              ),
            ?eylem,
          ],
        ),
      ),
    );
  }
}

/// 40 px ikon düğmesi; seçiliyken vurgu %14 zemin + %45 kenarlık
/// (Pusula Mobil `selectionStyle`), değilken şeffaf.
class TarusIkonDugmesi extends StatelessWidget {
  const new({
    super.key,
    required this.ikon,
    required this.onPressed,
    this.tooltip,
    this.secili = false,
    this.boyut = TarusOlcu.ikonDugme,
    this.ikonBoyutu = TarusOlcu.ikon,
    this.renk,
    this.child,
  });

  final IconData? ikon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final bool secili;
  final double boyut, ikonBoyutu;

  /// Seçili değilken ikon rengi (varsayılan `--muted2`).
  final Color? renk;

  /// İkon yerine özel içerik (ör. renk örneği).
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final etkin = onPressed != null;
    final on = !etkin
        ? r.muted.withValues(alpha: TarusOlcu.pasifOpaklik)
        : secili
        ? r.accentText
        : (renk ?? r.muted2);
    final radius = BorderRadius.circular(TarusOlcu.rMd);
    final dugme = Semantics(
      button: true,
      selected: secili,
      enabled: etkin,
      label: tooltip,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        width: boyut,
        height: boyut,
        decoration: BoxDecoration(
          color: TarusSecim.zemin(r, secili),
          borderRadius: radius,
          border: Border.all(
            color: secili
                ? r.accent.withValues(alpha: TarusOlcu.seciliKenarAlfa)
                : Colors.transparent,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onPressed,
            borderRadius: radius,
            child: Center(
              child: IconTheme.merge(
                data: IconThemeData(color: on, size: ikonBoyutu),
                child: DefaultTextStyle.merge(
                  style: TextStyle(color: on),
                  child: child ?? Icon(ikon),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (tooltip == null) return dugme;
    return Tooltip(message: tooltip, excludeFromSemantics: true, child: dugme);
  }
}

/// Üst çubuk (kabuk mobil `AppHeader`): 54 yükseklik, kart zemini, altta
/// 1 px kenarlık, yatay 14; yalnız sayfa adı (17/700) ve varsa bilgi satırı.
/// [TarusSayfaUstu] kaydırılan ana sayfalarda, [TarusUstCubuk]
/// `Scaffold.appBar` olarak kullanılır; ölçüler ikisinde de buradan gelir.
abstract final class _UstCubuk {
  static const geriGenisligi =
      TarusOlcu.ustCubukYatay + TarusOlcu.ustCubukEylem;

  static const geri = Padding(
    padding: EdgeInsets.only(left: TarusOlcu.ustCubukYatay),
    child: Center(child: TarusGeriDugmesi()),
  );

  /// Başlığın solundaki boşluk içeride verilir: `titleSpacing` sağda da yer
  /// ayırır, kabukta başlık eylemlere kadar uzanır.
  static Widget baslik(
    BuildContext context,
    String metin, {
    String? altBaslik,
    required bool geriVar,
  }) {
    final r = TarusRenkler.of(context);
    return Padding(
      padding: EdgeInsets.only(left: geriVar ? 4 : TarusOlcu.ustCubukYatay),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            header: true,
            child: Text(
              metin,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: r.text,
                height: 1.25,
              ),
            ),
          ),
          if (altBaslik != null && altBaslik.isNotEmpty)
            Text(
              altBaslik,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w400,
                color: r.muted,
                height: 1.3,
              ),
            ),
        ],
      ),
    );
  }

  static List<Widget>? eylemler(List<Widget> liste) => liste.isEmpty
      ? null
      : [Row(spacing: TarusOlcu.ustCubukAralik, children: liste)];

  static const eylemBoslugu = EdgeInsets.only(right: TarusOlcu.ustCubukYatay);
}

/// Üst çubuk eylemi (kabuk `HeaderEylemi`): çerçevesiz ikon, 44×44 dokunma
/// alanı. [child] ikonun yerine geçer (ör. eşitleme halkası).
class const TarusUstCubukEylemi({
  super.key,
  required final String etiket,
  final IconData? ikon,
  required final VoidCallback? onPressed,
  final double ikonBoyutu = TarusOlcu.ikon,
  final Color? renk,
  final Widget? child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final on = renk ?? TarusRenkler.of(context).text;
    return IconButton(
      tooltip: etiket,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        foregroundColor: on,
        disabledForegroundColor: on.withValues(alpha: 0.4),
        iconSize: ikonBoyutu,
        fixedSize: const Size.square(TarusOlcu.ustCubukEylem),
        minimumSize: const Size.square(TarusOlcu.ustCubukEylem),
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: child ?? Icon(ikon),
    );
  }
}

/// Geri oku (kabuk `AppHeader` sol düğmesi): 44×44, ikon 24. Üst çubuğu
/// olmayan giriş ekranında tek başına durur.
class const TarusGeriDugmesi({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => TarusUstCubukEylemi(
    etiket: MaterialLocalizations.of(context).backButtonTooltip,
    ikon: TarusIkon.ustGeri,
    ikonBoyutu: 24,
    onPressed: () => Navigator.maybePop(context),
  );
}

/// Kaydırılan sayfaların üst çubuğu (sliver, kaydırınca sabit kalır).
class TarusSayfaUstu extends StatelessWidget {
  const new({
    super.key,
    required this.baslik,
    this.altBaslik,
    this.eylemler = const [],
    this.geriVar = false,
  });

  final String baslik;

  /// Sayfa adının altındaki bilgi (ör. kayıt sayısı); bilgi yoksa verilmez.
  final String? altBaslik;
  final List<Widget> eylemler;

  /// Alt sayfada geri oku.
  final bool geriVar;

  @override
  Widget build(BuildContext context) => SliverAppBar(
    pinned: true,
    // SliverAppBar temadaki `toolbarHeight`i okumaz (varsayılanı 56).
    toolbarHeight: TarusOlcu.ustCubuk,
    automaticallyImplyLeading: false,
    leadingWidth: _UstCubuk.geriGenisligi,
    leading: geriVar ? _UstCubuk.geri : null,
    titleSpacing: 0,
    title: _UstCubuk.baslik(
      context,
      baslik,
      altBaslik: altBaslik,
      geriVar: geriVar,
    ),
    actionsPadding: _UstCubuk.eylemBoslugu,
    actions: _UstCubuk.eylemler(eylemler),
  );
}

/// `Scaffold.appBar` üst çubuğu (Hata bildir, Hakkında, giriş, hesap…).
class TarusUstCubuk extends StatelessWidget implements PreferredSizeWidget {
  const new({super.key, required this.baslik, this.geriVar});

  final String baslik;

  /// Geri oku; verilmezse geri dönülecek sayfa varsa gösterilir.
  final bool? geriVar;

  @override
  Size get preferredSize => const Size.fromHeight(TarusOlcu.ustCubuk);

  @override
  Widget build(BuildContext context) {
    final geri =
        geriVar ?? ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    return AppBar(
      automaticallyImplyLeading: false,
      leadingWidth: _UstCubuk.geriGenisligi,
      leading: geri ? _UstCubuk.geri : null,
      titleSpacing: 0,
      title: _UstCubuk.baslik(context, baslik, geriVar: geri),
    );
  }
}

/// Pencere düğmesi (Saber'in `CupertinoDialogAction` yerine).
///
/// [isDestructiveAction] soluk kırmızı zemin, kırmızı yazı; İptal/Vazgeç ([isCancelAction]
/// ya da metni «İptal»/«Vazgeç») nötr ikincil, tehlike rengi almaz
/// (STANDARTLAR-MOBIL §8); [isDefaultAction] ya da birden çok düğmede
/// sonuncusu dolu vurgu; ötekiler nötr.
class TarusDialogDugmesi {
  const new({
    required this.child,
    required this.onPressed,
    this.isDestructiveAction = false,
    this.isDefaultAction = false,
    this.isCancelAction = false,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final bool isDestructiveAction, isDefaultAction, isCancelAction;

  static const _iptalMetinleri = {'iptal', 'vazgeç', 'cancel'};

  /// İptal düğmesi mi (bayrak ya da metin).
  bool get iptalMi {
    if (isCancelAction) return true;
    final c = child;
    if (c is! Text) return false;
    final metin = c.data?.trim().toLowerCase();
    return metin != null &&
        (_iptalMetinleri.contains(metin) ||
            metin == t.common.cancel.toLowerCase());
  }
}

/// Düğme dizilişi: bir düğme tam genişlik; iki düğme yan yana; üç ve daha
/// çok düğme alt alta, İptal en altta. Pencerede kabuk `Dugme` (48, ara 8),
/// onayda `Notice.confirm` (46, ara 10) ölçüsü.
class const TarusDugmeSirasi(
  final List<TarusDialogDugmesi> dugmeler, {
  super.key,
  final double yukseklik = TarusOlcu.birincilDugme,
  final double aralik = 8,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    // Düğme biçimi temadaki yazıyı bütünüyle değiştirir; yazı tipi (Inter)
    // düşmesin diye tema yazısından türetilir.
    final yazi = Theme.of(context).textTheme.labelLarge!
        .copyWith(fontSize: 14, fontWeight: FontWeight.w700);
    if (dugmeler.length <= 2) {
      return Row(
        spacing: aralik,
        children: [
          for (final (i, d) in dugmeler.indexed)
            Expanded(child: _dugme(r, yazi, d, i == dugmeler.length - 1)),
        ],
      );
    }
    final iptaller = dugmeler.where((d) => d.iptalMi);
    final digerleri = dugmeler.where((d) => !d.iptalMi).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: aralik,
      children: [
        for (final (i, d) in digerleri.indexed)
          _dugme(r, yazi, d, i == digerleri.length - 1),
        for (final d in iptaller) _dugme(r, yazi, d, false),
      ],
    );
  }

  /// Etkin değilken renk değişmez, düğme soluklaşır (kabuk `Dugme`).
  Widget _dugme(
    TarusRenkler r,
    TextStyle yazi,
    TarusDialogDugmesi d,
    bool sonuncu,
  ) {
    final dugme = _bicimli(r, yazi, d, sonuncu);
    return d.onPressed == null ? Opacity(opacity: 0.55, child: dugme) : dugme;
  }

  Widget _bicimli(
    TarusRenkler r,
    TextStyle yazi,
    TarusDialogDugmesi d,
    bool sonuncu,
  ) {
    const kose = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(TarusOlcu.rHap)),
    );
    final boyut = Size.fromHeight(yukseklik);
    const ic = EdgeInsets.symmetric(horizontal: 10);
    if (d.isDestructiveAction ||
        (!d.iptalMi && (d.isDefaultAction || sonuncu))) {
      final zemin = d.isDestructiveAction
          ? r.danger.withValues(alpha: 0x14 / 0xFF)
          : r.actionPrimary;
      final renk = d.isDestructiveAction ? r.dangerText : Colors.white;
      return FilledButton(
        onPressed: d.onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: zemin,
          foregroundColor: renk,
          disabledBackgroundColor: zemin,
          disabledForegroundColor: renk,
          side: d.isDestructiveAction
              ? BorderSide(color: r.danger.withValues(alpha: 0x55 / 0xFF))
              : null,
          minimumSize: boyut,
          padding: ic,
          shape: kose,
          textStyle: yazi,
        ),
        child: d.child,
      );
    }
    return OutlinedButton(
      onPressed: d.onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: r.text,
        disabledForegroundColor: r.text,
        backgroundColor: Colors.transparent,
        side: BorderSide(color: r.border),
        minimumSize: boyut,
        padding: ic,
        shape: kose,
        textStyle: yazi,
      ),
      child: d.child,
    );
  }
}

/// Onay penceresi (kabuk `Notice.confirm`): ortada, köşe 24, üstte 52 px
/// yuvarlak ikon, ortalı başlık 17/700 ve açıklama 13,5/20, altta [TarusDugmeSirasi]. Kapat düğmesi ve başlık çizgisi yok.
class TarusOnay extends StatelessWidget {
  const new({
    super.key,
    required this.baslik,
    this.mesaj,
    this.ikon = TarusIkon.uyari,
    this.renk,
    this.rozet,
    this.icerik,
    this.dugmeler = const [],
  });

  final String baslik;
  final String? mesaj;
  final IconData ikon;

  /// Rozet rengi (varsayılan vurgu). Silme için `r.dangerText`, uyarı için
  /// `r.warningText`.
  final Color? renk;

  /// İkon yerine rozetin içine konacak öğe (ör. ilerleme göstergesi).
  final Widget? rozet;

  /// Metnin altındaki ek öğe (ör. dolu klasörü silmenin onay kutusu).
  final Widget? icerik;
  final List<TarusDialogDugmesi> dugmeler;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final c = renk ?? r.accentText;
    return Dialog(
      backgroundColor: r.card,
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(TarusOlcu.rModal)),
        side: BorderSide(color: r.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 350),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: c.withValues(alpha: 0x24 / 0xFF),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: rozet ?? Icon(ikon, size: 25, color: c),
                ),
              ),
              const SizedBox(height: 14),
              Semantics(
                header: true,
                child: Text(
                  baslik,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: r.text,
                  ),
                ),
              ),
              if (mesaj != null) ...[
                const SizedBox(height: 8),
                Text(
                  mesaj!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 20 / 13.5,
                    color: r.muted2,
                  ),
                ),
              ],
              if (icerik != null) ...[const SizedBox(height: 8), icerik!],
              if (dugmeler.isNotEmpty) ...[
                const SizedBox(height: 20),
                TarusDugmeSirasi(dugmeler, yukseklik: 46, aralik: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Seçenek ızgarası düğmesi (Arkiv eylem menüsü `renderMenuBtn`): ikon +
/// etiket, köşe 12, `--input-bg` zemin; [tehlike] kırmızı kontur.
class const TarusSecenekDugmesi({
  super.key,
  required final IconData ikon,
  required final String etiket,
  required final VoidCallback onTap,
  final bool tehlike = false,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final acik = Theme.brightnessOf(context) == Brightness.light;
    final renk = tehlike ? r.dangerText : r.text;
    const kose = BorderRadius.all(Radius.circular(12));
    return Material(
      color: tehlike
          ? r.danger.withValues(alpha: acik ? 0.04 : 0.08)
          : r.inputBg,
      shape: RoundedRectangleBorder(
        borderRadius: kose,
        side: BorderSide(color: tehlike ? r.danger : r.border),
      ),
      child: InkWell(
        borderRadius: kose,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 46),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Row(
              children: [
                Icon(ikon, size: 17, color: renk),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    etiket,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: tehlike ? FontWeight.w700 : FontWeight.w600,
                      color: renk,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// tarus penceresi (kabuk `AppModal`): en çok 420 genişlik, köşe 24; başlık
/// 17/700 (varsa altında bilgi satırı) ve kapat düğmesi, gövde, ayırıcının
/// altında [TarusDugmeSirasi]. Form ve seçim pencereleri içindir; onay/uyarı
/// için [TarusOnay].
class TarusDialog extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    this.altBaslik,
    required this.content,
    this.actions = const [],
    this.kaydir = true,
  });

  static const enGenis = 420.0;

  final Widget title;

  /// Başlığın altında tek satır bilgi (kabuk `subtitle`).
  final String? altBaslik;
  final Widget content;
  final List<TarusDialogDugmesi> actions;

  /// Gövde kendi kaydırmasını yapmıyorsa true (liste içeren gövdede false).
  final bool kaydir;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final theme = Theme.of(context);
    const govdeBoslugu = EdgeInsets.fromLTRB(20, 12, 20, 16);
    final govde = DefaultTextStyle.merge(
      style: theme.dialogTheme.contentTextStyle,
      child: content,
    );
    return Dialog(
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: enGenis),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: r.border2)),
              ),
              // Kapat düğmesi 44 px dokunma alanıyla başlık boşluğuna taşar
              // (kabukta -11/-10 kenar boşluğu); satır yüksekliği değişmez.
              child: Padding(
                padding: const EdgeInsets.only(left: 20, right: 10, bottom: 1),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 16, 10, 11),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Semantics(
                              header: true,
                              child: DefaultTextStyle.merge(
                                style: theme.dialogTheme.titleTextStyle
                                    ?.copyWith(color: r.text),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                child: title,
                              ),
                            ),
                            if (altBaslik != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  altBaslik!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    height: 16 / 12,
                                    color: r.muted,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 5, bottom: 11),
                      child: TarusUstCubukEylemi(
                        etiket: MaterialLocalizations.of(context)
                            .closeButtonTooltip,
                        ikon: TarusIkon.kapat,
                        renk: r.muted2,
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Flexible(
              child: kaydir
                  ? SingleChildScrollView(padding: govdeBoslugu, child: govde)
                  : Padding(padding: govdeBoslugu, child: govde),
            ),
            if (actions.isNotEmpty)
              Container(
                padding: govdeBoslugu,
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: r.border2)),
                ),
                child: TarusDugmeSirasi(actions),
              ),
          ],
        ),
      ),
    );
  }
}

/// Form alanı (kabuk `GirisAlani`): etiket kutunun üstünde (12, soluk), kutu
/// 44, köşe 12, `--input-bg` zemin, yazı 15; parola alanında göster/gizle.
class TarusMetinAlani extends StatefulWidget {
  const new({
    super.key,
    this.controller,
    this.autofillHints,
    this.etiket,
    this.ipucu,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction,
    required this.focusOrder,
    this.validator,
    this.autofocus = true,
    this.inputFormatters,
  });

  final TextEditingController? controller;
  final Iterable<String>? autofillHints;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final NumericFocusOrder focusOrder;

  /// Kutunun üstündeki alan adı; arama alanı gibi [ipucu] yetenlerde yok.
  final String? etiket;

  /// Kutu boşken içinde görünen metin.
  final String? ipucu;
  final bool isPassword;
  final String? Function(String?)? validator;
  final bool autofocus;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<TarusMetinAlani> createState() => _TarusMetinAlaniState();
}

class _TarusMetinAlaniState extends State<TarusMetinAlani> {
  late var gizli = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    var keyboardType = widget.keyboardType;
    if (widget.isPassword) {
      keyboardType = gizli ? null : TextInputType.visiblePassword;
    }
    InputBorder? kose(InputBorder? kenar) => kenar is OutlineInputBorder
        ? kenar.copyWith(
            borderRadius: const BorderRadius.all(
              Radius.circular(TarusOlcu.rAlan),
            ),
          )
        : kenar;
    final tema = Theme.of(context).inputDecorationTheme;
    final alan = TextFormField(
      controller: widget.controller,
      autofillHints: widget.autofillHints,
      keyboardType: keyboardType,
      textInputAction: widget.textInputAction,
      obscureText: gizli,
      validator: widget.validator,
      autofocus: widget.autofocus,
      inputFormatters: widget.inputFormatters,
      style: Theme.of(context).textTheme.bodyLarge!
          .copyWith(fontSize: 15, height: 1.35),
      decoration: InputDecoration(
        hintText: widget.ipucu,
        constraints: const BoxConstraints(minHeight: 44),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        enabledBorder: kose(tema.enabledBorder),
        focusedBorder: kose(tema.focusedBorder),
        errorBorder: kose(tema.errorBorder),
        focusedErrorBorder: kose(tema.focusedErrorBorder),
        suffixIconConstraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(gizli ? TarusIkon.gizle : TarusIkon.goster),
                iconSize: 18,
                onPressed: () => setState(() => gizli = !gizli),
              )
            : null,
      ),
    );
    return FocusTraversalOrder(
      order: widget.focusOrder,
      child: widget.etiket == null
          ? alan
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                ExcludeSemantics(
                  child: Text(
                    widget.etiket!,
                    style: TextStyle(fontSize: 12, color: r.muted),
                  ),
                ),
                Semantics(label: widget.etiket, child: alan),
              ],
            ),
    );
  }
}

/// Pencere içindeki seçim satırı (kabuk `ListeSatiri`): 44, altında ince
/// çizgi, seçiliyken 700 ve sağda onay işareti.
class const TarusListeSatiri({
  super.key,
  required final String ad,
  final String? alt,
  final IconData? ikon,

  /// [ikon] yerine özel içerik (ör. tema renk örneği).
  final Widget? on,
  required final bool secili,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: secili,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: r.border2)),
            ),
            child: Row(
              spacing: 12,
              children: [
                ?on,
                if (ikon != null)
                  Icon(ikon, size: 18, color: secili ? r.accentText : r.muted2),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        ad,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          height: 18 / 13,
                          fontWeight: secili
                              ? FontWeight.w700
                              : FontWeight.w400,
                          color: r.text,
                        ),
                      ),
                      if (alt != null && alt!.isNotEmpty)
                        Text(
                          alt!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            height: 16 / 12,
                            fontWeight: FontWeight.w400,
                            color: r.muted,
                          ),
                        ),
                    ],
                  ),
                ),
                if (secili)
                  Icon(TarusIkon.tamam, size: 16, color: r.accentText),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Süzgeç (kabuk `Cip`): 32 yükseklik, köşe 16, 12 px; seçiliyken soluk
/// vurgu zemin ve kenarlık, dolu renk değil.
class const TarusSuzgec({
  super.key,
  required final String etiket,
  required final bool secili,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    const kose = BorderRadius.all(Radius.circular(16));
    return Semantics(
      button: true,
      selected: secili,
      child: Material(
        color: secili
            ? r.accent.withValues(alpha: TarusOlcu.suzgecZeminAlfa)
            : r.card,
        shape: RoundedRectangleBorder(
          borderRadius: kose,
          side: BorderSide(
            color: secili
                ? r.accent.withValues(alpha: TarusOlcu.suzgecKenarAlfa)
                : r.border,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: kose,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 32),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Text(
                  etiket,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: secili ? FontWeight.w700 : FontWeight.w500,
                    color: secili ? r.accentText : r.text,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tek seçimli pencerede seçenek (kabuk `DilSatiri`): 52, köşe 14; seçiliyken
/// soluk vurgu zemin, vurgu kenarlık ve onay işareti.
class const TarusSecenekSatiri({
  super.key,
  required final String ad,
  final String? alt,
  final IconData? ikon,
  required final bool secili,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    const kose = BorderRadius.all(Radius.circular(TarusOlcu.rKart));
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: secili,
      child: Material(
        color: secili ? r.accentSoft : r.card,
        shape: RoundedRectangleBorder(
          borderRadius: kose,
          side: BorderSide(color: secili ? r.accent : r.border),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: kose,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Row(
                spacing: 12,
                children: [
                  if (ikon != null)
                    Icon(
                      ikon,
                      size: 18,
                      color: secili ? r.accentText : r.muted2,
                    ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 2,
                      children: [
                        Text(
                          ad,
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.25,
                            fontWeight: FontWeight.w600,
                            color: r.text,
                          ),
                        ),
                        if (alt != null)
                          Text(
                            alt!,
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.3,
                              color: r.muted,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (secili)
                    Icon(TarusIkon.tamam, size: 18, color: r.accentText),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Seçenek (Saber'in `ToggleButtonsOption`): değer ve görünen içerik.
class ToggleButtonsOption<T> {
  final T value;
  final Widget widget;

  const new(this.value, this.widget);

  /// Yazıyla gösterilen adı (ikonda ekran okuyucu etiketi).
  String get ad => switch (widget) {
    Text(:final data?) => data,
    Icon(:final semanticLabel?) => semanticLabel,
    _ => '$value',
  };

  IconData? get ikon => switch (widget) {
    Icon(:final icon) => icon,
    _ => null,
  };
}

/// Bölümlü seçici (Ayarlar): seçili parça soluk vurgu ([TarusSecim]).
class TarusSecmeli<T extends Object> extends StatelessWidget {
  const new({
    super.key,
    required this.value,
    required this.options,
    required this.onChange,
    this.optionsWidth = 52,
    this.optionsHeight = 34,
  });

  final T value;
  final List<ToggleButtonsOption<T>> options;
  final ValueChanged<T?> onChange;
  final double optionsWidth, optionsHeight;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: r.inputBg,
        borderRadius: BorderRadius.circular(TarusOlcu.rMd),
        border: Border.all(color: r.bdr1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final o in options)
            _Parca(
              secili: o.value == value,
              genislik: optionsWidth,
              yukseklik: optionsHeight,
              onTap: () => onChange(o.value),
              child: o.widget,
            ),
        ],
      ),
    );
  }
}

class const _Parca({
  required final bool secili,
  required final double genislik,
  required final double yukseklik,
  required final VoidCallback onTap,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final on = secili ? r.accentText : r.muted2;
    final radius = BorderRadius.circular(TarusOlcu.rSm);
    return Semantics(
      selected: secili,
      button: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            constraints: BoxConstraints(
              minWidth: genislik,
              minHeight: yukseklik,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: TarusSecim.zemin(r, secili),
              borderRadius: radius,
              border: Border.all(
                color: secili
                    ? r.accent.withValues(alpha: TarusOlcu.seciliKenarAlfa)
                    : Colors.transparent,
              ),
            ),
            child: IconTheme.merge(
              data: IconThemeData(color: on, size: 18),
              child: DefaultTextStyle.merge(
                style: TextStyle(
                  color: on,
                  fontSize: 12.5,
                  fontWeight: secili ? FontWeight.w600 : FontWeight.w500,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Yazıyla aynı boyda ve renkte dönen gösterge (düğme içi yükleniyor).
class const TarusMetinCarki({super.key, final double alfa = 1})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final stil = DefaultTextStyle.of(context).style;
    final boyut = stil.fontSize ?? 14;
    final renk = stil.color ?? TarusRenkler.of(context).text;
    return SizedBox.square(
      dimension: boyut,
      child: CircularProgressIndicator(
        strokeWidth: boyut / 6,
        color: renk.withValues(alpha: alfa),
      ),
    );
  }
}
