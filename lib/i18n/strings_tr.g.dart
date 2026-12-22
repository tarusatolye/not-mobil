///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsTr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

	/// Metadata for the translations of <tr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	late final TranslationsTr _root = this; // ignore: unused_field

	@override 
	TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$tr common = _Translations$common$tr._(_root);
	@override late final _Translations$home$tr home = _Translations$home$tr._(_root);
	@override late final _Translations$sentry$tr sentry = _Translations$sentry$tr._(_root);
	@override late final _Translations$settings$tr settings = _Translations$settings$tr._(_root);
	@override late final _Translations$logs$tr logs = _Translations$logs$tr._(_root);
	@override late final _Translations$login$tr login = _Translations$login$tr._(_root);
	@override late final _Translations$profile$tr profile = _Translations$profile$tr._(_root);
	@override late final _Translations$appInfo$tr appInfo = _Translations$appInfo$tr._(_root);
	@override late final _Translations$update$tr update = _Translations$update$tr._(_root);
	@override late final _Translations$editor$tr editor = _Translations$editor$tr._(_root);
	@override late final _Translations$tarus$tr tarus = _Translations$tarus$tr._(_root);
}

// Path: common
class _Translations$common$tr extends Translations$common$en {
	_Translations$common$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get done => 'Tamamlandı';
	@override String get continueBtn => 'Devam';
	@override String get cancel => 'Vazgeç';
}

// Path: home
class _Translations$home$tr extends Translations$home$en {
	_Translations$home$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$home$tabs$tr tabs = _Translations$home$tabs$tr._(_root);
	@override late final _Translations$home$titles$tr titles = _Translations$home$titles$tr._(_root);
	@override late final _Translations$home$tooltips$tr tooltips = _Translations$home$tooltips$tr._(_root);
	@override late final _Translations$home$create$tr create = _Translations$home$create$tr._(_root);
	@override String get welcome => 'Not\'a hoş geldiniz';
	@override String get invalidFormat => 'Seçtiğiniz dosya desteklenmiyor. Lütfen bir .sbn, .sbn2, .sba veya .pdf dosyası seçin.';
	@override String get noFiles => 'Dosya yok';
	@override String get createNewNote => 'Yeni bir not oluşturmak için + butonuna tıklayınız';
	@override String get backFolder => 'Önceki klasöre dön';
	@override late final _Translations$home$newFolder$tr newFolder = _Translations$home$newFolder$tr._(_root);
	@override late final _Translations$home$renameNote$tr renameNote = _Translations$home$renameNote$tr._(_root);
	@override late final _Translations$home$moveNote$tr moveNote = _Translations$home$moveNote$tr._(_root);
	@override String get deleteNote => 'Notu sil';
	@override late final _Translations$home$deleteNoteDialog$tr deleteNoteDialog = _Translations$home$deleteNoteDialog$tr._(_root);
	@override late final _Translations$home$renameFolder$tr renameFolder = _Translations$home$renameFolder$tr._(_root);
	@override late final _Translations$home$deleteFolder$tr deleteFolder = _Translations$home$deleteFolder$tr._(_root);
	@override late final _Translations$home$sort$tr sort = _Translations$home$sort$tr._(_root);
	@override late final _Translations$home$layout$tr layout = _Translations$home$layout$tr._(_root);
	@override String get noPreviewAvailable => 'Önizleme yok';
}

// Path: sentry
class _Translations$sentry$tr extends Translations$sentry$en {
	_Translations$sentry$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$sentry$consent$tr consent = _Translations$sentry$consent$tr._(_root);
}

// Path: settings
class _Translations$settings$tr extends Translations$settings$en {
	_Translations$settings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$settings$prefCategories$tr prefCategories = _Translations$settings$prefCategories$tr._(_root);
	@override late final _Translations$settings$prefLabels$tr prefLabels = _Translations$settings$prefLabels$tr._(_root);
	@override late final _Translations$settings$prefDescriptions$tr prefDescriptions = _Translations$settings$prefDescriptions$tr._(_root);
	@override late final _Translations$settings$themeModes$tr themeModes = _Translations$settings$themeModes$tr._(_root);
	@override late final _Translations$settings$layoutSizes$tr layoutSizes = _Translations$settings$layoutSizes$tr._(_root);
	@override late final _Translations$settings$accentColorPicker$tr accentColorPicker = _Translations$settings$accentColorPicker$tr._(_root);
	@override String get systemLanguage => 'Sistem dili';
	@override List<String> get axisDirections => [
		'Üst',
		'Sağ',
		'Aşağı',
		'Sol',
	];
	@override late final _Translations$settings$reset$tr reset = _Translations$settings$reset$tr._(_root);
	@override String get resyncEverything => 'Her şeyi yeniden senkronize et';
	@override String get openDataDir => 'tarus Not klasörünü aç';
	@override late final _Translations$settings$customDataDir$tr customDataDir = _Translations$settings$customDataDir$tr._(_root);
	@override String get autosaveDisabled => 'Asla';
	@override String get shapeRecognitionDisabled => 'Asla';
}

// Path: logs
class _Translations$logs$tr extends Translations$logs$en {
	_Translations$logs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get useTheApp => 'Uygulamayı kullandıkça kayıtlar burada görünür.';
	@override String get logs => 'Kayıtlar';
	@override String get viewLogs => 'Kayıtları görüntüle';
	@override String get debuggingInfo => 'Hata ayıklama için uygulama kayıtları';
	@override String get noLogs => 'Henüz kayıt yok';
	@override String get duraklat => 'Duraklat';
	@override String get surdur => 'Sürdür';
}

// Path: login
class _Translations$login$tr extends Translations$login$en {
	_Translations$login$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$login$form$tr form = _Translations$login$form$tr._(_root);
	@override TextSpan signup({required InlineSpanBuilder linkToSignup}) => TextSpan(children: [
		const TextSpan(text: 'Henüz hesabınız yok mu? '),
		linkToSignup('Hesap oluşturmak için tıklayın'),
		const TextSpan(text: '!'),
	]);
	@override TextSpan notYou({required InlineSpanBuilder undoLogin}) => TextSpan(children: [
		const TextSpan(text: 'Siz değil misiniz? '),
		undoLogin('Başka bir hesap seçin'),
		const TextSpan(text: '.'),
	]);
	@override late final _Translations$login$status$tr status = _Translations$login$status$tr._(_root);
	@override late final _Translations$login$ncLoginStep$tr ncLoginStep = _Translations$login$ncLoginStep$tr._(_root);
}

// Path: profile
class _Translations$profile$tr extends Translations$profile$en {
	_Translations$profile$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hesap';
	@override String get logout => 'Oturumu kapat';
	@override String quotaUsage({required Object total, required Object used, required Object percent}) => 'Toplam ${total} alanın ${used} kadarını (${percent}%) kullandınız';
	@override String get connectedTo => 'Bağlanılan sunucu';
	@override late final _Translations$profile$quickLinks$tr quickLinks = _Translations$profile$quickLinks$tr._(_root);
	@override String get faqTitle => 'Sıkça sorulan sorular';
	@override List<dynamic> get faq => [
		_Translations$profile$faq$0$tr._(_root),
		_Translations$profile$faq$1$tr._(_root),
		_Translations$profile$faq$2$tr._(_root),
	];
	@override String quotaUsageUncapped({required Object used}) => '${used} kullanıyorsunuz';
}

