///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  );

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$sentry$en sentry = Translations$sentry$en.internal(_root);
	late final Translations$settings$en settings = Translations$settings$en.internal(_root);
	late final Translations$logs$en logs = Translations$logs$en.internal(_root);
	late final Translations$login$en login = Translations$login$en.internal(_root);
	late final Translations$profile$en profile = Translations$profile$en.internal(_root);
	late final Translations$appInfo$en appInfo = Translations$appInfo$en.internal(_root);
	late final Translations$update$en update = Translations$update$en.internal(_root);
	late final Translations$editor$en editor = Translations$editor$en.internal(_root);
	late final Translations$tarus$en tarus = Translations$tarus$en.internal(_root);
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Continue'
	String get continueBtn => 'Continue';

	/// en: 'Cancel'
	String get cancel => 'Cancel';
}

// Path: home
class Translations$home$en {
	Translations$home$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$home$tabs$en tabs = Translations$home$tabs$en.internal(_root);
	late final Translations$home$titles$en titles = Translations$home$titles$en.internal(_root);
	late final Translations$home$tooltips$en tooltips = Translations$home$tooltips$en.internal(_root);
	late final Translations$home$create$en create = Translations$home$create$en.internal(_root);

	/// en: 'Welcome to Not'
	String get welcome => 'Welcome to Not';

	/// en: 'The file you selected is not supported. Please select an sbn, sbn2, sba, or pdf file.'
	String get invalidFormat => 'The file you selected is not supported. Please select an sbn, sbn2, sba, or pdf file.';

	/// en: 'No files found'
	String get noFiles => 'No files found';

	/// en: 'No preview available'
	String get noPreviewAvailable => 'No preview available';

	/// en: 'Tap the + button to create a new note'
	String get createNewNote => 'Tap the + button to create a new note';

	/// en: 'Go back to the previous folder'
	String get backFolder => 'Go back to the previous folder';

	late final Translations$home$newFolder$en newFolder = Translations$home$newFolder$en.internal(_root);
	late final Translations$home$renameNote$en renameNote = Translations$home$renameNote$en.internal(_root);
	late final Translations$home$moveNote$en moveNote = Translations$home$moveNote$en.internal(_root);

	/// en: 'Delete note'
	String get deleteNote => 'Delete note';

	late final Translations$home$deleteNoteDialog$en deleteNoteDialog = Translations$home$deleteNoteDialog$en.internal(_root);
	late final Translations$home$renameFolder$en renameFolder = Translations$home$renameFolder$en.internal(_root);
	late final Translations$home$deleteFolder$en deleteFolder = Translations$home$deleteFolder$en.internal(_root);
	late final Translations$home$sort$en sort = Translations$home$sort$en.internal(_root);
	late final Translations$home$layout$en layout = Translations$home$layout$en.internal(_root);
}

// Path: sentry
class Translations$sentry$en {
	Translations$sentry$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$sentry$consent$en consent = Translations$sentry$consent$en.internal(_root);
}

// Path: settings
class Translations$settings$en {
	Translations$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$settings$prefCategories$en prefCategories = Translations$settings$prefCategories$en.internal(_root);
	late final Translations$settings$prefLabels$en prefLabels = Translations$settings$prefLabels$en.internal(_root);
	late final Translations$settings$prefDescriptions$en prefDescriptions = Translations$settings$prefDescriptions$en.internal(_root);
	late final Translations$settings$themeModes$en themeModes = Translations$settings$themeModes$en.internal(_root);
	late final Translations$settings$layoutSizes$en layoutSizes = Translations$settings$layoutSizes$en.internal(_root);
	late final Translations$settings$accentColorPicker$en accentColorPicker = Translations$settings$accentColorPicker$en.internal(_root);

	/// en: 'Auto'
	String get systemLanguage => 'Auto';

	List<String> get axisDirections => [
		'Top',
		'Right',
		'Bottom',
		'Left',
	];
	late final Translations$settings$reset$en reset = Translations$settings$reset$en.internal(_root);

	/// en: 'Resync everything'
	String get resyncEverything => 'Resync everything';

	/// en: 'Open tarus Not folder'
	String get openDataDir => 'Open tarus Not folder';

	late final Translations$settings$customDataDir$en customDataDir = Translations$settings$customDataDir$en.internal(_root);

	/// en: 'Never'
	String get autosaveDisabled => 'Never';

	/// en: 'Never'
	String get shapeRecognitionDisabled => 'Never';
}

// Path: logs
class Translations$logs$en {
	Translations$logs$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Logs'
	String get logs => 'Logs';

	/// en: 'View logs'
	String get viewLogs => 'View logs';

	/// en: 'Logs contain information useful for debugging and development'
	String get debuggingInfo => 'Logs contain information useful for debugging and development';

	/// en: 'No logs here!'
	String get noLogs => 'No logs here!';

	/// en: 'Pause'
	String get duraklat => 'Pause';

	/// en: 'Resume'
	String get surdur => 'Resume';

	/// en: 'Logs will appear here as you use the app'
	String get useTheApp => 'Logs will appear here as you use the app';
}

// Path: login
class Translations$login$en {
	Translations$login$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$login$form$en form = Translations$login$form$en.internal(_root);

	/// en: 'Don't have an account yet? ${linkToSignup(Sign up now)}!'
	TextSpan signup({required InlineSpanBuilder linkToSignup}) => TextSpan(children: [
		const TextSpan(text: 'Don\'t have an account yet? '),
		linkToSignup('Sign up now'),
		const TextSpan(text: '!'),
	]);

	/// en: 'Not you? ${undoLogin(Choose another account)}.'
	TextSpan notYou({required InlineSpanBuilder undoLogin}) => TextSpan(children: [
		const TextSpan(text: 'Not you? '),
		undoLogin('Choose another account'),
		const TextSpan(text: '.'),
	]);

	late final Translations$login$status$en status = Translations$login$status$en.internal(_root);
	late final Translations$login$ncLoginStep$en ncLoginStep = Translations$login$ncLoginStep$en.internal(_root);
}

// Path: profile
class Translations$profile$en {
	Translations$profile$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Account'
	String get title => 'Account';

	/// en: 'Sign out'
	String get logout => 'Sign out';

	/// en: 'You're using $used of $total ($percent%)'
	String quotaUsage({required Object used, required Object total, required Object percent}) => 'You\'re using ${used} of ${total} (${percent}%)';

	/// en: 'You're using $used'
	String quotaUsageUncapped({required Object used}) => 'You\'re using ${used}';

	/// en: 'Connected to'
	String get connectedTo => 'Connected to';

	late final Translations$profile$quickLinks$en quickLinks = Translations$profile$quickLinks$en.internal(_root);

	/// en: 'Frequently asked questions'
	String get faqTitle => 'Frequently asked questions';

	List<dynamic> get faq => [
		Translations$profile$faq$0$en.internal(_root),
		Translations$profile$faq$1$en.internal(_root),
		Translations$profile$faq$2$en.internal(_root),
	];
}

// Path: appInfo
class Translations$appInfo$en {
	Translations$appInfo$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Saber Copyright © 2022-$buildYear Adil Hanney This program comes with absolutely no warranty. This is free software, and you are welcome to redistribute it under certain conditions.'
	String licenseNotice({required Object buildYear}) => 'Saber  Copyright © 2022-${buildYear}  Adil Hanney\nThis program comes with absolutely no warranty. This is free software, and you are welcome to redistribute it under certain conditions.';

	/// en: 'DEBUG'
	String get debug => 'DEBUG';

	/// en: 'Tap here to view more license information'
	String get licenseButton => 'Tap here to view more license information';

	/// en: 'Tap here to view the privacy policy'
	String get privacyPolicyButton => 'Tap here to view the privacy policy';
}

// Path: update
class Translations$update$en {
	Translations$update$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Update available'
	String get updateAvailable => 'Update available';

	/// en: 'A new version of the app is available:'
	String get updateAvailableDescription => 'A new version of the app is available:';

	/// en: 'Update'
	String get update => 'Update';

