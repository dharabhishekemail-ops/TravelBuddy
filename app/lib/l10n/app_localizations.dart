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

  /// Welcome screen headline.
  ///
  /// In en, this message translates to:
  /// **'Your local friend wherever you travel'**
  String get welcomeHeadline;

  /// Welcome screen main button.
  ///
  /// In en, this message translates to:
  /// **'Start a trip'**
  String get welcomeStart;

  /// Welcome screen second button: skip to the app without creating a trip.
  ///
  /// In en, this message translates to:
  /// **'Look around first'**
  String get welcomeLater;

  /// Trip tab when no trip exists.
  ///
  /// In en, this message translates to:
  /// **'No trip yet'**
  String get tripEmptyTitle;

  /// Trip tab empty state. ACC-01, ACC-03: location is optional.
  ///
  /// In en, this message translates to:
  /// **'Tell TravelBuddy where you are going. It does not need your location.'**
  String get tripEmptyBody;

  /// Button and screen title: create a trip.
  ///
  /// In en, this message translates to:
  /// **'New trip'**
  String get tripNew;

  /// Button and screen title: change a trip.
  ///
  /// In en, this message translates to:
  /// **'Edit trip'**
  String get tripEdit;

  /// Form label: the country or territory of the trip.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get tripDestination;

  /// Button that opens the destination list.
  ///
  /// In en, this message translates to:
  /// **'Choose a country or territory'**
  String get tripDestinationPick;

  /// Form label: a city, area or address typed by the traveler.
  ///
  /// In en, this message translates to:
  /// **'First place you will be'**
  String get tripPlace;

  /// Hint in the place field. Asakusa is a district of Tokyo; keep the example.
  ///
  /// In en, this message translates to:
  /// **'A city, area or address, for example Asakusa'**
  String get tripPlaceHint;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Travel dates'**
  String get tripDates;

  /// Shown when the trip has no dates.
  ///
  /// In en, this message translates to:
  /// **'Dates not set yet'**
  String get tripDatesNotSet;

  /// A date range, for example 1 Apr 2027 to 10 Apr 2027.
  ///
  /// In en, this message translates to:
  /// **'{start} to {end}'**
  String tripDatesRange(String start, String end);

  /// Button that opens the date range picker.
  ///
  /// In en, this message translates to:
  /// **'Choose dates'**
  String get tripChooseDates;

  /// Button that removes the trip's dates.
  ///
  /// In en, this message translates to:
  /// **'Clear dates'**
  String get tripClearDates;

  /// Form label: the people on this trip.
  ///
  /// In en, this message translates to:
  /// **'Who is travelling'**
  String get tripTravelers;

  /// Form label: the language the AI guide uses with the traveler (not the app's screens).
  ///
  /// In en, this message translates to:
  /// **'The guide speaks to you in'**
  String get tripReplyLanguage;

  /// Form label: the language used to speak with local people.
  ///
  /// In en, this message translates to:
  /// **'Interpret with locals in'**
  String get tripLocalLanguage;

  /// Option: use the app's language.
  ///
  /// In en, this message translates to:
  /// **'Same as the app'**
  String get languageSameAsApp;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Save trip'**
  String get tripSave;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Delete trip'**
  String get tripDelete;

  /// Confirmation dialog text.
  ///
  /// In en, this message translates to:
  /// **'Delete {title}? The travelers stay saved.'**
  String tripDeleteConfirm(String title);

  /// Dialog button.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// Dialog button.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// Dialog button.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// Label on the trip the app is currently helping with.
  ///
  /// In en, this message translates to:
  /// **'Active trip'**
  String get tripActive;

  /// Action on another trip in the list. ACC-05: the traveler chooses explicitly.
  ///
  /// In en, this message translates to:
  /// **'Make this the active trip'**
  String get tripMakeActive;

  /// Section title.
  ///
  /// In en, this message translates to:
  /// **'Other trips'**
  String get tripOtherTrips;

  /// Validation message when saving without a destination.
  ///
  /// In en, this message translates to:
  /// **'Choose a destination first.'**
  String get tripNeedsDestination;

  /// Warning when two trips share days. ACC-05.
  ///
  /// In en, this message translates to:
  /// **'These dates overlap with {title}. Check you opened the right trip.'**
  String tripOverlapWarning(String title);

  /// Shown when stored trip data was partly or wholly unreadable. Nothing was deleted or sent anywhere.
  ///
  /// In en, this message translates to:
  /// **'Some saved trips could not be read and were set aside on this phone. Check your trips and add any that are missing.'**
  String get tripDataRecovered;

  /// Button and dialog title.
  ///
  /// In en, this message translates to:
  /// **'Add a traveler'**
  String get travelerAdd;

  /// Form label: a traveler's name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get travelerName;

  /// Form label: a word that tells two people with the same name apart.
  ///
  /// In en, this message translates to:
  /// **'Label (optional)'**
  String get travelerLabel;

  /// Hint for the label field.
  ///
  /// In en, this message translates to:
  /// **'For example Mum, or a surname'**
  String get travelerLabelHint;

  /// Validation message. ACC-05.
  ///
  /// In en, this message translates to:
  /// **'Someone called {name} is already saved. Add a label so their tickets are never mixed up.'**
  String travelerDuplicate(String name);

  /// Switch: routes for this traveler avoid stairs.
  ///
  /// In en, this message translates to:
  /// **'Needs step-free routes'**
  String get travelerStepFree;

  /// The phone's owner in the list of travelers.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get travelerYou;

  /// Line on the Companion screen.
  ///
  /// In en, this message translates to:
  /// **'Active trip: {title}'**
  String companionActiveTrip(String title);

  /// Line on the Companion screen when no trip is active.
  ///
  /// In en, this message translates to:
  /// **'No active trip. Choose or start one in Trip.'**
  String get companionNoTrip;

  /// Status badge: from a real-time feed, still valid.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get factLive;

  /// Status badge: from a published timetable, not real time.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get factScheduled;

  /// Status badge: the last value received; it may have changed since.
  ///
  /// In en, this message translates to:
  /// **'Last known'**
  String get factCached;

  /// Status badge: a prediction, such as a queue or walking time.
  ///
  /// In en, this message translates to:
  /// **'Estimate'**
  String get factEstimated;

  /// Status badge: the app does not know this.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get factUnknown;

  /// When the value was received, for example 'checked 10:42'.
  ///
  /// In en, this message translates to:
  /// **'checked {time}'**
  String factCheckedAt(String time);

  /// Who provided the value, for example 'Source: JR Central'.
  ///
  /// In en, this message translates to:
  /// **'Source: {name}'**
  String factSource(String name);

  /// Shown when a live update has expired. The traveler must not rely on it.
  ///
  /// In en, this message translates to:
  /// **'Live status unavailable'**
  String get factLiveUnavailable;

  /// Screen title and Help entry.
  ///
  /// In en, this message translates to:
  /// **'Medicine reminders'**
  String get medTitle;

  /// Subtitle of the Help entry.
  ///
  /// In en, this message translates to:
  /// **'Your own schedule, reminded on time, even offline'**
  String get medSubtitle;

  /// Shown on the list. MED-01: the app never creates dosing instructions. Keep the meaning exact.
  ///
  /// In en, this message translates to:
  /// **'Reminders follow the schedule you enter. TravelBuddy does not give medical advice. Ask a doctor or pharmacist before changing a schedule.'**
  String get medNotAdvice;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Add a medicine reminder'**
  String get medAdd;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No medicine reminders yet.'**
  String get medEmpty;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Medicine name, exactly as on the package'**
  String get medLabel;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Instructions from your doctor or pharmacist'**
  String get medInstructions;

  /// Hint under the instructions field.
  ///
  /// In en, this message translates to:
  /// **'Kept exactly as you type them; the app never changes them'**
  String get medInstructionsHint;

  /// Form label: the times of day for this medicine.
  ///
  /// In en, this message translates to:
  /// **'Times'**
  String get medTimes;

  /// Button that opens a time picker.
  ///
  /// In en, this message translates to:
  /// **'Add a time'**
  String get medAddTime;

  /// Form label, for example Asia/Kolkata.
  ///
  /// In en, this message translates to:
  /// **'Time zone of these times'**
  String get medZone;

  /// Validation message.
  ///
  /// In en, this message translates to:
  /// **'Choose a time zone from the list.'**
  String get medZoneInvalid;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Use this phone\'s time zone'**
  String get medUsePhoneZone;

  /// Validation message.
  ///
  /// In en, this message translates to:
  /// **'Add at least one time.'**
  String get medNeedTime;

  /// Validation message.
  ///
  /// In en, this message translates to:
  /// **'Enter the medicine name.'**
  String get medNeedLabel;

  /// Warning when two medicine names are similar. MED-01.
  ///
  /// In en, this message translates to:
  /// **'This looks like {label}, which is already saved. Check both before you confirm.'**
  String medSimilar(String label);

  /// Switch. MED-02: only a schedule supplied by the traveler's doctor or pharmacist.
  ///
  /// In en, this message translates to:
  /// **'Use a different schedule during the trip'**
  String get medReplacement;

  /// Hint under the switch.
  ///
  /// In en, this message translates to:
  /// **'Only if your doctor or pharmacist gave you one for this trip.'**
  String get medReplacementHint;

  /// Screen title and button: read back before reminders start.
  ///
  /// In en, this message translates to:
  /// **'Check and confirm'**
  String get medReview;

  /// Text at the top of the read-back screen.
  ///
  /// In en, this message translates to:
  /// **'Read this back carefully. Reminders start only after you confirm.'**
  String get medReviewIntro;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Confirm and turn on reminders'**
  String get medConfirm;

  /// Button: go back and edit.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get medChange;

  /// Status of a plan that is saved but not confirmed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed: no reminders'**
  String get medDraft;

  /// Status of a confirmed plan.
  ///
  /// In en, this message translates to:
  /// **'Reminders on'**
  String get medOn;

  /// Shown when the replacement schedule is active.
  ///
  /// In en, this message translates to:
  /// **'Using your trip schedule'**
  String get medTripScheduleActive;

  /// Section title: doses from the last 24 hours (missed, snoozed, taken) and the next 24 hours.
  ///
  /// In en, this message translates to:
  /// **'Last and next 24 hours'**
  String get medToday;

  /// Destination-time preview, for example 'That is 11:30 in Japan'.
  ///
  /// In en, this message translates to:
  /// **'That is {time} in {place}'**
  String medPreview(String time, String place);

  /// Destination-time preview when the date moves forward.
  ///
  /// In en, this message translates to:
  /// **'That is {time} the next day in {place}'**
  String medPreviewNextDay(String time, String place);

  /// Destination-time preview when the date moves back.
  ///
  /// In en, this message translates to:
  /// **'That is {time} the day before in {place}'**
  String medPreviewPrevDay(String time, String place);

  /// Dose status.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get medStatusUpcoming;

  /// Dose status.
  ///
  /// In en, this message translates to:
  /// **'Due now'**
  String get medStatusDue;

  /// Dose status.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get medStatusSnoozed;

  /// Dose status: the traveler marked it taken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get medStatusTaken;

  /// Dose status. MED-05: a dismissal is never a taken dose.
  ///
  /// In en, this message translates to:
  /// **'Dismissed, not marked as taken'**
  String get medStatusDismissed;

  /// Dose status. MED-03: no advice on whether to take it.
  ///
  /// In en, this message translates to:
  /// **'Missed. Check your plan or ask a professional before taking a late dose.'**
  String get medStatusMissed;

  /// Button: I took this dose.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get medTaken;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Snooze 10 min'**
  String get medSnooze;

  /// Button: close the reminder without marking it taken.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get medDismiss;

  /// Switch, off by default. MED-04.
  ///
  /// In en, this message translates to:
  /// **'Show medicine names in notifications'**
  String get medShowNames;

  /// Explanation under the switch.
  ///
  /// In en, this message translates to:
  /// **'When off, the lock screen only says it is time for your routine.'**
  String get medShowNamesHint;

  /// Shown when a dose time fell into a daylight-saving gap.
  ///
  /// In en, this message translates to:
  /// **'Moved by a clock change'**
  String get medClockChange;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Delete reminder'**
  String get medDelete;

  /// Confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete {label} and its history?'**
  String medDeleteConfirm(String label);

  /// Phone notification title. MED-04: must not mention medicine.
  ///
  /// In en, this message translates to:
  /// **'Routine reminder'**
  String get notifGenericTitle;

  /// Phone notification text. MED-04: must not mention medicine.
  ///
  /// In en, this message translates to:
  /// **'It is time for your routine.'**
  String get notifGenericBody;

  /// Notification title when the traveler chose to show names. label is the medicine name.
  ///
  /// In en, this message translates to:
  /// **'Time for {label}'**
  String notifNamedTitle(String label);

  /// Shown when the phone blocks notifications. MED-05.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for TravelBuddy, so reminders appear only inside this app. You can allow them in the phone\'s settings.'**
  String get medDeliveryOff;

  /// Shown on Android when exact alarms are not allowed. MED-05.
  ///
  /// In en, this message translates to:
  /// **'This phone may deliver reminders a few minutes late. Allow alarms and reminders for TravelBuddy in the phone\'s settings for on-time reminders.'**
  String get medDeliveryLate;

  /// Shown before notification permission has been requested. ACC-03.
  ///
  /// In en, this message translates to:
  /// **'Reminders will ask to send notifications when you confirm a plan.'**
  String get medDeliveryNotAsked;

  /// Shown when stored data was partly unreadable. Nothing was sent anywhere.
  ///
  /// In en, this message translates to:
  /// **'Some saved medicine reminders could not be read and were set aside on this phone. Check your list and add any that are missing.'**
  String get medRecovered;

  /// Section title on the read-back screen.
  ///
  /// In en, this message translates to:
  /// **'Next doses after you confirm'**
  String get medNextDoses;

  /// Read-back line, for example 'Last marked as taken: 8 Dec, 08:02'.
  ///
  /// In en, this message translates to:
  /// **'Last marked as taken: {when}'**
  String medLastTaken(String when);

  /// Warning on the read-back when a new schedule's first dose is within a day of the last dose marked taken. Must not tell the traveler whether to take it.
  ///
  /// In en, this message translates to:
  /// **'You marked a dose as taken {when}. Check your doctor\'s or pharmacist\'s plan before you take the first dose of this schedule.'**
  String medSwitchWarning(String when);

  /// Shown on the medicine list. date is a date such as 22 Dec 2026.
  ///
  /// In en, this message translates to:
  /// **'Phone reminders are set until {date}. Opening TravelBuddy before then sets the next ones.'**
  String medScheduledUntil(String date);

  /// Plan status when the phone has no reminders set (notifications off or not yet scheduled). Must not claim reminders are on.
  ///
  /// In en, this message translates to:
  /// **'Confirmed: reminders show only inside the app'**
  String get medConfirmedInAppOnly;

  /// Button on a notice about unreadable saved data: permanently deletes the copy that was set aside on this phone.
  ///
  /// In en, this message translates to:
  /// **'Delete the set-aside copy'**
  String get setAsideDelete;

  /// Shown when a change could not be saved on the phone; the previous state is kept.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get saveFailed;

  /// Child card, first line, shown to a stranger in the local language.
  ///
  /// In en, this message translates to:
  /// **'I am lost. Please help me.'**
  String get childCardLost;

  /// Child card line with the child's name.
  ///
  /// In en, this message translates to:
  /// **'My name is {name}.'**
  String childCardName(String name);

  /// Child card line with the child's age in years.
  ///
  /// In en, this message translates to:
  /// **'Age: {age}'**
  String childCardAge(String age);

  /// Child card line.
  ///
  /// In en, this message translates to:
  /// **'Allergies and medical notes: {notes}'**
  String childCardNotes(String notes);

  /// Child card line with the parent's phone number.
  ///
  /// In en, this message translates to:
  /// **'Please call my parent: {phone}'**
  String childCardCall(String phone);

  /// Child card line with the hotel or address.
  ///
  /// In en, this message translates to:
  /// **'We are staying at: {stay}'**
  String childCardStay(String stay);

  /// Title of the child card list (KID-01).
  ///
  /// In en, this message translates to:
  /// **'Child cards'**
  String get childCardsTitle;

  /// Subtitle of the child card entry on the Help tab.
  ///
  /// In en, this message translates to:
  /// **'A card in the local language for a lost child. Works offline.'**
  String get childCardsSubtitle;

  /// Button that creates a child card.
  ///
  /// In en, this message translates to:
  /// **'Add a child'**
  String get childCardAdd;

  /// Title of the child card editor.
  ///
  /// In en, this message translates to:
  /// **'Child card'**
  String get childCardEditTitle;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Child\'s name'**
  String get childCardFieldName;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Age (optional)'**
  String get childCardFieldAge;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Allergies and medical notes (optional)'**
  String get childCardFieldNotes;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Parent\'s phone number'**
  String get childCardFieldPhone;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Where you are staying (optional)'**
  String get childCardFieldStay;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get childCardPhotoTake;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get childCardPhotoChoose;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get childCardPhotoRemove;

  /// Button that shares the card as a picture; the share sheet offers printing.
  ///
  /// In en, this message translates to:
  /// **'Share or print'**
  String get childCardShare;

  /// Shown when no trip is active.
  ///
  /// In en, this message translates to:
  /// **'Choose an active trip to show this card in the local language too.'**
  String get childCardNoTrip;

  /// Shown when the destination's language is not one the app has.
  ///
  /// In en, this message translates to:
  /// **'The card is not available in {language} yet, so it is shown in English.'**
  String childCardNoLocal(String language);

  /// Validation error.
  ///
  /// In en, this message translates to:
  /// **'Enter the child\'s name.'**
  String get childCardNeedName;

  /// Validation error.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number to call.'**
  String get childCardNeedPhone;

  /// Validation error.
  ///
  /// In en, this message translates to:
  /// **'Enter an age from 0 to 17.'**
  String get childCardAgeInvalid;

  /// Delete confirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete the card for {name}? Its photo is deleted too.'**
  String childCardDeleteConfirm(String name);

  /// Privacy note on the card editor.
  ///
  /// In en, this message translates to:
  /// **'Stored on this phone. TravelBuddy sends it nowhere unless you share it, but your phone\'s own backup may include it.'**
  String get childCardPrivacy;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No child cards yet.'**
  String get childCardEmpty;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Edit card'**
  String get childCardEdit;

  /// Shown when stored child cards were partly unreadable. Nothing was sent anywhere.
  ///
  /// In en, this message translates to:
  /// **'Some saved child cards could not be read and were set aside on this phone. Check the list and add any that are missing.'**
  String get childCardRecovered;

  /// Shown when making or sharing the card picture failed.
  ///
  /// In en, this message translates to:
  /// **'The card could not be shared. Please try again.'**
  String get childCardShareFailed;

  /// Shown on the child card when the destination has no language in the coverage registry.
  ///
  /// In en, this message translates to:
  /// **'No local language is known for this destination, so the card is shown in English.'**
  String get childCardNoLocalKnown;

  /// Tab label: the home screen.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// Tab label.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get navTrips;

  /// The round talk button and the Today button that open the guide.
  ///
  /// In en, this message translates to:
  /// **'Meet {name}'**
  String navTalk(String name);

  /// Label on the guide's face; the guide is always disclosed as AI (CON-01).
  ///
  /// In en, this message translates to:
  /// **'AI guide'**
  String get aiGuideLabel;

  /// Large line on Today when no trip is active.
  ///
  /// In en, this message translates to:
  /// **'Where are we going?'**
  String get todayNoTrip;

  /// Main button on Today when no trip is active.
  ///
  /// In en, this message translates to:
  /// **'Start a trip'**
  String get todayStartTrip;

  /// Main button on Today when a trip is active.
  ///
  /// In en, this message translates to:
  /// **'See my trip'**
  String get todaySeeTrip;

  /// The guide's greeting, spoken and shown as the caption. Name: the guide's name in this language's script.
  ///
  /// In en, this message translates to:
  /// **'Hello! I\'m {name}, your AI guide. I\'ll help you find your way, talk with people and stay safe on your trip.'**
  String guideGreeting(String name);

  /// Button that makes the guide speak.
  ///
  /// In en, this message translates to:
  /// **'Hear your guide'**
  String get guideHear;

  /// Button that stops the guide speaking.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get guideStop;

  /// Honest note on the guide preview screen.
  ///
  /// In en, this message translates to:
  /// **'Preview: your AI guide\'s face with your phone\'s own voice. Conversation comes later.'**
  String get guidePreviewNote;

  /// Shown when the phone cannot speak the app language.
  ///
  /// In en, this message translates to:
  /// **'Your phone has no voice for this language yet, so the guide is speaking English.'**
  String get guideVoiceFallback;

  /// Large line on Today when trips exist but none is chosen as active.
  ///
  /// In en, this message translates to:
  /// **'Which trip are we on?'**
  String get todayPickTrip;

  /// Main button on Today when trips exist but none is active; opens Trips.
  ///
  /// In en, this message translates to:
  /// **'Choose a trip'**
  String get todayChooseTrip;

  /// Shown when the phone has no text-to-speech voice at all.
  ///
  /// In en, this message translates to:
  /// **'This phone has no voice installed for speaking, so the guide shows its words as captions only.'**
  String get guideNoVoice;

  /// Shown when a confirmed child card deletion could not run because a photo was still being copied
  ///
  /// In en, this message translates to:
  /// **'The photo is still being saved, so the card was not deleted. Try Delete again in a moment.'**
  String get childCardDeleteWaiting;

  /// Title of the screen where the traveler personalises the guide; name is the guide's name
  ///
  /// In en, this message translates to:
  /// **'{name} and you'**
  String linaAndYou(String name);

  /// Subtitle of the entry to the guide profile screen
  ///
  /// In en, this message translates to:
  /// **'Her name, what she calls you and what she remembers'**
  String get linaAndYouHint;

  /// Shown under the guide's name
  ///
  /// In en, this message translates to:
  /// **'Your AI guide, not a person'**
  String get guideNotPerson;

  /// Label for the guide's name setting
  ///
  /// In en, this message translates to:
  /// **'Her name'**
  String get guideNameLabel;

  /// Help under the guide name field; name is her default name
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use {name}.'**
  String guideNameHint(String name);

  /// Label for the name the guide uses for the traveler
  ///
  /// In en, this message translates to:
  /// **'What she calls you'**
  String get callMeLabel;

  /// Shown when the traveler has not given a name
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get callMeNotSet;

  /// Help under the traveler's name field
  ///
  /// In en, this message translates to:
  /// **'Stored on this phone. Your phone\'s own backup may include it.'**
  String get callMeHint;

  /// Label for the guide's tone
  ///
  /// In en, this message translates to:
  /// **'How she talks'**
  String get toneLabel;

  /// Tone option
  ///
  /// In en, this message translates to:
  /// **'Friendly'**
  String get toneFriendly;

  /// Tone option
  ///
  /// In en, this message translates to:
  /// **'Professional'**
  String get toneProfessional;

  /// Tone option
  ///
  /// In en, this message translates to:
  /// **'Playful'**
  String get tonePlayful;

  /// Honest note: tone takes effect when conversation exists
  ///
  /// In en, this message translates to:
  /// **'{name} uses this once she can talk with you.'**
  String toneNote(String name);

  /// Heading of the list of things the guide keeps in mind
  ///
  /// In en, this message translates to:
  /// **'What {name} remembers'**
  String memoriesTitle(String name);

  /// Privacy note above the guide's memory list
  ///
  /// In en, this message translates to:
  /// **'Stored on this phone; your phone\'s own backup may include them. While you talk with {name}, she reads them when they help, and they go to Google\'s Gemini with your conversation. Delete anything at any time.'**
  String memoriesPrivacy(String name);

  /// Shown when the memory list is empty
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Add things to keep in mind, like an allergy or a favourite food.'**
  String get memoriesEmpty;

  /// Button and dialog title to add a thing to remember
  ///
  /// In en, this message translates to:
  /// **'Add something'**
  String get memoryAdd;

  /// Hint in the field for a thing to remember
  ///
  /// In en, this message translates to:
  /// **'For example: I\'m allergic to nuts'**
  String get memoryAddHint;

  /// Tooltip of the button that deletes one remembered thing
  ///
  /// In en, this message translates to:
  /// **'Forget this'**
  String get memoryForget;

  /// Button that deletes all remembered things
  ///
  /// In en, this message translates to:
  /// **'Forget everything'**
  String get memoriesForgetAll;

  /// Confirmation before deleting all remembered things
  ///
  /// In en, this message translates to:
  /// **'Forget everything {name} remembers? This cannot be undone.'**
  String memoriesForgetAllConfirm(String name);

  /// Snackbar after deleting one remembered thing
  ///
  /// In en, this message translates to:
  /// **'Forgotten'**
  String get memoryForgotten;

  /// Undo button
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actionUndo;

  /// Shown when the memory list is full
  ///
  /// In en, this message translates to:
  /// **'{name} keeps up to 50 things. Forget one to add another.'**
  String memoriesFull(String name);

  /// The guide's greeting when the traveler gave a name; spoken and shown as the caption
  ///
  /// In en, this message translates to:
  /// **'Hello, {you}! I\'m {name}, your AI guide. I\'ll help you find your way, talk with people and stay safe on your trip.'**
  String guideGreetingNamed(String name, String you);

  /// Shown when the guide's stored memory was partly unreadable. Nothing was sent anywhere.
  ///
  /// In en, this message translates to:
  /// **'Some of what {name} remembered could not be read and was set aside on this phone. Check the list and add anything that is missing.'**
  String guideRecovered(String name);

  /// Shown when Undo no longer applies because the item changed
  ///
  /// In en, this message translates to:
  /// **'It has changed since, so it cannot be undone.'**
  String get undoChangedSince;

  /// Title of the red card on Help: the emergency numbers of the active trip's country
  ///
  /// In en, this message translates to:
  /// **'Emergency in {country}'**
  String helpEmergencyIn(String country);

  /// Help, red card, when there is no active trip
  ///
  /// In en, this message translates to:
  /// **'Add a trip with its destination to see that country\'s emergency numbers here. Any country\'s numbers are one tap below.'**
  String get helpNoTrip;

  /// Link on Help to the list of every country's emergency numbers
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers for any country'**
  String get helpAllCountries;

  /// Help, under the call buttons: the app never dials by itself
  ///
  /// In en, this message translates to:
  /// **'A button opens your phone\'s dialer with the number filled in; you press call. Works offline.'**
  String get helpDialerNote;

  /// Help: shown when the device has no dialer (tablet, no SIM). The number must stay visible.
  ///
  /// In en, this message translates to:
  /// **'This device cannot open a phone call. Dial {number} from a phone.'**
  String helpCannotCall(String number);

  /// Help: other numbers for the same service, under its call button
  ///
  /// In en, this message translates to:
  /// **'Also: {number}'**
  String helpAlsoNumbers(String number);

  /// Button on the guide page that opens a test of a realistic video face
  ///
  /// In en, this message translates to:
  /// **'Try {name}\'s video face (test)'**
  String faceTestOpen(String name);

  /// Title of the video face test page
  ///
  /// In en, this message translates to:
  /// **'Video face (test)'**
  String get faceTestTitle;

  /// Explains the video face test page
  ///
  /// In en, this message translates to:
  /// **'A test of a realistic face that speaks with {name}\'s live voice. It uses the internet, and a session lasts at most {minutes} minutes.'**
  String faceTestNote(String name, int minutes);

  /// Starts a video face test session
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get faceTestStart;

  /// Asks the guide to greet the traveler during the test
  ///
  /// In en, this message translates to:
  /// **'Ask {name} to say hello'**
  String faceTestSayHello(String name);

  /// Sent to the AI guide as the traveler's request; she answers it aloud
  ///
  /// In en, this message translates to:
  /// **'Please greet me warmly in one or two short sentences and tell me what you can help with on my trip.'**
  String get faceTestHelloPrompt;

  /// Shown while the video face session starts
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get faceTestConnecting;

  /// Shown when a video face session is over
  ///
  /// In en, this message translates to:
  /// **'The session has ended.'**
  String get faceTestEnded;

  /// Shown when the server or the face service cannot start a session
  ///
  /// In en, this message translates to:
  /// **'The video face is not available right now. Please try again later.'**
  String get faceTestUnavailable;

  /// Shown when the daily limit is reached
  ///
  /// In en, this message translates to:
  /// **'Today\'s video face sessions are used up. Please try again tomorrow.'**
  String get faceTestLimit;

  /// Shown when the phone is offline
  ///
  /// In en, this message translates to:
  /// **'No connection. Check the internet and try again.'**
  String get faceTestOffline;

  /// Note under the guide's Hear button: which voice is used
  ///
  /// In en, this message translates to:
  /// **'{name} speaks with a natural AI voice when you are online, and with your phone\'s voice otherwise.'**
  String guideVoiceNote(String name);

  /// Button and page title: a spoken conversation with the AI guide
  ///
  /// In en, this message translates to:
  /// **'Talk with {name}'**
  String convTalk(String name);

  /// Starts the conversation
  ///
  /// In en, this message translates to:
  /// **'Start talking'**
  String get convStart;

  /// Ends the conversation
  ///
  /// In en, this message translates to:
  /// **'End conversation'**
  String get convEnd;

  /// Shown while the conversation starts
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get convConnecting;

  /// Shown while the microphone is open for the traveler
  ///
  /// In en, this message translates to:
  /// **'Listening… speak whenever you like.'**
  String get convListening;

  /// Shown while the guide speaks; the microphone is paused
  ///
  /// In en, this message translates to:
  /// **'{name} is speaking…'**
  String convSpeaking(String name);

  /// Stops the guide mid-sentence so the traveler can speak
  ///
  /// In en, this message translates to:
  /// **'Interrupt'**
  String get convInterrupt;

  /// Shown when the conversation is over
  ///
  /// In en, this message translates to:
  /// **'The conversation has ended.'**
  String get convEnded;

  /// Shown when the server or the voice service cannot start a conversation
  ///
  /// In en, this message translates to:
  /// **'Talking with {name} is not available right now. Please try again later.'**
  String convUnavailable(String name);

  /// Shown when the daily limit is reached
  ///
  /// In en, this message translates to:
  /// **'Today\'s conversations are used up. Please try again tomorrow.'**
  String get convLimit;

  /// Shown when microphone permission is denied
  ///
  /// In en, this message translates to:
  /// **'The microphone is off for TravelBuddy. You can type to {name} instead, or allow the microphone in the phone\'s settings.'**
  String convMicDenied(String name);

  /// Hint in the text field for typing to the guide
  ///
  /// In en, this message translates to:
  /// **'Type to {name}'**
  String convTypeHint(String name);

  /// Sends the typed message
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get convSend;

  /// Label for the traveler's own words in the conversation
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get convYou;

  /// Privacy note on the conversation page
  ///
  /// In en, this message translates to:
  /// **'{name} is an AI. What you say goes to Google\'s Gemini to be answered; TravelBuddy\'s server does not receive it.'**
  String convPrivacy(String name);

  /// Top of the Wallet tab.
  ///
  /// In en, this message translates to:
  /// **'Tickets, passes and bookings, kept on this phone. They open without internet.'**
  String get walletIntro;

  /// Button that starts adding a wallet item.
  ///
  /// In en, this message translates to:
  /// **'Add a ticket or pass'**
  String get walletAdd;

  /// Wallet tab with no items.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet. Add a photo of a ticket, pass or booking to keep it with you.'**
  String get walletEmpty;

  /// Wallet section: items valid today.
  ///
  /// In en, this message translates to:
  /// **'Ready to use'**
  String get walletSectionReady;

  /// Wallet section: items valid from a later day.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get walletSectionUpcoming;

  /// Wallet section: items marked used or past their last day.
  ///
  /// In en, this message translates to:
  /// **'Used or expired'**
  String get walletSectionPast;

  /// Kind of wallet item.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get walletKindTicket;

  /// Kind of wallet item: a rail pass, museum pass, city card.
  ///
  /// In en, this message translates to:
  /// **'Pass'**
  String get walletKindPass;

  /// Kind of wallet item: a hotel or tour booking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get walletKindBooking;

  /// Kind of wallet item: a visa, insurance letter.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get walletKindDocument;

  /// Status label of a wallet item valid today.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get walletStatusValid;

  /// Status label of a wallet item valid from a later day.
  ///
  /// In en, this message translates to:
  /// **'Not valid yet'**
  String get walletStatusUpcoming;

  /// Status label of a wallet item past its last day.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get walletStatusExpired;

  /// Status label of a wallet item marked used.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get walletStatusUsed;

  /// Warning above an expired item's photo.
  ///
  /// In en, this message translates to:
  /// **'Expired on {date}. Not valid any more.'**
  String walletExpiredBanner(String date);

  /// Note above an item not valid yet.
  ///
  /// In en, this message translates to:
  /// **'Valid from {date}.'**
  String walletUpcomingBanner(String date);

  /// Note above an item marked used.
  ///
  /// In en, this message translates to:
  /// **'You marked this as used.'**
  String get walletUsedBanner;

  /// Button on a wallet item.
  ///
  /// In en, this message translates to:
  /// **'Mark as used'**
  String get walletMarkUsed;

  /// Button on a wallet item marked used.
  ///
  /// In en, this message translates to:
  /// **'Mark as not used'**
  String get walletMarkNotUsed;

  /// Button that opens the editor of a wallet item.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get walletEdit;

  /// Title of the wallet item editor.
  ///
  /// In en, this message translates to:
  /// **'Ticket or pass'**
  String get walletEditTitle;

  /// Label of the kind choice in the editor.
  ///
  /// In en, this message translates to:
  /// **'What it is'**
  String get walletFieldKind;

  /// Label of the item's name field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get walletFieldTitle;

  /// Hint in the item's name field.
  ///
  /// In en, this message translates to:
  /// **'For example: Train Tokyo to Kyoto'**
  String get walletFieldTitleHint;

  /// Label of the holder field.
  ///
  /// In en, this message translates to:
  /// **'Who it is for'**
  String get walletFieldHolder;

  /// Hint in the holder field.
  ///
  /// In en, this message translates to:
  /// **'Leave empty if it is yours'**
  String get walletFieldHolderHint;

  /// Label of the notes field.
  ///
  /// In en, this message translates to:
  /// **'Booking reference, seat, notes'**
  String get walletFieldNotes;

  /// Heading of the validity dates in the editor.
  ///
  /// In en, this message translates to:
  /// **'Dates it can be used'**
  String get walletDates;

  /// Shown when an item has no validity dates.
  ///
  /// In en, this message translates to:
  /// **'No dates set'**
  String get walletDatesNone;

  /// Button that opens the date range picker.
  ///
  /// In en, this message translates to:
  /// **'Choose dates'**
  String get walletDatesChoose;

  /// Button that removes the validity dates.
  ///
  /// In en, this message translates to:
  /// **'Clear dates'**
  String get walletDatesClear;

  /// Error when saving an item without a name.
  ///
  /// In en, this message translates to:
  /// **'Give it a name.'**
  String get walletNeedTitle;

  /// Privacy note in the editor.
  ///
  /// In en, this message translates to:
  /// **'Stays on this phone only. The photo is kept exactly as taken.'**
  String get walletPrivacy;

  /// Delete confirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete {title} and its photo?'**
  String walletDeleteConfirm(String title);

  /// Shown after unreadable wallet data was set aside.
  ///
  /// In en, this message translates to:
  /// **'Some saved wallet items could not be read and were set aside on this phone. Check the list and add any that are missing.'**
  String get walletRecovered;

  /// Shown in place of an item's photo when it has none.
  ///
  /// In en, this message translates to:
  /// **'No photo'**
  String get walletNoPhoto;

  /// Hint under an item's photo.
  ///
  /// In en, this message translates to:
  /// **'Pinch to zoom. If a scanner cannot read it, turn the screen brightness up.'**
  String get walletPhotoHint;

  /// Delete refused while a photo is copied in.
  ///
  /// In en, this message translates to:
  /// **'The photo is still being saved, so the item was not deleted. Try Delete again in a moment.'**
  String get walletDeleteWaiting;

  /// Who a wallet item is for, under its name.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String walletForHolder(String name);

  /// An item's dates when only the first day is known.
  ///
  /// In en, this message translates to:
  /// **'From {date}'**
  String walletDatesFrom(String date);

  /// An item's dates when only the last day is known.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String walletDatesUntil(String date);

  /// Top of the Interpreter.
  ///
  /// In en, this message translates to:
  /// **'Talk in turn, one sentence at a time. {name} says each one in the other language, out loud and on the screen.'**
  String interpIntro(String name);

  /// Label of the traveler's language.
  ///
  /// In en, this message translates to:
  /// **'You speak'**
  String get interpYouSpeak;

  /// Label of the other person's language.
  ///
  /// In en, this message translates to:
  /// **'They speak'**
  String get interpTheySpeak;

  /// Shown when no language is chosen yet.
  ///
  /// In en, this message translates to:
  /// **'Choose a language'**
  String get interpChoose;

  /// Tooltip of the button that swaps the two languages.
  ///
  /// In en, this message translates to:
  /// **'Swap languages'**
  String get interpSwap;

  /// Shown when both languages are the same.
  ///
  /// In en, this message translates to:
  /// **'Choose two different languages.'**
  String get interpSame;

  /// Button that starts the Interpreter.
  ///
  /// In en, this message translates to:
  /// **'Start interpreting'**
  String get interpStart;

  /// Label above what the interpreter heard.
  ///
  /// In en, this message translates to:
  /// **'Heard'**
  String get interpHeard;

  /// Label above the interpreter's translation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get interpTranslation;

  /// Hint of the text field in the Interpreter.
  ///
  /// In en, this message translates to:
  /// **'Type to translate'**
  String get interpTypeHint;

  /// Privacy and accuracy note in the Interpreter.
  ///
  /// In en, this message translates to:
  /// **'{name} is an AI and can make mistakes: for medical, legal or safety matters, confirm with a professional. What is said goes to Google\'s Gemini to be translated; TravelBuddy\'s server does not receive it.'**
  String interpPrivacy(String name);

  /// Button on a trip that opens Google Flights with the trip filled in.
  ///
  /// In en, this message translates to:
  /// **'Find flights'**
  String get tripFindFlights;

  /// Button on a trip that opens Booking.com with the trip filled in.
  ///
  /// In en, this message translates to:
  /// **'Find stays'**
  String get tripFindStays;

  /// Note under the Find flights and Find stays buttons.
  ///
  /// In en, this message translates to:
  /// **'Opens the provider\'s own site. Prices, booking and payment are theirs; TravelBuddy is not part of the booking.'**
  String get tripHandoffNote;

  /// Shown when the provider's site could not be opened.
  ///
  /// In en, this message translates to:
  /// **'Could not open the site. Please try again.'**
  String get tripHandoffFailed;

  /// Title of the budget page.
  ///
  /// In en, this message translates to:
  /// **'Trip budget'**
  String get budgetTitle;

  /// Button on a trip that opens its budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budgetOpen;

  /// A trip's budget total on its card.
  ///
  /// In en, this message translates to:
  /// **'Budget: {amount}'**
  String budgetCardTotal(String amount);

  /// On a trip card when the trip has a budget but no dates.
  ///
  /// In en, this message translates to:
  /// **'Budget set: add dates for the total'**
  String get budgetCardNoDates;

  /// Top of the budget page.
  ///
  /// In en, this message translates to:
  /// **'Your own estimates, in one currency. TravelBuddy adds them up exactly; prices on booking sites can differ.'**
  String get budgetIntro;

  /// Label of the currency choice.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get budgetCurrency;

  /// Budget field.
  ///
  /// In en, this message translates to:
  /// **'Flights, per person'**
  String get budgetFlights;

  /// Budget field.
  ///
  /// In en, this message translates to:
  /// **'Stay, per night'**
  String get budgetStay;

  /// Budget field.
  ///
  /// In en, this message translates to:
  /// **'Local transport, per person per day'**
  String get budgetTransport;

  /// Budget field.
  ///
  /// In en, this message translates to:
  /// **'Food, per person per day'**
  String get budgetFood;

  /// Budget field.
  ///
  /// In en, this message translates to:
  /// **'Activities and tickets, in total'**
  String get budgetActivities;

  /// Label of the margin slider.
  ///
  /// In en, this message translates to:
  /// **'Margin for the unexpected: {percent}%'**
  String budgetMargin(int percent);

  /// How many people a budget line counts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String budgetPeople(int count);

  /// How many nights a budget line counts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night} other{{count} nights}}'**
  String budgetNights(int count);

  /// How many days a budget line counts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String budgetDays(int count);

  /// Budget breakdown line.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get budgetSubtotal;

  /// Budget breakdown line.
  ///
  /// In en, this message translates to:
  /// **'Margin {percent}%'**
  String budgetMarginLine(int percent);

  /// Budget breakdown total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get budgetTotal;

  /// Shown when the trip has no dates.
  ///
  /// In en, this message translates to:
  /// **'Add the trip\'s dates to count the nights and days.'**
  String get budgetNeedDates;

  /// Button that removes the budget.
  ///
  /// In en, this message translates to:
  /// **'Remove budget'**
  String get budgetRemove;

  /// Error for an amount that is not a whole number or too large.
  ///
  /// In en, this message translates to:
  /// **'Use whole numbers up to 100,000,000.'**
  String get budgetBadAmount;

  /// Switch: the microphone listens only after Speak is tapped.
  ///
  /// In en, this message translates to:
  /// **'Tap to talk'**
  String get convTapToTalk;

  /// Explains the Tap to talk switch.
  ///
  /// In en, this message translates to:
  /// **'For noisy places: the microphone records only between Speak and Done.'**
  String get convTapToTalkHint;

  /// Button that starts recording in Tap to talk.
  ///
  /// In en, this message translates to:
  /// **'Speak'**
  String get convSpeak;

  /// Button that stops recording in Tap to talk.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get convDone;

  /// Status in Tap to talk while the microphone is off.
  ///
  /// In en, this message translates to:
  /// **'Tap Speak when you are ready.'**
  String get convTapToSpeakStatus;

  /// Button that shows the last translation in large text, to show to the other person.
  ///
  /// In en, this message translates to:
  /// **'Show full screen'**
  String get interpShowCard;

  /// Title of the data and privacy page.
  ///
  /// In en, this message translates to:
  /// **'Your data and privacy'**
  String get privacyTitle;

  /// Subtitle of the page's row in More.
  ///
  /// In en, this message translates to:
  /// **'What stays on this phone, what leaves it, and deleting it'**
  String get privacySubtitle;

  /// Heading above the counts of stored data.
  ///
  /// In en, this message translates to:
  /// **'Kept only on this phone'**
  String get privacyOnPhone;

  /// Row: the guide's memories about the traveler.
  ///
  /// In en, this message translates to:
  /// **'What {name} remembers'**
  String privacyMemories(String name);

  /// Heading above what is sent where.
  ///
  /// In en, this message translates to:
  /// **'What leaves your phone, only when you use it'**
  String get privacyLeaves;

  /// What the conversation sends where.
  ///
  /// In en, this message translates to:
  /// **'Talk with {name} and the Interpreter: what you say goes to Google\'s Gemini to be answered or translated, with what {name} reads from the app to answer you, such as a trip, a ticket, a medicine or what she remembers. TravelBuddy\'s server does not receive it.'**
  String privacyLina(String name);

  /// What the video face sends where.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s video face: only {name}\'s own voice goes to Simli, which moves her face. Your voice does not.'**
  String privacyFace(String name);

  /// What the app's own server receives.
  ///
  /// In en, this message translates to:
  /// **'TravelBuddy\'s server: a random install code, to count daily use. No name, trip or words.'**
  String get privacyServer;

  /// What the booking links send.
  ///
  /// In en, this message translates to:
  /// **'Find flights and Find stays: what you search for (places, dates, number of travelers) goes through TravelBuddy\'s server to the travel provider, Duffel; a booking link sends it straight to that site when you tap it. When you book in the app, the travelers\' names, dates of birth, email and phone go the same way to Duffel and the airline or hotel. Our server keeps none of it.'**
  String get privacyBooking;

  /// Statement on the data page.
  ///
  /// In en, this message translates to:
  /// **'No advertising, no tracking, no analytics.'**
  String get privacyNoTracking;

  /// Heading.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get privacyPermissions;

  /// Explains permissions.
  ///
  /// In en, this message translates to:
  /// **'The microphone, camera, photos and notifications are asked for when first needed. You can change them at any time.'**
  String get privacyPermissionsText;

  /// Button that opens the app's page in the phone's settings.
  ///
  /// In en, this message translates to:
  /// **'Open phone settings'**
  String get privacyOpenSettings;

  /// Button and heading.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get privacyDelete;

  /// Explains Delete everything.
  ///
  /// In en, this message translates to:
  /// **'Deletes everything listed under \"Kept only on this phone\", with its photos, reminders and backup copies. Settings stay.'**
  String get privacyDeleteText;

  /// Confirmation of Delete everything.
  ///
  /// In en, this message translates to:
  /// **'Delete everything on this phone? This cannot be undone.'**
  String get privacyDeleteConfirm;

  /// Shown after Delete everything.
  ///
  /// In en, this message translates to:
  /// **'Everything is deleted.'**
  String get privacyDeleted;

  /// Title of the ride records page.
  ///
  /// In en, this message translates to:
  /// **'Ride records'**
  String get rideTitle;

  /// Subtitle of the ride records entry.
  ///
  /// In en, this message translates to:
  /// **'Before a taxi or ride-hail car: its photo and number plate, ready to share.'**
  String get rideSubtitle;

  /// Button that starts a ride record.
  ///
  /// In en, this message translates to:
  /// **'Record a ride'**
  String get rideAdd;

  /// Ride records page with none.
  ///
  /// In en, this message translates to:
  /// **'No rides recorded. Before you get in, photograph the car and note its number plate.'**
  String get rideEmpty;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Number plate'**
  String get ridePlate;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Car: colour, make, company'**
  String get rideCar;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Driver\'s name, if shown'**
  String get rideDriver;

  /// Error when saving without a plate.
  ///
  /// In en, this message translates to:
  /// **'Enter the number plate.'**
  String get rideNeedPlate;

  /// Button that shares the ride record through the phone's share sheet.
  ///
  /// In en, this message translates to:
  /// **'Share with someone'**
  String get rideShare;

  /// First line of the shared ride record.
  ///
  /// In en, this message translates to:
  /// **'Ride at {time}: number plate {plate}.'**
  String rideShareText(String time, String plate);

  /// Line of the shared ride record.
  ///
  /// In en, this message translates to:
  /// **'Car: {car}.'**
  String rideShareCar(String car);

  /// Line of the shared ride record.
  ///
  /// In en, this message translates to:
  /// **'Driver: {driver}.'**
  String rideShareDriver(String driver);

  /// Privacy note on the ride record.
  ///
  /// In en, this message translates to:
  /// **'Kept on this phone for {days} days, then deleted. Shared only when you tap Share.'**
  String rideKept(int days);

  /// Delete confirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete this ride record and its photo?'**
  String get rideDeleteConfirm;

  /// Heading of the meeting point card.
  ///
  /// In en, this message translates to:
  /// **'Meeting point'**
  String get meetTitle;

  /// Explains meeting points.
  ///
  /// In en, this message translates to:
  /// **'At a busy place, pick a spot to meet if you get separated. Every child card shows it until it ends.'**
  String get meetHint;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Set a meeting point'**
  String get meetSet;

  /// Button that changes the meeting point.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get meetChange;

  /// Button that removes the meeting point.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get meetRemove;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Where to meet'**
  String get meetPlace;

  /// Field hint.
  ///
  /// In en, this message translates to:
  /// **'For example: under the big clock in the main hall'**
  String get meetPlaceHint;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'How to find it (optional)'**
  String get meetNote;

  /// Label of the duration choice.
  ///
  /// In en, this message translates to:
  /// **'Shown until'**
  String get meetUntil;

  /// Duration choice.
  ///
  /// In en, this message translates to:
  /// **'2 hours from now'**
  String get meetUntil2h;

  /// Duration choice.
  ///
  /// In en, this message translates to:
  /// **'4 hours from now'**
  String get meetUntil4h;

  /// Duration choice.
  ///
  /// In en, this message translates to:
  /// **'The end of today'**
  String get meetUntilToday;

  /// Duration choice.
  ///
  /// In en, this message translates to:
  /// **'The end of tomorrow'**
  String get meetUntilTomorrow;

  /// Error when saving without a place.
  ///
  /// In en, this message translates to:
  /// **'Say where to meet.'**
  String get meetNeedPlace;

  /// When the meeting point ends.
  ///
  /// In en, this message translates to:
  /// **'Until {time}'**
  String meetActive(String time);

  /// Line on the child card shown to a stranger.
  ///
  /// In en, this message translates to:
  /// **'Meeting point: {place}'**
  String childCardMeetingPoint(String place);

  /// Title of the shared costs page.
  ///
  /// In en, this message translates to:
  /// **'Shared costs'**
  String get costTitle;

  /// Button on a trip that opens its shared costs.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get costOpen;

  /// Trip card button with the total spent.
  ///
  /// In en, this message translates to:
  /// **'Spent: {amount}'**
  String costCardTotal(String amount);

  /// Top of the shared costs page.
  ///
  /// In en, this message translates to:
  /// **'What the group spends, shared equally by the people you choose. TravelBuddy adds it up exactly and shows who owes whom.'**
  String get costIntro;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Add an expense'**
  String get costAdd;

  /// Shared costs page with none.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet.'**
  String get costEmpty;

  /// Summary label.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get costTotal;

  /// Beside the total, when the trip has a budget in the same currency.
  ///
  /// In en, this message translates to:
  /// **'of a {amount} budget'**
  String costOfBudget(String amount);

  /// Which currency the group settles in.
  ///
  /// In en, this message translates to:
  /// **'Settled in {currency}'**
  String costSettleIn(String currency);

  /// Heading.
  ///
  /// In en, this message translates to:
  /// **'Who paid, who owes'**
  String get costPeople;

  /// A person's balance.
  ///
  /// In en, this message translates to:
  /// **'Gets back {amount}'**
  String costGetsBack(String amount);

  /// A person's balance.
  ///
  /// In en, this message translates to:
  /// **'Owes {amount}'**
  String costOwes(String amount);

  /// A person who neither owes nor is owed.
  ///
  /// In en, this message translates to:
  /// **'Even'**
  String get costEven;

  /// Heading of the payments that settle everyone.
  ///
  /// In en, this message translates to:
  /// **'To settle up'**
  String get costSettle;

  /// One settling payment.
  ///
  /// In en, this message translates to:
  /// **'{from} pays {to} {amount}'**
  String costPays(String from, String to, String amount);

  /// Shown when no payment is needed.
  ///
  /// In en, this message translates to:
  /// **'Everyone is even.'**
  String get costAllSettled;

  /// Title of the expense editor.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get costEditTitle;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'What it was'**
  String get costWhat;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get costAmount;

  /// Label of the exchange rate field.
  ///
  /// In en, this message translates to:
  /// **'1 {from} in {to}'**
  String costRate(String from, String to);

  /// Source of an exchange rate.
  ///
  /// In en, this message translates to:
  /// **'Rate entered by you on {date}.'**
  String costRateNote(String date);

  /// Error when a foreign expense has no rate.
  ///
  /// In en, this message translates to:
  /// **'Enter the rate for {currency}.'**
  String costRateNeeded(String currency);

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get costPaidBy;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Shared by'**
  String get costSplit;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get costKind;

  /// Expense kind.
  ///
  /// In en, this message translates to:
  /// **'Flights'**
  String get costKindFlights;

  /// Expense kind.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get costKindStay;

  /// Expense kind.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get costKindTransport;

  /// Expense kind.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get costKindFood;

  /// Expense kind.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get costKindActivities;

  /// Expense kind.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get costKindOther;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'Say what it was.'**
  String get costNeedTitle;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount such as 12.50.'**
  String get costBadAmount;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'Choose who shares it.'**
  String get costNeedSplit;

  /// Delete confirmation.
  ///
  /// In en, this message translates to:
  /// **'Remove this expense?'**
  String get costDeleteConfirm;

  /// Under a person's name: they are owed the amount beside it.
  ///
  /// In en, this message translates to:
  /// **'Gets back'**
  String get costGetsBackShort;

  /// Under a person's name: they owe the amount beside it.
  ///
  /// In en, this message translates to:
  /// **'Owes'**
  String get costOwesShort;

  /// Help screen: a toggle under the emergency call buttons that shows the country's other emergency numbers (coast guard, roadside help ...). Keep it short.
  ///
  /// In en, this message translates to:
  /// **'More numbers'**
  String get helpMoreDetails;

  /// Short bar at the bottom after the AI guide changed something in the app (a trip, budget, expense, ticket ...), with an Undo button next to it. {name} is the guide's name.
  ///
  /// In en, this message translates to:
  /// **'{name} made this change.'**
  String linaDidChange(String name);

  /// Row on the trip card that opens the day-by-day plan the AI guide researched.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get tripPlan;

  /// Under 'Plan': how many days the plan has.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String tripPlanDays(int count);

  /// Heading on the plan screen: how to travel to the destination.
  ///
  /// In en, this message translates to:
  /// **'Getting there'**
  String get planGettingThere;

  /// Heading of one day of the plan.
  ///
  /// In en, this message translates to:
  /// **'Day {n}'**
  String planDay(int n);

  /// Small note on the plan screen. {name} is the AI guide, {date} a date.
  ///
  /// In en, this message translates to:
  /// **'Researched by {name} on {date}. Places, times and prices can change: check before you book or go.'**
  String planNote(String name, String date);

  /// Heading above the web pages a plan or an answer came from.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get planSources;

  /// Heading above Google Search suggestions shown with the guide's answer (required by Google when it searched).
  ///
  /// In en, this message translates to:
  /// **'Search suggestions from Google'**
  String get convSearchSuggestions;

  /// Button on the plan screen.
  ///
  /// In en, this message translates to:
  /// **'Remove plan'**
  String get planRemove;

  /// Title of the screen (and Help row) showing the traveler's current place.
  ///
  /// In en, this message translates to:
  /// **'Where you are'**
  String get hereTitle;

  /// Help row subtitle for 'Where you are'.
  ///
  /// In en, this message translates to:
  /// **'Your place and a map link, to show a driver or share'**
  String get hereSubtitle;

  /// How accurate the position is.
  ///
  /// In en, this message translates to:
  /// **'Within about {meters} m'**
  String hereWithin(int meters);

  /// When the position was found.
  ///
  /// In en, this message translates to:
  /// **'Found at {time}'**
  String hereAt(String time);

  /// Button: opens the position in a maps app.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get hereOpenMaps;

  /// Button: shares the place and a map link.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get hereShare;

  /// Button: looks up the position again.
  ///
  /// In en, this message translates to:
  /// **'Find me again'**
  String get hereUpdate;

  /// When the phone's location service is off.
  ///
  /// In en, this message translates to:
  /// **'Location is off on this phone. Turn it on to see where you are.'**
  String get hereOff;

  /// When the traveler refused location permission.
  ///
  /// In en, this message translates to:
  /// **'TravelBuddy may not use your location. You can allow it in the phone\'s settings.'**
  String get hereDenied;

  /// When finding the position failed or timed out.
  ///
  /// In en, this message translates to:
  /// **'Your location could not be found. Try again, ideally in the open.'**
  String get hereFailed;

  /// Button: opens the phone's settings for location.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get hereOpenSettings;

  /// While looking up the position.
  ///
  /// In en, this message translates to:
  /// **'Finding where you are…'**
  String get hereFinding;

  /// Line on the privacy screen under what leaves the phone. {name} is the AI guide.
  ///
  /// In en, this message translates to:
  /// **'Where you are: only when you or {name} ask, sent with your question to Google\'s Gemini; never kept on a server.'**
  String privacyLocation(String name);

  /// Button in the conversation: show the AI guide a photo (a sign, menu, ticket machine, station). {name} is the guide.
  ///
  /// In en, this message translates to:
  /// **'Show {name}'**
  String convShowLina(String name);

  /// Choice: take a photo with the camera to show the guide.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get convPhotoTake;

  /// Choice: pick a photo from the phone to show the guide.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get convPhotoChoose;

  /// Sent to the guide with the photo, in the traveler's language; also shown as what the traveler asked.
  ///
  /// In en, this message translates to:
  /// **'Look at this photo and tell me what it means and what I should do.'**
  String get convPhotoPrompt;

  /// Caption above the photo the traveler showed the guide.
  ///
  /// In en, this message translates to:
  /// **'{name} is looking at this'**
  String convPhotoShown(String name);

  /// Line on the privacy screen under what leaves the phone.
  ///
  /// In en, this message translates to:
  /// **'Photos you show {name}: sent to Google\'s Gemini only when you tap Show, never kept.'**
  String privacyCamera(String name);

  /// Switch on the guide's page: show the guide's moving video face in conversations. {name} is the guide.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s video face'**
  String guideVideoFace(String name);

  /// Under the video face switch.
  ///
  /// In en, this message translates to:
  /// **'Off: her voice starts sooner and stays smooth on a weak connection.'**
  String get guideVideoFaceHint;

  /// Title of the directions screen (a route from one place to another).
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get dirTitle;

  /// Label: where the route starts.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get dirFrom;

  /// Label: where the route ends.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get dirTo;

  /// The route starts at the traveler's current location.
  ///
  /// In en, this message translates to:
  /// **'Where you are now'**
  String get dirFromHere;

  /// Travel mode chip.
  ///
  /// In en, this message translates to:
  /// **'Car or taxi'**
  String get dirModeDriving;

  /// Travel mode chip.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get dirModeWalking;

  /// Travel mode chip: bus, metro, train.
  ///
  /// In en, this message translates to:
  /// **'Public transport'**
  String get dirModeTransit;

  /// Travel mode chip.
  ///
  /// In en, this message translates to:
  /// **'Bicycle'**
  String get dirModeBicycling;

  /// Button: send this route link to someone (e.g. a driver).
  ///
  /// In en, this message translates to:
  /// **'Share route'**
  String get dirShare;

  /// Heading above the guide's spoken advice about the route. {name} is the guide.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s note'**
  String dirNote(String name);

  /// Small note under the buttons.
  ///
  /// In en, this message translates to:
  /// **'The map, live traffic and times open in your maps app.'**
  String get dirMapsNote;

  /// Tip under the Add button in the wallet. {name} is the AI guide.
  ///
  /// In en, this message translates to:
  /// **'Tickets in Mail or Files: share them to TravelBuddy, or show them to {name} with the camera.'**
  String walletShareTip(String name);

  /// Credit under the in-app map's route line.
  ///
  /// In en, this message translates to:
  /// **'Route: Google'**
  String get dirMapByGoogle;

  /// Travel time in minutes, short.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String dirMinutes(int n);

  /// Travel time in hours and minutes, short.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String dirHoursMinutes(int h, int m);

  /// Button on a place card: show the route there.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get placeDirections;

  /// Credit under a place photo (required by Google). {author} is the photographer's name.
  ///
  /// In en, this message translates to:
  /// **'Photo: {author}'**
  String placePhotoBy(String author);

  /// Credit at the bottom of a place card.
  ///
  /// In en, this message translates to:
  /// **'Photos and place details from Google Maps'**
  String get placePhotosGoogle;

  /// Privacy screen: what leaves the phone for place photos and the in-app map.
  ///
  /// In en, this message translates to:
  /// **'Places and routes {name} shows: the place name or the two ends of a route go through our server to Google Maps, and Google\'s photos and map load from Google; nothing is kept.'**
  String privacyMaps(String name);

  /// Emergency number label: traffic police.
  ///
  /// In en, this message translates to:
  /// **'Traffic police'**
  String get extraTraffic;

  /// Emergency number label: tourist police or tourist helpline.
  ///
  /// In en, this message translates to:
  /// **'Tourist help'**
  String get extraTourist;

  /// Emergency number label: police number for non-urgent matters.
  ///
  /// In en, this message translates to:
  /// **'Police, not urgent'**
  String get extraNonEmergency;

  /// Emergency number label: municipal (city) police.
  ///
  /// In en, this message translates to:
  /// **'Local police'**
  String get extraMunicipal;

  /// Emergency number label.
  ///
  /// In en, this message translates to:
  /// **'Coast guard'**
  String get extraCoastGuard;

  /// Emergency number label: emergencies at sea.
  ///
  /// In en, this message translates to:
  /// **'Sea rescue'**
  String get extraSea;

  /// Emergency number label.
  ///
  /// In en, this message translates to:
  /// **'Mountain rescue'**
  String get extraMountain;

  /// Emergency number label.
  ///
  /// In en, this message translates to:
  /// **'Search and rescue'**
  String get extraSearchRescue;

  /// Emergency number label: civil defence / civil protection / natural disasters.
  ///
  /// In en, this message translates to:
  /// **'Civil defence'**
  String get extraCivil;

  /// Emergency number label: gas emergencies and leaks.
  ///
  /// In en, this message translates to:
  /// **'Gas leak'**
  String get extraGas;

  /// Emergency number label: electricity emergencies and outages.
  ///
  /// In en, this message translates to:
  /// **'Power cut'**
  String get extraElectricity;

  /// Emergency number label: water supply emergencies.
  ///
  /// In en, this message translates to:
  /// **'Water emergency'**
  String get extraWater;

  /// Emergency number label.
  ///
  /// In en, this message translates to:
  /// **'Poison control'**
  String get extraPoison;

  /// Emergency number label: road assistance for breakdowns.
  ///
  /// In en, this message translates to:
  /// **'Roadside help'**
  String get extraRoad;

  /// Emergency number label: help for children (abuse, missing children).
  ///
  /// In en, this message translates to:
  /// **'Child helpline'**
  String get extraChildren;

  /// Emergency number label: crisis, suicide and psychological support line.
  ///
  /// In en, this message translates to:
  /// **'Crisis line'**
  String get extraCrisis;

  /// Emergency number label: domestic violence helpline.
  ///
  /// In en, this message translates to:
  /// **'Domestic violence'**
  String get extraViolence;

  /// Emergency number label: doctor or medical advice for non-urgent matters.
  ///
  /// In en, this message translates to:
  /// **'Doctor, not urgent'**
  String get extraDoctor;

  /// Emergency number label.
  ///
  /// In en, this message translates to:
  /// **'Forest fire'**
  String get extraForest;

  /// Emergency number label: text phone, fax or SMS line for deaf and hard-of-hearing people.
  ///
  /// In en, this message translates to:
  /// **'Text or SMS for deaf callers'**
  String get extraDeaf;

  /// Emergency number label: the number to dial from a mobile phone.
  ///
  /// In en, this message translates to:
  /// **'From a mobile phone'**
  String get extraMobile;

  /// Heading above the part of a country's emergency notes that could not be translated; it is shown as the source wrote it, in English.
  ///
  /// In en, this message translates to:
  /// **'More from the source, in English'**
  String get extraSourceEnglish;

  /// Shown when the phone has used all of today's free conversations with the guide. {time} is the local clock time when new conversations become available (e.g. 05:30).
  ///
  /// In en, this message translates to:
  /// **'Today\'s conversations are used up. New ones start at {time}.'**
  String talkLimitNext(String time);

  /// Heading above buttons for app features that still work when no conversation is left.
  ///
  /// In en, this message translates to:
  /// **'These work without a conversation, even offline:'**
  String get talkLimitStill;

  /// Button: open the emergency numbers (Help) screen.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers'**
  String get talkLimitHelp;

  /// Button: open the wallet with the traveller's saved tickets and documents.
  ///
  /// In en, this message translates to:
  /// **'Your tickets and documents'**
  String get talkLimitWallet;

  /// Button: open the Today screen with the day's plan.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan'**
  String get talkLimitToday;

  /// Small line on the conversation screen: how many more conversations with the guide this phone can start today.
  ///
  /// In en, this message translates to:
  /// **'Conversations left today: {count}'**
  String convLeft(int count);

  /// Emergency number label: a line that gives advice in an emergency (for example whether to call an ambulance).
  ///
  /// In en, this message translates to:
  /// **'Emergency advice line'**
  String get extraAdvice;

  /// Shown on an iPhone when the traveller taps a number containing # or *, which iOS will not dial from an app. The number was copied to the clipboard. {number} is the number, e.g. #7119.
  ///
  /// In en, this message translates to:
  /// **'Copied {number}. iPhones dial numbers with # or * only from the keypad: open Phone, paste and call.'**
  String helpDialKeypad(String number);

  /// Under an emergency number: the source says calling it is free.
  ///
  /// In en, this message translates to:
  /// **'Free call'**
  String get extraFreeCall;

  /// Under an emergency number: the source says calling it costs money (a paid call).
  ///
  /// In en, this message translates to:
  /// **'Call charges apply'**
  String get extraPaidCall;

  /// Shown when the traveller tapped Take a photo but has refused TravelBuddy the camera.
  ///
  /// In en, this message translates to:
  /// **'The camera is off for TravelBuddy. Choose a photo instead, or allow the camera in the phone\'s settings.'**
  String get photoCameraOff;

  /// Shown when the traveller tapped Choose a photo but has refused TravelBuddy the photo library.
  ///
  /// In en, this message translates to:
  /// **'TravelBuddy may not see your photos. Take a photo instead, or allow photos in the phone\'s settings.'**
  String get photoLibraryOff;

  /// Title of the empty photo panel when adding a ticket or pass to the Wallet.
  ///
  /// In en, this message translates to:
  /// **'Add a photo of it'**
  String get walletPhotoAdd;

  /// Section heading above the kind, name and holder of a ticket or pass.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get walletSectionDetails;

  /// Section heading above the list of the traveler's medicine reminder plans.
  ///
  /// In en, this message translates to:
  /// **'Your medicines'**
  String get medYourPlans;

  /// Title of the flight search page.
  ///
  /// In en, this message translates to:
  /// **'Flights'**
  String get flightsTitle;

  /// Where the flight leaves from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get flightsFrom;

  /// Where the flight goes.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get flightsTo;

  /// Placeholder of an empty from or to field.
  ///
  /// In en, this message translates to:
  /// **'Choose an airport or city'**
  String get flightsChoosePlace;

  /// Hint of the airport search field.
  ///
  /// In en, this message translates to:
  /// **'City or airport'**
  String get flightsPlaceHint;

  /// When the airport search finds nothing.
  ///
  /// In en, this message translates to:
  /// **'No airport or city by that name.'**
  String get flightsPlaceNone;

  /// Tooltip of the button that swaps from and to.
  ///
  /// In en, this message translates to:
  /// **'Swap from and to'**
  String get flightsSwap;

  /// Section label above the flight dates.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get flightsDates;

  /// Label of the departure date.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get flightsDepart;

  /// Label of the return date and of the return flight.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get flightsReturn;

  /// Tooltip of the button that removes the return flight.
  ///
  /// In en, this message translates to:
  /// **'Make it one way'**
  String get flightsOneWay;

  /// Row that adds a return date.
  ///
  /// In en, this message translates to:
  /// **'Add a return flight'**
  String get flightsAddReturn;

  /// Section label above adults and children.
  ///
  /// In en, this message translates to:
  /// **'Travelers'**
  String get flightsWho;

  /// Label of the adults counter.
  ///
  /// In en, this message translates to:
  /// **'Adults'**
  String get flightsAdults;

  /// Label of one child's age choice.
  ///
  /// In en, this message translates to:
  /// **'Age of child {number}'**
  String flightsChildAge(int number);

  /// Row that adds a child traveler.
  ///
  /// In en, this message translates to:
  /// **'Add a child'**
  String get flightsAddChild;

  /// Tooltip of the button that removes a child.
  ///
  /// In en, this message translates to:
  /// **'Remove this child'**
  String get flightsRemoveChild;

  /// Section label above the cabin choices.
  ///
  /// In en, this message translates to:
  /// **'Cabin'**
  String get flightsCabin;

  /// Cabin class.
  ///
  /// In en, this message translates to:
  /// **'Economy'**
  String get flightsCabinEconomy;

  /// Cabin class.
  ///
  /// In en, this message translates to:
  /// **'Premium economy'**
  String get flightsCabinPremium;

  /// Cabin class.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get flightsCabinBusiness;

  /// Cabin class.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get flightsCabinFirst;

  /// Switch and filter: only flights without stops.
  ///
  /// In en, this message translates to:
  /// **'Nonstop only'**
  String get flightsNonstop;

  /// Button that searches flights.
  ///
  /// In en, this message translates to:
  /// **'Search flights'**
  String get flightsSearch;

  /// Error when from or to is missing or the same.
  ///
  /// In en, this message translates to:
  /// **'Choose where you fly from and to.'**
  String get flightsNeedPlaces;

  /// Small print under the flight search and checkout.
  ///
  /// In en, this message translates to:
  /// **'Fares come straight from the airlines, taxes and fees included. Payment goes to the airline through our booking partner.'**
  String get flightsPaidToProvider;

  /// While flights are searched.
  ///
  /// In en, this message translates to:
  /// **'Asking the airlines for fares…'**
  String get flightsSearching;

  /// Empty search result.
  ///
  /// In en, this message translates to:
  /// **'No flights match.'**
  String get flightsNone;

  /// Under the empty search result.
  ///
  /// In en, this message translates to:
  /// **'Try other dates or a nearby airport, or allow stops.'**
  String get flightsNoneHint;

  /// Sort choice.
  ///
  /// In en, this message translates to:
  /// **'Cheapest'**
  String get flightsSortCheapest;

  /// Sort choice.
  ///
  /// In en, this message translates to:
  /// **'Fastest'**
  String get flightsSortFastest;

  /// Sort choice: earliest departure.
  ///
  /// In en, this message translates to:
  /// **'Earliest'**
  String get flightsSortEarliest;

  /// A flight without stops.
  ///
  /// In en, this message translates to:
  /// **'Nonstop'**
  String get flightsNonstopLabel;

  /// How many stops a flight makes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stop} other{{count} stops}}'**
  String flightsStops(int count);

  /// How many travelers a search is for.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 traveler} other{{count} travelers}}'**
  String flightsTravelers(int count);

  /// Checked bags included per traveler.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No checked bag} =1{1 checked bag} other{{count} checked bags}}'**
  String flightsCheckedBags(int count);

  /// Cabin bags included per traveler.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No cabin bag} =1{1 cabin bag} other{{count} cabin bags}}'**
  String flightsCarryOn(int count);

  /// The fare can be refunded.
  ///
  /// In en, this message translates to:
  /// **'Refundable'**
  String get flightsRefundable;

  /// The fare cannot be refunded.
  ///
  /// In en, this message translates to:
  /// **'Not refundable'**
  String get flightsNotRefundable;

  /// Under each fare's price.
  ///
  /// In en, this message translates to:
  /// **'Total for everyone, taxes and fees included'**
  String get flightsTotalIncluded;

  /// Notice while the booking provider runs in test mode.
  ///
  /// In en, this message translates to:
  /// **'Test mode: sample fares from the provider\'s test airline. Nothing is booked or charged for real.'**
  String get flightsTestMode;

  /// When flight search is switched off or not set up.
  ///
  /// In en, this message translates to:
  /// **'Flight search in TravelBuddy is not available right now. Google Flights has these dates ready.'**
  String get flightsOff;

  /// When today's search limit is reached.
  ///
  /// In en, this message translates to:
  /// **'You have used today\'s flight searches. Try again tomorrow.'**
  String get flightsLimit;

  /// When the search fails for lack of network or provider.
  ///
  /// In en, this message translates to:
  /// **'The airlines are not answering. Check your connection and try again.'**
  String get flightsOffline;

  /// Button that repeats a failed request.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get flightsRetry;

  /// Button that opens Google Flights with the search filled in.
  ///
  /// In en, this message translates to:
  /// **'Open Google Flights'**
  String get flightsOpenGoogle;

  /// When the chosen fare was taken or expired.
  ///
  /// In en, this message translates to:
  /// **'This fare is no longer available. Search again for current fares.'**
  String get flightsOfferGone;

  /// When the airline refuses the booking details.
  ///
  /// In en, this message translates to:
  /// **'The airline did not accept these details. Check the names and the date of birth.'**
  String get flightsRefused;

  /// When a booking was sent but no answer came back.
  ///
  /// In en, this message translates to:
  /// **'The airline\'s answer did not arrive. Check your email for a confirmation before you try again.'**
  String get flightsUnconfirmed;

  /// When search works but booking in the app is not open yet.
  ///
  /// In en, this message translates to:
  /// **'Booking inside TravelBuddy opens soon. Until then, book this fare with the airline or on Google Flights.'**
  String get flightsBookingOff;

  /// Button back to the search results.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get flightsSearchAgain;

  /// Title of the checkout page.
  ///
  /// In en, this message translates to:
  /// **'Review and book'**
  String get flightsReview;

  /// Label above the total price at checkout.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get flightsTotalToPay;

  /// Under the total price.
  ///
  /// In en, this message translates to:
  /// **'Includes {amount} in taxes and fees'**
  String flightsTaxIncluded(String amount);

  /// While the fare is re-checked.
  ///
  /// In en, this message translates to:
  /// **'Checking the fare with the airline…'**
  String get flightsCheckingPrice;

  /// When the fare was last re-checked.
  ///
  /// In en, this message translates to:
  /// **'Fare checked with the airline at {time}'**
  String flightsPriceChecked(String time);

  /// When the airline's price differs from the one first shown.
  ///
  /// In en, this message translates to:
  /// **'The fare changed from {was} to {now}. Check it before you book.'**
  String flightsPriceChanged(String was, String now);

  /// Label of the outbound flight.
  ///
  /// In en, this message translates to:
  /// **'Outbound'**
  String get flightsOutbound;

  /// Connection time between two flights.
  ///
  /// In en, this message translates to:
  /// **'{time} to change planes in {place}'**
  String flightsLayover(String time, String place);

  /// When another airline flies the plane.
  ///
  /// In en, this message translates to:
  /// **'Operated by {airline}'**
  String flightsOperatedBy(String airline);

  /// Section label above bags, changes and refunds.
  ///
  /// In en, this message translates to:
  /// **'Bags and rules'**
  String get flightsRules;

  /// Row title: changing the booking.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get flightsChanges;

  /// Row title: refunding the booking.
  ///
  /// In en, this message translates to:
  /// **'Refunds'**
  String get flightsRefunds;

  /// A change or refund is allowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get flightsRuleYes;

  /// A change or refund is allowed for a fee.
  ///
  /// In en, this message translates to:
  /// **'Allowed, fee {amount}'**
  String flightsRuleFee(String amount);

  /// A change or refund is not allowed.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get flightsRuleNo;

  /// When the airline did not say.
  ///
  /// In en, this message translates to:
  /// **'Ask the airline'**
  String get flightsRuleAsk;

  /// Label of one traveler's details.
  ///
  /// In en, this message translates to:
  /// **'Traveler {number}'**
  String flightsTraveler(int number);

  /// Traveler type.
  ///
  /// In en, this message translates to:
  /// **'Adult'**
  String get flightsAdult;

  /// Traveler type.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get flightsChild;

  /// Above each traveler's details.
  ///
  /// In en, this message translates to:
  /// **'Names exactly as on the passport.'**
  String get flightsNamesAsPassport;

  /// Label of the title choice (Mr, Ms…).
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get flightsTitleField;

  /// Title.
  ///
  /// In en, this message translates to:
  /// **'Mr'**
  String get flightsTitleMr;

  /// Title.
  ///
  /// In en, this message translates to:
  /// **'Ms'**
  String get flightsTitleMs;

  /// Title.
  ///
  /// In en, this message translates to:
  /// **'Mrs'**
  String get flightsTitleMrs;

  /// Title.
  ///
  /// In en, this message translates to:
  /// **'Miss'**
  String get flightsTitleMiss;

  /// Title.
  ///
  /// In en, this message translates to:
  /// **'Dr'**
  String get flightsTitleDr;

  /// Field: first and middle names as on the passport.
  ///
  /// In en, this message translates to:
  /// **'Given names'**
  String get flightsGivenNames;

  /// Field: family name as on the passport.
  ///
  /// In en, this message translates to:
  /// **'Surname'**
  String get flightsFamilyName;

  /// Field.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get flightsBornOn;

  /// Label of the airline's required sex field.
  ///
  /// In en, this message translates to:
  /// **'Sex, as on the passport'**
  String get flightsSex;

  /// Passport sex: F.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get flightsFemale;

  /// Passport sex: M.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get flightsMale;

  /// Section label above email and phone.
  ///
  /// In en, this message translates to:
  /// **'Contact for the airline'**
  String get flightsContact;

  /// Under the contact section label.
  ///
  /// In en, this message translates to:
  /// **'The airline sends schedule changes and delays here.'**
  String get flightsContactHint;

  /// Field.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get flightsEmail;

  /// Field.
  ///
  /// In en, this message translates to:
  /// **'Mobile number with country code'**
  String get flightsPhone;

  /// Checkbox before booking.
  ///
  /// In en, this message translates to:
  /// **'I have checked the names and accept the airline\'s conditions of carriage.'**
  String get flightsAccept;

  /// Row that opens the airline's conditions.
  ///
  /// In en, this message translates to:
  /// **'Airline\'s conditions of carriage'**
  String get flightsConditions;

  /// Error when a field is empty.
  ///
  /// In en, this message translates to:
  /// **'Fill in every traveler\'s details to book.'**
  String get flightsMissing;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get flightsBadEmail;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'Enter the mobile number with + and the country code.'**
  String get flightsBadPhone;

  /// Error when the conditions are not accepted.
  ///
  /// In en, this message translates to:
  /// **'Tick the box to accept the airline\'s conditions.'**
  String get flightsAcceptFirst;

  /// Button that books the flight.
  ///
  /// In en, this message translates to:
  /// **'Book for {amount}'**
  String flightsBook(String amount);

  /// While the booking is made.
  ///
  /// In en, this message translates to:
  /// **'Booking with the airline…'**
  String get flightsBooking;

  /// Heading after a booking.
  ///
  /// In en, this message translates to:
  /// **'You\'re booked'**
  String get flightsBooked;

  /// Label of the airline's booking reference (PNR).
  ///
  /// In en, this message translates to:
  /// **'Booking reference'**
  String get flightsReference;

  /// Under the booking reference.
  ///
  /// In en, this message translates to:
  /// **'Use it to check in and manage the booking with {airline}.'**
  String flightsReferenceHint(String airline);

  /// Tooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy the booking reference'**
  String get flightsCopy;

  /// Shown after copying.
  ///
  /// In en, this message translates to:
  /// **'Booking reference copied'**
  String get flightsCopied;

  /// Label of the price paid.
  ///
  /// In en, this message translates to:
  /// **'Total paid'**
  String get flightsTotalPaid;

  /// After a booking.
  ///
  /// In en, this message translates to:
  /// **'Saved in your Wallet with the booking reference.'**
  String get flightsSavedWallet;

  /// Button that closes the booking.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get flightsDone;

  /// Wallet item title of a booked flight.
  ///
  /// In en, this message translates to:
  /// **'Flight {from} to {to}'**
  String flightsWalletTitle(String from, String to);

  /// On a booking made in the provider's test mode.
  ///
  /// In en, this message translates to:
  /// **'Test booking: not a real ticket.'**
  String get flightsTestBooking;

  /// A flight time in whole hours.
  ///
  /// In en, this message translates to:
  /// **'{h} h'**
  String flightsHours(int h);

  /// Switch in the add-traveler dialog: this person is a child (hotels and airlines price children by age).
  ///
  /// In en, this message translates to:
  /// **'Child under 18'**
  String get travelerChild;

  /// Label of the child's age picker in the add-traveler dialog.
  ///
  /// In en, this message translates to:
  /// **'Age today'**
  String get travelerChildAge;

  /// An age choice in the add-traveler dialog.
  ///
  /// In en, this message translates to:
  /// **'{age, plural, =0{Under 1 year} =1{1 year} other{{age} years}}'**
  String travelerAgeYears(int age);

  /// Shown after a child's name in trip traveler lists, e.g. 'Sofía (age 7)'.
  ///
  /// In en, this message translates to:
  /// **'age {age}'**
  String travelerChildAgeShort(int age);

  /// Title of the hotel search page.
  ///
  /// In en, this message translates to:
  /// **'Hotels'**
  String get staysTitle;

  /// Label of the place to search hotels around.
  ///
  /// In en, this message translates to:
  /// **'Where to stay'**
  String get staysWhere;

  /// The place row before one is chosen.
  ///
  /// In en, this message translates to:
  /// **'Choose a city or area'**
  String get staysChoosePlace;

  /// Button that searches hotels.
  ///
  /// In en, this message translates to:
  /// **'Search hotels'**
  String get staysSearch;

  /// Error: no place chosen for the hotel search.
  ///
  /// In en, this message translates to:
  /// **'Choose where you want to stay.'**
  String get staysNeedPlace;

  /// Error: too many nights.
  ///
  /// In en, this message translates to:
  /// **'A stay can be at most 30 nights.'**
  String get staysTooLong;

  /// Number of nights of a hotel stay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night} other{{count} nights}}'**
  String staysNights(int count);

  /// Number of hotel rooms.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 room} other{{count} rooms}}'**
  String staysRooms(int count);

  /// Label of the rooms stepper.
  ///
  /// In en, this message translates to:
  /// **'Rooms'**
  String get staysRoomsLabel;

  /// Footnote under hotel searches and prices.
  ///
  /// In en, this message translates to:
  /// **'Prices come straight from the hotels, for the whole stay. Payment goes to the hotel through our booking partner.'**
  String get staysPaidToProvider;

  /// Shown while hotels are searched.
  ///
  /// In en, this message translates to:
  /// **'Asking hotels for prices…'**
  String get staysSearching;

  /// Notice when hotels come from the provider's test mode.
  ///
  /// In en, this message translates to:
  /// **'Test mode: sample hotels from the provider\'s test system. Nothing is booked or charged for real.'**
  String get staysTestMode;

  /// Sort hotels by review score.
  ///
  /// In en, this message translates to:
  /// **'Best rated'**
  String get staysSortRating;

  /// No hotel results.
  ///
  /// In en, this message translates to:
  /// **'No hotels found for these dates here. Try other dates or a nearby area.'**
  String get staysNone;

  /// Button that opens Booking.com with the stay filled in.
  ///
  /// In en, this message translates to:
  /// **'Open Booking.com'**
  String get staysOpenBookingCom;

  /// Under a hotel price: the price is for the whole stay.
  ///
  /// In en, this message translates to:
  /// **'{nights, plural, =1{Total for 1 night, taxes included} other{Total for {nights} nights, taxes included}}'**
  String staysTotalFor(int nights);

  /// Extra paid at the hotel on top of the price.
  ///
  /// In en, this message translates to:
  /// **'+ {amount} at the hotel'**
  String staysPlusAtHotel(String amount);

  /// Screen reader label for the hotel's star rating.
  ///
  /// In en, this message translates to:
  /// **'{count}-star hotel'**
  String staysStars(int count);

  /// Number of guest reviews.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String staysReviews(int count);

  /// Title of the rooms and rates page.
  ///
  /// In en, this message translates to:
  /// **'Choose a room'**
  String get staysChooseRoom;

  /// Hotel's earliest check-in time (hotel's local clock).
  ///
  /// In en, this message translates to:
  /// **'Check-in from {time}'**
  String staysCheckInAfter(String time);

  /// Hotel's latest check-out time.
  ///
  /// In en, this message translates to:
  /// **'Check-out by {time}'**
  String staysCheckOutBefore(String time);

  /// No rooms available.
  ///
  /// In en, this message translates to:
  /// **'No rooms left for these dates. Try other dates or another hotel.'**
  String get staysNoRooms;

  /// A room without a name from the hotel.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get staysRoom;

  /// Note that cancellation deadlines are shown in the phone's time zone.
  ///
  /// In en, this message translates to:
  /// **'Times are in your phone\'s time zone.'**
  String get staysLocalTimes;

  /// Rate with no meals.
  ///
  /// In en, this message translates to:
  /// **'Room only'**
  String get staysRoomOnly;

  /// Rate with breakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast included'**
  String get staysBreakfast;

  /// Half board rate.
  ///
  /// In en, this message translates to:
  /// **'Breakfast and dinner included'**
  String get staysHalfBoard;

  /// Full board rate.
  ///
  /// In en, this message translates to:
  /// **'All meals included'**
  String get staysFullBoard;

  /// All-inclusive rate.
  ///
  /// In en, this message translates to:
  /// **'All inclusive'**
  String get staysAllInclusive;

  /// Rate refundable in full until a date and time.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation until {when}'**
  String staysFreeCancelUntil(String when);

  /// Rate with a partial refund.
  ///
  /// In en, this message translates to:
  /// **'Partly refundable'**
  String get staysPartRefund;

  /// Rate with no refund.
  ///
  /// In en, this message translates to:
  /// **'Non-refundable'**
  String get staysNoRefund;

  /// Rate paid at the hotel, not in the app.
  ///
  /// In en, this message translates to:
  /// **'Pay at the hotel'**
  String get staysPayAtHotel;

  /// Button on a rate.
  ///
  /// In en, this message translates to:
  /// **'Choose this room'**
  String get staysChoose;

  /// Section on the hotel review page.
  ///
  /// In en, this message translates to:
  /// **'Your stay'**
  String get staysYourStay;

  /// Section with the cancellation terms.
  ///
  /// In en, this message translates to:
  /// **'Cancellation'**
  String get staysCancellation;

  /// One step of a partial refund.
  ///
  /// In en, this message translates to:
  /// **'{amount} back if cancelled before {when}'**
  String staysRefundBefore(String amount, String when);

  /// Amount paid at the hotel on top of the price.
  ///
  /// In en, this message translates to:
  /// **'Plus {amount} paid at the hotel (for example city tax)'**
  String staysDueAtHotel(String amount);

  /// While the rate is priced again.
  ///
  /// In en, this message translates to:
  /// **'Checking the price with the hotel…'**
  String get staysChecking;

  /// After the price was checked.
  ///
  /// In en, this message translates to:
  /// **'Price checked with the hotel at {time}'**
  String staysChecked(String time);

  /// Booking in the app not open yet.
  ///
  /// In en, this message translates to:
  /// **'Booking inside TravelBuddy opens soon. Until then, book this room on Booking.com; your dates and guests are filled in.'**
  String get staysBookingSoon;

  /// A rate paid at the hotel cannot be booked in the app.
  ///
  /// In en, this message translates to:
  /// **'This rate is paid at the hotel, so it is booked with the hotel: Booking.com has your dates and guests filled in.'**
  String get staysPayAtHotelNote;

  /// Section with the name the room is booked in.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get staysLeadGuest;

  /// Hint above the guest's name fields.
  ///
  /// In en, this message translates to:
  /// **'The room is booked in this name. Bring a matching ID to check in.'**
  String get staysLeadGuestHint;

  /// Field for special requests.
  ///
  /// In en, this message translates to:
  /// **'Requests for the hotel (optional)'**
  String get staysRequests;

  /// Hint in the special requests field.
  ///
  /// In en, this message translates to:
  /// **'For example a quiet room or a late arrival. No health details.'**
  String get staysRequestsHint;

  /// Checkbox before booking a hotel.
  ///
  /// In en, this message translates to:
  /// **'I have checked the name and dates and accept the hotel\'s cancellation terms and conditions.'**
  String get staysAccept;

  /// Error: checkbox not ticked.
  ///
  /// In en, this message translates to:
  /// **'Tick the box to confirm the name, dates and cancellation terms.'**
  String get staysAcceptFirst;

  /// Button back to the rooms when a rate is gone.
  ///
  /// In en, this message translates to:
  /// **'Other rooms'**
  String get staysOtherRooms;

  /// Button while booking.
  ///
  /// In en, this message translates to:
  /// **'Booking with the hotel…'**
  String get staysBooking;

  /// Under the hotel booking reference.
  ///
  /// In en, this message translates to:
  /// **'Show it at check-in and use it to manage the booking with the hotel.'**
  String get staysReferenceHint;

  /// Booked in the provider's test mode.
  ///
  /// In en, this message translates to:
  /// **'Test booking: not a real reservation.'**
  String get staysTestBooking;

  /// Plan page when the trip's plan has been removed.
  ///
  /// In en, this message translates to:
  /// **'This trip has no plan'**
  String get planNone;

  /// Under planNone; name is the guide's name.
  ///
  /// In en, this message translates to:
  /// **'Ask {name} to plan it: her plan, with its sources, appears here.'**
  String planNoneBody(String name);

  /// Settle-up line when the phone's owner is the one who pays. {to} is another traveler's name, {amount} formatted money.
  ///
  /// In en, this message translates to:
  /// **'You pay {to} {amount}'**
  String costYouPay(String to, String amount);

  /// Settle-up line when another traveler pays the phone's owner. {from} is that traveler's name, {amount} formatted money.
  ///
  /// In en, this message translates to:
  /// **'{from} pays you {amount}'**
  String costPaysYou(String from, String amount);

  /// Label of a text field on the Where you are screen, shown when the phone's location is refused or off: the traveler types their place instead.
  ///
  /// In en, this message translates to:
  /// **'Or type where you are'**
  String get hereTypeLabel;

  /// Hint under that field.
  ///
  /// In en, this message translates to:
  /// **'A street, station or landmark, with the city'**
  String get hereTypeHint;

  /// Button that uses the typed place as where the traveler is.
  ///
  /// In en, this message translates to:
  /// **'Use this place'**
  String get hereTypeUse;

  /// Note under a typed place on the Where you are screen. {name} is the guide's name (default Lina); keep it in a form that needs no grammatical case.
  ///
  /// In en, this message translates to:
  /// **'You typed this place. {name} uses it until the phone\'s location is allowed.'**
  String hereTypedNote(String name);

  /// Button to change the typed place.
  ///
  /// In en, this message translates to:
  /// **'Type another place'**
  String get hereTypeAgain;

  /// Notice at the top of the New trip screen when it reopens with the fields of a trip that was being typed when the phone closed the app.
  ///
  /// In en, this message translates to:
  /// **'You were adding this trip when TravelBuddy closed. Everything you entered is still here.'**
  String get tripDraftRestored;

  /// Button in that notice: clears the fields to begin a new trip from nothing.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get tripDraftStartOver;

  /// Heading on the ride record: a photo of the ID card many taxi drivers must display.
  ///
  /// In en, this message translates to:
  /// **'Driver\'s ID card (optional)'**
  String get rideIdPhoto;

  /// Note under that heading in the ride editor.
  ///
  /// In en, this message translates to:
  /// **'Where drivers show an ID card, a photo of it helps if you ever need to find the car again.'**
  String get rideIdPhotoNote;

  /// Label of a field on the ride editor: the pick-up place. Filled in when the app already knows where the traveler is.
  ///
  /// In en, this message translates to:
  /// **'Where you got in (optional)'**
  String get ridePlace;

  /// Line of a shared ride record: where the ride started.
  ///
  /// In en, this message translates to:
  /// **'Picked up at: {place}'**
  String rideSharePlace(String place);

  /// Heading of a card in the conversation: the guide prepared something that only happens when the traveler taps Confirm. {name} is the guide's name.
  ///
  /// In en, this message translates to:
  /// **'{name} needs your OK'**
  String tapTitle(String name);

  /// Button on that card: do it.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get tapConfirm;

  /// Button on that card: do not do it.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get tapNotNow;

  /// What the card asks: keep this note for the guide (an allergy, a preference).
  ///
  /// In en, this message translates to:
  /// **'Remember this'**
  String get tapRemember;

  /// What the card asks: delete every note the guide keeps.
  ///
  /// In en, this message translates to:
  /// **'Forget everything remembered'**
  String get tapForgetAll;

  /// What the card asks.
  ///
  /// In en, this message translates to:
  /// **'Add a traveler to the trip'**
  String get tapAddTraveler;

  /// What the card asks.
  ///
  /// In en, this message translates to:
  /// **'Delete this trip'**
  String get tapDeleteTrip;

  /// What the card asks: keep a ticket or pass in the Wallet (use the Wallet tab's name).
  ///
  /// In en, this message translates to:
  /// **'Save to the Wallet'**
  String get tapSaveWallet;

  /// What the card asks: mark a ticket as used.
  ///
  /// In en, this message translates to:
  /// **'Mark as used'**
  String get tapMarkUsed;

  /// What the card asks: mark a ticket as not used again.
  ///
  /// In en, this message translates to:
  /// **'Mark as not used'**
  String get tapMarkNotUsed;

  /// What the card asks.
  ///
  /// In en, this message translates to:
  /// **'Delete from the Wallet'**
  String get tapDeleteWallet;

  /// What the card asks (use the child card's name in the app).
  ///
  /// In en, this message translates to:
  /// **'Save the child card'**
  String get tapSaveChildCard;

  /// What the card asks.
  ///
  /// In en, this message translates to:
  /// **'Delete the child card'**
  String get tapDeleteChildCard;

  /// What the card asks.
  ///
  /// In en, this message translates to:
  /// **'Confirm the medicine and turn on its reminders'**
  String get tapConfirmMedicine;

  /// What the card asks.
  ///
  /// In en, this message translates to:
  /// **'Delete the medicine and its history'**
  String get tapDeleteMedicine;

  /// What the card asks: note a medicine dose as taken or skipped.
  ///
  /// In en, this message translates to:
  /// **'Record the dose'**
  String get tapRecordDose;

  /// What the card asks.
  ///
  /// In en, this message translates to:
  /// **'Change how reminders show medicine names'**
  String get tapMedicineNames;

  /// What the card asks; the setting and its new value follow.
  ///
  /// In en, this message translates to:
  /// **'Change a setting'**
  String get tapSetting;

  /// What the card asks: the app's Delete everything.
  ///
  /// In en, this message translates to:
  /// **'Delete everything on this phone'**
  String get tapDeleteAll;

  /// What the card asks: delete a copy of unreadable data the app set aside.
  ///
  /// In en, this message translates to:
  /// **'Delete the copy kept after a recovery'**
  String get tapDiscardSetAside;

  /// What the card asks when no better words exist.
  ///
  /// In en, this message translates to:
  /// **'Go ahead'**
  String get tapGoAhead;

  /// Title of the Help page for a lost wallet, bank cards or passport.
  ///
  /// In en, this message translates to:
  /// **'Lost wallet or cards'**
  String get lostTitle;

  /// Subtitle of that page's row on the Help tab.
  ///
  /// In en, this message translates to:
  /// **'Calm steps, in order'**
  String get lostSubtitle;

  /// Line above the numbered steps.
  ///
  /// In en, this message translates to:
  /// **'One step at a time. Tap a step when it is done.'**
  String get lostIntro;

  /// Notice at the top of the page.
  ///
  /// In en, this message translates to:
  /// **'In danger or hurt? Call the emergency number first.'**
  String get lostDanger;

  /// Button on that notice: back to the Help tab, where the emergency numbers are.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers'**
  String get lostEmergencyNumbers;

  /// Button: opens the phone's maps app searching for police stations nearby.
  ///
  /// In en, this message translates to:
  /// **'Nearest police station'**
  String get lostFindPolice;

  /// Step 1.
  ///
  /// In en, this message translates to:
  /// **'Check your bags and pockets, then think back to where you last paid. If it was a shop or a taxi, call them.'**
  String get lostStepSearch;

  /// Step 2.
  ///
  /// In en, this message translates to:
  /// **'Block your cards now, even if the wallet may turn up: in your bank\'s app, or on the phone number on its website.'**
  String get lostStepBlock;

  /// Step 3.
  ///
  /// In en, this message translates to:
  /// **'Report it at the nearest police station and ask for a report number: banks and insurers ask for it.'**
  String get lostStepPolice;

  /// Step 4.
  ///
  /// In en, this message translates to:
  /// **'If your passport or ID was in it, contact your country\'s embassy or consulate for a replacement.'**
  String get lostStepPassport;

  /// Step 5: the app's Wallet tab (use the tab's name), not the lost wallet.
  ///
  /// In en, this message translates to:
  /// **'Your tickets, passes and bookings in TravelBuddy\'s Wallet are still on this phone.'**
  String get lostStepWallet;

  /// Line on the card that asks to save a ticket to the Wallet: the camera photo the traveler showed the guide is kept with it, to show at the gate.
  ///
  /// In en, this message translates to:
  /// **'The photo you showed is kept as the original.'**
  String get tapKeepsPhoto;

  /// Section heading on the hotel search form: who is staying (adults and children).
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get staysWho;

  /// How many people stay in the hotel, in the summary line under the search ('3 nights · 3 guests').
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 guest} other{{count} guests}}'**
  String staysGuestCount(int count);

  /// Shown on the hotel checkout when the lead guest's given name or family name is missing.
  ///
  /// In en, this message translates to:
  /// **'Fill in the guest\'s name to book.'**
  String get staysMissing;

  /// Heading and button on the Your data page: save or send a copy of everything the app keeps on this phone.
  ///
  /// In en, this message translates to:
  /// **'Export my data'**
  String get privacyExport;

  /// Under the Export heading. {name} is the guide's name (Lina by default).
  ///
  /// In en, this message translates to:
  /// **'A file with your trips, travellers, wallet, child cards, rides, medicines and what {name} remembers, with their photos. You choose where to save or send it; TravelBuddy sends it nowhere.'**
  String privacyExportText(String name);

  /// Subject line when the export is shared by e-mail.
  ///
  /// In en, this message translates to:
  /// **'My TravelBuddy data'**
  String get privacyExportSubject;

  /// Shown briefly when writing the export file failed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be made. Try again.'**
  String get privacyExportFailed;

  /// Title of the page for travelling with children: toilets, baby changing and more nearby.
  ///
  /// In en, this message translates to:
  /// **'Family needs'**
  String get familyTitle;

  /// Under the Family needs row on the Help page.
  ///
  /// In en, this message translates to:
  /// **'Toilets, baby changing, nursing rooms nearby'**
  String get familySubtitle;

  /// Top of the Family needs page.
  ///
  /// In en, this message translates to:
  /// **'Each button opens your maps app at what is near you. Opening hours, access and reviews are as the maps app shows them; check them there.'**
  String get familyIntro;

  /// Under each family need button.
  ///
  /// In en, this message translates to:
  /// **'Opens your maps app nearby'**
  String get familyOpensMaps;

  /// Public toilets nearby.
  ///
  /// In en, this message translates to:
  /// **'Toilets'**
  String get familyToilets;

  /// A room to change a baby's nappy.
  ///
  /// In en, this message translates to:
  /// **'Baby-changing room'**
  String get familyChanging;

  /// A room for breastfeeding or feeding a baby.
  ///
  /// In en, this message translates to:
  /// **'Nursing room'**
  String get familyNursing;

  /// A chemist's shop.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get familyPharmacy;

  /// An outdoor play area for children.
  ///
  /// In en, this message translates to:
  /// **'Playground'**
  String get familyPlayground;

  /// Restaurants suitable for children.
  ///
  /// In en, this message translates to:
  /// **'Family-friendly places to eat'**
  String get familyFood;

  /// Note on the Family needs page. {name} is the guide's name.
  ///
  /// In en, this message translates to:
  /// **'With a stroller: ask {name} for a route. She flags a station or route with stairs only, and says \"not known\" when the source does not say whether there is a lift.'**
  String familyStroller(String name);

  /// Note on the Family needs page. {name} is the guide's name.
  ///
  /// In en, this message translates to:
  /// **'Child fares and free ages differ by operator. {name} marks a child fare as an estimate unless she shows its source.'**
  String familyFares(String name);

  /// Button on a booking made in the app, and the confirm button in the cancel dialog.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get walletCancelBooking;

  /// Title of the dialog showing the airline's cancellation terms.
  ///
  /// In en, this message translates to:
  /// **'Cancel this booking?'**
  String get walletCancelTitle;

  /// In the cancel dialog. {amount} is a price with currency.
  ///
  /// In en, this message translates to:
  /// **'The airline refunds {amount}.'**
  String walletCancelRefund(String amount);

  /// In the cancel dialog when the airline refunds nothing.
  ///
  /// In en, this message translates to:
  /// **'This fare has no refund.'**
  String get walletCancelNoRefund;

  /// In the cancel dialog when the refund amount is unknown.
  ///
  /// In en, this message translates to:
  /// **'The airline has not said how much it refunds.'**
  String get walletCancelRefundUnknown;

  /// Where the refund goes: the card or account that paid.
  ///
  /// In en, this message translates to:
  /// **'It goes back to the way the booking was paid.'**
  String get walletCancelToPayment;

  /// Where the refund goes: a voucher.
  ///
  /// In en, this message translates to:
  /// **'It comes as an airline voucher, not money.'**
  String get walletCancelToVoucher;

  /// In the cancel dialog when airline credits are issued.
  ///
  /// In en, this message translates to:
  /// **'The airline also issues credit for a later flight.'**
  String get walletCancelCredits;

  /// In the cancel dialog. {time} is a date and time.
  ///
  /// In en, this message translates to:
  /// **'These terms hold until {time}.'**
  String walletCancelUntil(String time);

  /// In the cancel dialog for a booking made in test mode.
  ///
  /// In en, this message translates to:
  /// **'Test booking: nobody paid, so no money moves.'**
  String get walletCancelTest;

  /// Dialog button that closes without cancelling.
  ///
  /// In en, this message translates to:
  /// **'Keep booking'**
  String get walletCancelKeep;

  /// Shown briefly after the airline confirmed the cancellation.
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled.'**
  String get walletCancelled;

  /// Added to the booking's notes after cancelling. {amount} is a price, or a dash when none.
  ///
  /// In en, this message translates to:
  /// **'Cancelled with the airline. Refund: {amount}'**
  String walletCancelledNote(String amount);

  /// Status badge of a cancelled booking.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get walletStatusCancelled;

  /// Banner on a cancelled booking. {date} is a date.
  ///
  /// In en, this message translates to:
  /// **'Cancelled with the airline on {date}.'**
  String walletCancelledBanner(String date);

  /// The server refused: the booking belongs to another phone.
  ///
  /// In en, this message translates to:
  /// **'This booking was made on another phone. Cancel it with the airline, using the reference.'**
  String get walletCancelNotYours;

  /// The airline refused to cancel through the app.
  ///
  /// In en, this message translates to:
  /// **'The airline cannot cancel it here. Contact the airline with the reference.'**
  String get walletCancelRefused;

  /// The cancellation terms expired before confirming.
  ///
  /// In en, this message translates to:
  /// **'Those terms ran out. Ask again for the current terms.'**
  String get walletCancelExpired;

  /// No network or no answer while asking.
  ///
  /// In en, this message translates to:
  /// **'No answer from the airline. Nothing was cancelled; try again.'**
  String get walletCancelOffline;

  /// The confirm was sent but no answer came.
  ///
  /// In en, this message translates to:
  /// **'The answer was lost on the way. Check your email before trying again: the booking may be cancelled.'**
  String get walletCancelUnconfirmed;

  /// Daily limit reached.
  ///
  /// In en, this message translates to:
  /// **'This phone has asked too often today. Try again tomorrow.'**
  String get walletCancelLimit;

  /// Cancelling is switched off.
  ///
  /// In en, this message translates to:
  /// **'Cancelling in TravelBuddy is not open right now. Contact the airline with the reference.'**
  String get walletCancelOff;

  /// Title of the check-in timer page: if the traveler does not check in by a time, their contact is e-mailed.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get checkInTitle;

  /// Under the Check-in row on the Help page.
  ///
  /// In en, this message translates to:
  /// **'If you don\'t check in on time, someone you trust is e-mailed'**
  String get checkInSubtitle;

  /// Top of the check-in page.
  ///
  /// In en, this message translates to:
  /// **'Going somewhere alone? Set a time. If you have not checked in shortly after it, your contact gets one e-mail with your plan and, if you choose, where you were. The TravelBuddy server sends it, so it works even if your phone is off or lost.'**
  String get checkInIntro;

  /// Shown while the server has check-in alerts off.
  ///
  /// In en, this message translates to:
  /// **'Check-in alerts are not switched on yet. When they are, you can set one here.'**
  String get checkInOff;

  /// Heading above the contact's name and e-mail.
  ///
  /// In en, this message translates to:
  /// **'Who is told'**
  String get checkInWho;

  /// Field: the traveler's name as their contact knows it; used in the e-mail.
  ///
  /// In en, this message translates to:
  /// **'Your name, as they know you'**
  String get checkInYourName;

  /// Field: the contact's name.
  ///
  /// In en, this message translates to:
  /// **'Their name'**
  String get checkInContactName;

  /// Field: the contact's e-mail address.
  ///
  /// In en, this message translates to:
  /// **'Their e-mail'**
  String get checkInContactEmail;

  /// Error under a name field with digits or symbols.
  ///
  /// In en, this message translates to:
  /// **'Use letters only.'**
  String get checkInNameInvalid;

  /// Error under the e-mail field.
  ///
  /// In en, this message translates to:
  /// **'Enter an e-mail address.'**
  String get checkInEmailInvalid;

  /// Button: e-mails the contact a link to confirm they agree.
  ///
  /// In en, this message translates to:
  /// **'Ask them to confirm'**
  String get checkInAsk;

  /// After asking the contact. {contact} is the contact's name (keep it in the base form).
  ///
  /// In en, this message translates to:
  /// **'We e-mailed {contact} a link. You can start once they press Confirm in it.'**
  String checkInAsked(String contact);

  /// Button: asks the server whether the contact has confirmed.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get checkInRecheck;

  /// {contact} is the contact's name.
  ///
  /// In en, this message translates to:
  /// **'{contact} has confirmed their address.'**
  String checkInConfirmed(String contact);

  /// {contact} is the contact's name.
  ///
  /// In en, this message translates to:
  /// **'{contact} has stopped e-mails from TravelBuddy. Choose someone else.'**
  String checkInStopped(String contact);

  /// Heading above the time choices.
  ///
  /// In en, this message translates to:
  /// **'When will you check in?'**
  String get checkInWhen;

  /// A chip: a number of minutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String checkInChipMinutes(int minutes);

  /// A chip: a number of hours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String checkInChipHours(int hours);

  /// Chip: opens a clock to choose the check-in time.
  ///
  /// In en, this message translates to:
  /// **'Pick a time'**
  String get checkInPickTime;

  /// The chosen check-in time. {time} is a clock time.
  ///
  /// In en, this message translates to:
  /// **'Check in by {time}'**
  String checkInDueText(String time);

  /// Error when the picked time is too soon or too late.
  ///
  /// In en, this message translates to:
  /// **'Pick a time between 5 minutes and 24 hours from now.'**
  String get checkInTimeInvalid;

  /// Heading above the grace period choices (10, 15, 30 min).
  ///
  /// In en, this message translates to:
  /// **'E-mail them after'**
  String get checkInGrace;

  /// {contact} is the contact's name; {minutes} is 10, 15 or 30.
  ///
  /// In en, this message translates to:
  /// **'If you have not checked in {minutes} minutes after that time, {contact} gets one e-mail.'**
  String checkInGraceText(String contact, int minutes);

  /// Field: where the traveler is going, sent in the alert.
  ///
  /// In en, this message translates to:
  /// **'Your plan (optional)'**
  String get checkInPlan;

  /// Hint inside the plan field.
  ///
  /// In en, this message translates to:
  /// **'Where you are going and how you will get back'**
  String get checkInPlanHint;

  /// Switch: share the last known location in the alert.
  ///
  /// In en, this message translates to:
  /// **'Include where I am'**
  String get checkInShare;

  /// Under the location switch.
  ///
  /// In en, this message translates to:
  /// **'Sent only if you miss the check-in: your last known position, with its time and accuracy.'**
  String get checkInShareText;

  /// Button: starts the check-in timer.
  ///
  /// In en, this message translates to:
  /// **'Start check-in'**
  String get checkInStart;

  /// Heading of the channel list: e-mail, SMS, app.
  ///
  /// In en, this message translates to:
  /// **'How they are told'**
  String get checkInChannels;

  /// Channel row. {contact} is the contact's name.
  ///
  /// In en, this message translates to:
  /// **'E-mail to {contact}'**
  String checkInChannelEmail(String contact);

  /// Channel row before a contact is entered.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get checkInChannelEmailAny;

  /// Channel row.
  ///
  /// In en, this message translates to:
  /// **'Text message (SMS)'**
  String get checkInChannelSms;

  /// Channel row.
  ///
  /// In en, this message translates to:
  /// **'Notification in their TravelBuddy app'**
  String get checkInChannelApp;

  /// Channel status: set up.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get checkInReady;

  /// Channel status: not built yet.
  ///
  /// In en, this message translates to:
  /// **'Not available yet'**
  String get checkInNotAvailable;

  /// Channel status. {time} is a clock time.
  ///
  /// In en, this message translates to:
  /// **'Sent at {time}'**
  String checkInSentAt(String time);

  /// Channel status: the e-mail failed.
  ///
  /// In en, this message translates to:
  /// **'Could not be sent'**
  String get checkInNotSent;

  /// Label above the big check-in time.
  ///
  /// In en, this message translates to:
  /// **'Check in by'**
  String get checkInBy;

  /// Time left until the check-in time.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min left'**
  String checkInLeftHours(int hours, int minutes);

  /// Time left until the check-in time.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min left'**
  String checkInLeftMinutes(int minutes);

  /// {contact} is the contact's name; {time} a clock time.
  ///
  /// In en, this message translates to:
  /// **'If you have not checked in, {contact} is e-mailed at {time}.'**
  String checkInAlertAt(String contact, String time);

  /// {contact} is the contact's name; {time} a clock time.
  ///
  /// In en, this message translates to:
  /// **'Your check-in time has passed. Check in now, or {contact} is e-mailed at {time}.'**
  String checkInOverdue(String contact, String time);

  /// Main button of a running check-in.
  ///
  /// In en, this message translates to:
  /// **'I\'m safe: end check-in'**
  String get checkInSafe;

  /// Button: moves the check-in time 30 minutes later.
  ///
  /// In en, this message translates to:
  /// **'Add 30 minutes'**
  String get checkInExtend;

  /// Message after ending a check-in in time.
  ///
  /// In en, this message translates to:
  /// **'Check-in ended. Nothing was sent.'**
  String get checkInEnded;

  /// Message after ending a missed check-in. {contact} is the contact's name.
  ///
  /// In en, this message translates to:
  /// **'Check-in ended. Tell {contact} you are safe.'**
  String checkInEndedAfterAlert(String contact);

  /// {contact} is the contact's name; {time} a clock time.
  ///
  /// In en, this message translates to:
  /// **'You missed the check-in. {contact} was e-mailed at {time}.'**
  String checkInMissedSent(String contact, String time);

  /// {contact} is the contact's name.
  ///
  /// In en, this message translates to:
  /// **'You missed the check-in, but the e-mail to {contact} could not be sent. If you need help, call the local emergency number.'**
  String checkInMissedFailed(String contact);

  /// {time} is a clock time.
  ///
  /// In en, this message translates to:
  /// **'The server last heard from this phone at {time}.'**
  String checkInLastHeard(String time);

  /// Under a running check-in when reminders are set.
  ///
  /// In en, this message translates to:
  /// **'This phone will remind you before your check-in time.'**
  String get checkInReminders;

  /// When notifications are not allowed.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off, so this phone will not remind you. Keep an eye on the time.'**
  String get checkInRemindersOff;

  /// When sharing was chosen but no position was found.
  ///
  /// In en, this message translates to:
  /// **'Your location could not be read, so it is not included.'**
  String get checkInNoLocation;

  /// Title of the notification at the check-in time.
  ///
  /// In en, this message translates to:
  /// **'Time to check in'**
  String get checkInReminderTitle;

  /// Title of the notification 10 minutes before. {time} is a clock time.
  ///
  /// In en, this message translates to:
  /// **'Check in by {time}'**
  String checkInReminderSoonTitle(String time);

  /// Notification text. Name the button as checkInSafe names it. {contact} is the contact's name.
  ///
  /// In en, this message translates to:
  /// **'Open TravelBuddy and tap I\'m safe, or {contact} is e-mailed at {time}.'**
  String checkInReminderBody(String contact, String time);

  /// Name of the notification channel in the phone's settings.
  ///
  /// In en, this message translates to:
  /// **'Check-in reminders'**
  String get checkInChannelName;

  /// {contact} is the contact's name.
  ///
  /// In en, this message translates to:
  /// **'{contact} has not confirmed yet. Ask them to open the e-mail and press Confirm.'**
  String checkInTroubleNotConfirmed(String contact);

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'The server no longer has this check-in. It has ended.'**
  String get checkInTroubleGone;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'This phone has reached today\'s limit. Try again tomorrow.'**
  String get checkInTroubleLimit;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'No connection. Nothing changed: try again when you are online.'**
  String get checkInTroubleOffline;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'The server is busy. Nothing changed: try again in a moment.'**
  String get checkInTroubleBusy;

  /// Error.
  ///
  /// In en, this message translates to:
  /// **'That did not work. Nothing changed.'**
  String get checkInTroubleRejected;

  /// In the delete-everything dialog while a check-in runs. {contact} is the contact's name.
  ///
  /// In en, this message translates to:
  /// **'Your check-in will be ended first: {contact} will not be e-mailed.'**
  String checkInDeleteNote(String contact);

  /// Privacy page: what the check-in sends and keeps.
  ///
  /// In en, this message translates to:
  /// **'Check-in: while one runs, your name, your contact\'s name and e-mail, your plan and, if you choose, your location go to TravelBuddy\'s server. If you miss it, your contact gets them in one e-mail. The server deletes a check-in when it ends (a missed one a day later), and forgets a contact\'s address after a year without use or at once if they stop the e-mails.'**
  String get privacyCheckIn;

  /// Conversation page: card title offering to continue the last conversation.
  ///
  /// In en, this message translates to:
  /// **'Continue where you left off'**
  String get convContinueTitle;

  /// Conversation page: the guide's last words in the earlier conversation.
  ///
  /// In en, this message translates to:
  /// **'Last words: “{said}”'**
  String convContinueLast(String said);

  /// Conversation page: button that continues the earlier conversation.
  ///
  /// In en, this message translates to:
  /// **'Continue the conversation'**
  String get convContinue;

  /// Conversation page: button that starts afresh instead of continuing.
  ///
  /// In en, this message translates to:
  /// **'Start a new conversation'**
  String get convStartNew;

  /// Conversation page: how long continuing works and what it costs.
  ///
  /// In en, this message translates to:
  /// **'A conversation can be continued for up to 2 hours after it ends. Continuing counts as one of today\'s conversations.'**
  String get convContinueNote;

  /// Conversation page: continuing failed.
  ///
  /// In en, this message translates to:
  /// **'The earlier conversation could not be continued. Start a new one.'**
  String get convNotContinued;

  /// Spoken label of a minus button after the thing it counts, e.g. 'Adults: remove one'.
  ///
  /// In en, this message translates to:
  /// **'remove one'**
  String get stepperLess;

  /// Spoken label of a plus button after the thing it counts, e.g. 'Adults: add one'.
  ///
  /// In en, this message translates to:
  /// **'add one'**
  String get stepperMore;

  /// Trip card: row that opens the page for sharing the trip with other travellers' phones.
  ///
  /// In en, this message translates to:
  /// **'Share with travel companions'**
  String get tripShareRow;

  /// Trip card: note under the share row while the trip is not shared.
  ///
  /// In en, this message translates to:
  /// **'They see the trip on their phones and can change it too'**
  String get tripShareRowNote;

  /// Trip card: the people the trip is shared with, comma separated.
  ///
  /// In en, this message translates to:
  /// **'Shared with {names}'**
  String tripSharedWith(String names);

  /// Trips page: button to join a trip someone shared.
  ///
  /// In en, this message translates to:
  /// **'Join a shared trip'**
  String get tripJoin;

  /// Sharing page: title.
  ///
  /// In en, this message translates to:
  /// **'Share this trip'**
  String get groupTitle;

  /// Sharing page: what sharing does.
  ///
  /// In en, this message translates to:
  /// **'People you invite see this trip on their phones and can change it too. Changes reach everyone when their phones are online.'**
  String get groupIntro;

  /// Sharing page: heading.
  ///
  /// In en, this message translates to:
  /// **'What is shared'**
  String get groupWhatShared;

  /// Sharing page: what is shared.
  ///
  /// In en, this message translates to:
  /// **'The trip\'s title, place and dates, its plan and budget, the travellers\' names and the shared costs.'**
  String get groupShared;

  /// Sharing page: what is never shared. Lina is the guide's default name.
  ///
  /// In en, this message translates to:
  /// **'Never shared: your wallet, medicines, child cards, check-ins and conversations with Lina.'**
  String get groupNotShared;

  /// Sharing page: how long the server keeps a shared trip, before it is shared.
  ///
  /// In en, this message translates to:
  /// **'The shared copy stays on TravelBuddy\'s server until 30 days after the trip ends (a year for a trip without dates), or until everyone has stopped sharing.'**
  String get groupKeptBefore;

  /// Sharing page: when the server deletes this shared trip.
  ///
  /// In en, this message translates to:
  /// **'The shared copy is deleted from TravelBuddy\'s server on {date}, or as soon as everyone has stopped sharing.'**
  String groupKept(String date);

  /// Sharing page: field for the name shown to the others.
  ///
  /// In en, this message translates to:
  /// **'Your name, as the others will see it'**
  String get groupYourName;

  /// Sharing page: the name typed is not allowed.
  ///
  /// In en, this message translates to:
  /// **'Use 1 to 40 letters, numbers, spaces, dots or hyphens.'**
  String get groupNameInvalid;

  /// Sharing page: button that shares the trip and makes an invitation.
  ///
  /// In en, this message translates to:
  /// **'Share this trip'**
  String get groupShareButton;

  /// Sharing page: heading of the invitation code.
  ///
  /// In en, this message translates to:
  /// **'Invitation'**
  String get groupInvite;

  /// Sharing page: who to send the invitation to and until when it works.
  ///
  /// In en, this message translates to:
  /// **'Send it only to the people you are inviting: anyone who has it can join until {date}.'**
  String groupInviteNote(String date);

  /// Sharing page: button that opens the phone's share sheet.
  ///
  /// In en, this message translates to:
  /// **'Send the invitation'**
  String get groupInviteSend;

  /// Sharing page: button that copies the invitation.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get groupInviteCopy;

  /// Sharing page: confirmation after copying.
  ///
  /// In en, this message translates to:
  /// **'Invitation copied'**
  String get groupInviteCopied;

  /// Sharing page: button that replaces the invitation.
  ///
  /// In en, this message translates to:
  /// **'Make a new invitation'**
  String get groupInviteNew;

  /// Sharing page: what a new invitation does to the old one.
  ///
  /// In en, this message translates to:
  /// **'The earlier invitation stops working.'**
  String get groupInviteNewNote;

  /// The message sent with the invitation. TravelBuddy is the app's name; keep the code as is.
  ///
  /// In en, this message translates to:
  /// **'Join my trip “{trip}” in TravelBuddy: on the Trip tab choose “Join a shared trip” and paste this invitation: {code}'**
  String groupInviteMessage(String trip, String code);

  /// Sharing page: heading of the list of people sharing the trip.
  ///
  /// In en, this message translates to:
  /// **'Sharing this trip'**
  String get groupMembers;

  /// Sharing page: the phone's owner in the list of people.
  ///
  /// In en, this message translates to:
  /// **'{name} (you)'**
  String groupMe(String name);

  /// Sharing page: people who stopped sharing, comma separated.
  ///
  /// In en, this message translates to:
  /// **'Stopped sharing: {names}'**
  String groupLeft(String names);

  /// Sharing page: button that sends and fetches changes now.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get groupSyncNow;

  /// Sharing page: everything is sent; the time of the last sync.
  ///
  /// In en, this message translates to:
  /// **'Up to date · synced at {time}'**
  String groupUpToDate(String time);

  /// Sharing page: changes made on this phone not yet sent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change waiting to be sent} other{{count} changes waiting to be sent}}'**
  String groupPending(int count);

  /// Sharing page: the phone is offline.
  ///
  /// In en, this message translates to:
  /// **'No connection. Your changes stay on this phone and are sent when it is back online.'**
  String get groupOffline;

  /// Sharing page: who changed the trip last and when. 'who' is a person's name or 'You'.
  ///
  /// In en, this message translates to:
  /// **'Last change: {who}, {time}'**
  String groupLastChange(String who, String time);

  /// Sharing page and trip card: two people changed the same part; a choice is needed.
  ///
  /// In en, this message translates to:
  /// **'Changed on two phones'**
  String get groupConflictsTitle;

  /// Sharing page: another person changed the same part.
  ///
  /// In en, this message translates to:
  /// **'Also changed by {who}. Choose which version everyone keeps.'**
  String groupConflictBody(String who);

  /// Sharing page: the part of the trip both people changed.
  ///
  /// In en, this message translates to:
  /// **'Title, place and dates'**
  String get groupPartTrip;

  /// Sharing page: the part both changed: the trip plan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get groupPartPlan;

  /// Sharing page: the part both changed: the budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get groupPartBudget;

  /// Sharing page: the part both changed: the currency of the shared costs.
  ///
  /// In en, this message translates to:
  /// **'Currency of the costs'**
  String get groupPartCosts;

  /// Sharing page: the part both changed: a traveller's details.
  ///
  /// In en, this message translates to:
  /// **'Traveller'**
  String get groupPartTraveler;

  /// Sharing page: the part both changed: one expense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get groupPartExpense;

  /// Sharing page: this phone's version.
  ///
  /// In en, this message translates to:
  /// **'Mine: {value}'**
  String groupMine(String value);

  /// Sharing page: the other person's version.
  ///
  /// In en, this message translates to:
  /// **'Theirs: {value}'**
  String groupTheirs(String value);

  /// Sharing page: a version in which the part was deleted.
  ///
  /// In en, this message translates to:
  /// **'deleted'**
  String get groupDeleted;

  /// Sharing page: button that keeps this phone's version.
  ///
  /// In en, this message translates to:
  /// **'Keep mine'**
  String get groupKeepMine;

  /// Sharing page: button that takes the other version.
  ///
  /// In en, this message translates to:
  /// **'Use theirs'**
  String get groupUseTheirs;

  /// Sharing page: button to leave the shared trip.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing on this phone'**
  String get groupLeave;

  /// Dialog title.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing this trip?'**
  String get groupLeaveTitle;

  /// Dialog: what leaving does.
  ///
  /// In en, this message translates to:
  /// **'You will no longer get the others\' changes, and they will no longer get yours. The trip stays on this phone as it is now.'**
  String get groupLeaveBody;

  /// Dialog: confirm leaving.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get groupLeaveYes;

  /// Sharing page: the shared trip is gone from the server.
  ///
  /// In en, this message translates to:
  /// **'This trip is no longer shared: everyone else stopped sharing, or the shared copy was deleted after the trip. Your copy stays on this phone.'**
  String get groupGone;

  /// Sharing page: the server has sharing switched off.
  ///
  /// In en, this message translates to:
  /// **'Sharing trips is not available right now. Trips already shared keep syncing.'**
  String get groupOff;

  /// Sharing page: server busy.
  ///
  /// In en, this message translates to:
  /// **'TravelBuddy\'s server is busy. Try again in a minute.'**
  String get groupBusy;

  /// Sharing page: daily limit reached.
  ///
  /// In en, this message translates to:
  /// **'This phone has shared or joined as many trips as it can today. Try again tomorrow.'**
  String get groupLimit;

  /// Join page: the invitation was refused.
  ///
  /// In en, this message translates to:
  /// **'This invitation does not work. It may be mistyped, replaced by a newer one, or more than 7 days old. Ask for a new one.'**
  String get groupInviteInvalid;

  /// Join page: the group is full.
  ///
  /// In en, this message translates to:
  /// **'This trip already has 12 people sharing it, the most a shared trip can have.'**
  String get groupFull;

  /// Sharing page: the trip is over the size limit.
  ///
  /// In en, this message translates to:
  /// **'This trip is too large to share: its plan or its list of costs is very long.'**
  String get groupTooLarge;

  /// Sharing page: another failure.
  ///
  /// In en, this message translates to:
  /// **'That did not work. Try again.'**
  String get groupFailed;

  /// Join page: what to do.
  ///
  /// In en, this message translates to:
  /// **'Paste the invitation a travel companion sent you. The trip then appears on your phone, and changes reach everyone.'**
  String get groupJoinIntro;

  /// Join page: field for the invitation.
  ///
  /// In en, this message translates to:
  /// **'Invitation'**
  String get groupJoinCode;

  /// Join page: button.
  ///
  /// In en, this message translates to:
  /// **'Join the trip'**
  String get groupJoinButton;

  /// Join page: the text pasted is not an invitation. Keep TB1- as is.
  ///
  /// In en, this message translates to:
  /// **'That is not a TravelBuddy invitation. It starts with TB1-.'**
  String get groupJoinBadCode;

  /// Confirmation after joining a trip.
  ///
  /// In en, this message translates to:
  /// **'You joined “{trip}”.'**
  String groupJoined(String trip);

  /// Privacy page: what sharing a trip stores on the server.
  ///
  /// In en, this message translates to:
  /// **'Shared trips: a shared trip\'s title, place, dates, plan, budget, travellers\' names and costs, and the names of the people sharing it, are on TravelBuddy\'s server until 30 days after the trip ends (a year for a trip without dates), or until everyone has stopped sharing.'**
  String get privacySharedTrips;

  /// Sharing page: row and page title for members' positions and the meeting point.
  ///
  /// In en, this message translates to:
  /// **'Where everyone is'**
  String get groupWhereTitle;

  /// Sharing page: note under the row.
  ///
  /// In en, this message translates to:
  /// **'Show each other where you are, and agree on a meeting point'**
  String get groupWhereRowNote;

  /// Sharing page: how many members show their position now.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person is showing where they are} other{{count} people are showing where they are}}'**
  String groupWhereShowing(int count);

  /// Where everyone is: heading.
  ///
  /// In en, this message translates to:
  /// **'Meeting point'**
  String get groupPointTitle;

  /// Where everyone is: no meeting point.
  ///
  /// In en, this message translates to:
  /// **'No meeting point yet. Set one where you are standing, so everyone can find it.'**
  String get groupPointNone;

  /// Where everyone is: button.
  ///
  /// In en, this message translates to:
  /// **'Set a meeting point here'**
  String get groupPointSetHere;

  /// Where everyone is: button that moves the meeting point to where the traveller stands.
  ///
  /// In en, this message translates to:
  /// **'Move it here'**
  String get groupPointMoveHere;

  /// Where everyone is: button.
  ///
  /// In en, this message translates to:
  /// **'Clear the meeting point'**
  String get groupPointClear;

  /// Where everyone is: when to meet; time is a clock time, maybe with a date.
  ///
  /// In en, this message translates to:
  /// **'Meet at {time}'**
  String groupPointAt(String time);

  /// Where everyone is: the meeting point has no time.
  ///
  /// In en, this message translates to:
  /// **'No time agreed'**
  String get groupPointNoTime;

  /// Where everyone is: who set the meeting point and when.
  ///
  /// In en, this message translates to:
  /// **'Set by {name} at {time}'**
  String groupPointBy(String name, String time);

  /// Where everyone is: the traveller set the meeting point.
  ///
  /// In en, this message translates to:
  /// **'Set by you at {time}'**
  String groupPointByYou(String time);

  /// Where everyone is: button that opens walking directions in the maps app.
  ///
  /// In en, this message translates to:
  /// **'Walk there'**
  String get groupPointWalk;

  /// Dialog title.
  ///
  /// In en, this message translates to:
  /// **'A meeting point where you are'**
  String get groupPointDialogTitle;

  /// Dialog: where the point will be.
  ///
  /// In en, this message translates to:
  /// **'The point is where you are standing now. Everyone sharing this trip will see it.'**
  String get groupPointHereNote;

  /// Dialog: field for the meeting point's name.
  ///
  /// In en, this message translates to:
  /// **'What to call it'**
  String get groupPointLabel;

  /// Dialog: example name.
  ///
  /// In en, this message translates to:
  /// **'For example: the east gate of the market'**
  String get groupPointLabelHint;

  /// Dialog: the name is missing or too long.
  ///
  /// In en, this message translates to:
  /// **'Give it a name of up to 80 characters.'**
  String get groupPointLabelInvalid;

  /// Dialog: label of the time.
  ///
  /// In en, this message translates to:
  /// **'Time to meet (optional)'**
  String get groupPointTime;

  /// Dialog: button that opens the time picker.
  ///
  /// In en, this message translates to:
  /// **'Choose a time'**
  String get groupPointPickTime;

  /// Dialog: button that removes the chosen time.
  ///
  /// In en, this message translates to:
  /// **'Remove the time'**
  String get groupPointRemoveTime;

  /// Dialog: confirm button.
  ///
  /// In en, this message translates to:
  /// **'Set the meeting point'**
  String get groupPointSave;

  /// Where everyone is: heading of the members.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get groupEveryone;

  /// Where everyone is: estimated walk from a member to the meeting point.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{About 1 min walk to the meeting point} other{About {minutes} min walk to the meeting point}}'**
  String groupWalkToPoint(int minutes);

  /// Where everyone is: estimated walk from the traveller to a member.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{About 1 min walk from you} other{About {minutes} min walk from you}}'**
  String groupWalkFromYou(int minutes);

  /// Where everyone is: too far to walk; distance is like '12 km'.
  ///
  /// In en, this message translates to:
  /// **'{distance} away'**
  String groupAway(String distance);

  /// Where everyone is: the position is less than a minute old.
  ///
  /// In en, this message translates to:
  /// **'Updated just now'**
  String get groupUpdatedNow;

  /// Where everyone is: the position's age.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{Updated 1 min ago} other{Updated {minutes} min ago}}'**
  String groupUpdatedAgo(int minutes);

  /// Where everyone is: the position is old; the member may have moved.
  ///
  /// In en, this message translates to:
  /// **'Last seen at {time}'**
  String groupLastSeen(String time);

  /// Where everyone is: a member who does not show their position.
  ///
  /// In en, this message translates to:
  /// **'Not showing where they are'**
  String get groupNotShowing;

  /// Where everyone is: the traveller does not show their position.
  ///
  /// In en, this message translates to:
  /// **'You are not showing where you are'**
  String get groupYouNotShowing;

  /// Where everyone is: button label for a member's position.
  ///
  /// In en, this message translates to:
  /// **'Show {name} on the map'**
  String groupOnMap(String name);

  /// Where everyone is: note.
  ///
  /// In en, this message translates to:
  /// **'Walking times are estimates from the straight-line distance. The maps app shows the real route.'**
  String get groupWalkNote;

  /// Where everyone is: heading.
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get groupYourLocation;

  /// Where everyone is: what showing the position does. TravelBuddy is the app's name.
  ///
  /// In en, this message translates to:
  /// **'Show the others where you are, for as long as you choose. It is sent only while TravelBuddy is open on your phone, and stops by itself.'**
  String get groupShowIntro;

  /// Where everyone is: a choice of how long to show the position.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{1 hour} other{{hours} hours}}'**
  String groupShowHours(int hours);

  /// Where everyone is: button.
  ///
  /// In en, this message translates to:
  /// **'Show where I am'**
  String get groupShowButton;

  /// Where everyone is: the traveller shows their position until a time.
  ///
  /// In en, this message translates to:
  /// **'The others can see where you are until {time}.'**
  String groupShowingUntil(String time);

  /// Where everyone is: note. TravelBuddy is the app's name.
  ///
  /// In en, this message translates to:
  /// **'Sent while TravelBuddy is open. When it is closed, the others see when you were last seen.'**
  String get groupShowingNote;

  /// Where everyone is: button.
  ///
  /// In en, this message translates to:
  /// **'Stop showing where I am'**
  String get groupStopShowing;

  /// A distance in metres; n is a number.
  ///
  /// In en, this message translates to:
  /// **'{n} m'**
  String distMeters(String n);

  /// A distance in kilometres; n is a number.
  ///
  /// In en, this message translates to:
  /// **'{n} km'**
  String distKm(String n);

  /// A distance in miles; n is a number.
  ///
  /// In en, this message translates to:
  /// **'{n} mi'**
  String distMiles(String n);

  /// Privacy page: what showing one's position to a shared trip stores on the server.
  ///
  /// In en, this message translates to:
  /// **'Where you are, only while you show it to a shared trip: your position goes to TravelBuddy\'s server for the people sharing that trip, and is deleted when the time you chose ends, when you stop or when you leave the trip. A meeting point is deleted 3 hours after its time (a day if it has none).'**
  String get privacyGroupLocation;

  /// Sharing page: row and page title for the group's votes.
  ///
  /// In en, this message translates to:
  /// **'Group decisions'**
  String get voteTitle;

  /// Sharing page: note under the row when there is no vote.
  ///
  /// In en, this message translates to:
  /// **'Ask the group, and everyone votes from their own phone'**
  String get voteRowNote;

  /// Group decisions: no vote yet.
  ///
  /// In en, this message translates to:
  /// **'No question for the group yet. Ask one, and everyone votes from their own phone.'**
  String get voteNone;

  /// Group decisions: button that starts a new question.
  ///
  /// In en, this message translates to:
  /// **'Ask the group'**
  String get voteAsk;

  /// Group decisions: button that replaces the question with a new one.
  ///
  /// In en, this message translates to:
  /// **'Ask something new'**
  String get voteAskNew;

  /// Group decisions: who asked the question.
  ///
  /// In en, this message translates to:
  /// **'Asked by {name}'**
  String voteAskedBy(String name);

  /// Group decisions: the traveller asked the question.
  ///
  /// In en, this message translates to:
  /// **'Asked by you'**
  String get voteAskedByYou;

  /// Group decisions: when voting ends; time is a clock time.
  ///
  /// In en, this message translates to:
  /// **'Votes close at {time}'**
  String voteClosesAt(String time);

  /// Group decisions: the vote has no closing time.
  ///
  /// In en, this message translates to:
  /// **'Open until someone counts the votes'**
  String get voteOpenUntilCounted;

  /// Group decisions: who ended the vote and when.
  ///
  /// In en, this message translates to:
  /// **'Counted by {name} at {time}'**
  String voteCountedBy(String name, String time);

  /// Group decisions: the vote ended on its time.
  ///
  /// In en, this message translates to:
  /// **'Closed at {time}'**
  String voteClosedAt(String time);

  /// Group decisions: the option with the most votes.
  ///
  /// In en, this message translates to:
  /// **'Decided: {option}'**
  String voteDecided(String option);

  /// Group decisions: options level on votes; options are names separated by dots.
  ///
  /// In en, this message translates to:
  /// **'A tie: {options}'**
  String voteTie(String options);

  /// Group decisions: the vote ended with no votes.
  ///
  /// In en, this message translates to:
  /// **'Nobody voted'**
  String get voteNoVotes;

  /// Group decisions: how many members have voted.
  ///
  /// In en, this message translates to:
  /// **'Votes in: {voted} of {total}'**
  String voteProgress(int voted, int total);

  /// Group decisions: members who have not voted; names separated by commas.
  ///
  /// In en, this message translates to:
  /// **'Still to vote: {names}'**
  String voteWaitingFor(String names);

  /// Group decisions: votes for one option.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No votes} =1{1 vote} other{{count} votes}}'**
  String voteVotes(int count);

  /// Group decisions: an option that does not meet a member's need; reasons are like 'Rita: Step-free access'.
  ///
  /// In en, this message translates to:
  /// **'Left out of the count · {reasons}'**
  String voteRuledOut(String reasons);

  /// Group decisions: whose need an option does not meet.
  ///
  /// In en, this message translates to:
  /// **'{name}: {need}'**
  String voteNeedReason(String name, String need);

  /// Group decisions: the option the traveller voted for.
  ///
  /// In en, this message translates to:
  /// **'Your vote'**
  String get voteYourChoice;

  /// Group decisions: button.
  ///
  /// In en, this message translates to:
  /// **'Take back my vote'**
  String get voteWithdraw;

  /// Group decisions: button that ends the vote.
  ///
  /// In en, this message translates to:
  /// **'Count the votes now'**
  String get voteCount;

  /// Group decisions: heading of the traveller's declared needs.
  ///
  /// In en, this message translates to:
  /// **'Needs for group choices'**
  String get voteNeedsTitle;

  /// Group decisions: what declaring a need does.
  ///
  /// In en, this message translates to:
  /// **'The people you share this trip with see these. An option marked as not meeting them is left out of the count.'**
  String get voteNeedsNote;

  /// A need: no stairs or steps.
  ///
  /// In en, this message translates to:
  /// **'Step-free access'**
  String get needStepFree;

  /// A need: vegetarian food.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get needVegetarian;

  /// A need: vegan food.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get needVegan;

  /// A need: halal food.
  ///
  /// In en, this message translates to:
  /// **'Halal'**
  String get needHalal;

  /// A need: gluten-free food.
  ///
  /// In en, this message translates to:
  /// **'Gluten-free'**
  String get needGlutenFree;

  /// Group decisions: someone else changed the vote first.
  ///
  /// In en, this message translates to:
  /// **'The vote changed while you were on it. This is the latest.'**
  String get voteChanged;

  /// Ask the group: another member's vote is still open.
  ///
  /// In en, this message translates to:
  /// **'Someone else\'s question is still open. Count it first, or wait until it closes.'**
  String get voteStillOpen;

  /// Page title: a new question for the group.
  ///
  /// In en, this message translates to:
  /// **'Ask the group'**
  String get voteNewTitle;

  /// Ask the group: field label.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get voteNewQuestion;

  /// Ask the group: example question.
  ///
  /// In en, this message translates to:
  /// **'For example: where shall we eat tonight?'**
  String get voteNewQuestionHint;

  /// Ask the group: heading.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get voteNewOptions;

  /// Ask the group: field label; n is 1, 2, 3...
  ///
  /// In en, this message translates to:
  /// **'Option {n}'**
  String voteNewOption(int n);

  /// Ask the group: button.
  ///
  /// In en, this message translates to:
  /// **'Remove this option'**
  String get voteNewRemove;

  /// Ask the group: label before the needs an option does not meet.
  ///
  /// In en, this message translates to:
  /// **'Does not suit:'**
  String get voteNewDoesNotSuit;

  /// Ask the group: the question is missing or too long.
  ///
  /// In en, this message translates to:
  /// **'Write the question, up to 120 characters.'**
  String get voteNewNeedQuestion;

  /// Ask the group: not enough options.
  ///
  /// In en, this message translates to:
  /// **'Write at least two different options, up to 80 characters each.'**
  String get voteNewNeedOptions;

  /// Ask the group: button.
  ///
  /// In en, this message translates to:
  /// **'Add an option'**
  String get voteNewAdd;

  /// Ask the group: heading of when voting ends.
  ///
  /// In en, this message translates to:
  /// **'Votes close'**
  String get voteNewOpenFor;

  /// Ask the group: no closing time; the vote ends when someone counts it.
  ///
  /// In en, this message translates to:
  /// **'When counted'**
  String get voteForCounted;

  /// Ask the group: voting ends after this long.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{In 1 minute} other{In {minutes} minutes}}'**
  String voteForMinutes(int minutes);

  /// Ask the group: voting ends after this long.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{In 1 hour} other{In {hours} hours}}'**
  String voteForHours(int hours);

  /// Ask the group: button.
  ///
  /// In en, this message translates to:
  /// **'Send to the group'**
  String get voteNewSend;

  /// Privacy page: what votes and declared needs store on the server.
  ///
  /// In en, this message translates to:
  /// **'Your votes and your needs for group choices, only in a shared trip: they go to TravelBuddy\'s server for the people sharing that trip. A vote is deleted a day after it is counted; your needs when you change them, when you leave the trip or with the trip.'**
  String get privacyGroupVote;

  /// Confirmation card: Lina wants to ask the group a question.
  ///
  /// In en, this message translates to:
  /// **'Ask the group to vote'**
  String get tapAskGroup;

  /// Trip card row and page title: what to know on landing, offline.
  ///
  /// In en, this message translates to:
  /// **'Arrival briefing'**
  String get arrivalTitle;

  /// Trip card: note under the arrival briefing row.
  ///
  /// In en, this message translates to:
  /// **'Your first night, emergency numbers, money. Works offline.'**
  String get arrivalRowNote;

  /// Arrival briefing: heading; country is a country name.
  ///
  /// In en, this message translates to:
  /// **'Arriving in {country}'**
  String arrivalIn(String country);

  /// Arrival briefing: the page works offline.
  ///
  /// In en, this message translates to:
  /// **'Everything here is saved on your phone and works with no connection.'**
  String get arrivalSaved;

  /// Arrival briefing: heading of the first night's bookings.
  ///
  /// In en, this message translates to:
  /// **'Your first night'**
  String get arrivalStayTitle;

  /// Arrival briefing: no booking covers the trip's first day.
  ///
  /// In en, this message translates to:
  /// **'No booking for your first night in the Wallet yet. Add it before you fly, and it is here when you land.'**
  String get arrivalStayNone;

  /// Arrival briefing: button.
  ///
  /// In en, this message translates to:
  /// **'Add a booking to the Wallet'**
  String get arrivalStayAdd;

  /// Arrival briefing: tapping a booking opens directions.
  ///
  /// In en, this message translates to:
  /// **'Directions in your maps app'**
  String get arrivalDirections;

  /// Arrival briefing: no reviewed fares; country is a country name.
  ///
  /// In en, this message translates to:
  /// **'Usual taxi and public transport fares in {country} have not been checked yet, so none are shown.'**
  String arrivalFaresNone(String country);

  /// Arrival briefing: heading.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers'**
  String get arrivalEmergencyTitle;

  /// Arrival briefing: heading of currency and calling code.
  ///
  /// In en, this message translates to:
  /// **'Money and phone'**
  String get arrivalMoneyTitle;

  /// Arrival briefing: label under the currency.
  ///
  /// In en, this message translates to:
  /// **'Local currency'**
  String get arrivalCurrency;

  /// Arrival briefing: label under a code like +81.
  ///
  /// In en, this message translates to:
  /// **'Country calling code'**
  String get arrivalCallingCode;

  /// Arrival briefing: where these facts come from; date like 2026-12-06.
  ///
  /// In en, this message translates to:
  /// **'Currency and calling code from public sources, as of {date}.'**
  String arrivalFacts(String date);

  /// Arrival briefing: no reviewed advice; country is a country name.
  ///
  /// In en, this message translates to:
  /// **'Where to get cash and a SIM or eSIM in {country} has not been checked yet.'**
  String arrivalCashSimNone(String country);

  /// Arrival briefing: heading.
  ///
  /// In en, this message translates to:
  /// **'Scams and customs'**
  String get arrivalScamsTitle;

  /// Arrival briefing: no reviewed content; country is a country name.
  ///
  /// In en, this message translates to:
  /// **'Common scams and local customs in {country} have not been reviewed yet, so none are shown rather than guessed.'**
  String arrivalScamsNone(String country);

  /// Arrival briefing: the registry has no such country.
  ///
  /// In en, this message translates to:
  /// **'TravelBuddy does not know this trip\'s country yet, so there is no briefing.'**
  String get arrivalNoCountry;

  /// Discreet SOS page title and the app icon shortcut; deliberately plain.
  ///
  /// In en, this message translates to:
  /// **'Quick help'**
  String get sosTitle;

  /// Help row and page title: setting up the discreet SOS.
  ///
  /// In en, this message translates to:
  /// **'Discreet SOS'**
  String get sosSetupTitle;

  /// Help: note under the Discreet SOS row.
  ///
  /// In en, this message translates to:
  /// **'A hidden way to share where you are, a fake call, emergency numbers'**
  String get sosHelpNote;

  /// Discreet SOS setup: what it does.
  ///
  /// In en, this message translates to:
  /// **'For when you cannot call openly. Quick help shares where you are with your safety contact for a limited time, can show a fake incoming call to help you leave, and puts the emergency numbers one tap away. It makes no sound and never calls anyone by itself.'**
  String get sosIntro;

  /// Discreet SOS setup: heading.
  ///
  /// In en, this message translates to:
  /// **'How to open Quick help'**
  String get sosHowTitle;

  /// Discreet SOS setup: the app icon shortcut.
  ///
  /// In en, this message translates to:
  /// **'Press and hold the TravelBuddy icon on your home screen, then choose Quick help'**
  String get sosHowIcon;

  /// Discreet SOS setup: the hidden gesture.
  ///
  /// In en, this message translates to:
  /// **'Or press and hold Help at the bottom of the app'**
  String get sosHowHelp;

  /// Discreet SOS setup: heading of the safety contact.
  ///
  /// In en, this message translates to:
  /// **'Who is told'**
  String get sosWhoTitle;

  /// Discreet SOS setup: no contact.
  ///
  /// In en, this message translates to:
  /// **'No safety contact yet. Add one: they confirm their e-mail address once, then get a link to your location if you use Quick help.'**
  String get sosNoContactSetup;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Add a safety contact'**
  String get sosSetUp;

  /// Discreet SOS setup: the server feature is off.
  ///
  /// In en, this message translates to:
  /// **'Sharing by e-mail is not switched on yet. Until it is, Quick help offers to send your location by message.'**
  String get sosShareOffSetup;

  /// Discreet SOS setup: heading of 15/30/60 minute choices.
  ///
  /// In en, this message translates to:
  /// **'Share my location for'**
  String get sosShareFor;

  /// A duration in minutes, on a chip.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sosMinutes(int minutes);

  /// Discreet SOS setup: heading of the fake caller's name.
  ///
  /// In en, this message translates to:
  /// **'Fake call from'**
  String get sosCallerTitle;

  /// The fake call's caller when the traveller chose no name.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get sosCallerDefault;

  /// Discreet SOS setup: field help.
  ///
  /// In en, this message translates to:
  /// **'The name the fake call shows'**
  String get sosCallerHint;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Try the fake call'**
  String get sosTryCall;

  /// Button: rehearsal of the discreet SOS page.
  ///
  /// In en, this message translates to:
  /// **'Try Quick help (nothing is sent)'**
  String get sosTry;

  /// Quick help: button that shows a fake call.
  ///
  /// In en, this message translates to:
  /// **'Fake incoming call'**
  String get sosFakeCall;

  /// Quick help: footnote.
  ///
  /// In en, this message translates to:
  /// **'Nothing here calls anyone by itself, and the page makes no sound.'**
  String get sosNeverDials;

  /// Quick help: countdown before sharing; seconds is 5, 4, 3...
  ///
  /// In en, this message translates to:
  /// **'Sharing your location with {name} in {seconds} s'**
  String sosCounting(String name, int seconds);

  /// Quick help: cancel before anything is sent.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sosCancel;

  /// Quick help: cancelled in time.
  ///
  /// In en, this message translates to:
  /// **'Cancelled. Nothing was sent.'**
  String get sosCancelled;

  /// Quick help: sending to the server.
  ///
  /// In en, this message translates to:
  /// **'Sharing your location…'**
  String get sosStarting;

  /// Quick help: sharing is on; time is a clock time.
  ///
  /// In en, this message translates to:
  /// **'Sharing your location with {name} until {time}'**
  String sosSharing(String name, String time);

  /// Quick help: the contact's e-mail went out.
  ///
  /// In en, this message translates to:
  /// **'{name} was e-mailed a link to it at {time}.'**
  String sosSent(String name, String time);

  /// Quick help: the e-mail failed.
  ///
  /// In en, this message translates to:
  /// **'The e-mail to {name} could not be sent. Send your location by message as well.'**
  String sosNotSent(String name);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get sosStop;

  /// Quick help: sharing ended.
  ///
  /// In en, this message translates to:
  /// **'Sharing stopped. Nothing more is sent.'**
  String get sosEnded;

  /// Quick help: queued offline.
  ///
  /// In en, this message translates to:
  /// **'No connection. Your location will be shared as soon as there is one, while TravelBuddy is open.'**
  String get sosQueued;

  /// Quick help: no contact.
  ///
  /// In en, this message translates to:
  /// **'No safety contact is set up, so your location cannot be shared by e-mail.'**
  String get sosNoContact;

  /// Quick help: the contact has not confirmed.
  ///
  /// In en, this message translates to:
  /// **'{name} has not confirmed their e-mail address yet, so nothing can be sent to them.'**
  String sosNotConfirmed(String name);

  /// Quick help: the server feature is off.
  ///
  /// In en, this message translates to:
  /// **'Sharing by e-mail is not switched on yet.'**
  String get sosShareOff;

  /// Quick help: another server problem.
  ///
  /// In en, this message translates to:
  /// **'Sharing did not work this time.'**
  String get sosShareFailed;

  /// Quick help: the fallback.
  ///
  /// In en, this message translates to:
  /// **'You can send your location yourself, through your messaging app.'**
  String get sosMessageNote;

  /// Button: opens the share sheet with the position.
  ///
  /// In en, this message translates to:
  /// **'Send my location by message'**
  String get sosSendMessage;

  /// The message the traveller sends; link is a maps link, time a clock time.
  ///
  /// In en, this message translates to:
  /// **'I need help. This is where I am: {link} (at {time}, accurate to about {meters} m).'**
  String sosMessage(String link, String time, int meters);

  /// The message when there is no position.
  ///
  /// In en, this message translates to:
  /// **'I need help. My phone could not find where I am.'**
  String get sosMessageNoPlace;

  /// Quick help opened from setup to try it.
  ///
  /// In en, this message translates to:
  /// **'A rehearsal: nothing is sent to anyone. This is what Quick help looks like.'**
  String get sosTrialNote;

  /// Fake call: state while ringing.
  ///
  /// In en, this message translates to:
  /// **'Incoming call'**
  String get fakeIncoming;

  /// Fake call: button.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get fakeAccept;

  /// Fake call: button.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get fakeDecline;

  /// Fake call: button that ends the call.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get fakeEnd;

  /// Privacy page: what the discreet SOS sends.
  ///
  /// In en, this message translates to:
  /// **'Quick help, only when you use it: your position goes to TravelBuddy\'s server and your safety contact gets one e-mail with a link to it, updated while the app is open, until the time you chose. Then it is deleted.'**
  String get privacySos;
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