// Path: appInfo
class _Translations$appInfo$tr extends Translations$appInfo$en {
	_Translations$appInfo$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String licenseNotice({required Object buildYear}) => 'Saber  Copyright © 2022-${buildYear}  Adil Hanney\nBu program hiçbir şeyi garanti etmez ve güvence vermez.\nBu program özgür (free) bir yazılımdır ve belli koşullar sağlandığında yeniden dağıtıma müsaittir.';
	@override String get debug => 'DEBUG';
	@override String get licenseButton => 'Lisans bilgisinin detaylarını görmek için buraya tıkla';
	@override String get privacyPolicyButton => 'Gizlilik Politikasını görmek için buraya tıkla';
}

// Path: update
class _Translations$update$tr extends Translations$update$en {
	_Translations$update$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Güncelleme var';
	@override String get updateAvailableDescription => 'Uygulamanın şu değişiklikleri içeren yeni bir sürümü mevcut:';
	@override String get update => 'Güncelle';
	@override String get downloadNotAvailableYet => 'Bu indirme platformunuz için henüz hazır değil. Lütfen daha sonra tekrar deneyiniz.';
}

// Path: editor
class _Translations$editor$tr extends Translations$editor$en {
	_Translations$editor$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$editor$toolbar$tr toolbar = _Translations$editor$toolbar$tr._(_root);
	@override late final _Translations$editor$pens$tr pens = _Translations$editor$pens$tr._(_root);
	@override late final _Translations$editor$penOptions$tr penOptions = _Translations$editor$penOptions$tr._(_root);
	@override late final _Translations$editor$colors$tr colors = _Translations$editor$colors$tr._(_root);
	@override late final _Translations$editor$imageOptions$tr imageOptions = _Translations$editor$imageOptions$tr._(_root);
	@override late final _Translations$editor$selectionBar$tr selectionBar = _Translations$editor$selectionBar$tr._(_root);
	@override late final _Translations$editor$menu$tr menu = _Translations$editor$menu$tr._(_root);
	@override late final _Translations$editor$readOnlyBanner$tr readOnlyBanner = _Translations$editor$readOnlyBanner$tr._(_root);
	@override late final _Translations$editor$versionTooNew$tr versionTooNew = _Translations$editor$versionTooNew$tr._(_root);
	@override late final _Translations$editor$quill$tr quill = _Translations$editor$quill$tr._(_root);
	@override late final _Translations$editor$hud$tr hud = _Translations$editor$hud$tr._(_root);
	@override String get pages => 'Sayfalar';
	@override String get untitled => 'İsimsiz';
	@override String get needsToSaveBeforeExiting => 'Değişiklikler kaydediliyor… kayıt tamamlandığında editörden güvenli biçimde çıkabilirsiniz.';
}

// Path: tarus
class _Translations$tarus$tr extends Translations$tarus$en {
	_Translations$tarus$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get vazgec => 'Vazgeç';
	@override String get webSitesi => 'tarus web sitesi';
	@override String get hataBildirSorusu => 'Bu ekranda bir sorun mu var? Ekran adı bildirime otomatik eklenir.';
	@override late final _Translations$tarus$kategori$tr kategori = _Translations$tarus$kategori$tr._(_root);
	@override late final _Translations$tarus$pusula$tr pusula = _Translations$tarus$pusula$tr._(_root);
	@override late final _Translations$tarus$hesapSil$tr hesapSil = _Translations$tarus$hesapSil$tr._(_root);
	@override String get notMenusu => 'Not menüsü';
	@override String get olustur => 'Oluştur';
	@override String get ekle => 'Ekle';
	@override String get sonNotlar => 'Son notlar';
	@override String get ara => 'Ara';
	@override String get aramaYerTutucu => 'Not ve klasör ara';
	@override String get aramaSonucYok => 'Sonuç bulunamadı';
	@override String get klasorler => 'Klasörler';
	@override String get notlar => 'Notlar';
	@override String get klasorIslemleri => 'Klasör işlemleri';
	@override String get klasorAgaci => 'Klasör ağacı';
	@override String seciliSayisi({required Object n}) => '${n} seçili';
	@override String get hakkinda => 'Hakkında';
	@override String get hakkindaAciklama => 'Sürüm, sürüm notları ve lisans';
	@override String get hataBildir => 'Hata bildir';
	@override String get hataBildirAciklama => 'Sorunu ekran adıyla birlikte tarus\'a gönderin';
	@override late final _Translations$tarus$hataBildirimi$tr hataBildirimi = _Translations$tarus$hataBildirimi$tr._(_root);
	@override String get surumNotlari => 'Sürüm notları';
	@override String get uygulama => 'Uygulama';
	@override String get surum => 'Sürüm';
	@override String get ilkYayin => 'İlk yayın';
	@override String get gelistirici => 'Geliştirici';
	@override String lisansNotu({required Object yil}) => 'tarus Not, açık kaynak Saber uygulaması (© 2022-${yil} Adil Hanney ve katkıda bulunanlar) üzerine geliştirilmiştir. tarus Not da Saber gibi GNU Genel Kamu Lisansı sürüm 3 (GPL-3.0) ile lisanslıdır; tarus değişiklikleri © 2026-${yil} tarus. Kaynak kodu aşağıdaki bağlantıdadır.';
	@override String get lisans => 'Lisans';
	@override String get kaynakKodu => 'tarus Not kaynak kodu';
	@override String get saberProjesi => 'Saber (temel alınan proje)';
	@override String get urunTanimi => 'El yazısı not ve eskiz defteri. Kalemle yazın, çizin, sayfaları klasörlerde düzenleyin; notlarınız Pusula hesabınızla cihazlar ve web arasında eşitlensin.';
	@override late final _Translations$tarus$yetenek$tr yetenek = _Translations$tarus$yetenek$tr._(_root);
	@override late final _Translations$tarus$bos$tr bos = _Translations$tarus$bos$tr._(_root);
	@override late final _Translations$tarus$hesap$tr hesap = _Translations$tarus$hesap$tr._(_root);
	@override late final _Translations$tarus$ayar$tr ayar = _Translations$tarus$ayar$tr._(_root);
	@override late final _Translations$tarus$temalar$tr temalar = _Translations$tarus$temalar$tr._(_root);
	@override late final _Translations$tarus$giris$tr giris = _Translations$tarus$giris$tr._(_root);
	@override late final _Translations$tarus$cikis$tr cikis = _Translations$tarus$cikis$tr._(_root);
	@override late final _Translations$tarus$esitleme$tr esitleme = _Translations$tarus$esitleme$tr._(_root);
	@override late final _Translations$tarus$proje$tr proje = _Translations$tarus$proje$tr._(_root);
}

// Path: home.tabs
class _Translations$home$tabs$tr extends Translations$home$tabs$en {
	_Translations$home$tabs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get home => 'Hızlı Bakış';
	@override String get browse => 'Notlar';
	@override String get whiteboard => 'Beyaz tahta';
	@override String get settings => 'Ayarlar';
}

// Path: home.titles
class _Translations$home$titles$tr extends Translations$home$titles$en {
	_Translations$home$titles$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get home => 'Hızlı Bakış';
	@override String get browse => 'Notlar';
	@override String get whiteboard => 'Beyaz tahta';
	@override String get settings => 'Ayarlar';
}

