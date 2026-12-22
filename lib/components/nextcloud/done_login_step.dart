import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:logging/logging.dart';
import 'package:saber/components/nextcloud/hesap_silme_dialog.dart';
import 'package:saber/components/settings/app_info.dart';
import 'package:saber/components/settings/settings_button.dart';
import 'package:saber/components/settings/settings_subtitle.dart';
import 'package:saber/data/file_manager/file_manager.dart';
import 'package:saber/data/nextcloud/nextcloud_client_extension.dart';
import 'package:saber/data/nextcloud/not_cikisi.dart';
import 'package:saber/data/nextcloud/saber_syncer.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/data/quota.dart';
import 'package:saber/data/tarus_baglantilar.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/pages/user/hata_bildir_sayfasi.dart';
import 'package:saber/tarus/tarus_bildirim.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';
import 'package:url_launcher/url_launcher.dart';

/// tarus Not ekosistem kullanıcı profili ve eşitleme durumu ekranı.
class DoneLoginStep extends StatelessWidget {
  const new({super.key, required this.recheckCurrentStep});

  final void Function() recheckCurrentStep;

  static const width = 440.0;
  static final log = Logger('DoneLoginStep');

  /// Çıkış (kullanıcı kararı 2026-10-19): önce eşitleme denetlenir;
  /// eşitlenmemiş değişiklik varsa ya da sunucuya ulaşılamazsa uyarılır.
  /// Çıkışta notlar cihazdan silinir ([NotCikisi]); yönlendirici giriş
  /// ekranına geçer.
  Future<void> _confirmLogout(BuildContext context) async {
    final denetim = await _bekleyerek(context, NotCikisi.denetle());
    if (denetim == null || !context.mounted) return;

    final cikis = t.tarus.cikis;
    final (String baslik, String metin) = switch (denetim) {
      _ when denetim.temiz => (cikis.baslik, cikis.aciklama),
      _ when !denetim.sunucuyaUlasildi => (
        cikis.denetlenemediBaslik,
        cikis.denetlenemediAciklama,
      ),
      _ => (
        cikis.esitlenmemisBaslik,
        cikis.esitlenmemisAciklama(n: denetim.notSayisi),
      ),
    };
    final r = TarusRenkler.of(context);
    final secim = await showDialog<_CikisSecimi>(
      context: context,
      builder: (context) => TarusOnay(
        baslik: baslik,
        mesaj: metin,
        ikon: denetim.temiz
            ? TarusIkon.cikis
            : denetim.sunucuyaUlasildi
            ? TarusIkon.uyari
            : TarusIkon.bulutKapali,
        renk: denetim.temiz ? r.accentText : r.warningText,
        dugmeler: [
          TarusDialogDugmesi(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(t.common.cancel),
          ),
          if (!denetim.temiz && denetim.sunucuyaUlasildi)
            TarusDialogDugmesi(
              isDefaultAction: true,
              onPressed: () => Navigator.of(context).pop(_CikisSecimi.esitle),
              child: Text(cikis.esitle),
            ),
          TarusDialogDugmesi(
            // Çıkış nötrdür; yalnız eşitlenmemiş not kaybolacaksa kırmızı.
            isDestructiveAction: !denetim.temiz,
            onPressed: () => Navigator.of(context).pop(_CikisSecimi.cik),
            child: Text(denetim.temiz ? t.profile.logout : cikis.yineDeCik),
          ),
        ],
      ),
    );
    switch (secim) {
      case _CikisSecimi.cik:
        await NotCikisi.cikisYap();
        recheckCurrentStep();
      case _CikisSecimi.esitle:
        unawaited(syncer.uploader.refresh());
        if (context.mounted) {
          TarusBildirim.goster(context, cikis.esitlemeBasladi);
        }
      case null:
        break;
    }
  }