	/// en: 'The download isn't available yet for your platform. Please check back shortly.'
	String get downloadNotAvailableYet => 'The download isn\'t available yet for your platform. Please check back shortly.';
}

// Path: editor
class Translations$editor$en {
	Translations$editor$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$editor$toolbar$en toolbar = Translations$editor$toolbar$en.internal(_root);
	late final Translations$editor$pens$en pens = Translations$editor$pens$en.internal(_root);
	late final Translations$editor$penOptions$en penOptions = Translations$editor$penOptions$en.internal(_root);
	late final Translations$editor$colors$en colors = Translations$editor$colors$en.internal(_root);
	late final Translations$editor$imageOptions$en imageOptions = Translations$editor$imageOptions$en.internal(_root);
	late final Translations$editor$selectionBar$en selectionBar = Translations$editor$selectionBar$en.internal(_root);
	late final Translations$editor$menu$en menu = Translations$editor$menu$en.internal(_root);
	late final Translations$editor$readOnlyBanner$en readOnlyBanner = Translations$editor$readOnlyBanner$en.internal(_root);
	late final Translations$editor$versionTooNew$en versionTooNew = Translations$editor$versionTooNew$en.internal(_root);
	late final Translations$editor$quill$en quill = Translations$editor$quill$en.internal(_root);
	late final Translations$editor$hud$en hud = Translations$editor$hud$en.internal(_root);

	/// en: 'Pages'
	String get pages => 'Pages';

	/// en: 'Untitled'
	String get untitled => 'Untitled';

	/// en: 'Saving your changes… You can safely exit the editor when it's done'
	String get needsToSaveBeforeExiting => 'Saving your changes… You can safely exit the editor when it\'s done';
}

// Path: tarus
class Translations$tarus$en {
	Translations$tarus$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel'
	String get vazgec => 'Cancel';

	/// en: 'tarus website'
	String get webSitesi => 'tarus website';

	/// en: 'Is something wrong on this screen? The screen name is added to the report automatically.'
	String get hataBildirSorusu => 'Is something wrong on this screen? The screen name is added to the report automatically.';

	late final Translations$tarus$kategori$en kategori = Translations$tarus$kategori$en.internal(_root);
	late final Translations$tarus$pusula$en pusula = Translations$tarus$pusula$en.internal(_root);
	late final Translations$tarus$hesapSil$en hesapSil = Translations$tarus$hesapSil$en.internal(_root);

	/// en: 'Note menu'
	String get notMenusu => 'Note menu';

	/// en: 'Create'
	String get olustur => 'Create';

	/// en: 'Add'
	String get ekle => 'Add';

	/// en: 'Recent notes'
	String get sonNotlar => 'Recent notes';

	/// en: 'Search'
	String get ara => 'Search';

	/// en: 'Search notes and folders'
	String get aramaYerTutucu => 'Search notes and folders';

	/// en: 'No results'
	String get aramaSonucYok => 'No results';

	/// en: 'Folders'
	String get klasorler => 'Folders';

	/// en: 'Notes'
	String get notlar => 'Notes';

	/// en: 'Folder actions'
	String get klasorIslemleri => 'Folder actions';

	/// en: 'Folder tree'
	String get klasorAgaci => 'Folder tree';

	/// en: '$n selected'
	String seciliSayisi({required Object n}) => '${n} selected';

	/// en: 'About'
	String get hakkinda => 'About';

	/// en: 'Version, release notes and license'
	String get hakkindaAciklama => 'Version, release notes and license';

	/// en: 'Report a problem'
	String get hataBildir => 'Report a problem';

	/// en: 'Send the problem to tarus together with the screen name'
	String get hataBildirAciklama => 'Send the problem to tarus together with the screen name';

	late final Translations$tarus$hataBildirimi$en hataBildirimi = Translations$tarus$hataBildirimi$en.internal(_root);

	/// en: 'Release notes'
	String get surumNotlari => 'Release notes';

	/// en: 'App'
	String get uygulama => 'App';

	/// en: 'Version'
	String get surum => 'Version';

	/// en: 'First release'
	String get ilkYayin => 'First release';

	/// en: 'Developer'
	String get gelistirici => 'Developer';

	/// en: 'tarus Not is built on the open source app Saber (© 2022-$yil Adil Hanney and contributors). Like Saber, tarus Not is licensed under the GNU General Public License version 3 (GPL-3.0); tarus changes © 2026-$yil tarus. The source code is at the link below.'
	String lisansNotu({required Object yil}) => 'tarus Not is built on the open source app Saber (© 2022-${yil} Adil Hanney and contributors). Like Saber, tarus Not is licensed under the GNU General Public License version 3 (GPL-3.0); tarus changes © 2026-${yil} tarus. The source code is at the link below.';

	/// en: 'License'
	String get lisans => 'License';

	/// en: 'tarus Not source code'
	String get kaynakKodu => 'tarus Not source code';

	/// en: 'Saber (the project it is based on)'
	String get saberProjesi => 'Saber (the project it is based on)';

	/// en: 'A handwritten notes and sketch book. Write and draw with a pen, keep pages in folders, and sync your notes across devices and the web with your Pusula account.'
	String get urunTanimi => 'A handwritten notes and sketch book. Write and draw with a pen, keep pages in folders, and sync your notes across devices and the web with your Pusula account.';

	late final Translations$tarus$yetenek$en yetenek = Translations$tarus$yetenek$en.internal(_root);
	late final Translations$tarus$bos$en bos = Translations$tarus$bos$en.internal(_root);
	late final Translations$tarus$hesap$en hesap = Translations$tarus$hesap$en.internal(_root);
	late final Translations$tarus$ayar$en ayar = Translations$tarus$ayar$en.internal(_root);
	late final Translations$tarus$temalar$en temalar = Translations$tarus$temalar$en.internal(_root);
	late final Translations$tarus$giris$en giris = Translations$tarus$giris$en.internal(_root);
	late final Translations$tarus$cikis$en cikis = Translations$tarus$cikis$en.internal(_root);
	late final Translations$tarus$esitleme$en esitleme = Translations$tarus$esitleme$en.internal(_root);
	late final Translations$tarus$proje$en proje = Translations$tarus$proje$en.internal(_root);
}

// Path: home.tabs
class Translations$home$tabs$en {
	Translations$home$tabs$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overview'
	String get home => 'Overview';

	/// en: 'Notes'
	String get browse => 'Notes';

	/// en: 'Whiteboard'
	String get whiteboard => 'Whiteboard';

	/// en: 'Settings'
	String get settings => 'Settings';
}

// Path: home.titles
class Translations$home$titles$en {
	Translations$home$titles$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overview'
	String get home => 'Overview';

	/// en: 'Notes'
	String get browse => 'Notes';

	/// en: 'Whiteboard'
	String get whiteboard => 'Whiteboard';

	/// en: 'Settings'
	String get settings => 'Settings';
}

// Path: home.tooltips
class Translations$home$tooltips$en {
	Translations$home$tooltips$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New note'
	String get newNote => 'New note';

	/// en: 'Show update dialog'
	String get showUpdateDialog => 'Show update dialog';

	/// en: 'Export note'
	String get exportNote => 'Export note';
}

// Path: home.create
class Translations$home$create$en {
	Translations$home$create$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New note'
	String get newNote => 'New note';

	/// en: 'Import note'
	String get importNote => 'Import note';
}

// Path: home.newFolder
class Translations$home$newFolder$en {
	Translations$home$newFolder$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New folder'
	String get newFolder => 'New folder';

	/// en: 'Folder name'
	String get folderName => 'Folder name';

	/// en: 'Create'
	String get create => 'Create';

	/// en: 'Folder name can't be empty'
	String get folderNameEmpty => 'Folder name can\'t be empty';

	/// en: 'Folder name can't contain a slash'
	String get folderNameContainsSlash => 'Folder name can\'t contain a slash';

	/// en: 'Folder already exists'
	String get folderNameExists => 'Folder already exists';
}