// Path: home.tooltips
class _Translations$home$tooltips$tr extends Translations$home$tooltips$en {
	_Translations$home$tooltips$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get newNote => 'Yeni not';
	@override String get showUpdateDialog => 'Güncelleme diyalogunu göster';
	@override String get exportNote => 'Notu dışa aktar';
}

// Path: home.create
class _Translations$home$create$tr extends Translations$home$create$en {
	_Translations$home$create$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get newNote => 'Yeni not';
	@override String get importNote => 'Notu içeri aktar';
}

// Path: home.newFolder
class _Translations$home$newFolder$tr extends Translations$home$newFolder$en {
	_Translations$home$newFolder$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Yeni klasör';
	@override String get folderName => 'Klasör adı';
	@override String get create => 'Oluştur';
	@override String get folderNameEmpty => 'Klasör adı boş bırakılamaz';
	@override String get folderNameContainsSlash => 'Klasör adı eğik çizgi işareti içeremez';
	@override String get folderNameExists => 'Bu isimde bir klasör zaten var';
}

// Path: home.renameNote
class _Translations$home$renameNote$tr extends Translations$home$renameNote$en {
	_Translations$home$renameNote$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get renameNote => 'Notu yeniden adlandır';
	@override String get noteName => 'Not adı';
	@override String get rename => 'Yeniden adlandır';
	@override String get noteNameEmpty => 'Not adı boş bırakılamaz';
	@override String get noteNameExists => 'Bu isimde bir not zaten var';
	@override String get noteNameForbiddenCharacters => 'Not adı yasak karakterler içeriyor';
	@override String get noteNameReserved => 'Not adı saklıdır';
}

// Path: home.moveNote
class _Translations$home$moveNote$tr extends Translations$home$moveNote$en {
	_Translations$home$moveNote$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get moveNote => 'Notu taşı';
	@override String moveNotes({required Object n}) => '${n} tane notu taşı';
	@override String moveName({required Object f}) => '${f} dosyasını taşı';
	@override String get move => 'Taşı';
	@override String renamedTo({required Object newName}) => 'Not ${newName} olarak yeniden adlandırılacak';
	@override String get multipleRenamedTo => 'Bu notlar yeniden adlandırılacak:';
	@override String numberRenamedTo({required Object n}) => '${n} tane not çakışma olmaması için yeniden adlandırılacak';
}

// Path: home.deleteNoteDialog
class _Translations$home$deleteNoteDialog$tr extends Translations$home$deleteNoteDialog$en {
	_Translations$home$deleteNoteDialog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get titleOne => 'Notu sil';
	@override String get titleMany => 'Seçilenleri sil';
	@override String messageOne({required Object f}) => '“${f}” kalıcı olarak silinecek.';
	@override String messageMany({required Object n}) => '${n} not kalıcı olarak silinecek.';
	@override String get delete => 'Sil';
}

// Path: home.renameFolder
class _Translations$home$renameFolder$tr extends Translations$home$renameFolder$en {
	_Translations$home$renameFolder$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get renameFolder => 'Klasörü adlandır';
	@override String get folderName => 'Klasör ismi';
	@override String get rename => 'Yeniden adlandır';
	@override String get folderNameEmpty => 'Klasör ismi boş bırakılamaz';
	@override String get folderNameContainsSlash => 'Klasör isminde slash kullanılamaz';
	@override String get folderNameExists => 'Bu isme sahip bir klasör zaten var';
}

// Path: home.deleteFolder
class _Translations$home$deleteFolder$tr extends Translations$home$deleteFolder$en {
	_Translations$home$deleteFolder$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get deleteFolder => 'Klasörü sil';
	@override String message({required Object f}) => '“${f}” ve içindekiler silinecek.';
	@override String messageEmpty({required Object f}) => '“${f}” silinecek.';
	@override String get delete => 'Sil';
	@override String get alsoDeleteContents => 'Bu klasördeki tüm notları da sil';
}

// Path: home.sort
class _Translations$home$sort$tr extends Translations$home$sort$en {
	_Translations$home$sort$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get sortBy => 'Sırala';
	@override String get nameAToZ => 'Adı (A-Z)';
	@override String get nameZToA => 'Adı (Z-A)';
	@override String get lastModifiedNewToOld => 'Düzenlenme (en yeni önce)';
	@override String get lastModifiedOldToNew => 'Düzenlenme (en eski önce)';
}

// Path: home.layout
class _Translations$home$layout$tr extends Translations$home$layout$en {
	_Translations$home$layout$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get layout => 'Düzen';
	@override String get masonryGrid => 'Serbest ızgara';
	@override String get simpleGrid => 'Basit ızgara';
}

// Path: sentry.consent
class _Translations$sentry$consent$tr extends Translations$sentry$consent$en {
	_Translations$sentry$consent$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$sentry$consent$description$tr description = _Translations$sentry$consent$description$tr._(_root);
	@override late final _Translations$sentry$consent$answers$tr answers = _Translations$sentry$consent$answers$tr._(_root);
	@override String get title => 'tarus Not\'u geliştirmeye yardım etmek ister misiniz?';
}

// Path: settings.prefCategories
class _Translations$settings$prefCategories$tr extends Translations$settings$prefCategories$en {
	_Translations$settings$prefCategories$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get general => 'Genel';
	@override String get writing => 'Yazım';
	@override String get editor => 'Editör';
	@override String get performance => 'Performans';
	@override String get advanced => 'Gelişmiş';
}

// Path: settings.prefLabels
class _Translations$settings$prefLabels$tr extends Translations$settings$prefLabels$en {
	_Translations$settings$prefLabels$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get locale => 'Uygulama dili';
	@override String get appTheme => 'Uygulama teması';
	@override String get platform => 'Tema tipi';
	@override String get layoutSize => 'Yerleşim tipi';
	@override String get customAccentColor => 'Farklı ana renk';
	@override String get hyperlegibleFont => 'Okunaklı yazı tipi';
	@override String get shouldCheckForUpdates => 'tarus Not güncellemelerini otomatik denetle';
	@override String get shouldAlwaysAlertForUpdates => 'Hızlı güncellemeler';
	@override String get allowInsecureConnections => 'Güvensiz bağlantılara izin ver';
	@override String get editorToolbarAlignment => 'Editör araç çubuğunun yerleşimi';
	@override String get editorToolbarShowInFullscreen => 'Editör araç kutusunu tam ekranda göster';
	@override String get editorAutoInvert => 'Karanlık temada notların rengini tersine çevir';
	@override String get preferGreyscale => 'Gri tonlamayı tercih et';
	@override String get maxImageSize => 'Maksimum görsel boyutu';
	@override String get autoClearWhiteboardOnExit => 'Uygulamadan çıkıldığında beyaz tahtayı temizle';
	@override String get disableEraserAfterUse => 'Silgiden kaleme geçiş';
	@override String get hideFingerDrawingToggle => 'Parmakla çizme kilidini sakla';
	@override String get editorPromptRename => 'Notları yeniden adlandırmak için uyar';
	@override String get recentColorsDontSavePresets => 'Ön tanımlı renkleri son kullanılanlara kaydetme';
	@override String get recentColorsLength => 'Kaç tane son kullanılan renk saklanacak';
	@override String get printPageIndicators => 'Sayfa belirteçlerini yazdır';
	@override String get shapeRecognitionDelay => 'Şekil tanıma gecikmesi';
	@override String get autoStraightenLines => 'Çizgileri otomatik düzleştir';
	@override String get customDataDir => 'Özel tarus Not klasörü';
	@override String get autoDisableFingerDrawingWhenStylusDetected => 'Parmak çizimini otomatik olarak devre dışı bırak';
	@override String get sentry => 'Hata raporlama';
	@override String get autosave => 'Otomatik kaydetme';
}