  /// Denetim sürerken kapatılamayan bekleme penceresi gösterir.
  static Future<T?> _bekleyerek<T>(
    BuildContext context,
    Future<T> islem,
  ) async {
    final navigator = Navigator.of(context);
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => PopScope(
          canPop: false,
          child: TarusOnay(
            baslik: t.tarus.cikis.baslik,
            mesaj: t.tarus.cikis.denetleniyor,
            rozet: const SizedBox.square(
              dimension: 22,
              child: CircularProgressIndicator(strokeWidth: 2.2),
            ),
          ),
        ),
      ),
    );
    try {
      return await islem;
    } catch (e) {
      log.warning('Çıkış denetimi başarısız: $e');
      return null;
    } finally {
      navigator.pop();
    }
  }

  void _resyncAll() async {
    stows.fileSyncResyncEverythingDate.value = DateTime.now();
    final allFiles = await FileManager.getAllFiles(
      includeExtensions: true,
      includeAssets: true,
    );
    for (final file in allFiles) {
      syncer.uploader.enqueueRel(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final r = TarusRenkler.of(context);
    final h = t.tarus.hesap;

    // Kardeş uygulamaların Hesap ekranı (Arkiv/Sistem/Pusula) yapısı:
    // kapak ve profil → bölümler → uygulama kartı → Oturumu kapat.
    return ListenableBuilder(
      listenable: Listenable.merge([
        stows.gorunenAd,
        stows.eposta,
        stows.pfp,
        stows.username,
        stows.lastStorageQuota,
      ]),
      builder: (context, _) {
        final quota = stows.lastStorageQuota.value;
        final yan = EdgeInsets.symmetric(
          horizontal: screenWidth > width
              ? (screenWidth - width) / 2
              : TarusOlcu.sayfaYatay + 4,
        );
        final bolumler = <Widget>[
          TarusBolumEtiketi(h.esitlemeDepolama),
          AyarGrubu(
            children: [
              AyarSatiri(
                ikon: TarusIkon.buluttaYukle,
                baslik: quota?.describe() ?? Quota.describePlaceholder(),
                alt: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                    child: LinearProgressIndicator(
                      value: quota?.progressIndicatorValue,
                      minHeight: 7,
                      backgroundColor: r.inputBg,
                      valueColor: AlwaysStoppedAnimation<Color>(r.accent),
                    ),
                  ),
                ),
              ),
              SettingsButton(
                title: h.simdiEsitle,
                subtitle: h.simdiEsitleAciklama,
                icon: TarusIkon.esitle,
                onPressed: _resyncAll,
                ok: false,
              ),
              SettingsButton(
                title: h.webSurumu,
                subtitle: TarusBaglantilar.notWeb.host,
                icon: TarusIkon.baglanti,
                onPressed: () => launchUrl(TarusBaglantilar.notWeb),
              ),
            ],
          ),

          TarusBolumEtiketi(h.destek),
          AyarGrubu(
            children: [
              SettingsButton(
                title: t.tarus.hataBildir,
                subtitle: t.tarus.hataBildirAciklama,
                icon: TarusIkon.hataBildir,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const HataBildirSayfasi(modul: 'Hesap'),
                  ),
                ),
              ),
            ],
          ),

          // App Store 5.1.1(v): hesap uygulama içinden silinebilir.
          TarusBolumEtiketi(h.hesapBolumu),
          AyarGrubu(
            children: [
              SettingsButton(
                title: t.profile.quickLinks.deleteAccount,
                icon: TarusIkon.sil,
                tehlike: true,
                onPressed: () => HesapSilmeDialog.goster(
                  context,
                  onSilindi: () async {
                    await NotCikisi.cikisYap();
                    recheckCurrentStep();
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          TarusKart(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: TarusOlcu.kart,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Text(
                        h.uygulama,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: r.text,
                        ),
                      ),
                    ],
                  ),
                ),
                _SurumSatiri(etiket: h.yukluSurum, deger: AppInfo.info),
                _SurumSatiri(
                  etiket: h.sunucu,
                  deger: NextcloudClientExtension.defaultNextcloudUri.host,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          // Kabuk `HesapCikisDugmesi`: nötr kontur, saydam zemin.
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              foregroundColor: r.text,
              iconColor: r.muted2,
              backgroundColor: Colors.transparent,
              side: BorderSide(color: r.border),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(14)),
              ),
            ),
            onPressed: () => _confirmLogout(context),
            icon: const Icon(TarusIkon.cikis, size: 17),
            label: Text(
              t.profile.logout,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ),
        ];
        return ListView(
          padding: const .only(bottom: 32),
          children: [
            Stack(
              children: [
                const Positioned(top: 0, left: 0, right: 0, child: _Kapak()),
                Padding(
                  padding: yan.copyWith(
                    top: _ProfilAlani.kapak - _ProfilAlani.binme,
                  ),
                  // Const değil: ad, e-posta ve resim değişince yeniden kurulur.
                  // ignore: prefer_const_constructors
                  child: _ProfilAlani(),
                ),
              ],
            ),
            for (final b in bolumler) Padding(padding: yan, child: b),
          ],
        );
      },
    );
  }
}

/// Sürüm kartı satırı: sol etiket (ikincil), sağ değer (birincil, 600).
class _SurumSatiri extends StatelessWidget {
  const new({required this.etiket, required this.deger});

