/// Hakkında → Sürüm notları: kullanıcıya dönük özet (STANDARTLAR §19).
///
/// Her not en fazla üç cümle; ne kodlandığını değil, kullanıcının neyi
/// farklı gördüğünü anlatır. En yeni kayıt üstte. Sürüm adı rakamla, `v`
/// öneki yok. Ayrıntılı tarihçe: `TARUS_NOT.md` → Sürüm notları.
class const SurumNotu(final String surum, final String tarih, final String not);

/// tarus Not'un ilk yayını (tarus sürüm şeması 1.0.0).
const ilkYayin = '2 Ekim 2026';

const surumNotlari = <SurumNotu>[
  SurumNotu(
    '1.3.5',
    '23 Aralık 2026',
    'Görünüm öteki tarus uygulamalarıyla aynı oldu: temalar, giriş ekranı, '
        'düğmeler ve pencereler yenilendi, artı düğmesi alt çubuğun içine alındı. '
        'Uygulama logolu yeni açılış ekranıyla açılır. İçinde not olan klasör '
        'silinirken onay istenir.',
  ),
  SurumNotu(
    '1.3.4',
    '30 Kasım 2026',
    'Ayarlar ve pencereler diğer tarus uygulamalarıyla aynı görünümde; '
        'Hata bildir artık uygulama sürümünü de gönderir.',
  ),
  SurumNotu(
    '1.3.3',
    '29 Kasım 2026',
    'Ayarlar ve pencereler diğer tarus uygulamalarıyla aynı görünümde: '
        'Tema Görünüm bölümünde, çıkış düğmesi «Oturumu kapat», pencere '
        'köşeleri daha yuvarlak. Hata bildir artık uygulama sürümünü de gönderir.',
  ),
  SurumNotu(
    '1.3.2',
    '29 Kasım 2026',
    'Bir sorunla karşılaşınca ekrana uzun basıp Hata bildir’i seçebilirsiniz; '
        'menü artık ortada küçük bir pencere olarak açılır. Bildirimle birlikte '
        'bulunduğunuz sayfanın Türkçe adı ve uygulama sürümü de gönderilir.',
  ),
  SurumNotu(
    '1.3.1',
    '15 Kasım 2026',
    'Hesap ekranı diğer tarus uygulamalarıyla aynı düzende: profil kartı, '
        'Eşitleme ve depolama, Destek ve Hesap bölümleri, uygulama sürüm kartı '
        've Çıkış yap düğmesi. Modern ve Karanlık temada vurgu rengi Not’un '
        'taba markası oldu; pencerelerde İptal düğmesi artık kırmızı değil, '
        'üst çubuklar 54 pt ve alt çizgili.',
  ),
  SurumNotu(
    '1.3.0',
    '24 Ekim 2026',
    'Notlar sayfasındaki arama düğmesiyle bütün not ve klasörlerinizi ada '
        'göre arayabilirsiniz; «isik» yazınca «Işık» da bulunur. Notlar Özel, '
        'Şirket İçi ve Proje kategorilerine ayrılır; kartta kategori rozeti, '
        'listede kategori sekmeleri görünür. Proje kategorisindeki not bir '
        'Pusula projesine bağlanır ve Pusula’daki eskiz bağlantısı notu '
        'doğrudan açar.',
  ),
  SurumNotu(
    '1.2.0',
    '20 Ekim 2026',
    'Not artık yalnız Pusula hesabıyla kullanılıyor: e-posta ve parolanızla '
        'giriş yapıyorsunuz, başka sunucu seçeneği kalktı. Çıkış yapınca '
        'notlar bu cihazdan silinir ve not.tarus.tr’de kalır; eşitlenmemiş '
        'değişiklik varsa önce uyarılırsınız. Kaybolan bir cihazı Pusula › '
        'Hesap › Bağlı cihazlar’dan kaldırabilirsiniz.',
  ),
  SurumNotu(
    '1.1.7',
    '8 Ekim 2026',
    'Not düzenleyicinin menüsü, sayfa listesi, renk seçici ve sayfadaki '
        'yakınlaştırma ve kilit düğmeleri tarus görünümüne geçti. Ayarlar’da '
        'telefon ve tablet düzeni artık ayrı ikonlarla seçiliyor; Kayıtlar ve '
        'Hata bildir ekranları temanızın renklerinde.',
  ),
  SurumNotu(
    '1.1.6',
    '8 Ekim 2026',
    'Notlar telefonda ve webde tek listede; şifreleme parolası artık '
        'gerekmiyor, notlar sunucuda şifreli saklanıyor.',
  ),
  SurumNotu(
    '1.1.5',
    '7 Ekim 2026',
    'Arayüz tarus tasarım diline geçti: Inter yazı tipi, tek ikon ailesi, '
        'yeni kartlar, pencereler ve Ayarlar; vurgu rengi seçtiğiniz temadan '
        'geliyor. Alt çubuk Pusula Mobil gibi yüzüyor, ortadaki + ile yeni not '
        'açılıyor ve ilk sekmenin adı artık Hızlı Bakış. Kağıt çizgileri temadan '
        'bağımsız, dışa aktarılan sayfayla aynı renkte; Karanlık temada not '
        'adları yeniden okunuyor.',
  ),
  SurumNotu(
    '1.1.4',
    '6 Ekim 2026',
    'Ana ekran ikonu tarus Not işareti oldu; telefonun renkli ikon '
        'temalarında da doğru görünüyor.',
  ),
  SurumNotu(
    '1.1.3',
    '6 Ekim 2026',
    'Gizlilik politikası ve hesap silme tarus.tr’ye taşındı; Ayarlar’dan '
        'eşitlemeyi ve cihazdaki notları silmenin yolları anlatılıyor.',
  ),
  SurumNotu(
    '1.1.2',
    '5 Ekim 2026',
    'Uygulamanın her yerinde ad tarus Not olarak görünüyor.',
  ),
  SurumNotu(
    '1.1.1',
    '4 Ekim 2026',
    'İlk açılışta tema Modern Işık. Boş bir yere basılı tutunca Hata bildir '
        'menüsü açılıyor.',
  ),
  SurumNotu(
    '1.1.0',
    '3 Ekim 2026',
    'tarus’un sekiz teması geldi; Ayarlar → Hata bildir ile sorunu ekran '
        'adıyla birlikte gönderebilirsiniz.',
  ),
  SurumNotu(
    '1.0.0',
    ilkYayin,
    'tarus Not ilk sürüm: el yazısı notlar, klasörler ve Pusula eşitleme '
        'belirteciyle not.tarus.tr’ye eşitleme.',
  ),
];