// Path: settings.prefDescriptions
class _Translations$settings$prefDescriptions$tr extends Translations$settings$prefDescriptions$en {
	_Translations$settings$prefDescriptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get hyperlegibleFont => 'Atkinson Hyperlegible; az gören kullanıcılar için okumayı kolaylaştırır';
	@override String get allowInsecureConnections => '(Önerilmez) tarus Not\'un kendinden imzalı/güvensiz sertifika kullanan sunuculara bağlanmasına izin verir';
	@override String get preferGreyscale => 'E-mürekkep ekranlar için';
	@override String get autoClearWhiteboardOnExit => 'Diğer cihazlarınıza senkronize edilmeye devam edecek';
	@override String get disableEraserAfterUse => 'Silgiyi kullandıktan sonra otomatik olarak kaleme geçer';
	@override String get maxImageSize => 'Bundan daha büyük görseller sıkıştırılacak';
	@override late final _Translations$settings$prefDescriptions$hideFingerDrawing$tr hideFingerDrawing = _Translations$settings$prefDescriptions$hideFingerDrawing$tr._(_root);
	@override String get editorPromptRename => 'Notlarınızı daha sonra da yeniden adlandırabilirsiniz';
	@override String get printPageIndicators => 'Çıktılarda sayfa belirteçlerini göster';
	@override String get shapeRecognitionDelay => 'Çizilen şekilleri tanımlama sıklığını belirler';
	@override String get autoStraightenLines => 'Şekil aracını kullanmadığınızda da çizgileri düzleştirir';
	@override String get shouldAlwaysAlertForUpdates => 'Güncelleme mevcut olduğu gibi bana haber ver';
	@override late final _Translations$settings$prefDescriptions$sentry$tr sentry = _Translations$settings$prefDescriptions$sentry$tr._(_root);
	@override String get autoDisableFingerDrawingWhenStylusDetected => 'Bir kalem algılandığında parmakla çizimi kapatın';
	@override String get autosave => 'Kısa bir gecikmeden sonra otomatik kaydetme veya asla';
}

// Path: settings.themeModes
class _Translations$settings$themeModes$tr extends Translations$settings$themeModes$en {
	_Translations$settings$themeModes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get system => 'Sistem teması';
	@override String get light => 'Aydınlık';
	@override String get dark => 'Karanlık';
}

// Path: settings.layoutSizes
class _Translations$settings$layoutSizes$tr extends Translations$settings$layoutSizes$en {
	_Translations$settings$layoutSizes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Otomatik';
	@override String get phone => 'Telefon';
	@override String get tablet => 'Tablet';
}

// Path: settings.accentColorPicker
class _Translations$settings$accentColorPicker$tr extends Translations$settings$accentColorPicker$en {
	_Translations$settings$accentColorPicker$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get pickAColor => 'Bir renk seçin';
}

// Path: settings.reset
class _Translations$settings$reset$tr extends Translations$settings$reset$en {
	_Translations$settings$reset$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayarı sıfırlamak istiyor musunuz?';
	@override String get button => 'Sıfırla';
}

// Path: settings.customDataDir
class _Translations$settings$customDataDir$tr extends Translations$settings$customDataDir$en {
	_Translations$settings$customDataDir$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Vazgeç';
	@override String get select => 'Seç';
	@override String get mustBeEmpty => 'Seçilen klasör boş olmalı';
	@override String get mustBeDoneSyncing => 'Klasörü değiştirmeden önce senkronizasyonun tamamlandığından emin olun';
	@override String get unsupported => 'Bu özellik şu anda yalnızca geliştiriciler içindir. Bunu kullanmak muhtemelen veri kaybına neden olacaktır.';
}

// Path: login.form
class _Translations$login$form$tr extends Translations$login$form$en {
	_Translations$login$form$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override TextSpan agreeToPrivacyPolicy({required InlineSpanBuilder linkToPrivacyPolicy}) => TextSpan(children: [
		const TextSpan(text: 'Giriş yaparak '),
		linkToPrivacyPolicy('Gizlilik Politikasını'),
		const TextSpan(text: ' kabul edersiniz.'),
	]);
}

// Path: login.status
class _Translations$login$status$tr extends Translations$login$status$en {
	_Translations$login$status$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get loggedOut => 'Eşitleme kapalı';
	@override String get tapToLogin => 'Pusula hesabınızla giriş yapmak için dokunun';
	@override String hi({required Object u}) => 'Merhaba, ${u}!';
	@override String get loggedIn => 'not.tarus.tr ile eşitleniyor';
}

// Path: login.ncLoginStep
class _Translations$login$ncLoginStep$tr extends Translations$login$ncLoginStep$en {
	_Translations$login$ncLoginStep$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get whereToStoreData => 'Verilerinizi nerede saklamak istediğinizi seçin:';
	@override String get saberNcServer => 'tarus Not sunucusu';
	@override String get otherNcServer => 'Kendi sunucunuz';
	@override String get serverUrl => 'Sunucu URL\'i';
	@override String get loginWithSaber => 'tarus Not ile giriş yap';
	@override String get loginWithNextcloud => 'Sunucuya bağlan';
	@override late final _Translations$login$ncLoginStep$loginFlow$tr loginFlow = _Translations$login$ncLoginStep$loginFlow$tr._(_root);
}

// Path: profile.quickLinks
class _Translations$profile$quickLinks$tr extends Translations$profile$quickLinks$en {
	_Translations$profile$quickLinks$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get serverHomepage => 'Sunucu anasayfası';
	@override String get deleteAccount => 'Hesabı sil';
}

// Path: profile.faq.0
class _Translations$profile$faq$0$tr extends Translations$profile$faq$0$en {
	_Translations$profile$faq$0$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get q => 'Çıkış yaparsam notlarımı kaybedecek miyim?';
	@override String get a => 'Hayır. Notlarınız hem cihazınızda hem de sunucuda tutuluyor olacak. Siz tekrardan giriş yapana dek notlarınız senkronize edilmeyecek. Veri kaybı yaşamamak için çıkış yapmadan önce senkronizasyonun tamamlandığından emin olun (ana sayfada senkronizasyon ilerlemesini görebilirsiniz).';
}

// Path: profile.faq.1
class _Translations$profile$faq$1$tr extends Translations$profile$faq$1$en {
	_Translations$profile$faq$1$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get q => 'Hesap şifremi nasıl değiştirebilirim?';
	@override String get a => 'Sunucu websitesine gidin ve hesabınıza giriş yapın. Arayüzde Ayarlar > Güvenlik > Şifre değiştir yolunu takip edin. Şifrenizi değiştirdikten sonra tarus Not\'tan çıkış yapıp tekrardan giriş yapmanız gerekecek.';
}

