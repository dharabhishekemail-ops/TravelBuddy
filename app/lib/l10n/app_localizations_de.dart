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

  @override
  String get welcomeHeadline => 'Dein Freund vor Ort, wohin du auch reist';

  @override
  String get welcomeStart => 'Reise starten';

  @override
  String get welcomeLater => 'Erst mal umsehen';

  @override
  String get tripEmptyTitle => 'Noch keine Reise';

  @override
  String get tripEmptyBody =>
      'Sag TravelBuddy, wohin du reist. Dein Standort wird nicht benötigt.';

  @override
  String get tripNew => 'Neue Reise';

  @override
  String get tripEdit => 'Reise bearbeiten';

  @override
  String get tripDestination => 'Reiseziel';

  @override
  String get tripDestinationPick => 'Land oder Gebiet wählen';

  @override
  String get tripPlace => 'Erster Ort, an dem du bist';

  @override
  String get tripPlaceHint =>
      'Stadt, Viertel oder Adresse, zum Beispiel Asakusa';

  @override
  String get tripDates => 'Reisedaten';

  @override
  String get tripDatesNotSet => 'Noch keine Daten';

  @override
  String tripDatesRange(String start, String end) {
    return '$start bis $end';
  }

  @override
  String get tripChooseDates => 'Daten wählen';

  @override
  String get tripClearDates => 'Daten löschen';

  @override
  String get tripTravelers => 'Wer reist mit';

  @override
  String get tripReplyLanguage => 'Der Guide spricht mit dir auf';

  @override
  String get tripLocalLanguage => 'Dolmetschen mit Einheimischen auf';

  @override
  String get languageSameAsApp => 'Wie die App';

  @override
  String get tripSave => 'Reise speichern';

  @override
  String get tripDelete => 'Reise löschen';

  @override
  String tripDeleteConfirm(String title) {
    return '$title löschen? Die Reisenden bleiben gespeichert.';
  }

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get actionSave => 'Speichern';

  @override
  String get tripActive => 'Aktuelle Reise';

  @override
  String get tripMakeActive => 'Zur aktuellen Reise machen';

  @override
  String get tripOtherTrips => 'Weitere Reisen';

  @override
  String get tripNeedsDestination => 'Wähle zuerst ein Reiseziel.';

  @override
  String tripOverlapWarning(String title) {
    return 'Diese Daten überschneiden sich mit $title. Prüfe, ob du die richtige Reise geöffnet hast.';
  }

  @override
  String get tripDataRecovered =>
      'Gespeicherte Reisen konnten nicht gelesen werden und wurden auf diesem Telefon beiseitegelegt. Du kannst eine neue Reise starten.';

  @override
  String get travelerAdd => 'Reisende Person hinzufügen';

  @override
  String get travelerName => 'Name';

  @override
  String get travelerLabel => 'Zusatz (optional)';

  @override
  String get travelerLabelHint => 'Zum Beispiel Mama oder ein Nachname';

  @override
  String travelerDuplicate(String name) {
    return 'Jemand namens $name ist schon gespeichert. Füge einen Zusatz hinzu, damit die Tickets nie verwechselt werden.';
  }

  @override
  String get travelerStepFree => 'Braucht stufenlose Wege';

  @override
  String get travelerYou => 'Du';

  @override
  String companionActiveTrip(String title) {
    return 'Aktuelle Reise: $title';
  }

  @override
  String get companionNoTrip =>
      'Keine aktuelle Reise. Wähle oder starte eine unter Reise.';

  @override
  String get factLive => 'Live';

  @override
  String get factScheduled => 'Laut Fahrplan';

  @override
  String get factCached => 'Zuletzt bekannt';

  @override
  String get factEstimated => 'Schätzung';

  @override
  String get factUnknown => 'Unbekannt';

  @override
  String factCheckedAt(String time) {
    return 'geprüft um $time';
  }

  @override
  String factSource(String name) {
    return 'Quelle: $name';
  }

  @override
  String get factLiveUnavailable => 'Live-Status nicht verfügbar';
}
