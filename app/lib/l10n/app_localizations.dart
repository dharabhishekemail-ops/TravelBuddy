import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// App name. Keep as is in every language unless the store listing uses a local name.
  ///
  /// In en, this message translates to:
  /// **'TravelBuddy'**
  String get appTitle;

  /// CON-01: shown wherever the guide is introduced. Must make clear the guide is artificial intelligence.
  ///
  /// In en, this message translates to:
  /// **'Your guide is an AI companion, not a person.'**
  String get aiDisclosure;

  /// Shown in Settings for interface languages that no native speaker has reviewed yet.
  ///
  /// In en, this message translates to:
  /// **'This language was translated by AI and has not yet been reviewed by a native speaker.'**
  String get translationNotice;

  /// Bottom navigation tab: the AI guide's home screen. One short word.
  ///
  /// In en, this message translates to:
  /// **'Companion'**
  String get navCompanion;

  /// Bottom navigation tab: itinerary and map. One short word.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get navTrip;

  /// Bottom navigation tab: saved tickets and passes. One short word.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get navWallet;

  /// Bottom navigation tab: emergency numbers and help. One short word; must be instantly understood in an emergency.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get navHelp;

  /// Bottom navigation tab: pass, settings and coverage. One short word.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// Screen title: first-run welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get screenWelcome;

  /// Screen title: the AI guide.
  ///
  /// In en, this message translates to:
  /// **'Companion'**
  String get screenCompanion;

  /// Screen title: itinerary, routes and map.
  ///
  /// In en, this message translates to:
  /// **'Trip and map'**
  String get screenTripAndMap;

  /// Screen title and button: two-way interpretation with a local person.
  ///
  /// In en, this message translates to:
  /// **'Interpreter'**
  String get screenInterpreter;

  /// Screen title: saved tickets, passes and the camera scanner.
  ///
  /// In en, this message translates to:
  /// **'Wallet and scan'**
  String get screenWalletAndScan;

  /// Screen title: emergency help, trip alerts and medicine reminders.
  ///
  /// In en, this message translates to:
  /// **'Help and reminders'**
  String get screenHelpAndReminders;

  /// Screen title: the paid trip pass, usage and optional sponsored offers.
  ///
  /// In en, this message translates to:
  /// **'Pass and offers'**
  String get screenPassAndOffers;

  /// Screen title: app settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get screenSettings;

  /// One-line explanation under the Companion title.
  ///
  /// In en, this message translates to:
  /// **'Talk, interpret, scan or ask for help. Your active trip stays in view.'**
  String get purposeCompanion;

  /// One-line explanation under the Trip title.
  ///
  /// In en, this message translates to:
  /// **'Your itinerary, routes and the next step to take.'**
  String get purposeTrip;

  /// One-line explanation under the Interpreter title.
  ///
  /// In en, this message translates to:
  /// **'Speak with someone in their language, with both sides shown on screen.'**
  String get purposeInterpreter;

  /// One-line explanation under the Wallet title.
  ///
  /// In en, this message translates to:
  /// **'Tickets and passes, kept in their original form and ready offline.'**
  String get purposeWallet;

  /// One-line explanation under the Help title. SAF-01: help never needs a purchase.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers and help that work without a connection or a pass.'**
  String get purposeHelp;

  /// One-line explanation under the Pass and offers title.
  ///
  /// In en, this message translates to:
  /// **'Your trip pass, what you have used, and offers if you choose to see them.'**
  String get purposePass;

  /// Placeholder on screens whose features are not built yet.
  ///
  /// In en, this message translates to:
  /// **'This part arrives in a later test build.'**
  String get comingLater;

  /// Button on the Help screen that opens the list of countries with their emergency numbers.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers for any country'**
  String get helpFindNumbers;

  /// Title of the list of every country and territory with its coverage status.
  ///
  /// In en, this message translates to:
  /// **'Where TravelBuddy can help'**
  String get coverageTitle;

  /// Subtitle of the entry that opens the coverage list.
  ///
  /// In en, this message translates to:
  /// **'Every country and territory, with its coverage status'**
  String get coverageSubtitle;

  /// Hint text in the search box of the coverage list.
  ///
  /// In en, this message translates to:
  /// **'Search a country or territory'**
  String get coverageSearchHint;

  /// Summary line above the coverage list. date is an ISO date such as 2026-12-06.
  ///
  /// In en, this message translates to:
  /// **'{countries} countries and territories, {languages} languages. Data of {date}.'**
  String coverageSummary(int countries, int languages, String date);

  /// Error when the bundled coverage data cannot be loaded.
  ///
  /// In en, this message translates to:
  /// **'Coverage data could not be read.'**
  String get coverageLoadError;

  /// Coverage layer label: works from data and AI, not checked by a person for this place.
  ///
  /// In en, this message translates to:
  /// **'Available, not yet reviewed'**
  String get layerAvailable;

  /// Coverage layer label: a speaker of the local language checked the safety and purchase text.
  ///
  /// In en, this message translates to:
  /// **'Reviewed by a local speaker'**
  String get layerReviewed;

  /// Coverage layer label: a real traveler used the app there successfully.
  ///
  /// In en, this message translates to:
  /// **'Verified on a real trip'**
  String get layerVerified;

  /// Short badge for the available layer. One word if possible.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get chipAvailable;

  /// Short badge for the reviewed layer. One word if possible.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get chipReviewed;

  /// Short badge for the verified layer. One word if possible.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get chipVerified;

  /// Explanation of the available layer on a country card.
  ///
  /// In en, this message translates to:
  /// **'The app works here from public data and AI. Nobody has checked it for this place yet.'**
  String get layerAvailableExplain;

  /// Explanation of the reviewed layer on a country card.
  ///
  /// In en, this message translates to:
  /// **'A speaker of the local language has checked the emergency, purchase and safety information.'**
  String get layerReviewedExplain;

  /// Explanation of the verified layer on a country card.
  ///
  /// In en, this message translates to:
  /// **'A real traveler has used TravelBuddy here and the core journey worked.'**
  String get layerVerifiedExplain;

  /// Label on a country card: world region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get fieldRegion;

  /// Label on a country card: capital city.
  ///
  /// In en, this message translates to:
  /// **'Capital'**
  String get fieldCapital;

  /// Label on a country card: international telephone prefix such as +81.
  ///
  /// In en, this message translates to:
  /// **'Calling code'**
  String get fieldCallingCode;

  /// Label on a country card.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get fieldCurrency;

  /// Label on a country card.
  ///
  /// In en, this message translates to:
  /// **'Official languages'**
  String get fieldLanguages;

  /// Label on a country card.
  ///
  /// In en, this message translates to:
  /// **'Time zones'**
  String get fieldTimeZones;

  /// Section title on a country card.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers'**
  String get emergencyTitle;

  /// Label for a single number that reaches police, ambulance and fire.
  ///
  /// In en, this message translates to:
  /// **'All services'**
  String get emergencyAllServices;

  /// Emergency service label.
  ///
  /// In en, this message translates to:
  /// **'Police'**
  String get emergencyPolice;

  /// Emergency service label.
  ///
  /// In en, this message translates to:
  /// **'Ambulance'**
  String get emergencyAmbulance;

  /// Emergency service label: fire brigade.
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get emergencyFire;

  /// Label for extra information about emergency numbers.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get emergencyNotes;

  /// Shown when no emergency number is known. Must not suggest any number.
  ///
  /// In en, this message translates to:
  /// **'Unknown for this territory. Ask locally or check with the operator before you need it.'**
  String get emergencyUnknown;

  /// Status line under emergency numbers that a local speaker has verified.
  ///
  /// In en, this message translates to:
  /// **'Checked against the official source.'**
  String get emergencyReviewed;

  /// Status line under emergency numbers that nobody has verified yet. date is an ISO date.
  ///
  /// In en, this message translates to:
  /// **'Taken from a public source on {date}; not yet checked by a local speaker.'**
  String emergencyUnreviewed(String date);

  /// Button that opens the phone dialer with the number filled in. The user still presses call.
  ///
  /// In en, this message translates to:
  /// **'Call {number}'**
  String emergencyCall(String number);

  /// Section title on a country card.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get availabilityTitle;

  /// Store name; keep the brand name.
  ///
  /// In en, this message translates to:
  /// **'Apple App Store'**
  String get storeApple;

  /// Store name; keep the brand name.
  ///
  /// In en, this message translates to:
  /// **'Google Play'**
  String get storeGoogle;

  /// Label: whether public transport routing is available in this country.
  ///
  /// In en, this message translates to:
  /// **'Public transport routes'**
  String get transitRouting;

  /// Value shown when a fact is not known. Lower case if the language allows.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get valueUnknown;

  /// Value: yes.
  ///
  /// In en, this message translates to:
  /// **'yes'**
  String get valueYes;

  /// Value: no.
  ///
  /// In en, this message translates to:
  /// **'no'**
  String get valueNo;

  /// Value: none, for example a territory without a capital.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get valueNone;

  /// Value: available in part of the country only.
  ///
  /// In en, this message translates to:
  /// **'partial'**
  String get valuePartial;

  /// Value: available with significant limits.
  ///
  /// In en, this message translates to:
  /// **'limited'**
  String get valueLimited;

  /// Settings: the language of the app's screens (not the language the guide speaks).
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get settingsLanguage;

  /// Settings option: follow the phone's language.
  ///
  /// In en, this message translates to:
  /// **'Same as the phone'**
  String get settingsLanguageSystem;

  /// Settings: light or dark colours.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsTheme;

  /// Appearance option: follow the phone's setting.
  ///
  /// In en, this message translates to:
  /// **'Same as the phone'**
  String get themeSystem;

  /// Appearance option.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Appearance option.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Settings: makes all text larger, on top of the phone's own setting.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get settingsTextSize;

  /// Text size as a percentage, for example 130%.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String textSizeValue(int percent);

  /// Settings switch: fewer animations.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsReduceMotion;

  /// Explanation under the Reduce motion switch.
  ///
  /// In en, this message translates to:
  /// **'Fewer animations. The guide\'s face stays still.'**
  String get settingsReduceMotionHint;

  /// Settings entry: version, licences and data sources.
  ///
  /// In en, this message translates to:
  /// **'About and data sources'**
  String get settingsAbout;

  /// App version line.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String aboutVersion(String version);

  /// Licence attribution for bundled data. Keep the licence names and project names unchanged.
  ///
  /// In en, this message translates to:
  /// **'Country data adapted from mledoze/countries (Open Database License). Emergency numbers adapted from Wikipedia (CC BY-SA 4.0). Time zones from the IANA Time Zone Database.'**
  String get aboutData;

  /// Button that opens the list of open-source software licences.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get aboutLicences;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'pt',
    'ru',
    'th',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