// Path: home.renameNote
class Translations$home$renameNote$en {
	Translations$home$renameNote$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Rename note'
	String get renameNote => 'Rename note';

	/// en: 'Note name'
	String get noteName => 'Note name';

	/// en: 'Rename'
	String get rename => 'Rename';

	/// en: 'Note name can't be empty'
	String get noteNameEmpty => 'Note name can\'t be empty';

	/// en: 'A note with this name already exists'
	String get noteNameExists => 'A note with this name already exists';

	/// en: 'Note name contains forbidden characters'
	String get noteNameForbiddenCharacters => 'Note name contains forbidden characters';

	/// en: 'Note name reserved'
	String get noteNameReserved => 'Note name reserved';
}

// Path: home.moveNote
class Translations$home$moveNote$en {
	Translations$home$moveNote$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Move note'
	String get moveNote => 'Move note';

	/// en: 'Move $n notes'
	String moveNotes({required Object n}) => 'Move ${n} notes';

	/// en: 'Move $f'
	String moveName({required Object f}) => 'Move ${f}';

	/// en: 'Move'
	String get move => 'Move';

	/// en: 'Note will be renamed to $newName'
	String renamedTo({required Object newName}) => 'Note will be renamed to ${newName}';

	/// en: 'The following notes will be renamed:'
	String get multipleRenamedTo => 'The following notes will be renamed:';

	/// en: '$n notes will be renamed to avoid conflicts'
	String numberRenamedTo({required Object n}) => '${n} notes will be renamed to avoid conflicts';
}

// Path: home.deleteNoteDialog
class Translations$home$deleteNoteDialog$en {
	Translations$home$deleteNoteDialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete note'
	String get titleOne => 'Delete note';

	/// en: 'Delete selected'
	String get titleMany => 'Delete selected';

	/// en: '“$f” will be permanently deleted.'
	String messageOne({required Object f}) => '“${f}” will be permanently deleted.';

	/// en: '$n notes will be permanently deleted.'
	String messageMany({required Object n}) => '${n} notes will be permanently deleted.';

	/// en: 'Delete'
	String get delete => 'Delete';
}

// Path: home.renameFolder
class Translations$home$renameFolder$en {
	Translations$home$renameFolder$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Rename folder'
	String get renameFolder => 'Rename folder';

	/// en: 'Folder name'
	String get folderName => 'Folder name';

	/// en: 'Rename'
	String get rename => 'Rename';

	/// en: 'Folder name can't be empty'
	String get folderNameEmpty => 'Folder name can\'t be empty';

	/// en: 'Folder name can't contain a slash'
	String get folderNameContainsSlash => 'Folder name can\'t contain a slash';

	/// en: 'A folder with this name already exists'
	String get folderNameExists => 'A folder with this name already exists';
}

// Path: home.deleteFolder
class Translations$home$deleteFolder$en {
	Translations$home$deleteFolder$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete folder'
	String get deleteFolder => 'Delete folder';

	/// en: '“$f” and its contents will be deleted.'
	String message({required Object f}) => '“${f}” and its contents will be deleted.';

	/// en: '“$f” will be deleted.'
	String messageEmpty({required Object f}) => '“${f}” will be deleted.';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Also delete all notes inside this folder'
	String get alsoDeleteContents => 'Also delete all notes inside this folder';
}

// Path: home.sort
class Translations$home$sort$en {
	Translations$home$sort$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sort by'
	String get sortBy => 'Sort by';

	/// en: 'Name (A-Z)'
	String get nameAToZ => 'Name (A-Z)';

	/// en: 'Name (Z-A)'
	String get nameZToA => 'Name (Z-A)';

	/// en: 'Edited (Newest first)'
	String get lastModifiedNewToOld => 'Edited (Newest first)';

	/// en: 'Edited (Oldest first)'
	String get lastModifiedOldToNew => 'Edited (Oldest first)';
}

// Path: home.layout
class Translations$home$layout$en {
	Translations$home$layout$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Layout'
	String get layout => 'Layout';

	/// en: 'Masonry grid'
	String get masonryGrid => 'Masonry grid';

	/// en: 'Simple grid'
	String get simpleGrid => 'Simple grid';
}

// Path: sentry.consent
class Translations$sentry$consent$en {
	Translations$sentry$consent$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Help improve tarus Not?'
	String get title => 'Help improve tarus Not?';

	late final Translations$sentry$consent$description$en description = Translations$sentry$consent$description$en.internal(_root);
	late final Translations$sentry$consent$answers$en answers = Translations$sentry$consent$answers$en.internal(_root);
}

// Path: settings.prefCategories
class Translations$settings$prefCategories$en {
	Translations$settings$prefCategories$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'General'
	String get general => 'General';

	/// en: 'Writing'
	String get writing => 'Writing';

	/// en: 'Editor'
	String get editor => 'Editor';

	/// en: 'Performance'
	String get performance => 'Performance';

	/// en: 'Advanced'
	String get advanced => 'Advanced';
}

// Path: settings.prefLabels
class Translations$settings$prefLabels$en {
	Translations$settings$prefLabels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Language'
	String get locale => 'Language';

	/// en: 'App theme'
	String get appTheme => 'App theme';

	/// en: 'Theme type'
	String get platform => 'Theme type';

	/// en: 'Layout type'
	String get layoutSize => 'Layout type';

	/// en: 'Custom accent color'
	String get customAccentColor => 'Custom accent color';

	/// en: 'Atkinson Hyperlegible font'
	String get hyperlegibleFont => 'Atkinson Hyperlegible font';

	/// en: 'Check for tarus Not updates'
	String get shouldCheckForUpdates => 'Check for tarus Not updates';

	/// en: 'Faster updates'
	String get shouldAlwaysAlertForUpdates => 'Faster updates';

	/// en: 'Allow insecure connections'
	String get allowInsecureConnections => 'Allow insecure connections';

	/// en: 'Toolbar position'
	String get editorToolbarAlignment => 'Toolbar position';

	/// en: 'Show the toolbar in fullscreen mode'
	String get editorToolbarShowInFullscreen => 'Show the toolbar in fullscreen mode';

	/// en: 'Invert notes in dark mode'
	String get editorAutoInvert => 'Invert notes in dark mode';

	/// en: 'Prefer greyscale colors'
	String get preferGreyscale => 'Prefer greyscale colors';

	/// en: 'Maximum image size'
	String get maxImageSize => 'Maximum image size';

	/// en: 'Auto-clear the whiteboard'
	String get autoClearWhiteboardOnExit => 'Auto-clear the whiteboard';

	/// en: 'Auto-disable the eraser'
	String get disableEraserAfterUse => 'Auto-disable the eraser';

	/// en: 'Hide the finger drawing toggle'
	String get hideFingerDrawingToggle => 'Hide the finger drawing toggle';

	/// en: 'Auto-disable finger drawing'
	String get autoDisableFingerDrawingWhenStylusDetected => 'Auto-disable finger drawing';

	/// en: 'Prompt you to rename new notes'
	String get editorPromptRename => 'Prompt you to rename new notes';

	/// en: 'Don't save preset colors in recent colors'
	String get recentColorsDontSavePresets => 'Don\'t save preset colors in recent colors';

	/// en: 'How many recent colors to store'
	String get recentColorsLength => 'How many recent colors to store';

	/// en: 'Print page indicators'
	String get printPageIndicators => 'Print page indicators';

	/// en: 'Auto-save'
	String get autosave => 'Auto-save';

	/// en: 'Shape recognition delay'
	String get shapeRecognitionDelay => 'Shape recognition delay';

	/// en: 'Auto straighten lines'
	String get autoStraightenLines => 'Auto straighten lines';

	/// en: 'Custom tarus Not folder'
	String get customDataDir => 'Custom tarus Not folder';

	/// en: 'Error reporting'
	String get sentry => 'Error reporting';
}

// Path: settings.prefDescriptions
class Translations$settings$prefDescriptions$en {
	Translations$settings$prefDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Increases legibility for users with low vision'
	String get hyperlegibleFont => 'Increases legibility for users with low vision';