// Path: profile.faq.2
class _Translations$profile$faq$2$tr extends Translations$profile$faq$2$en {
	_Translations$profile$faq$2$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get q => 'Hesabımı nasıl silebilirim?';
	@override String get a => 'Üstte yer alan "${_root.profile.quickLinks.deleteAccount}" butonuna tıklayın, gerekirse giriş yapın.\ntarus Not\'un ayrı bir hesabı yoktur; kimliğiniz Pusula hesabınızdır. Açılan pencerede Pusula e-postanızı ve şifrenizi yazın; nelerin silineceği gösterilir ve onayınızla Pusula hesabınız, Not sunucusundaki notlarınız ve bu cihazdaki notlar kalıcı olarak silinir. Giremiyorsanız pencerede silme talebi sayfası ve e-posta yolu da bulunur.\nEğer üçüncü parti bir sunucu kullanıyorsanız hesabınızı silme seçeneği sunulmuyor olabilir: daha fazla bilgi için ilgili sunucunun gizlilik politikasını inceleyin.';
}

// Path: editor.toolbar
class _Translations$editor$toolbar$tr extends Translations$editor$toolbar$en {
	_Translations$editor$toolbar$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get toggleColors => 'Renklere geç (Ctrl C)';
	@override String get select => 'Seç';
	@override String get toggleEraser => 'Silgiyi aktifleştir (Ctrl E)';
	@override String get photo => 'Fotoğraf';
	@override String get text => 'Metin';
	@override String get toggleFingerDrawing => 'Parmakla çizimi aktifleştir (Ctrl F)';
	@override String get undo => 'Geri al';
	@override String get redo => 'Yeniden yap';
	@override String get export => 'Dışa aktar (Ctrl Shift S)';
	@override String get exportAs => 'Farklı formatta dışa aktar:';
	@override String get fullscreen => 'Tam ekrana geç (F11)';
}

// Path: editor.pens
class _Translations$editor$pens$tr extends Translations$editor$pens$en {
	_Translations$editor$pens$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get fountainPen => 'Dolma kalem';
	@override String get ballpointPen => 'Tükenmez kalem';
	@override String get highlighter => 'İşaretleme kalemi';
	@override String get pencil => 'Kalem';
	@override String get shapePen => 'Şekil kalemi';
	@override String get laserPointer => 'Lazer işaretçi';
}

// Path: editor.penOptions
class _Translations$editor$penOptions$tr extends Translations$editor$penOptions$en {
	_Translations$editor$penOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get size => 'Boyut';
}

// Path: editor.colors
class _Translations$editor$colors$tr extends Translations$editor$colors$en {
	_Translations$editor$colors$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get colorPicker => 'Renk seçici';
	@override String customBrightnessHue({required Object b, required Object h}) => 'Seçili ${b} ${h}';
	@override String customHue({required Object h}) => 'Seçili ${h}';
	@override String get dark => 'karanlık';
	@override String get light => 'aydınlık';
	@override String get black => 'Siyah';
	@override String get darkGrey => 'Koyu gri';
	@override String get grey => 'Gri';
	@override String get lightGrey => 'Açık gri';
	@override String get white => 'Beyaz';
	@override String get red => 'Kırmızı';
	@override String get green => 'Yeşil';
	@override String get cyan => 'Turkuaz';
	@override String get blue => 'Mavi';
	@override String get yellow => 'Sarı';
	@override String get purple => 'Mor';
	@override String get pink => 'Pembe';
	@override String get orange => 'Turuncu';
	@override String get pastelRed => 'Pastel kırmızı';
	@override String get pastelOrange => 'Pastel turuncu';
	@override String get pastelYellow => 'Pastel sarı';
	@override String get pastelGreen => 'Pastel yeşil';
	@override String get pastelCyan => 'Pastel camgöbeği';
	@override String get pastelBlue => 'Pastel mavi';
	@override String get pastelPurple => 'Pastel mor';
	@override String get pastelPink => 'Pastel pembe';
}

// Path: editor.imageOptions
class _Translations$editor$imageOptions$tr extends Translations$editor$imageOptions$en {
	_Translations$editor$imageOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Görüntü ayarları';
	@override String get invertible => '(Rengi) Tersine çevrilebilir';
	@override String get download => 'İndir';
	@override String get setAsBackground => 'Arkaplan olarak ayarla';
	@override String get removeAsBackground => 'Arkaplanı kaldır';
	@override String get delete => 'Sil';
}

// Path: editor.selectionBar
class _Translations$editor$selectionBar$tr extends Translations$editor$selectionBar$en {
	_Translations$editor$selectionBar$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get delete => 'Sil';
	@override String get duplicate => 'Çoğalt';
}

// Path: editor.menu
class _Translations$editor$menu$tr extends Translations$editor$menu$en {
	_Translations$editor$menu$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String clearPage({required Object page, required Object totalPages}) => '${page}/${totalPages} numaralı sayfayı temizle';
	@override String get clearAllPages => 'Tüm sayfaları temizle';
	@override String get insertPage => 'Aşağıya sayfa ekle';
	@override String get duplicatePage => 'Sayfayı çoğalt';
	@override String get deletePage => 'Sayfayı sil';
	@override String get lineHeight => 'Satır aralığı';
	@override String get lineHeightDescription => 'Klavye girişi olan notların metin boyutunu da kontrol eder';
	@override String get backgroundImageFit => 'Arkaplan görüntüsünü sığdır';
	@override String get backgroundPattern => 'Arkaplan deseni';
	@override String get import => 'İçe aktar';
	@override String get watchServer => 'Sunucudaki değişiklikleri izle';
	@override String get watchServerReadOnly => 'Sunucu izlenirken düzenleme yapılamaz';
	@override late final _Translations$editor$menu$boxFits$tr boxFits = _Translations$editor$menu$boxFits$tr._(_root);
	@override late final _Translations$editor$menu$bgPatterns$tr bgPatterns = _Translations$editor$menu$bgPatterns$tr._(_root);
	@override String get lineThickness => 'Çizgi kalınlığı';
	@override String get lineThicknessDescription => 'Arka plan çizgisi kalınlığı';
}

// Path: editor.readOnlyBanner
class _Translations$editor$readOnlyBanner$tr extends Translations$editor$readOnlyBanner$en {
	_Translations$editor$readOnlyBanner$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yalnızca okunabilir mod';
	@override String get watchingServer => 'Şu anda sunucudaki güncellemeleri izliyorsunuz. Bu modda düzenleme devre dışı bırakılır.';
	@override String get corrupted => 'Not yüklenemedi. Bozulmuş veya hâlâ indiriliyor olabilir.';
}

// Path: editor.versionTooNew
class _Translations$editor$versionTooNew$tr extends Translations$editor$versionTooNew$en {
	_Translations$editor$versionTooNew$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bu not tarus Not\'un daha yeni bir sürümünde düzenlenmiş';
	@override String get subtitle => 'Bu notu düzenlemek veri kaybına sebep olabilir. Bunu görmezden gelerek düzenlemek ister misiniz?';
	@override String get allowEditing => 'Düzenlemeye izin ver';
}

// Path: editor.quill
class _Translations$editor$quill$tr extends Translations$editor$quill$en {
	_Translations$editor$quill$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get typeSomething => 'Buraya bir şey yaz…';
}

