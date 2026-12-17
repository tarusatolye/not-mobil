import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saber/tarus/acilis_yollari.dart';

/// Açılış ekranı (STANDARTLAR-MOBIL §16; web karşılığı kabuk
/// `vite/acilisEkrani.ts`): logo çizilir ve dolar, «tarus Not» alttan kayar.
///
/// [child] bu ekranın altında hemen kurulur (veri paralel). En az süre ve
/// bekleme metni yoktur: oturum `runApp`'tan önce okunduğundan animasyon bir kez
/// oynar ve 200 ms'de kalkar. Zemin sistemin açık/koyu görünümünü izler (native
/// açılış uygulama temasını okuyamaz).
class AcilisKatmani extends StatefulWidget {
  const AcilisKatmani({super.key, required this.child});

  final Widget child;

  @override
  State<AcilisKatmani> createState() => _AcilisKatmaniState();
}

class _AcilisKatmaniState extends State<AcilisKatmani>
    with TickerProviderStateMixin {
  late final AnimationController _cizim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );
  late final AnimationController _cikis = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
  );
  var _bitti = false;
  var _kalkiyor = false;

  @override
  void initState() {
    super.initState();
    // İlk (boş zeminli) kare çizildikten sonra oynat.
    WidgetsBinding.instance.addPostFrameCallback((_) => _oynat());
  }

  Future<void> _oynat() async {
    if (!mounted) return;
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _cizim.value = 1; // hareket azaltma: durgun
    } else {
      await _cizim.forward();
    }
    if (!mounted) return;
    setState(() => _kalkiyor = true); // dokunmalar alttaki uygulamaya geçsin
    await _cikis.forward();
    if (!mounted) return;
    setState(() => _bitti = true);
  }

  @override
  void dispose() {
    _cizim.dispose();
    _cikis.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      textDirection: TextDirection.ltr,
      fit: StackFit.expand,
      children: [
        widget.child,
        if (!_bitti) _ekran(context),
      ],
    );
  }

  Widget _ekran(BuildContext context) {
    final koyu =
        MediaQuery.maybePlatformBrightnessOf(context) == Brightness.dark;
    final renk = koyu ? acilisKoyu : acilisAcik;
    return IgnorePointer(
      key: const Key('tarus-acilis'),
      ignoring: _kalkiyor,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: koyu ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        child: FadeTransition(
          opacity: Tween<double>(begin: 1, end: 0)
              .chain(CurveTween(curve: const Cubic(0.4, 0, 1, 1)))
              .animate(_cikis),
          child: ColoredBox(
            color: renk.zemin,
            child: Center(
              child: Semantics(
                label: 'tarus Not',
                textDirection: TextDirection.ltr,
                child: CustomPaint(
                  size: const Size.square(acilisTuvali),
                  painter: _AcilisCizeri(_cizim, renk.isaret, renk.tarus, renk.urun),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Zamanlama web ile aynı (ms): belirme 0–120, yaylanma 0–300, çizgi 0–300,
/// dolgu 250–400, ad 150–350.
class _AcilisCizeri extends CustomPainter {
  _AcilisCizeri(this.zaman, this.isaret, this.tarus, this.urun)
    : super(repaint: zaman);

  final Animation<double> zaman;
  final Color isaret, tarus, urun;

  static const _toplamMs = 400;

  double _dilim(int bas, int son, Curve egri) =>
      Interval(bas / _toplamMs, son / _toplamMs, curve: egri)
          .transform(zaman.value);

  @override
  void paint(Canvas canvas, Size size) {
    const yay = Cubic(0.34, 1.56, 0.64, 1);
    final belir = _dilim(0, 120, Curves.easeOut);
    final buyume = _dilim(0, 300, Curves.linear);
    final olcek = buyume < 0.65
        ? 0.86 + (1.04 - 0.86) * yay.transform(buyume / 0.65)
        : 1.04 + (1 - 1.04) * yay.transform((buyume - 0.65) / 0.35);
    final cizgi = _dilim(0, 300, const Cubic(0.4, 0, 0.2, 1));
    final dolgu = _dilim(250, 400, Curves.easeOut);
    final ad = _dilim(150, 350, const Cubic(0.25, 0.46, 0.45, 0.94));

    // İşaret, tuvalin ortasında.
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(olcek);
    canvas.translate(-size.width / 2, -size.height / 2);
    canvas.translate(acilisIsaretKaymasi, acilisIsaretKaymasi);
    canvas.scale(acilisIsaretOlcegi);
    final yol = acilisIsaretYolu();
    canvas.drawPath(
      yol,
      Paint()..color = isaret.withValues(alpha: belir * dolgu),
    );
    final kalem = Paint()
      ..color = isaret.withValues(alpha: belir)
      ..style = PaintingStyle.stroke
      ..strokeWidth = acilisIsaretCizgisi;
    // Alt yollar sırayla çizilir (SVG `pathLength` davranışı).
    final parcalar = yol.computeMetrics().toList();
    var kalan = cizgi * parcalar.fold<double>(0, (t, p) => t + p.length);
    for (final parca in parcalar) {
      if (kalan <= 0) break;
      canvas.drawPath(parca.extractPath(0, kalan), kalem);
      kalan -= parca.length;
    }
    canvas.restore();

    canvas.save();
    canvas.translate(0, 8 * (1 - ad));
    canvas.drawPath(
      acilisTarusYolu(),
      Paint()..color = tarus.withValues(alpha: ad),
    );
    canvas.drawPath(
      acilisUrunYolu(),
      Paint()..color = urun.withValues(alpha: ad),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_AcilisCizeri eski) =>
      eski.isaret != isaret || eski.tarus != tarus || eski.urun != urun;
}