	/// en: '(Not recommended) Allow tarus Not to connect to servers with self-signed/untrusted certificates'
	String get allowInsecureConnections => '(Not recommended) Allow tarus Not to connect to servers with self-signed/untrusted certificates';

	/// en: 'For e-ink displays'
	String get preferGreyscale => 'For e-ink displays';

	/// en: 'Clears the whiteboard after you exit the app'
	String get autoClearWhiteboardOnExit => 'Clears the whiteboard after you exit the app';

	/// en: 'Automatically switches back to the pen after using the eraser'
	String get disableEraserAfterUse => 'Automatically switches back to the pen after using the eraser';

	/// en: 'Larger images will be compressed'
	String get maxImageSize => 'Larger images will be compressed';

	late final Translations$settings$prefDescriptions$hideFingerDrawing$en hideFingerDrawing = Translations$settings$prefDescriptions$hideFingerDrawing$en.internal(_root);

	/// en: 'Turn off finger drawing when a stylus is detected'
	String get autoDisableFingerDrawingWhenStylusDetected => 'Turn off finger drawing when a stylus is detected';

	/// en: 'You can always rename notes later'
	String get editorPromptRename => 'You can always rename notes later';

	/// en: 'Show page indicators in exports'
	String get printPageIndicators => 'Show page indicators in exports';

	/// en: 'Auto-save after a short delay, or never'
	String get autosave => 'Auto-save after a short delay, or never';

	/// en: 'How often to update the shape preview'
	String get shapeRecognitionDelay => 'How often to update the shape preview';

	/// en: 'Straightens long lines without having to use the shape pen'
	String get autoStraightenLines => 'Straightens long lines without having to use the shape pen';

	/// en: 'Tell me about updates as soon as they're available'
	String get shouldAlwaysAlertForUpdates => 'Tell me about updates as soon as they\'re available';

	late final Translations$settings$prefDescriptions$sentry$en sentry = Translations$settings$prefDescriptions$sentry$en.internal(_root);
}

// Path: settings.themeModes
class Translations$settings$themeModes$en {
	Translations$settings$themeModes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'System'
	String get system => 'System';

	/// en: 'Light'
	String get light => 'Light';

	/// en: 'Dark'
	String get dark => 'Dark';
}

// Path: settings.layoutSizes
class Translations$settings$layoutSizes$en {
	Translations$settings$layoutSizes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Auto'
	String get auto => 'Auto';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'Tablet'
	String get tablet => 'Tablet';
}

// Path: settings.accentColorPicker
class Translations$settings$accentColorPicker$en {
	Translations$settings$accentColorPicker$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pick a color'
	String get pickAColor => 'Pick a color';
}

// Path: settings.reset
class Translations$settings$reset$en {
	Translations$settings$reset$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reset this setting?'
	String get title => 'Reset this setting?';

	/// en: 'Reset'
	String get button => 'Reset';
}

// Path: settings.customDataDir
class Translations$settings$customDataDir$en {
	Translations$settings$customDataDir$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Select'
	String get select => 'Select';

	/// en: 'Selected folder must be empty'
	String get mustBeEmpty => 'Selected folder must be empty';

	/// en: 'Make sure syncing is complete before changing the folder'
	String get mustBeDoneSyncing => 'Make sure syncing is complete before changing the folder';

	/// en: 'This feature is currently only for developers. Using it will likely result in data loss.'
	String get unsupported => 'This feature is currently only for developers. Using it will likely result in data loss.';
}

// Path: login.form
class Translations$login$form$en {
	Translations$login$form$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'By logging in, you agree to the ${linkToPrivacyPolicy(Privacy Policy)}.'
	TextSpan agreeToPrivacyPolicy({required InlineSpanBuilder linkToPrivacyPolicy}) => TextSpan(children: [
		const TextSpan(text: 'By logging in, you agree to the '),
		linkToPrivacyPolicy('Privacy Policy'),
		const TextSpan(text: '.'),
	]);
}

// Path: login.status
class Translations$login$status$en {
	Translations$login$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sync is off'
	String get loggedOut => 'Sync is off';

	/// en: 'Tap to sign in with your Pusula account'
	String get tapToLogin => 'Tap to sign in with your Pusula account';

	/// en: 'Hi, $u!'
	String hi({required Object u}) => 'Hi, ${u}!';

	/// en: 'Syncing with not.tarus.tr'
	String get loggedIn => 'Syncing with not.tarus.tr';
}

// Path: login.ncLoginStep
class Translations$login$ncLoginStep$en {
	Translations$login$ncLoginStep$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Choose where you want to store your data:'
	String get whereToStoreData => 'Choose where you want to store your data:';

	/// en: 'tarus Not server'
	String get saberNcServer => 'tarus Not server';

	/// en: 'Your own server'
	String get otherNcServer => 'Your own server';

	/// en: 'Server URL'
	String get serverUrl => 'Server URL';

	/// en: 'Log in with tarus Not'
	String get loginWithSaber => 'Log in with tarus Not';

	/// en: 'Connect to server'
	String get loginWithNextcloud => 'Connect to server';

	late final Translations$login$ncLoginStep$loginFlow$en loginFlow = Translations$login$ncLoginStep$loginFlow$en.internal(_root);
}

// Path: profile.quickLinks
class Translations$profile$quickLinks$en {
	Translations$profile$quickLinks$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Server homepage'
	String get serverHomepage => 'Server homepage';

	/// en: 'Delete account'
	String get deleteAccount => 'Delete account';
}

// Path: profile.faq.0
class Translations$profile$faq$0$en {
	Translations$profile$faq$0$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Will I lose my notes if I log out?'
	String get q => 'Will I lose my notes if I log out?';

	/// en: 'No. Your notes will remain both on your device and on the server. They won't be synced with the server until you log back in. Make sure syncing is complete before logging out so you don't lose any data (see the sync progress on the home screen).'
	String get a => 'No. Your notes will remain both on your device and on the server. They won\'t be synced with the server until you log back in. Make sure syncing is complete before logging out so you don\'t lose any data (see the sync progress on the home screen).';
}

// Path: profile.faq.1
class Translations$profile$faq$1$en {
	Translations$profile$faq$1$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'How do I change my account password?'
	String get q => 'How do I change my account password?';

	/// en: 'Go to your server website and log in. Then go to Settings > Security > Change password. You'll need to log out and log back in to tarus Not after changing your password.'
	String get a => 'Go to your server website and log in. Then go to Settings > Security > Change password. You\'ll need to log out and log back in to tarus Not after changing your password.';
}

// Path: profile.faq.2
class Translations$profile$faq$2$en {
	Translations$profile$faq$2$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'How can I delete my account?'
	String get q => 'How can I delete my account?';

	/// en: 'Tap on the "Delete account" button above, and login if needed. tarus Not has no separate account: your identity is your Pusula account. In the window that opens, enter your Pusula e-mail and password; it lists what will be deleted, and once you confirm, your Pusula account, your notes on the Not server and the notes on this device are permanently deleted. If you cannot sign in, the window also offers a web request page and an e-mail address. If you are using a third party server, there might not be an option to delete your account: you'll need to consult the server's privacy policy for more information.'
	String get a => 'Tap on the "${_root.profile.quickLinks.deleteAccount}" button above, and login if needed.\ntarus Not has no separate account: your identity is your Pusula account. In the window that opens, enter your Pusula e-mail and password; it lists what will be deleted, and once you confirm, your Pusula account, your notes on the Not server and the notes on this device are permanently deleted. If you cannot sign in, the window also offers a web request page and an e-mail address.\nIf you are using a third party server, there might not be an option to delete your account: you\'ll need to consult the server\'s privacy policy for more information.';
}

// Path: editor.toolbar
class Translations$editor$toolbar$en {
	Translations$editor$toolbar$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Toggle colors (Ctrl C)'
	String get toggleColors => 'Toggle colors (Ctrl C)';

	/// en: 'Select'
	String get select => 'Select';