// Path: editor.hud
class _Translations$editor$hud$tr extends Translations$editor$hud$en {
	_Translations$editor$hud$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get unlockZoom => 'Yakınlaştırma kilidini aç';
	@override String get lockZoom => 'Yakınlaştırmayı kilitle';
	@override String get unlockSingleFingerPan => 'Tek parmakla kaydırma kilidini aç';
	@override String get lockSingleFingerPan => 'Tek parmakla kaydırmayı kilitle';
	@override String get unlockAxisAlignedPan => 'Yatay ve dikey hareket kilidini aç';
	@override String get lockAxisAlignedPan => 'Yatay ve dikey hareketi kilitle';
}

// Path: tarus.kategori
class _Translations$tarus$kategori$tr extends Translations$tarus$kategori$en {
	_Translations$tarus$kategori$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get tumu => 'Tümü';
	@override String get ozel => 'Özel';
	@override String get sirket => 'Şirket İçi';
	@override String get proje => 'Proje';
	@override String get belirle => 'Kategori ve proje';
	@override String bagliProje({required Object proje}) => 'Bağlı proje: ${proje}. Devam ederek değiştirebilirsiniz.';
	@override String get projeyeBagla => 'Devam ederek notu bir Pusula projesine bağlayın.';
	@override String get projeSec => 'Proje seç';
	@override String get kaydet => 'Kaydet';
	@override String get kaydediliyor => 'Kaydediliyor…';
	@override String notYok({required Object kategori}) => '${kategori} kategorisinde not yok';
	@override String get notYokAciklama => 'Başka bir kategori seçin ya da bir notu seçip kategorisini belirleyin.';
}

// Path: tarus.pusula
class _Translations$tarus$pusula$tr extends Translations$tarus$pusula$en {
	_Translations$tarus$pusula$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get hatali => 'E-posta ya da şifre hatalı.';
	@override String yanitYok({required Object kod}) => 'Pusula yanıt vermedi (${kod}).';
	@override String get anahtarYok => 'Pusula oturum anahtarı döndürmedi. Birazdan yeniden deneyin.';
	@override String get zamanAsimi => 'Pusula zamanında yanıt vermedi. Bağlantınızı denetleyip yeniden deneyin.';
	@override String get ulasilamadi => 'Pusula\'ya ulaşılamadı. İnternet bağlantınızı denetleyin.';
	@override String hesapBilgisiYok({required Object kod}) => 'Hesap bilgisi alınamadı (${kod}).';
	@override String hesapSilinemedi({required Object kod}) => 'Hesap silinemedi (${kod}).';
	@override String belirtecAlinamadi({required Object kod}) => 'Eşitleme erişimi alınamadı (${kod}).';
	@override String notSunucusuReddetti({required Object kod}) => 'Not sunucusu eşitlemeyi kabul etmedi (${kod}). Birazdan yeniden deneyin.';
	@override String baglanilamadi({required Object hata}) => 'Bağlanılamadı: ${hata}';
}

// Path: tarus.hesapSil
class _Translations$tarus$hesapSil$tr extends Translations$tarus$hesapSil$en {
	_Translations$tarus$hesapSil$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get girisAciklama => 'tarus Not\'un ayrı bir hesabı yoktur; kimliğiniz Pusula hesabınızdır. Hesabı silmek için Pusula e-postanızı ve şifrenizi yazın. Silmeden önce nelerin silineceğini göreceksiniz.';
	@override String get alanlariDoldurun => 'E-posta ve şifrenizi yazın.';
	@override String get parola => 'Şifre';
	@override String get giremiyorMusunuz => 'Giremiyor musunuz?';
	@override String giremiyorsaniz({required Object eposta}) => 'Şifreniz yoksa ya da giremiyorsanız silme talebini web sayfasından ya da ${eposta} adresine yazarak iletebilirsiniz. Talepler en geç 30 gün içinde sonuçlanır.';
	@override String get webTalebi => 'Silme talebi (web)';
	@override String get epostaTalebi => 'E-postayla iste';
	@override String get giriliyor => 'Giriliyor…';
	@override String get ikiAdim => 'İki adımlı doğrulama';
	@override String get ikiAdimAciklama => 'Hesabınızda iki adımlı doğrulama açık. Authenticator uygulamanızdaki kodu ya da bir kurtarma kodunu yazın.';
	@override String get kod => 'Doğrulama kodu';
	@override String get koduYazin => 'Doğrulama kodunu yazın.';
	@override String get dogrulaniyor => 'Doğrulanıyor…';
	@override String get kaliciBaslik => 'Hesabı kalıcı olarak sil';
	@override String uyari({required Object hesap}) => '${hesap} hesabı kalıcı olarak silinir; bu hesapla bir daha giriş yapamazsınız.';
	@override String get geriAlinamaz => 'Bu işlem geri alınamaz.';
	@override String get silinecekler => 'Silinecekler';
	@override String get notlar => 'Not sunucusundaki (not.tarus.tr) tüm notlarınız ve bu cihazdaki notlar';
	@override String get kalanlar => 'Şirkette kalanlar';
	@override String get silinmisKullanici => 'Bu kayıtlarda adınız yerine «Silinmiş kullanıcı» görünür.';
	@override String get dugme => 'Hesabımı kalıcı olarak sil';
	@override String get siliniyor => 'Siliniyor…';
	@override String get soru => 'Hesabınız kalıcı olarak silinsin mi?';
	@override String get sil => 'Sil';
	@override String get silindi => 'Hesabınız silindi';
	@override String get silindiAciklama => 'Pusula hesabınız silindi ve bu cihazdaki notlar kaldırıldı. Bu hesapla bir daha giriş yapılamaz.';
	@override String notlarSilinemedi({required Object eposta}) => 'Not sunucusundaki notlarınız silinemedi. Silinmesi için ${eposta} adresine yazın.';
	@override String get tamam => 'Tamam';
}

// Path: tarus.hataBildirimi
class _Translations$tarus$hataBildirimi$tr extends Translations$tarus$hataBildirimi$en {
	_Translations$tarus$hataBildirimi$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get turHata => 'Hata';
	@override String get turFikir => 'Fikir';
	@override String get turDiger => 'Diğer';
	@override String get baslik => 'Başlık';
	@override String get baslikHata => 'Kısaca ne oldu?';
	@override String get baslikFikir => 'Önerinizin başlığı';
	@override String get baslikGenel => 'Kısa başlık';
	@override String get aciklamaHata => 'Açıklama: hangi ekranda, ne yaparken?';
	@override String get aciklama => 'Açıklama';
	@override String get ornekHata => 'Adım adım anlatın';
	@override String get ornekFikir => 'Fikrinizi anlatın';
	@override String get ornekGenel => 'Ne olduğunu anlatın';
	@override String get goruntu => 'Ekran görüntüsü (isteğe bağlı)';
	@override String get goruntuEkle => 'Görüntü ekle';
	@override String get goruntuKaldir => 'Ekran görüntüsünü kaldır';
	@override String get goruntuEklenemedi => 'Görüntü eklenemedi.';
	@override String get goruntuBuyuk => 'Ekran görüntüsü çok büyük (en çok 2 MB).';
	@override String kayda({required Object bilgi}) => 'Kayda eklenir: ${bilgi}';
	@override String ekran({required Object ad}) => 'Ekran: ${ad}';
	@override String get ekranDuzenleyici => 'Not düzenleyici';
	@override String get ekranGiris => 'Giriş';
	@override String get gonder => 'Gönder';
	@override String get hataGonderildi => 'Hata bildirimi gönderildi.';
	@override String get fikirGonderildi => 'Öneriniz gönderildi.';
	@override String get gonderildi => 'Bildiriminiz gönderildi.';
	@override String get onceBaglan => 'Hata bildirmek için önce Pusula eşitleme belirteciyle bağlanın.';
	@override String get ulasilamadi => 'Sunucuya ulaşılamadı. Bağlantınızı denetleyin.';
	@override String gonderilemedi({required Object kod}) => 'Bildirim gönderilemedi (${kod}).';
}

