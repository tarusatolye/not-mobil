"""Kabuk paleti -> lib/tarus/tarus_renkler_veri.dart (8 tema token değerleri).

Ortak değerler (zemin, kart, yazı, vurgu, durum renkleri) kabuk mobil
`context/paletler.ts` dosyasından alınır: React Native uygulamalarıyla aynı
palet. Orada olmayan katman, kenar ve gölge token'ları (`ovl`, `bdr`, `elev`)
web `tarus.css`'ten gelir.
"""
import re
import sys

palet_yolu, css_yolu, cikti = sys.argv[1], sys.argv[2], sys.argv[3]
palet = open(palet_yolu, encoding='utf-8').read()
css = open(css_yolu, encoding='utf-8').read()

TEMALAR = ['modern', 'sage', 'karanlik', 'ocean', 'sand', 'sunset', 'forest', 'violet']

# (paletler.ts alanı, Dart alanı)
PALET_ALANLARI = [
    ('bg', 'bg'), ('surface', 'surface'), ('card', 'card'), ('card2', 'card2'),
    ('border', 'border'), ('border2', 'border2'), ('barBg', 'barBg'),
    ('textPrimary', 'text'), ('textSecondary', 'muted2'), ('textMuted', 'muted'),
    ('accent', 'accent'), ('accentText', 'accentText'), ('actionPrimary', 'actionPrimary'),
    ('success', 'success'), ('warning', 'warning'), ('danger', 'danger'), ('info', 'info'),
    ('successText', 'successText'), ('warningText', 'warningText'),
    ('dangerText', 'dangerText'), ('infoText', 'infoText'),
    ('dangerFill', 'dangerFill'), ('successFill', 'successFill'),
    ('modalBg', 'modalBg'), ('inputBg', 'inputBg'),
]
CSS_ALANLARI = [
    ('ovl-1', 'ovl1'), ('ovl-2', 'ovl2'), ('ovl-3', 'ovl3'), ('ovl-4', 'ovl4'),
    ('ovl-5', 'ovl5'), ('bdr-1', 'bdr1'), ('bdr-2', 'bdr2'), ('bdr-3', 'bdr3'),
]

# Marka vurgusu yalnız Modern ve Karanlık'ta görünür; öteki altı temada vurgu
# temanındır. Not `paletler.ts` MARKALAR listesinde yok (React Native değil),
# değerleri burada durur. Kural aynı: accentText kart, zemin ve %14 vurgu
# üstünde, beyaz yazı da actionPrimary üstünde en az 4,5.
MARKA = {
    'modern': {'accent': '#ac865a', 'accentText': '#7a5c38', 'actionPrimary': '#8a6a42'},
    'karanlik': {'accent': '#ac865a', 'accentText': '#cdaa7e', 'actionPrimary': '#8a6a42'},
}


def palet_blogu(ad):
    ortak = palet[palet.index('const ORTAK'):]
    m = re.search(r'\n  ' + ad + r': \{(.*?)\n  \},', ortak, re.S)
    if not m:
        raise SystemExit('palet yok: ' + ad)
    return dict(re.findall(r"(\w+): '([^']+)'", m.group(1)))


def blok(ad):
    m = re.search(r'\.theme-' + ad + r'\s*\{(.*?)\n\}', css, re.S)
    if not m:
        raise SystemExit('tema yok: ' + ad)
    return m.group(1)


def deger(govde, ad):
    m = re.search(r'--' + re.escape(ad) + r'\s*:\s*([^;]+);', govde)
    return m.group(1).strip() if m else None


def renk(v):
    v = v.strip()
    if v.startswith('#'):
        h = v[1:]
        if len(h) == 3:
            h = ''.join(c * 2 for c in h)
        return 'Color(0xFF%s)' % h.upper()
    m = re.match(r'rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*([\d.]+)\s*)?\)', v)
    if m:
        r, g, b = (int(m.group(i)) for i in (1, 2, 3))
        a = float(m.group(4)) if m.group(4) is not None else 1.0
        return 'Color(0x%02X%02X%02X%02X)' % (int(a * 255 + 0.5), r, g, b)
    raise ValueError(v)


def golgeler(v):
    parcalar = re.findall(r'(-?[\d.]+)(?:px)?\s+(-?[\d.]+)(?:px)?\s+(-?[\d.]+)(?:px)?\s+(rgba\([^)]*\))', v)
    out = []
    for x, y, blur, c in parcalar:
        ofset = 'Offset.zero' if float(x) == 0 and float(y) == 0 else 'Offset(%s, %s)' % (float(x), float(y))
        out.append('BoxShadow(offset: %s, blurRadius: %s, color: %s)' % (
            ofset, float(blur), renk(c)))
    return '[' + ', '.join(out) + ']'


satirlar = []
for t in TEMALAR:
    g = blok(t)
    p = palet_blogu(t)
    p.update(MARKA.get(t, {}))
    alanlar = []
    for ts_ad, dart_ad in PALET_ALANLARI:
        if ts_ad not in p:
            raise SystemExit('%s: %s yok' % (t, ts_ad))
        alanlar.append('    %s: %s,' % (dart_ad, renk(p[ts_ad])))
    for css_ad, dart_ad in CSS_ALANLARI:
        v = deger(g, css_ad)
        if v is None or v.startswith('var('):
            raise SystemExit('%s: %s yok (%s)' % (t, css_ad, v))
        alanlar.append('    %s: %s,' % (dart_ad, renk(v)))
    alanlar.append('    elev1: %s,' % golgeler(deger(g, 'elev-1')))
    alanlar.append('    elev2: %s,' % golgeler(deger(g, 'elev-2')))
    satirlar.append("  '%s': TarusRenkler(\n%s\n  )," % (t, '\n'.join(alanlar)))

dart = '''// ÜRETİLDİ — elle düzenlemeyin.
// Kaynak: kabuk/mobil/context/paletler.ts (palet), kabuk/web/css/tarus.css
// (ovl, bdr, elev). Yeniden üretmek için: python scripts/tarus_renkler_uret.py \\
//   ../kabuk/mobil/context/paletler.ts ../kabuk/web/css/tarus.css \\
//   lib/tarus/tarus_renkler_veri.dart && dart format lib/tarus/tarus_renkler_veri.dart
part of 'tarus_renkler.dart';

const _temaRenkleri = <String, TarusRenkler>{
%s
};
''' % '\n'.join(satirlar)
open(cikti, 'w', encoding='utf-8', newline='\n').write(dart)
print('ok', cikti)