	/// en: 'Toggle eraser (Ctrl E)'
	String get toggleEraser => 'Toggle eraser (Ctrl E)';

	/// en: 'Images'
	String get photo => 'Images';

	/// en: 'Text'
	String get text => 'Text';

	/// en: 'Toggle finger drawing (Ctrl F)'
	String get toggleFingerDrawing => 'Toggle finger drawing (Ctrl F)';

	/// en: 'Undo'
	String get undo => 'Undo';

	/// en: 'Redo'
	String get redo => 'Redo';

	/// en: 'Export (Ctrl Shift S)'
	String get export => 'Export (Ctrl Shift S)';

	/// en: 'Export as:'
	String get exportAs => 'Export as:';

	/// en: 'Toggle fullscreen (F11)'
	String get fullscreen => 'Toggle fullscreen (F11)';
}

// Path: editor.pens
class Translations$editor$pens$en {
	Translations$editor$pens$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fountain pen'
	String get fountainPen => 'Fountain pen';

	/// en: 'Ballpoint pen'
	String get ballpointPen => 'Ballpoint pen';

	/// en: 'Highlighter'
	String get highlighter => 'Highlighter';

	/// en: 'Pencil'
	String get pencil => 'Pencil';

	/// en: 'Shape pen'
	String get shapePen => 'Shape pen';

	/// en: 'Laser pointer'
	String get laserPointer => 'Laser pointer';
}

// Path: editor.penOptions
class Translations$editor$penOptions$en {
	Translations$editor$penOptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Size'
	String get size => 'Size';
}

// Path: editor.colors
class Translations$editor$colors$en {
	Translations$editor$colors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Color picker'
	String get colorPicker => 'Color picker';

	/// en: 'Custom $b $h'
	String customBrightnessHue({required Object b, required Object h}) => 'Custom ${b} ${h}';

	/// en: 'Custom $h'
	String customHue({required Object h}) => 'Custom ${h}';

	/// en: 'dark'
	String get dark => 'dark';

	/// en: 'light'
	String get light => 'light';

	/// en: 'Black'
	String get black => 'Black';

	/// en: 'Dark grey'
	String get darkGrey => 'Dark grey';

	/// en: 'Grey'
	String get grey => 'Grey';

	/// en: 'Light grey'
	String get lightGrey => 'Light grey';

	/// en: 'White'
	String get white => 'White';

	/// en: 'Red'
	String get red => 'Red';

	/// en: 'Green'
	String get green => 'Green';

	/// en: 'Cyan'
	String get cyan => 'Cyan';

	/// en: 'Blue'
	String get blue => 'Blue';

	/// en: 'Yellow'
	String get yellow => 'Yellow';

	/// en: 'Purple'
	String get purple => 'Purple';

	/// en: 'Pink'
	String get pink => 'Pink';

	/// en: 'Orange'
	String get orange => 'Orange';

	/// en: 'Pastel red'
	String get pastelRed => 'Pastel red';

	/// en: 'Pastel orange'
	String get pastelOrange => 'Pastel orange';

	/// en: 'Pastel yellow'
	String get pastelYellow => 'Pastel yellow';

	/// en: 'Pastel green'
	String get pastelGreen => 'Pastel green';

	/// en: 'Pastel cyan'
	String get pastelCyan => 'Pastel cyan';

	/// en: 'Pastel blue'
	String get pastelBlue => 'Pastel blue';

	/// en: 'Pastel purple'
	String get pastelPurple => 'Pastel purple';

	/// en: 'Pastel pink'
	String get pastelPink => 'Pastel pink';
}

// Path: editor.imageOptions
class Translations$editor$imageOptions$en {
	Translations$editor$imageOptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Image options'
	String get title => 'Image options';

	/// en: 'Invertible'
	String get invertible => 'Invertible';

	/// en: 'Download'
	String get download => 'Download';

	/// en: 'Set as background'
	String get setAsBackground => 'Set as background';

	/// en: 'Remove as background'
	String get removeAsBackground => 'Remove as background';

	/// en: 'Delete'
	String get delete => 'Delete';
}

// Path: editor.selectionBar
class Translations$editor$selectionBar$en {
	Translations$editor$selectionBar$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Duplicate'
	String get duplicate => 'Duplicate';
}

// Path: editor.menu
class Translations$editor$menu$en {
	Translations$editor$menu$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Clear page $page/$totalPages'
	String clearPage({required Object page, required Object totalPages}) => 'Clear page ${page}/${totalPages}';

	/// en: 'Clear all pages'
	String get clearAllPages => 'Clear all pages';

	/// en: 'Insert page below'
	String get insertPage => 'Insert page below';

	/// en: 'Duplicate page'
	String get duplicatePage => 'Duplicate page';

	/// en: 'Delete page'
	String get deletePage => 'Delete page';

	/// en: 'Line height'
	String get lineHeight => 'Line height';

	/// en: 'Also controls the text size for typed notes'
	String get lineHeightDescription => 'Also controls the text size for typed notes';

	/// en: 'Line thickness'
	String get lineThickness => 'Line thickness';

	/// en: 'Background line thickness'
	String get lineThicknessDescription => 'Background line thickness';

	/// en: 'Background image fit'
	String get backgroundImageFit => 'Background image fit';

	/// en: 'Background pattern'
	String get backgroundPattern => 'Background pattern';

	/// en: 'Import'
	String get import => 'Import';

	/// en: 'Watch for updates on the server'
	String get watchServer => 'Watch for updates on the server';

	/// en: 'Editing is disabled while watching the server'
	String get watchServerReadOnly => 'Editing is disabled while watching the server';

	late final Translations$editor$menu$boxFits$en boxFits = Translations$editor$menu$boxFits$en.internal(_root);
	late final Translations$editor$menu$bgPatterns$en bgPatterns = Translations$editor$menu$bgPatterns$en.internal(_root);
}

// Path: editor.readOnlyBanner
class Translations$editor$readOnlyBanner$en {
	Translations$editor$readOnlyBanner$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Read-only mode'
	String get title => 'Read-only mode';

	/// en: 'You are currently watching for updates on the server. Editing is disabled in this mode.'
	String get watchingServer => 'You are currently watching for updates on the server. Editing is disabled in this mode.';

	/// en: 'Failed to load note. It may be corrupted or still being downloaded.'
	String get corrupted => 'Failed to load note. It may be corrupted or still being downloaded.';
}

// Path: editor.versionTooNew
class Translations$editor$versionTooNew$en {
	Translations$editor$versionTooNew$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'This note was edited using a newer version of tarus Not'
	String get title => 'This note was edited using a newer version of tarus Not';

	/// en: 'Editing this note may result in some information being lost. Do you want to ignore this and edit it anyway?'
	String get subtitle => 'Editing this note may result in some information being lost. Do you want to ignore this and edit it anyway?';

	/// en: 'Allow editing'
	String get allowEditing => 'Allow editing';
}

// Path: editor.quill
class Translations$editor$quill$en {
	Translations$editor$quill$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Type something here…'
	String get typeSomething => 'Type something here…';
}

// Path: editor.hud
class Translations$editor$hud$en {
	Translations$editor$hud$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Unlock zoom'
	String get unlockZoom => 'Unlock zoom';

	/// en: 'Lock zoom'
	String get lockZoom => 'Lock zoom';

	/// en: 'Enable single-finger panning'
	String get unlockSingleFingerPan => 'Enable single-finger panning';

	/// en: 'Disable single-finger panning'
	String get lockSingleFingerPan => 'Disable single-finger panning';

	/// en: 'Unlock panning to horizontal or vertical'
	String get unlockAxisAlignedPan => 'Unlock panning to horizontal or vertical';

	/// en: 'Lock panning to horizontal or vertical'
	String get lockAxisAlignedPan => 'Lock panning to horizontal or vertical';
}

// Path: tarus.kategori
class Translations$tarus$kategori$en {
	Translations$tarus$kategori$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get tumu => 'All';

	/// en: 'Private'
	String get ozel => 'Private';

