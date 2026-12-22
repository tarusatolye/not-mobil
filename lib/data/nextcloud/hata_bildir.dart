import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:http/http.dart' as http;
import 'package:saber/data/nextcloud/nextcloud_client_extension.dart';
import 'package:saber/data/nextcloud/pusula_giris.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/data/version.dart';
import 'package:saber/i18n/strings.g.dart';

/// tarus Hata bildir (web'deki "Hata bildir"in mobil karşılığı).
///
/// not-mobil'de Pusula oturumu yoktur: «Pusula ile giriş» oturum anahtarını
/// yalnız eşitleme belirtecini almak için kullanır ve hemen kapatır. Kayıt eşitleme belirteciyle Not sunucusuna (`POST /mobil/hata-bildir`)
/// gider; Not sunucusu onu Pusula'ya (`/not/hata-bildir/`) iletir, oradan
/// sistem.tarus.tr Hata Panosu'na `not.tarus.tr` altında düşer.
abstract final class HataBildir {
  /// Pusula alanı metin; ekran görüntüsü base64 gömülür, büyükse reddedilir.
  static const enBuyukGoruntu = 2 * 1024 * 1024;

  /// Bildirimdeki ekran adı: teknik rota/alt sayfa adı yerine kullanıcının
  /// gördüğü Türkçe ad (pusula-mobil `ekranAdi.ts`). Bilinmeyen ad olduğu
  /// gibi döner; boşsa uygulama adı.
  static const _ekranAdlari = {
    'recent': 'Hızlı Bakış',
    'home': 'Hızlı Bakış',
    'browse': 'Notlar',
    'whiteboard': 'Beyaz tahta',
    'settings': 'Ayarlar',
    'login': 'Giriş',
    'profile': 'Hesap',
    'logs': 'Kayıtlar',
    'edit': 'Not düzenleyici',
  };

  static String ekranAdi(String? ad) {
    final a = (ad ?? '').trim();
    if (a.isEmpty) return 'Not Mobil';
    return _ekranAdlari[a.toLowerCase()] ?? a;
  }

  /// Kullanıcıya gösterilen ekran adı: kayda Türkçe ad ([ekranAdi]) gider,
  /// ekranda uygulamanın dilinde görünür.
  static String gorunenEkranAdi(String modul) => switch (ekranAdi(modul)) {
    'Hızlı Bakış' => t.home.titles.home,
    'Notlar' => t.home.titles.browse,
    'Beyaz tahta' => t.home.titles.whiteboard,
    'Ayarlar' => t.home.titles.settings,
    'Giriş' => t.tarus.hataBildirimi.ekranGiris,
    'Hesap' => t.profile.title,
    'Kayıtlar' => t.logs.logs,
    'Not düzenleyici' => t.tarus.hataBildirimi.ekranDuzenleyici,
    final ad => ad,
  };

  /// Bildirimdeki sürüm: «1.3.2+103020» (pusula-mobil `hataSurumu.ts`; Hata
  /// Panosu `+` sonrasını sürüm karşılaştırmasında yok sayar).
  static String get surum => '$buildName+$buildNumber';

  static bool get bagliMi => stows.ncPassword.value.isNotEmpty;

  static Uri get sunucu => stows.url.value.isEmpty
      ? NextcloudClientExtension.defaultNextcloudUri
      : Uri.parse(stows.url.value);

