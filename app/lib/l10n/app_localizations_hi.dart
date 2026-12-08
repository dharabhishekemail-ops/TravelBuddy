// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'आपका गाइड एक एआई साथी है, कोई इंसान नहीं।';

  @override
  String get translationNotice =>
      'इस भाषा का अनुवाद एआई ने किया है और अभी तक किसी मूल भाषी ने इसकी समीक्षा नहीं की है।';

  @override
  String get navCompanion => 'साथी';

  @override
  String get navTrip => 'यात्रा';

  @override
  String get navWallet => 'वॉलेट';

  @override
  String get navHelp => 'मदद';

  @override
  String get navMore => 'और';

  @override
  String get screenWelcome => 'स्वागत है';

  @override
  String get screenCompanion => 'साथी';

  @override
  String get screenTripAndMap => 'यात्रा और नक्शा';

  @override
  String get screenInterpreter => 'दुभाषिया';

  @override
  String get screenWalletAndScan => 'वॉलेट और स्कैन';

  @override
  String get screenHelpAndReminders => 'मदद और रिमाइंडर';

  @override
  String get screenPassAndOffers => 'पास और ऑफ़र';

  @override
  String get screenSettings => 'सेटिंग्स';

  @override
  String get purposeCompanion =>
      'बात करें, अनुवाद करवाएँ, स्कैन करें या मदद माँगें। आपकी मौजूदा यात्रा हमेशा सामने रहती है।';

  @override
  String get purposeTrip => 'आपकी यात्रा-योजना, रास्ते और आगे क्या करना है।';

  @override
  String get purposeInterpreter =>
      'किसी से उसकी भाषा में बात करें, दोनों पक्षों की बात स्क्रीन पर दिखेगी।';

  @override
  String get purposeWallet =>
      'टिकट और पास अपने मूल रूप में सुरक्षित, ऑफ़लाइन भी उपलब्ध।';

  @override
  String get purposeHelp =>
      'आपातकालीन नंबर और मदद, जो बिना इंटरनेट या पास के भी काम करते हैं।';

  @override
  String get purposePass =>
      'आपका ट्रिप पास, आपने कितना इस्तेमाल किया, और चाहें तो ऑफ़र।';

  @override
  String get comingLater => 'यह हिस्सा अगले टेस्ट बिल्ड में आएगा।';

  @override
  String get helpFindNumbers => 'किसी भी देश के आपातकालीन नंबर';

  @override
  String get coverageTitle => 'TravelBuddy कहाँ मदद कर सकता है';

  @override
  String get coverageSubtitle => 'हर देश और क्षेत्र, उसकी कवरेज स्थिति के साथ';

  @override
  String get coverageSearchHint => 'देश या क्षेत्र खोजें';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString देश और क्षेत्र, $languagesString भाषाएँ। $date का डेटा।';
  }

  @override
  String get coverageLoadError => 'कवरेज डेटा पढ़ा नहीं जा सका।';

  @override
  String get layerAvailable => 'उपलब्ध, अभी समीक्षा नहीं हुई';

  @override
  String get layerReviewed => 'स्थानीय भाषी ने समीक्षा की';

  @override
  String get layerVerified => 'असली यात्रा में सत्यापित';

  @override
  String get chipAvailable => 'उपलब्ध';

  @override
  String get chipReviewed => 'समीक्षित';

  @override
  String get chipVerified => 'सत्यापित';

  @override
  String get layerAvailableExplain =>
      'यहाँ ऐप सार्वजनिक डेटा और एआई से काम करता है। इस जगह के लिए अभी किसी ने इसकी जाँच नहीं की है।';

  @override
  String get layerReviewedExplain =>
      'स्थानीय भाषा बोलने वाले किसी व्यक्ति ने आपातकाल, ख़रीद और सुरक्षा से जुड़ी जानकारी की जाँच की है।';

  @override
  String get layerVerifiedExplain =>
      'किसी असली यात्री ने यहाँ TravelBuddy का इस्तेमाल किया और मुख्य यात्रा ठीक से चली।';

  @override
  String get fieldRegion => 'क्षेत्र';

  @override
  String get fieldCapital => 'राजधानी';

  @override
  String get fieldCallingCode => 'कॉलिंग कोड';

  @override
  String get fieldCurrency => 'मुद्रा';

  @override
  String get fieldLanguages => 'आधिकारिक भाषाएँ';

  @override
  String get fieldTimeZones => 'समय क्षेत्र';

  @override
  String get emergencyTitle => 'आपातकालीन नंबर';

  @override
  String get emergencyAllServices => 'सभी सेवाएँ';

  @override
  String get emergencyPolice => 'पुलिस';

  @override
  String get emergencyAmbulance => 'एम्बुलेंस';

  @override
  String get emergencyFire => 'दमकल';

  @override
  String get emergencyNotes => 'टिप्पणियाँ';

  @override
  String get emergencyUnknown =>
      'इस क्षेत्र के लिए ज्ञात नहीं। ज़रूरत पड़ने से पहले स्थानीय लोगों से पूछें या ऑपरेटर से जाँच लें।';

  @override
  String get emergencyReviewed => 'आधिकारिक स्रोत से मिलान किया गया।';

  @override
  String emergencyUnreviewed(String date) {
    return '$date को एक सार्वजनिक स्रोत से लिया गया; अभी किसी स्थानीय भाषी ने जाँच नहीं की है।';
  }

  @override
  String emergencyCall(String number) {
    return '$number पर कॉल करें';
  }

  @override
  String get availabilityTitle => 'उपलब्धता';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'सार्वजनिक परिवहन के रास्ते';

  @override
  String get valueUnknown => 'अज्ञात';

  @override
  String get valueYes => 'हाँ';

  @override
  String get valueNo => 'नहीं';

  @override
  String get valueNone => 'कोई नहीं';

  @override
  String get valuePartial => 'आंशिक';

  @override
  String get valueLimited => 'सीमित';

  @override
  String get settingsLanguage => 'ऐप की भाषा';

  @override
  String get settingsLanguageSystem => 'फ़ोन के अनुसार';

  @override
  String get settingsTheme => 'रूप-रंग';

  @override
  String get themeSystem => 'फ़ोन के अनुसार';

  @override
  String get themeLight => 'हल्का';

  @override
  String get themeDark => 'गहरा';

  @override
  String get settingsTextSize => 'टेक्स्ट का आकार';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'गति कम करें';

  @override
  String get settingsReduceMotionHint =>
      'कम एनिमेशन। गाइड का चेहरा स्थिर रहेगा।';

  @override
  String get settingsAbout => 'ऐप के बारे में और डेटा स्रोत';

  @override
  String aboutVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String get aboutData =>
      'देशों का डेटा mledoze/countries (Open Database License) से लिया और बदला गया। आपातकालीन नंबर Wikipedia (CC BY-SA 4.0) से लिए और बदले गए। समय क्षेत्र IANA Time Zone Database से।';

  @override
  String get aboutLicences => 'ओपन-सोर्स लाइसेंस';

  @override
  String get welcomeHeadline => 'आप जहाँ भी जाएँ, आपका स्थानीय दोस्त';

  @override
  String get welcomeStart => 'यात्रा शुरू करें';

  @override
  String get welcomeLater => 'पहले थोड़ा देख लें';

  @override
  String get tripEmptyTitle => 'अभी कोई यात्रा नहीं';

  @override
  String get tripEmptyBody =>
      'TravelBuddy को बताएँ कि आप कहाँ जा रहे हैं। आपकी लोकेशन की ज़रूरत नहीं है।';

  @override
  String get tripNew => 'नई यात्रा';

  @override
  String get tripEdit => 'यात्रा बदलें';

  @override
  String get tripDestination => 'गंतव्य';

  @override
  String get tripDestinationPick => 'देश या क्षेत्र चुनें';

  @override
  String get tripPlace => 'सबसे पहले आप कहाँ होंगे';

  @override
  String get tripPlaceHint => 'शहर, इलाका या पता, जैसे Asakusa';

  @override
  String get tripDates => 'यात्रा की तारीख़ें';

  @override
  String get tripDatesNotSet => 'तारीख़ें अभी तय नहीं';

  @override
  String tripDatesRange(String start, String end) {
    return '$start से $end';
  }

  @override
  String get tripChooseDates => 'तारीख़ें चुनें';

  @override
  String get tripClearDates => 'तारीख़ें हटाएँ';

  @override
  String get tripTravelers => 'कौन-कौन जा रहा है';

  @override
  String get tripReplyLanguage => 'गाइड आपसे इस भाषा में बात करेगा';

  @override
  String get tripLocalLanguage => 'स्थानीय लोगों के साथ दुभाषिया इस भाषा में';

  @override
  String get languageSameAsApp => 'ऐप के अनुसार';

  @override
  String get tripSave => 'यात्रा सहेजें';

  @override
  String get tripDelete => 'यात्रा हटाएँ';

  @override
  String tripDeleteConfirm(String title) {
    return '$title हटाएँ? यात्री सहेजे रहेंगे।';
  }

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get actionDelete => 'हटाएँ';

  @override
  String get actionSave => 'सहेजें';

  @override
  String get tripActive => 'मौजूदा यात्रा';

  @override
  String get tripMakeActive => 'इसे मौजूदा यात्रा बनाएँ';

  @override
  String get tripOtherTrips => 'अन्य यात्राएँ';

  @override
  String get tripNeedsDestination => 'पहले गंतव्य चुनें।';

  @override
  String tripOverlapWarning(String title) {
    return 'ये तारीख़ें $title से मेल खाती हैं। जाँच लें कि सही यात्रा खुली है।';
  }

  @override
  String get tripDataRecovered =>
      'सहेजी गई यात्राएँ पढ़ी नहीं जा सकीं, इसलिए इसी फ़ोन पर अलग रख दी गई हैं। आप नई यात्रा शुरू कर सकते हैं।';

  @override
  String get travelerAdd => 'यात्री जोड़ें';

  @override
  String get travelerName => 'नाम';

  @override
  String get travelerLabel => 'लेबल (वैकल्पिक)';

  @override
  String get travelerLabelHint => 'जैसे माँ, या उपनाम';

  @override
  String travelerDuplicate(String name) {
    return '$name नाम का कोई पहले से सहेजा है। लेबल जोड़ें ताकि उनके टिकट कभी न मिलें-जुलें।';
  }

  @override
  String get travelerStepFree => 'बिना सीढ़ियों वाले रास्ते चाहिए';

  @override
  String get travelerYou => 'आप';

  @override
  String companionActiveTrip(String title) {
    return 'मौजूदा यात्रा: $title';
  }

  @override
  String get companionNoTrip =>
      'कोई मौजूदा यात्रा नहीं। यात्रा टैब में चुनें या शुरू करें।';

  @override
  String get factLive => 'लाइव';

  @override
  String get factScheduled => 'समय-सारणी के अनुसार';

  @override
  String get factCached => 'आख़िरी जानकारी';

  @override
  String get factEstimated => 'अनुमान';

  @override
  String get factUnknown => 'अज्ञात';

  @override
  String factCheckedAt(String time) {
    return '$time पर जाँचा';
  }

  @override
  String factSource(String name) {
    return 'स्रोत: $name';
  }

  @override
  String get factLiveUnavailable => 'लाइव स्थिति उपलब्ध नहीं';
}
