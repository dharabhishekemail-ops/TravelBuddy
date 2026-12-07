// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'Your guide is an AI companion, not a person.';

  @override
  String get translationNotice =>
      'This language was translated by AI and has not yet been reviewed by a native speaker.';

  @override
  String get navCompanion => 'Companion';

  @override
  String get navTrip => 'Trip';

  @override
  String get navWallet => 'Wallet';

  @override
  String get navHelp => 'Help';

  @override
  String get navMore => 'More';

  @override
  String get screenWelcome => 'Welcome';

  @override
  String get screenCompanion => 'Companion';

  @override
  String get screenTripAndMap => 'Trip and map';

  @override
  String get screenInterpreter => 'Interpreter';

  @override
  String get screenWalletAndScan => 'Wallet and scan';

  @override
  String get screenHelpAndReminders => 'Help and reminders';

  @override
  String get screenPassAndOffers => 'Pass and offers';

  @override
  String get screenSettings => 'Settings';

  @override
  String get purposeCompanion =>
      'Talk, interpret, scan or ask for help. Your active trip stays in view.';

  @override
  String get purposeTrip => 'Your itinerary, routes and the next step to take.';

  @override
  String get purposeInterpreter =>
      'Speak with someone in their language, with both sides shown on screen.';

  @override
  String get purposeWallet =>
      'Tickets and passes, kept in their original form and ready offline.';

  @override
  String get purposeHelp =>
      'Emergency numbers and help that work without a connection or a pass.';

  @override
  String get purposePass =>
      'Your trip pass, what you have used, and offers if you choose to see them.';

  @override
  String get comingLater => 'This part arrives in a later test build.';

  @override
  String get helpFindNumbers => 'Emergency numbers for any country';

  @override
  String get coverageTitle => 'Where TravelBuddy can help';

  @override
  String get coverageSubtitle =>
      'Every country and territory, with its coverage status';

  @override
  String get coverageSearchHint => 'Search a country or territory';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString countries and territories, $languagesString languages. Data of $date.';
  }

  @override
  String get coverageLoadError => 'Coverage data could not be read.';

  @override
  String get layerAvailable => 'Available, not yet reviewed';

  @override
  String get layerReviewed => 'Reviewed by a local speaker';

  @override
  String get layerVerified => 'Verified on a real trip';

  @override
  String get chipAvailable => 'Available';

  @override
  String get chipReviewed => 'Reviewed';

  @override
  String get chipVerified => 'Verified';

  @override
  String get layerAvailableExplain =>
      'The app works here from public data and AI. Nobody has checked it for this place yet.';

  @override
  String get layerReviewedExplain =>
      'A speaker of the local language has checked the emergency, purchase and safety information.';

  @override
  String get layerVerifiedExplain =>
      'A real traveler has used TravelBuddy here and the core journey worked.';

  @override
  String get fieldRegion => 'Region';

  @override
  String get fieldCapital => 'Capital';

  @override
  String get fieldCallingCode => 'Calling code';

  @override
  String get fieldCurrency => 'Currency';

  @override
  String get fieldLanguages => 'Official languages';

  @override
  String get fieldTimeZones => 'Time zones';

  @override
  String get emergencyTitle => 'Emergency numbers';

  @override
  String get emergencyAllServices => 'All services';

  @override
  String get emergencyPolice => 'Police';

  @override
  String get emergencyAmbulance => 'Ambulance';

  @override
  String get emergencyFire => 'Fire';

  @override
  String get emergencyNotes => 'Notes';

  @override
  String get emergencyUnknown =>
      'Unknown for this territory. Ask locally or check with the operator before you need it.';

  @override
  String get emergencyReviewed => 'Checked against the official source.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Taken from a public source on $date; not yet checked by a local speaker.';
  }

  @override
  String emergencyCall(String number) {
    return 'Call $number';
  }

  @override
  String get availabilityTitle => 'Availability';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Public transport routes';

  @override
  String get valueUnknown => 'unknown';

  @override
  String get valueYes => 'yes';

  @override
  String get valueNo => 'no';

  @override
  String get valueNone => 'none';

  @override
  String get valuePartial => 'partial';

  @override
  String get valueLimited => 'limited';

  @override
  String get settingsLanguage => 'App language';

  @override
  String get settingsLanguageSystem => 'Same as the phone';

  @override
  String get settingsTheme => 'Appearance';

  @override
  String get themeSystem => 'Same as the phone';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsTextSize => 'Text size';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Reduce motion';

  @override
  String get settingsReduceMotionHint =>
      'Fewer animations. The guide\'s face stays still.';

  @override
  String get settingsAbout => 'About and data sources';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutData =>
      'Country data adapted from mledoze/countries (Open Database License). Emergency numbers adapted from Wikipedia (CC BY-SA 4.0). Time zones from the IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Open-source licences';
}
