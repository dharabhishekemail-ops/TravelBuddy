// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'Dein Guide ist ein KI-Begleiter, kein Mensch.';

  @override
  String get translationNotice =>
      'Diese Sprache wurde von einer KI übersetzt und noch nicht von Muttersprachlern geprüft.';

  @override
  String get navCompanion => 'Guide';

  @override
  String get navTrip => 'Reise';

  @override
  String get navWallet => 'Wallet';

  @override
  String get navHelp => 'Hilfe';

  @override
  String get navMore => 'Mehr';

  @override
  String get screenWelcome => 'Willkommen';

  @override
  String get screenCompanion => 'Guide';

  @override
  String get screenTripAndMap => 'Reise und Karte';

  @override
  String get screenInterpreter => 'Dolmetscher';

  @override
  String get screenWalletAndScan => 'Wallet und Scan';

  @override
  String get screenHelpAndReminders => 'Hilfe und Erinnerungen';

  @override
  String get screenPassAndOffers => 'Pass und Angebote';

  @override
  String get screenSettings => 'Einstellungen';

  @override
  String get purposeCompanion =>
      'Sprechen, dolmetschen, scannen oder um Hilfe bitten. Deine aktuelle Reise bleibt im Blick.';

  @override
  String get purposeTrip =>
      'Dein Reiseplan, deine Routen und der nächste Schritt.';

  @override
  String get purposeInterpreter =>
      'Sprich mit jemandem in seiner Sprache, beide Seiten auf dem Bildschirm.';

  @override
  String get purposeWallet =>
      'Tickets und Pässe im Original gespeichert und offline bereit.';

  @override
  String get purposeHelp =>
      'Notrufnummern und Hilfe, die ohne Verbindung und ohne Pass funktionieren.';

  @override
  String get purposePass =>
      'Dein Reisepass, dein Verbrauch und Angebote, wenn du sie sehen möchtest.';

  @override
  String get comingLater => 'Dieser Teil kommt in einer späteren Testversion.';

  @override
  String get helpFindNumbers => 'Notrufnummern für jedes Land';

  @override
  String get coverageTitle => 'Wo TravelBuddy helfen kann';

  @override
  String get coverageSubtitle =>
      'Jedes Land und Gebiet mit seinem Abdeckungsstatus';

  @override
  String get coverageSearchHint => 'Land oder Gebiet suchen';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString Länder und Gebiete, $languagesString Sprachen. Daten vom $date.';
  }

  @override
  String get coverageLoadError =>
      'Die Abdeckungsdaten konnten nicht gelesen werden.';

  @override
  String get layerAvailable => 'Verfügbar, noch nicht geprüft';

  @override
  String get layerReviewed => 'Von Einheimischen geprüft';

  @override
  String get layerVerified => 'Auf einer echten Reise bestätigt';

  @override
  String get chipAvailable => 'Verfügbar';

  @override
  String get chipReviewed => 'Geprüft';

  @override
  String get chipVerified => 'Bestätigt';

  @override
  String get layerAvailableExplain =>
      'Die App funktioniert hier mit öffentlichen Daten und KI. Für diesen Ort hat sie noch niemand geprüft.';

  @override
  String get layerReviewedExplain =>
      'Eine Person, die die Landessprache spricht, hat Notfall-, Kauf- und Sicherheitsinformationen geprüft.';

  @override
  String get layerVerifiedExplain =>
      'Eine echte reisende Person hat TravelBuddy hier genutzt, und der Kernablauf hat funktioniert.';

  @override
  String get fieldRegion => 'Weltregion';

  @override
  String get fieldCapital => 'Hauptstadt';

  @override
  String get fieldCallingCode => 'Ländervorwahl';

  @override
  String get fieldCurrency => 'Währung';

  @override
  String get fieldLanguages => 'Amtssprachen';

  @override
  String get fieldTimeZones => 'Zeitzonen';

  @override
  String get emergencyTitle => 'Notrufnummern';

  @override
  String get emergencyAllServices => 'Alle Dienste';

  @override
  String get emergencyPolice => 'Polizei';

  @override
  String get emergencyAmbulance => 'Rettungsdienst';

  @override
  String get emergencyFire => 'Feuerwehr';

  @override
  String get emergencyNotes => 'Hinweise';

  @override
  String get emergencyUnknown =>
      'Für dieses Gebiet unbekannt. Frag vor Ort oder beim Netzbetreiber nach, bevor du sie brauchst.';

  @override
  String get emergencyReviewed => 'Mit der offiziellen Quelle abgeglichen.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Am $date aus einer öffentlichen Quelle übernommen; noch nicht von Einheimischen geprüft.';
  }

  @override
  String emergencyCall(String number) {
    return '$number anrufen';
  }

  @override
  String get availabilityTitle => 'Verfügbarkeit';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'ÖPNV-Routen';

  @override
  String get valueUnknown => 'unbekannt';

  @override
  String get valueYes => 'ja';

  @override
  String get valueNo => 'nein';

  @override
  String get valueNone => 'keine';

  @override
  String get valuePartial => 'teilweise';

  @override
  String get valueLimited => 'eingeschränkt';

  @override
  String get settingsLanguage => 'App-Sprache';

  @override
  String get settingsLanguageSystem => 'Wie das Telefon';

  @override
  String get settingsTheme => 'Erscheinungsbild';

  @override
  String get themeSystem => 'Wie das Telefon';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get settingsTextSize => 'Textgröße';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Bewegung reduzieren';

  @override
  String get settingsReduceMotionHint =>
      'Weniger Animationen. Das Gesicht des Guides bleibt still.';

  @override
  String get settingsAbout => 'Info und Datenquellen';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutData =>
      'Länderdaten nach mledoze/countries (Open Database License). Notrufnummern nach Wikipedia (CC BY-SA 4.0). Zeitzonen aus der IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Open-Source-Lizenzen';
}