	/// en: 'Internal'
	String get sirket => 'Internal';

	/// en: 'Project'
	String get proje => 'Project';

	/// en: 'Category and project'
	String get belirle => 'Category and project';

	/// en: 'Linked project: $proje. Continue to change it.'
	String bagliProje({required Object proje}) => 'Linked project: ${proje}. Continue to change it.';

	/// en: 'Continue to link this note to a Pusula project.'
	String get projeyeBagla => 'Continue to link this note to a Pusula project.';

	/// en: 'Choose project'
	String get projeSec => 'Choose project';

	/// en: 'Save'
	String get kaydet => 'Save';

	/// en: 'Saving…'
	String get kaydediliyor => 'Saving…';

	/// en: 'No notes in this category: $kategori'
	String notYok({required Object kategori}) => 'No notes in this category: ${kategori}';

	/// en: 'Choose another category, or select a note and set its category.'
	String get notYokAciklama => 'Choose another category, or select a note and set its category.';
}

// Path: tarus.pusula
class Translations$tarus$pusula$en {
	Translations$tarus$pusula$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The email or password is incorrect.'
	String get hatali => 'The email or password is incorrect.';

	/// en: 'Pusula did not respond ($kod).'
	String yanitYok({required Object kod}) => 'Pusula did not respond (${kod}).';

	/// en: 'Pusula did not return a session key. Try again in a moment.'
	String get anahtarYok => 'Pusula did not return a session key. Try again in a moment.';

	/// en: 'Pusula took too long to respond. Check your connection and try again.'
	String get zamanAsimi => 'Pusula took too long to respond. Check your connection and try again.';

	/// en: 'Could not reach Pusula. Check your internet connection.'
	String get ulasilamadi => 'Could not reach Pusula. Check your internet connection.';

	/// en: 'Account details could not be loaded ($kod).'
	String hesapBilgisiYok({required Object kod}) => 'Account details could not be loaded (${kod}).';

	/// en: 'The account could not be deleted ($kod).'
	String hesapSilinemedi({required Object kod}) => 'The account could not be deleted (${kod}).';

	/// en: 'Sync access could not be obtained ($kod).'
	String belirtecAlinamadi({required Object kod}) => 'Sync access could not be obtained (${kod}).';

	/// en: 'The Not server refused to sync ($kod). Try again in a moment.'
	String notSunucusuReddetti({required Object kod}) => 'The Not server refused to sync (${kod}). Try again in a moment.';

	/// en: 'Could not connect: $hata'
	String baglanilamadi({required Object hata}) => 'Could not connect: ${hata}';
}

// Path: tarus.hesapSil
class Translations$tarus$hesapSil$en {
	Translations$tarus$hesapSil$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'tarus Not has no separate account; you sign in with your Pusula account. To delete it, enter your Pusula email and password. You will see what will be deleted before anything is removed.'
	String get girisAciklama => 'tarus Not has no separate account; you sign in with your Pusula account. To delete it, enter your Pusula email and password. You will see what will be deleted before anything is removed.';

	/// en: 'Enter your email and password.'
	String get alanlariDoldurun => 'Enter your email and password.';

	/// en: 'Password'
	String get parola => 'Password';

	/// en: 'Can't sign in?'
	String get giremiyorMusunuz => 'Can\'t sign in?';

	/// en: 'If you have no password or can't sign in, send a deletion request from the web page or write to $eposta. Requests are completed within 30 days.'
	String giremiyorsaniz({required Object eposta}) => 'If you have no password or can\'t sign in, send a deletion request from the web page or write to ${eposta}. Requests are completed within 30 days.';

	/// en: 'Deletion request (web)'
	String get webTalebi => 'Deletion request (web)';

	/// en: 'Request by email'
	String get epostaTalebi => 'Request by email';

	/// en: 'Signing in…'
	String get giriliyor => 'Signing in…';

	/// en: 'Two-step verification'
	String get ikiAdim => 'Two-step verification';

	/// en: 'Two-step verification is on for your account. Enter the code from your authenticator app or a recovery code.'
	String get ikiAdimAciklama => 'Two-step verification is on for your account. Enter the code from your authenticator app or a recovery code.';

	/// en: 'Verification code'
	String get kod => 'Verification code';

	/// en: 'Enter the verification code.'
	String get koduYazin => 'Enter the verification code.';

	/// en: 'Verifying…'
	String get dogrulaniyor => 'Verifying…';

	/// en: 'Permanently delete account'
	String get kaliciBaslik => 'Permanently delete account';

	/// en: 'The account $hesap will be permanently deleted; you will not be able to sign in with it again.'
	String uyari({required Object hesap}) => 'The account ${hesap} will be permanently deleted; you will not be able to sign in with it again.';

	/// en: 'This cannot be undone.'
	String get geriAlinamaz => 'This cannot be undone.';

	/// en: 'To be deleted'
	String get silinecekler => 'To be deleted';

	/// en: 'All your notes on the Not server (not.tarus.tr) and on this device'
	String get notlar => 'All your notes on the Not server (not.tarus.tr) and on this device';

	/// en: 'Kept by the company'
	String get kalanlar => 'Kept by the company';

	/// en: 'These records will show “Deleted user” instead of your name.'
	String get silinmisKullanici => 'These records will show “Deleted user” instead of your name.';

	/// en: 'Permanently delete my account'
	String get dugme => 'Permanently delete my account';

	/// en: 'Deleting…'
	String get siliniyor => 'Deleting…';

	/// en: 'Permanently delete your account?'
	String get soru => 'Permanently delete your account?';

	/// en: 'Delete'
	String get sil => 'Delete';

	/// en: 'Your account has been deleted'
	String get silindi => 'Your account has been deleted';

	/// en: 'Your Pusula account was deleted and the notes on this device were removed. You can no longer sign in with this account.'
	String get silindiAciklama => 'Your Pusula account was deleted and the notes on this device were removed. You can no longer sign in with this account.';

	/// en: 'Your notes on the Not server could not be deleted. Write to $eposta to have them removed.'
	String notlarSilinemedi({required Object eposta}) => 'Your notes on the Not server could not be deleted. Write to ${eposta} to have them removed.';

	/// en: 'OK'
	String get tamam => 'OK';
}

// Path: tarus.hataBildirimi
class Translations$tarus$hataBildirimi$en {
	Translations$tarus$hataBildirimi$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Bug'
	String get turHata => 'Bug';

	/// en: 'Idea'
	String get turFikir => 'Idea';

	/// en: 'Other'
	String get turDiger => 'Other';

	/// en: 'Title'
	String get baslik => 'Title';

	/// en: 'What happened, in short?'
	String get baslikHata => 'What happened, in short?';

	/// en: 'Title of your suggestion'
	String get baslikFikir => 'Title of your suggestion';

	/// en: 'Short title'
	String get baslikGenel => 'Short title';

	/// en: 'Description: which screen, what were you doing?'
	String get aciklamaHata => 'Description: which screen, what were you doing?';

	/// en: 'Description'
	String get aciklama => 'Description';

	/// en: 'Describe it step by step'
	String get ornekHata => 'Describe it step by step';

	/// en: 'Describe your idea'
	String get ornekFikir => 'Describe your idea';

	/// en: 'Describe what happened'
	String get ornekGenel => 'Describe what happened';

	/// en: 'Screenshot (optional)'
	String get goruntu => 'Screenshot (optional)';

	/// en: 'Add image'
	String get goruntuEkle => 'Add image';

	/// en: 'Remove screenshot'
	String get goruntuKaldir => 'Remove screenshot';

	/// en: 'The image could not be added.'
	String get goruntuEklenemedi => 'The image could not be added.';

	/// en: 'The screenshot is too large (2 MB at most).'
	String get goruntuBuyuk => 'The screenshot is too large (2 MB at most).';

	/// en: 'Included with the report: $bilgi'
	String kayda({required Object bilgi}) => 'Included with the report: ${bilgi}';

	/// en: 'Screen: $ad'
	String ekran({required Object ad}) => 'Screen: ${ad}';

