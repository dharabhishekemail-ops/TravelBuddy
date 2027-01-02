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

  @override
  String get welcomeHeadline => 'Your local friend wherever you travel';

  @override
  String get welcomeStart => 'Start a trip';

  @override
  String get welcomeLater => 'Look around first';

  @override
  String get tripEmptyTitle => 'No trip yet';

  @override
  String get tripEmptyBody =>
      'Tell TravelBuddy where you are going. It does not need your location.';

  @override
  String get tripNew => 'New trip';

  @override
  String get tripEdit => 'Edit trip';

  @override
  String get tripDestination => 'Destination';

  @override
  String get tripDestinationPick => 'Choose a country or territory';

  @override
  String get tripPlace => 'First place you will be';

  @override
  String get tripPlaceHint => 'A city, area or address, for example Asakusa';

  @override
  String get tripDates => 'Travel dates';

  @override
  String get tripDatesNotSet => 'Dates not set yet';

  @override
  String tripDatesRange(String start, String end) {
    return '$start to $end';
  }

  @override
  String get tripChooseDates => 'Choose dates';

  @override
  String get tripClearDates => 'Clear dates';

  @override
  String get tripTravelers => 'Who is travelling';

  @override
  String get tripReplyLanguage => 'The guide speaks to you in';

  @override
  String get tripLocalLanguage => 'Interpret with locals in';

  @override
  String get languageSameAsApp => 'Same as the app';

  @override
  String get tripSave => 'Save trip';

  @override
  String get tripDelete => 'Delete trip';

  @override
  String tripDeleteConfirm(String title) {
    return 'Delete $title? The travelers stay saved.';
  }

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionSave => 'Save';

  @override
  String get tripActive => 'Active trip';

  @override
  String get tripMakeActive => 'Make this the active trip';

  @override
  String get tripOtherTrips => 'Other trips';

  @override
  String get tripNeedsDestination => 'Choose a destination first.';

  @override
  String tripOverlapWarning(String title) {
    return 'These dates overlap with $title. Check you opened the right trip.';
  }

  @override
  String get tripDataRecovered =>
      'Some saved trips could not be read and were set aside on this phone. Check your trips and add any that are missing.';

  @override
  String get travelerAdd => 'Add a traveler';

  @override
  String get travelerName => 'Name';

  @override
  String get travelerLabel => 'Label (optional)';

  @override
  String get travelerLabelHint => 'For example Mum, or a surname';

  @override
  String travelerDuplicate(String name) {
    return 'Someone called $name is already saved. Add a label so their tickets are never mixed up.';
  }

  @override
  String get travelerStepFree => 'Needs step-free routes';

  @override
  String get travelerYou => 'You';

  @override
  String companionActiveTrip(String title) {
    return 'Active trip: $title';
  }

  @override
  String get companionNoTrip => 'No active trip. Choose or start one in Trip.';

  @override
  String get factLive => 'Live';

  @override
  String get factScheduled => 'Scheduled';

  @override
  String get factCached => 'Last known';

  @override
  String get factEstimated => 'Estimate';

  @override
  String get factUnknown => 'Unknown';

  @override
  String factCheckedAt(String time) {
    return 'checked $time';
  }

  @override
  String factSource(String name) {
    return 'Source: $name';
  }

  @override
  String get factLiveUnavailable => 'Live status unavailable';

  @override
  String get medTitle => 'Medicine reminders';

  @override
  String get medSubtitle => 'Your own schedule, reminded on time, even offline';

  @override
  String get medNotAdvice =>
      'Reminders follow the schedule you enter. TravelBuddy does not give medical advice. Ask a doctor or pharmacist before changing a schedule.';

  @override
  String get medAdd => 'Add a medicine reminder';

  @override
  String get medEmpty => 'No medicine reminders yet.';

  @override
  String get medLabel => 'Medicine name, exactly as on the package';

  @override
  String get medInstructions => 'Instructions from your doctor or pharmacist';

  @override
  String get medInstructionsHint =>
      'Kept exactly as you type them; the app never changes them';

  @override
  String get medTimes => 'Times';

  @override
  String get medAddTime => 'Add a time';

  @override
  String get medZone => 'Time zone of these times';

  @override
  String get medZoneInvalid => 'Choose a time zone from the list.';

  @override
  String get medUsePhoneZone => 'Use this phone\'s time zone';

  @override
  String get medNeedTime => 'Add at least one time.';

  @override
  String get medNeedLabel => 'Enter the medicine name.';

  @override
  String medSimilar(String label) {
    return 'This looks like $label, which is already saved. Check both before you confirm.';
  }

  @override
  String get medReplacement => 'Use a different schedule during the trip';

  @override
  String get medReplacementHint =>
      'Only if your doctor or pharmacist gave you one for this trip.';

  @override
  String get medReview => 'Check and confirm';

  @override
  String get medReviewIntro =>
      'Read this back carefully. Reminders start only after you confirm.';

  @override
  String get medConfirm => 'Confirm and turn on reminders';

  @override
  String get medChange => 'Change';

  @override
  String get medDraft => 'Not confirmed: no reminders';

  @override
  String get medOn => 'Reminders on';

  @override
  String get medTripScheduleActive => 'Using your trip schedule';

  @override
  String get medToday => 'Last and next 24 hours';

  @override
  String medPreview(String time, String place) {
    return 'That is $time in $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'That is $time the next day in $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'That is $time the day before in $place';
  }

  @override
  String get medStatusUpcoming => 'Upcoming';

  @override
  String get medStatusDue => 'Due now';

  @override
  String get medStatusSnoozed => 'Snoozed';

  @override
  String get medStatusTaken => 'Taken';

  @override
  String get medStatusDismissed => 'Dismissed, not marked as taken';

  @override
  String get medStatusMissed =>
      'Missed. Check your plan or ask a professional before taking a late dose.';

  @override
  String get medTaken => 'Taken';

  @override
  String get medSnooze => 'Snooze 10 min';

  @override
  String get medDismiss => 'Dismiss';

  @override
  String get medShowNames => 'Show medicine names in notifications';

  @override
  String get medShowNamesHint =>
      'When off, the lock screen only says it is time for your routine.';

  @override
  String get medClockChange => 'Moved by a clock change';

  @override
  String get medDelete => 'Delete reminder';

  @override
  String medDeleteConfirm(String label) {
    return 'Delete $label and its history?';
  }

  @override
  String get notifGenericTitle => 'Routine reminder';

  @override
  String get notifGenericBody => 'It is time for your routine.';

  @override
  String notifNamedTitle(String label) {
    return 'Time for $label';
  }

  @override
  String get medDeliveryOff =>
      'Notifications are off for TravelBuddy, so reminders appear only inside this app. You can allow them in the phone\'s settings.';

  @override
  String get medDeliveryLate =>
      'This phone may deliver reminders a few minutes late. Allow alarms and reminders for TravelBuddy in the phone\'s settings for on-time reminders.';

  @override
  String get medDeliveryNotAsked =>
      'Reminders will ask to send notifications when you confirm a plan.';

  @override
  String get medRecovered =>
      'Some saved medicine reminders could not be read and were set aside on this phone. Check your list and add any that are missing.';

  @override
  String get medNextDoses => 'Next doses after you confirm';

  @override
  String medLastTaken(String when) {
    return 'Last marked as taken: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'You marked a dose as taken $when. Check your doctor\'s or pharmacist\'s plan before you take the first dose of this schedule.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Phone reminders are set until $date. Opening TravelBuddy before then sets the next ones.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Confirmed: reminders show only inside the app';

  @override
  String get setAsideDelete => 'Delete the set-aside copy';

  @override
  String get saveFailed => 'Could not save. Please try again.';

  @override
  String get childCardLost => 'I am lost. Please help me.';

  @override
  String childCardName(String name) {
    return 'My name is $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Age: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Allergies and medical notes: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Please call my parent: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'We are staying at: $stay';
  }

  @override
  String get childCardsTitle => 'Child cards';

  @override
  String get childCardsSubtitle =>
      'A card in the local language for a lost child. Works offline.';

  @override
  String get childCardAdd => 'Add a child';

  @override
  String get childCardEditTitle => 'Child card';

  @override
  String get childCardFieldName => 'Child\'s name';

  @override
  String get childCardFieldAge => 'Age (optional)';

  @override
  String get childCardFieldNotes => 'Allergies and medical notes (optional)';

  @override
  String get childCardFieldPhone => 'Parent\'s phone number';

  @override
  String get childCardFieldStay => 'Where you are staying (optional)';

  @override
  String get childCardPhotoTake => 'Take a photo';

  @override
  String get childCardPhotoChoose => 'Choose a photo';

  @override
  String get childCardPhotoRemove => 'Remove photo';

  @override
  String get childCardShare => 'Share or print';

  @override
  String get childCardNoTrip =>
      'Choose an active trip to show this card in the local language too.';

  @override
  String childCardNoLocal(String language) {
    return 'The card is not available in $language yet, so it is shown in English.';
  }

  @override
  String get childCardNeedName => 'Enter the child\'s name.';

  @override
  String get childCardNeedPhone => 'Enter a phone number to call.';

  @override
  String get childCardAgeInvalid => 'Enter an age from 0 to 17.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'Delete the card for $name? Its photo is deleted too.';
  }

  @override
  String get childCardPrivacy =>
      'Stored on this phone. TravelBuddy sends it nowhere unless you share it, but your phone\'s own backup may include it.';

  @override
  String get childCardEmpty => 'No child cards yet.';

  @override
  String get childCardEdit => 'Edit card';

  @override
  String get childCardRecovered =>
      'Some saved child cards could not be read and were set aside on this phone. Check the list and add any that are missing.';

  @override
  String get childCardShareFailed =>
      'The card could not be shared. Please try again.';

  @override
  String get childCardNoLocalKnown =>
      'No local language is known for this destination, so the card is shown in English.';

  @override
  String get navToday => 'Today';

  @override
  String get navTrips => 'Trips';

  @override
  String navTalk(String name) {
    return 'Meet $name';
  }

  @override
  String get aiGuideLabel => 'AI guide';

  @override
  String get todayNoTrip => 'Where are we going?';

  @override
  String get todayStartTrip => 'Start a trip';

  @override
  String get todaySeeTrip => 'See my trip';

  @override
  String guideGreeting(String name) {
    return 'Hello! I\'m $name, your AI guide. I\'ll help you find your way, talk with people and stay safe on your trip.';
  }

  @override
  String get guideHear => 'Hear your guide';

  @override
  String get guideStop => 'Stop';

  @override
  String get guidePreviewNote =>
      'Preview: your AI guide\'s face with your phone\'s own voice. Conversation comes later.';

  @override
  String get guideVoiceFallback =>
      'Your phone has no voice for this language yet, so the guide is speaking English.';

  @override
  String get todayPickTrip => 'Which trip are we on?';

  @override
  String get todayChooseTrip => 'Choose a trip';

  @override
  String get guideNoVoice =>
      'This phone has no voice installed for speaking, so the guide shows its words as captions only.';

  @override
  String get childCardDeleteWaiting =>
      'The photo is still being saved, so the card was not deleted. Try Delete again in a moment.';

  @override
  String linaAndYou(String name) {
    return '$name and you';
  }

  @override
  String get linaAndYouHint =>
      'Her name, what she calls you and what she remembers';

  @override
  String get guideNotPerson => 'Your AI guide, not a person';

  @override
  String get guideNameLabel => 'Her name';

  @override
  String guideNameHint(String name) {
    return 'Leave empty to use $name.';
  }

  @override
  String get callMeLabel => 'What she calls you';

  @override
  String get callMeNotSet => 'Not set';

  @override
  String get callMeHint =>
      'Stored on this phone. Your phone\'s own backup may include it.';

  @override
  String get toneLabel => 'How she talks';

  @override
  String get toneFriendly => 'Friendly';

  @override
  String get toneProfessional => 'Professional';

  @override
  String get tonePlayful => 'Playful';

  @override
  String toneNote(String name) {
    return '$name uses this once she can talk with you.';
  }

  @override
  String memoriesTitle(String name) {
    return 'What $name remembers';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Stored on this phone; your phone\'s own backup may include them. While you talk with $name, she reads them when they help, and they go to Google\'s Gemini with your conversation. Delete anything at any time.';
  }

  @override
  String get memoriesEmpty =>
      'Nothing yet. Add things to keep in mind, like an allergy or a favourite food.';

  @override
  String get memoryAdd => 'Add something';

  @override
  String get memoryAddHint => 'For example: I\'m allergic to nuts';

  @override
  String get memoryForget => 'Forget this';

  @override
  String get memoriesForgetAll => 'Forget everything';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'Forget everything $name remembers? This cannot be undone.';
  }

  @override
  String get memoryForgotten => 'Forgotten';

  @override
  String get actionUndo => 'Undo';

  @override
  String memoriesFull(String name) {
    return '$name keeps up to 50 things. Forget one to add another.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Hello, $you! I\'m $name, your AI guide. I\'ll help you find your way, talk with people and stay safe on your trip.';
  }

  @override
  String guideRecovered(String name) {
    return 'Some of what $name remembered could not be read and was set aside on this phone. Check the list and add anything that is missing.';
  }

  @override
  String get undoChangedSince =>
      'It has changed since, so it cannot be undone.';

  @override
  String helpEmergencyIn(String country) {
    return 'Emergency in $country';
  }

  @override
  String get helpNoTrip =>
      'Add a trip with its destination to see that country\'s emergency numbers here. Any country\'s numbers are one tap below.';

  @override
  String get helpAllCountries => 'Emergency numbers for any country';

  @override
  String get helpDialerNote =>
      'A button opens your phone\'s dialer with the number filled in; you press call. Works offline.';

  @override
  String helpCannotCall(String number) {
    return 'This device cannot open a phone call. Dial $number from a phone.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Also: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'Try $name\'s video face (test)';
  }

  @override
  String get faceTestTitle => 'Video face (test)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'A test of a realistic face that speaks with $name\'s live voice. It uses the internet, and a session lasts at most $minutes minutes.';
  }

  @override
  String get faceTestStart => 'Start';

  @override
  String faceTestSayHello(String name) {
    return 'Ask $name to say hello';
  }

  @override
  String get faceTestHelloPrompt =>
      'Please greet me warmly in one or two short sentences and tell me what you can help with on my trip.';

  @override
  String get faceTestConnecting => 'Connecting…';

  @override
  String get faceTestEnded => 'The session has ended.';

  @override
  String get faceTestUnavailable =>
      'The video face is not available right now. Please try again later.';

  @override
  String get faceTestLimit =>
      'Today\'s video face sessions are used up. Please try again tomorrow.';

  @override
  String get faceTestOffline =>
      'No connection. Check the internet and try again.';

  @override
  String guideVoiceNote(String name) {
    return '$name speaks with a natural AI voice when you are online, and with your phone\'s voice otherwise.';
  }

  @override
  String convTalk(String name) {
    return 'Talk with $name';
  }

  @override
  String get convStart => 'Start talking';

  @override
  String get convEnd => 'End conversation';

  @override
  String get convConnecting => 'Connecting…';

  @override
  String get convListening => 'Listening… speak whenever you like.';

  @override
  String convSpeaking(String name) {
    return '$name is speaking…';
  }

  @override
  String get convInterrupt => 'Interrupt';

  @override
  String get convEnded => 'The conversation has ended.';

  @override
  String convUnavailable(String name) {
    return 'Talking with $name is not available right now. Please try again later.';
  }

  @override
  String get convLimit =>
      'Today\'s conversations are used up. Please try again tomorrow.';

  @override
  String convMicDenied(String name) {
    return 'The microphone is off for TravelBuddy. You can type to $name instead, or allow the microphone in the phone\'s settings.';
  }

  @override
  String convTypeHint(String name) {
    return 'Type to $name';
  }

  @override
  String get convSend => 'Send';

  @override
  String get convYou => 'You';

  @override
  String convPrivacy(String name) {
    return '$name is an AI. What you say goes to Google\'s Gemini to be answered; TravelBuddy\'s server does not receive it.';
  }

  @override
  String get walletIntro =>
      'Tickets, passes and bookings, kept on this phone. They open without internet.';

  @override
  String get walletAdd => 'Add a ticket or pass';

  @override
  String get walletEmpty =>
      'Nothing here yet. Add a photo of a ticket, pass or booking to keep it with you.';

  @override
  String get walletSectionReady => 'Ready to use';

  @override
  String get walletSectionUpcoming => 'Coming up';

  @override
  String get walletSectionPast => 'Used or expired';

  @override
  String get walletKindTicket => 'Ticket';

  @override
  String get walletKindPass => 'Pass';

  @override
  String get walletKindBooking => 'Booking';

  @override
  String get walletKindDocument => 'Document';

  @override
  String get walletStatusValid => 'Valid';

  @override
  String get walletStatusUpcoming => 'Not valid yet';

  @override
  String get walletStatusExpired => 'Expired';

  @override
  String get walletStatusUsed => 'Used';

  @override
  String walletExpiredBanner(String date) {
    return 'Expired on $date. Not valid any more.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Valid from $date.';
  }

  @override
  String get walletUsedBanner => 'You marked this as used.';

  @override
  String get walletMarkUsed => 'Mark as used';

  @override
  String get walletMarkNotUsed => 'Mark as not used';

  @override
  String get walletEdit => 'Edit';

  @override
  String get walletEditTitle => 'Ticket or pass';

  @override
  String get walletFieldKind => 'What it is';

  @override
  String get walletFieldTitle => 'Name';

  @override
  String get walletFieldTitleHint => 'For example: Train Tokyo to Kyoto';

  @override
  String get walletFieldHolder => 'Who it is for';

  @override
  String get walletFieldHolderHint => 'Leave empty if it is yours';

  @override
  String get walletFieldNotes => 'Booking reference, seat, notes';

  @override
  String get walletDates => 'Dates it can be used';

  @override
  String get walletDatesNone => 'No dates set';

  @override
  String get walletDatesChoose => 'Choose dates';

  @override
  String get walletDatesClear => 'Clear dates';

  @override
  String get walletNeedTitle => 'Give it a name.';

  @override
  String get walletPrivacy =>
      'Stays on this phone only. The photo is kept exactly as taken.';

  @override
  String walletDeleteConfirm(String title) {
    return 'Delete $title and its photo?';
  }

  @override
  String get walletRecovered =>
      'Some saved wallet items could not be read and were set aside on this phone. Check the list and add any that are missing.';

  @override
  String get walletNoPhoto => 'No photo';

  @override
  String get walletPhotoHint =>
      'Pinch to zoom. If a scanner cannot read it, turn the screen brightness up.';

  @override
  String get walletDeleteWaiting =>
      'The photo is still being saved, so the item was not deleted. Try Delete again in a moment.';

  @override
  String walletForHolder(String name) {
    return 'For $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'From $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'Until $date';
  }

  @override
  String interpIntro(String name) {
    return 'Talk in turn, one sentence at a time. $name says each one in the other language, out loud and on the screen.';
  }

  @override
  String get interpYouSpeak => 'You speak';

  @override
  String get interpTheySpeak => 'They speak';

  @override
  String get interpChoose => 'Choose a language';

  @override
  String get interpSwap => 'Swap languages';

  @override
  String get interpSame => 'Choose two different languages.';

  @override
  String get interpStart => 'Start interpreting';

  @override
  String get interpHeard => 'Heard';

  @override
  String get interpTranslation => 'Translation';

  @override
  String get interpTypeHint => 'Type to translate';

  @override
  String interpPrivacy(String name) {
    return '$name is an AI and can make mistakes: for medical, legal or safety matters, confirm with a professional. What is said goes to Google\'s Gemini to be translated; TravelBuddy\'s server does not receive it.';
  }

  @override
  String get tripFindFlights => 'Find flights';

  @override
  String get tripFindStays => 'Find stays';

  @override
  String get tripHandoffNote =>
      'Opens the provider\'s own site. Prices, booking and payment are theirs; TravelBuddy is not part of the booking.';

  @override
  String get tripHandoffFailed => 'Could not open the site. Please try again.';

  @override
  String get budgetTitle => 'Trip budget';

  @override
  String get budgetOpen => 'Budget';

  @override
  String budgetCardTotal(String amount) {
    return 'Budget: $amount';
  }

  @override
  String get budgetCardNoDates => 'Budget set: add dates for the total';

  @override
  String get budgetIntro =>
      'Your own estimates, in one currency. TravelBuddy adds them up exactly; prices on booking sites can differ.';

  @override
  String get budgetCurrency => 'Currency';

  @override
  String get budgetFlights => 'Flights, per person';

  @override
  String get budgetStay => 'Stay, per night';

  @override
  String get budgetTransport => 'Local transport, per person per day';

  @override
  String get budgetFood => 'Food, per person per day';

  @override
  String get budgetActivities => 'Activities and tickets, in total';

  @override
  String budgetMargin(int percent) {
    return 'Margin for the unexpected: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Subtotal';

  @override
  String budgetMarginLine(int percent) {
    return 'Margin $percent%';
  }

  @override
  String get budgetTotal => 'Total';

  @override
  String get budgetNeedDates =>
      'Add the trip\'s dates to count the nights and days.';

  @override
  String get budgetRemove => 'Remove budget';

  @override
  String get budgetBadAmount => 'Use whole numbers up to 100,000,000.';

  @override
  String get convTapToTalk => 'Tap to talk';

  @override
  String get convTapToTalkHint =>
      'For noisy places: the microphone records only between Speak and Done.';

  @override
  String get convSpeak => 'Speak';

  @override
  String get convDone => 'Done';

  @override
  String get convTapToSpeakStatus => 'Tap Speak when you are ready.';

  @override
  String get interpShowCard => 'Show full screen';

  @override
  String get privacyTitle => 'Your data and privacy';

  @override
  String get privacySubtitle =>
      'What stays on this phone, what leaves it, and deleting it';

  @override
  String get privacyOnPhone => 'Kept only on this phone';

  @override
  String privacyMemories(String name) {
    return 'What $name remembers';
  }

  @override
  String get privacyLeaves => 'What leaves your phone, only when you use it';

  @override
  String privacyLina(String name) {
    return 'Talk with $name and the Interpreter: what you say goes to Google\'s Gemini to be answered or translated, with what $name reads from the app to answer you, such as a trip, a ticket, a medicine or what she remembers. TravelBuddy\'s server does not receive it.';
  }

  @override
  String privacyFace(String name) {
    return '$name\'s video face: only $name\'s own voice goes to Simli, which moves her face. Your voice does not.';
  }

  @override
  String get privacyServer =>
      'TravelBuddy\'s server: a random install code, to count daily use. No name, trip or words.';

  @override
  String get privacyBooking =>
      'Find flights and Find stays: what you search for (places, dates, number of travelers) goes through TravelBuddy\'s server to the travel provider, Duffel; a booking link sends it straight to that site when you tap it. When you book in the app, the travelers\' names, dates of birth, email and phone go the same way to Duffel and the airline or hotel. Our server keeps none of it.';

  @override
  String get privacyNoTracking => 'No advertising, no tracking, no analytics.';

  @override
  String get privacyPermissions => 'Permissions';

  @override
  String get privacyPermissionsText =>
      'The microphone, camera, photos and notifications are asked for when first needed. You can change them at any time.';

  @override
  String get privacyOpenSettings => 'Open phone settings';

  @override
  String get privacyDelete => 'Delete everything';

  @override
  String get privacyDeleteText =>
      'Deletes everything listed under \"Kept only on this phone\", with its photos, reminders and backup copies. Settings stay.';

  @override
  String get privacyDeleteConfirm =>
      'Delete everything on this phone? This cannot be undone.';

  @override
  String get privacyDeleted => 'Everything is deleted.';

  @override
  String get rideTitle => 'Ride records';

  @override
  String get rideSubtitle =>
      'Before a taxi or ride-hail car: its photo and number plate, ready to share.';

  @override
  String get rideAdd => 'Record a ride';

  @override
  String get rideEmpty =>
      'No rides recorded. Before you get in, photograph the car and note its number plate.';

  @override
  String get ridePlate => 'Number plate';

  @override
  String get rideCar => 'Car: colour, make, company';

  @override
  String get rideDriver => 'Driver\'s name, if shown';

  @override
  String get rideNeedPlate => 'Enter the number plate.';

  @override
  String get rideShare => 'Share with someone';

  @override
  String rideShareText(String time, String plate) {
    return 'Ride at $time: number plate $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Car: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Driver: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Kept on this phone for $days days, then deleted. Shared only when you tap Share.';
  }

  @override
  String get rideDeleteConfirm => 'Delete this ride record and its photo?';

  @override
  String get meetTitle => 'Meeting point';

  @override
  String get meetHint =>
      'At a busy place, pick a spot to meet if you get separated. Every child card shows it until it ends.';

  @override
  String get meetSet => 'Set a meeting point';

  @override
  String get meetChange => 'Change';

  @override
  String get meetRemove => 'Remove';

  @override
  String get meetPlace => 'Where to meet';

  @override
  String get meetPlaceHint =>
      'For example: under the big clock in the main hall';

  @override
  String get meetNote => 'How to find it (optional)';

  @override
  String get meetUntil => 'Shown until';

  @override
  String get meetUntil2h => '2 hours from now';

  @override
  String get meetUntil4h => '4 hours from now';

  @override
  String get meetUntilToday => 'The end of today';

  @override
  String get meetUntilTomorrow => 'The end of tomorrow';

  @override
  String get meetNeedPlace => 'Say where to meet.';

  @override
  String meetActive(String time) {
    return 'Until $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Meeting point: $place';
  }

  @override
  String get costTitle => 'Shared costs';

  @override
  String get costOpen => 'Expenses';

  @override
  String costCardTotal(String amount) {
    return 'Spent: $amount';
  }

  @override
  String get costIntro =>
      'What the group spends, shared equally by the people you choose. TravelBuddy adds it up exactly and shows who owes whom.';

  @override
  String get costAdd => 'Add an expense';

  @override
  String get costEmpty => 'No expenses yet.';

  @override
  String get costTotal => 'Total spent';

  @override
  String costOfBudget(String amount) {
    return 'of a $amount budget';
  }

  @override
  String costSettleIn(String currency) {
    return 'Settled in $currency';
  }

  @override
  String get costPeople => 'Who paid, who owes';

  @override
  String costGetsBack(String amount) {
    return 'Gets back $amount';
  }

  @override
  String costOwes(String amount) {
    return 'Owes $amount';
  }

  @override
  String get costEven => 'Even';

  @override
  String get costSettle => 'To settle up';

  @override
  String costPays(String from, String to, String amount) {
    return '$from pays $to $amount';
  }

  @override
  String get costAllSettled => 'Everyone is even.';

  @override
  String get costEditTitle => 'Expense';

  @override
  String get costWhat => 'What it was';

  @override
  String get costAmount => 'Amount';

  @override
  String costRate(String from, String to) {
    return '1 $from in $to';
  }

  @override
  String costRateNote(String date) {
    return 'Rate entered by you on $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Enter the rate for $currency.';
  }

  @override
  String get costPaidBy => 'Paid by';

  @override
  String get costSplit => 'Shared by';

  @override
  String get costKind => 'Kind';

  @override
  String get costKindFlights => 'Flights';

  @override
  String get costKindStay => 'Stay';

  @override
  String get costKindTransport => 'Transport';

  @override
  String get costKindFood => 'Food';

  @override
  String get costKindActivities => 'Activities';

  @override
  String get costKindOther => 'Other';

  @override
  String get costNeedTitle => 'Say what it was.';

  @override
  String get costBadAmount => 'Enter an amount such as 12.50.';

  @override
  String get costNeedSplit => 'Choose who shares it.';

  @override
  String get costDeleteConfirm => 'Remove this expense?';

  @override
  String get costGetsBackShort => 'Gets back';

  @override
  String get costOwesShort => 'Owes';

  @override
  String get helpMoreDetails => 'More numbers';

  @override
  String linaDidChange(String name) {
    return '$name made this change.';
  }

  @override
  String get tripPlan => 'Plan';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Getting there';

  @override
  String planDay(int n) {
    return 'Day $n';
  }

  @override
  String planNote(String name, String date) {
    return 'Researched by $name on $date. Places, times and prices can change: check before you book or go.';
  }

  @override
  String get planSources => 'Sources';

  @override
  String get convSearchSuggestions => 'Search suggestions from Google';

  @override
  String get planRemove => 'Remove plan';

  @override
  String get hereTitle => 'Where you are';

  @override
  String get hereSubtitle =>
      'Your place and a map link, to show a driver or share';

  @override
  String hereWithin(int meters) {
    return 'Within about $meters m';
  }

  @override
  String hereAt(String time) {
    return 'Found at $time';
  }

  @override
  String get hereOpenMaps => 'Open in Maps';

  @override
  String get hereShare => 'Share';

  @override
  String get hereUpdate => 'Find me again';

  @override
  String get hereOff =>
      'Location is off on this phone. Turn it on to see where you are.';

  @override
  String get hereDenied =>
      'TravelBuddy may not use your location. You can allow it in the phone\'s settings.';

  @override
  String get hereFailed =>
      'Your location could not be found. Try again, ideally in the open.';

  @override
  String get hereOpenSettings => 'Open settings';

  @override
  String get hereFinding => 'Finding where you are…';

  @override
  String privacyLocation(String name) {
    return 'Where you are: only when you or $name ask, sent with your question to Google\'s Gemini; never kept on a server.';
  }

  @override
  String convShowLina(String name) {
    return 'Show $name';
  }

  @override
  String get convPhotoTake => 'Take a photo';

  @override
  String get convPhotoChoose => 'Choose a photo';

  @override
  String get convPhotoPrompt =>
      'Look at this photo and tell me what it means and what I should do.';

  @override
  String convPhotoShown(String name) {
    return '$name is looking at this';
  }

  @override
  String privacyCamera(String name) {
    return 'Photos you show $name: sent to Google\'s Gemini only when you tap Show, never kept.';
  }

  @override
  String guideVideoFace(String name) {
    return '$name\'s video face';
  }

  @override
  String get guideVideoFaceHint =>
      'Off: her voice starts sooner and stays smooth on a weak connection.';

  @override
  String get dirTitle => 'Directions';

  @override
  String get dirFrom => 'From';

  @override
  String get dirTo => 'To';

  @override
  String get dirFromHere => 'Where you are now';

  @override
  String get dirModeDriving => 'Car or taxi';

  @override
  String get dirModeWalking => 'Walk';

  @override
  String get dirModeTransit => 'Public transport';

  @override
  String get dirModeBicycling => 'Bicycle';

  @override
  String get dirShare => 'Share route';

  @override
  String dirNote(String name) {
    return '$name\'s note';
  }

  @override
  String get dirMapsNote =>
      'The map, live traffic and times open in your maps app.';

  @override
  String walletShareTip(String name) {
    return 'Tickets in Mail or Files: share them to TravelBuddy, or show them to $name with the camera.';
  }

  @override
  String get dirMapByGoogle => 'Route: Google';

  @override
  String dirMinutes(int n) {
    return '$n min';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String get placeDirections => 'Directions';

  @override
  String placePhotoBy(String author) {
    return 'Photo: $author';
  }

  @override
  String get placePhotosGoogle => 'Photos and place details from Google Maps';

  @override
  String privacyMaps(String name) {
    return 'Places and routes $name shows: the place name or the two ends of a route go through our server to Google Maps, and Google\'s photos and map load from Google; nothing is kept.';
  }

  @override
  String get extraTraffic => 'Traffic police';

  @override
  String get extraTourist => 'Tourist help';

  @override
  String get extraNonEmergency => 'Police, not urgent';

  @override
  String get extraMunicipal => 'Local police';

  @override
  String get extraCoastGuard => 'Coast guard';

  @override
  String get extraSea => 'Sea rescue';

  @override
  String get extraMountain => 'Mountain rescue';

  @override
  String get extraSearchRescue => 'Search and rescue';

  @override
  String get extraCivil => 'Civil defence';

  @override
  String get extraGas => 'Gas leak';

  @override
  String get extraElectricity => 'Power cut';

  @override
  String get extraWater => 'Water emergency';

  @override
  String get extraPoison => 'Poison control';

  @override
  String get extraRoad => 'Roadside help';

  @override
  String get extraChildren => 'Child helpline';

  @override
  String get extraCrisis => 'Crisis line';

  @override
  String get extraViolence => 'Domestic violence';

  @override
  String get extraDoctor => 'Doctor, not urgent';

  @override
  String get extraForest => 'Forest fire';

  @override
  String get extraDeaf => 'Text or SMS for deaf callers';

  @override
  String get extraMobile => 'From a mobile phone';

  @override
  String get extraSourceEnglish => 'More from the source, in English';

  @override
  String talkLimitNext(String time) {
    return 'Today\'s conversations are used up. New ones start at $time.';
  }

  @override
  String get talkLimitStill =>
      'These work without a conversation, even offline:';

  @override
  String get talkLimitHelp => 'Emergency numbers';

  @override
  String get talkLimitWallet => 'Your tickets and documents';

  @override
  String get talkLimitToday => 'Today\'s plan';

  @override
  String convLeft(int count) {
    return 'Conversations left today: $count';
  }

  @override
  String get extraAdvice => 'Emergency advice line';

  @override
  String helpDialKeypad(String number) {
    return 'Copied $number. iPhones dial numbers with # or * only from the keypad: open Phone, paste and call.';
  }

  @override
  String get extraFreeCall => 'Free call';

  @override
  String get extraPaidCall => 'Call charges apply';

  @override
  String get photoCameraOff =>
      'The camera is off for TravelBuddy. Choose a photo instead, or allow the camera in the phone\'s settings.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy may not see your photos. Take a photo instead, or allow photos in the phone\'s settings.';

  @override
  String get walletPhotoAdd => 'Add a photo of it';

  @override
  String get walletSectionDetails => 'Details';

  @override
  String get medYourPlans => 'Your medicines';

  @override
  String get flightsTitle => 'Flights';

  @override
  String get flightsFrom => 'From';

  @override
  String get flightsTo => 'To';

  @override
  String get flightsChoosePlace => 'Choose an airport or city';

  @override
  String get flightsPlaceHint => 'City or airport';

  @override
  String get flightsPlaceNone => 'No airport or city by that name.';

  @override
  String get flightsSwap => 'Swap from and to';

  @override
  String get flightsDates => 'Dates';

  @override
  String get flightsDepart => 'Departure';

  @override
  String get flightsReturn => 'Return';

  @override
  String get flightsOneWay => 'Make it one way';

  @override
  String get flightsAddReturn => 'Add a return flight';

  @override
  String get flightsWho => 'Travelers';

  @override
  String get flightsAdults => 'Adults';

  @override
  String flightsChildAge(int number) {
    return 'Age of child $number';
  }

  @override
  String get flightsAddChild => 'Add a child';

  @override
  String get flightsRemoveChild => 'Remove this child';

  @override
  String get flightsCabin => 'Cabin';

  @override
  String get flightsCabinEconomy => 'Economy';

  @override
  String get flightsCabinPremium => 'Premium economy';

  @override
  String get flightsCabinBusiness => 'Business';

  @override
  String get flightsCabinFirst => 'First';

  @override
  String get flightsNonstop => 'Nonstop only';

  @override
  String get flightsSearch => 'Search flights';

  @override
  String get flightsNeedPlaces => 'Choose where you fly from and to.';

  @override
  String get flightsPaidToProvider =>
      'Fares come straight from the airlines, taxes and fees included. Payment goes to the airline through our booking partner.';

  @override
  String get flightsSearching => 'Asking the airlines for fares…';

  @override
  String get flightsNone => 'No flights match.';

  @override
  String get flightsNoneHint =>
      'Try other dates or a nearby airport, or allow stops.';

  @override
  String get flightsSortCheapest => 'Cheapest';

  @override
  String get flightsSortFastest => 'Fastest';

  @override
  String get flightsSortEarliest => 'Earliest';

  @override
  String get flightsNonstopLabel => 'Nonstop';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops',
      one: '1 stop',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count travelers',
      one: '1 traveler',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count checked bags',
      one: '1 checked bag',
      zero: 'No checked bag',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cabin bags',
      one: '1 cabin bag',
      zero: 'No cabin bag',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Refundable';

  @override
  String get flightsNotRefundable => 'Not refundable';

  @override
  String get flightsTotalIncluded =>
      'Total for everyone, taxes and fees included';

  @override
  String get flightsTestMode =>
      'Test mode: sample fares from the provider\'s test airline. Nothing is booked or charged for real.';

  @override
  String get flightsOff =>
      'Flight search in TravelBuddy is not available right now. Google Flights has these dates ready.';

  @override
  String get flightsLimit =>
      'You have used today\'s flight searches. Try again tomorrow.';

  @override
  String get flightsOffline =>
      'The airlines are not answering. Check your connection and try again.';

  @override
  String get flightsRetry => 'Try again';

  @override
  String get flightsOpenGoogle => 'Open Google Flights';

  @override
  String get flightsOfferGone =>
      'This fare is no longer available. Search again for current fares.';

  @override
  String get flightsRefused =>
      'The airline did not accept these details. Check the names and the date of birth.';

  @override
  String get flightsUnconfirmed =>
      'The airline\'s answer did not arrive. Check your email for a confirmation before you try again.';

  @override
  String get flightsBookingOff =>
      'Booking inside TravelBuddy opens soon. Until then, book this fare with the airline or on Google Flights.';

  @override
  String get flightsSearchAgain => 'Search again';

  @override
  String get flightsReview => 'Review and book';

  @override
  String get flightsTotalToPay => 'Total to pay';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Includes $amount in taxes and fees';
  }

  @override
  String get flightsCheckingPrice => 'Checking the fare with the airline…';

  @override
  String flightsPriceChecked(String time) {
    return 'Fare checked with the airline at $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'The fare changed from $was to $now. Check it before you book.';
  }

  @override
  String get flightsOutbound => 'Outbound';

  @override
  String flightsLayover(String time, String place) {
    return '$time to change planes in $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Operated by $airline';
  }

  @override
  String get flightsRules => 'Bags and rules';

  @override
  String get flightsChanges => 'Changes';

  @override
  String get flightsRefunds => 'Refunds';

  @override
  String get flightsRuleYes => 'Allowed';

  @override
  String flightsRuleFee(String amount) {
    return 'Allowed, fee $amount';
  }

  @override
  String get flightsRuleNo => 'Not allowed';

  @override
  String get flightsRuleAsk => 'Ask the airline';

  @override
  String flightsTraveler(int number) {
    return 'Traveler $number';
  }

  @override
  String get flightsAdult => 'Adult';

  @override
  String get flightsChild => 'Child';

  @override
  String get flightsNamesAsPassport => 'Names exactly as on the passport.';

  @override
  String get flightsTitleField => 'Title';

  @override
  String get flightsTitleMr => 'Mr';

  @override
  String get flightsTitleMs => 'Ms';

  @override
  String get flightsTitleMrs => 'Mrs';

  @override
  String get flightsTitleMiss => 'Miss';

  @override
  String get flightsTitleDr => 'Dr';

  @override
  String get flightsGivenNames => 'Given names';

  @override
  String get flightsFamilyName => 'Surname';

  @override
  String get flightsBornOn => 'Date of birth';

  @override
  String get flightsSex => 'Sex, as on the passport';

  @override
  String get flightsFemale => 'Female';

  @override
  String get flightsMale => 'Male';

  @override
  String get flightsContact => 'Contact for the airline';

  @override
  String get flightsContactHint =>
      'The airline sends schedule changes and delays here.';

  @override
  String get flightsEmail => 'Email';

  @override
  String get flightsPhone => 'Mobile number with country code';

  @override
  String get flightsAccept =>
      'I have checked the names and accept the airline\'s conditions of carriage.';

  @override
  String get flightsConditions => 'Airline\'s conditions of carriage';

  @override
  String get flightsMissing => 'Fill in every traveler\'s details to book.';

  @override
  String get flightsBadEmail => 'Enter a valid email address.';

  @override
  String get flightsBadPhone =>
      'Enter the mobile number with + and the country code.';

  @override
  String get flightsAcceptFirst =>
      'Tick the box to accept the airline\'s conditions.';

  @override
  String flightsBook(String amount) {
    return 'Book for $amount';
  }

  @override
  String get flightsBooking => 'Booking with the airline…';

  @override
  String get flightsBooked => 'You\'re booked';

  @override
  String get flightsReference => 'Booking reference';

  @override
  String flightsReferenceHint(String airline) {
    return 'Use it to check in and manage the booking with $airline.';
  }

  @override
  String get flightsCopy => 'Copy the booking reference';

  @override
  String get flightsCopied => 'Booking reference copied';

  @override
  String get flightsTotalPaid => 'Total paid';

  @override
  String get flightsSavedWallet =>
      'Saved in your Wallet with the booking reference.';

  @override
  String get flightsDone => 'Done';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Flight $from to $to';
  }

  @override
  String get flightsTestBooking => 'Test booking: not a real ticket.';

  @override
  String flightsHours(int h) {
    return '$h h';
  }

  @override
  String get travelerChild => 'Child under 18';

  @override
  String get travelerChildAge => 'Age today';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age years',
      one: '1 year',
      zero: 'Under 1 year',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return 'age $age';
  }

  @override
  String get staysTitle => 'Hotels';

  @override
  String get staysWhere => 'Where to stay';

  @override
  String get staysChoosePlace => 'Choose a city or area';

  @override
  String get staysSearch => 'Search hotels';

  @override
  String get staysNeedPlace => 'Choose where you want to stay.';

  @override
  String get staysTooLong => 'A stay can be at most 30 nights.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rooms',
      one: '1 room',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Rooms';

  @override
  String get staysPaidToProvider =>
      'Prices come straight from the hotels, for the whole stay. Payment goes to the hotel through our booking partner.';

  @override
  String get staysSearching => 'Asking hotels for prices…';

  @override
  String get staysTestMode =>
      'Test mode: sample hotels from the provider\'s test system. Nothing is booked or charged for real.';

  @override
  String get staysSortRating => 'Best rated';

  @override
  String get staysNone =>
      'No hotels found for these dates here. Try other dates or a nearby area.';

  @override
  String get staysOpenBookingCom => 'Open Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Total for $nights nights, taxes included',
      one: 'Total for 1 night, taxes included',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount at the hotel';
  }

  @override
  String staysStars(int count) {
    return '$count-star hotel';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Choose a room';

  @override
  String staysCheckInAfter(String time) {
    return 'Check-in from $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Check-out by $time';
  }

  @override
  String get staysNoRooms =>
      'No rooms left for these dates. Try other dates or another hotel.';

  @override
  String get staysRoom => 'Room';

  @override
  String get staysLocalTimes => 'Times are in your phone\'s time zone.';

  @override
  String get staysRoomOnly => 'Room only';

  @override
  String get staysBreakfast => 'Breakfast included';

  @override
  String get staysHalfBoard => 'Breakfast and dinner included';

  @override
  String get staysFullBoard => 'All meals included';

  @override
  String get staysAllInclusive => 'All inclusive';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Free cancellation until $when';
  }

  @override
  String get staysPartRefund => 'Partly refundable';

  @override
  String get staysNoRefund => 'Non-refundable';

  @override
  String get staysPayAtHotel => 'Pay at the hotel';

  @override
  String get staysChoose => 'Choose this room';

  @override
  String get staysYourStay => 'Your stay';

  @override
  String get staysCancellation => 'Cancellation';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$amount back if cancelled before $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Plus $amount paid at the hotel (for example city tax)';
  }

  @override
  String get staysChecking => 'Checking the price with the hotel…';

  @override
  String staysChecked(String time) {
    return 'Price checked with the hotel at $time';
  }

  @override
  String get staysBookingSoon =>
      'Booking inside TravelBuddy opens soon. Until then, book this room on Booking.com; your dates and guests are filled in.';

  @override
  String get staysPayAtHotelNote =>
      'This rate is paid at the hotel, so it is booked with the hotel: Booking.com has your dates and guests filled in.';

  @override
  String get staysLeadGuest => 'Guest';

  @override
  String get staysLeadGuestHint =>
      'The room is booked in this name. Bring a matching ID to check in.';

  @override
  String get staysRequests => 'Requests for the hotel (optional)';

  @override
  String get staysRequestsHint =>
      'For example a quiet room or a late arrival. No health details.';

  @override
  String get staysAccept =>
      'I have checked the name and dates and accept the hotel\'s cancellation terms and conditions.';

  @override
  String get staysAcceptFirst =>
      'Tick the box to confirm the name, dates and cancellation terms.';

  @override
  String get staysOtherRooms => 'Other rooms';

  @override
  String get staysBooking => 'Booking with the hotel…';

  @override
  String get staysReferenceHint =>
      'Show it at check-in and use it to manage the booking with the hotel.';

  @override
  String get staysTestBooking => 'Test booking: not a real reservation.';

  @override
  String get planNone => 'This trip has no plan';

  @override
  String planNoneBody(String name) {
    return 'Ask $name to plan it: her plan, with its sources, appears here.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'You pay $to $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from pays you $amount';
  }

  @override
  String get hereTypeLabel => 'Or type where you are';

  @override
  String get hereTypeHint => 'A street, station or landmark, with the city';

  @override
  String get hereTypeUse => 'Use this place';

  @override
  String hereTypedNote(String name) {
    return 'You typed this place. $name uses it until the phone\'s location is allowed.';
  }

  @override
  String get hereTypeAgain => 'Type another place';

  @override
  String get tripDraftRestored =>
      'You were adding this trip when TravelBuddy closed. Everything you entered is still here.';

  @override
  String get tripDraftStartOver => 'Start over';

  @override
  String get rideIdPhoto => 'Driver\'s ID card (optional)';

  @override
  String get rideIdPhotoNote =>
      'Where drivers show an ID card, a photo of it helps if you ever need to find the car again.';

  @override
  String get ridePlace => 'Where you got in (optional)';

  @override
  String rideSharePlace(String place) {
    return 'Picked up at: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name needs your OK';
  }

  @override
  String get tapConfirm => 'Confirm';

  @override
  String get tapNotNow => 'Not now';

  @override
  String get tapRemember => 'Remember this';

  @override
  String get tapForgetAll => 'Forget everything remembered';

  @override
  String get tapAddTraveler => 'Add a traveler to the trip';

  @override
  String get tapDeleteTrip => 'Delete this trip';

  @override
  String get tapSaveWallet => 'Save to the Wallet';

  @override
  String get tapMarkUsed => 'Mark as used';

  @override
  String get tapMarkNotUsed => 'Mark as not used';

  @override
  String get tapDeleteWallet => 'Delete from the Wallet';

  @override
  String get tapSaveChildCard => 'Save the child card';

  @override
  String get tapDeleteChildCard => 'Delete the child card';

  @override
  String get tapConfirmMedicine =>
      'Confirm the medicine and turn on its reminders';

  @override
  String get tapDeleteMedicine => 'Delete the medicine and its history';

  @override
  String get tapRecordDose => 'Record the dose';

  @override
  String get tapMedicineNames => 'Change how reminders show medicine names';

  @override
  String get tapSetting => 'Change a setting';

  @override
  String get tapDeleteAll => 'Delete everything on this phone';

  @override
  String get tapDiscardSetAside => 'Delete the copy kept after a recovery';

  @override
  String get tapGoAhead => 'Go ahead';

  @override
  String get lostTitle => 'Lost wallet or cards';

  @override
  String get lostSubtitle => 'Calm steps, in order';

  @override
  String get lostIntro => 'One step at a time. Tap a step when it is done.';

  @override
  String get lostDanger =>
      'In danger or hurt? Call the emergency number first.';

  @override
  String get lostEmergencyNumbers => 'Emergency numbers';

  @override
  String get lostFindPolice => 'Nearest police station';

  @override
  String get lostStepSearch =>
      'Check your bags and pockets, then think back to where you last paid. If it was a shop or a taxi, call them.';

  @override
  String get lostStepBlock =>
      'Block your cards now, even if the wallet may turn up: in your bank\'s app, or on the phone number on its website.';

  @override
  String get lostStepPolice =>
      'Report it at the nearest police station and ask for a report number: banks and insurers ask for it.';

  @override
  String get lostStepPassport =>
      'If your passport or ID was in it, contact your country\'s embassy or consulate for a replacement.';

  @override
  String get lostStepWallet =>
      'Your tickets, passes and bookings in TravelBuddy\'s Wallet are still on this phone.';

  @override
  String get tapKeepsPhoto => 'The photo you showed is kept as the original.';

  @override
  String get staysWho => 'Guests';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guests',
      one: '1 guest',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'Fill in the guest\'s name to book.';

  @override
  String get privacyExport => 'Export my data';

  @override
  String privacyExportText(String name) {
    return 'A file with your trips, travellers, wallet, child cards, rides, medicines and what $name remembers, with their photos. You choose where to save or send it; TravelBuddy sends it nowhere.';
  }

  @override
  String get privacyExportSubject => 'My TravelBuddy data';

  @override
  String get privacyExportFailed => 'The file could not be made. Try again.';

  @override
  String get familyTitle => 'Family needs';

  @override
  String get familySubtitle => 'Toilets, baby changing, nursing rooms nearby';

  @override
  String get familyIntro =>
      'Each button opens your maps app at what is near you. Opening hours, access and reviews are as the maps app shows them; check them there.';

  @override
  String get familyOpensMaps => 'Opens your maps app nearby';

  @override
  String get familyToilets => 'Toilets';

  @override
  String get familyChanging => 'Baby-changing room';

  @override
  String get familyNursing => 'Nursing room';

  @override
  String get familyPharmacy => 'Pharmacy';

  @override
  String get familyPlayground => 'Playground';

  @override
  String get familyFood => 'Family-friendly places to eat';

  @override
  String familyStroller(String name) {
    return 'With a stroller: ask $name for a route. She flags a station or route with stairs only, and says \"not known\" when the source does not say whether there is a lift.';
  }

  @override
  String familyFares(String name) {
    return 'Child fares and free ages differ by operator. $name marks a child fare as an estimate unless she shows its source.';
  }

  @override
  String get walletCancelBooking => 'Cancel booking';

  @override
  String get walletCancelTitle => 'Cancel this booking?';

  @override
  String walletCancelRefund(String amount) {
    return 'The airline refunds $amount.';
  }

  @override
  String get walletCancelNoRefund => 'This fare has no refund.';

  @override
  String get walletCancelRefundUnknown =>
      'The airline has not said how much it refunds.';

  @override
  String get walletCancelToPayment =>
      'It goes back to the way the booking was paid.';

  @override
  String get walletCancelToVoucher =>
      'It comes as an airline voucher, not money.';

  @override
  String get walletCancelCredits =>
      'The airline also issues credit for a later flight.';

  @override
  String walletCancelUntil(String time) {
    return 'These terms hold until $time.';
  }

  @override
  String get walletCancelTest =>
      'Test booking: nobody paid, so no money moves.';

  @override
  String get walletCancelKeep => 'Keep booking';

  @override
  String get walletCancelled => 'Booking cancelled.';

  @override
  String walletCancelledNote(String amount) {
    return 'Cancelled with the airline. Refund: $amount';
  }

  @override
  String get walletStatusCancelled => 'Cancelled';

  @override
  String walletCancelledBanner(String date) {
    return 'Cancelled with the airline on $date.';
  }

  @override
  String get walletCancelNotYours =>
      'This booking was made on another phone. Cancel it with the airline, using the reference.';

  @override
  String get walletCancelRefused =>
      'The airline cannot cancel it here. Contact the airline with the reference.';

  @override
  String get walletCancelExpired =>
      'Those terms ran out. Ask again for the current terms.';

  @override
  String get walletCancelOffline =>
      'No answer from the airline. Nothing was cancelled; try again.';

  @override
  String get walletCancelUnconfirmed =>
      'The answer was lost on the way. Check your email before trying again: the booking may be cancelled.';

  @override
  String get walletCancelLimit =>
      'This phone has asked too often today. Try again tomorrow.';

  @override
  String get walletCancelOff =>
      'Cancelling in TravelBuddy is not open right now. Contact the airline with the reference.';

  @override
  String get checkInTitle => 'Check-in';

  @override
  String get checkInSubtitle =>
      'If you don\'t check in on time, someone you trust is e-mailed';

  @override
  String get checkInIntro =>
      'Going somewhere alone? Set a time. If you have not checked in shortly after it, your contact gets one e-mail with your plan and, if you choose, where you were. The TravelBuddy server sends it, so it works even if your phone is off or lost.';

  @override
  String get checkInOff =>
      'Check-in alerts are not switched on yet. When they are, you can set one here.';

  @override
  String get checkInWho => 'Who is told';

  @override
  String get checkInYourName => 'Your name, as they know you';

  @override
  String get checkInContactName => 'Their name';

  @override
  String get checkInContactEmail => 'Their e-mail';

  @override
  String get checkInNameInvalid => 'Use letters only.';

  @override
  String get checkInEmailInvalid => 'Enter an e-mail address.';

  @override
  String get checkInAsk => 'Ask them to confirm';

  @override
  String checkInAsked(String contact) {
    return 'We e-mailed $contact a link. You can start once they press Confirm in it.';
  }

  @override
  String get checkInRecheck => 'Check again';

  @override
  String checkInConfirmed(String contact) {
    return '$contact has confirmed their address.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact has stopped e-mails from TravelBuddy. Choose someone else.';
  }

  @override
  String get checkInWhen => 'When will you check in?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours h';
  }

  @override
  String get checkInPickTime => 'Pick a time';

  @override
  String checkInDueText(String time) {
    return 'Check in by $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Pick a time between 5 minutes and 24 hours from now.';

  @override
  String get checkInGrace => 'E-mail them after';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'If you have not checked in $minutes minutes after that time, $contact gets one e-mail.';
  }

  @override
  String get checkInPlan => 'Your plan (optional)';

  @override
  String get checkInPlanHint => 'Where you are going and how you will get back';

  @override
  String get checkInShare => 'Include where I am';

  @override
  String get checkInShareText =>
      'Sent only if you miss the check-in: your last known position, with its time and accuracy.';

  @override
  String get checkInStart => 'Start check-in';

  @override
  String get checkInChannels => 'How they are told';

  @override
  String checkInChannelEmail(String contact) {
    return 'E-mail to $contact';
  }

  @override
  String get checkInChannelEmailAny => 'E-mail';

  @override
  String get checkInChannelSms => 'Text message (SMS)';

  @override
  String get checkInChannelApp => 'Notification in their TravelBuddy app';

  @override
  String get checkInReady => 'Ready';

  @override
  String get checkInNotAvailable => 'Not available yet';

  @override
  String checkInSentAt(String time) {
    return 'Sent at $time';
  }

  @override
  String get checkInNotSent => 'Could not be sent';

  @override
  String get checkInBy => 'Check in by';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return '$hours h $minutes min left';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return '$minutes min left';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'If you have not checked in, $contact is e-mailed at $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'Your check-in time has passed. Check in now, or $contact is e-mailed at $time.';
  }

  @override
  String get checkInSafe => 'I\'m safe: end check-in';

  @override
  String get checkInExtend => 'Add 30 minutes';

  @override
  String get checkInEnded => 'Check-in ended. Nothing was sent.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Check-in ended. Tell $contact you are safe.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'You missed the check-in. $contact was e-mailed at $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'You missed the check-in, but the e-mail to $contact could not be sent. If you need help, call the local emergency number.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'The server last heard from this phone at $time.';
  }

  @override
  String get checkInReminders =>
      'This phone will remind you before your check-in time.';

  @override
  String get checkInRemindersOff =>
      'Notifications are off, so this phone will not remind you. Keep an eye on the time.';

  @override
  String get checkInNoLocation =>
      'Your location could not be read, so it is not included.';

  @override
  String get checkInReminderTitle => 'Time to check in';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Check in by $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Open TravelBuddy and tap I\'m safe, or $contact is e-mailed at $time.';
  }

  @override
  String get checkInChannelName => 'Check-in reminders';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact has not confirmed yet. Ask them to open the e-mail and press Confirm.';
  }

  @override
  String get checkInTroubleGone =>
      'The server no longer has this check-in. It has ended.';

  @override
  String get checkInTroubleLimit =>
      'This phone has reached today\'s limit. Try again tomorrow.';

  @override
  String get checkInTroubleOffline =>
      'No connection. Nothing changed: try again when you are online.';

  @override
  String get checkInTroubleBusy =>
      'The server is busy. Nothing changed: try again in a moment.';

  @override
  String get checkInTroubleRejected => 'That did not work. Nothing changed.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Your check-in will be ended first: $contact will not be e-mailed.';
  }

  @override
  String get privacyCheckIn =>
      'Check-in: while one runs, your name, your contact\'s name and e-mail, your plan and, if you choose, your location go to TravelBuddy\'s server. If you miss it, your contact gets them in one e-mail. The server deletes a check-in when it ends (a missed one a day later), and forgets a contact\'s address after a year without use or at once if they stop the e-mails.';

  @override
  String get convContinueTitle => 'Continue where you left off';

  @override
  String convContinueLast(String said) {
    return 'Last words: “$said”';
  }

  @override
  String get convContinue => 'Continue the conversation';

  @override
  String get convStartNew => 'Start a new conversation';

  @override
  String get convContinueNote =>
      'A conversation can be continued for up to 2 hours after it ends. Continuing counts as one of today\'s conversations.';

  @override
  String get convNotContinued =>
      'The earlier conversation could not be continued. Start a new one.';

  @override
  String get stepperLess => 'remove one';

  @override
  String get stepperMore => 'add one';

  @override
  String get tripShareRow => 'Share with travel companions';

  @override
  String get tripShareRowNote =>
      'They see the trip on their phones and can change it too';

  @override
  String tripSharedWith(String names) {
    return 'Shared with $names';
  }

  @override
  String get tripJoin => 'Join a shared trip';

  @override
  String get groupTitle => 'Share this trip';

  @override
  String get groupIntro =>
      'People you invite see this trip on their phones and can change it too. Changes reach everyone when their phones are online.';

  @override
  String get groupWhatShared => 'What is shared';

  @override
  String get groupShared =>
      'The trip\'s title, place and dates, its plan and budget, the travellers\' names and the shared costs.';

  @override
  String get groupNotShared =>
      'Never shared: your wallet, medicines, child cards, check-ins and conversations with Lina.';

  @override
  String get groupKeptBefore =>
      'The shared copy stays on TravelBuddy\'s server until 30 days after the trip ends (a year for a trip without dates), or until everyone has stopped sharing.';

  @override
  String groupKept(String date) {
    return 'The shared copy is deleted from TravelBuddy\'s server on $date, or as soon as everyone has stopped sharing.';
  }

  @override
  String get groupYourName => 'Your name, as the others will see it';

  @override
  String get groupNameInvalid =>
      'Use 1 to 40 letters, numbers, spaces, dots or hyphens.';

  @override
  String get groupShareButton => 'Share this trip';

  @override
  String get groupInvite => 'Invitation';

  @override
  String groupInviteNote(String date) {
    return 'Send it only to the people you are inviting: anyone who has it can join until $date.';
  }

  @override
  String get groupInviteSend => 'Send the invitation';

  @override
  String get groupInviteCopy => 'Copy';

  @override
  String get groupInviteCopied => 'Invitation copied';

  @override
  String get groupInviteNew => 'Make a new invitation';

  @override
  String get groupInviteNewNote => 'The earlier invitation stops working.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Join my trip “$trip” in TravelBuddy: on the Trip tab choose “Join a shared trip” and paste this invitation: $code';
  }

  @override
  String get groupMembers => 'Sharing this trip';

  @override
  String groupMe(String name) {
    return '$name (you)';
  }

  @override
  String groupLeft(String names) {
    return 'Stopped sharing: $names';
  }

  @override
  String get groupSyncNow => 'Sync now';

  @override
  String groupUpToDate(String time) {
    return 'Up to date · synced at $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting to be sent',
      one: '1 change waiting to be sent',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'No connection. Your changes stay on this phone and are sent when it is back online.';

  @override
  String groupLastChange(String who, String time) {
    return 'Last change: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Changed on two phones';

  @override
  String groupConflictBody(String who) {
    return 'Also changed by $who. Choose which version everyone keeps.';
  }

  @override
  String get groupPartTrip => 'Title, place and dates';

  @override
  String get groupPartPlan => 'Plan';

  @override
  String get groupPartBudget => 'Budget';

  @override
  String get groupPartCosts => 'Currency of the costs';

  @override
  String get groupPartTraveler => 'Traveller';

  @override
  String get groupPartExpense => 'Expense';

  @override
  String groupMine(String value) {
    return 'Mine: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'Theirs: $value';
  }

  @override
  String get groupDeleted => 'deleted';

  @override
  String get groupKeepMine => 'Keep mine';

  @override
  String get groupUseTheirs => 'Use theirs';

  @override
  String get groupLeave => 'Stop sharing on this phone';

  @override
  String get groupLeaveTitle => 'Stop sharing this trip?';

  @override
  String get groupLeaveBody =>
      'You will no longer get the others\' changes, and they will no longer get yours. The trip stays on this phone as it is now.';

  @override
  String get groupLeaveYes => 'Stop sharing';

  @override
  String get groupGone =>
      'This trip is no longer shared: everyone else stopped sharing, or the shared copy was deleted after the trip. Your copy stays on this phone.';

  @override
  String get groupOff =>
      'Sharing trips is not available right now. Trips already shared keep syncing.';

  @override
  String get groupBusy =>
      'TravelBuddy\'s server is busy. Try again in a minute.';

  @override
  String get groupLimit =>
      'This phone has shared or joined as many trips as it can today. Try again tomorrow.';

  @override
  String get groupInviteInvalid =>
      'This invitation does not work. It may be mistyped, replaced by a newer one, or more than 7 days old. Ask for a new one.';

  @override
  String get groupFull =>
      'This trip already has 12 people sharing it, the most a shared trip can have.';

  @override
  String get groupTooLarge =>
      'This trip is too large to share: its plan or its list of costs is very long.';

  @override
  String get groupFailed => 'That did not work. Try again.';

  @override
  String get groupJoinIntro =>
      'Paste the invitation a travel companion sent you. The trip then appears on your phone, and changes reach everyone.';

  @override
  String get groupJoinCode => 'Invitation';

  @override
  String get groupJoinButton => 'Join the trip';

  @override
  String get groupJoinBadCode =>
      'That is not a TravelBuddy invitation. It starts with TB1-.';

  @override
  String groupJoined(String trip) {
    return 'You joined “$trip”.';
  }

  @override
  String get privacySharedTrips =>
      'Shared trips: a shared trip\'s title, place, dates, plan, budget, travellers\' names and costs, and the names of the people sharing it, are on TravelBuddy\'s server until 30 days after the trip ends (a year for a trip without dates), or until everyone has stopped sharing.';

  @override
  String get groupWhereTitle => 'Where everyone is';

  @override
  String get groupWhereRowNote =>
      'Show each other where you are, and agree on a meeting point';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people are showing where they are',
      one: '1 person is showing where they are',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Meeting point';

  @override
  String get groupPointNone =>
      'No meeting point yet. Set one where you are standing, so everyone can find it.';

  @override
  String get groupPointSetHere => 'Set a meeting point here';

  @override
  String get groupPointMoveHere => 'Move it here';

  @override
  String get groupPointClear => 'Clear the meeting point';

  @override
  String groupPointAt(String time) {
    return 'Meet at $time';
  }

  @override
  String get groupPointNoTime => 'No time agreed';

  @override
  String groupPointBy(String name, String time) {
    return 'Set by $name at $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Set by you at $time';
  }

  @override
  String get groupPointWalk => 'Walk there';

  @override
  String get groupPointDialogTitle => 'A meeting point where you are';

  @override
  String get groupPointHereNote =>
      'The point is where you are standing now. Everyone sharing this trip will see it.';

  @override
  String get groupPointLabel => 'What to call it';

  @override
  String get groupPointLabelHint => 'For example: the east gate of the market';

  @override
  String get groupPointLabelInvalid => 'Give it a name of up to 80 characters.';

  @override
  String get groupPointTime => 'Time to meet (optional)';

  @override
  String get groupPointPickTime => 'Choose a time';

  @override
  String get groupPointRemoveTime => 'Remove the time';

  @override
  String get groupPointSave => 'Set the meeting point';

  @override
  String get groupEveryone => 'Everyone';

  @override
  String groupWalkToPoint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'About $minutes min walk to the meeting point',
      one: 'About 1 min walk to the meeting point',
    );
    return '$_temp0';
  }

  @override
  String groupWalkFromYou(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'About $minutes min walk from you',
      one: 'About 1 min walk from you',
    );
    return '$_temp0';
  }

  @override
  String groupAway(String distance) {
    return '$distance away';
  }

  @override
  String get groupUpdatedNow => 'Updated just now';

  @override
  String groupUpdatedAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Updated $minutes min ago',
      one: 'Updated 1 min ago',
    );
    return '$_temp0';
  }

  @override
  String groupLastSeen(String time) {
    return 'Last seen at $time';
  }

  @override
  String get groupNotShowing => 'Not showing where they are';

  @override
  String get groupYouNotShowing => 'You are not showing where you are';

  @override
  String groupOnMap(String name) {
    return 'Show $name on the map';
  }

  @override
  String get groupWalkNote =>
      'Walking times are estimates from the straight-line distance. The maps app shows the real route.';

  @override
  String get groupYourLocation => 'Your location';

  @override
  String get groupShowIntro =>
      'Show the others where you are, for as long as you choose. It is sent only while TravelBuddy is open on your phone, and stops by itself.';

  @override
  String groupShowHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String get groupShowButton => 'Show where I am';

  @override
  String groupShowingUntil(String time) {
    return 'The others can see where you are until $time.';
  }

  @override
  String get groupShowingNote =>
      'Sent while TravelBuddy is open. When it is closed, the others see when you were last seen.';

  @override
  String get groupStopShowing => 'Stop showing where I am';

  @override
  String distMeters(String n) {
    return '$n m';
  }

  @override
  String distKm(String n) {
    return '$n km';
  }

  @override
  String distMiles(String n) {
    return '$n mi';
  }

  @override
  String get privacyGroupLocation =>
      'Where you are, only while you show it to a shared trip: your position goes to TravelBuddy\'s server for the people sharing that trip, and is deleted when the time you chose ends, when you stop or when you leave the trip. A meeting point is deleted 3 hours after its time (a day if it has none).';

  @override
  String get voteTitle => 'Group decisions';

  @override
  String get voteRowNote =>
      'Ask the group, and everyone votes from their own phone';

  @override
  String get voteNone =>
      'No question for the group yet. Ask one, and everyone votes from their own phone.';

  @override
  String get voteAsk => 'Ask the group';

  @override
  String get voteAskNew => 'Ask something new';

  @override
  String voteAskedBy(String name) {
    return 'Asked by $name';
  }

  @override
  String get voteAskedByYou => 'Asked by you';

  @override
  String voteClosesAt(String time) {
    return 'Votes close at $time';
  }

  @override
  String get voteOpenUntilCounted => 'Open until someone counts the votes';

  @override
  String voteCountedBy(String name, String time) {
    return 'Counted by $name at $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Closed at $time';
  }

  @override
  String voteDecided(String option) {
    return 'Decided: $option';
  }

  @override
  String voteTie(String options) {
    return 'A tie: $options';
  }

  @override
  String get voteNoVotes => 'Nobody voted';

  @override
  String voteProgress(int voted, int total) {
    return 'Votes in: $voted of $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Still to vote: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '1 vote',
      zero: 'No votes',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Left out of the count · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Your vote';

  @override
  String get voteWithdraw => 'Take back my vote';

  @override
  String get voteCount => 'Count the votes now';

  @override
  String get voteNeedsTitle => 'Needs for group choices';

  @override
  String get voteNeedsNote =>
      'The people you share this trip with see these. An option marked as not meeting them is left out of the count.';

  @override
  String get needStepFree => 'Step-free access';

  @override
  String get needVegetarian => 'Vegetarian';

  @override
  String get needVegan => 'Vegan';

  @override
  String get needHalal => 'Halal';

  @override
  String get needGlutenFree => 'Gluten-free';

  @override
  String get voteChanged =>
      'The vote changed while you were on it. This is the latest.';

  @override
  String get voteStillOpen =>
      'Someone else\'s question is still open. Count it first, or wait until it closes.';

  @override
  String get voteNewTitle => 'Ask the group';

  @override
  String get voteNewQuestion => 'Question';

  @override
  String get voteNewQuestionHint => 'For example: where shall we eat tonight?';

  @override
  String get voteNewOptions => 'Options';

  @override
  String voteNewOption(int n) {
    return 'Option $n';
  }

  @override
  String get voteNewRemove => 'Remove this option';

  @override
  String get voteNewDoesNotSuit => 'Does not suit:';

  @override
  String get voteNewNeedQuestion => 'Write the question, up to 120 characters.';

  @override
  String get voteNewNeedOptions =>
      'Write at least two different options, up to 80 characters each.';

  @override
  String get voteNewAdd => 'Add an option';

  @override
  String get voteNewOpenFor => 'Votes close';

  @override
  String get voteForCounted => 'When counted';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'In $minutes minutes',
      one: 'In 1 minute',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'In $hours hours',
      one: 'In 1 hour',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'Send to the group';

  @override
  String get privacyGroupVote =>
      'Your votes and your needs for group choices, only in a shared trip: they go to TravelBuddy\'s server for the people sharing that trip. A vote is deleted a day after it is counted; your needs when you change them, when you leave the trip or with the trip.';

  @override
  String get tapAskGroup => 'Ask the group to vote';

  @override
  String get arrivalTitle => 'Arrival briefing';

  @override
  String get arrivalRowNote =>
      'Your first night, emergency numbers, money. Works offline.';

  @override
  String arrivalIn(String country) {
    return 'Arriving in $country';
  }

  @override
  String get arrivalSaved =>
      'Everything here is saved on your phone and works with no connection.';

  @override
  String get arrivalStayTitle => 'Your first night';

  @override
  String get arrivalStayNone =>
      'No booking for your first night in the Wallet yet. Add it before you fly, and it is here when you land.';

  @override
  String get arrivalStayAdd => 'Add a booking to the Wallet';

  @override
  String get arrivalDirections => 'Directions in your maps app';

  @override
  String arrivalFaresNone(String country) {
    return 'Usual taxi and public transport fares in $country have not been checked yet, so none are shown.';
  }

  @override
  String get arrivalEmergencyTitle => 'Emergency numbers';

  @override
  String get arrivalMoneyTitle => 'Money and phone';

  @override
  String get arrivalCurrency => 'Local currency';

  @override
  String get arrivalCallingCode => 'Country calling code';

  @override
  String arrivalFacts(String date) {
    return 'Currency and calling code from public sources, as of $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Where to get cash and a SIM or eSIM in $country has not been checked yet.';
  }

  @override
  String get arrivalScamsTitle => 'Scams and customs';

  @override
  String arrivalScamsNone(String country) {
    return 'Common scams and local customs in $country have not been reviewed yet, so none are shown rather than guessed.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy does not know this trip\'s country yet, so there is no briefing.';

  @override
  String get sosTitle => 'Quick help';

  @override
  String get sosSetupTitle => 'Discreet SOS';

  @override
  String get sosHelpNote =>
      'A hidden way to share where you are, a fake call, emergency numbers';

  @override
  String get sosIntro =>
      'For when you cannot call openly. Quick help shares where you are with your safety contact for a limited time, can show a fake incoming call to help you leave, and puts the emergency numbers one tap away. It makes no sound and never calls anyone by itself.';

  @override
  String get sosHowTitle => 'How to open Quick help';

  @override
  String get sosHowIcon =>
      'Press and hold the TravelBuddy icon on your home screen, then choose Quick help';

  @override
  String get sosHowHelp => 'Or press and hold Help at the bottom of the app';

  @override
  String get sosWhoTitle => 'Who is told';

  @override
  String get sosNoContactSetup =>
      'No safety contact yet. Add one: they confirm their e-mail address once, then get a link to your location if you use Quick help.';

  @override
  String get sosSetUp => 'Add a safety contact';

  @override
  String get sosShareOffSetup =>
      'Sharing by e-mail is not switched on yet. Until it is, Quick help offers to send your location by message.';

  @override
  String get sosShareFor => 'Share my location for';

  @override
  String sosMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get sosCallerTitle => 'Fake call from';

  @override
  String get sosCallerDefault => 'Home';

  @override
  String get sosCallerHint => 'The name the fake call shows';

  @override
  String get sosTryCall => 'Try the fake call';

  @override
  String get sosTry => 'Try Quick help (nothing is sent)';

  @override
  String get sosFakeCall => 'Fake incoming call';

  @override
  String get sosNeverDials =>
      'Nothing here calls anyone by itself, and the page makes no sound.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Sharing your location with $name in $seconds s';
  }

  @override
  String get sosCancel => 'Cancel';

  @override
  String get sosCancelled => 'Cancelled. Nothing was sent.';

  @override
  String get sosStarting => 'Sharing your location…';

  @override
  String sosSharing(String name, String time) {
    return 'Sharing your location with $name until $time';
  }

  @override
  String sosSent(String name, String time) {
    return '$name was e-mailed a link to it at $time.';
  }

  @override
  String sosNotSent(String name) {
    return 'The e-mail to $name could not be sent. Send your location by message as well.';
  }

  @override
  String get sosStop => 'Stop sharing';

  @override
  String get sosEnded => 'Sharing stopped. Nothing more is sent.';

  @override
  String get sosQueued =>
      'No connection. Your location will be shared as soon as there is one, while TravelBuddy is open.';

  @override
  String get sosNoContact =>
      'No safety contact is set up, so your location cannot be shared by e-mail.';

  @override
  String sosNotConfirmed(String name) {
    return '$name has not confirmed their e-mail address yet, so nothing can be sent to them.';
  }

  @override
  String get sosShareOff => 'Sharing by e-mail is not switched on yet.';

  @override
  String get sosShareFailed => 'Sharing did not work this time.';

  @override
  String get sosMessageNote =>
      'You can send your location yourself, through your messaging app.';

  @override
  String get sosSendMessage => 'Send my location by message';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'I need help. This is where I am: $link (at $time, accurate to about $meters m).';
  }

  @override
  String get sosMessageNoPlace =>
      'I need help. My phone could not find where I am.';

  @override
  String get sosTrialNote =>
      'A rehearsal: nothing is sent to anyone. This is what Quick help looks like.';

  @override
  String get fakeIncoming => 'Incoming call';

  @override
  String get fakeAccept => 'Accept';

  @override
  String get fakeDecline => 'Decline';

  @override
  String get fakeEnd => 'End';

  @override
  String get privacySos =>
      'Quick help, only when you use it: your position goes to TravelBuddy\'s server and your safety contact gets one e-mail with a link to it, updated while the app is open, until the time you chose. Then it is deleted.';
}
