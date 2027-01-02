// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'আপনার গাইড একজন এআই সঙ্গী, কোনো মানুষ নয়।';

  @override
  String get translationNotice =>
      'এই ভাষাটি এআই দিয়ে অনুবাদ করা হয়েছে এবং এখনো কোনো মাতৃভাষী এটি যাচাই করেননি।';

  @override
  String get navCompanion => 'সঙ্গী';

  @override
  String get navTrip => 'ভ্রমণ';

  @override
  String get navWallet => 'ওয়ালেট';

  @override
  String get navHelp => 'সাহায্য';

  @override
  String get navMore => 'আরও';

  @override
  String get screenWelcome => 'স্বাগতম';

  @override
  String get screenCompanion => 'সঙ্গী';

  @override
  String get screenTripAndMap => 'ভ্রমণ ও মানচিত্র';

  @override
  String get screenInterpreter => 'দোভাষী';

  @override
  String get screenWalletAndScan => 'ওয়ালেট ও স্ক্যান';

  @override
  String get screenHelpAndReminders => 'সাহায্য ও রিমাইন্ডার';

  @override
  String get screenPassAndOffers => 'পাস ও অফার';

  @override
  String get screenSettings => 'সেটিংস';

  @override
  String get purposeCompanion =>
      'কথা বলুন, অনুবাদ করান, স্ক্যান করুন বা সাহায্য চান। আপনার চলতি ভ্রমণ সবসময় চোখের সামনে থাকে।';

  @override
  String get purposeTrip => 'আপনার ভ্রমণসূচি, পথ এবং পরবর্তী করণীয়।';

  @override
  String get purposeInterpreter =>
      'কারও সঙ্গে তার নিজের ভাষায় কথা বলুন, দুই পক্ষের কথাই স্ক্রিনে দেখা যাবে।';

  @override
  String get purposeWallet =>
      'টিকিট ও পাস মূল রূপে সংরক্ষিত, অফলাইনেও ব্যবহারযোগ্য।';

  @override
  String get purposeHelp =>
      'জরুরি নম্বর ও সাহায্য, যা ইন্টারনেট বা পাস ছাড়াই কাজ করে।';

  @override
  String get purposePass =>
      'আপনার ট্রিপ পাস, কতটা ব্যবহার করেছেন, এবং চাইলে অফার।';

  @override
  String get comingLater => 'এই অংশটি পরবর্তী টেস্ট বিল্ডে আসবে।';

  @override
  String get helpFindNumbers => 'যেকোনো দেশের জরুরি নম্বর';

  @override
  String get coverageTitle => 'TravelBuddy কোথায় সাহায্য করতে পারে';

  @override
  String get coverageSubtitle => 'প্রতিটি দেশ ও অঞ্চল, তার কভারেজের অবস্থাসহ';

  @override
  String get coverageSearchHint => 'দেশ বা অঞ্চল খুঁজুন';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesStringটি দেশ ও অঞ্চল, $languagesStringটি ভাষা। $date তারিখের তথ্য।';
  }

  @override
  String get coverageLoadError => 'কভারেজের তথ্য পড়া যায়নি।';

  @override
  String get layerAvailable => 'উপলব্ধ, এখনো যাচাই হয়নি';

  @override
  String get layerReviewed => 'স্থানীয় ভাষাভাষী যাচাই করেছেন';

  @override
  String get layerVerified => 'বাস্তব ভ্রমণে প্রমাণিত';

  @override
  String get chipAvailable => 'উপলব্ধ';

  @override
  String get chipReviewed => 'যাচাইকৃত';

  @override
  String get chipVerified => 'প্রমাণিত';

  @override
  String get layerAvailableExplain =>
      'এখানে অ্যাপটি সর্বজনীন তথ্য ও এআই দিয়ে কাজ করে। এই জায়গার জন্য এখনো কেউ এটি যাচাই করেননি।';

  @override
  String get layerReviewedExplain =>
      'স্থানীয় ভাষার একজন বক্তা জরুরি, কেনাকাটা ও নিরাপত্তা-সংক্রান্ত তথ্য যাচাই করেছেন।';

  @override
  String get layerVerifiedExplain =>
      'একজন প্রকৃত ভ্রমণকারী এখানে TravelBuddy ব্যবহার করেছেন এবং মূল যাত্রাপথ ঠিকভাবে কাজ করেছে।';

  @override
  String get fieldRegion => 'অঞ্চল';

  @override
  String get fieldCapital => 'রাজধানী';

  @override
  String get fieldCallingCode => 'কলিং কোড';

  @override
  String get fieldCurrency => 'মুদ্রা';

  @override
  String get fieldLanguages => 'সরকারি ভাষা';

  @override
  String get fieldTimeZones => 'সময় অঞ্চল';

  @override
  String get emergencyTitle => 'জরুরি নম্বর';

  @override
  String get emergencyAllServices => 'সব জরুরি সেবা';

  @override
  String get emergencyPolice => 'পুলিশ';

  @override
  String get emergencyAmbulance => 'অ্যাম্বুলেন্স';

  @override
  String get emergencyFire => 'দমকল';

  @override
  String get emergencyNotes => 'টীকা';

  @override
  String get emergencyUnknown =>
      'এই অঞ্চলের জন্য জানা নেই। প্রয়োজন হওয়ার আগেই স্থানীয়ভাবে জিজ্ঞাসা করুন বা অপারেটরের কাছে জেনে নিন।';

  @override
  String get emergencyReviewed => 'সরকারি উৎসের সঙ্গে মিলিয়ে দেখা হয়েছে।';

  @override
  String emergencyUnreviewed(String date) {
    return '$date তারিখে একটি সর্বজনীন উৎস থেকে নেওয়া; এখনো কোনো স্থানীয় ভাষাভাষী যাচাই করেননি।';
  }

  @override
  String emergencyCall(String number) {
    return '$number নম্বরে কল করুন';
  }

  @override
  String get availabilityTitle => 'প্রাপ্যতা';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'গণপরিবহনের রুট';

  @override
  String get valueUnknown => 'অজানা';

  @override
  String get valueYes => 'হ্যাঁ';

  @override
  String get valueNo => 'না';

  @override
  String get valueNone => 'নেই';

  @override
  String get valuePartial => 'আংশিক';

  @override
  String get valueLimited => 'সীমিত';

  @override
  String get settingsLanguage => 'অ্যাপের ভাষা';

  @override
  String get settingsLanguageSystem => 'ফোনের মতোই';

  @override
  String get settingsTheme => 'চেহারা';

  @override
  String get themeSystem => 'ফোনের মতোই';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get settingsTextSize => 'লেখার আকার';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'অ্যানিমেশন কমান';

  @override
  String get settingsReduceMotionHint =>
      'কম অ্যানিমেশন। গাইডের মুখ স্থির থাকবে।';

  @override
  String get settingsAbout => 'অ্যাপ সম্পর্কে ও তথ্যের উৎস';

  @override
  String aboutVersion(String version) {
    return 'সংস্করণ $version';
  }

  @override
  String get aboutData =>
      'দেশের তথ্য mledoze/countries (Open Database License) থেকে নেওয়া ও পরিবর্তিত। জরুরি নম্বর Wikipedia (CC BY-SA 4.0) থেকে নেওয়া ও পরিবর্তিত। সময় অঞ্চলের তথ্য IANA Time Zone Database থেকে।';

  @override
  String get aboutLicences => 'ওপেন-সোর্স লাইসেন্স';

  @override
  String get welcomeHeadline => 'যেখানেই ভ্রমণ করুন, আপনার স্থানীয় বন্ধু';

  @override
  String get welcomeStart => 'ভ্রমণ শুরু করুন';

  @override
  String get welcomeLater => 'আগে একটু ঘুরে দেখি';

  @override
  String get tripEmptyTitle => 'এখনো কোনো ভ্রমণ নেই';

  @override
  String get tripEmptyBody =>
      'কোথায় যাচ্ছেন TravelBuddy-কে বলুন। আপনার অবস্থান লাগবে না।';

  @override
  String get tripNew => 'নতুন ভ্রমণ';

  @override
  String get tripEdit => 'ভ্রমণ সম্পাদনা';

  @override
  String get tripDestination => 'গন্তব্য';

  @override
  String get tripDestinationPick => 'দেশ বা অঞ্চল বেছে নিন';

  @override
  String get tripPlace => 'প্রথম যেখানে থাকবেন';

  @override
  String get tripPlaceHint => 'শহর, এলাকা বা ঠিকানা, যেমন Asakusa';

  @override
  String get tripDates => 'ভ্রমণের তারিখ';

  @override
  String get tripDatesNotSet => 'তারিখ এখনো ঠিক হয়নি';

  @override
  String tripDatesRange(String start, String end) {
    return '$start থেকে $end';
  }

  @override
  String get tripChooseDates => 'তারিখ বেছে নিন';

  @override
  String get tripClearDates => 'তারিখ মুছুন';

  @override
  String get tripTravelers => 'কে কে যাচ্ছেন';

  @override
  String get tripReplyLanguage => 'গাইড আপনার সঙ্গে কথা বলবে';

  @override
  String get tripLocalLanguage => 'স্থানীয়দের সঙ্গে দোভাষীর ভাষা';

  @override
  String get languageSameAsApp => 'অ্যাপের মতোই';

  @override
  String get tripSave => 'ভ্রমণ সংরক্ষণ করুন';

  @override
  String get tripDelete => 'ভ্রমণ মুছুন';

  @override
  String tripDeleteConfirm(String title) {
    return '$title মুছবেন? ভ্রমণকারীরা সংরক্ষিত থাকবেন।';
  }

  @override
  String get actionCancel => 'বাতিল';

  @override
  String get actionDelete => 'মুছুন';

  @override
  String get actionSave => 'সংরক্ষণ';

  @override
  String get tripActive => 'চলতি ভ্রমণ';

  @override
  String get tripMakeActive => 'এটিকে চলতি ভ্রমণ করুন';

  @override
  String get tripOtherTrips => 'অন্যান্য ভ্রমণ';

  @override
  String get tripNeedsDestination => 'আগে একটি গন্তব্য বেছে নিন।';

  @override
  String tripOverlapWarning(String title) {
    return 'এই তারিখগুলো $title-এর সঙ্গে মিলে যাচ্ছে। সঠিক ভ্রমণটি খুলেছেন কি না দেখে নিন।';
  }

  @override
  String get tripDataRecovered =>
      'কিছু সংরক্ষিত ট্রিপ পড়া যায়নি এবং এই ফোনে আলাদা করে রাখা হয়েছে। আপনার ট্রিপগুলো দেখুন এবং যেগুলো নেই সেগুলো আবার যোগ করুন।';

  @override
  String get travelerAdd => 'ভ্রমণকারী যোগ করুন';

  @override
  String get travelerName => 'নাম';

  @override
  String get travelerLabel => 'লেবেল (ঐচ্ছিক)';

  @override
  String get travelerLabelHint => 'যেমন মা, বা পদবি';

  @override
  String travelerDuplicate(String name) {
    return '$name নামে একজন আগে থেকেই আছেন। একটি লেবেল দিন যাতে তাঁদের টিকিট কখনো গুলিয়ে না যায়।';
  }

  @override
  String get travelerStepFree => 'সিঁড়িবিহীন পথ দরকার';

  @override
  String get travelerYou => 'আপনি';

  @override
  String companionActiveTrip(String title) {
    return 'চলতি ভ্রমণ: $title';
  }

  @override
  String get companionNoTrip =>
      'কোনো চলতি ভ্রমণ নেই। ভ্রমণ ট্যাবে বেছে নিন বা শুরু করুন।';

  @override
  String get factLive => 'সরাসরি';

  @override
  String get factScheduled => 'সময়সূচি অনুযায়ী';

  @override
  String get factCached => 'সর্বশেষ জানা';

  @override
  String get factEstimated => 'আনুমানিক';

  @override
  String get factUnknown => 'অজানা';

  @override
  String factCheckedAt(String time) {
    return '$time-এ দেখা';
  }

  @override
  String factSource(String name) {
    return 'উৎস: $name';
  }

  @override
  String get factLiveUnavailable => 'সরাসরি তথ্য পাওয়া যাচ্ছে না';

  @override
  String get medTitle => 'ওষুধের রিমাইন্ডার';

  @override
  String get medSubtitle =>
      'আপনার নিজের সময়সূচি, ঠিক সময়ে মনে করানো, অফলাইনেও';

  @override
  String get medNotAdvice =>
      'আপনি যে সময়সূচি দেবেন রিমাইন্ডার সেটাই মেনে চলে। TravelBuddy কোনো চিকিৎসা পরামর্শ দেয় না। সময়সূচি বদলানোর আগে ডাক্তার বা ফার্মাসিস্টের সঙ্গে কথা বলুন।';

  @override
  String get medAdd => 'ওষুধের রিমাইন্ডার যোগ করুন';

  @override
  String get medEmpty => 'এখনো কোনো ওষুধের রিমাইন্ডার নেই।';

  @override
  String get medLabel => 'ওষুধের নাম, প্যাকেটে যেমন লেখা';

  @override
  String get medInstructions => 'ডাক্তার বা ফার্মাসিস্টের নির্দেশনা';

  @override
  String get medInstructionsHint =>
      'আপনি যেভাবে লিখবেন হুবহু সেভাবেই রাখা হবে; অ্যাপ কখনো বদলায় না';

  @override
  String get medTimes => 'সময়';

  @override
  String get medAddTime => 'সময় যোগ করুন';

  @override
  String get medZone => 'এই সময়গুলোর সময় অঞ্চল';

  @override
  String get medZoneInvalid => 'তালিকা থেকে একটি সময় অঞ্চল বেছে নিন।';

  @override
  String get medUsePhoneZone => 'এই ফোনের সময় অঞ্চল ব্যবহার করুন';

  @override
  String get medNeedTime => 'অন্তত একটি সময় যোগ করুন।';

  @override
  String get medNeedLabel => 'ওষুধের নাম লিখুন।';

  @override
  String medSimilar(String label) {
    return 'এটি আগে সংরক্ষিত $label-এর মতো দেখাচ্ছে। নিশ্চিত করার আগে দুটোই মিলিয়ে দেখুন।';
  }

  @override
  String get medReplacement => 'ভ্রমণের সময় আলাদা সময়সূচি ব্যবহার করুন';

  @override
  String get medReplacementHint =>
      'শুধু তখনই, যদি আপনার ডাক্তার বা ফার্মাসিস্ট এই ভ্রমণের জন্য একটি দিয়ে থাকেন।';

  @override
  String get medReview => 'দেখে নিশ্চিত করুন';

  @override
  String get medReviewIntro =>
      'মন দিয়ে আবার পড়ুন। আপনি নিশ্চিত করার পরেই রিমাইন্ডার শুরু হবে।';

  @override
  String get medConfirm => 'নিশ্চিত করে রিমাইন্ডার চালু করুন';

  @override
  String get medChange => 'বদলান';

  @override
  String get medDraft => 'নিশ্চিত নয়: কোনো রিমাইন্ডার নেই';

  @override
  String get medOn => 'রিমাইন্ডার চালু';

  @override
  String get medTripScheduleActive => 'ভ্রমণের সময়সূচি চলছে';

  @override
  String get medToday => 'আগের ও পরের ২৪ ঘণ্টা';

  @override
  String medPreview(String time, String place) {
    return '$place-এ তখন $time';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return '$place-এ তখন পরের দিন $time';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return '$place-এ তখন আগের দিন $time';
  }

  @override
  String get medStatusUpcoming => 'আসন্ন';

  @override
  String get medStatusDue => 'এখন খাওয়ার সময়';

  @override
  String get medStatusSnoozed => 'স্নুজ করা';

  @override
  String get medStatusTaken => 'খাওয়া হয়েছে';

  @override
  String get medStatusDismissed => 'বন্ধ করা হয়েছে, খাওয়া হিসেবে চিহ্নিত নয়';

  @override
  String get medStatusMissed =>
      'বাদ পড়েছে। দেরিতে খাওয়ার আগে আপনার সময়সূচি দেখুন বা কোনো বিশেষজ্ঞকে জিজ্ঞাসা করুন।';

  @override
  String get medTaken => 'খেয়েছি';

  @override
  String get medSnooze => '১০ মিনিট পরে মনে করান';

  @override
  String get medDismiss => 'বন্ধ করুন';

  @override
  String get medShowNames => 'নোটিফিকেশনে ওষুধের নাম দেখান';

  @override
  String get medShowNamesHint =>
      'বন্ধ থাকলে লক স্ক্রিনে শুধু লেখা থাকবে যে আপনার রুটিনের সময় হয়েছে।';

  @override
  String get medClockChange => 'ঘড়ির সময় বদলের কারণে সরানো';

  @override
  String get medDelete => 'রিমাইন্ডার মুছুন';

  @override
  String medDeleteConfirm(String label) {
    return '$label এবং এর ইতিহাস মুছবেন?';
  }

  @override
  String get notifGenericTitle => 'রুটিনের রিমাইন্ডার';

  @override
  String get notifGenericBody => 'আপনার রুটিনের সময় হয়েছে।';

  @override
  String notifNamedTitle(String label) {
    return '$label-এর সময় হয়েছে';
  }

  @override
  String get medDeliveryOff =>
      'TravelBuddy-র নোটিফিকেশন বন্ধ, তাই রিমাইন্ডার শুধু এই অ্যাপের ভেতরেই দেখাবে। ফোনের সেটিংসে আপনি অনুমতি দিতে পারেন।';

  @override
  String get medDeliveryLate =>
      'এই ফোনে রিমাইন্ডার কয়েক মিনিট দেরিতে আসতে পারে। ঠিক সময়ে পেতে ফোনের সেটিংসে TravelBuddy-কে অ্যালার্ম ও রিমাইন্ডারের অনুমতি দিন।';

  @override
  String get medDeliveryNotAsked =>
      'সময়সূচি নিশ্চিত করলে রিমাইন্ডার নোটিফিকেশন পাঠানোর অনুমতি চাইবে।';

  @override
  String get medRecovered =>
      'কিছু সংরক্ষিত ওষুধের রিমাইন্ডার পড়া যায়নি, তাই এই ফোনেই আলাদা করে রাখা হয়েছে। আপনার তালিকা দেখে যা নেই তা যোগ করুন।';

  @override
  String get medNextDoses => 'নিশ্চিত করার পরের ডোজগুলো';

  @override
  String medLastTaken(String when) {
    return 'শেষবার খাওয়া হিসেবে চিহ্নিত: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'আপনি $when-এ একটি ডোজ খাওয়া হিসেবে চিহ্নিত করেছেন। এই সময়সূচির প্রথম ডোজ খাওয়ার আগে আপনার ডাক্তার বা ফার্মাসিস্টের পরিকল্পনা দেখে নিন।';
  }

  @override
  String medScheduledUntil(String date) {
    return 'ফোনের রিমাইন্ডার $date পর্যন্ত সেট করা আছে। তার আগে TravelBuddy খুললে পরেরগুলো সেট হয়ে যাবে।';
  }

  @override
  String get medConfirmedInAppOnly =>
      'নিশ্চিত: রিমাইন্ডার শুধু অ্যাপের ভেতরে দেখাবে';

  @override
  String get setAsideDelete => 'আলাদা করে রাখা কপি মুছুন';

  @override
  String get saveFailed => 'সংরক্ষণ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get childCardLost => 'আমি হারিয়ে গেছি। দয়া করে আমাকে সাহায্য করুন।';

  @override
  String childCardName(String name) {
    return 'আমার নাম $name।';
  }

  @override
  String childCardAge(String age) {
    return 'বয়স: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'অ্যালার্জি ও চিকিৎসা সংক্রান্ত তথ্য: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'দয়া করে আমার বাবা-মাকে ফোন করুন: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'আমরা এখানে আছি: $stay';
  }

  @override
  String get childCardsTitle => 'শিশু কার্ড';

  @override
  String get childCardsSubtitle =>
      'হারিয়ে যাওয়া শিশুর জন্য স্থানীয় ভাষায় একটি কার্ড। অফলাইনে কাজ করে।';

  @override
  String get childCardAdd => 'শিশু যোগ করুন';

  @override
  String get childCardEditTitle => 'শিশু কার্ড';

  @override
  String get childCardFieldName => 'শিশুর নাম';

  @override
  String get childCardFieldAge => 'বয়স (ঐচ্ছিক)';

  @override
  String get childCardFieldNotes =>
      'অ্যালার্জি ও চিকিৎসা সংক্রান্ত তথ্য (ঐচ্ছিক)';

  @override
  String get childCardFieldPhone => 'অভিভাবকের ফোন নম্বর';

  @override
  String get childCardFieldStay => 'আপনারা কোথায় থাকছেন (ঐচ্ছিক)';

  @override
  String get childCardPhotoTake => 'ছবি তুলুন';

  @override
  String get childCardPhotoChoose => 'ছবি বেছে নিন';

  @override
  String get childCardPhotoRemove => 'ছবি সরান';

  @override
  String get childCardShare => 'শেয়ার বা প্রিন্ট করুন';

  @override
  String get childCardNoTrip =>
      'এই কার্ডটি স্থানীয় ভাষাতেও দেখাতে একটি সক্রিয় ট্রিপ বেছে নিন।';

  @override
  String childCardNoLocal(String language) {
    return 'কার্ডটি এখনও $language ভাষায় নেই, তাই ইংরেজিতে দেখানো হচ্ছে।';
  }

  @override
  String get childCardNeedName => 'শিশুর নাম লিখুন।';

  @override
  String get childCardNeedPhone => 'কল করার জন্য একটি ফোন নম্বর লিখুন।';

  @override
  String get childCardAgeInvalid => '০ থেকে ১৭ এর মধ্যে বয়স লিখুন।';

  @override
  String childCardDeleteConfirm(String name) {
    return '$name-এর কার্ড মুছবেন? এর ছবিও মুছে যাবে।';
  }

  @override
  String get childCardPrivacy =>
      'এই ফোনে রাখা থাকে। আপনি শেয়ার না করলে TravelBuddy এটি কোথাও পাঠায় না, তবে আপনার ফোনের নিজস্ব ব্যাকআপে এটি থাকতে পারে।';

  @override
  String get childCardEmpty => 'এখনও কোনো শিশু কার্ড নেই।';

  @override
  String get childCardEdit => 'কার্ড সম্পাদনা';

  @override
  String get childCardRecovered =>
      'কিছু সংরক্ষিত শিশু কার্ড পড়া যায়নি এবং এই ফোনে আলাদা করে রাখা হয়েছে। তালিকা দেখুন এবং যেগুলো নেই সেগুলো আবার যোগ করুন।';

  @override
  String get childCardShareFailed =>
      'কার্ডটি শেয়ার করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get childCardNoLocalKnown =>
      'এই গন্তব্যের কোনো স্থানীয় ভাষা জানা নেই, তাই কার্ডটি ইংরেজিতে দেখানো হচ্ছে।';

  @override
  String get navToday => 'আজ';

  @override
  String get navTrips => 'ট্রিপ';

  @override
  String navTalk(String name) {
    return 'পরিচিত হোন: $name';
  }

  @override
  String get aiGuideLabel => 'এআই গাইড';

  @override
  String get todayNoTrip => 'আমরা কোথায় যাচ্ছি?';

  @override
  String get todayStartTrip => 'একটি ট্রিপ শুরু করুন';

  @override
  String get todaySeeTrip => 'আমার ট্রিপ দেখুন';

  @override
  String guideGreeting(String name) {
    return 'নমস্কার! আমি $name, আপনার এআই গাইড। পথ খুঁজে পেতে, মানুষের সাথে কথা বলতে আর ভ্রমণে নিরাপদ থাকতে আমি আপনাকে সাহায্য করব।';
  }

  @override
  String get guideHear => 'গাইডের কথা শুনুন';

  @override
  String get guideStop => 'থামুন';

  @override
  String get guidePreviewNote =>
      'প্রিভিউ: আপনার এআই গাইডের মুখ, আপনার ফোনের নিজের কণ্ঠে। কথোপকথন পরে আসবে।';

  @override
  String get guideVoiceFallback =>
      'আপনার ফোনে এখনও এই ভাষার কণ্ঠ নেই, তাই গাইড ইংরেজিতে বলছে।';

  @override
  String get todayPickTrip => 'আমরা কোন ট্রিপে আছি?';

  @override
  String get todayChooseTrip => 'একটি ট্রিপ বেছে নিন';

  @override
  String get guideNoVoice =>
      'এই ফোনে কথা বলার কোনো কণ্ঠ ইনস্টল করা নেই, তাই গাইড শুধু লেখায় তার কথা দেখায়।';

  @override
  String get childCardDeleteWaiting =>
      'ছবিটি এখনও সংরক্ষিত হচ্ছে, তাই কার্ডটি মোছা হয়নি। একটু পরে আবার মুছুন চাপুন।';

  @override
  String linaAndYou(String name) {
    return '$name আর আপনি';
  }

  @override
  String get linaAndYouHint =>
      'তার নাম, সে আপনাকে কী বলে ডাকে আর সে কী মনে রাখে';

  @override
  String get guideNotPerson => 'আপনার এআই গাইড, কোনো মানুষ নয়';

  @override
  String get guideNameLabel => 'তার নাম';

  @override
  String guideNameHint(String name) {
    return '$name রাখতে খালি রাখুন।';
  }

  @override
  String get callMeLabel => 'সে আপনাকে কী বলে ডাকে';

  @override
  String get callMeNotSet => 'ঠিক করা নেই';

  @override
  String get callMeHint =>
      'এই ফোনে রাখা হয়। আপনার ফোনের নিজস্ব ব্যাকআপে এটি থাকতে পারে।';

  @override
  String get toneLabel => 'সে কীভাবে কথা বলে';

  @override
  String get toneFriendly => 'বন্ধুসুলভ';

  @override
  String get toneProfessional => 'পেশাদার';

  @override
  String get tonePlayful => 'মজাদার';

  @override
  String toneNote(String name) {
    return '$name আপনার সাথে কথা বলতে পারলে এটি ব্যবহার করবে।';
  }

  @override
  String memoriesTitle(String name) {
    return '$name যা মনে রাখে';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'এই ফোনে সংরক্ষিত; ফোনের নিজস্ব ব্যাকআপে এগুলো থাকতে পারে। $name-এর সঙ্গে কথা বলার সময় কাজে লাগলে সে এগুলো পড়ে, আর এগুলো আপনার কথোপকথনের সঙ্গে Google-এর Gemini-তে যায়। যেকোনো সময় যা খুশি মুছুন।';
  }

  @override
  String get memoriesEmpty =>
      'এখনও কিছু নেই। মনে রাখার মতো কিছু যোগ করুন, যেমন কোনো অ্যালার্জি বা প্রিয় খাবার।';

  @override
  String get memoryAdd => 'কিছু যোগ করুন';

  @override
  String get memoryAddHint => 'যেমন: আমার বাদামে অ্যালার্জি আছে';

  @override
  String get memoryForget => 'এটা ভুলে যাও';

  @override
  String get memoriesForgetAll => 'সব ভুলে যাও';

  @override
  String memoriesForgetAllConfirm(String name) {
    return '$name যা মনে রাখে সব ভুলে যাবে? এটি ফেরানো যাবে না।';
  }

  @override
  String get memoryForgotten => 'ভুলে গেছে';

  @override
  String get actionUndo => 'আগের অবস্থায় ফেরান';

  @override
  String memoriesFull(String name) {
    return '$name সর্বোচ্চ ৫০টি জিনিস মনে রাখে। নতুন যোগ করতে একটি মুছুন।';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'নমস্কার, $you! আমি $name, আপনার এআই গাইড। পথ খুঁজে পেতে, মানুষের সাথে কথা বলতে আর ভ্রমণে নিরাপদ থাকতে আমি আপনাকে সাহায্য করব।';
  }

  @override
  String guideRecovered(String name) {
    return '$name যা মনে রেখেছিল তার কিছু পড়া যায়নি, তাই এই ফোনে আলাদা করে রাখা হয়েছে। তালিকাটি দেখে যা নেই তা যোগ করুন।';
  }

  @override
  String get undoChangedSince =>
      'এর মধ্যে বদলে গেছে, তাই আগের অবস্থায় ফেরানো যাবে না।';

  @override
  String helpEmergencyIn(String country) {
    return '$country-এ জরুরি অবস্থা';
  }

  @override
  String get helpNoTrip =>
      'গন্তব্যসহ একটি ভ্রমণ যোগ করুন, তাহলে সেই দেশের জরুরি নম্বর এখানে দেখা যাবে। যেকোনো দেশের নম্বর নিচে এক ট্যাপেই পাবেন।';

  @override
  String get helpAllCountries => 'যেকোনো দেশের জরুরি নম্বর';

  @override
  String get helpDialerNote =>
      'বোতামটি আপনার ফোনের ডায়ালার নম্বর বসিয়ে খোলে; কল আপনিই চাপবেন। ইন্টারনেট ছাড়াও কাজ করে।';

  @override
  String helpCannotCall(String number) {
    return 'এই ডিভাইস থেকে ফোন কল খোলা যায় না। একটি ফোন থেকে $number ডায়াল করুন।';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'এছাড়াও: $number';
  }

  @override
  String faceTestOpen(String name) {
    return '$name-এর ভিডিও মুখ চেষ্টা করুন (পরীক্ষা)';
  }

  @override
  String get faceTestTitle => 'ভিডিও মুখ (পরীক্ষা)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'একটি বাস্তবসম্মত মুখের পরীক্ষা, যা $name-এর লাইভ কণ্ঠে কথা বলে। এটি ইন্টারনেট ব্যবহার করে, আর একটি সেশন সর্বোচ্চ $minutes মিনিট চলে।';
  }

  @override
  String get faceTestStart => 'শুরু করুন';

  @override
  String faceTestSayHello(String name) {
    return '$name-কে শুভেচ্ছা জানাতে বলুন';
  }

  @override
  String get faceTestHelloPrompt =>
      'অনুগ্রহ করে এক বা দুটি ছোট বাক্যে আমাকে আন্তরিকভাবে স্বাগত জানাও এবং বলো আমার ভ্রমণে তুমি কীভাবে সাহায্য করতে পারো।';

  @override
  String get faceTestConnecting => 'সংযোগ হচ্ছে…';

  @override
  String get faceTestEnded => 'সেশন শেষ হয়েছে।';

  @override
  String get faceTestUnavailable =>
      'ভিডিও মুখ এখন পাওয়া যাচ্ছে না। পরে আবার চেষ্টা করুন।';

  @override
  String get faceTestLimit =>
      'আজকের ভিডিও মুখের সেশন শেষ। আগামীকাল আবার চেষ্টা করুন।';

  @override
  String get faceTestOffline => 'সংযোগ নেই। ইন্টারনেট দেখে আবার চেষ্টা করুন।';

  @override
  String guideVoiceNote(String name) {
    return 'অনলাইনে থাকলে $name স্বাভাবিক এআই কণ্ঠে কথা বলে, না থাকলে আপনার ফোনের কণ্ঠে।';
  }

  @override
  String convTalk(String name) {
    return '$name-এর সঙ্গে কথা বলুন';
  }

  @override
  String get convStart => 'কথা বলা শুরু করুন';

  @override
  String get convEnd => 'কথোপকথন শেষ করুন';

  @override
  String get convConnecting => 'সংযোগ হচ্ছে…';

  @override
  String get convListening => 'শুনছি… যখন খুশি বলুন।';

  @override
  String convSpeaking(String name) {
    return '$name কথা বলছে…';
  }

  @override
  String get convInterrupt => 'থামিয়ে দিন';

  @override
  String get convEnded => 'কথোপকথন শেষ হয়েছে।';

  @override
  String convUnavailable(String name) {
    return '$name-এর সঙ্গে কথা বলা এখন সম্ভব নয়। পরে আবার চেষ্টা করুন।';
  }

  @override
  String get convLimit => 'আজকের কথোপকথন শেষ। আগামীকাল আবার চেষ্টা করুন।';

  @override
  String convMicDenied(String name) {
    return 'TravelBuddy-র জন্য মাইক্রোফোন বন্ধ। এর বদলে $name-কে লিখতে পারেন, অথবা ফোনের সেটিংসে মাইক্রোফোন চালু করুন।';
  }

  @override
  String convTypeHint(String name) {
    return '$name-কে লিখুন';
  }

  @override
  String get convSend => 'পাঠান';

  @override
  String get convYou => 'আপনি';

  @override
  String convPrivacy(String name) {
    return '$name একটি এআই। আপনি যা বলেন তা উত্তর পেতে Google-এর Gemini-তে যায়; TravelBuddy-র সার্ভার তা পায় না।';
  }

  @override
  String get walletIntro =>
      'টিকিট, পাস ও বুকিং, এই ফোনে রাখা। ইন্টারনেট ছাড়াই খোলে।';

  @override
  String get walletAdd => 'টিকিট বা পাস যোগ করুন';

  @override
  String get walletEmpty =>
      'এখানে এখনও কিছু নেই। সঙ্গে রাখতে টিকিট, পাস বা বুকিংয়ের ছবি যোগ করুন।';

  @override
  String get walletSectionReady => 'ব্যবহারের জন্য প্রস্তুত';

  @override
  String get walletSectionUpcoming => 'আসছে';

  @override
  String get walletSectionPast => 'ব্যবহৃত বা মেয়াদোত্তীর্ণ';

  @override
  String get walletKindTicket => 'টিকিট';

  @override
  String get walletKindPass => 'পাস';

  @override
  String get walletKindBooking => 'বুকিং';

  @override
  String get walletKindDocument => 'নথি';

  @override
  String get walletStatusValid => 'বৈধ';

  @override
  String get walletStatusUpcoming => 'এখনও বৈধ নয়';

  @override
  String get walletStatusExpired => 'মেয়াদোত্তীর্ণ';

  @override
  String get walletStatusUsed => 'ব্যবহৃত';

  @override
  String walletExpiredBanner(String date) {
    return '$date তারিখে মেয়াদ শেষ। আর বৈধ নয়।';
  }

  @override
  String walletUpcomingBanner(String date) {
    return '$date থেকে বৈধ।';
  }

  @override
  String get walletUsedBanner => 'আপনি এটি ব্যবহৃত হিসেবে চিহ্নিত করেছেন।';

  @override
  String get walletMarkUsed => 'ব্যবহৃত হিসেবে চিহ্নিত করুন';

  @override
  String get walletMarkNotUsed => 'অব্যবহৃত হিসেবে চিহ্নিত করুন';

  @override
  String get walletEdit => 'সম্পাদনা';

  @override
  String get walletEditTitle => 'টিকিট বা পাস';

  @override
  String get walletFieldKind => 'এটি কী';

  @override
  String get walletFieldTitle => 'নাম';

  @override
  String get walletFieldTitleHint => 'যেমন: টোকিও থেকে কিয়োটো ট্রেন';

  @override
  String get walletFieldHolder => 'কার জন্য';

  @override
  String get walletFieldHolderHint => 'আপনার হলে খালি রাখুন';

  @override
  String get walletFieldNotes => 'বুকিং নম্বর, আসন, নোট';

  @override
  String get walletDates => 'ব্যবহারের তারিখ';

  @override
  String get walletDatesNone => 'কোনো তারিখ নেই';

  @override
  String get walletDatesChoose => 'তারিখ বেছে নিন';

  @override
  String get walletDatesClear => 'তারিখ মুছুন';

  @override
  String get walletNeedTitle => 'একটি নাম দিন।';

  @override
  String get walletPrivacy =>
      'শুধু এই ফোনেই থাকে। ছবিটি ঠিক যেমন তোলা হয়েছে তেমনই রাখা হয়।';

  @override
  String walletDeleteConfirm(String title) {
    return '$title ও তার ছবি মুছবেন?';
  }

  @override
  String get walletRecovered =>
      'সংরক্ষিত কিছু ওয়ালেট আইটেম পড়া যায়নি এবং এই ফোনে আলাদা রাখা হয়েছে। তালিকা দেখে যা নেই তা যোগ করুন।';

  @override
  String get walletNoPhoto => 'কোনো ছবি নেই';

  @override
  String get walletPhotoHint =>
      'জুম করতে দুই আঙুলে টানুন। স্ক্যানার পড়তে না পারলে স্ক্রিনের উজ্জ্বলতা বাড়ান।';

  @override
  String get walletDeleteWaiting =>
      'ছবিটি এখনও সংরক্ষিত হচ্ছে, তাই আইটেমটি মোছা হয়নি। একটু পরে আবার মুছুন।';

  @override
  String walletForHolder(String name) {
    return '$name-এর জন্য';
  }

  @override
  String walletDatesFrom(String date) {
    return '$date থেকে';
  }

  @override
  String walletDatesUntil(String date) {
    return '$date পর্যন্ত';
  }

  @override
  String interpIntro(String name) {
    return 'পালা করে, একবারে একটি বাক্য বলুন। $name প্রতিটি বাক্য অন্য ভাষায় জোরে এবং স্ক্রিনে বলেন।';
  }

  @override
  String get interpYouSpeak => 'আপনি বলেন';

  @override
  String get interpTheySpeak => 'তাঁরা বলেন';

  @override
  String get interpChoose => 'একটি ভাষা বেছে নিন';

  @override
  String get interpSwap => 'ভাষা অদলবদল করুন';

  @override
  String get interpSame => 'দুটি আলাদা ভাষা বেছে নিন।';

  @override
  String get interpStart => 'অনুবাদ শুরু করুন';

  @override
  String get interpHeard => 'শোনা হয়েছে';

  @override
  String get interpTranslation => 'অনুবাদ';

  @override
  String get interpTypeHint => 'অনুবাদের জন্য লিখুন';

  @override
  String interpPrivacy(String name) {
    return '$name একটি এআই এবং ভুল করতে পারেন: চিকিৎসা, আইনি বা নিরাপত্তার বিষয়ে একজন পেশাদারের সঙ্গে নিশ্চিত হোন। যা বলা হয় তা অনুবাদের জন্য Google-এর Gemini-তে যায়; TravelBuddy-র সার্ভার তা পায় না।';
  }

  @override
  String get tripFindFlights => 'ফ্লাইট খুঁজুন';

  @override
  String get tripFindStays => 'থাকার জায়গা খুঁজুন';

  @override
  String get tripHandoffNote =>
      'প্রদানকারীর নিজের সাইট খোলে। দাম, বুকিং ও পেমেন্ট তাঁদের; TravelBuddy বুকিংয়ের অংশ নয়।';

  @override
  String get tripHandoffFailed => 'সাইটটি খোলা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get budgetTitle => 'ভ্রমণের বাজেট';

  @override
  String get budgetOpen => 'বাজেট';

  @override
  String budgetCardTotal(String amount) {
    return 'বাজেট: $amount';
  }

  @override
  String get budgetCardNoDates => 'বাজেট ঠিক করা: মোট দেখতে তারিখ যোগ করুন';

  @override
  String get budgetIntro =>
      'আপনার নিজের আনুমানিক হিসাব, একটি মুদ্রায়। TravelBuddy সেগুলো ঠিকঠাক যোগ করে; বুকিং সাইটে দাম আলাদা হতে পারে।';

  @override
  String get budgetCurrency => 'মুদ্রা';

  @override
  String get budgetFlights => 'ফ্লাইট, জনপ্রতি';

  @override
  String get budgetStay => 'থাকা, প্রতি রাত';

  @override
  String get budgetTransport => 'স্থানীয় যাতায়াত, জনপ্রতি প্রতিদিন';

  @override
  String get budgetFood => 'খাবার, জনপ্রতি প্রতিদিন';

  @override
  String get budgetActivities => 'কার্যকলাপ ও টিকিট, মোট';

  @override
  String budgetMargin(int percent) {
    return 'অপ্রত্যাশিত খরচের জন্য বাড়তি: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count রাত',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'উপমোট';

  @override
  String budgetMarginLine(int percent) {
    return 'বাড়তি $percent%';
  }

  @override
  String get budgetTotal => 'মোট';

  @override
  String get budgetNeedDates => 'রাত ও দিন গুনতে ভ্রমণের তারিখ যোগ করুন।';

  @override
  String get budgetRemove => 'বাজেট সরান';

  @override
  String get budgetBadAmount =>
      '১০,০০,০০,০০০ পর্যন্ত পূর্ণসংখ্যা ব্যবহার করুন।';

  @override
  String get convTapToTalk => 'কথা বলতে ট্যাপ করুন';

  @override
  String get convTapToTalkHint =>
      'কোলাহলপূর্ণ জায়গার জন্য: মাইক্রোফোন শুধু «বলুন» ও «শেষ»-এর মাঝে রেকর্ড করে।';

  @override
  String get convSpeak => 'বলুন';

  @override
  String get convDone => 'শেষ';

  @override
  String get convTapToSpeakStatus => 'প্রস্তুত হলে «বলুন» ট্যাপ করুন।';

  @override
  String get interpShowCard => 'পুরো স্ক্রিনে দেখান';

  @override
  String get privacyTitle => 'আপনার ডেটা ও গোপনীয়তা';

  @override
  String get privacySubtitle =>
      'এই ফোনে কী থাকে, কী বাইরে যায়, এবং তা মুছে ফেলা';

  @override
  String get privacyOnPhone => 'শুধু এই ফোনে রাখা';

  @override
  String privacyMemories(String name) {
    return '$name যা মনে রাখেন';
  }

  @override
  String get privacyLeaves => 'ব্যবহার করলে তবেই যা আপনার ফোন থেকে বাইরে যায়';

  @override
  String privacyLina(String name) {
    return '$name-এর সঙ্গে কথা ও দোভাষী: আপনি যা বলেন তা উত্তর বা অনুবাদের জন্য Google-এর Gemini-তে যায়, সঙ্গে যায় উত্তর দিতে $name অ্যাপ থেকে যা পড়ে, যেমন কোনো ভ্রমণ, টিকিট, ওষুধ বা সে যা মনে রেখেছে। TravelBuddy-র সার্ভার তা পায় না।';
  }

  @override
  String privacyFace(String name) {
    return '$name-এর ভিডিও মুখ: শুধু $name-এর নিজের কণ্ঠ Simli-তে যায়, যা তাঁর মুখ নাড়ায়। আপনার কণ্ঠ যায় না।';
  }

  @override
  String get privacyServer =>
      'TravelBuddy-র সার্ভার: দৈনিক ব্যবহার গোনার জন্য একটি এলোমেলো ইনস্টল কোড। কোনো নাম, ভ্রমণ বা কথা নয়।';

  @override
  String get privacyBooking =>
      'ফ্লাইট ও থাকার জায়গা খুঁজুন: আপনি যা খোঁজেন (জায়গা, তারিখ, যাত্রীর সংখ্যা) তা TravelBuddy-র সার্ভার হয়ে ভ্রমণ প্রদানকারী Duffel-এ যায়; বুকিং লিঙ্কে ট্যাপ করলে তা সরাসরি সেই সাইটে যায়। অ্যাপে বুক করলে যাত্রীদের নাম, জন্মতারিখ, ইমেল ও ফোন একই পথে Duffel এবং এয়ারলাইন বা হোটেলে যায়। আমাদের সার্ভার এর কিছুই রাখে না।';

  @override
  String get privacyNoTracking =>
      'কোনো বিজ্ঞাপন নয়, ট্র্যাকিং নয়, বিশ্লেষণ নয়।';

  @override
  String get privacyPermissions => 'অনুমতি';

  @override
  String get privacyPermissionsText =>
      'মাইক্রোফোন, ক্যামেরা, ছবি ও বিজ্ঞপ্তির অনুমতি প্রথম প্রয়োজনের সময় চাওয়া হয়। আপনি যেকোনো সময় এগুলো বদলাতে পারেন।';

  @override
  String get privacyOpenSettings => 'ফোনের সেটিংস খুলুন';

  @override
  String get privacyDelete => 'সব মুছে ফেলুন';

  @override
  String get privacyDeleteText =>
      '«শুধু এই ফোনে রাখা»-র অধীনে তালিকাভুক্ত সব কিছু, তার ছবি, রিমাইন্ডার ও ব্যাকআপ কপি সহ মুছে ফেলে। সেটিংস থেকে যায়।';

  @override
  String get privacyDeleteConfirm =>
      'এই ফোনের সব মুছে ফেলবেন? এটি ফেরানো যাবে না।';

  @override
  String get privacyDeleted => 'সব মুছে ফেলা হয়েছে।';

  @override
  String get rideTitle => 'যাত্রার রেকর্ড';

  @override
  String get rideSubtitle =>
      'ট্যাক্সি বা রাইড-হেলিং গাড়িতে ওঠার আগে: তার ছবি ও নম্বর প্লেট, শেয়ারের জন্য তৈরি।';

  @override
  String get rideAdd => 'একটি যাত্রা রেকর্ড করুন';

  @override
  String get rideEmpty =>
      'কোনো যাত্রা রেকর্ড নেই। ওঠার আগে গাড়ির ছবি তুলুন এবং নম্বর প্লেট লিখে রাখুন।';

  @override
  String get ridePlate => 'নম্বর প্লেট';

  @override
  String get rideCar => 'গাড়ি: রং, মডেল, কোম্পানি';

  @override
  String get rideDriver => 'চালকের নাম, দেখানো থাকলে';

  @override
  String get rideNeedPlate => 'নম্বর প্লেট লিখুন।';

  @override
  String get rideShare => 'কারও সঙ্গে শেয়ার করুন';

  @override
  String rideShareText(String time, String plate) {
    return '$time-এ যাত্রা: নম্বর প্লেট $plate।';
  }

  @override
  String rideShareCar(String car) {
    return 'গাড়ি: $car।';
  }

  @override
  String rideShareDriver(String driver) {
    return 'চালক: $driver।';
  }

  @override
  String rideKept(int days) {
    return 'এই ফোনে $days দিন রাখা হয়, তারপর মুছে যায়। শুধু শেয়ার ট্যাপ করলে শেয়ার হয়।';
  }

  @override
  String get rideDeleteConfirm => 'এই যাত্রার রেকর্ড ও তার ছবি মুছবেন?';

  @override
  String get meetTitle => 'মিলনস্থল';

  @override
  String get meetHint =>
      'ভিড়ের জায়গায় আলাদা হয়ে গেলে কোথায় দেখা হবে তা ঠিক করুন। শেষ না হওয়া পর্যন্ত প্রতিটি শিশু কার্ডে তা দেখায়।';

  @override
  String get meetSet => 'মিলনস্থল ঠিক করুন';

  @override
  String get meetChange => 'বদলান';

  @override
  String get meetRemove => 'সরান';

  @override
  String get meetPlace => 'কোথায় দেখা হবে';

  @override
  String get meetPlaceHint => 'যেমন: মূল হলের বড় ঘড়ির নিচে';

  @override
  String get meetNote => 'কীভাবে খুঁজে পাবেন (ঐচ্ছিক)';

  @override
  String get meetUntil => 'দেখানো হবে যতক্ষণ';

  @override
  String get meetUntil2h => 'এখন থেকে ২ ঘণ্টা';

  @override
  String get meetUntil4h => 'এখন থেকে ৪ ঘণ্টা';

  @override
  String get meetUntilToday => 'আজকের শেষ পর্যন্ত';

  @override
  String get meetUntilTomorrow => 'আগামীকালের শেষ পর্যন্ত';

  @override
  String get meetNeedPlace => 'কোথায় দেখা হবে লিখুন।';

  @override
  String meetActive(String time) {
    return '$time পর্যন্ত';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'মিলনস্থল: $place';
  }

  @override
  String get costTitle => 'ভাগের খরচ';

  @override
  String get costOpen => 'খরচ';

  @override
  String costCardTotal(String amount) {
    return 'খরচ হয়েছে: $amount';
  }

  @override
  String get costIntro =>
      'দলের খরচ, আপনার বেছে নেওয়া লোকদের মধ্যে সমানভাগে। TravelBuddy ঠিকঠাক যোগ করে এবং কে কাকে কত দেবেন দেখায়।';

  @override
  String get costAdd => 'খরচ যোগ করুন';

  @override
  String get costEmpty => 'এখনও কোনো খরচ নেই।';

  @override
  String get costTotal => 'মোট খরচ';

  @override
  String costOfBudget(String amount) {
    return '$amount বাজেটের মধ্যে';
  }

  @override
  String costSettleIn(String currency) {
    return '$currency-এ মেটানো হবে';
  }

  @override
  String get costPeople => 'কে দিয়েছেন, কে দেবেন';

  @override
  String costGetsBack(String amount) {
    return 'ফেরত পাবেন $amount';
  }

  @override
  String costOwes(String amount) {
    return 'দেবেন $amount';
  }

  @override
  String get costEven => 'সমান';

  @override
  String get costSettle => 'মেটাতে';

  @override
  String costPays(String from, String to, String amount) {
    return '$from $to-কে $amount দেবেন';
  }

  @override
  String get costAllSettled => 'সবাই সমান।';

  @override
  String get costEditTitle => 'খরচ';

  @override
  String get costWhat => 'কী ছিল';

  @override
  String get costAmount => 'পরিমাণ';

  @override
  String costRate(String from, String to) {
    return '$to-এ 1 $from';
  }

  @override
  String costRateNote(String date) {
    return 'আপনার দেওয়া হার, $date।';
  }

  @override
  String costRateNeeded(String currency) {
    return '$currency-এর হার লিখুন।';
  }

  @override
  String get costPaidBy => 'কে দিয়েছেন';

  @override
  String get costSplit => 'কারা ভাগ করবেন';

  @override
  String get costKind => 'ধরন';

  @override
  String get costKindFlights => 'ফ্লাইট';

  @override
  String get costKindStay => 'থাকা';

  @override
  String get costKindTransport => 'যাতায়াত';

  @override
  String get costKindFood => 'খাবার';

  @override
  String get costKindActivities => 'কার্যকলাপ';

  @override
  String get costKindOther => 'অন্যান্য';

  @override
  String get costNeedTitle => 'কী ছিল লিখুন।';

  @override
  String get costBadAmount => 'যেমন 12.50 এর মতো পরিমাণ লিখুন।';

  @override
  String get costNeedSplit => 'কারা ভাগ করবেন বেছে নিন।';

  @override
  String get costDeleteConfirm => 'এই খরচ সরাবেন?';

  @override
  String get costGetsBackShort => 'ফেরত পাবেন';

  @override
  String get costOwesShort => 'দেবেন';

  @override
  String get helpMoreDetails => 'আরও নম্বর';

  @override
  String linaDidChange(String name) {
    return '$name এই পরিবর্তনটি করেছে।';
  }

  @override
  String get tripPlan => 'পরিকল্পনা';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন',
      one: '১ দিন',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'কীভাবে যাবেন';

  @override
  String planDay(int n) {
    return 'দিন $n';
  }

  @override
  String planNote(String name, String date) {
    return '$date তারিখে $name খুঁজে দেখেছে। জায়গা, সময় ও দাম বদলাতে পারে: বুকিং বা যাওয়ার আগে যাচাই করুন।';
  }

  @override
  String get planSources => 'সূত্র';

  @override
  String get convSearchSuggestions => 'Google-এর সার্চ পরামর্শ';

  @override
  String get planRemove => 'পরিকল্পনা সরান';

  @override
  String get hereTitle => 'আপনি কোথায়';

  @override
  String get hereSubtitle =>
      'আপনার জায়গা ও মানচিত্রের লিংক, চালককে দেখাতে বা শেয়ার করতে';

  @override
  String hereWithin(int meters) {
    return 'প্রায় $meters মি.-এর মধ্যে';
  }

  @override
  String hereAt(String time) {
    return '$time-এ পাওয়া গেছে';
  }

  @override
  String get hereOpenMaps => 'মানচিত্রে খুলুন';

  @override
  String get hereShare => 'শেয়ার';

  @override
  String get hereUpdate => 'আবার খুঁজুন';

  @override
  String get hereOff => 'এই ফোনে লোকেশন বন্ধ। আপনি কোথায় দেখতে চালু করুন।';

  @override
  String get hereDenied =>
      'TravelBuddy আপনার লোকেশন ব্যবহার করতে পারে না। ফোনের সেটিংসে অনুমতি দিতে পারেন।';

  @override
  String get hereFailed =>
      'আপনার লোকেশন পাওয়া যায়নি। আবার চেষ্টা করুন, সম্ভব হলে খোলা জায়গায়।';

  @override
  String get hereOpenSettings => 'সেটিংস খুলুন';

  @override
  String get hereFinding => 'আপনি কোথায় খুঁজছি…';

  @override
  String privacyLocation(String name) {
    return 'আপনি কোথায়: শুধু আপনি বা $name জিজ্ঞেস করলে, প্রশ্নের সঙ্গে Google-এর Gemini-তে পাঠানো হয়; কোনো সার্ভারে রাখা হয় না।';
  }

  @override
  String convShowLina(String name) {
    return '$name-কে দেখান';
  }

  @override
  String get convPhotoTake => 'ছবি তুলুন';

  @override
  String get convPhotoChoose => 'ছবি বেছে নিন';

  @override
  String get convPhotoPrompt =>
      'এই ছবিটা দেখে বলো এর মানে কী আর আমার কী করা উচিত।';

  @override
  String convPhotoShown(String name) {
    return '$name এটা দেখছে';
  }

  @override
  String privacyCamera(String name) {
    return '$name-কে দেখানো ছবি: শুধু \'দেখান\' চাপলে Google-এর Gemini-তে যায়, কখনো রাখা হয় না।';
  }

  @override
  String guideVideoFace(String name) {
    return '$name-এর ভিডিও মুখ';
  }

  @override
  String get guideVideoFaceHint =>
      'বন্ধ থাকলে: কণ্ঠ তাড়াতাড়ি শুরু হয় আর দুর্বল সংযোগেও মসৃণ থাকে।';

  @override
  String get dirTitle => 'পথনির্দেশ';

  @override
  String get dirFrom => 'কোথা থেকে';

  @override
  String get dirTo => 'কোথায়';

  @override
  String get dirFromHere => 'আপনি এখন যেখানে';

  @override
  String get dirModeDriving => 'গাড়ি বা ট্যাক্সি';

  @override
  String get dirModeWalking => 'হেঁটে';

  @override
  String get dirModeTransit => 'গণপরিবহন';

  @override
  String get dirModeBicycling => 'সাইকেল';

  @override
  String get dirShare => 'পথ শেয়ার করুন';

  @override
  String dirNote(String name) {
    return '$name-এর পরামর্শ';
  }

  @override
  String get dirMapsNote =>
      'মানচিত্র, লাইভ ট্রাফিক আর সময় আপনার ম্যাপ অ্যাপে খোলে।';

  @override
  String walletShareTip(String name) {
    return 'মেইল বা ফাইলে থাকা টিকিট TravelBuddy-তে শেয়ার করুন, অথবা ক্যামেরায় $name-কে দেখান।';
  }

  @override
  String get dirMapByGoogle => 'পথ: Google';

  @override
  String dirMinutes(int n) {
    return '$n মিনিট';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h ঘণ্টা $m মিনিট';
  }

  @override
  String get placeDirections => 'পথনির্দেশ';

  @override
  String placePhotoBy(String author) {
    return 'ছবি: $author';
  }

  @override
  String get placePhotosGoogle => 'ছবি ও তথ্য: Google Maps';

  @override
  String privacyMaps(String name) {
    return '$name যে জায়গা ও পথ দেখায়: জায়গার নাম বা পথের দুই প্রান্ত আমাদের সার্ভারের মাধ্যমে Google Maps-এ যায়, আর Google-এর ছবি ও মানচিত্র Google থেকে আসে; কিছুই রাখা হয় না।';
  }

  @override
  String get extraTraffic => 'ট্রাফিক পুলিশ';

  @override
  String get extraTourist => 'পর্যটক সহায়তা';

  @override
  String get extraNonEmergency => 'পুলিশ, জরুরি নয়';

  @override
  String get extraMunicipal => 'স্থানীয় পুলিশ';

  @override
  String get extraCoastGuard => 'উপকূলরক্ষী';

  @override
  String get extraSea => 'সমুদ্রে উদ্ধার';

  @override
  String get extraMountain => 'পাহাড়ে উদ্ধার';

  @override
  String get extraSearchRescue => 'অনুসন্ধান ও উদ্ধার';

  @override
  String get extraCivil => 'বেসামরিক প্রতিরক্ষা';

  @override
  String get extraGas => 'গ্যাস লিক';

  @override
  String get extraElectricity => 'বিদ্যুৎ বিভ্রাট';

  @override
  String get extraWater => 'জলের জরুরি অবস্থা';

  @override
  String get extraPoison => 'বিষ নিয়ন্ত্রণ';

  @override
  String get extraRoad => 'রাস্তায় সহায়তা';

  @override
  String get extraChildren => 'শিশু সহায়তা লাইন';

  @override
  String get extraCrisis => 'সংকট সহায়তা লাইন';

  @override
  String get extraViolence => 'পারিবারিক সহিংসতা';

  @override
  String get extraDoctor => 'ডাক্তার, জরুরি নয়';

  @override
  String get extraForest => 'বনের আগুন';

  @override
  String get extraDeaf => 'বধির কলারদের জন্য টেক্সট বা এসএমএস';

  @override
  String get extraMobile => 'মোবাইল ফোন থেকে';

  @override
  String get extraSourceEnglish => 'উৎস থেকে আরও, ইংরেজিতে';

  @override
  String talkLimitNext(String time) {
    return 'আজকের কথোপকথন শেষ। নতুনগুলো শুরু হবে $time-এ।';
  }

  @override
  String get talkLimitStill => 'এগুলো কথোপকথন ছাড়াই, অফলাইনেও কাজ করে:';

  @override
  String get talkLimitHelp => 'জরুরি নম্বর';

  @override
  String get talkLimitWallet => 'আপনার টিকিট ও কাগজপত্র';

  @override
  String get talkLimitToday => 'আজকের পরিকল্পনা';

  @override
  String convLeft(int count) {
    return 'আজ বাকি কথোপকথন: $count';
  }

  @override
  String get extraAdvice => 'জরুরি পরামর্শ লাইন';

  @override
  String helpDialKeypad(String number) {
    return '$number কপি করা হয়েছে। iPhone-এ # বা * থাকা নম্বর শুধু কিপ্যাড থেকে ডায়াল করা যায়: ফোন অ্যাপ খুলুন, পেস্ট করুন এবং কল করুন।';
  }

  @override
  String get extraFreeCall => 'বিনামূল্যে কল';

  @override
  String get extraPaidCall => 'কলের খরচ লাগে';

  @override
  String get photoCameraOff =>
      'TravelBuddy-এর জন্য ক্যামেরা বন্ধ। এর বদলে একটি ছবি বেছে নিন, অথবা ফোনের সেটিংসে ক্যামেরার অনুমতি দিন।';

  @override
  String get photoLibraryOff =>
      'TravelBuddy আপনার ছবি দেখতে পারে না। এর বদলে একটি ছবি তুলুন, অথবা ফোনের সেটিংসে ছবির অনুমতি দিন।';

  @override
  String get walletPhotoAdd => 'এর একটি ছবি যোগ করুন';

  @override
  String get walletSectionDetails => 'বিস্তারিত';

  @override
  String get medYourPlans => 'আপনার ওষুধ';

  @override
  String get flightsTitle => 'ফ্লাইট';

  @override
  String get flightsFrom => 'কোথা থেকে';

  @override
  String get flightsTo => 'কোথায়';

  @override
  String get flightsChoosePlace => 'একটি বিমানবন্দর বা শহর বাছুন';

  @override
  String get flightsPlaceHint => 'শহর বা বিমানবন্দর';

  @override
  String get flightsPlaceNone => 'এই নামে কোনো বিমানবন্দর বা শহর নেই।';

  @override
  String get flightsSwap => 'কোথা থেকে ও কোথায় অদলবদল করুন';

  @override
  String get flightsDates => 'তারিখ';

  @override
  String get flightsDepart => 'যাত্রার তারিখ';

  @override
  String get flightsReturn => 'ফেরা';

  @override
  String get flightsOneWay => 'একমুখী করুন';

  @override
  String get flightsAddReturn => 'ফেরার ফ্লাইট যোগ করুন';

  @override
  String get flightsWho => 'যাত্রী';

  @override
  String get flightsAdults => 'প্রাপ্তবয়স্ক';

  @override
  String flightsChildAge(int number) {
    return 'শিশু $number-এর বয়স';
  }

  @override
  String get flightsAddChild => 'একটি শিশু যোগ করুন';

  @override
  String get flightsRemoveChild => 'এই শিশুকে সরান';

  @override
  String get flightsCabin => 'কেবিন';

  @override
  String get flightsCabinEconomy => 'ইকোনমি';

  @override
  String get flightsCabinPremium => 'প্রিমিয়াম ইকোনমি';

  @override
  String get flightsCabinBusiness => 'বিজনেস';

  @override
  String get flightsCabinFirst => 'ফার্স্ট';

  @override
  String get flightsNonstop => 'শুধু সরাসরি ফ্লাইট';

  @override
  String get flightsSearch => 'ফ্লাইট খুঁজুন';

  @override
  String get flightsNeedPlaces => 'কোথা থেকে ও কোথায় যাবেন বাছুন।';

  @override
  String get flightsPaidToProvider =>
      'ভাড়া সরাসরি এয়ারলাইন থেকে আসে, কর ও ফি সহ। অর্থ আমাদের বুকিং অংশীদারের মাধ্যমে এয়ারলাইনের কাছে যায়।';

  @override
  String get flightsSearching =>
      'এয়ারলাইনগুলোর কাছে ভাড়া জানতে চাওয়া হচ্ছে…';

  @override
  String get flightsNone => 'কোনো ফ্লাইট মেলেনি।';

  @override
  String get flightsNoneHint =>
      'অন্য তারিখ বা কাছের বিমানবন্দর চেষ্টা করুন, অথবা যাত্রাবিরতি রাখুন।';

  @override
  String get flightsSortCheapest => 'সবচেয়ে সস্তা';

  @override
  String get flightsSortFastest => 'সবচেয়ে দ্রুত';

  @override
  String get flightsSortEarliest => 'সবার আগে';

  @override
  String get flightsNonstopLabel => 'সরাসরি';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি যাত্রাবিরতি',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন যাত্রী',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি চেক-ইন ব্যাগ',
      zero: 'চেক-ইন ব্যাগ নেই',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি কেবিন ব্যাগ',
      zero: 'কেবিন ব্যাগ নেই',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'ফেরতযোগ্য';

  @override
  String get flightsNotRefundable => 'ফেরতযোগ্য নয়';

  @override
  String get flightsTotalIncluded => 'সবার জন্য মোট, কর ও ফি সহ';

  @override
  String get flightsTestMode =>
      'টেস্ট মোড: প্রদানকারীর টেস্ট এয়ারলাইনের নমুনা ভাড়া। সত্যিকারের কোনো বুকিং বা চার্জ হয় না।';

  @override
  String get flightsOff =>
      'TravelBuddy-তে ফ্লাইট খোঁজা এখন উপলব্ধ নয়। Google Flights-এ এই তারিখগুলো প্রস্তুত আছে।';

  @override
  String get flightsLimit =>
      'আজকের ফ্লাইট খোঁজার সীমা শেষ। কাল আবার চেষ্টা করুন।';

  @override
  String get flightsOffline =>
      'এয়ারলাইনগুলো সাড়া দিচ্ছে না। সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get flightsRetry => 'আবার চেষ্টা করুন';

  @override
  String get flightsOpenGoogle => 'Google Flights খুলুন';

  @override
  String get flightsOfferGone =>
      'এই ভাড়াটি আর পাওয়া যাচ্ছে না। বর্তমান ভাড়ার জন্য আবার খুঁজুন।';

  @override
  String get flightsRefused =>
      'এয়ারলাইন এই তথ্য গ্রহণ করেনি। নাম ও জন্মতারিখ মিলিয়ে দেখুন।';

  @override
  String get flightsUnconfirmed =>
      'এয়ারলাইনের উত্তর পৌঁছায়নি। আবার চেষ্টা করার আগে ইমেলে নিশ্চিতকরণ এসেছে কি না দেখুন।';

  @override
  String get flightsBookingOff =>
      'TravelBuddy-র ভেতরে বুকিং শিগগিরই চালু হবে। ততদিন এই ভাড়া এয়ারলাইনে বা Google Flights-এ বুক করুন।';

  @override
  String get flightsSearchAgain => 'আবার খুঁজুন';

  @override
  String get flightsReview => 'দেখে নিয়ে বুক করুন';

  @override
  String get flightsTotalToPay => 'মোট পরিশোধ';

  @override
  String flightsTaxIncluded(String amount) {
    return 'কর ও ফি বাবদ $amount সহ';
  }

  @override
  String get flightsCheckingPrice => 'এয়ারলাইনের কাছে ভাড়া যাচাই হচ্ছে…';

  @override
  String flightsPriceChecked(String time) {
    return '$time-এ এয়ারলাইনের কাছে ভাড়া যাচাই করা হয়েছে';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'ভাড়া $was থেকে $now হয়েছে। বুক করার আগে দেখে নিন।';
  }

  @override
  String get flightsOutbound => 'যাওয়া';

  @override
  String flightsLayover(String time, String place) {
    return '$place-এ বিমান বদলের জন্য $time';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'পরিচালনায় $airline';
  }

  @override
  String get flightsRules => 'ব্যাগ ও নিয়ম';

  @override
  String get flightsChanges => 'পরিবর্তন';

  @override
  String get flightsRefunds => 'ফেরত';

  @override
  String get flightsRuleYes => 'অনুমতি আছে';

  @override
  String flightsRuleFee(String amount) {
    return 'অনুমতি আছে, ফি $amount';
  }

  @override
  String get flightsRuleNo => 'অনুমতি নেই';

  @override
  String get flightsRuleAsk => 'এয়ারলাইনকে জিজ্ঞাসা করুন';

  @override
  String flightsTraveler(int number) {
    return 'যাত্রী $number';
  }

  @override
  String get flightsAdult => 'প্রাপ্তবয়স্ক';

  @override
  String get flightsChild => 'শিশু';

  @override
  String get flightsNamesAsPassport => 'পাসপোর্টে যেমন আছে ঠিক তেমন নাম।';

  @override
  String get flightsTitleField => 'সম্বোধন';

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
  String get flightsGivenNames => 'প্রদত্ত নাম';

  @override
  String get flightsFamilyName => 'পদবি';

  @override
  String get flightsBornOn => 'জন্মতারিখ';

  @override
  String get flightsSex => 'লিঙ্গ, পাসপোর্টে যেমন আছে';

  @override
  String get flightsFemale => 'নারী';

  @override
  String get flightsMale => 'পুরুষ';

  @override
  String get flightsContact => 'এয়ারলাইনের জন্য যোগাযোগ';

  @override
  String get flightsContactHint =>
      'সময়সূচির পরিবর্তন ও দেরির খবর এয়ারলাইন এখানে পাঠায়।';

  @override
  String get flightsEmail => 'ইমেল';

  @override
  String get flightsPhone => 'দেশের কোডসহ মোবাইল নম্বর';

  @override
  String get flightsAccept =>
      'আমি নামগুলো মিলিয়ে দেখেছি এবং এয়ারলাইনের পরিবহন শর্ত মেনে নিচ্ছি।';

  @override
  String get flightsConditions => 'এয়ারলাইনের পরিবহন শর্ত';

  @override
  String get flightsMissing => 'বুক করতে প্রত্যেক যাত্রীর তথ্য পূরণ করুন।';

  @override
  String get flightsBadEmail => 'একটি সঠিক ইমেল ঠিকানা দিন।';

  @override
  String get flightsBadPhone => '+ ও দেশের কোডসহ মোবাইল নম্বর দিন।';

  @override
  String get flightsAcceptFirst => 'এয়ারলাইনের শর্ত মেনে নিতে ঘরে টিক দিন।';

  @override
  String flightsBook(String amount) {
    return '$amount-এ বুক করুন';
  }

  @override
  String get flightsBooking => 'এয়ারলাইনে বুক করা হচ্ছে…';

  @override
  String get flightsBooked => 'আপনার বুকিং হয়ে গেছে';

  @override
  String get flightsReference => 'বুকিং রেফারেন্স';

  @override
  String flightsReferenceHint(String airline) {
    return '$airline-এ চেক-ইন ও বুকিং পরিচালনার জন্য এটি ব্যবহার করুন।';
  }

  @override
  String get flightsCopy => 'বুকিং রেফারেন্স কপি করুন';

  @override
  String get flightsCopied => 'বুকিং রেফারেন্স কপি হয়েছে';

  @override
  String get flightsTotalPaid => 'মোট পরিশোধিত';

  @override
  String get flightsSavedWallet =>
      'বুকিং রেফারেন্সসহ আপনার Wallet-এ রাখা হয়েছে।';

  @override
  String get flightsDone => 'সম্পন্ন';

  @override
  String flightsWalletTitle(String from, String to) {
    return '$from থেকে $to ফ্লাইট';
  }

  @override
  String get flightsTestBooking => 'টেস্ট বুকিং: আসল টিকিট নয়।';

  @override
  String flightsHours(int h) {
    return '$h ঘণ্টা';
  }

  @override
  String get travelerChild => '১৮ বছরের কম বয়সী শিশু';

  @override
  String get travelerChildAge => 'আজকের বয়স';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age বছর',
      zero: '১ বছরের কম',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age বছর';
  }

  @override
  String get staysTitle => 'হোটেল';

  @override
  String get staysWhere => 'কোথায় থাকবেন';

  @override
  String get staysChoosePlace => 'শহর বা এলাকা বেছে নিন';

  @override
  String get staysSearch => 'হোটেল খুঁজুন';

  @override
  String get staysNeedPlace => 'কোথায় থাকতে চান বেছে নিন।';

  @override
  String get staysTooLong => 'এক বারে সর্বোচ্চ ৩০ রাত থাকা যায়।';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count রাত',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রুম',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'রুম';

  @override
  String get staysPaidToProvider =>
      'দাম সরাসরি হোটেল থেকে আসে, পুরো থাকার জন্য। পেমেন্ট আমাদের বুকিং পার্টনারের মাধ্যমে হোটেলে যায়।';

  @override
  String get staysSearching => 'হোটেলগুলোর কাছে দাম জানতে চাওয়া হচ্ছে…';

  @override
  String get staysTestMode =>
      'টেস্ট মোড: প্রদানকারীর টেস্ট সিস্টেমের নমুনা হোটেল। আসলে কিছু বুক বা চার্জ হয় না।';

  @override
  String get staysSortRating => 'সেরা রেটিং';

  @override
  String get staysNone =>
      'এই তারিখে এখানে কোনো হোটেল পাওয়া যায়নি। অন্য তারিখ বা কাছের এলাকা দেখুন।';

  @override
  String get staysOpenBookingCom => 'Booking.com খুলুন';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights রাতের মোট, কর সহ',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount হোটেলে';
  }

  @override
  String staysStars(int count) {
    return '$count-তারকা হোটেল';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিভিউ',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'রুম বেছে নিন';

  @override
  String staysCheckInAfter(String time) {
    return 'চেক-ইন $time থেকে';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'চেক-আউট $time-এর মধ্যে';
  }

  @override
  String get staysNoRooms =>
      'এই তারিখে কোনো রুম খালি নেই। অন্য তারিখ বা অন্য হোটেল দেখুন।';

  @override
  String get staysRoom => 'রুম';

  @override
  String get staysLocalTimes => 'সময় আপনার ফোনের টাইম জোনে দেখানো হয়েছে।';

  @override
  String get staysRoomOnly => 'শুধু রুম';

  @override
  String get staysBreakfast => 'নাস্তা সহ';

  @override
  String get staysHalfBoard => 'নাস্তা ও রাতের খাবার সহ';

  @override
  String get staysFullBoard => 'সব খাবার সহ';

  @override
  String get staysAllInclusive => 'অল ইনক্লুসিভ';

  @override
  String staysFreeCancelUntil(String when) {
    return '$when পর্যন্ত বিনামূল্যে বাতিল';
  }

  @override
  String get staysPartRefund => 'আংশিক ফেরতযোগ্য';

  @override
  String get staysNoRefund => 'ফেরতযোগ্য নয়';

  @override
  String get staysPayAtHotel => 'হোটেলে পেমেন্ট';

  @override
  String get staysChoose => 'এই রুম বেছে নিন';

  @override
  String get staysYourStay => 'আপনার থাকা';

  @override
  String get staysCancellation => 'বাতিল';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$when-এর আগে বাতিল করলে $amount ফেরত';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'সঙ্গে $amount হোটেলে দিতে হবে (যেমন সিটি ট্যাক্স)';
  }

  @override
  String get staysChecking => 'হোটেলের সঙ্গে দাম যাচাই করা হচ্ছে…';

  @override
  String staysChecked(String time) {
    return '$time-এ হোটেলের সঙ্গে দাম যাচাই করা হয়েছে';
  }

  @override
  String get staysBookingSoon =>
      'TravelBuddy-তে বুকিং শিগগির চালু হবে। ততদিন এই রুম Booking.com-এ বুক করুন; আপনার তারিখ ও অতিথি পূরণ করা আছে।';

  @override
  String get staysPayAtHotelNote =>
      'এই রেটের পেমেন্ট হোটেলে হয়, তাই বুকিং হোটেলের সঙ্গে: Booking.com-এ আপনার তারিখ ও অতিথি পূরণ করা আছে।';

  @override
  String get staysLeadGuest => 'অতিথি';

  @override
  String get staysLeadGuestHint =>
      'রুমটি এই নামে বুক হবে। চেক-ইনের জন্য একই নামের পরিচয়পত্র আনুন।';

  @override
  String get staysRequests => 'হোটেলের কাছে অনুরোধ (ঐচ্ছিক)';

  @override
  String get staysRequestsHint =>
      'যেমন শান্ত রুম বা দেরিতে পৌঁছানো। স্বাস্থ্যের তথ্য লিখবেন না।';

  @override
  String get staysAccept =>
      'আমি নাম ও তারিখ যাচাই করেছি এবং হোটেলের বাতিলের শর্ত মেনে নিচ্ছি।';

  @override
  String get staysAcceptFirst =>
      'নাম, তারিখ ও বাতিলের শর্ত নিশ্চিত করতে বাক্সে টিক দিন।';

  @override
  String get staysOtherRooms => 'অন্য রুম';

  @override
  String get staysBooking => 'হোটেলের সঙ্গে বুক করা হচ্ছে…';

  @override
  String get staysReferenceHint =>
      'চেক-ইনে এটি দেখান এবং হোটেলের সঙ্গে বুকিং সামলাতে এটি ব্যবহার করুন।';

  @override
  String get staysTestBooking => 'টেস্ট বুকিং: আসল রিজার্ভেশন নয়।';

  @override
  String get planNone => 'এই ভ্রমণের কোনো পরিকল্পনা নেই';

  @override
  String planNoneBody(String name) {
    return '$name-কে পরিকল্পনা করতে বলুন: তার পরিকল্পনা, সূত্রসহ, এখানে দেখা যাবে।';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'আপনি $to-কে $amount দেবেন';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from আপনাকে $amount দেবেন';
  }

  @override
  String get hereTypeLabel => 'অথবা আপনি কোথায় আছেন লিখুন';

  @override
  String get hereTypeHint => 'রাস্তা, স্টেশন বা পরিচিত জায়গা, শহরসহ';

  @override
  String get hereTypeUse => 'এই জায়গাটি ব্যবহার করুন';

  @override
  String hereTypedNote(String name) {
    return 'এই জায়গাটি আপনি লিখেছেন। ফোনের লোকেশনের অনুমতি না পাওয়া পর্যন্ত $name এটি ব্যবহার করবে।';
  }

  @override
  String get hereTypeAgain => 'অন্য জায়গা লিখুন';

  @override
  String get tripDraftRestored =>
      'TravelBuddy বন্ধ হওয়ার সময় আপনি এই ভ্রমণটি যোগ করছিলেন। আপনি যা লিখেছিলেন সবই এখানে আছে।';

  @override
  String get tripDraftStartOver => 'আবার শুরু করুন';

  @override
  String get rideIdPhoto => 'চালকের পরিচয়পত্র (ঐচ্ছিক)';

  @override
  String get rideIdPhotoNote =>
      'যেখানে চালকেরা পরিচয়পত্র দেখান, তার ছবি থাকলে পরে গাড়িটি খুঁজতে সুবিধা হয়।';

  @override
  String get ridePlace => 'কোথায় উঠেছেন (ঐচ্ছিক)';

  @override
  String rideSharePlace(String place) {
    return 'ওঠার জায়গা: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name-এর আপনার সম্মতি দরকার';
  }

  @override
  String get tapConfirm => 'নিশ্চিত করুন';

  @override
  String get tapNotNow => 'এখন নয়';

  @override
  String get tapRemember => 'এটি মনে রাখুন';

  @override
  String get tapForgetAll => 'মনে রাখা সব ভুলে যান';

  @override
  String get tapAddTraveler => 'ভ্রমণে একজন যাত্রী যোগ করুন';

  @override
  String get tapDeleteTrip => 'এই ভ্রমণ মুছুন';

  @override
  String get tapSaveWallet => 'ওয়ালেটে সংরক্ষণ করুন';

  @override
  String get tapMarkUsed => 'ব্যবহৃত হিসেবে চিহ্নিত করুন';

  @override
  String get tapMarkNotUsed => 'অব্যবহৃত হিসেবে চিহ্নিত করুন';

  @override
  String get tapDeleteWallet => 'ওয়ালেট থেকে মুছুন';

  @override
  String get tapSaveChildCard => 'শিশু কার্ড সংরক্ষণ করুন';

  @override
  String get tapDeleteChildCard => 'শিশু কার্ড মুছুন';

  @override
  String get tapConfirmMedicine => 'ওষুধ নিশ্চিত করে রিমাইন্ডার চালু করুন';

  @override
  String get tapDeleteMedicine => 'ওষুধ ও তার ইতিহাস মুছুন';

  @override
  String get tapRecordDose => 'ডোজ লিখে রাখুন';

  @override
  String get tapMedicineNames => 'রিমাইন্ডারে ওষুধের নাম দেখানোর ধরন বদলান';

  @override
  String get tapSetting => 'একটি সেটিং বদলান';

  @override
  String get tapDeleteAll => 'এই ফোনের সবকিছু মুছুন';

  @override
  String get tapDiscardSetAside => 'পুনরুদ্ধারের পরে রাখা কপি মুছুন';

  @override
  String get tapGoAhead => 'এগিয়ে যান';

  @override
  String get lostTitle => 'মানিব্যাগ বা কার্ড হারিয়েছে';

  @override
  String get lostSubtitle => 'শান্ত ধাপ, ক্রম অনুযায়ী';

  @override
  String get lostIntro => 'একবারে একটি ধাপ। ধাপ শেষ হলে সেটিতে ট্যাপ করুন।';

  @override
  String get lostDanger => 'বিপদে আছেন বা আহত? আগে জরুরি নম্বরে ফোন করুন।';

  @override
  String get lostEmergencyNumbers => 'জরুরি নম্বর';

  @override
  String get lostFindPolice => 'সবচেয়ে কাছের থানা';

  @override
  String get lostStepSearch =>
      'ব্যাগ আর পকেট দেখুন, তারপর মনে করুন শেষবার কোথায় টাকা দিয়েছিলেন। দোকান বা ট্যাক্সি হলে তাদের ফোন করুন।';

  @override
  String get lostStepBlock =>
      'মানিব্যাগ ফিরে পেতে পারলেও এখনই কার্ড ব্লক করুন: ব্যাংকের অ্যাপে, বা তার ওয়েবসাইটে দেওয়া ফোন নম্বরে।';

  @override
  String get lostStepPolice =>
      'সবচেয়ে কাছের থানায় জানান এবং রিপোর্ট নম্বর নিন: ব্যাংক ও বিমা কোম্পানি এটি চায়।';

  @override
  String get lostStepPassport =>
      'পাসপোর্ট বা পরিচয়পত্র তাতে থাকলে, নতুনটির জন্য আপনার দেশের দূতাবাস বা কনস্যুলেটে যোগাযোগ করুন।';

  @override
  String get lostStepWallet =>
      'ওয়ালেটে আপনার টিকিট, পাস আর বুকিং এখনও এই ফোনে আছে।';

  @override
  String get tapKeepsPhoto =>
      'আপনি যে ছবি দেখিয়েছেন সেটি মূল হিসেবে রাখা হয়।';

  @override
  String get staysWho => 'অতিথি';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন অতিথি',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'বুক করতে অতিথির নাম লিখুন।';

  @override
  String get privacyExport => 'আমার ডেটা রপ্তানি করুন';

  @override
  String privacyExportText(String name) {
    return 'আপনার ভ্রমণ, সহযাত্রী, ওয়ালেট, শিশুদের কার্ড, যাত্রা, ওষুধ এবং $name যা মনে রাখে, ছবিসহ একটি ফাইলে। কোথায় রাখবেন বা পাঠাবেন তা আপনি বেছে নিন; TravelBuddy এটি কোথাও পাঠায় না।';
  }

  @override
  String get privacyExportSubject => 'আমার TravelBuddy ডেটা';

  @override
  String get privacyExportFailed => 'ফাইলটি তৈরি করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get familyTitle => 'পরিবারের প্রয়োজন';

  @override
  String get familySubtitle =>
      'কাছের শৌচাগার, শিশুর ডায়াপার বদলের ও দুগ্ধদানের ঘর';

  @override
  String get familyIntro =>
      'প্রতিটি বোতাম আপনার ম্যাপ অ্যাপে কাছের জায়গা খোলে। খোলার সময়, প্রবেশের সুবিধা ও রিভিউ ম্যাপ অ্যাপ যেমন দেখায় তেমনই; সেখানে মিলিয়ে নিন।';

  @override
  String get familyOpensMaps => 'কাছাকাছি ম্যাপ অ্যাপ খোলে';

  @override
  String get familyToilets => 'শৌচাগার';

  @override
  String get familyChanging => 'শিশুর ডায়াপার বদলের ঘর';

  @override
  String get familyNursing => 'দুগ্ধদানের ঘর';

  @override
  String get familyPharmacy => 'ফার্মেসি';

  @override
  String get familyPlayground => 'খেলার মাঠ';

  @override
  String get familyFood => 'পরিবার নিয়ে খাওয়ার জায়গা';

  @override
  String familyStroller(String name) {
    return 'স্ট্রলার নিয়ে: $name-কে পথ জিজ্ঞেস করুন। শুধু সিঁড়ি আছে এমন স্টেশন বা পথ হলে সে জানায়, আর উৎসে লিফটের কথা না থাকলে \"জানা নেই\" বলে।';
  }

  @override
  String familyFares(String name) {
    return 'শিশুদের ভাড়া ও বিনা ভাড়ার বয়স অপারেটর অনুযায়ী আলাদা। উৎস না দেখালে $name শিশুদের ভাড়াকে আনুমানিক বলে চিহ্নিত করে।';
  }

  @override
  String get walletCancelBooking => 'বুকিং বাতিল করুন';

  @override
  String get walletCancelTitle => 'এই বুকিং বাতিল করবেন?';

  @override
  String walletCancelRefund(String amount) {
    return 'এয়ারলাইন $amount ফেরত দেয়।';
  }

  @override
  String get walletCancelNoRefund => 'এই ভাড়ায় কোনো ফেরত নেই।';

  @override
  String get walletCancelRefundUnknown => 'এয়ারলাইন কত ফেরত দেবে তা জানায়নি।';

  @override
  String get walletCancelToPayment =>
      'যেভাবে বুকিংয়ের টাকা দেওয়া হয়েছিল সেভাবেই ফেরত যাবে।';

  @override
  String get walletCancelToVoucher =>
      'টাকা নয়, এয়ারলাইনের ভাউচার হিসেবে আসবে।';

  @override
  String get walletCancelCredits =>
      'এয়ারলাইন পরের কোনো ফ্লাইটের জন্য ক্রেডিটও দেয়।';

  @override
  String walletCancelUntil(String time) {
    return 'এই শর্ত $time পর্যন্ত বহাল।';
  }

  @override
  String get walletCancelTest =>
      'টেস্ট বুকিং: কেউ টাকা দেয়নি, তাই কোনো টাকা লেনদেন হয় না।';

  @override
  String get walletCancelKeep => 'বুকিং রাখুন';

  @override
  String get walletCancelled => 'বুকিং বাতিল হয়েছে।';

  @override
  String walletCancelledNote(String amount) {
    return 'এয়ারলাইনে বাতিল। ফেরত: $amount';
  }

  @override
  String get walletStatusCancelled => 'বাতিল';

  @override
  String walletCancelledBanner(String date) {
    return '$date তারিখে এয়ারলাইনে বাতিল হয়েছে।';
  }

  @override
  String get walletCancelNotYours =>
      'এই বুকিং অন্য ফোন থেকে করা হয়েছিল। রেফারেন্স দিয়ে এয়ারলাইনে বাতিল করুন।';

  @override
  String get walletCancelRefused =>
      'এয়ারলাইন এখানে এটি বাতিল করতে পারে না। রেফারেন্স নিয়ে এয়ারলাইনে যোগাযোগ করুন।';

  @override
  String get walletCancelExpired =>
      'ওই শর্তের মেয়াদ শেষ। বর্তমান শর্ত আবার জানতে চান।';

  @override
  String get walletCancelOffline =>
      'এয়ারলাইন থেকে সাড়া নেই। কিছুই বাতিল হয়নি; আবার চেষ্টা করুন।';

  @override
  String get walletCancelUnconfirmed =>
      'উত্তরটি পথে হারিয়ে গেছে। আবার চেষ্টার আগে ইমেইল দেখুন: বুকিং হয়তো বাতিল হয়ে গেছে।';

  @override
  String get walletCancelLimit =>
      'এই ফোন আজ অনেকবার জানতে চেয়েছে। কাল আবার চেষ্টা করুন।';

  @override
  String get walletCancelOff =>
      'TravelBuddy-তে এখন বাতিল করা যাচ্ছে না। রেফারেন্স নিয়ে এয়ারলাইনে যোগাযোগ করুন।';

  @override
  String get checkInTitle => 'চেক-ইন';

  @override
  String get checkInSubtitle =>
      'সময়মতো চেক-ইন না করলে ভরসার কাউকে ইমেল পাঠানো হয়';

  @override
  String get checkInIntro =>
      'একা কোথাও যাচ্ছেন? একটা সময় ঠিক করুন। তার কিছু পরেও চেক-ইন না করলে আপনার পরিচিতজন একটি ইমেল পাবেন, তাতে আপনার পরিকল্পনা আর চাইলে আপনি কোথায় ছিলেন। TravelBuddy সার্ভার এটি পাঠায়, তাই ফোন বন্ধ বা হারিয়ে গেলেও কাজ করে।';

  @override
  String get checkInOff =>
      'চেক-ইন সতর্কতা এখনো চালু হয়নি। চালু হলে এখানে একটি সেট করতে পারবেন।';

  @override
  String get checkInWho => 'কাকে জানানো হবে';

  @override
  String get checkInYourName => 'আপনার নাম, যেভাবে তিনি আপনাকে চেনেন';

  @override
  String get checkInContactName => 'তাঁর নাম';

  @override
  String get checkInContactEmail => 'তাঁর ইমেল';

  @override
  String get checkInNameInvalid => 'শুধু অক্ষর ব্যবহার করুন।';

  @override
  String get checkInEmailInvalid => 'একটি ইমেল ঠিকানা লিখুন।';

  @override
  String get checkInAsk => 'নিশ্চিত করতে বলুন';

  @override
  String checkInAsked(String contact) {
    return 'আমরা $contact-কে একটি লিংক ইমেল করেছি। তাতে Confirm চাপলে আপনি শুরু করতে পারবেন।';
  }

  @override
  String get checkInRecheck => 'আবার দেখুন';

  @override
  String checkInConfirmed(String contact) {
    return '$contact ঠিকানা নিশ্চিত করেছেন।';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact TravelBuddy-র ইমেল বন্ধ করেছেন। অন্য কাউকে বেছে নিন।';
  }

  @override
  String get checkInWhen => 'কখন চেক-ইন করবেন?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours ঘণ্টা';
  }

  @override
  String get checkInPickTime => 'সময় বেছে নিন';

  @override
  String checkInDueText(String time) {
    return '$time-এর মধ্যে চেক-ইন করুন';
  }

  @override
  String get checkInTimeInvalid =>
      'এখন থেকে ৫ মিনিট থেকে ২৪ ঘণ্টার মধ্যে একটি সময় বেছে নিন।';

  @override
  String get checkInGrace => 'কতক্ষণ পরে ইমেল যাবে';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'ওই সময়ের $minutes মিনিট পরেও চেক-ইন না করলে $contact একটি ইমেল পাবেন।';
  }

  @override
  String get checkInPlan => 'আপনার পরিকল্পনা (ঐচ্ছিক)';

  @override
  String get checkInPlanHint => 'কোথায় যাচ্ছেন আর কীভাবে ফিরবেন';

  @override
  String get checkInShare => 'আমার অবস্থান যোগ করুন';

  @override
  String get checkInShareText =>
      'শুধু চেক-ইন না করলে পাঠানো হয়: আপনার শেষ জানা অবস্থান, তার সময় ও নির্ভুলতা সহ।';

  @override
  String get checkInStart => 'চেক-ইন শুরু করুন';

  @override
  String get checkInChannels => 'কীভাবে জানানো হবে';

  @override
  String checkInChannelEmail(String contact) {
    return '$contact-কে ইমেল';
  }

  @override
  String get checkInChannelEmailAny => 'ইমেল';

  @override
  String get checkInChannelSms => 'টেক্সট মেসেজ (SMS)';

  @override
  String get checkInChannelApp => 'তাঁর TravelBuddy অ্যাপে নোটিফিকেশন';

  @override
  String get checkInReady => 'প্রস্তুত';

  @override
  String get checkInNotAvailable => 'এখনো উপলব্ধ নয়';

  @override
  String checkInSentAt(String time) {
    return '$time-এ পাঠানো হয়েছে';
  }

  @override
  String get checkInNotSent => 'পাঠানো যায়নি';

  @override
  String get checkInBy => 'চেক-ইনের শেষ সময়';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'বাকি $hours ঘণ্টা $minutes মিনিট';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'বাকি $minutes মিনিট';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'চেক-ইন না করলে $time-এ $contact ইমেল পাবেন।';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'চেক-ইনের সময় পেরিয়ে গেছে। এখনই চেক-ইন করুন, নইলে $time-এ $contact ইমেল পাবেন।';
  }

  @override
  String get checkInSafe => 'আমি নিরাপদ: শেষ করুন';

  @override
  String get checkInExtend => '৩০ মিনিট বাড়ান';

  @override
  String get checkInEnded => 'চেক-ইন শেষ। কিছুই পাঠানো হয়নি।';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'চেক-ইন শেষ। $contact-কে জানান যে আপনি নিরাপদ।';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'আপনি চেক-ইন করেননি। $time-এ $contact-কে ইমেল পাঠানো হয়েছে।';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'আপনি চেক-ইন করেননি, কিন্তু $contact-কে ইমেল পাঠানো যায়নি। সাহায্য লাগলে স্থানীয় জরুরি নম্বরে ফোন করুন।';
  }

  @override
  String checkInLastHeard(String time) {
    return 'সার্ভার শেষবার $time-এ এই ফোনের খবর পেয়েছে।';
  }

  @override
  String get checkInReminders =>
      'চেক-ইনের সময়ের আগে এই ফোন আপনাকে মনে করিয়ে দেবে।';

  @override
  String get checkInRemindersOff =>
      'নোটিফিকেশন বন্ধ, তাই এই ফোন মনে করাবে না। সময়ের দিকে খেয়াল রাখুন।';

  @override
  String get checkInNoLocation =>
      'আপনার অবস্থান পড়া যায়নি, তাই যোগ করা হয়নি।';

  @override
  String get checkInReminderTitle => 'চেক-ইনের সময় হয়েছে';

  @override
  String checkInReminderSoonTitle(String time) {
    return '$time-এর মধ্যে চেক-ইন করুন';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'TravelBuddy খুলে \'আমি নিরাপদ\' চাপুন, নইলে $time-এ $contact ইমেল পাবেন।';
  }

  @override
  String get checkInChannelName => 'চেক-ইন রিমাইন্ডার';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact এখনো নিশ্চিত করেননি। তাঁকে ইমেল খুলে Confirm চাপতে বলুন।';
  }

  @override
  String get checkInTroubleGone =>
      'সার্ভারে এই চেক-ইন আর নেই। এটি শেষ হয়ে গেছে।';

  @override
  String get checkInTroubleLimit =>
      'এই ফোন আজকের সীমায় পৌঁছেছে। কাল আবার চেষ্টা করুন।';

  @override
  String get checkInTroubleOffline =>
      'সংযোগ নেই। কিছু বদলায়নি: অনলাইনে এলে আবার চেষ্টা করুন।';

  @override
  String get checkInTroubleBusy =>
      'সার্ভার ব্যস্ত। কিছু বদলায়নি: একটু পরে আবার চেষ্টা করুন।';

  @override
  String get checkInTroubleRejected => 'হয়নি। কিছু বদলায়নি।';

  @override
  String checkInDeleteNote(String contact) {
    return 'আগে আপনার চেক-ইন শেষ করা হবে: $contact কোনো ইমেল পাবেন না।';
  }

  @override
  String get privacyCheckIn =>
      'চেক-ইন: চলার সময় আপনার নাম, আপনার পরিচিতজনের নাম ও ইমেল, আপনার পরিকল্পনা এবং চাইলে আপনার অবস্থান TravelBuddy সার্ভারে যায়। চেক-ইন না করলে আপনার পরিচিতজন এগুলো একটি ইমেলে পান। চেক-ইন শেষ হলে সার্ভার তা মুছে দেয় (না করা চেক-ইন এক দিন পরে), আর এক বছর ব্যবহার না হলে বা ইমেল বন্ধ করলে সঙ্গে সঙ্গে পরিচিতজনের ঠিকানা ভুলে যায়।';

  @override
  String get convContinueTitle => 'যেখানে থেমেছিলেন সেখান থেকে চালিয়ে যান';

  @override
  String convContinueLast(String said) {
    return 'শেষ কথা: “$said”';
  }

  @override
  String get convContinue => 'কথোপকথন চালিয়ে যান';

  @override
  String get convStartNew => 'নতুন কথোপকথন শুরু করুন';

  @override
  String get convContinueNote =>
      'কথোপকথন শেষ হওয়ার পর ২ ঘণ্টা পর্যন্ত তা চালিয়ে যাওয়া যায়। চালিয়ে গেলে তা আজকের কথোপকথনগুলোর একটি হিসেবে গোনা হয়।';

  @override
  String get convNotContinued =>
      'আগের কথোপকথন চালিয়ে যাওয়া গেল না। নতুন একটি শুরু করুন।';

  @override
  String get stepperLess => 'একটি কমান';

  @override
  String get stepperMore => 'একটি যোগ করুন';

  @override
  String get tripShareRow => 'ভ্রমণসঙ্গীদের সঙ্গে শেয়ার করুন';

  @override
  String get tripShareRowNote =>
      'তাঁরা নিজেদের ফোনে ভ্রমণটি দেখবেন এবং বদলাতেও পারবেন';

  @override
  String tripSharedWith(String names) {
    return '$names-এর সঙ্গে শেয়ার করা';
  }

  @override
  String get tripJoin => 'শেয়ার করা ভ্রমণে যোগ দিন';

  @override
  String get groupTitle => 'এই ভ্রমণ শেয়ার করুন';

  @override
  String get groupIntro =>
      'আপনি যাঁদের আমন্ত্রণ জানাবেন, তাঁরা নিজেদের ফোনে এই ভ্রমণ দেখবেন এবং বদলাতেও পারবেন। ফোন অনলাইন থাকলে পরিবর্তন সবার কাছে পৌঁছায়।';

  @override
  String get groupWhatShared => 'কী শেয়ার হয়';

  @override
  String get groupShared =>
      'ভ্রমণের শিরোনাম, জায়গা ও তারিখ, পরিকল্পনা ও বাজেট, ভ্রমণকারীদের নাম এবং ভাগের খরচ।';

  @override
  String get groupNotShared =>
      'কখনও শেয়ার হয় না: আপনার ওয়ালেট, ওষুধ, শিশুদের কার্ড, চেক-ইন এবং Lina-র সঙ্গে কথোপকথন।';

  @override
  String get groupKeptBefore =>
      'শেয়ার করা কপি TravelBuddy-র সার্ভারে ভ্রমণ শেষ হওয়ার ৩০ দিন পর পর্যন্ত (তারিখ ছাড়া ভ্রমণের জন্য এক বছর) বা সবাই শেয়ার করা বন্ধ না করা পর্যন্ত থাকে।';

  @override
  String groupKept(String date) {
    return 'শেয়ার করা কপি $date তারিখে, বা সবাই শেয়ার করা বন্ধ করলেই, TravelBuddy-র সার্ভার থেকে মুছে ফেলা হয়।';
  }

  @override
  String get groupYourName => 'আপনার নাম, অন্যরা যেভাবে দেখবেন';

  @override
  String get groupNameInvalid =>
      '১ থেকে ৪০টি অক্ষর, সংখ্যা, স্পেস, বিন্দু বা হাইফেন ব্যবহার করুন।';

  @override
  String get groupShareButton => 'এই ভ্রমণ শেয়ার করুন';

  @override
  String get groupInvite => 'আমন্ত্রণ';

  @override
  String groupInviteNote(String date) {
    return 'শুধু যাঁদের আমন্ত্রণ জানাচ্ছেন তাঁদেরই পাঠান: এটি যার কাছে আছে সে-ই $date পর্যন্ত যোগ দিতে পারে।';
  }

  @override
  String get groupInviteSend => 'আমন্ত্রণ পাঠান';

  @override
  String get groupInviteCopy => 'কপি করুন';

  @override
  String get groupInviteCopied => 'আমন্ত্রণ কপি হয়েছে';

  @override
  String get groupInviteNew => 'নতুন আমন্ত্রণ তৈরি করুন';

  @override
  String get groupInviteNewNote => 'আগের আমন্ত্রণটি আর কাজ করবে না।';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'TravelBuddy-তে আমার ভ্রমণ “$trip”-এ যোগ দাও: ভ্রমণ ট্যাবে “শেয়ার করা ভ্রমণে যোগ দিন” বেছে নিয়ে এই আমন্ত্রণটি পেস্ট করো: $code';
  }

  @override
  String get groupMembers => 'যাঁরা এই ভ্রমণ শেয়ার করছেন';

  @override
  String groupMe(String name) {
    return '$name (আপনি)';
  }

  @override
  String groupLeft(String names) {
    return 'শেয়ার করা বন্ধ করেছেন: $names';
  }

  @override
  String get groupSyncNow => 'এখনই সিঙ্ক করুন';

  @override
  String groupUpToDate(String time) {
    return 'হালনাগাদ · $time-এ সিঙ্ক হয়েছে';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পরিবর্তন পাঠানো বাকি',
      one: '১টি পরিবর্তন পাঠানো বাকি',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'সংযোগ নেই। আপনার পরিবর্তন এই ফোনে থাকে এবং আবার অনলাইন হলে পাঠানো হয়।';

  @override
  String groupLastChange(String who, String time) {
    return 'শেষ পরিবর্তন: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'দুটি ফোনে বদলানো হয়েছে';

  @override
  String groupConflictBody(String who) {
    return 'এটি আরও বদলেছেন: $who। সবাই কোন সংস্করণ রাখবেন তা বেছে নিন।';
  }

  @override
  String get groupPartTrip => 'শিরোনাম, জায়গা ও তারিখ';

  @override
  String get groupPartPlan => 'পরিকল্পনা';

  @override
  String get groupPartBudget => 'বাজেট';

  @override
  String get groupPartCosts => 'খরচের মুদ্রা';

  @override
  String get groupPartTraveler => 'ভ্রমণকারী';

  @override
  String get groupPartExpense => 'খরচ';

  @override
  String groupMine(String value) {
    return 'আমার: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'অন্যটি: $value';
  }

  @override
  String get groupDeleted => 'মুছে ফেলা';

  @override
  String get groupKeepMine => 'আমারটা রাখুন';

  @override
  String get groupUseTheirs => 'অন্যটা নিন';

  @override
  String get groupLeave => 'এই ফোনে শেয়ার করা বন্ধ করুন';

  @override
  String get groupLeaveTitle => 'এই ভ্রমণ শেয়ার করা বন্ধ করবেন?';

  @override
  String get groupLeaveBody =>
      'আপনি আর অন্যদের পরিবর্তন পাবেন না, আর তাঁরাও আপনার পরিবর্তন পাবেন না। ভ্রমণটি এখন যেমন আছে তেমনই এই ফোনে থাকবে।';

  @override
  String get groupLeaveYes => 'শেয়ার করা বন্ধ করুন';

  @override
  String get groupGone =>
      'এই ভ্রমণ আর শেয়ার করা নেই: বাকি সবাই শেয়ার করা বন্ধ করেছেন, বা ভ্রমণের পর শেয়ার করা কপি মুছে ফেলা হয়েছে। আপনার কপি এই ফোনে থাকে।';

  @override
  String get groupOff =>
      'এখন ভ্রমণ শেয়ার করা যাচ্ছে না। আগে থেকে শেয়ার করা ভ্রমণ সিঙ্ক হতে থাকবে।';

  @override
  String get groupBusy =>
      'TravelBuddy-র সার্ভার ব্যস্ত। এক মিনিট পরে আবার চেষ্টা করুন।';

  @override
  String get groupLimit =>
      'এই ফোন আজ যত ভ্রমণ শেয়ার করতে বা যোগ দিতে পারে, তা হয়ে গেছে। কাল আবার চেষ্টা করুন।';

  @override
  String get groupInviteInvalid =>
      'এই আমন্ত্রণ কাজ করছে না। হয়তো ভুল লেখা, নতুন আমন্ত্রণে বদলে গেছে বা ৭ দিনের বেশি পুরোনো। নতুন একটি চেয়ে নিন।';

  @override
  String get groupFull =>
      'এই ভ্রমণ ইতিমধ্যে ১২ জন শেয়ার করছেন, যা শেয়ার করা ভ্রমণের সর্বোচ্চ সীমা।';

  @override
  String get groupTooLarge =>
      'এই ভ্রমণ শেয়ার করার পক্ষে খুব বড়: এর পরিকল্পনা বা খরচের তালিকা অনেক লম্বা।';

  @override
  String get groupFailed => 'হলো না। আবার চেষ্টা করুন।';

  @override
  String get groupJoinIntro =>
      'ভ্রমণসঙ্গী যে আমন্ত্রণ পাঠিয়েছেন তা পেস্ট করুন। তারপর ভ্রমণটি আপনার ফোনে দেখা যাবে এবং পরিবর্তন সবার কাছে পৌঁছাবে।';

  @override
  String get groupJoinCode => 'আমন্ত্রণ';

  @override
  String get groupJoinButton => 'ভ্রমণে যোগ দিন';

  @override
  String get groupJoinBadCode =>
      'এটি TravelBuddy-র আমন্ত্রণ নয়। আমন্ত্রণ TB1- দিয়ে শুরু হয়।';

  @override
  String groupJoined(String trip) {
    return 'আপনি “$trip”-এ যোগ দিয়েছেন।';
  }

  @override
  String get privacySharedTrips =>
      'শেয়ার করা ভ্রমণ: শেয়ার করা ভ্রমণের শিরোনাম, জায়গা, তারিখ, পরিকল্পনা, বাজেট, ভ্রমণকারীদের নাম ও খরচ, এবং যাঁরা শেয়ার করছেন তাঁদের নাম TravelBuddy-র সার্ভারে ভ্রমণ শেষ হওয়ার ৩০ দিন পর পর্যন্ত (তারিখ ছাড়া ভ্রমণের জন্য এক বছর) বা সবাই শেয়ার করা বন্ধ না করা পর্যন্ত থাকে।';

  @override
  String get groupWhereTitle => 'কে কোথায়';

  @override
  String get groupWhereRowNote =>
      'একে অপরকে দেখান আপনি কোথায়, আর দেখা করার জায়গা ঠিক করুন';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন দেখাচ্ছেন তাঁরা কোথায়',
      one: '১ জন দেখাচ্ছেন তিনি কোথায়',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'দেখা করার জায়গা';

  @override
  String get groupPointNone =>
      'এখনও দেখা করার জায়গা নেই। আপনি যেখানে দাঁড়িয়ে আছেন সেখানে একটি ঠিক করুন, যাতে সবাই খুঁজে পান।';

  @override
  String get groupPointSetHere => 'এখানে দেখা করার জায়গা ঠিক করুন';

  @override
  String get groupPointMoveHere => 'এখানে সরিয়ে আনুন';

  @override
  String get groupPointClear => 'দেখা করার জায়গা সরান';

  @override
  String groupPointAt(String time) {
    return 'দেখা $time-এ';
  }

  @override
  String get groupPointNoTime => 'সময় ঠিক হয়নি';

  @override
  String groupPointBy(String name, String time) {
    return 'ঠিক করেছেন: $name, $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'আপনি ঠিক করেছেন, $time';
  }

  @override
  String get groupPointWalk => 'হেঁটে যান';

  @override
  String get groupPointDialogTitle => 'আপনি যেখানে, সেখানে দেখা করার জায়গা';

  @override
  String get groupPointHereNote =>
      'জায়গাটি হলো আপনি এখন যেখানে দাঁড়িয়ে আছেন। এই ভ্রমণ যাঁরা শেয়ার করছেন, সবাই দেখবেন।';

  @override
  String get groupPointLabel => 'এর নাম কী হবে';

  @override
  String get groupPointLabelHint => 'যেমন: বাজারের পূর্ব গেট';

  @override
  String get groupPointLabelInvalid => '৮০ অক্ষরের মধ্যে একটি নাম দিন।';

  @override
  String get groupPointTime => 'দেখা করার সময় (ঐচ্ছিক)';

  @override
  String get groupPointPickTime => 'সময় বেছে নিন';

  @override
  String get groupPointRemoveTime => 'সময় সরান';

  @override
  String get groupPointSave => 'দেখা করার জায়গা ঠিক করুন';

  @override
  String get groupEveryone => 'সবাই';

  @override
  String groupWalkToPoint(int minutes) {
    return 'দেখা করার জায়গা পর্যন্ত হেঁটে প্রায় $minutes মিনিট';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return 'আপনার থেকে হেঁটে প্রায় $minutes মিনিট';
  }

  @override
  String groupAway(String distance) {
    return 'দূরত্ব: $distance';
  }

  @override
  String get groupUpdatedNow => 'এইমাত্র আপডেট হয়েছে';

  @override
  String groupUpdatedAgo(int minutes) {
    return '$minutes মিনিট আগে আপডেট হয়েছে';
  }

  @override
  String groupLastSeen(String time) {
    return 'শেষ দেখা গেছে $time-এ';
  }

  @override
  String get groupNotShowing => 'কোথায় আছেন দেখাচ্ছেন না';

  @override
  String get groupYouNotShowing => 'আপনি কোথায় আছেন দেখাচ্ছেন না';

  @override
  String groupOnMap(String name) {
    return 'মানচিত্রে দেখুন: $name';
  }

  @override
  String get groupWalkNote =>
      'হাঁটার সময় সোজা দূরত্ব থেকে আনুমানিক। আসল পথ দেখায় মানচিত্র অ্যাপ।';

  @override
  String get groupYourLocation => 'আপনার অবস্থান';

  @override
  String get groupShowIntro =>
      'অন্যদের দেখান আপনি কোথায়, যতক্ষণ আপনি চান। আপনার ফোনে TravelBuddy খোলা থাকলেই শুধু পাঠানো হয়, আর নিজে থেকেই বন্ধ হয়।';

  @override
  String groupShowHours(int hours) {
    return '$hours ঘণ্টা';
  }

  @override
  String get groupShowButton => 'আমি কোথায় দেখান';

  @override
  String groupShowingUntil(String time) {
    return 'অন্যরা $time পর্যন্ত দেখতে পাবেন আপনি কোথায়।';
  }

  @override
  String get groupShowingNote =>
      'TravelBuddy খোলা থাকলে পাঠানো হয়। বন্ধ থাকলে অন্যরা দেখেন আপনাকে শেষ কখন দেখা গেছে।';

  @override
  String get groupStopShowing => 'আমি কোথায় দেখানো বন্ধ করুন';

  @override
  String distMeters(String n) {
    return '$n মি';
  }

  @override
  String distKm(String n) {
    return '$n কিমি';
  }

  @override
  String distMiles(String n) {
    return '$n মাইল';
  }

  @override
  String get privacyGroupLocation =>
      'আপনি কোথায়, শুধু যতক্ষণ আপনি কোনো শেয়ার করা ভ্রমণকে তা দেখান: আপনার অবস্থান সেই ভ্রমণের সঙ্গীদের জন্য TravelBuddy-র সার্ভারে যায়, আর আপনার বেছে নেওয়া সময় শেষ হলে, দেখানো বন্ধ করলে বা ভ্রমণ ছেড়ে দিলে মুছে যায়। দেখা করার জায়গা তার সময়ের ৩ ঘণ্টা পরে মুছে যায় (সময় না থাকলে এক দিন পরে)।';

  @override
  String get voteTitle => 'দলের সিদ্ধান্ত';

  @override
  String get voteRowNote =>
      'দলকে জিজ্ঞেস করুন, প্রত্যেকে নিজের ফোন থেকে ভোট দেবেন';

  @override
  String get voteNone =>
      'দলের জন্য এখনও কোনো প্রশ্ন নেই। একটি জিজ্ঞেস করুন, প্রত্যেকে নিজের ফোন থেকে ভোট দেবেন।';

  @override
  String get voteAsk => 'দলকে জিজ্ঞেস করুন';

  @override
  String get voteAskNew => 'নতুন কিছু জিজ্ঞেস করুন';

  @override
  String voteAskedBy(String name) {
    return 'প্রশ্ন করেছেন: $name';
  }

  @override
  String get voteAskedByYou => 'প্রশ্ন করেছেন আপনি';

  @override
  String voteClosesAt(String time) {
    return 'ভোট বন্ধ হবে $time-এ';
  }

  @override
  String get voteOpenUntilCounted => 'কেউ ভোট গোনা পর্যন্ত খোলা';

  @override
  String voteCountedBy(String name, String time) {
    return 'গুনেছেন: $name, $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'বন্ধ হয়েছে $time-এ';
  }

  @override
  String voteDecided(String option) {
    return 'ঠিক হলো: $option';
  }

  @override
  String voteTie(String options) {
    return 'সমান ভোট: $options';
  }

  @override
  String get voteNoVotes => 'কেউ ভোট দেননি';

  @override
  String voteProgress(int voted, int total) {
    return 'ভোট পড়েছে: $total-এর মধ্যে $voted';
  }

  @override
  String voteWaitingFor(String names) {
    return 'এখনও ভোট বাকি: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভোট',
      zero: 'কোনো ভোট নেই',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'গণনার বাইরে · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'আপনার ভোট';

  @override
  String get voteWithdraw => 'আমার ভোট ফিরিয়ে নিন';

  @override
  String get voteCount => 'এখনই ভোট গুনুন';

  @override
  String get voteNeedsTitle => 'দলের বাছাইয়ে প্রয়োজন';

  @override
  String get voteNeedsNote =>
      'যাঁদের সঙ্গে আপনি এই ভ্রমণ ভাগ করেন, তাঁরা এগুলো দেখেন। যে বিকল্প এগুলোর উপযুক্ত নয় বলে চিহ্নিত, সেটি গণনার বাইরে থাকে।';

  @override
  String get needStepFree => 'সিঁড়ি ছাড়া প্রবেশ';

  @override
  String get needVegetarian => 'নিরামিষ';

  @override
  String get needVegan => 'ভিগান';

  @override
  String get needHalal => 'হালাল';

  @override
  String get needGlutenFree => 'গ্লুটেনমুক্ত';

  @override
  String get voteChanged =>
      'আপনি দেখার সময় ভোট বদলে গেছে। এটি সর্বশেষ অবস্থা।';

  @override
  String get voteStillOpen =>
      'অন্য একজনের প্রশ্ন এখনও খোলা। আগে সেটি গুনুন, বা বন্ধ হওয়া পর্যন্ত অপেক্ষা করুন।';

  @override
  String get voteNewTitle => 'দলকে জিজ্ঞেস করুন';

  @override
  String get voteNewQuestion => 'প্রশ্ন';

  @override
  String get voteNewQuestionHint => 'যেমন: আজ রাতে কোথায় খাব?';

  @override
  String get voteNewOptions => 'বিকল্প';

  @override
  String voteNewOption(int n) {
    return 'বিকল্প $n';
  }

  @override
  String get voteNewRemove => 'এই বিকল্প সরান';

  @override
  String get voteNewDoesNotSuit => 'উপযুক্ত নয়:';

  @override
  String get voteNewNeedQuestion => 'প্রশ্ন লিখুন, সর্বোচ্চ ১২০ অক্ষর।';

  @override
  String get voteNewNeedOptions =>
      'অন্তত দুটি আলাদা বিকল্প লিখুন, প্রতিটি সর্বোচ্চ ৮০ অক্ষর।';

  @override
  String get voteNewAdd => 'বিকল্প যোগ করুন';

  @override
  String get voteNewOpenFor => 'ভোট বন্ধ হবে';

  @override
  String get voteForCounted => 'গোনার সময়';

  @override
  String voteForMinutes(int minutes) {
    return '$minutes মিনিট পরে';
  }

  @override
  String voteForHours(int hours) {
    return '$hours ঘণ্টা পরে';
  }

  @override
  String get voteNewSend => 'দলকে পাঠান';

  @override
  String get privacyGroupVote =>
      'আপনার ভোট ও দলের বাছাইয়ে আপনার প্রয়োজন, শুধু ভাগ করা ভ্রমণে: সেই ভ্রমণ যাঁরা ভাগ করেন, তাঁদের জন্য TravelBuddy-র সার্ভারে যায়। ভোট গোনার এক দিন পরে মুছে যায়; আপনার প্রয়োজন, যখন আপনি বদলান, ভ্রমণ ছেড়ে দেন বা ভ্রমণের সঙ্গে।';

  @override
  String get tapAskGroup => 'দলকে ভোট দিতে বলুন';

  @override
  String get arrivalTitle => 'পৌঁছানোর পর';

  @override
  String get arrivalRowNote =>
      'আপনার প্রথম রাত, জরুরি নম্বর, টাকা। ইন্টারনেট ছাড়াই চলে।';

  @override
  String arrivalIn(String country) {
    return '$country পৌঁছে';
  }

  @override
  String get arrivalSaved =>
      'এখানকার সবকিছু আপনার ফোনে সংরক্ষিত এবং সংযোগ ছাড়াই চলে।';

  @override
  String get arrivalStayTitle => 'আপনার প্রথম রাত';

  @override
  String get arrivalStayNone =>
      'ওয়ালেটে এখনো আপনার প্রথম রাতের কোনো বুকিং নেই। যাত্রার আগে যোগ করুন, নামার পর এখানে পাবেন।';

  @override
  String get arrivalStayAdd => 'ওয়ালেটে বুকিং যোগ করুন';

  @override
  String get arrivalDirections => 'আপনার ম্যাপস অ্যাপে পথনির্দেশ';

  @override
  String arrivalFaresNone(String country) {
    return '$country-এর ট্যাক্সি ও গণপরিবহনের সাধারণ ভাড়া এখনো যাচাই করা হয়নি, তাই দেখানো হয় না।';
  }

  @override
  String get arrivalEmergencyTitle => 'জরুরি নম্বর';

  @override
  String get arrivalMoneyTitle => 'টাকা ও ফোন';

  @override
  String get arrivalCurrency => 'স্থানীয় মুদ্রা';

  @override
  String get arrivalCallingCode => 'দেশের কলিং কোড';

  @override
  String arrivalFacts(String date) {
    return 'মুদ্রা ও কলিং কোড সর্বজনীন উৎস থেকে, $date অনুযায়ী।';
  }

  @override
  String arrivalCashSimNone(String country) {
    return '$country-এ নগদ টাকা এবং SIM বা eSIM কোথায় পাওয়া যায়, তা এখনো যাচাই করা হয়নি।';
  }

  @override
  String get arrivalScamsTitle => 'প্রতারণা ও রীতিনীতি';

  @override
  String arrivalScamsNone(String country) {
    return '$country-এর সাধারণ প্রতারণা ও স্থানীয় রীতিনীতি এখনো যাচাই করা হয়নি, তাই অনুমান না করে কিছুই দেখানো হয় না।';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy এখনো এই ভ্রমণের দেশটি চেনে না, তাই কোনো তথ্য নেই।';

  @override
  String get sosTitle => 'দ্রুত সাহায্য';

  @override
  String get sosSetupTitle => 'গোপন SOS';

  @override
  String get sosHelpNote =>
      'গোপনে আপনার অবস্থান শেয়ার করার উপায়, নকল কল, জরুরি নম্বর';

  @override
  String get sosIntro =>
      'যখন খোলাখুলি কল করা যায় না। দ্রুত সাহায্য সীমিত সময়ের জন্য আপনার নিরাপত্তা পরিচিতির সঙ্গে আপনার অবস্থান শেয়ার করে, সেখান থেকে সরে যেতে সাহায্য করতে একটি নকল ইনকামিং কল দেখাতে পারে, এবং জরুরি নম্বর এক ট্যাপ দূরে রাখে। এটি কোনো শব্দ করে না এবং নিজে থেকে কখনো কাউকে কল করে না।';

  @override
  String get sosHowTitle => 'দ্রুত সাহায্য কীভাবে খুলবেন';

  @override
  String get sosHowIcon =>
      'হোম স্ক্রিনে TravelBuddy আইকন চেপে ধরে রাখুন, তারপর দ্রুত সাহায্য বেছে নিন';

  @override
  String get sosHowHelp => 'অথবা অ্যাপের নিচে সাহায্য চেপে ধরে রাখুন';

  @override
  String get sosWhoTitle => 'কাকে জানানো হয়';

  @override
  String get sosNoContactSetup =>
      'এখনো কোনো নিরাপত্তা পরিচিতি নেই। একজন যোগ করুন: তিনি একবার তাঁর ইমেল ঠিকানা নিশ্চিত করবেন, তারপর আপনি দ্রুত সাহায্য ব্যবহার করলে আপনার অবস্থানের লিংক পাবেন।';

  @override
  String get sosSetUp => 'নিরাপত্তা পরিচিতি যোগ করুন';

  @override
  String get sosShareOffSetup =>
      'ইমেলে শেয়ার করা এখনো চালু হয়নি। ততদিন দ্রুত সাহায্য মেসেজে আপনার অবস্থান পাঠানোর সুযোগ দেয়।';

  @override
  String get sosShareFor => 'আমার অবস্থান শেয়ার করুন';

  @override
  String sosMinutes(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get sosCallerTitle => 'নকল কল যার কাছ থেকে';

  @override
  String get sosCallerDefault => 'বাড়ি';

  @override
  String get sosCallerHint => 'নকল কলে যে নাম দেখাবে';

  @override
  String get sosTryCall => 'নকল কল চেষ্টা করুন';

  @override
  String get sosTry => 'দ্রুত সাহায্য চেষ্টা করুন (কিছুই পাঠানো হয় না)';

  @override
  String get sosFakeCall => 'নকল ইনকামিং কল';

  @override
  String get sosNeverDials =>
      'এখানে কিছুই নিজে থেকে কাউকে কল করে না, আর পাতাটি কোনো শব্দ করে না।';

  @override
  String sosCounting(String name, int seconds) {
    return '$seconds সেকেন্ডে $name-এর সঙ্গে আপনার অবস্থান শেয়ার হবে';
  }

  @override
  String get sosCancel => 'বাতিল';

  @override
  String get sosCancelled => 'বাতিল হয়েছে। কিছুই পাঠানো হয়নি।';

  @override
  String get sosStarting => 'আপনার অবস্থান শেয়ার হচ্ছে…';

  @override
  String sosSharing(String name, String time) {
    return '$time পর্যন্ত $name-এর সঙ্গে আপনার অবস্থান শেয়ার হচ্ছে';
  }

  @override
  String sosSent(String name, String time) {
    return '$name-কে $time-এ ইমেলে একটি লিংক পাঠানো হয়েছে।';
  }

  @override
  String sosNotSent(String name) {
    return '$name-কে ইমেল পাঠানো যায়নি। মেসেজেও আপনার অবস্থান পাঠান।';
  }

  @override
  String get sosStop => 'শেয়ার করা বন্ধ করুন';

  @override
  String get sosEnded => 'শেয়ার করা বন্ধ হয়েছে। আর কিছু পাঠানো হয় না।';

  @override
  String get sosQueued =>
      'সংযোগ নেই। TravelBuddy খোলা থাকলে সংযোগ পাওয়ামাত্র আপনার অবস্থান শেয়ার হবে।';

  @override
  String get sosNoContact =>
      'কোনো নিরাপত্তা পরিচিতি নেই, তাই ইমেলে আপনার অবস্থান শেয়ার করা যাচ্ছে না।';

  @override
  String sosNotConfirmed(String name) {
    return '$name এখনো ইমেল ঠিকানা নিশ্চিত করেননি, তাই তাঁকে কিছু পাঠানো যাচ্ছে না।';
  }

  @override
  String get sosShareOff => 'ইমেলে শেয়ার করা এখনো চালু হয়নি।';

  @override
  String get sosShareFailed => 'এবার শেয়ার করা গেল না।';

  @override
  String get sosMessageNote =>
      'আপনি নিজের মেসেজিং অ্যাপ দিয়ে নিজেই অবস্থান পাঠাতে পারেন।';

  @override
  String get sosSendMessage => 'মেসেজে আমার অবস্থান পাঠান';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'আমার সাহায্য দরকার। আমি এখানে: $link ($time-এ, প্রায় $meters মি. নির্ভুল)।';
  }

  @override
  String get sosMessageNoPlace =>
      'আমার সাহায্য দরকার। আমার ফোন বুঝতে পারেনি আমি কোথায়।';

  @override
  String get sosTrialNote =>
      'একটি মহড়া: কাউকে কিছুই পাঠানো হয় না। দ্রুত সাহায্য দেখতে এমন।';

  @override
  String get fakeIncoming => 'ইনকামিং কল';

  @override
  String get fakeAccept => 'গ্রহণ';

  @override
  String get fakeDecline => 'প্রত্যাখ্যান';

  @override
  String get fakeEnd => 'শেষ';

  @override
  String get privacySos =>
      'দ্রুত সাহায্য, শুধু আপনি ব্যবহার করলে: আপনার অবস্থান TravelBuddy-এর সার্ভারে যায় এবং আপনার নিরাপত্তা পরিচিতি তার লিংকসহ একটি ইমেল পান, যা অ্যাপ খোলা থাকলে আপনার বেছে নেওয়া সময় পর্যন্ত হালনাগাদ হয়। তারপর তা মুছে ফেলা হয়।';
}
