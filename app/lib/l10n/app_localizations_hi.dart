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
      'कुछ सहेजी गई यात्राएँ पढ़ी नहीं जा सकीं और इस फ़ोन पर अलग रख दी गई हैं। अपनी यात्राएँ देखें और जो छूट गई हों उन्हें जोड़ें।';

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

  @override
  String get medTitle => 'दवा रिमाइंडर';

  @override
  String get medSubtitle =>
      'आपका अपना समय-क्रम, समय पर याद दिलाया गया, ऑफ़लाइन भी';

  @override
  String get medNotAdvice =>
      'रिमाइंडर आपके दर्ज किए गए समय-क्रम के अनुसार चलते हैं। TravelBuddy कोई चिकित्सा सलाह नहीं देता। समय-क्रम बदलने से पहले डॉक्टर या फ़ार्मासिस्ट से पूछें।';

  @override
  String get medAdd => 'दवा रिमाइंडर जोड़ें';

  @override
  String get medEmpty => 'अभी कोई दवा रिमाइंडर नहीं।';

  @override
  String get medLabel => 'दवा का नाम, जैसा पैकेट पर लिखा है';

  @override
  String get medInstructions => 'डॉक्टर या फ़ार्मासिस्ट के निर्देश';

  @override
  String get medInstructionsHint =>
      'जैसा आप लिखेंगे ठीक वैसा ही रखा जाएगा; ऐप इसे कभी नहीं बदलता';

  @override
  String get medTimes => 'समय';

  @override
  String get medAddTime => 'समय जोड़ें';

  @override
  String get medZone => 'इन समयों का समय क्षेत्र';

  @override
  String get medZoneInvalid => 'सूची से एक समय क्षेत्र चुनें।';

  @override
  String get medUsePhoneZone => 'इस फ़ोन का समय क्षेत्र इस्तेमाल करें';

  @override
  String get medNeedTime => 'कम से कम एक समय जोड़ें।';

  @override
  String get medNeedLabel => 'दवा का नाम लिखें।';

  @override
  String medSimilar(String label) {
    return 'यह पहले से सहेजी गई $label जैसी दिखती है। पुष्टि करने से पहले दोनों जाँच लें।';
  }

  @override
  String get medReplacement => 'यात्रा के दौरान अलग समय-क्रम इस्तेमाल करें';

  @override
  String get medReplacementHint =>
      'सिर्फ़ तब, जब आपके डॉक्टर या फ़ार्मासिस्ट ने इस यात्रा के लिए दिया हो।';

  @override
  String get medReview => 'जाँचें और पुष्टि करें';

  @override
  String get medReviewIntro =>
      'ध्यान से दोबारा पढ़ें। पुष्टि करने के बाद ही रिमाइंडर शुरू होंगे।';

  @override
  String get medConfirm => 'पुष्टि करें और रिमाइंडर चालू करें';

  @override
  String get medChange => 'बदलें';

  @override
  String get medDraft => 'पुष्टि नहीं हुई: कोई रिमाइंडर नहीं';

  @override
  String get medOn => 'रिमाइंडर चालू';

  @override
  String get medTripScheduleActive => 'यात्रा का समय-क्रम चल रहा है';

  @override
  String get medToday => 'पिछले और अगले 24 घंटे';

  @override
  String medPreview(String time, String place) {
    return '$place में तब $time होंगे';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return '$place में तब अगले दिन $time होंगे';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return '$place में तब पिछले दिन $time होंगे';
  }

  @override
  String get medStatusUpcoming => 'आने वाली';

  @override
  String get medStatusDue => 'अभी लेने का समय';

  @override
  String get medStatusSnoozed => 'स्नूज़ की गई';

  @override
  String get medStatusTaken => 'ले ली गई';

  @override
  String get medStatusDismissed => 'बंद की गई, ली गई के रूप में दर्ज नहीं';

  @override
  String get medStatusMissed =>
      'छूट गई। देर से लेने से पहले अपना समय-क्रम देखें या किसी विशेषज्ञ से पूछें।';

  @override
  String get medTaken => 'ले ली';

  @override
  String get medSnooze => '10 मिनट बाद याद दिलाएँ';

  @override
  String get medDismiss => 'बंद करें';

  @override
  String get medShowNames => 'नोटिफ़िकेशन में दवा का नाम दिखाएँ';

  @override
  String get medShowNamesHint =>
      'बंद होने पर लॉक स्क्रीन पर सिर्फ़ यह लिखा आएगा कि आपकी दिनचर्या का समय हो गया है।';

  @override
  String get medClockChange => 'घड़ी का समय बदलने से खिसकाई गई';

  @override
  String get medDelete => 'रिमाइंडर हटाएँ';

  @override
  String medDeleteConfirm(String label) {
    return '$label और उसका इतिहास हटाएँ?';
  }

  @override
  String get notifGenericTitle => 'दिनचर्या रिमाइंडर';

  @override
  String get notifGenericBody => 'आपकी दिनचर्या का समय हो गया है।';

  @override
  String notifNamedTitle(String label) {
    return '$label का समय';
  }

  @override
  String get medDeliveryOff =>
      'TravelBuddy के नोटिफ़िकेशन बंद हैं, इसलिए रिमाइंडर सिर्फ़ इस ऐप के अंदर दिखेंगे। आप फ़ोन की सेटिंग्स में अनुमति दे सकते हैं।';

  @override
  String get medDeliveryLate =>
      'इस फ़ोन पर रिमाइंडर कुछ मिनट देर से आ सकते हैं। समय पर पाने के लिए फ़ोन की सेटिंग्स में TravelBuddy को अलार्म और रिमाइंडर की अनुमति दें।';

  @override
  String get medDeliveryNotAsked =>
      'समय-क्रम की पुष्टि करने पर रिमाइंडर नोटिफ़िकेशन भेजने की अनुमति माँगेंगे।';

  @override
  String get medRecovered =>
      'कुछ सहेजे गए दवा रिमाइंडर पढ़े नहीं जा सके, इसलिए इसी फ़ोन पर अलग रख दिए गए हैं। अपनी सूची जाँचें और जो छूट गए हों उन्हें जोड़ें।';

  @override
  String get medNextDoses => 'पुष्टि के बाद की अगली ख़ुराकें';

  @override
  String medLastTaken(String when) {
    return 'आख़िरी बार ली गई के रूप में दर्ज: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'आपने $when को एक ख़ुराक ली गई के रूप में दर्ज की है। इस समय-क्रम की पहली ख़ुराक लेने से पहले अपने डॉक्टर या फ़ार्मासिस्ट की योजना जाँच लें।';
  }

  @override
  String medScheduledUntil(String date) {
    return 'फ़ोन रिमाइंडर $date तक सेट हैं। उससे पहले TravelBuddy खोलने पर अगले रिमाइंडर सेट हो जाएँगे।';
  }

  @override
  String get medConfirmedInAppOnly =>
      'पुष्टि हो गई: रिमाइंडर सिर्फ़ ऐप के अंदर दिखेंगे';

  @override
  String get setAsideDelete => 'अलग रखी गई कॉपी हटाएँ';

  @override
  String get saveFailed => 'सहेजा नहीं जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get childCardLost => 'मैं खो गया हूँ। कृपया मेरी मदद करें।';

  @override
  String childCardName(String name) {
    return 'मेरा नाम $name है।';
  }

  @override
  String childCardAge(String age) {
    return 'उम्र: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'एलर्जी और चिकित्सा संबंधी जानकारी: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'कृपया मेरे माता-पिता को फ़ोन करें: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'हम यहाँ ठहरे हैं: $stay';
  }

  @override
  String get childCardsTitle => 'बच्चों के कार्ड';

  @override
  String get childCardsSubtitle =>
      'खोए हुए बच्चे के लिए स्थानीय भाषा में एक कार्ड। ऑफ़लाइन काम करता है।';

  @override
  String get childCardAdd => 'बच्चा जोड़ें';

  @override
  String get childCardEditTitle => 'बच्चे का कार्ड';

  @override
  String get childCardFieldName => 'बच्चे का नाम';

  @override
  String get childCardFieldAge => 'उम्र (वैकल्पिक)';

  @override
  String get childCardFieldNotes =>
      'एलर्जी और चिकित्सा संबंधी जानकारी (वैकल्पिक)';

  @override
  String get childCardFieldPhone => 'माता-पिता का फ़ोन नंबर';

  @override
  String get childCardFieldStay => 'आप कहाँ ठहरे हैं (वैकल्पिक)';

  @override
  String get childCardPhotoTake => 'फ़ोटो लें';

  @override
  String get childCardPhotoChoose => 'फ़ोटो चुनें';

  @override
  String get childCardPhotoRemove => 'फ़ोटो हटाएँ';

  @override
  String get childCardShare => 'शेयर या प्रिंट करें';

  @override
  String get childCardNoTrip =>
      'यह कार्ड स्थानीय भाषा में भी दिखाने के लिए एक सक्रिय यात्रा चुनें।';

  @override
  String childCardNoLocal(String language) {
    return 'यह कार्ड अभी $language में उपलब्ध नहीं है, इसलिए अंग्रेज़ी में दिखाया जा रहा है।';
  }

  @override
  String get childCardNeedName => 'बच्चे का नाम लिखें।';

  @override
  String get childCardNeedPhone => 'कॉल करने के लिए फ़ोन नंबर लिखें।';

  @override
  String get childCardAgeInvalid => '0 से 17 के बीच उम्र लिखें।';

  @override
  String childCardDeleteConfirm(String name) {
    return '$name का कार्ड हटाएँ? उसकी फ़ोटो भी हट जाएगी।';
  }

  @override
  String get childCardPrivacy =>
      'इस फ़ोन पर रखा जाता है। जब तक आप शेयर न करें, TravelBuddy इसे कहीं नहीं भेजता, लेकिन आपके फ़ोन का अपना बैकअप इसे शामिल कर सकता है।';

  @override
  String get childCardEmpty => 'अभी कोई बच्चों का कार्ड नहीं है।';

  @override
  String get childCardEdit => 'कार्ड बदलें';

  @override
  String get childCardRecovered =>
      'कुछ सहेजे गए बच्चों के कार्ड पढ़े नहीं जा सके और इस फ़ोन पर अलग रख दिए गए हैं। सूची देखें और जो छूट गए हों उन्हें जोड़ें।';

  @override
  String get childCardShareFailed =>
      'कार्ड शेयर नहीं हो सका। कृपया फिर से कोशिश करें।';

  @override
  String get childCardNoLocalKnown =>
      'इस गंतव्य की कोई स्थानीय भाषा ज्ञात नहीं है, इसलिए कार्ड अंग्रेज़ी में दिखाया जा रहा है।';

  @override
  String get navToday => 'आज';

  @override
  String get navTrips => 'यात्राएँ';

  @override
  String navTalk(String name) {
    return '$name से मिलें';
  }

  @override
  String get aiGuideLabel => 'एआई गाइड';

  @override
  String get todayNoTrip => 'हम कहाँ चल रहे हैं?';

  @override
  String get todayStartTrip => 'यात्रा शुरू करें';

  @override
  String get todaySeeTrip => 'मेरी यात्रा देखें';

  @override
  String guideGreeting(String name) {
    return 'नमस्ते! मैं $name हूँ, आपकी एआई गाइड। रास्ता ढूँढने, लोगों से बात करने और यात्रा में सुरक्षित रहने में मैं आपकी मदद करूँगी।';
  }

  @override
  String get guideHear => 'गाइड को सुनें';

  @override
  String get guideStop => 'रोकें';

  @override
  String get guidePreviewNote =>
      'प्रीव्यू: आपके एआई गाइड का चेहरा, आपके फ़ोन की अपनी आवाज़ में। बातचीत बाद में आएगी।';

  @override
  String get guideVoiceFallback =>
      'आपके फ़ोन में अभी इस भाषा की आवाज़ नहीं है, इसलिए गाइड अंग्रेज़ी में बोल रहा है।';

  @override
  String get todayPickTrip => 'हम किस यात्रा पर हैं?';

  @override
  String get todayChooseTrip => 'यात्रा चुनें';

  @override
  String get guideNoVoice =>
      'इस फ़ोन में बोलने के लिए कोई आवाज़ इंस्टॉल नहीं है, इसलिए गाइड अपनी बात केवल कैप्शन में दिखाता है।';

  @override
  String get childCardDeleteWaiting =>
      'फ़ोटो अभी सेव हो रही है, इसलिए कार्ड नहीं हटाया गया। थोड़ी देर में फिर से हटाएँ दबाएँ।';

  @override
  String linaAndYou(String name) {
    return '$name और आप';
  }

  @override
  String get linaAndYouHint =>
      'उसका नाम, वह आपको क्या कहकर बुलाती है और उसे क्या याद है';

  @override
  String get guideNotPerson => 'आपकी एआई गाइड, कोई इंसान नहीं';

  @override
  String get guideNameLabel => 'उसका नाम';

  @override
  String guideNameHint(String name) {
    return '$name रखने के लिए खाली छोड़ें।';
  }

  @override
  String get callMeLabel => 'वह आपको क्या कहकर बुलाती है';

  @override
  String get callMeNotSet => 'तय नहीं';

  @override
  String get callMeHint =>
      'इसी फ़ोन पर रखा जाता है। आपके फ़ोन के अपने बैकअप में यह शामिल हो सकता है।';

  @override
  String get toneLabel => 'वह कैसे बात करती है';

  @override
  String get toneFriendly => 'दोस्ताना';

  @override
  String get toneProfessional => 'पेशेवर';

  @override
  String get tonePlayful => 'मज़ेदार';

  @override
  String toneNote(String name) {
    return '$name आपसे बात कर पाने पर इसका इस्तेमाल करेगी।';
  }

  @override
  String memoriesTitle(String name) {
    return '$name को क्या याद है';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'इस फ़ोन पर सहेजा गया; फ़ोन के अपने बैकअप में यह शामिल हो सकता है। $name से बात करते समय, काम आने पर वह इन्हें पढ़ती है, और ये आपकी बातचीत के साथ Google के Gemini को जाते हैं। कभी भी कुछ भी हटाएँ।';
  }

  @override
  String get memoriesEmpty =>
      'अभी कुछ नहीं। याद रखने लायक बातें जोड़ें, जैसे कोई एलर्जी या पसंदीदा खाना।';

  @override
  String get memoryAdd => 'कुछ जोड़ें';

  @override
  String get memoryAddHint => 'उदाहरण: मुझे मेवों से एलर्जी है';

  @override
  String get memoryForget => 'इसे भूल जाओ';

  @override
  String get memoriesForgetAll => 'सब भूल जाओ';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'क्या $name को जो कुछ याद है वह सब भुला दें? इसे वापस नहीं किया जा सकता।';
  }

  @override
  String get memoryForgotten => 'भुला दिया';

  @override
  String get actionUndo => 'पहले जैसा करें';

  @override
  String memoriesFull(String name) {
    return '$name ज़्यादा से ज़्यादा 50 बातें याद रखती है। नई जोड़ने के लिए एक मिटाएँ।';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'नमस्ते, $you! मैं $name हूँ, आपकी एआई गाइड। रास्ता ढूँढने, लोगों से बात करने और यात्रा में सुरक्षित रहने में मैं आपकी मदद करूँगी।';
  }

  @override
  String guideRecovered(String name) {
    return '$name को जो याद था उसका कुछ हिस्सा पढ़ा नहीं जा सका और इस फ़ोन पर अलग रख दिया गया। सूची देखें और जो छूटा है उसे जोड़ें।';
  }

  @override
  String get undoChangedSince =>
      'तब से यह बदल चुका है, इसलिए पहले जैसा नहीं किया जा सकता।';

  @override
  String helpEmergencyIn(String country) {
    return '$country में आपातकाल';
  }

  @override
  String get helpNoTrip =>
      'गंतव्य के साथ एक यात्रा जोड़ें, तब उस देश के आपातकालीन नंबर यहाँ दिखेंगे। किसी भी देश के नंबर नीचे एक टैप पर हैं।';

  @override
  String get helpAllCountries => 'किसी भी देश के आपातकालीन नंबर';

  @override
  String get helpDialerNote =>
      'बटन आपके फ़ोन का डायलर नंबर भरकर खोलता है; कॉल आप ख़ुद दबाते हैं। बिना इंटरनेट के भी काम करता है।';

  @override
  String helpCannotCall(String number) {
    return 'यह डिवाइस फ़ोन कॉल नहीं खोल सकता। किसी फ़ोन से $number डायल करें।';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'ये भी: $number';
  }

  @override
  String faceTestOpen(String name) {
    return '$name का वीडियो चेहरा आज़माएँ (परीक्षण)';
  }

  @override
  String get faceTestTitle => 'वीडियो चेहरा (परीक्षण)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'एक वास्तविक चेहरे का परीक्षण, जो $name की लाइव आवाज़ में बोलता है। यह इंटरनेट इस्तेमाल करता है, और एक सत्र अधिकतम $minutes मिनट चलता है।';
  }

  @override
  String get faceTestStart => 'शुरू करें';

  @override
  String faceTestSayHello(String name) {
    return '$name से नमस्ते कहने को कहें';
  }

  @override
  String get faceTestHelloPrompt =>
      'कृपया एक-दो छोटे वाक्यों में मेरा गर्मजोशी से स्वागत करो और बताओ कि मेरी यात्रा में तुम किसमें मदद कर सकती हो।';

  @override
  String get faceTestConnecting => 'कनेक्ट हो रहा है…';

  @override
  String get faceTestEnded => 'सत्र समाप्त हो गया।';

  @override
  String get faceTestUnavailable =>
      'वीडियो चेहरा अभी उपलब्ध नहीं है। कृपया बाद में फिर कोशिश करें।';

  @override
  String get faceTestLimit =>
      'आज के वीडियो चेहरे के सत्र पूरे हो गए। कृपया कल फिर कोशिश करें।';

  @override
  String get faceTestOffline =>
      'कनेक्शन नहीं है। इंटरनेट जाँचें और फिर कोशिश करें।';

  @override
  String guideVoiceNote(String name) {
    return 'ऑनलाइन होने पर $name स्वाभाविक एआई आवाज़ में बोलती है, वरना आपके फ़ोन की आवाज़ में।';
  }

  @override
  String convTalk(String name) {
    return '$name से बात करें';
  }

  @override
  String get convStart => 'बात शुरू करें';

  @override
  String get convEnd => 'बातचीत समाप्त करें';

  @override
  String get convConnecting => 'कनेक्ट हो रहा है…';

  @override
  String get convListening => 'सुन रही हूँ… जब चाहें बोलें।';

  @override
  String convSpeaking(String name) {
    return '$name बोल रही है…';
  }

  @override
  String get convInterrupt => 'बीच में रोकें';

  @override
  String get convEnded => 'बातचीत समाप्त हो गई।';

  @override
  String convUnavailable(String name) {
    return 'अभी $name से बात नहीं हो सकती। कृपया बाद में फिर कोशिश करें।';
  }

  @override
  String get convLimit => 'आज की बातचीत पूरी हो गई। कृपया कल फिर कोशिश करें।';

  @override
  String convMicDenied(String name) {
    return 'TravelBuddy के लिए माइक्रोफ़ोन बंद है। आप $name को लिखकर बता सकते हैं, या फ़ोन की सेटिंग में माइक्रोफ़ोन चालू करें।';
  }

  @override
  String convTypeHint(String name) {
    return '$name को लिखें';
  }

  @override
  String get convSend => 'भेजें';

  @override
  String get convYou => 'आप';

  @override
  String convPrivacy(String name) {
    return '$name एक एआई है। आप जो कहते हैं, वह जवाब के लिए Google के Gemini को जाता है; TravelBuddy के सर्वर को वह नहीं मिलता।';
  }

  @override
  String get walletIntro =>
      'टिकट, पास और बुकिंग, इस फ़ोन पर रखे हुए। बिना इंटरनेट के खुलते हैं।';

  @override
  String get walletAdd => 'टिकट या पास जोड़ें';

  @override
  String get walletEmpty =>
      'यहाँ अभी कुछ नहीं है। साथ रखने के लिए टिकट, पास या बुकिंग की फ़ोटो जोड़ें।';

  @override
  String get walletSectionReady => 'उपयोग के लिए तैयार';

  @override
  String get walletSectionUpcoming => 'आने वाले';

  @override
  String get walletSectionPast => 'उपयोग किए गए या समाप्त';

  @override
  String get walletKindTicket => 'टिकट';

  @override
  String get walletKindPass => 'पास';

  @override
  String get walletKindBooking => 'बुकिंग';

  @override
  String get walletKindDocument => 'दस्तावेज़';

  @override
  String get walletStatusValid => 'मान्य';

  @override
  String get walletStatusUpcoming => 'अभी मान्य नहीं';

  @override
  String get walletStatusExpired => 'समाप्त';

  @override
  String get walletStatusUsed => 'उपयोग किया गया';

  @override
  String walletExpiredBanner(String date) {
    return '$date को समाप्त हुआ। अब मान्य नहीं।';
  }

  @override
  String walletUpcomingBanner(String date) {
    return '$date से मान्य।';
  }

  @override
  String get walletUsedBanner => 'आपने इसे उपयोग किया गया चिह्नित किया है।';

  @override
  String get walletMarkUsed => 'उपयोग किया गया चिह्नित करें';

  @override
  String get walletMarkNotUsed => 'उपयोग नहीं किया गया चिह्नित करें';

  @override
  String get walletEdit => 'बदलें';

  @override
  String get walletEditTitle => 'टिकट या पास';

  @override
  String get walletFieldKind => 'यह क्या है';

  @override
  String get walletFieldTitle => 'नाम';

  @override
  String get walletFieldTitleHint => 'उदाहरण: टोक्यो से क्योटो ट्रेन';

  @override
  String get walletFieldHolder => 'किसके लिए';

  @override
  String get walletFieldHolderHint => 'अगर आपका है तो खाली छोड़ें';

  @override
  String get walletFieldNotes => 'बुकिंग नंबर, सीट, नोट';

  @override
  String get walletDates => 'उपयोग की तारीखें';

  @override
  String get walletDatesNone => 'कोई तारीख नहीं';

  @override
  String get walletDatesChoose => 'तारीखें चुनें';

  @override
  String get walletDatesClear => 'तारीखें हटाएँ';

  @override
  String get walletNeedTitle => 'इसे एक नाम दें।';

  @override
  String get walletPrivacy =>
      'सिर्फ़ इसी फ़ोन पर रहता है। फ़ोटो ठीक वैसी ही रखी जाती है जैसी ली गई थी।';

  @override
  String walletDeleteConfirm(String title) {
    return '$title और उसकी फ़ोटो हटाएँ?';
  }

  @override
  String get walletRecovered =>
      'सहेजे गए कुछ वॉलेट आइटम पढ़े नहीं जा सके और इस फ़ोन पर अलग रखे गए। सूची देखें और जो नहीं हैं उन्हें जोड़ें।';

  @override
  String get walletNoPhoto => 'कोई फ़ोटो नहीं';

  @override
  String get walletPhotoHint =>
      'ज़ूम करने के लिए दो उंगलियों से फैलाएँ। अगर स्कैनर न पढ़ सके तो स्क्रीन की चमक बढ़ाएँ।';

  @override
  String get walletDeleteWaiting =>
      'फ़ोटो अभी सहेजी जा रही है, इसलिए आइटम नहीं हटाया गया। थोड़ी देर में फिर से हटाएँ।';

  @override
  String walletForHolder(String name) {
    return '$name के लिए';
  }

  @override
  String walletDatesFrom(String date) {
    return '$date से';
  }

  @override
  String walletDatesUntil(String date) {
    return '$date तक';
  }

  @override
  String interpIntro(String name) {
    return 'बारी-बारी से, एक बार में एक वाक्य बोलें। $name हर वाक्य दूसरी भाषा में ज़ोर से और स्क्रीन पर कहती हैं।';
  }

  @override
  String get interpYouSpeak => 'आप बोलते हैं';

  @override
  String get interpTheySpeak => 'वे बोलते हैं';

  @override
  String get interpChoose => 'भाषा चुनें';

  @override
  String get interpSwap => 'भाषाएँ बदलें';

  @override
  String get interpSame => 'दो अलग भाषाएँ चुनें।';

  @override
  String get interpStart => 'अनुवाद शुरू करें';

  @override
  String get interpHeard => 'सुना गया';

  @override
  String get interpTranslation => 'अनुवाद';

  @override
  String get interpTypeHint => 'अनुवाद के लिए लिखें';

  @override
  String interpPrivacy(String name) {
    return '$name एक एआई है और गलती कर सकती है: चिकित्सा, कानूनी या सुरक्षा से जुड़े मामलों में किसी विशेषज्ञ से पुष्टि करें। जो कहा जाता है वह अनुवाद के लिए Google के Gemini को जाता है; TravelBuddy का सर्वर उसे प्राप्त नहीं करता।';
  }

  @override
  String get tripFindFlights => 'उड़ानें खोजें';

  @override
  String get tripFindStays => 'ठहरने की जगह खोजें';

  @override
  String get tripHandoffNote =>
      'प्रदाता की अपनी साइट खुलती है। कीमतें, बुकिंग और भुगतान उनके हैं; TravelBuddy बुकिंग का हिस्सा नहीं है।';

  @override
  String get tripHandoffFailed => 'साइट नहीं खुल सकी। कृपया फिर से कोशिश करें।';

  @override
  String get budgetTitle => 'यात्रा बजट';

  @override
  String get budgetOpen => 'बजट';

  @override
  String budgetCardTotal(String amount) {
    return 'बजट: $amount';
  }

  @override
  String get budgetCardNoDates => 'बजट तय: कुल देखने के लिए तारीखें जोड़ें';

  @override
  String get budgetIntro =>
      'आपके अपने अनुमान, एक मुद्रा में। TravelBuddy उन्हें ठीक-ठीक जोड़ता है; बुकिंग साइटों पर कीमतें अलग हो सकती हैं।';

  @override
  String get budgetCurrency => 'मुद्रा';

  @override
  String get budgetFlights => 'उड़ानें, प्रति व्यक्ति';

  @override
  String get budgetStay => 'ठहरना, प्रति रात';

  @override
  String get budgetTransport => 'स्थानीय परिवहन, प्रति व्यक्ति प्रति दिन';

  @override
  String get budgetFood => 'खाना, प्रति व्यक्ति प्रति दिन';

  @override
  String get budgetActivities => 'गतिविधियाँ और टिकट, कुल';

  @override
  String budgetMargin(int percent) {
    return 'अनपेक्षित खर्च के लिए अतिरिक्त: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count व्यक्ति',
      one: '1 व्यक्ति',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रातें',
      one: '1 रात',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'उप-योग';

  @override
  String budgetMarginLine(int percent) {
    return 'अतिरिक्त $percent%';
  }

  @override
  String get budgetTotal => 'कुल';

  @override
  String get budgetNeedDates =>
      'रातें और दिन गिनने के लिए यात्रा की तारीखें जोड़ें।';

  @override
  String get budgetRemove => 'बजट हटाएँ';

  @override
  String get budgetBadAmount => '10,00,00,000 तक पूर्ण संख्याएँ इस्तेमाल करें।';

  @override
  String get convTapToTalk => 'बोलने के लिए टैप करें';

  @override
  String get convTapToTalkHint =>
      'शोर वाली जगहों के लिए: माइक्रोफ़ोन सिर्फ़ «बोलें» और «हो गया» के बीच रिकॉर्ड करता है।';

  @override
  String get convSpeak => 'बोलें';

  @override
  String get convDone => 'हो गया';

  @override
  String get convTapToSpeakStatus => 'तैयार हों तो «बोलें» पर टैप करें।';

  @override
  String get interpShowCard => 'पूरी स्क्रीन पर दिखाएँ';

  @override
  String get privacyTitle => 'आपका डेटा और गोपनीयता';

  @override
  String get privacySubtitle =>
      'इस फ़ोन पर क्या रहता है, क्या बाहर जाता है, और उसे हटाना';

  @override
  String get privacyOnPhone => 'सिर्फ़ इसी फ़ोन पर रखा';

  @override
  String privacyMemories(String name) {
    return '$name क्या याद रखती हैं';
  }

  @override
  String get privacyLeaves =>
      'आपके फ़ोन से क्या बाहर जाता है, सिर्फ़ जब आप इस्तेमाल करें';

  @override
  String privacyLina(String name) {
    return '$name से बात और दुभाषिया: आप जो कहते हैं, वह जवाब या अनुवाद के लिए Google के Gemini को जाता है, साथ में वह भी जो $name आपको जवाब देने के लिए ऐप से पढ़ती है, जैसे कोई यात्रा, टिकट, दवा या जो उसे याद है। TravelBuddy का सर्वर इसे नहीं पाता।';
  }

  @override
  String privacyFace(String name) {
    return '$name का वीडियो चेहरा: सिर्फ़ $name की अपनी आवाज़ Simli को जाती है, जो उनका चेहरा हिलाता है। आपकी आवाज़ नहीं।';
  }

  @override
  String get privacyServer =>
      'TravelBuddy का सर्वर: रोज़ाना इस्तेमाल गिनने के लिए एक रैंडम इंस्टॉल कोड। कोई नाम, यात्रा या शब्द नहीं।';

  @override
  String get privacyBooking =>
      'फ़्लाइट और ठहरने की जगह खोजें: आप जो खोजते हैं (जगहें, तारीखें, यात्रियों की संख्या), वह TravelBuddy के सर्वर से होकर यात्रा प्रदाता Duffel को जाता है; बुकिंग लिंक टैप करने पर यह सीधे उस साइट को जाता है। ऐप में बुक करने पर यात्रियों के नाम, जन्मतिथि, ईमेल और फ़ोन इसी रास्ते से Duffel और एयरलाइन या होटल को जाते हैं। हमारा सर्वर इसमें से कुछ नहीं रखता।';

  @override
  String get privacyNoTracking =>
      'कोई विज्ञापन नहीं, कोई ट्रैकिंग नहीं, कोई विश्लेषण नहीं।';

  @override
  String get privacyPermissions => 'अनुमतियाँ';

  @override
  String get privacyPermissionsText =>
      'माइक्रोफ़ोन, कैमरा, फ़ोटो और सूचनाओं की अनुमति पहली बार ज़रूरत पड़ने पर माँगी जाती है। आप इन्हें कभी भी बदल सकते हैं।';

  @override
  String get privacyOpenSettings => 'फ़ोन की सेटिंग खोलें';

  @override
  String get privacyDelete => 'सब कुछ हटाएँ';

  @override
  String get privacyDeleteText =>
      '«सिर्फ़ इसी फ़ोन पर रखा» के नीचे दी गई हर चीज़, उसकी फ़ोटो, रिमाइंडर और बैकअप कॉपी के साथ हटा देता है। सेटिंग बनी रहती हैं।';

  @override
  String get privacyDeleteConfirm =>
      'इस फ़ोन पर सब कुछ हटाएँ? यह वापस नहीं होगा।';

  @override
  String get privacyDeleted => 'सब कुछ हटा दिया गया।';

  @override
  String get rideTitle => 'सवारी रिकॉर्ड';

  @override
  String get rideSubtitle =>
      'टैक्सी या राइड-हेलिंग कार में बैठने से पहले: उसकी फ़ोटो और नंबर प्लेट, शेयर करने के लिए तैयार।';

  @override
  String get rideAdd => 'सवारी रिकॉर्ड करें';

  @override
  String get rideEmpty =>
      'कोई सवारी रिकॉर्ड नहीं। बैठने से पहले कार की फ़ोटो लें और नंबर प्लेट लिख लें।';

  @override
  String get ridePlate => 'नंबर प्लेट';

  @override
  String get rideCar => 'कार: रंग, मॉडल, कंपनी';

  @override
  String get rideDriver => 'ड्राइवर का नाम, अगर दिखे';

  @override
  String get rideNeedPlate => 'नंबर प्लेट दर्ज करें।';

  @override
  String get rideShare => 'किसी के साथ शेयर करें';

  @override
  String rideShareText(String time, String plate) {
    return '$time पर सवारी: नंबर प्लेट $plate।';
  }

  @override
  String rideShareCar(String car) {
    return 'कार: $car।';
  }

  @override
  String rideShareDriver(String driver) {
    return 'ड्राइवर: $driver।';
  }

  @override
  String rideKept(int days) {
    return 'इस फ़ोन पर $days दिन रखा जाता है, फिर हटा दिया जाता है। सिर्फ़ शेयर पर टैप करने पर ही शेयर होता है।';
  }

  @override
  String get rideDeleteConfirm => 'यह सवारी रिकॉर्ड और उसकी फ़ोटो हटाएँ?';

  @override
  String get meetTitle => 'मिलने की जगह';

  @override
  String get meetHint =>
      'भीड़ वाली जगह पर, बिछड़ जाने पर मिलने की जगह चुनें। ख़त्म होने तक हर बच्चे के कार्ड पर यह दिखती है।';

  @override
  String get meetSet => 'मिलने की जगह तय करें';

  @override
  String get meetChange => 'बदलें';

  @override
  String get meetRemove => 'हटाएँ';

  @override
  String get meetPlace => 'कहाँ मिलना है';

  @override
  String get meetPlaceHint => 'उदाहरण: मुख्य हॉल की बड़ी घड़ी के नीचे';

  @override
  String get meetNote => 'कैसे ढूँढें (वैकल्पिक)';

  @override
  String get meetUntil => 'कब तक दिखेगी';

  @override
  String get meetUntil2h => 'अब से 2 घंटे';

  @override
  String get meetUntil4h => 'अब से 4 घंटे';

  @override
  String get meetUntilToday => 'आज के अंत तक';

  @override
  String get meetUntilTomorrow => 'कल के अंत तक';

  @override
  String get meetNeedPlace => 'बताएँ कि कहाँ मिलना है।';

  @override
  String meetActive(String time) {
    return '$time तक';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'मिलने की जगह: $place';
  }

  @override
  String get costTitle => 'साझा ख़र्च';

  @override
  String get costOpen => 'ख़र्च';

  @override
  String costCardTotal(String amount) {
    return 'ख़र्च हुआ: $amount';
  }

  @override
  String get costIntro =>
      'समूह का ख़र्च, आपके चुने लोगों में बराबर बँटा। TravelBuddy ठीक-ठीक जोड़ता है और दिखाता है कि किसे किसको कितना देना है।';

  @override
  String get costAdd => 'ख़र्च जोड़ें';

  @override
  String get costEmpty => 'अभी कोई ख़र्च नहीं।';

  @override
  String get costTotal => 'कुल ख़र्च';

  @override
  String costOfBudget(String amount) {
    return '$amount के बजट में से';
  }

  @override
  String costSettleIn(String currency) {
    return '$currency में हिसाब';
  }

  @override
  String get costPeople => 'किसने दिया, किसे देना है';

  @override
  String costGetsBack(String amount) {
    return '$amount वापस मिलेंगे';
  }

  @override
  String costOwes(String amount) {
    return '$amount देने हैं';
  }

  @override
  String get costEven => 'बराबर';

  @override
  String get costSettle => 'हिसाब बराबर करने के लिए';

  @override
  String costPays(String from, String to, String amount) {
    return '$from $to को $amount दें';
  }

  @override
  String get costAllSettled => 'सब बराबर हैं।';

  @override
  String get costEditTitle => 'ख़र्च';

  @override
  String get costWhat => 'क्या था';

  @override
  String get costAmount => 'राशि';

  @override
  String costRate(String from, String to) {
    return '$to में 1 $from';
  }

  @override
  String costRateNote(String date) {
    return 'आपके द्वारा $date को डाली गई दर।';
  }

  @override
  String costRateNeeded(String currency) {
    return '$currency की दर डालें।';
  }

  @override
  String get costPaidBy => 'किसने दिया';

  @override
  String get costSplit => 'किनमें बँटेगा';

  @override
  String get costKind => 'प्रकार';

  @override
  String get costKindFlights => 'उड़ानें';

  @override
  String get costKindStay => 'ठहरना';

  @override
  String get costKindTransport => 'यातायात';

  @override
  String get costKindFood => 'खाना';

  @override
  String get costKindActivities => 'गतिविधियाँ';

  @override
  String get costKindOther => 'अन्य';

  @override
  String get costNeedTitle => 'बताएँ कि क्या था।';

  @override
  String get costBadAmount => '12.50 जैसी राशि डालें।';

  @override
  String get costNeedSplit => 'चुनें कि किनमें बँटेगा।';

  @override
  String get costDeleteConfirm => 'यह ख़र्च हटाएँ?';

  @override
  String get costGetsBackShort => 'वापस मिलेगा';

  @override
  String get costOwesShort => 'देना है';

  @override
  String get helpMoreDetails => 'और नंबर';

  @override
  String linaDidChange(String name) {
    return '$name ने यह बदलाव किया।';
  }

  @override
  String get tripPlan => 'योजना';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'कैसे पहुँचें';

  @override
  String planDay(int n) {
    return 'दिन $n';
  }

  @override
  String planNote(String name, String date) {
    return '$name ने $date को खोजा। जगहें, समय और दाम बदल सकते हैं: बुकिंग या जाने से पहले जाँच लें।';
  }

  @override
  String get planSources => 'स्रोत';

  @override
  String get convSearchSuggestions => 'Google के खोज सुझाव';

  @override
  String get planRemove => 'योजना हटाएँ';

  @override
  String get hereTitle => 'आप कहाँ हैं';

  @override
  String get hereSubtitle =>
      'आपकी जगह और नक्शे का लिंक, ड्राइवर को दिखाने या साझा करने के लिए';

  @override
  String hereWithin(int meters) {
    return 'लगभग $meters मी. के भीतर';
  }

  @override
  String hereAt(String time) {
    return '$time पर मिला';
  }

  @override
  String get hereOpenMaps => 'नक्शे में खोलें';

  @override
  String get hereShare => 'साझा करें';

  @override
  String get hereUpdate => 'फिर से खोजें';

  @override
  String get hereOff =>
      'इस फ़ोन पर लोकेशन बंद है। आप कहाँ हैं देखने के लिए इसे चालू करें।';

  @override
  String get hereDenied =>
      'TravelBuddy आपकी लोकेशन इस्तेमाल नहीं कर सकता। फ़ोन की सेटिंग में अनुमति दे सकते हैं।';

  @override
  String get hereFailed =>
      'आपकी लोकेशन नहीं मिली। फिर कोशिश करें, हो सके तो खुली जगह में।';

  @override
  String get hereOpenSettings => 'सेटिंग खोलें';

  @override
  String get hereFinding => 'आप कहाँ हैं, ढूँढ रहे हैं…';

  @override
  String privacyLocation(String name) {
    return 'आप कहाँ हैं: सिर्फ़ जब आप या $name पूछें, आपके सवाल के साथ Google के Gemini को भेजा जाता है; किसी सर्वर पर नहीं रखा जाता।';
  }

  @override
  String convShowLina(String name) {
    return '$name को दिखाएँ';
  }

  @override
  String get convPhotoTake => 'फ़ोटो लें';

  @override
  String get convPhotoChoose => 'फ़ोटो चुनें';

  @override
  String get convPhotoPrompt =>
      'यह फ़ोटो देखकर बताओ इसका मतलब क्या है और मुझे क्या करना चाहिए।';

  @override
  String convPhotoShown(String name) {
    return '$name यह देख रही है';
  }

  @override
  String privacyCamera(String name) {
    return '$name को दिखाई फ़ोटो: सिर्फ़ \'दिखाएँ\' दबाने पर Google के Gemini को भेजी जाती है, कभी रखी नहीं जाती।';
  }

  @override
  String guideVideoFace(String name) {
    return '$name का वीडियो चेहरा';
  }

  @override
  String get guideVideoFaceHint =>
      'बंद होने पर: आवाज़ जल्दी शुरू होती है और कमज़ोर कनेक्शन पर भी साफ़ रहती है।';

  @override
  String get dirTitle => 'रास्ता';

  @override
  String get dirFrom => 'कहाँ से';

  @override
  String get dirTo => 'कहाँ तक';

  @override
  String get dirFromHere => 'आप अभी जहाँ हैं';

  @override
  String get dirModeDriving => 'कार या टैक्सी';

  @override
  String get dirModeWalking => 'पैदल';

  @override
  String get dirModeTransit => 'सार्वजनिक परिवहन';

  @override
  String get dirModeBicycling => 'साइकिल';

  @override
  String get dirShare => 'रास्ता शेयर करें';

  @override
  String dirNote(String name) {
    return '$name की सलाह';
  }

  @override
  String get dirMapsNote =>
      'नक्शा, लाइव ट्रैफ़िक और समय आपके मैप ऐप में खुलते हैं।';

  @override
  String walletShareTip(String name) {
    return 'मेल या फ़ाइलों में रखे टिकट TravelBuddy पर शेयर करें, या कैमरे से $name को दिखाएँ।';
  }

  @override
  String get dirMapByGoogle => 'रास्ता: Google';

  @override
  String dirMinutes(int n) {
    return '$n मिनट';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h घंटे $m मिनट';
  }

  @override
  String get placeDirections => 'रास्ता';

  @override
  String placePhotoBy(String author) {
    return 'फ़ोटो: $author';
  }

  @override
  String get placePhotosGoogle => 'फ़ोटो और जानकारी: Google Maps';

  @override
  String privacyMaps(String name) {
    return '$name जो जगहें और रास्ते दिखाती है: जगह का नाम या रास्ते के दोनों सिरे हमारे सर्वर से Google Maps को जाते हैं, और Google की फ़ोटो और नक्शा Google से आते हैं; कुछ भी रखा नहीं जाता।';
  }

  @override
  String get extraTraffic => 'ट्रैफ़िक पुलिस';

  @override
  String get extraTourist => 'पर्यटक सहायता';

  @override
  String get extraNonEmergency => 'पुलिस, आपात नहीं';

  @override
  String get extraMunicipal => 'स्थानीय पुलिस';

  @override
  String get extraCoastGuard => 'तटरक्षक';

  @override
  String get extraSea => 'समुद्र में बचाव';

  @override
  String get extraMountain => 'पहाड़ पर बचाव';

  @override
  String get extraSearchRescue => 'खोज और बचाव';

  @override
  String get extraCivil => 'नागरिक सुरक्षा';

  @override
  String get extraGas => 'गैस रिसाव';

  @override
  String get extraElectricity => 'बिजली गुल';

  @override
  String get extraWater => 'पानी की आपात स्थिति';

  @override
  String get extraPoison => 'ज़हर नियंत्रण';

  @override
  String get extraRoad => 'सड़क सहायता';

  @override
  String get extraChildren => 'बाल हेल्पलाइन';

  @override
  String get extraCrisis => 'संकट हेल्पलाइन';

  @override
  String get extraViolence => 'घरेलू हिंसा';

  @override
  String get extraDoctor => 'डॉक्टर, आपात नहीं';

  @override
  String get extraForest => 'जंगल की आग';

  @override
  String get extraDeaf => 'बधिर कॉल करने वालों के लिए टेक्स्ट या एसएमएस';

  @override
  String get extraMobile => 'मोबाइल फ़ोन से';

  @override
  String get extraSourceEnglish => 'स्रोत से और, अंग्रेज़ी में';

  @override
  String talkLimitNext(String time) {
    return 'आज की बातचीत खत्म हो गई। नई बातचीत $time से शुरू होगी।';
  }

  @override
  String get talkLimitStill => 'ये बिना बातचीत के, ऑफ़लाइन भी काम करते हैं:';

  @override
  String get talkLimitHelp => 'आपातकालीन नंबर';

  @override
  String get talkLimitWallet => 'आपके टिकट और दस्तावेज़';

  @override
  String get talkLimitToday => 'आज की योजना';

  @override
  String convLeft(int count) {
    return 'आज बची बातचीत: $count';
  }

  @override
  String get extraAdvice => 'आपातकालीन सलाह लाइन';

  @override
  String helpDialKeypad(String number) {
    return '$number कॉपी हो गया। iPhone पर # या * वाले नंबर केवल कीपैड से डायल होते हैं: फ़ोन ऐप खोलें, पेस्ट करें और कॉल करें।';
  }

  @override
  String get extraFreeCall => 'मुफ़्त कॉल';

  @override
  String get extraPaidCall => 'कॉल शुल्क लगता है';

  @override
  String get photoCameraOff =>
      'TravelBuddy के लिए कैमरा बंद है। इसके बजाय कोई फ़ोटो चुनें, या फ़ोन की सेटिंग में कैमरे की अनुमति दें।';

  @override
  String get photoLibraryOff =>
      'TravelBuddy आपकी फ़ोटो नहीं देख सकता। इसके बजाय फ़ोटो लें, या फ़ोन की सेटिंग में फ़ोटो की अनुमति दें।';

  @override
  String get walletPhotoAdd => 'इसकी फ़ोटो जोड़ें';

  @override
  String get walletSectionDetails => 'विवरण';

  @override
  String get medYourPlans => 'आपकी दवाएँ';

  @override
  String get flightsTitle => 'उड़ानें';

  @override
  String get flightsFrom => 'कहाँ से';

  @override
  String get flightsTo => 'कहाँ तक';

  @override
  String get flightsChoosePlace => 'कोई हवाई अड्डा या शहर चुनें';

  @override
  String get flightsPlaceHint => 'शहर या हवाई अड्डा';

  @override
  String get flightsPlaceNone => 'इस नाम का कोई हवाई अड्डा या शहर नहीं है।';

  @override
  String get flightsSwap => 'कहाँ से और कहाँ तक बदलें';

  @override
  String get flightsDates => 'तारीखें';

  @override
  String get flightsDepart => 'प्रस्थान';

  @override
  String get flightsReturn => 'वापसी';

  @override
  String get flightsOneWay => 'एकतरफ़ा करें';

  @override
  String get flightsAddReturn => 'वापसी की उड़ान जोड़ें';

  @override
  String get flightsWho => 'यात्री';

  @override
  String get flightsAdults => 'वयस्क';

  @override
  String flightsChildAge(int number) {
    return 'बच्चे $number की उम्र';
  }

  @override
  String get flightsAddChild => 'बच्चा जोड़ें';

  @override
  String get flightsRemoveChild => 'इस बच्चे को हटाएँ';

  @override
  String get flightsCabin => 'केबिन';

  @override
  String get flightsCabinEconomy => 'इकोनॉमी';

  @override
  String get flightsCabinPremium => 'प्रीमियम इकोनॉमी';

  @override
  String get flightsCabinBusiness => 'बिज़नेस';

  @override
  String get flightsCabinFirst => 'फ़र्स्ट';

  @override
  String get flightsNonstop => 'केवल नॉनस्टॉप';

  @override
  String get flightsSearch => 'उड़ानें खोजें';

  @override
  String get flightsNeedPlaces => 'चुनें कि आप कहाँ से कहाँ उड़ रहे हैं।';

  @override
  String get flightsPaidToProvider =>
      'किराए सीधे एयरलाइनों से आते हैं, टैक्स और शुल्क सहित। भुगतान हमारे बुकिंग पार्टनर के ज़रिए एयरलाइन को जाता है।';

  @override
  String get flightsSearching => 'एयरलाइनों से किराए पूछे जा रहे हैं…';

  @override
  String get flightsNone => 'कोई उड़ान मेल नहीं खाती।';

  @override
  String get flightsNoneHint =>
      'दूसरी तारीखें या पास का हवाई अड्डा आज़माएँ, या स्टॉप की अनुमति दें।';

  @override
  String get flightsSortCheapest => 'सबसे सस्ती';

  @override
  String get flightsSortFastest => 'सबसे तेज़';

  @override
  String get flightsSortEarliest => 'सबसे पहले';

  @override
  String get flightsNonstopLabel => 'नॉनस्टॉप';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टॉप',
      one: '1 स्टॉप',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count यात्री',
      one: '1 यात्री',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चेक-इन बैग',
      one: '1 चेक-इन बैग',
      zero: 'कोई चेक-इन बैग नहीं',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count केबिन बैग',
      one: '1 केबिन बैग',
      zero: 'कोई केबिन बैग नहीं',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'रिफ़ंड योग्य';

  @override
  String get flightsNotRefundable => 'रिफ़ंड योग्य नहीं';

  @override
  String get flightsTotalIncluded => 'सभी के लिए कुल, टैक्स और शुल्क सहित';

  @override
  String get flightsTestMode =>
      'टेस्ट मोड: प्रदाता की टेस्ट एयरलाइन के नमूना किराए। असल में कुछ भी बुक या चार्ज नहीं होता।';

  @override
  String get flightsOff =>
      'TravelBuddy में उड़ान खोज अभी उपलब्ध नहीं है। Google Flights पर ये तारीखें तैयार हैं।';

  @override
  String get flightsLimit =>
      'आज की उड़ान खोजें पूरी हो गईं। कल फिर कोशिश करें।';

  @override
  String get flightsOffline =>
      'एयरलाइनें जवाब नहीं दे रहीं। कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get flightsRetry => 'फिर कोशिश करें';

  @override
  String get flightsOpenGoogle => 'Google Flights खोलें';

  @override
  String get flightsOfferGone =>
      'यह किराया अब उपलब्ध नहीं है। मौजूदा किरायों के लिए फिर खोजें।';

  @override
  String get flightsRefused =>
      'एयरलाइन ने ये विवरण स्वीकार नहीं किए। नाम और जन्मतिथि जाँचें।';

  @override
  String get flightsUnconfirmed =>
      'एयरलाइन का जवाब नहीं पहुँचा। फिर कोशिश करने से पहले ईमेल में पुष्टि देख लें।';

  @override
  String get flightsBookingOff =>
      'TravelBuddy में बुकिंग जल्द शुरू होगी। तब तक यह किराया एयरलाइन या Google Flights पर बुक करें।';

  @override
  String get flightsSearchAgain => 'फिर खोजें';

  @override
  String get flightsReview => 'जाँचें और बुक करें';

  @override
  String get flightsTotalToPay => 'कुल भुगतान';

  @override
  String flightsTaxIncluded(String amount) {
    return '$amount टैक्स और शुल्क सहित';
  }

  @override
  String get flightsCheckingPrice => 'एयरलाइन से किराया जाँचा जा रहा है…';

  @override
  String flightsPriceChecked(String time) {
    return '$time पर एयरलाइन से किराया जाँचा गया';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'किराया $was से बदलकर $now हो गया। बुक करने से पहले जाँच लें।';
  }

  @override
  String get flightsOutbound => 'जाने की उड़ान';

  @override
  String flightsLayover(String time, String place) {
    return '$place में विमान बदलने के लिए $time';
  }

  @override
  String flightsOperatedBy(String airline) {
    return '$airline द्वारा संचालित';
  }

  @override
  String get flightsRules => 'बैग और नियम';

  @override
  String get flightsChanges => 'बदलाव';

  @override
  String get flightsRefunds => 'रिफ़ंड';

  @override
  String get flightsRuleYes => 'अनुमति है';

  @override
  String flightsRuleFee(String amount) {
    return 'अनुमति है, शुल्क $amount';
  }

  @override
  String get flightsRuleNo => 'अनुमति नहीं';

  @override
  String get flightsRuleAsk => 'एयरलाइन से पूछें';

  @override
  String flightsTraveler(int number) {
    return 'यात्री $number';
  }

  @override
  String get flightsAdult => 'वयस्क';

  @override
  String get flightsChild => 'बच्चा';

  @override
  String get flightsNamesAsPassport => 'नाम ठीक वैसे ही जैसे पासपोर्ट पर हैं।';

  @override
  String get flightsTitleField => 'संबोधन';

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
  String get flightsGivenNames => 'दिए गए नाम';

  @override
  String get flightsFamilyName => 'उपनाम';

  @override
  String get flightsBornOn => 'जन्मतिथि';

  @override
  String get flightsSex => 'लिंग, जैसा पासपोर्ट पर है';

  @override
  String get flightsFemale => 'महिला';

  @override
  String get flightsMale => 'पुरुष';

  @override
  String get flightsContact => 'एयरलाइन के लिए संपर्क';

  @override
  String get flightsContactHint =>
      'एयरलाइन समय-सारिणी के बदलाव और देरी की जानकारी यहाँ भेजती है।';

  @override
  String get flightsEmail => 'ईमेल';

  @override
  String get flightsPhone => 'देश कोड सहित मोबाइल नंबर';

  @override
  String get flightsAccept =>
      'मैंने नाम जाँच लिए हैं और एयरलाइन की परिवहन शर्तें स्वीकार करता/करती हूँ।';

  @override
  String get flightsConditions => 'एयरलाइन की परिवहन शर्तें';

  @override
  String get flightsMissing => 'बुक करने के लिए हर यात्री का विवरण भरें।';

  @override
  String get flightsBadEmail => 'मान्य ईमेल पता डालें।';

  @override
  String get flightsBadPhone => '+ और देश कोड के साथ मोबाइल नंबर डालें।';

  @override
  String get flightsAcceptFirst =>
      'एयरलाइन की शर्तें स्वीकार करने के लिए बॉक्स पर टिक करें।';

  @override
  String flightsBook(String amount) {
    return '$amount में बुक करें';
  }

  @override
  String get flightsBooking => 'एयरलाइन से बुक किया जा रहा है…';

  @override
  String get flightsBooked => 'आपकी बुकिंग हो गई';

  @override
  String get flightsReference => 'बुकिंग संदर्भ';

  @override
  String flightsReferenceHint(String airline) {
    return '$airline के साथ चेक-इन और बुकिंग प्रबंधन के लिए इसका इस्तेमाल करें।';
  }

  @override
  String get flightsCopy => 'बुकिंग संदर्भ कॉपी करें';

  @override
  String get flightsCopied => 'बुकिंग संदर्भ कॉपी हो गया';

  @override
  String get flightsTotalPaid => 'कुल भुगतान किया';

  @override
  String get flightsSavedWallet =>
      'बुकिंग संदर्भ के साथ आपके Wallet में सहेजा गया।';

  @override
  String get flightsDone => 'हो गया';

  @override
  String flightsWalletTitle(String from, String to) {
    return '$from से $to की उड़ान';
  }

  @override
  String get flightsTestBooking => 'टेस्ट बुकिंग: असली टिकट नहीं।';

  @override
  String flightsHours(int h) {
    return '$h घंटे';
  }

  @override
  String get travelerChild => '18 साल से कम उम्र का बच्चा';

  @override
  String get travelerChildAge => 'आज की उम्र';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age साल',
      one: '1 साल',
      zero: '1 साल से कम',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age साल';
  }

  @override
  String get staysTitle => 'होटल';

  @override
  String get staysWhere => 'कहाँ ठहरें';

  @override
  String get staysChoosePlace => 'शहर या इलाका चुनें';

  @override
  String get staysSearch => 'होटल खोजें';

  @override
  String get staysNeedPlace => 'चुनें कि आप कहाँ ठहरना चाहते हैं।';

  @override
  String get staysTooLong =>
      'एक ठहराव ज़्यादा से ज़्यादा 30 रातों का हो सकता है।';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रातें',
      one: '1 रात',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमरे',
      one: '1 कमरा',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'कमरे';

  @override
  String get staysPaidToProvider =>
      'कीमतें सीधे होटलों से आती हैं, पूरे ठहराव के लिए। भुगतान हमारे बुकिंग पार्टनर के ज़रिए होटल को जाता है।';

  @override
  String get staysSearching => 'होटलों से कीमतें पूछी जा रही हैं…';

  @override
  String get staysTestMode =>
      'टेस्ट मोड: प्रदाता के टेस्ट सिस्टम के नमूना होटल। असल में कुछ बुक या चार्ज नहीं होता।';

  @override
  String get staysSortRating => 'सबसे अच्छी रेटिंग';

  @override
  String get staysNone =>
      'इन तारीखों के लिए यहाँ कोई होटल नहीं मिला। दूसरी तारीखें या पास का इलाका आज़माएँ।';

  @override
  String get staysOpenBookingCom => 'Booking.com खोलें';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights रातों का कुल, टैक्स सहित',
      one: '1 रात का कुल, टैक्स सहित',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount होटल में';
  }

  @override
  String staysStars(int count) {
    return '$count-स्टार होटल';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाएँ',
      one: '1 समीक्षा',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'कमरा चुनें';

  @override
  String staysCheckInAfter(String time) {
    return 'चेक-इन $time से';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'चेक-आउट $time तक';
  }

  @override
  String get staysNoRooms =>
      'इन तारीखों के लिए कोई कमरा नहीं बचा। दूसरी तारीखें या दूसरा होटल आज़माएँ।';

  @override
  String get staysRoom => 'कमरा';

  @override
  String get staysLocalTimes => 'समय आपके फ़ोन के टाइम ज़ोन में है।';

  @override
  String get staysRoomOnly => 'सिर्फ़ कमरा';

  @override
  String get staysBreakfast => 'नाश्ता शामिल';

  @override
  String get staysHalfBoard => 'नाश्ता और रात का खाना शामिल';

  @override
  String get staysFullBoard => 'सभी भोजन शामिल';

  @override
  String get staysAllInclusive => 'सब कुछ शामिल';

  @override
  String staysFreeCancelUntil(String when) {
    return '$when तक मुफ़्त रद्दीकरण';
  }

  @override
  String get staysPartRefund => 'आंशिक रूप से वापसी योग्य';

  @override
  String get staysNoRefund => 'वापसी योग्य नहीं';

  @override
  String get staysPayAtHotel => 'होटल में भुगतान';

  @override
  String get staysChoose => 'यह कमरा चुनें';

  @override
  String get staysYourStay => 'आपका ठहराव';

  @override
  String get staysCancellation => 'रद्दीकरण';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$when से पहले रद्द करने पर $amount वापस';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'ऊपर से $amount होटल में देना होगा (जैसे सिटी टैक्स)';
  }

  @override
  String get staysChecking => 'होटल से कीमत जाँची जा रही है…';

  @override
  String staysChecked(String time) {
    return '$time बजे होटल से कीमत जाँची गई';
  }

  @override
  String get staysBookingSoon =>
      'TravelBuddy में बुकिंग जल्द शुरू होगी। तब तक यह कमरा Booking.com पर बुक करें; आपकी तारीखें और मेहमान भरे हुए हैं।';

  @override
  String get staysPayAtHotelNote =>
      'इस दर का भुगतान होटल में होता है, इसलिए बुकिंग होटल से होती है: Booking.com पर आपकी तारीखें और मेहमान भरे हुए हैं।';

  @override
  String get staysLeadGuest => 'मेहमान';

  @override
  String get staysLeadGuestHint =>
      'कमरा इसी नाम पर बुक होगा। चेक-इन के लिए इसी नाम का पहचान पत्र लाएँ।';

  @override
  String get staysRequests => 'होटल से अनुरोध (वैकल्पिक)';

  @override
  String get staysRequestsHint =>
      'जैसे शांत कमरा या देर से पहुँचना। स्वास्थ्य की जानकारी न लिखें।';

  @override
  String get staysAccept =>
      'मैंने नाम और तारीखें जाँच ली हैं और होटल की रद्दीकरण शर्तें स्वीकार करता/करती हूँ।';

  @override
  String get staysAcceptFirst =>
      'नाम, तारीखें और रद्दीकरण शर्तें पक्की करने के लिए बॉक्स पर टिक करें।';

  @override
  String get staysOtherRooms => 'दूसरे कमरे';

  @override
  String get staysBooking => 'होटल से बुकिंग हो रही है…';

  @override
  String get staysReferenceHint =>
      'चेक-इन पर इसे दिखाएँ और होटल के साथ बुकिंग संभालने में इसका इस्तेमाल करें।';

  @override
  String get staysTestBooking => 'टेस्ट बुकिंग: असली आरक्षण नहीं।';

  @override
  String get planNone => 'इस यात्रा की कोई योजना नहीं है';

  @override
  String planNoneBody(String name) {
    return '$name से योजना बनाने को कहें: उसकी योजना, स्रोतों के साथ, यहाँ दिखेगी।';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'आप $to को $amount दें';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from आपको $amount दें';
  }

  @override
  String get hereTypeLabel => 'या लिखें कि आप कहाँ हैं';

  @override
  String get hereTypeHint => 'सड़क, स्टेशन या कोई पहचान की जगह, शहर के साथ';

  @override
  String get hereTypeUse => 'यह जगह इस्तेमाल करें';

  @override
  String hereTypedNote(String name) {
    return 'यह जगह आपने लिखी है। फ़ोन की लोकेशन की अनुमति मिलने तक $name इसी का इस्तेमाल करती है।';
  }

  @override
  String get hereTypeAgain => 'दूसरी जगह लिखें';

  @override
  String get tripDraftRestored =>
      'TravelBuddy बंद होते समय आप यह यात्रा जोड़ रहे थे। आपने जो कुछ भरा था, सब यहीं है।';

  @override
  String get tripDraftStartOver => 'फिर से शुरू करें';

  @override
  String get rideIdPhoto => 'ड्राइवर का पहचान पत्र (वैकल्पिक)';

  @override
  String get rideIdPhotoNote =>
      'जहाँ ड्राइवर पहचान पत्र दिखाते हैं, उसकी फ़ोटो कभी गाड़ी ढूँढनी पड़े तो काम आती है।';

  @override
  String get ridePlace => 'आप कहाँ बैठे (वैकल्पिक)';

  @override
  String rideSharePlace(String place) {
    return 'यहाँ से बैठे: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name को आपकी मंज़ूरी चाहिए';
  }

  @override
  String get tapConfirm => 'पुष्टि करें';

  @override
  String get tapNotNow => 'अभी नहीं';

  @override
  String get tapRemember => 'यह याद रखें';

  @override
  String get tapForgetAll => 'याद रखी हर बात भूल जाएँ';

  @override
  String get tapAddTraveler => 'यात्रा में यात्री जोड़ें';

  @override
  String get tapDeleteTrip => 'यह यात्रा हटाएँ';

  @override
  String get tapSaveWallet => 'वॉलेट में सहेजें';

  @override
  String get tapMarkUsed => 'इस्तेमाल हुआ चिह्नित करें';

  @override
  String get tapMarkNotUsed => 'इस्तेमाल नहीं हुआ चिह्नित करें';

  @override
  String get tapDeleteWallet => 'वॉलेट से हटाएँ';

  @override
  String get tapSaveChildCard => 'बच्चे का कार्ड सहेजें';

  @override
  String get tapDeleteChildCard => 'बच्चे का कार्ड हटाएँ';

  @override
  String get tapConfirmMedicine => 'दवा की पुष्टि करें और रिमाइंडर चालू करें';

  @override
  String get tapDeleteMedicine => 'दवा और उसका इतिहास हटाएँ';

  @override
  String get tapRecordDose => 'खुराक दर्ज करें';

  @override
  String get tapMedicineNames =>
      'रिमाइंडर में दवा के नाम दिखाने का तरीका बदलें';

  @override
  String get tapSetting => 'एक सेटिंग बदलें';

  @override
  String get tapDeleteAll => 'इस फ़ोन पर सब कुछ हटाएँ';

  @override
  String get tapDiscardSetAside => 'रिकवरी के बाद रखी कॉपी हटाएँ';

  @override
  String get tapGoAhead => 'आगे बढ़ें';

  @override
  String get lostTitle => 'बटुआ या कार्ड खो गए';

  @override
  String get lostSubtitle => 'शांत कदम, क्रम से';

  @override
  String get lostIntro => 'एक बार में एक कदम। कदम पूरा होने पर उसे टैप करें।';

  @override
  String get lostDanger =>
      'ख़तरे में हैं या चोट लगी है? पहले आपातकालीन नंबर पर कॉल करें।';

  @override
  String get lostEmergencyNumbers => 'आपातकालीन नंबर';

  @override
  String get lostFindPolice => 'सबसे पास का पुलिस स्टेशन';

  @override
  String get lostStepSearch =>
      'अपने बैग और जेबें देखें, फिर याद करें कि आख़िरी बार कहाँ भुगतान किया था। अगर दुकान या टैक्सी थी, तो उन्हें फ़ोन करें।';

  @override
  String get lostStepBlock =>
      'अपने कार्ड अभी ब्लॉक करें, भले ही बटुआ मिल सकता हो: अपने बैंक के ऐप में, या उसकी वेबसाइट पर दिए फ़ोन नंबर से।';

  @override
  String get lostStepPolice =>
      'सबसे पास के पुलिस स्टेशन में रिपोर्ट करें और रिपोर्ट नंबर लें: बैंक और बीमा कंपनियाँ इसे माँगती हैं।';

  @override
  String get lostStepPassport =>
      'अगर उसमें आपका पासपोर्ट या पहचान पत्र था, तो नया बनवाने के लिए अपने देश के दूतावास या वाणिज्य दूतावास से संपर्क करें।';

  @override
  String get lostStepWallet =>
      'वॉलेट में आपके टिकट, पास और बुकिंग अब भी इस फ़ोन पर हैं।';

  @override
  String get tapKeepsPhoto =>
      'आपने जो फ़ोटो दिखाई, वह मूल के रूप में रखी जाती है।';

  @override
  String get staysWho => 'मेहमान';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मेहमान',
      one: '1 मेहमान',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'बुक करने के लिए मेहमान का नाम भरें।';

  @override
  String get privacyExport => 'मेरा डेटा निर्यात करें';

  @override
  String privacyExportText(String name) {
    return 'आपकी यात्राओं, सहयात्रियों, वॉलेट, बच्चों के कार्ड, सवारियों, दवाओं और $name को जो याद है, उनकी तस्वीरों के साथ एक फ़ाइल। इसे कहाँ सहेजना या भेजना है, यह आप चुनते हैं; TravelBuddy इसे कहीं नहीं भेजता।';
  }

  @override
  String get privacyExportSubject => 'मेरा TravelBuddy डेटा';

  @override
  String get privacyExportFailed => 'फ़ाइल नहीं बन सकी। फिर से कोशिश करें।';

  @override
  String get familyTitle => 'परिवार की ज़रूरतें';

  @override
  String get familySubtitle => 'पास में शौचालय, बेबी चेंजिंग और नर्सिंग रूम';

  @override
  String get familyIntro =>
      'हर बटन आपके मैप ऐप में आपके पास की जगहें खोलता है। खुलने का समय, पहुँच और समीक्षाएँ वैसी ही हैं जैसी मैप ऐप दिखाता है; वहीं जाँच लें।';

  @override
  String get familyOpensMaps => 'पास में मैप ऐप खोलता है';

  @override
  String get familyToilets => 'शौचालय';

  @override
  String get familyChanging => 'बेबी चेंजिंग रूम';

  @override
  String get familyNursing => 'नर्सिंग रूम';

  @override
  String get familyPharmacy => 'दवा की दुकान';

  @override
  String get familyPlayground => 'खेल का मैदान';

  @override
  String get familyFood => 'परिवार के साथ खाने की जगहें';

  @override
  String familyStroller(String name) {
    return 'स्ट्रोलर के साथ: $name से रास्ता पूछें। वह केवल सीढ़ियों वाले स्टेशन या रास्ते के बारे में बताती है, और जब स्रोत में लिफ़्ट की जानकारी न हो तो \"पता नहीं\" कहती है।';
  }

  @override
  String familyFares(String name) {
    return 'बच्चों का किराया और मुफ़्त उम्र ऑपरेटर के अनुसार अलग होती है। जब तक $name स्रोत न दिखाए, वह बच्चों के किराये को अनुमान बताती है।';
  }

  @override
  String get walletCancelBooking => 'बुकिंग रद्द करें';

  @override
  String get walletCancelTitle => 'यह बुकिंग रद्द करें?';

  @override
  String walletCancelRefund(String amount) {
    return 'एयरलाइन $amount लौटाती है।';
  }

  @override
  String get walletCancelNoRefund => 'इस किराये पर कोई रिफ़ंड नहीं है।';

  @override
  String get walletCancelRefundUnknown =>
      'एयरलाइन ने नहीं बताया कि कितना रिफ़ंड होगा।';

  @override
  String get walletCancelToPayment =>
      'पैसा उसी तरीके में लौटेगा जिससे बुकिंग का भुगतान हुआ था।';

  @override
  String get walletCancelToVoucher =>
      'यह पैसे के बजाय एयरलाइन वाउचर के रूप में मिलेगा।';

  @override
  String get walletCancelCredits =>
      'एयरलाइन बाद की उड़ान के लिए क्रेडिट भी देती है।';

  @override
  String walletCancelUntil(String time) {
    return 'ये शर्तें $time तक मान्य हैं।';
  }

  @override
  String get walletCancelTest =>
      'टेस्ट बुकिंग: किसी ने भुगतान नहीं किया, इसलिए कोई पैसा नहीं हिलता।';

  @override
  String get walletCancelKeep => 'बुकिंग रखें';

  @override
  String get walletCancelled => 'बुकिंग रद्द हो गई।';

  @override
  String walletCancelledNote(String amount) {
    return 'एयरलाइन के साथ रद्द। रिफ़ंड: $amount';
  }

  @override
  String get walletStatusCancelled => 'रद्द';

  @override
  String walletCancelledBanner(String date) {
    return '$date को एयरलाइन के साथ रद्द किया गया।';
  }

  @override
  String get walletCancelNotYours =>
      'यह बुकिंग दूसरे फ़ोन से की गई थी। रेफ़रेंस के साथ एयरलाइन से रद्द कराएँ।';

  @override
  String get walletCancelRefused =>
      'एयरलाइन इसे यहाँ रद्द नहीं कर सकती। रेफ़रेंस के साथ एयरलाइन से संपर्क करें।';

  @override
  String get walletCancelExpired =>
      'वे शर्तें ख़त्म हो गईं। मौजूदा शर्तें फिर से माँगें।';

  @override
  String get walletCancelOffline =>
      'एयरलाइन से कोई जवाब नहीं। कुछ भी रद्द नहीं हुआ; फिर से कोशिश करें।';

  @override
  String get walletCancelUnconfirmed =>
      'जवाब रास्ते में खो गया। दोबारा कोशिश करने से पहले अपना ईमेल देखें: बुकिंग शायद रद्द हो चुकी है।';

  @override
  String get walletCancelLimit =>
      'इस फ़ोन ने आज बहुत बार पूछा है। कल फिर कोशिश करें।';

  @override
  String get walletCancelOff =>
      'TravelBuddy में रद्द करना अभी उपलब्ध नहीं है। रेफ़रेंस के साथ एयरलाइन से संपर्क करें।';

  @override
  String get checkInTitle => 'चेक-इन';

  @override
  String get checkInSubtitle =>
      'समय पर चेक-इन न करने पर किसी भरोसेमंद व्यक्ति को ईमेल जाता है';

  @override
  String get checkInIntro =>
      'अकेले कहीं जा रहे हैं? एक समय तय करें। उसके कुछ देर बाद तक चेक-इन न करने पर आपके संपर्क को आपकी योजना और, आप चाहें तो, आपकी जगह के साथ एक ईमेल जाता है। इसे TravelBuddy सर्वर भेजता है, इसलिए फ़ोन बंद या खो जाने पर भी यह काम करता है।';

  @override
  String get checkInOff =>
      'चेक-इन अलर्ट अभी चालू नहीं हैं। चालू होने पर आप यहाँ एक सेट कर सकेंगे।';

  @override
  String get checkInWho => 'किसे बताया जाए';

  @override
  String get checkInYourName => 'आपका नाम, जैसे वे आपको जानते हैं';

  @override
  String get checkInContactName => 'उनका नाम';

  @override
  String get checkInContactEmail => 'उनका ईमेल';

  @override
  String get checkInNameInvalid => 'केवल अक्षर इस्तेमाल करें।';

  @override
  String get checkInEmailInvalid => 'ईमेल पता दर्ज करें।';

  @override
  String get checkInAsk => 'पुष्टि करने को कहें';

  @override
  String checkInAsked(String contact) {
    return 'हमने $contact को एक लिंक ईमेल किया है। उसमें Confirm दबाने के बाद आप शुरू कर सकते हैं।';
  }

  @override
  String get checkInRecheck => 'फिर से जाँचें';

  @override
  String checkInConfirmed(String contact) {
    return '$contact ने अपने पते की पुष्टि कर दी है।';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact ने TravelBuddy के ईमेल बंद कर दिए हैं। किसी और को चुनें।';
  }

  @override
  String get checkInWhen => 'आप कब चेक-इन करेंगे?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours घंटे';
  }

  @override
  String get checkInPickTime => 'समय चुनें';

  @override
  String checkInDueText(String time) {
    return '$time तक चेक-इन करें';
  }

  @override
  String get checkInTimeInvalid =>
      'अभी से 5 मिनट और 24 घंटे के बीच का समय चुनें।';

  @override
  String get checkInGrace => 'इतनी देर बाद ईमेल भेजें';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'उस समय के $minutes मिनट बाद तक चेक-इन न करने पर $contact को एक ईमेल जाएगा।';
  }

  @override
  String get checkInPlan => 'आपकी योजना (वैकल्पिक)';

  @override
  String get checkInPlanHint => 'आप कहाँ जा रहे हैं और कैसे लौटेंगे';

  @override
  String get checkInShare => 'मेरी जगह शामिल करें';

  @override
  String get checkInShareText =>
      'सिर्फ़ चेक-इन छूटने पर भेजी जाती है: आपकी आख़िरी ज्ञात जगह, उसके समय और सटीकता के साथ।';

  @override
  String get checkInStart => 'चेक-इन शुरू करें';

  @override
  String get checkInChannels => 'उन्हें कैसे बताया जाएगा';

  @override
  String checkInChannelEmail(String contact) {
    return '$contact को ईमेल';
  }

  @override
  String get checkInChannelEmailAny => 'ईमेल';

  @override
  String get checkInChannelSms => 'टेक्स्ट मैसेज (SMS)';

  @override
  String get checkInChannelApp => 'उनके TravelBuddy ऐप में सूचना';

  @override
  String get checkInReady => 'तैयार';

  @override
  String get checkInNotAvailable => 'अभी उपलब्ध नहीं';

  @override
  String checkInSentAt(String time) {
    return '$time पर भेजा गया';
  }

  @override
  String get checkInNotSent => 'भेजा नहीं जा सका';

  @override
  String get checkInBy => 'चेक-इन की समय-सीमा';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return '$hours घंटे $minutes मिनट बाकी';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return '$minutes मिनट बाकी';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'चेक-इन न करने पर $contact को $time पर ईमेल जाएगा।';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'चेक-इन का समय निकल गया। अभी चेक-इन करें, वरना $contact को $time पर ईमेल जाएगा।';
  }

  @override
  String get checkInSafe => 'मैं सुरक्षित हूँ: समाप्त करें';

  @override
  String get checkInExtend => '30 मिनट बढ़ाएँ';

  @override
  String get checkInEnded => 'चेक-इन समाप्त। कुछ नहीं भेजा गया।';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'चेक-इन समाप्त। $contact को बताएँ कि आप सुरक्षित हैं।';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'आपका चेक-इन छूट गया। $contact को $time पर ईमेल भेजा गया।';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'आपका चेक-इन छूट गया, लेकिन $contact को ईमेल नहीं भेजा जा सका। मदद चाहिए तो स्थानीय आपातकालीन नंबर पर कॉल करें।';
  }

  @override
  String checkInLastHeard(String time) {
    return 'सर्वर को इस फ़ोन से आख़िरी बार $time पर संपर्क मिला।';
  }

  @override
  String get checkInReminders =>
      'यह फ़ोन चेक-इन के समय से पहले आपको याद दिलाएगा।';

  @override
  String get checkInRemindersOff =>
      'सूचनाएँ बंद हैं, इसलिए यह फ़ोन याद नहीं दिलाएगा। समय पर नज़र रखें।';

  @override
  String get checkInNoLocation =>
      'आपकी जगह पढ़ी नहीं जा सकी, इसलिए शामिल नहीं की गई।';

  @override
  String get checkInReminderTitle => 'चेक-इन का समय';

  @override
  String checkInReminderSoonTitle(String time) {
    return '$time तक चेक-इन करें';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'TravelBuddy खोलें और \'मैं सुरक्षित हूँ\' दबाएँ, वरना $contact को $time पर ईमेल जाएगा।';
  }

  @override
  String get checkInChannelName => 'चेक-इन रिमाइंडर';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact ने अभी पुष्टि नहीं की है। उनसे ईमेल खोलकर Confirm दबाने को कहें।';
  }

  @override
  String get checkInTroubleGone =>
      'सर्वर पर यह चेक-इन अब नहीं है। यह समाप्त हो चुका है।';

  @override
  String get checkInTroubleLimit =>
      'इस फ़ोन की आज की सीमा पूरी हो गई। कल फिर कोशिश करें।';

  @override
  String get checkInTroubleOffline =>
      'कनेक्शन नहीं है। कुछ नहीं बदला: ऑनलाइन होने पर फिर कोशिश करें।';

  @override
  String get checkInTroubleBusy =>
      'सर्वर व्यस्त है। कुछ नहीं बदला: थोड़ी देर में फिर कोशिश करें।';

  @override
  String get checkInTroubleRejected => 'यह नहीं हो पाया। कुछ नहीं बदला।';

  @override
  String checkInDeleteNote(String contact) {
    return 'पहले आपका चेक-इन समाप्त होगा: $contact को कोई ईमेल नहीं जाएगा।';
  }

  @override
  String get privacyCheckIn =>
      'चेक-इन: चलते समय आपका नाम, आपके संपर्क का नाम और ईमेल, आपकी योजना और, आप चाहें तो, आपकी जगह TravelBuddy सर्वर पर जाती है। चेक-इन छूटने पर आपके संपर्क को ये एक ईमेल में मिलते हैं। चेक-इन ख़त्म होने पर सर्वर उसे मिटा देता है (छूटा हुआ एक दिन बाद), और संपर्क का पता एक साल इस्तेमाल न होने पर या ईमेल बंद करने पर तुरंत भूल जाता है।';

  @override
  String get convContinueTitle => 'जहाँ छोड़ा था वहीं से जारी रखें';

  @override
  String convContinueLast(String said) {
    return 'आख़िरी शब्द: “$said”';
  }

  @override
  String get convContinue => 'बातचीत जारी रखें';

  @override
  String get convStartNew => 'नई बातचीत शुरू करें';

  @override
  String get convContinueNote =>
      'बातचीत ख़त्म होने के 2 घंटे तक उसे जारी रखा जा सकता है। जारी रखना आज की बातचीतों में से एक गिना जाता है।';

  @override
  String get convNotContinued =>
      'पिछली बातचीत जारी नहीं रखी जा सकी। नई बातचीत शुरू करें।';

  @override
  String get stepperLess => 'एक कम करें';

  @override
  String get stepperMore => 'एक जोड़ें';

  @override
  String get tripShareRow => 'साथ यात्रा करने वालों के साथ साझा करें';

  @override
  String get tripShareRowNote =>
      'वे अपने फ़ोन पर यात्रा देखेंगे और उसमें बदलाव भी कर सकेंगे';

  @override
  String tripSharedWith(String names) {
    return '$names के साथ साझा';
  }

  @override
  String get tripJoin => 'साझा यात्रा में शामिल हों';

  @override
  String get groupTitle => 'यह यात्रा साझा करें';

  @override
  String get groupIntro =>
      'जिन्हें आप आमंत्रित करेंगे, वे यह यात्रा अपने फ़ोन पर देखेंगे और उसमें बदलाव भी कर सकेंगे। फ़ोन ऑनलाइन होने पर बदलाव सभी तक पहुँचते हैं।';

  @override
  String get groupWhatShared => 'क्या साझा होता है';

  @override
  String get groupShared =>
      'यात्रा का शीर्षक, जगह और तारीख़ें, उसकी योजना और बजट, यात्रियों के नाम और साझा खर्च।';

  @override
  String get groupNotShared =>
      'कभी साझा नहीं होते: आपका वॉलेट, दवाइयाँ, बच्चों के कार्ड, चेक-इन और Lina से बातचीत।';

  @override
  String get groupKeptBefore =>
      'साझा कॉपी TravelBuddy के सर्वर पर यात्रा ख़त्म होने के 30 दिन बाद तक (बिना तारीख़ वाली यात्रा के लिए एक साल) या सभी के साझा करना बंद करने तक रहती है।';

  @override
  String groupKept(String date) {
    return 'साझा कॉपी $date को, या सभी के साझा करना बंद करते ही, TravelBuddy के सर्वर से हटा दी जाती है।';
  }

  @override
  String get groupYourName => 'आपका नाम, जैसा दूसरों को दिखेगा';

  @override
  String get groupNameInvalid =>
      '1 से 40 अक्षर, अंक, स्पेस, बिंदु या हाइफ़न इस्तेमाल करें।';

  @override
  String get groupShareButton => 'यह यात्रा साझा करें';

  @override
  String get groupInvite => 'आमंत्रण';

  @override
  String groupInviteNote(String date) {
    return 'इसे सिर्फ़ उन्हीं को भेजें जिन्हें आप आमंत्रित कर रहे हैं: जिसके पास भी यह है, वह $date तक शामिल हो सकता है।';
  }

  @override
  String get groupInviteSend => 'आमंत्रण भेजें';

  @override
  String get groupInviteCopy => 'कॉपी करें';

  @override
  String get groupInviteCopied => 'आमंत्रण कॉपी हो गया';

  @override
  String get groupInviteNew => 'नया आमंत्रण बनाएँ';

  @override
  String get groupInviteNewNote => 'पिछला आमंत्रण काम करना बंद कर देगा।';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'TravelBuddy में मेरी यात्रा “$trip” में शामिल हों: यात्रा टैब में “साझा यात्रा में शामिल हों” चुनें और यह आमंत्रण पेस्ट करें: $code';
  }

  @override
  String get groupMembers => 'यह यात्रा साझा करने वाले';

  @override
  String groupMe(String name) {
    return '$name (आप)';
  }

  @override
  String groupLeft(String names) {
    return 'साझा करना बंद किया: $names';
  }

  @override
  String get groupSyncNow => 'अभी सिंक करें';

  @override
  String groupUpToDate(String time) {
    return 'अप टू डेट · $time पर सिंक हुआ';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बदलाव भेजे जाने बाकी हैं',
      one: '1 बदलाव भेजा जाना बाकी है',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'कनेक्शन नहीं है। आपके बदलाव इस फ़ोन पर रहते हैं और ऑनलाइन होने पर भेज दिए जाते हैं।';

  @override
  String groupLastChange(String who, String time) {
    return 'आख़िरी बदलाव: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'दो फ़ोन पर बदला गया';

  @override
  String groupConflictBody(String who) {
    return 'इसे इन्होंने भी बदला: $who। चुनें कि सबके पास कौन-सा रूप रहे।';
  }

  @override
  String get groupPartTrip => 'शीर्षक, जगह और तारीख़ें';

  @override
  String get groupPartPlan => 'योजना';

  @override
  String get groupPartBudget => 'बजट';

  @override
  String get groupPartCosts => 'खर्च की मुद्रा';

  @override
  String get groupPartTraveler => 'यात्री';

  @override
  String get groupPartExpense => 'खर्च';

  @override
  String groupMine(String value) {
    return 'मेरा: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'दूसरा: $value';
  }

  @override
  String get groupDeleted => 'हटाया गया';

  @override
  String get groupKeepMine => 'मेरा रखें';

  @override
  String get groupUseTheirs => 'दूसरा लें';

  @override
  String get groupLeave => 'इस फ़ोन पर साझा करना बंद करें';

  @override
  String get groupLeaveTitle => 'यह यात्रा साझा करना बंद करें?';

  @override
  String get groupLeaveBody =>
      'आपको दूसरों के बदलाव नहीं मिलेंगे, और उन्हें आपके बदलाव नहीं मिलेंगे। यात्रा इस फ़ोन पर अभी जैसी है वैसी ही रहेगी।';

  @override
  String get groupLeaveYes => 'साझा करना बंद करें';

  @override
  String get groupGone =>
      'यह यात्रा अब साझा नहीं है: बाकी सभी ने साझा करना बंद कर दिया, या यात्रा के बाद साझा कॉपी हटा दी गई। आपकी कॉपी इस फ़ोन पर रहती है।';

  @override
  String get groupOff =>
      'अभी यात्राएँ साझा नहीं की जा सकतीं। पहले से साझा यात्राएँ सिंक होती रहेंगी।';

  @override
  String get groupBusy =>
      'TravelBuddy का सर्वर व्यस्त है। एक मिनट बाद फिर कोशिश करें।';

  @override
  String get groupLimit =>
      'यह फ़ोन आज जितनी यात्राएँ साझा कर सकता है या जिनमें शामिल हो सकता है, उतनी हो चुकी हैं। कल फिर कोशिश करें।';

  @override
  String get groupInviteInvalid =>
      'यह आमंत्रण काम नहीं कर रहा। हो सकता है वह ग़लत लिखा हो, नए आमंत्रण से बदल दिया गया हो या 7 दिन से पुराना हो। नया आमंत्रण माँगें।';

  @override
  String get groupFull =>
      'यह यात्रा पहले से 12 लोग साझा कर रहे हैं, जो साझा यात्रा की सीमा है।';

  @override
  String get groupTooLarge =>
      'यह यात्रा साझा करने के लिए बहुत बड़ी है: उसकी योजना या खर्च की सूची बहुत लंबी है।';

  @override
  String get groupFailed => 'यह नहीं हो पाया। फिर कोशिश करें।';

  @override
  String get groupJoinIntro =>
      'साथ यात्रा करने वाले ने जो आमंत्रण भेजा है, उसे पेस्ट करें। फिर यात्रा आपके फ़ोन पर दिखेगी और बदलाव सभी तक पहुँचेंगे।';

  @override
  String get groupJoinCode => 'आमंत्रण';

  @override
  String get groupJoinButton => 'यात्रा में शामिल हों';

  @override
  String get groupJoinBadCode =>
      'यह TravelBuddy का आमंत्रण नहीं है। आमंत्रण TB1- से शुरू होता है।';

  @override
  String groupJoined(String trip) {
    return 'आप “$trip” में शामिल हो गए।';
  }

  @override
  String get privacySharedTrips =>
      'साझा यात्राएँ: साझा यात्रा का शीर्षक, जगह, तारीख़ें, योजना, बजट, यात्रियों के नाम और खर्च, और उसे साझा करने वालों के नाम TravelBuddy के सर्वर पर यात्रा ख़त्म होने के 30 दिन बाद तक (बिना तारीख़ वाली यात्रा के लिए एक साल) या सभी के साझा करना बंद करने तक रहते हैं।';

  @override
  String get groupWhereTitle => 'कौन कहाँ है';

  @override
  String get groupWhereRowNote =>
      'एक-दूसरे को दिखाएँ कि आप कहाँ हैं, और मिलने की जगह तय करें';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोग दिखा रहे हैं कि वे कहाँ हैं',
      one: '1 व्यक्ति दिखा रहा है कि वह कहाँ है',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'मिलने की जगह';

  @override
  String get groupPointNone =>
      'अभी कोई मिलने की जगह नहीं है। जहाँ आप खड़े हैं वहीं एक तय करें, ताकि सब उसे ढूँढ सकें।';

  @override
  String get groupPointSetHere => 'मिलने की जगह यहीं तय करें';

  @override
  String get groupPointMoveHere => 'इसे यहाँ ले आएँ';

  @override
  String get groupPointClear => 'मिलने की जगह हटाएँ';

  @override
  String groupPointAt(String time) {
    return '$time बजे मिलें';
  }

  @override
  String get groupPointNoTime => 'समय तय नहीं';

  @override
  String groupPointBy(String name, String time) {
    return '$name ने $time बजे तय की';
  }

  @override
  String groupPointByYou(String time) {
    return 'आपने $time बजे तय की';
  }

  @override
  String get groupPointWalk => 'पैदल जाएँ';

  @override
  String get groupPointDialogTitle => 'जहाँ आप हैं, वहाँ मिलने की जगह';

  @override
  String get groupPointHereNote =>
      'जगह वही है जहाँ आप अभी खड़े हैं। इस यात्रा को साझा करने वाले सभी लोग इसे देखेंगे।';

  @override
  String get groupPointLabel => 'इसे क्या कहें';

  @override
  String get groupPointLabelHint => 'जैसे: बाज़ार का पूर्वी गेट';

  @override
  String get groupPointLabelInvalid => 'इसे 80 अक्षरों तक का नाम दें।';

  @override
  String get groupPointTime => 'मिलने का समय (वैकल्पिक)';

  @override
  String get groupPointPickTime => 'समय चुनें';

  @override
  String get groupPointRemoveTime => 'समय हटाएँ';

  @override
  String get groupPointSave => 'मिलने की जगह तय करें';

  @override
  String get groupEveryone => 'सभी';

  @override
  String groupWalkToPoint(int minutes) {
    return 'मिलने की जगह तक पैदल लगभग $minutes मिनट';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return 'आपसे पैदल लगभग $minutes मिनट';
  }

  @override
  String groupAway(String distance) {
    return '$distance दूर';
  }

  @override
  String get groupUpdatedNow => 'अभी अपडेट हुआ';

  @override
  String groupUpdatedAgo(int minutes) {
    return '$minutes मिनट पहले अपडेट हुआ';
  }

  @override
  String groupLastSeen(String time) {
    return 'आख़िरी बार $time बजे दिखे';
  }

  @override
  String get groupNotShowing => 'अपनी जगह नहीं दिखा रहे';

  @override
  String get groupYouNotShowing => 'आप अपनी जगह नहीं दिखा रहे हैं';

  @override
  String groupOnMap(String name) {
    return '$name को नक्शे पर दिखाएँ';
  }

  @override
  String get groupWalkNote =>
      'पैदल समय सीधी दूरी से लगाए गए अनुमान हैं। असली रास्ता नक्शे वाला ऐप दिखाता है।';

  @override
  String get groupYourLocation => 'आपकी जगह';

  @override
  String get groupShowIntro =>
      'दूसरों को दिखाएँ कि आप कहाँ हैं, जितनी देर आप चुनें। यह तभी भेजी जाती है जब आपके फ़ोन पर TravelBuddy खुला हो, और अपने-आप रुक जाती है।';

  @override
  String groupShowHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '1 घंटा',
    );
    return '$_temp0';
  }

  @override
  String get groupShowButton => 'मेरी जगह दिखाएँ';

  @override
  String groupShowingUntil(String time) {
    return 'दूसरे $time बजे तक देख सकते हैं कि आप कहाँ हैं।';
  }

  @override
  String get groupShowingNote =>
      'TravelBuddy खुला रहने तक भेजी जाती है। बंद होने पर दूसरे देखते हैं कि आप आख़िरी बार कब दिखे।';

  @override
  String get groupStopShowing => 'मेरी जगह दिखाना बंद करें';

  @override
  String distMeters(String n) {
    return '$n मी';
  }

  @override
  String distKm(String n) {
    return '$n किमी';
  }

  @override
  String distMiles(String n) {
    return '$n मील';
  }

  @override
  String get privacyGroupLocation =>
      'आप कहाँ हैं, सिर्फ़ तब तक जब तक आप इसे किसी साझा यात्रा को दिखाते हैं: आपकी जगह उस यात्रा को साझा करने वाले लोगों के लिए TravelBuddy के सर्वर पर जाती है, और आपका चुना समय ख़त्म होने पर, दिखाना बंद करने पर या यात्रा छोड़ने पर मिटा दी जाती है। मिलने की जगह उसके समय के 3 घंटे बाद मिटा दी जाती है (समय न हो तो एक दिन बाद)।';

  @override
  String get voteTitle => 'समूह के फ़ैसले';

  @override
  String get voteRowNote => 'समूह से पूछें, और हर कोई अपने फ़ोन से वोट करे';

  @override
  String get voteNone =>
      'समूह के लिए अभी कोई सवाल नहीं है। एक पूछें, और हर कोई अपने फ़ोन से वोट करेगा।';

  @override
  String get voteAsk => 'समूह से पूछें';

  @override
  String get voteAskNew => 'कुछ नया पूछें';

  @override
  String voteAskedBy(String name) {
    return '$name ने पूछा';
  }

  @override
  String get voteAskedByYou => 'आपने पूछा';

  @override
  String voteClosesAt(String time) {
    return 'वोटिंग $time बजे बंद होगी';
  }

  @override
  String get voteOpenUntilCounted => 'जब तक कोई वोट न गिने, खुला है';

  @override
  String voteCountedBy(String name, String time) {
    return '$name ने $time बजे गिना';
  }

  @override
  String voteClosedAt(String time) {
    return '$time बजे बंद हुआ';
  }

  @override
  String voteDecided(String option) {
    return 'तय हुआ: $option';
  }

  @override
  String voteTie(String options) {
    return 'बराबरी: $options';
  }

  @override
  String get voteNoVotes => 'किसी ने वोट नहीं किया';

  @override
  String voteProgress(int voted, int total) {
    return 'वोट आए: $total में से $voted';
  }

  @override
  String voteWaitingFor(String names) {
    return 'अभी वोट बाकी: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वोट',
      one: '1 वोट',
      zero: 'कोई वोट नहीं',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'गिनती से बाहर · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'आपका वोट';

  @override
  String get voteWithdraw => 'मेरा वोट वापस लें';

  @override
  String get voteCount => 'अभी वोट गिनें';

  @override
  String get voteNeedsTitle => 'समूह के चुनावों में ज़रूरतें';

  @override
  String get voteNeedsNote =>
      'जिनके साथ आप यह यात्रा साझा करते हैं, वे इन्हें देखते हैं। जो विकल्प इनके लिए ठीक नहीं बताया गया है, वह गिनती से बाहर रहता है।';

  @override
  String get needStepFree => 'बिना सीढ़ी का रास्ता';

  @override
  String get needVegetarian => 'शाकाहारी';

  @override
  String get needVegan => 'वीगन';

  @override
  String get needHalal => 'हलाल';

  @override
  String get needGlutenFree => 'ग्लूटेन-मुक्त';

  @override
  String get voteChanged =>
      'आपके देखते-देखते वोटिंग बदल गई। यह सबसे नया हाल है।';

  @override
  String get voteStillOpen =>
      'किसी और का सवाल अभी खुला है। पहले उसे गिनें, या उसके बंद होने तक रुकें।';

  @override
  String get voteNewTitle => 'समूह से पूछें';

  @override
  String get voteNewQuestion => 'सवाल';

  @override
  String get voteNewQuestionHint => 'जैसे: आज रात खाना कहाँ खाएँ?';

  @override
  String get voteNewOptions => 'विकल्प';

  @override
  String voteNewOption(int n) {
    return 'विकल्प $n';
  }

  @override
  String get voteNewRemove => 'यह विकल्प हटाएँ';

  @override
  String get voteNewDoesNotSuit => 'इनके लिए ठीक नहीं:';

  @override
  String get voteNewNeedQuestion => 'सवाल लिखें, ज़्यादा से ज़्यादा 120 अक्षर।';

  @override
  String get voteNewNeedOptions =>
      'कम से कम दो अलग विकल्प लिखें, हर एक ज़्यादा से ज़्यादा 80 अक्षर।';

  @override
  String get voteNewAdd => 'विकल्प जोड़ें';

  @override
  String get voteNewOpenFor => 'वोटिंग बंद होगी';

  @override
  String get voteForCounted => 'गिनने पर';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट में',
      one: '1 मिनट में',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे में',
      one: '1 घंटे में',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'समूह को भेजें';

  @override
  String get privacyGroupVote =>
      'आपके वोट और समूह के चुनावों में आपकी ज़रूरतें, सिर्फ़ साझा यात्रा में: ये उस यात्रा को साझा करने वालों के लिए TravelBuddy के सर्वर पर जाती हैं। वोटिंग गिने जाने के एक दिन बाद मिट जाती है; आपकी ज़रूरतें तब, जब आप उन्हें बदलें, यात्रा छोड़ें या यात्रा के साथ।';

  @override
  String get tapAskGroup => 'समूह से वोट करवाएँ';

  @override
  String get arrivalTitle => 'पहुँचने पर';

  @override
  String get arrivalRowNote =>
      'आपकी पहली रात, आपातकालीन नंबर, पैसे। बिना इंटरनेट के चलता है।';

  @override
  String arrivalIn(String country) {
    return '$country पहुँचने पर';
  }

  @override
  String get arrivalSaved =>
      'यहाँ की हर चीज़ आपके फ़ोन में सहेजी है और बिना कनेक्शन के चलती है।';

  @override
  String get arrivalStayTitle => 'आपकी पहली रात';

  @override
  String get arrivalStayNone =>
      'वॉलेट में अभी आपकी पहली रात की कोई बुकिंग नहीं है। उड़ान से पहले जोड़ें, उतरने पर यह यहाँ मिलेगी।';

  @override
  String get arrivalStayAdd => 'वॉलेट में बुकिंग जोड़ें';

  @override
  String get arrivalDirections => 'अपने मैप्स ऐप में रास्ता';

  @override
  String arrivalFaresNone(String country) {
    return '$country में टैक्सी और सार्वजनिक परिवहन के सामान्य किराए अभी जाँचे नहीं गए हैं, इसलिए नहीं दिखाए जाते।';
  }

  @override
  String get arrivalEmergencyTitle => 'आपातकालीन नंबर';

  @override
  String get arrivalMoneyTitle => 'पैसे और फ़ोन';

  @override
  String get arrivalCurrency => 'स्थानीय मुद्रा';

  @override
  String get arrivalCallingCode => 'देश का कॉलिंग कोड';

  @override
  String arrivalFacts(String date) {
    return 'मुद्रा और कॉलिंग कोड सार्वजनिक स्रोतों से, $date तक।';
  }

  @override
  String arrivalCashSimNone(String country) {
    return '$country में नकद और SIM या eSIM कहाँ मिलेगा, यह अभी जाँचा नहीं गया है।';
  }

  @override
  String get arrivalScamsTitle => 'धोखाधड़ी और रीति-रिवाज़';

  @override
  String arrivalScamsNone(String country) {
    return '$country की आम धोखाधड़ी और स्थानीय रीति-रिवाज़ अभी जाँचे नहीं गए हैं, इसलिए अनुमान लगाने के बजाय कुछ नहीं दिखाया जाता।';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy को अभी इस यात्रा का देश नहीं पता, इसलिए कोई जानकारी नहीं है।';

  @override
  String get sosTitle => 'तुरंत मदद';

  @override
  String get sosSetupTitle => 'गुप्त SOS';

  @override
  String get sosHelpNote =>
      'अपनी जगह छिपकर साझा करने का तरीका, नकली कॉल, आपातकालीन नंबर';

  @override
  String get sosIntro =>
      'जब आप खुलकर कॉल न कर सकें। तुरंत मदद सीमित समय के लिए आपकी जगह आपके सुरक्षा संपर्क के साथ साझा करती है, वहाँ से निकलने में मदद के लिए नकली आने वाली कॉल दिखा सकती है, और आपातकालीन नंबर एक टैप दूर रखती है। यह कोई आवाज़ नहीं करती और खुद कभी किसी को कॉल नहीं करती।';

  @override
  String get sosHowTitle => 'तुरंत मदद कैसे खोलें';

  @override
  String get sosHowIcon =>
      'होम स्क्रीन पर TravelBuddy आइकन दबाकर रखें, फिर तुरंत मदद चुनें';

  @override
  String get sosHowHelp => 'या ऐप में नीचे मदद को दबाकर रखें';

  @override
  String get sosWhoTitle => 'किसे बताया जाता है';

  @override
  String get sosNoContactSetup =>
      'अभी कोई सुरक्षा संपर्क नहीं है। एक जोड़ें: वे एक बार अपना ईमेल पता पुष्टि करते हैं, फिर आपके तुरंत मदद इस्तेमाल करने पर आपकी जगह का लिंक पाते हैं।';

  @override
  String get sosSetUp => 'सुरक्षा संपर्क जोड़ें';

  @override
  String get sosShareOffSetup =>
      'ईमेल से साझा करना अभी चालू नहीं है। तब तक तुरंत मदद आपकी जगह संदेश से भेजने का विकल्प देती है।';

  @override
  String get sosShareFor => 'मेरी जगह इतने समय साझा करें';

  @override
  String sosMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get sosCallerTitle => 'नकली कॉल किसकी ओर से';

  @override
  String get sosCallerDefault => 'घर';

  @override
  String get sosCallerHint => 'नकली कॉल में दिखने वाला नाम';

  @override
  String get sosTryCall => 'नकली कॉल आज़माएँ';

  @override
  String get sosTry => 'तुरंत मदद आज़माएँ (कुछ नहीं भेजा जाता)';

  @override
  String get sosFakeCall => 'नकली आने वाली कॉल';

  @override
  String get sosNeverDials =>
      'यहाँ कुछ भी खुद किसी को कॉल नहीं करता, और पेज कोई आवाज़ नहीं करता।';

  @override
  String sosCounting(String name, int seconds) {
    return '$seconds सेकंड में $name के साथ आपकी जगह साझा होगी';
  }

  @override
  String get sosCancel => 'रद्द करें';

  @override
  String get sosCancelled => 'रद्द किया गया। कुछ नहीं भेजा गया।';

  @override
  String get sosStarting => 'आपकी जगह साझा हो रही है…';

  @override
  String sosSharing(String name, String time) {
    return '$time तक आपकी जगह $name के साथ साझा हो रही है';
  }

  @override
  String sosSent(String name, String time) {
    return '$name को $time पर ईमेल से लिंक भेजा गया।';
  }

  @override
  String sosNotSent(String name) {
    return '$name को ईमेल नहीं भेजा जा सका। अपनी जगह संदेश से भी भेजें।';
  }

  @override
  String get sosStop => 'साझा करना बंद करें';

  @override
  String get sosEnded => 'साझा करना बंद हुआ। अब कुछ नहीं भेजा जाता।';

  @override
  String get sosQueued =>
      'कनेक्शन नहीं है। TravelBuddy खुला रहने तक, कनेक्शन मिलते ही आपकी जगह साझा होगी।';

  @override
  String get sosNoContact =>
      'कोई सुरक्षा संपर्क नहीं है, इसलिए आपकी जगह ईमेल से साझा नहीं हो सकती।';

  @override
  String sosNotConfirmed(String name) {
    return '$name ने अभी अपना ईमेल पता पुष्टि नहीं किया है, इसलिए उन्हें कुछ नहीं भेजा जा सकता।';
  }

  @override
  String get sosShareOff => 'ईमेल से साझा करना अभी चालू नहीं है।';

  @override
  String get sosShareFailed => 'इस बार साझा करना नहीं हो सका।';

  @override
  String get sosMessageNote =>
      'आप अपने मैसेजिंग ऐप से अपनी जगह खुद भेज सकते हैं।';

  @override
  String get sosSendMessage => 'मेरी जगह संदेश से भेजें';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'मुझे मदद चाहिए। मैं यहाँ हूँ: $link ($time पर, लगभग $meters मी. सटीकता)।';
  }

  @override
  String get sosMessageNoPlace =>
      'मुझे मदद चाहिए। मेरा फ़ोन नहीं जान पाया कि मैं कहाँ हूँ।';

  @override
  String get sosTrialNote =>
      'एक अभ्यास: किसी को कुछ नहीं भेजा जाता। तुरंत मदद ऐसी दिखती है।';

  @override
  String get fakeIncoming => 'आने वाली कॉल';

  @override
  String get fakeAccept => 'स्वीकार करें';

  @override
  String get fakeDecline => 'अस्वीकार करें';

  @override
  String get fakeEnd => 'समाप्त करें';

  @override
  String get privacySos =>
      'तुरंत मदद, सिर्फ़ जब आप इसका इस्तेमाल करें: आपकी जगह TravelBuddy के सर्वर पर जाती है और आपके सुरक्षा संपर्क को उसके लिंक वाला एक ईमेल मिलता है, जो ऐप खुला रहने तक, आपके चुने समय तक अपडेट होता है। फिर इसे मिटा दिया जाता है।';
}