	/// en: 'Note editor'
	String get ekranDuzenleyici => 'Note editor';

	/// en: 'Sign in'
	String get ekranGiris => 'Sign in';

	/// en: 'Send'
	String get gonder => 'Send';

	/// en: 'Your bug report was sent.'
	String get hataGonderildi => 'Your bug report was sent.';

	/// en: 'Your suggestion was sent.'
	String get fikirGonderildi => 'Your suggestion was sent.';

	/// en: 'Your report was sent.'
	String get gonderildi => 'Your report was sent.';

	/// en: 'Connect with your Pusula sync token before reporting a problem.'
	String get onceBaglan => 'Connect with your Pusula sync token before reporting a problem.';

	/// en: 'Could not reach the server. Check your connection.'
	String get ulasilamadi => 'Could not reach the server. Check your connection.';

	/// en: 'The report could not be sent ($kod).'
	String gonderilemedi({required Object kod}) => 'The report could not be sent (${kod}).';
}

// Path: tarus.yetenek
class Translations$tarus$yetenek$en {
	Translations$tarus$yetenek$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pens and tools'
	String get kalemBaslik => 'Pens and tools';

	/// en: 'Fountain pen, ballpoint, pencil and highlighter; shape recognition, eraser, selection and laser pointer.'
	String get kalem => 'Fountain pen, ballpoint, pencil and highlighter; shape recognition, eraser, selection and laser pointer.';

	/// en: 'Pages and paper'
	String get sayfaBaslik => 'Pages and paper';

	/// en: 'Lined, grid and dotted paper; add, duplicate and reorder pages; write on images and PDFs.'
	String get sayfa => 'Lined, grid and dotted paper; add, duplicate and reorder pages; write on images and PDFs.';

	/// en: 'Folders'
	String get klasorBaslik => 'Folders';

	/// en: 'Organize, move and rename notes in folders; Overview shows what you opened last.'
	String get klasor => 'Organize, move and rename notes in folders; Overview shows what you opened last.';

	/// en: 'Sync with Pusula'
	String get esitlemeBaslik => 'Sync with Pusula';

	/// en: 'Sign in with your Pusula account and notes stay in sync across your devices and the web.'
	String get esitleme => 'Sign in with your Pusula account and notes stay in sync across your devices and the web.';

	/// en: 'Export'
	String get disaAktarBaslik => 'Export';

	/// en: 'Share notes as PDF, PNG or an archive (.sba).'
	String get disaAktar => 'Share notes as PDF, PNG or an archive (.sba).';
}

// Path: tarus.bos
class Translations$tarus$bos$en {
	Translations$tarus$bos$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No notes yet'
	String get hicNotYok => 'No notes yet';

	/// en: 'No notes in this folder yet'
	String get klasordeNotYok => 'No notes in this folder yet';

	/// en: 'Tap the + button below to create a new note.'
	String get yeniNotIcinArti => 'Tap the + button below to create a new note.';
}

// Path: tarus.hesap
class Translations$tarus$hesap$en {
	Translations$tarus$hesap$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pusula account'
	String get rozet => 'Pusula account';

	/// en: 'Tarus Identity & SSO Profile'
	String get kimlikProfili => 'Tarus Identity & SSO Profile';

	/// en: 'Sync and storage'
	String get esitlemeDepolama => 'Sync and storage';

	/// en: 'Sync now'
	String get simdiEsitle => 'Sync now';

	/// en: 'Send all notes to not.tarus.tr again'
	String get simdiEsitleAciklama => 'Send all notes to not.tarus.tr again';

	/// en: 'Web version'
	String get webSurumu => 'Web version';

	/// en: 'Support'
	String get destek => 'Support';

	/// en: 'Account'
	String get hesapBolumu => 'Account';

	/// en: 'App'
	String get uygulama => 'App';

	/// en: 'Installed version'
	String get yukluSurum => 'Installed version';

	/// en: 'Server'
	String get sunucu => 'Server';
}

// Path: tarus.ayar
class Translations$tarus$ayar$en {
	Translations$tarus$ayar$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sync'
	String get esitleme => 'Sync';

	/// en: 'Appearance'
	String get gorunum => 'Appearance';

	/// en: 'Theme'
	String get tema => 'Theme';

	/// en: 'Support'
	String get destek => 'Support';
}

// Path: tarus.temalar
class Translations$tarus$temalar$en {
	Translations$tarus$temalar$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$tarus$temalar$modern$en modern = Translations$tarus$temalar$modern$en.internal(_root);
	late final Translations$tarus$temalar$sage$en sage = Translations$tarus$temalar$sage$en.internal(_root);
	late final Translations$tarus$temalar$karanlik$en karanlik = Translations$tarus$temalar$karanlik$en.internal(_root);
	late final Translations$tarus$temalar$ocean$en ocean = Translations$tarus$temalar$ocean$en.internal(_root);
	late final Translations$tarus$temalar$sand$en sand = Translations$tarus$temalar$sand$en.internal(_root);
	late final Translations$tarus$temalar$sunset$en sunset = Translations$tarus$temalar$sunset$en.internal(_root);
	late final Translations$tarus$temalar$forest$en forest = Translations$tarus$temalar$forest$en.internal(_root);
	late final Translations$tarus$temalar$violet$en violet = Translations$tarus$temalar$violet$en.internal(_root);
}

// Path: tarus.giris
class Translations$tarus$giris$en {
	Translations$tarus$giris$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Handwriting & Sketch Notes'
	String get urunTanimi => 'Handwriting & Sketch Notes';

	/// en: 'Sign In'
	String get girisYapin => 'Sign In';

	/// en: 'Email'
	String get eposta => 'Email';

	/// en: 'name@company.com'
	String get epostaOrnek => 'name@company.com';

	/// en: 'Password'
	String get parola => 'Password';

	/// en: 'Enter your password'
	String get parolaOrnek => 'Enter your password';

	/// en: 'Remember me'
	String get beniHatirla => 'Remember me';

	/// en: 'Sign In'
	String get baglan => 'Sign In';

	/// en: 'Please fill in all fields.'
	String get alanlariDoldurun => 'Please fill in all fields.';

	/// en: 'Two-Step Verification'
	String get ikiAdimBaslik => 'Two-Step Verification';

	/// en: 'Enter the 6-digit code from your authenticator app, or a recovery code.'
	String get ikiAdimAciklama => 'Enter the 6-digit code from your authenticator app, or a recovery code.';

	/// en: 'Enter the verification code.'
	String get koduGirin => 'Enter the verification code.';

	/// en: 'Verify'
	String get dogrula => 'Verify';

	/// en: 'Go back'
	String get girisEkraninaDon => 'Go back';
}

// Path: tarus.cikis
class Translations$tarus$cikis$en {
	Translations$tarus$cikis$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Checking sync…'
	String get denetleniyor => 'Checking sync…';

	/// en: 'Sign out'
	String get baslik => 'Sign out';

	/// en: 'Are you sure you want to sign out? The notes on this device are deleted and stay on not.tarus.tr.'
	String get aciklama => 'Are you sure you want to sign out? The notes on this device are deleted and stay on not.tarus.tr.';

	/// en: 'Unsynced changes'
	String get esitlenmemisBaslik => 'Unsynced changes';

	/// en: '${n} notes have changes that are not synced to not.tarus.tr yet. If you log out now, these changes will be lost.'
	String esitlenmemisAciklama({required Object n}) => '${n} notes have changes that are not synced to not.tarus.tr yet. If you log out now, these changes will be lost.';

	/// en: 'Could not check sync'
	String get denetlenemediBaslik => 'Could not check sync';

	/// en: 'not.tarus.tr could not be reached, so it is unknown whether the notes on this device are synced. If you log out, the notes are deleted from this device and unsynced changes are lost.'
	String get denetlenemediAciklama => 'not.tarus.tr could not be reached, so it is unknown whether the notes on this device are synced. If you log out, the notes are deleted from this device and unsynced changes are lost.';

	/// en: 'Sync'
	String get esitle => 'Sync';