// Path: tarus.yetenek
class _Translations$tarus$yetenek$tr extends Translations$tarus$yetenek$en {
	_Translations$tarus$yetenek$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kalemBaslik => 'Kalemler ve araçlar';
	@override String get kalem => 'Dolma kalem, tükenmez, kurşun kalem ve fosforlu kalem; şekil tanıma, silgi, seçim ve lazer işaretçi.';
	@override String get sayfaBaslik => 'Sayfa ve kağıt';
	@override String get sayfa => 'Çizgili, kareli ve noktalı kağıt; sayfa ekleme, çoğaltma ve sıralama; görselin ve PDF\'in üstüne yazma.';
	@override String get klasorBaslik => 'Klasörler';
	@override String get klasor => 'Notları klasörlerde düzenleyin, taşıyın ve yeniden adlandırın; Hızlı Bakış son açtıklarınızı gösterir.';
	@override String get esitlemeBaslik => 'Pusula ile eşitleme';
	@override String get esitleme => 'Pusula hesabınızla giriş yapınca notlar cihazlarınız ve web arasında eşitlenir.';
	@override String get disaAktarBaslik => 'Dışa aktarma';
	@override String get disaAktar => 'Notları PDF, PNG ya da arşiv (.sba) olarak paylaşın.';
}

// Path: tarus.bos
class _Translations$tarus$bos$tr extends Translations$tarus$bos$en {
	_Translations$tarus$bos$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get hicNotYok => 'Henüz not yok';
	@override String get klasordeNotYok => 'Bu klasörde henüz not yok';
	@override String get yeniNotIcinArti => 'Yeni not oluşturmak için alttaki + düğmesine dokunun.';
}

// Path: tarus.hesap
class _Translations$tarus$hesap$tr extends Translations$tarus$hesap$en {
	_Translations$tarus$hesap$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get rozet => 'Pusula hesabı';
	@override String get kimlikProfili => 'Tarus Kimlik & SSO Profili';
	@override String get esitlemeDepolama => 'Eşitleme ve depolama';
	@override String get simdiEsitle => 'Şimdi eşitle';
	@override String get simdiEsitleAciklama => 'Tüm notları not.tarus.tr\'ye yeniden gönder';
	@override String get webSurumu => 'Web sürümü';
	@override String get destek => 'Destek';
	@override String get hesapBolumu => 'Hesap';
	@override String get uygulama => 'Uygulama';
	@override String get yukluSurum => 'Yüklü sürüm';
	@override String get sunucu => 'Sunucu';
}

// Path: tarus.ayar
class _Translations$tarus$ayar$tr extends Translations$tarus$ayar$en {
	_Translations$tarus$ayar$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get esitleme => 'Eşitleme';
	@override String get gorunum => 'Görünüm';
	@override String get tema => 'Tema';
	@override String get destek => 'Destek';
}

// Path: tarus.temalar
class _Translations$tarus$temalar$tr extends Translations$tarus$temalar$en {
	_Translations$tarus$temalar$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$tarus$temalar$modern$tr modern = _Translations$tarus$temalar$modern$tr._(_root);
	@override late final _Translations$tarus$temalar$sage$tr sage = _Translations$tarus$temalar$sage$tr._(_root);
	@override late final _Translations$tarus$temalar$karanlik$tr karanlik = _Translations$tarus$temalar$karanlik$tr._(_root);
	@override late final _Translations$tarus$temalar$ocean$tr ocean = _Translations$tarus$temalar$ocean$tr._(_root);
	@override late final _Translations$tarus$temalar$sand$tr sand = _Translations$tarus$temalar$sand$tr._(_root);
	@override late final _Translations$tarus$temalar$sunset$tr sunset = _Translations$tarus$temalar$sunset$tr._(_root);
	@override late final _Translations$tarus$temalar$forest$tr forest = _Translations$tarus$temalar$forest$tr._(_root);
	@override late final _Translations$tarus$temalar$violet$tr violet = _Translations$tarus$temalar$violet$tr._(_root);
}

// Path: tarus.giris
class _Translations$tarus$giris$tr extends Translations$tarus$giris$en {
	_Translations$tarus$giris$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get urunTanimi => 'El Yazısı ve Eskiz Notları';
	@override String get girisYapin => 'Giriş Yapın';
	@override String get eposta => 'E-posta';
	@override String get epostaOrnek => 'ornek@sirketiniz.com';
	@override String get parola => 'Şifre';
	@override String get parolaOrnek => 'Şifrenizi girin';
	@override String get beniHatirla => 'Beni Hatırla';
	@override String get baglan => 'Giriş Yap';
	@override String get alanlariDoldurun => 'Lütfen tüm alanları doldurun.';
	@override String get ikiAdimBaslik => 'İki Adımlı Doğrulama';
	@override String get ikiAdimAciklama => 'Doğrulama uygulamanızdaki 6 haneli kodu ya da kurtarma kodunuzu girin.';
	@override String get koduGirin => 'Doğrulama kodunu girin.';
	@override String get dogrula => 'Doğrula';
	@override String get girisEkraninaDon => 'Geri dön';
}

// Path: tarus.cikis
class _Translations$tarus$cikis$tr extends Translations$tarus$cikis$en {
	_Translations$tarus$cikis$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get denetleniyor => 'Eşitleme denetleniyor…';
	@override String get baslik => 'Oturumu kapat';
	@override String get aciklama => 'Hesabınızdan çıkmak istediğinize emin misiniz? Bu cihazdaki notlar silinir, not.tarus.tr\'de kalır.';
	@override String get esitlenmemisBaslik => 'Eşitlenmemiş değişiklik var';
	@override String esitlenmemisAciklama({required Object n}) => '${n} notta henüz not.tarus.tr\'ye eşitlenmemiş değişiklik var. Şimdi çıkarsanız bu değişiklikler kaybolur.';
	@override String get denetlenemediBaslik => 'Eşitleme denetlenemedi';
	@override String get denetlenemediAciklama => 'not.tarus.tr\'ye ulaşılamadı; cihazdaki notların eşitlenip eşitlenmediği bilinmiyor. Çıkarsanız notlar bu cihazdan silinir ve eşitlenmemiş değişiklikler kaybolur.';
	@override String get esitle => 'Eşitle';
	@override String get yineDeCik => 'Yine de çık';
	@override String get esitlemeBasladi => 'Eşitleme başladı. Bitince yeniden çıkış yapabilirsiniz.';
}

// Path: tarus.esitleme
class _Translations$tarus$esitleme$tr extends Translations$tarus$esitleme$en {
	_Translations$tarus$esitleme$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get gecici => 'Sunucu şu an yanıt vermiyor. Notlarınız bu cihazda duruyor; eşitleme kendiliğinden yeniden denenecek.';
	@override String get reddedildi => 'Sunucu eşitlemeyi reddetti.';
}