  /// Kaydı gönderir; başarısızsa [HataBildirHatasi] fırlatır.
  static Future<void> gonder({
    required String baslik,
    required String aciklama,
    HataBildirTuru tur = .hata,
    String modul = 'Not Mobil',
    HataBildirCihazi cihaz = const HataBildirCihazi(),
    Uint8List? goruntu,
    String goruntuTuru = 'image/png',
    http.Client? httpClient,
  }) async {
    if (!bagliMi) throw HataBildirHatasi(t.tarus.hataBildirimi.onceBaglan);
    if (goruntu != null && goruntu.length > enBuyukGoruntu) {
      throw HataBildirHatasi(t.tarus.hataBildirimi.goruntuBuyuk);
    }
    final kimlik = base64Encode(
      utf8.encode('${stows.username.value}:${stows.ncPassword.value}'),
    );
    final client = httpClient ?? NextcloudClientExtension.newHttpClient();
    final http.Response yanit;
    try {
      yanit = await client.post(
        sunucu.resolve('mobil/hata-bildir'),
        headers: {
          'Authorization': 'Basic $kimlik',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'title': baslik.trim(),
          'description': tur.aciklamaya(aciklama.trim()),
          'module': ekranAdi(modul),
          'screenshot': goruntu == null
              ? ''
              : 'data:$goruntuTuru;base64,${base64Encode(goruntu)}',
          'meta': {
            'platform': Platform.operatingSystem,
            'platformVersion': cihaz.surum ?? Platform.operatingSystemVersion,
            'cihaz': ?cihaz.ad,
            'client': 'not-mobil',
            'appVersion': surum,
          },
        }),
      );
    } on Exception {
      throw HataBildirHatasi(t.tarus.hataBildirimi.ulasilamadi);
    } finally {
      if (httpClient == null) client.close();
    }
    if (yanit.statusCode == 201) return;
    String? detay;
    try {
      detay =
          (jsonDecode(yanit.body) as Map<String, dynamic>)['detail'] as String?;
    } on Object {
      detay = null;
    }
    throw HataBildirHatasi(
      detay ?? t.tarus.hataBildirimi.gonderilemedi(kod: yanit.statusCode),
    );
  }
}

/// Türe göre form metinleri değişir. Sunucuda tür alanı yok: Not sunucusu
/// (`/mobil/hata-bildir`) bilmediği alanı atar, Pusula (`/not/hata-bildir/`)
/// her kaydı «Hata» türünde açar. Seçim kaybolmasın diye hata dışındaki tür
/// açıklamanın ilk satırına yazılır; pano Türkçe olduğundan çevrilmez.
enum HataBildirTuru {
  hata,
  fikir,
  diger;

  String aciklamaya(String aciklama) => switch (this) {
    hata => aciklama,
    fikir => 'Tür: Fikir\n$aciklama',
    diger => 'Tür: Diğer\n$aciklama',
  };
}

/// Kayda eklenen cihaz bilgisi (kabuk `HataBildirMeta`).
class const HataBildirCihazi({
  /// İşletim sistemi sürümü («15»); bilinmiyorsa null.
  final String? surum,

  /// Cihaz adı («Samsung SM-X200»); bilinmiyorsa null.
  final String? ad,
}) {
  static Future<HataBildirCihazi> oku() async {
    if (!Platform.isAndroid && !Platform.isIOS) return const .new();
    try {
      final bilgi = DeviceInfoPlugin();
      return HataBildirCihazi(
        surum: Platform.isAndroid
            ? (await bilgi.androidInfo).version.release
            : (await bilgi.iosInfo).systemVersion,
        ad: await PusulaGiris.buCihazinAdi(),
      );
    } on Object {
      return const .new();
    }
  }

  /// «Not Mobil 1.3.2+103020 · Android 15 · Samsung SM-X200 · Ekran: Hesap»:
  /// kabuk `metaSatiri` biçimi, sonda bildirimin açıldığı ekran.
  String satir(String modul) {
    final platform = switch (Platform.operatingSystem) {
      'android' => 'Android',
      'ios' => 'iOS',
      final p => p,
    };
    return [
      'Not Mobil ${HataBildir.surum}',
      [platform, ?surum].join(' '),
      ?ad,
      if (modul != 'Not Mobil')
        t.tarus.hataBildirimi.ekran(ad: HataBildir.gorunenEkranAdi(modul)),
    ].join(' · ');
  }
}

class HataBildirHatasi implements Exception {
  const new(this.mesaj);
  final String mesaj;

  @override
  String toString() => mesaj;
}