	/// en: 'Sign out anyway'
	String get yineDeCik => 'Sign out anyway';

	/// en: 'Sync started. You can log out again once it finishes.'
	String get esitlemeBasladi => 'Sync started. You can log out again once it finishes.';
}

// Path: tarus.esitleme
class Translations$tarus$esitleme$en {
	Translations$tarus$esitleme$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The server is not responding right now. Your notes are safe on this device; syncing will retry automatically.'
	String get gecici => 'The server is not responding right now. Your notes are safe on this device; syncing will retry automatically.';

	/// en: 'The server rejected the sync.'
	String get reddedildi => 'The server rejected the sync.';
}

// Path: tarus.proje
class Translations$tarus$proje$en {
	Translations$tarus$proje$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Link to project'
	String get bagla => 'Link to project';

	/// en: 'Pusula project'
	String get pusulaProjesi => 'Pusula project';

	/// en: 'Select project…'
	String get projeSecin => 'Select project…';

	/// en: 'Linked project'
	String get bagliProje => 'Linked project';

	/// en: 'Note linked to project: $proje'
	String baglandi({required Object proje}) => 'Note linked to project: ${proje}';

	/// en: 'Remove link'
	String get bagiKaldir => 'Remove link';

	/// en: 'Project link removed'
	String get bagiKaldirildi => 'Project link removed';

	/// en: 'Search Pusula…'
	String get aramaYerTutucu => 'Search Pusula…';

	/// en: 'Loading projects…'
	String get yukleniyor => 'Loading projects…';

	/// en: 'No projects found'
	String get bulunamadi => 'No projects found';
}

// Path: sentry.consent.description
class Translations$sentry$consent$description$en {
	Translations$sentry$consent$description$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Would you like to automatically report unexpected errors? This helps me identify and fix issues faster.'
	String get question => 'Would you like to automatically report unexpected errors? This helps me identify and fix issues faster.';

	/// en: 'The reports may contain information about the error and your device. I've made every effort to filter out personal data but some may remain.'
	String get scope => 'The reports may contain information about the error and your device. I\'ve made every effort to filter out personal data but some may remain.';

	/// en: 'If you grant consent, error reporting will be enabled after you restart the app.'
	String get currentlyOff => 'If you grant consent, error reporting will be enabled after you restart the app.';

	/// en: 'If you revoke consent, please restart the app to disable error reporting.'
	String get currentlyOn => 'If you revoke consent, please restart the app to disable error reporting.';

	/// en: 'Learn more in the ${link(privacy policy)}.'
	TextSpan learnMoreInPrivacyPolicy({required InlineSpanBuilder link}) => TextSpan(children: [
		const TextSpan(text: 'Learn more in the '),
		link('privacy policy'),
		const TextSpan(text: '.'),
	]);
}

// Path: sentry.consent.answers
class Translations$sentry$consent$answers$en {
	Translations$sentry$consent$answers$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Yes'
	String get yes => 'Yes';

	/// en: 'No'
	String get no => 'No';

	/// en: 'Ask me later'
	String get later => 'Ask me later';
}

// Path: settings.prefDescriptions.hideFingerDrawing
class Translations$settings$prefDescriptions$hideFingerDrawing$en {
	Translations$settings$prefDescriptions$hideFingerDrawing$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Prevents accidental toggling'
	String get shown => 'Prevents accidental toggling';

	/// en: 'Finger drawing is fixed as enabled'
	String get fixedOn => 'Finger drawing is fixed as enabled';

	/// en: 'Finger drawing is fixed as disabled'
	String get fixedOff => 'Finger drawing is fixed as disabled';
}

// Path: settings.prefDescriptions.sentry
class Translations$settings$prefDescriptions$sentry$en {
	Translations$settings$prefDescriptions$sentry$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Inactive'
	String get inactive => 'Inactive';

	/// en: 'Active until you restart the app'
	String get activeUntilRestart => 'Active until you restart the app';

	/// en: 'Inactive until you restart the app'
	String get inactiveUntilRestart => 'Inactive until you restart the app';
}

// Path: login.ncLoginStep.loginFlow
class Translations$login$ncLoginStep$loginFlow$en {
	Translations$login$ncLoginStep$loginFlow$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please authorize tarus Not to access your server account'
	String get pleaseAuthorize => 'Please authorize tarus Not to access your server account';

	/// en: 'Please follow the steps on the server page opened in your browser'
	String get followPrompts => 'Please follow the steps on the server page opened in your browser';

	/// en: 'Login page didn't open? Click here'
	String get browserDidntOpen => 'Login page didn\'t open? Click here';
}

// Path: editor.menu.boxFits
class Translations$editor$menu$boxFits$en {
	Translations$editor$menu$boxFits$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Stretch'
	String get fill => 'Stretch';

	/// en: 'Cover'
	String get cover => 'Cover';

	/// en: 'Contain'
	String get contain => 'Contain';
}

// Path: editor.menu.bgPatterns
class Translations$editor$menu$bgPatterns$en {
	Translations$editor$menu$bgPatterns$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Blank'
	String get none => 'Blank';

	/// en: 'College-ruled'
	String get college => 'College-ruled';

	/// en: 'College-ruled (Reverse)'
	String get collegeRtl => 'College-ruled (Reverse)';

	/// en: 'Lined'
	String get lined => 'Lined';

	/// en: 'Grid'
	String get grid => 'Grid';

	/// en: 'Dots'
	String get dots => 'Dots';

	/// en: 'Staffs'
	String get staffs => 'Staffs';

	/// en: 'Tablature'
	String get tablature => 'Tablature';

	/// en: 'Cornell'
	String get cornell => 'Cornell';
}

// Path: tarus.temalar.modern
class Translations$tarus$temalar$modern$en {
	Translations$tarus$temalar$modern$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Modern Light'
	String get ad => 'Modern Light';

	/// en: 'Light slate background + white cards.'
	String get aciklama => 'Light slate background + white cards.';
}

// Path: tarus.temalar.sage
class Translations$tarus$temalar$sage$en {
	Translations$tarus$temalar$sage$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sage'
	String get ad => 'Sage';

	/// en: 'Calm sage-green light surfaces.'
	String get aciklama => 'Calm sage-green light surfaces.';
}

// Path: tarus.temalar.karanlik
class Translations$tarus$temalar$karanlik$en {
	Translations$tarus$temalar$karanlik$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Dark'
	String get ad => 'Dark';

	/// en: 'Neutral black background + tan accent.'
	String get aciklama => 'Neutral black background + tan accent.';
}

// Path: tarus.temalar.ocean
class Translations$tarus$temalar$ocean$en {
	Translations$tarus$temalar$ocean$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Ocean'
	String get ad => 'Ocean';

	/// en: 'Deep ocean navy + sky blue.'
	String get aciklama => 'Deep ocean navy + sky blue.';
}

// Path: tarus.temalar.sand
class Translations$tarus$temalar$sand$en {
	Translations$tarus$temalar$sand$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Coffee'
	String get ad => 'Coffee';

	/// en: 'Warm paper beige + terracotta.'
	String get aciklama => 'Warm paper beige + terracotta.';
}

// Path: tarus.temalar.sunset
class Translations$tarus$temalar$sunset$en {
	Translations$tarus$temalar$sunset$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sunset'
	String get ad => 'Sunset';

	/// en: 'Charcoal red + flame orange.'
	String get aciklama => 'Charcoal red + flame orange.';
}

// Path: tarus.temalar.forest
class Translations$tarus$temalar$forest$en {
	Translations$tarus$temalar$forest$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Forest'
	String get ad => 'Forest';

	/// en: 'Deep forest green + emerald accent.'
	String get aciklama => 'Deep forest green + emerald accent.';
}

// Path: tarus.temalar.violet
class Translations$tarus$temalar$violet$en {
	Translations$tarus$temalar$violet$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Violet'
	String get ad => 'Violet';

	/// en: 'Night purple + fuchsia glow.'
	String get aciklama => 'Night purple + fuchsia glow.';
}