  final String etiket, deger;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: r.bdr1)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: TarusOlcu.kart,
          vertical: 13,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                etiket,
                style: TextStyle(fontSize: 13, color: r.muted2),
              ),
            ),
            Text(
              deger,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: r.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Profil alanı (kabuk mobil `HesapDuzeni`): 275 kapak, üstüne 190 binen
/// 144'lük çerçevede 132 / köşe 22 resim, ad 32/800, altında hesap türü
/// (14/700 vurgu) ve e-posta; en altta «Tarus Kimlik & SSO Profili».
class _ProfilAlani extends StatelessWidget {
  const new();

  static const kapak = 275.0, binme = 190.0;

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final ad = stows.gorunenAd.value.isNotEmpty
        ? stows.gorunenAd.value
        : stows.username.value;
    final eposta = stows.eposta.value;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Center(
          child: Container(
            width: 144,
            height: 144,
            decoration: BoxDecoration(
              color: r.card,
              borderRadius: const .all(.circular(26)),
              border: Border.all(color: r.bg, width: 4),
              boxShadow: const [
                BoxShadow(color: Color(0x40000000), blurRadius: 12),
              ],
            ),
            alignment: .center,
            child: TarusKisiResmi(
              ad: ad,
              resim: stows.pfp.value,
              boyut: 132,
              koseYaricapi: 22,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          ad,
          textAlign: .center,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.45,
            height: 1.2,
            color: r.text,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          t.tarus.hesap.rozet,
          textAlign: .center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: r.accentText,
          ),
        ),
        if (eposta.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            eposta,
            textAlign: .center,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: r.muted,
            ),
          ),
        ],
        const SizedBox(height: 16),
        Material(
          color: r.inputBg,
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            side: BorderSide(color: r.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => launchUrl(TarusBaglantilar.kimlik),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(TarusIkon.guvenlik, size: 16, color: r.accentText),
                  const SizedBox(width: 9),
                  Flexible(
                    child: Text(
                      t.tarus.hesap.kimlikProfili,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: r.text,
                      ),
                    ),
                  ),
                  const SizedBox(width: 9),
                  Icon(TarusIkon.disBaglanti, size: 13, color: r.muted),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Kapak: kabuk `HesapKapagi` çiziminin aynısı (pusula-mobil
/// «theme_adaptive»), genişliğe yayılır.
class const _Kapak() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    final koyu = Theme.brightnessOf(context) == Brightness.dark;
    String hex(Color c) =>
        '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
    final renk = hex(r.accent), zemin = hex(r.bg);
    final cizgi = koyu ? '#ffffff' : renk;
    final ust = koyu
        ? 'stop-color="${hex(r.surface)}"'
        : 'stop-color="$renk" stop-opacity="${0x12 / 0xFF}"';
    return SvgPicture.string(
      '''
<svg viewBox="0 0 400 275" xmlns="http://www.w3.org/2000/svg">
<defs>
<linearGradient id="zemin" x1="0" y1="0" x2="0" y2="1">
<stop offset="0" $ust/>
<stop offset="0.3" stop-color="${hex(koyu ? r.card : r.surface)}"/>
<stop offset="0.7" stop-color="$zemin" stop-opacity="0.9"/>
<stop offset="1" stop-color="$zemin"/>
</linearGradient>
<linearGradient id="gecis" x1="0" y1="0" x2="0" y2="1">
<stop offset="0" stop-color="$zemin" stop-opacity="0"/>
<stop offset="0.5" stop-color="$zemin" stop-opacity="0.5"/>
<stop offset="1" stop-color="$zemin"/>
</linearGradient>
</defs>
<rect width="400" height="275" fill="url(#zemin)"/>
<path d="M-20,70C90,30 200,100 310,50C360,28 400,55 430,40L430,275L-20,275Z" fill="$renk" fill-opacity="${koyu ? 0.035 : 0.02}"/>
<path d="M-20,70C90,30 200,100 310,50C360,28 400,55 430,40" stroke="$renk" stroke-width="1.2" stroke-opacity="${koyu ? 0.20 : 0.12}" fill="none"/>
<path d="M-30,115C80,65 190,140 310,85C370,55 410,95 440,75" stroke="$cizgi" stroke-width="1" stroke-opacity="${koyu ? 0.08 : 0.06}" fill="none"/>
<circle cx="200" cy="50" r="140" stroke="$renk" stroke-width="1" stroke-opacity="${koyu ? 0.08 : 0.05}" fill="none"/>
<circle cx="200" cy="50" r="85" stroke="$renk" stroke-width="1" stroke-dasharray="3 5" stroke-opacity="${koyu ? 0.12 : 0.08}" fill="none"/>
<circle cx="200" cy="50" r="35" stroke="$cizgi" stroke-width="0.8" stroke-opacity="${koyu ? 0.08 : 0.05}" fill="none"/>
<path d="M0,50H400" stroke="$renk" stroke-width="0.8" stroke-dasharray="2 6" stroke-opacity="${koyu ? 0.10 : 0.07}" fill="none"/>
<rect y="110" width="400" height="165" fill="url(#gecis)"/>
</svg>''',
      width: double.infinity,
      height: _ProfilAlani.kapak,
      fit: .fill,
      excludeFromSemantics: true,
    );
  }
}

enum _CikisSecimi { cik, esitle }