// Path: tarus.proje
class _Translations$tarus$proje$tr extends Translations$tarus$proje$en {
	_Translations$tarus$proje$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get bagla => 'Projeye bağla';
	@override String get pusulaProjesi => 'Pusula projesi';
	@override String get projeSecin => 'Proje seçin…';
	@override String get bagliProje => 'Bağlı proje';
	@override String baglandi({required Object proje}) => 'Not projeye bağlandı: ${proje}';
	@override String get bagiKaldir => 'Bağı kaldır';
	@override String get bagiKaldirildi => 'Proje bağı kaldırıldı';
	@override String get aramaYerTutucu => 'Pusula\'da ara…';
	@override String get yukleniyor => 'Projeler yükleniyor…';
	@override String get bulunamadi => 'Proje bulunamadı';
}

// Path: sentry.consent.description
class _Translations$sentry$consent$description$tr extends Translations$sentry$consent$description$en {
	_Translations$sentry$consent$description$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get question => 'Beklenmedik hataları otomatik olarak bildirmek ister misiniz? Bu, sorunları daha hızlı tanımlamama ve düzeltmeme yardımcı olur.';
	@override String get scope => 'Raporlar hata ve cihazınız hakkında bilgi içerebilir. Kişisel verileri filtrelemek için her türlü çabayı gösterdim, ancak bazıları kalabilir.';
	@override String get currentlyOff => 'Onay verirseniz, uygulamayı yeniden başlattıktan sonra hata raporlaması etkinleştirilir.';
	@override String get currentlyOn => 'Onayı iptal ederseniz, hata raporlamasını devre dışı bırakmak için lütfen uygulamayı yeniden başlatın.';
	@override TextSpan learnMoreInPrivacyPolicy({required InlineSpanBuilder link}) => TextSpan(children: [
		const TextSpan(text: 'Ayrıntılar '),
		link('gizlilik politikasında'),
		const TextSpan(text: '.'),
	]);
}

// Path: sentry.consent.answers
class _Translations$sentry$consent$answers$tr extends Translations$sentry$consent$answers$en {
	_Translations$sentry$consent$answers$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get yes => 'Evet';
	@override String get no => 'Hayır';
	@override String get later => 'Bana sonra sor';
}

// Path: settings.prefDescriptions.hideFingerDrawing
class _Translations$settings$prefDescriptions$hideFingerDrawing$tr extends Translations$settings$prefDescriptions$hideFingerDrawing$en {
	_Translations$settings$prefDescriptions$hideFingerDrawing$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get shown => 'Yanlışlıkla değiştirilmesini engeller';
	@override String get fixedOn => 'Parmakla çizim izni verildi ve sabitlendi';
	@override String get fixedOff => 'Parmakla çizim izni verilmedi ve sabitlendi';
}

// Path: settings.prefDescriptions.sentry
class _Translations$settings$prefDescriptions$sentry$tr extends Translations$settings$prefDescriptions$sentry$en {
	_Translations$settings$prefDescriptions$sentry$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get active => 'Aktif';
	@override String get inactive => 'Aktif olmayan';
	@override String get activeUntilRestart => 'Uygulamayı yeniden başlatana kadar etkin';
	@override String get inactiveUntilRestart => 'Uygulamayı yeniden başlatana kadar aktif olmayan';
}

// Path: login.ncLoginStep.loginFlow
class _Translations$login$ncLoginStep$loginFlow$tr extends Translations$login$ncLoginStep$loginFlow$en {
	_Translations$login$ncLoginStep$loginFlow$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get pleaseAuthorize => 'Lütfen tarus Not\'un sunucudaki hesabınıza erişmesine izin verin';
	@override String get followPrompts => 'Lütfen tarayıcıda açılan sunucu sayfasındaki adımları izleyin';
	@override String get browserDidntOpen => 'Giriş sayfası açılmadıysa buraya tıklayın';
}

// Path: editor.menu.boxFits
class _Translations$editor$menu$boxFits$tr extends Translations$editor$menu$boxFits$en {
	_Translations$editor$menu$boxFits$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get fill => 'Yaydır';
	@override String get cover => 'Kapla';
	@override String get contain => 'İçer';
}

// Path: editor.menu.bgPatterns
class _Translations$editor$menu$bgPatterns$tr extends Translations$editor$menu$bgPatterns$en {
	_Translations$editor$menu$bgPatterns$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get none => 'Boş';
	@override String get college => 'Std. çizgili defter';
	@override String get collegeRtl => 'Std. çizgili defter (Tersine çevrik)';
	@override String get lined => 'Çizgili';
	@override String get grid => 'Kareli';
	@override String get dots => 'Noktalı';
	@override String get staffs => 'Porte (müzik)';
	@override String get tablature => 'Nota kağıdı';
	@override String get cornell => 'Cornell not şablonu';
}

// Path: tarus.temalar.modern
class _Translations$tarus$temalar$modern$tr extends Translations$tarus$temalar$modern$en {
	_Translations$tarus$temalar$modern$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ad => 'Modern Işık';
	@override String get aciklama => 'Açık slate zemin + beyaz kart.';
}

// Path: tarus.temalar.sage
class _Translations$tarus$temalar$sage$tr extends Translations$tarus$temalar$sage$en {
	_Translations$tarus$temalar$sage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ad => 'Adaçayı';
	@override String get aciklama => 'Sakin adaçayı yeşili açık yüzeyler.';
}

// Path: tarus.temalar.karanlik
class _Translations$tarus$temalar$karanlik$tr extends Translations$tarus$temalar$karanlik$en {
	_Translations$tarus$temalar$karanlik$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ad => 'Karanlık';
	@override String get aciklama => 'Nötr siyah zemin + taba vurgu.';
}

// Path: tarus.temalar.ocean
class _Translations$tarus$temalar$ocean$tr extends Translations$tarus$temalar$ocean$en {
	_Translations$tarus$temalar$ocean$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ad => 'Okyanus';
	@override String get aciklama => 'Derin okyanus laciverti + gök mavisi.';
}

// Path: tarus.temalar.sand
class _Translations$tarus$temalar$sand$tr extends Translations$tarus$temalar$sand$en {
	_Translations$tarus$temalar$sand$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ad => 'Kahve';
	@override String get aciklama => 'Sıcak kağıt beji + terracotta.';
}

// Path: tarus.temalar.sunset
class _Translations$tarus$temalar$sunset$tr extends Translations$tarus$temalar$sunset$en {
	_Translations$tarus$temalar$sunset$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ad => 'Günbatımı';
	@override String get aciklama => 'Kömür kızılı + alev turuncusu.';
}

// Path: tarus.temalar.forest
class _Translations$tarus$temalar$forest$tr extends Translations$tarus$temalar$forest$en {
	_Translations$tarus$temalar$forest$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ad => 'Orman';
	@override String get aciklama => 'Derin orman yeşili + zümrüt vurgu.';
}

// Path: tarus.temalar.violet
class _Translations$tarus$temalar$violet$tr extends Translations$tarus$temalar$violet$en {
	_Translations$tarus$temalar$violet$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ad => 'Menekşe';
	@override String get aciklama => 'Gece moru + fuşya ışıltısı.';
}
