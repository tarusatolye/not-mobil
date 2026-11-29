import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:saber/data/nextcloud/hata_bildir.dart';
import 'package:saber/pages/user/hata_bildir_sayfasi.dart';
import 'package:saber/tarus/tarus_ikon.dart';
import 'package:saber/tarus/tarus_olcu.dart';
import 'package:saber/tarus/tarus_renkler.dart';

/// Basılı tutma menüsü: web'deki sağ tık menüsünün mobil karşılığı
/// (pusula-mobil ve posta-mobil `BaglamMenusu` ile aynı davranış).
///
/// Ekranın boş bir yerinde parmak ~0,7 sn kıpırdamadan basılı tutulunca ortada
/// "Hata bildir" onayı açılır (alttan açılan sayfa yok, ekosistem standardı). Tanıyıcı Flutter hareket yarışına katılır:
/// kaydırma, dokunma ve kendi basılı tutma işlevi olan öğeler (not kartı
/// seçimi, ayarı sıfırlama, metin seçimi) önce kazanır, o dokunuşta menü
/// açılmaz. Yazı alanı odaklıysa da açılmaz.
///
/// Çizim yüzeyleri (düzenleyici, beyaz tahta) sarılmaz: kalemi kıpırdatmadan
/// tutmak orada çizimdir.
class BaglamMenusu extends StatelessWidget {
  const new({
    super.key,
    required this.modul,
    required this.child,
    this.etkin = true,
  });

  /// Hata bildiriminin "Ekran" alanı (Pusula'da modül).
  final String modul;
  final Widget child;
  final bool etkin;

  static const basiliTutma = Duration(milliseconds: 700);

  /// Odakta bir yazı alanı var mı (metin seçme/yapıştırma menüsü onundur).
  static bool get _yaziOdakta {
    final odak = FocusManager.instance.primaryFocus?.context;
    if (odak == null) return false;
    return odak.widget is EditableText ||
        odak.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  static Future<void> menuyuAc(BuildContext context, String modul) async {
    final secim = await showDialog<bool>(
      context: context,
      builder: (_) => const _HataBildirDiyalogu(),
    );
    if (secim != true || !context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HataBildirSayfasi(modul: HataBildir.ekranAdi(modul)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!etkin) return child;
    return RawGestureDetector(
      behavior: .translucent,
      gestures: {
        LongPressGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<LongPressGestureRecognizer>(
              () => LongPressGestureRecognizer(duration: basiliTutma),
              (tanima) => tanima.onLongPress = () {
                if (_yaziOdakta) return;
                menuyuAc(context, modul);
              },
            ),
      },
      child: child,
    );
  }
}

/// Ortada küçük "Hata bildir" diyaloğu (pusula-mobil `BaglamMenusu` ile aynı
/// görünüm): hata tonlu simge kutusu, başlık, açıklama, kırmızı ana düğme ve
/// sade "Vazgeç". `true` = bildir, `false`/null = vazgeç.
class _HataBildirDiyalogu extends StatelessWidget {
  const _HataBildirDiyalogu();

  @override
  Widget build(BuildContext context) {
    final r = TarusRenkler.of(context);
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
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: r.danger.withValues(alpha: 0.12),
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                  ),
                  alignment: Alignment.center,
                  child: Icon(TarusIkon.hataBildir, size: 24, color: r.danger),
                ),
              ),
              const SizedBox(height: 14),
              Semantics(
                header: true,
                child: Text(
                  'Hata bildir',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: r.text,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Bu ekranda bir sorun mu var? '
                'Ekran adı bildirime otomatik eklenir.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.5, height: 1.48, color: r.muted2),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: FilledButton.styleFrom(
                  backgroundColor: r.danger,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(46),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text('Hata bildir'),
              ),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                style: TextButton.styleFrom(
                  foregroundColor: r.muted2,
                  minimumSize: const Size.fromHeight(44),
                ),
                child: const Text(
                  'Vazgeç',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
