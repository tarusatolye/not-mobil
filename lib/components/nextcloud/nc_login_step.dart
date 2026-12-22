import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:nextcloud/nextcloud.dart' show DynamiteStatusCodeException;
import 'package:saber/data/nextcloud/pusula_giris.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/tarus_bilesenler.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

const _genislik = 420.0;

/// React Native'in varsayılan satır yüksekliği (Inter): kardeş uygulamalarla
/// aynı boy çıksın diye temanın 1,45'i yerine.
const _satir = 1.2;

/// tarus Not giriş ekranı: ölçü, düzen ve metin kabuk mobil `GirisEkrani`
/// ile aynı. Ortalanmış 64 px marka plakası, «tarus **Not**» ve ürün tanımı,
/// altında «Giriş Yapın» kartı; iki adımlı doğrulamada aynı kart kod adımına
/// geçer. İşaret ve ad markanın, kutu ve düğme temanın rengindedir. Kartın
/// altına açıklama konmaz (gizlilik satırı Hakkında'da).
/// Sunucu seçimi yok: kimlik Pusula, notlar not.tarus.tr.
class NcLoginStep extends StatelessWidget {
  const new({super.key, required this.recheckCurrentStep});

  final void Function() recheckCurrentStep;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, kisit) => SingleChildScrollView(
        keyboardDismissBehavior: .onDrag,
        padding: const .symmetric(horizontal: 32, vertical: 24),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (kisit.maxHeight - 48).clamp(0, double.infinity),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _genislik),
              // Web girişindeki `fade-in zoom-in-95 duration-700` karşılığı:
              // marka ve kart tek blok olarak açılır.
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (context, d, child) => Opacity(
                  opacity: d,
                  child: Transform.scale(scale: 0.95 + 0.05 * d, child: child),
                ),
                child: Column(
                  mainAxisSize: .min,
                  children: [
                    const _Marka(),
                    const SizedBox(height: 32),
                    _GirisKarti(onBaglandi: recheckCurrentStep),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 64 px marka plakası + «tarus **Not**» + ürün tanımı.
class const _Marka() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
    return Column(
      children: [
        const TarusNotIsareti(boyut: 64),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(
            text: 'tarus ',
            children: [
              TextSpan(
                text: 'Not',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: TarusRenkler.markaAdi(Theme.brightnessOf(context)),
                ),
              ),
            ],
          ),
          style: TextStyle(
            fontSize: 30,
            height: _satir,
            fontWeight: FontWeight.w400,
            color: r.text,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          t.tarus.giris.urunTanimi,
          textAlign: .center,
          style: TextStyle(
            fontSize: 14,
            height: _satir,
            fontWeight: FontWeight.w700,
            color: r.muted2,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}

/// «Giriş Yapın» kartı: e-posta + şifre (ve gerekirse iki adımlı kod).
class const _GirisKarti({required final VoidCallback onBaglandi})
    extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final epostaController = useTextEditingController(
      text: stows.kayitliEposta.value,
    );
    final parolaController = useTextEditingController();
    final kodController = useTextEditingController();
    final beniHatirla = useState(true);
    final challenge = useState<String?>(null);
    final bekliyor = useState(false);
    final hata = useState<String?>(null);
    final g = t.tarus.giris;

    Future<void> girisYap() async {
      final eposta = epostaController.text.trim();
      if (challenge.value == null &&
          (eposta.isEmpty || parolaController.text.isEmpty)) {
        hata.value = g.alanlariDoldurun;
        return;
      }
      if (challenge.value != null && kodController.text.trim().isEmpty) {
        hata.value = g.koduGirin;
        return;
      }
      bekliyor.value = true;
      hata.value = null;
      String? belirtec;
      try {
        final sonuc = challenge.value == null
            ? await PusulaGiris.girisYap(
                eposta: eposta,
                parola: parolaController.text,
              )
            : await PusulaGiris.ikiAdimiTamamla(
                challenge: challenge.value!,
                kod: kodController.text,
              );
        switch (sonuc) {
          case IkiAdimGerekli(challenge: final c):
            kodController.clear();
            challenge.value = c;
            return;
          case BelirtecAlindi(belirtec: final b):
            belirtec = b;
            await PusulaGiris.baglan(belirtec: b);
            // «Beni Hatırla» yalnız e-postayı saklar; şifre cihazda tutulmaz.
            stows.kayitliEposta.value = beniHatirla.value ? eposta : '';
            parolaController.clear();
            onBaglandi();
        }
      } on PusulaGirisHatasi catch (e) {
        hata.value = e.mesaj;
      } on DynamiteStatusCodeException catch (e) {
        hata.value = t.tarus.pusula.notSunucusuReddetti(kod: e.statusCode);
      } catch (e) {
        hata.value = t.tarus.pusula.baglanilamadi(hata: '$e');
      } finally {
        if (belirtec != null && hata.value != null) {
          unawaited(PusulaGiris.birak(belirtec));
        }
        bekliyor.value = false;
      }
    }

    final r = TarusRenkler.of(context);
    final ikiAdim = challenge.value != null;

    Widget etiket(String metin, {double ust = 0}) => Padding(
      padding: EdgeInsets.only(top: ust, bottom: 8),
      child: Text(
        metin,
        style: TextStyle(
          fontSize: 12,
          height: _satir,
          fontWeight: FontWeight.w700,
          color: r.muted2,
        ),
      ),
    );

    // Kabuk alanı: 44 yükseklik, köşe 12, kenarlık 1, yazı 15.
    OutlineInputBorder kenar(Color renk, [double kalinlik = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: renk, width: kalinlik),
        );
    InputDecoration alan(String ornek) => InputDecoration(
      hintText: ornek,
      hintStyle: TextStyle(fontSize: 15, height: _satir, color: r.muted),
      isDense: true,
      constraints: const BoxConstraints(minHeight: 44),
      // Çizilen kutu 44 olsun: 18 satır + 2 × 13.
      contentPadding: const .symmetric(horizontal: 14, vertical: 13),
      border: kenar(r.border),
      enabledBorder: kenar(r.border),
      focusedBorder: kenar(r.accent, 1.5),
    );
    final alanYazisi = TextStyle(fontSize: 15, height: _satir, color: r.text);

    return Container(
      width: double.infinity,
      padding: const .all(24),
      decoration: BoxDecoration(
        color: r.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: r.border),
      ),
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            if (!ikiAdim) ...[
              Text(
                g.girisYapin,
                textAlign: .center,
                style: TextStyle(
                  fontSize: 14,
                  height: _satir,
                  fontWeight: FontWeight.w800,
                  color: r.text,
                ),
              ),
              const SizedBox(height: 18),
              etiket(g.eposta),
              TextField(
                controller: epostaController,
                autocorrect: false,
                enableSuggestions: false,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [
                  AutofillHints.email,
                  AutofillHints.username,
                ],
                style: alanYazisi,
                decoration: alan(g.epostaOrnek),
              ),
              etiket(g.parola, ust: 16),
              TextField(
                controller: parolaController,
                obscureText: true,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                onSubmitted: (_) {
                  if (!bekliyor.value) girisYap();
                },
                style: alanYazisi,
                decoration: alan(g.parolaOrnek),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: .centerLeft,
                child: Semantics(
                  checked: beniHatirla.value,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(6),
                    onTap: () => beniHatirla.value = !beniHatirla.value,
                    child: SizedBox(
                      height: 44,
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 120),
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: beniHatirla.value
                                  ? r.actionPrimary
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                width: 1.5,
                                color: beniHatirla.value
                                    ? r.actionPrimary
                                    : r.muted,
                              ),
                            ),
                            child: beniHatirla.value
                                ? const Icon(
                                    TarusIkon.tamam,
                                    size: 13,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 9),
                          Text(
                            g.beniHatirla,
                            style: TextStyle(fontSize: 12.5, color: r.muted2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ] else ...[
              Icon(TarusIkon.guvenlik, size: 28, color: r.accentText),
              const SizedBox(height: 10),
              Text(
                g.ikiAdimBaslik,
                textAlign: .center,
                style: TextStyle(
                  fontSize: 16,
                  height: _satir,
                  fontWeight: FontWeight.w800,
                  color: r.text,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                g.ikiAdimAciklama,
                textAlign: .center,
                style: TextStyle(fontSize: 12.5, color: r.muted2, height: 1.44),
              ),
              const SizedBox(height: 22),
              TextField(
                controller: kodController,
                autofocus: true,
                autocorrect: false,
                enableSuggestions: false,
                textAlign: .center,
                textCapitalization: .characters,
                keyboardType: TextInputType.visiblePassword,
                autofillHints: const [AutofillHints.oneTimeCode],
                style: TextStyle(
                  fontSize: 22,
                  height: _satir,
                  letterSpacing: 6,
                  fontWeight: FontWeight.w700,
                  color: r.text,
                ),
                onSubmitted: (_) {
                  if (!bekliyor.value) girisYap();
                },
                decoration: alan('000000'),
              ),
            ],
            if (hata.value != null) ...[
              const SizedBox(height: 14),
              Text(
                hata.value!,
                style: TextStyle(
                  fontSize: 12.5,
                  color: r.dangerText,
                  height: 1.4,
                ),
              ),
            ],
            SizedBox(height: ikiAdim ? 22 : 14),
            // Kabuk `Dugme` (büyük, birincil): 48, köşe 14, yazı 14/700.
            Opacity(
              opacity: bekliyor.value ? TarusOlcu.pasifOpaklik : 1,
              child: FilledButton(
                onPressed: bekliyor.value ? null : girisYap,
                style: FilledButton.styleFrom(
                  disabledBackgroundColor: r.actionPrimary,
                  disabledForegroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(TarusOlcu.birincilDugme),
                  tapTargetSize: .shrinkWrap,
                  textStyle: TextTheme.of(context).labelLarge!
                      .copyWith(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                child: bekliyor.value
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(ikiAdim ? g.dogrula : g.baglan),
              ),
            ),
            if (ikiAdim) ...[
              const SizedBox(height: 8),
              TextButton.icon(
                style: TextButton.styleFrom(minimumSize: const Size(48, 44)),
                onPressed: bekliyor.value
                    ? null
                    : () {
                        challenge.value = null;
                        hata.value = null;
                        parolaController.clear();
                      },
                icon: Icon(TarusIkon.geri, size: 16, color: r.muted),
                label: Text(
                  g.girisEkraninaDon,
                  style: TextStyle(fontSize: 12.5, color: r.muted2),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
