// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'مرشدك رفيق يعمل بالذكاء الاصطناعي، وليس شخصًا.';

  @override
  String get translationNotice =>
      'تُرجمت هذه اللغة بالذكاء الاصطناعي ولم يراجعها متحدث أصلي بعد.';

  @override
  String get navCompanion => 'المرشد';

  @override
  String get navTrip => 'الرحلة';

  @override
  String get navWallet => 'المحفظة';

  @override
  String get navHelp => 'مساعدة';

  @override
  String get navMore => 'المزيد';

  @override
  String get screenWelcome => 'أهلًا بك';

  @override
  String get screenCompanion => 'المرشد';

  @override
  String get screenTripAndMap => 'الرحلة والخريطة';

  @override
  String get screenInterpreter => 'الترجمة الفورية';

  @override
  String get screenWalletAndScan => 'المحفظة والمسح';

  @override
  String get screenHelpAndReminders => 'المساعدة والتذكيرات';

  @override
  String get screenPassAndOffers => 'التذكرة والعروض';

  @override
  String get screenSettings => 'الإعدادات';

  @override
  String get purposeCompanion =>
      'تحدّث أو اطلب ترجمة أو امسح أو اطلب المساعدة. تبقى رحلتك الحالية ظاهرة دائمًا.';

  @override
  String get purposeTrip => 'خط سير رحلتك والمسارات والخطوة التالية.';

  @override
  String get purposeInterpreter =>
      'تحدّث مع أي شخص بلغته، ويظهر كلام الطرفين على الشاشة.';

  @override
  String get purposeWallet =>
      'التذاكر والتصاريح محفوظة بشكلها الأصلي وجاهزة دون اتصال.';

  @override
  String get purposeHelp =>
      'أرقام الطوارئ والمساعدة تعمل دون اتصال ودون شراء أي تذكرة.';

  @override
  String get purposePass =>
      'تذكرة رحلتك وما استخدمته منها، والعروض إن اخترت رؤيتها.';

  @override
  String get comingLater => 'يصل هذا الجزء في إصدار تجريبي لاحق.';

  @override
  String get helpFindNumbers => 'أرقام الطوارئ لأي بلد';

  @override
  String get coverageTitle => 'أين يمكن أن يساعدك TravelBuddy';

  @override
  String get coverageSubtitle => 'كل بلد وإقليم مع حالة التغطية';

  @override
  String get coverageSearchHint => 'ابحث عن بلد أو إقليم';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString بلدًا وإقليمًا، و$languagesString لغة. بيانات بتاريخ $date.';
  }

  @override
  String get coverageLoadError => 'تعذّرت قراءة بيانات التغطية.';

  @override
  String get layerAvailable => 'متاح، لم تتم مراجعته بعد';

  @override
  String get layerReviewed => 'راجعه متحدث محلي';

  @override
  String get layerVerified => 'تم التحقق منه في رحلة حقيقية';

  @override
  String get chipAvailable => 'متاح';

  @override
  String get chipReviewed => 'تمت المراجعة';

  @override
  String get chipVerified => 'تم التحقق';

  @override
  String get layerAvailableExplain =>
      'يعمل التطبيق هنا اعتمادًا على البيانات العامة والذكاء الاصطناعي، ولم يتحقق منه أحد لهذا المكان بعد.';

  @override
  String get layerReviewedExplain =>
      'راجع متحدث باللغة المحلية معلومات الطوارئ والشراء والسلامة.';

  @override
  String get layerVerifiedExplain =>
      'استخدم مسافر حقيقي TravelBuddy هنا ونجحت الرحلة الأساسية.';

  @override
  String get fieldRegion => 'المنطقة';

  @override
  String get fieldCapital => 'العاصمة';

  @override
  String get fieldCallingCode => 'رمز الاتصال';

  @override
  String get fieldCurrency => 'العملة';

  @override
  String get fieldLanguages => 'اللغات الرسمية';

  @override
  String get fieldTimeZones => 'المناطق الزمنية';

  @override
  String get emergencyTitle => 'أرقام الطوارئ';

  @override
  String get emergencyAllServices => 'جميع الخدمات';

  @override
  String get emergencyPolice => 'الشرطة';

  @override
  String get emergencyAmbulance => 'الإسعاف';

  @override
  String get emergencyFire => 'الإطفاء';

  @override
  String get emergencyNotes => 'ملاحظات';

  @override
  String get emergencyUnknown =>
      'غير معروف لهذا الإقليم. اسأل محليًا أو تحقّق مع مشغّل الاتصالات قبل أن تحتاج إليه.';

  @override
  String get emergencyReviewed => 'تمت مطابقته مع المصدر الرسمي.';

  @override
  String emergencyUnreviewed(String date) {
    return 'مأخوذ من مصدر عام بتاريخ $date؛ لم يتحقق منه متحدث محلي بعد.';
  }

  @override
  String emergencyCall(String number) {
    return 'اتصل بالرقم $number';
  }

  @override
  String get availabilityTitle => 'التوفر';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'مسارات النقل العام';

  @override
  String get valueUnknown => 'غير معروف';

  @override
  String get valueYes => 'نعم';

  @override
  String get valueNo => 'لا';

  @override
  String get valueNone => 'لا يوجد';

  @override
  String get valuePartial => 'جزئي';

  @override
  String get valueLimited => 'محدود';

  @override
  String get settingsLanguage => 'لغة التطبيق';

  @override
  String get settingsLanguageSystem => 'مثل لغة الهاتف';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get themeSystem => 'مثل الهاتف';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get settingsTextSize => 'حجم النص';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'تقليل الحركة';

  @override
  String get settingsReduceMotionHint =>
      'رسوم متحركة أقل، ويبقى وجه المرشد ثابتًا.';

  @override
  String get settingsAbout => 'حول التطبيق ومصادر البيانات';

  @override
  String aboutVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get aboutData =>
      'بيانات الدول مقتبسة من mledoze/countries (Open Database License). أرقام الطوارئ مقتبسة من Wikipedia (CC BY-SA 4.0). المناطق الزمنية من IANA Time Zone Database.';

  @override
  String get aboutLicences => 'تراخيص المصادر المفتوحة';

  @override
  String get welcomeHeadline => 'صديقك المحلي أينما سافرت';

  @override
  String get welcomeStart => 'ابدأ رحلة';

  @override
  String get welcomeLater => 'استكشف أولًا';

  @override
  String get tripEmptyTitle => 'لا توجد رحلة بعد';

  @override
  String get tripEmptyBody =>
      'أخبر TravelBuddy إلى أين أنت ذاهب. لا يحتاج إلى موقعك.';

  @override
  String get tripNew => 'رحلة جديدة';

  @override
  String get tripEdit => 'تعديل الرحلة';

  @override
  String get tripDestination => 'الوجهة';

  @override
  String get tripDestinationPick => 'اختر بلدًا أو إقليمًا';

  @override
  String get tripPlace => 'أول مكان ستكون فيه';

  @override
  String get tripPlaceHint => 'مدينة أو منطقة أو عنوان، مثل أساكوسا';

  @override
  String get tripDates => 'تواريخ السفر';

  @override
  String get tripDatesNotSet => 'لم تُحدَّد التواريخ بعد';

  @override
  String tripDatesRange(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String get tripChooseDates => 'اختر التواريخ';

  @override
  String get tripClearDates => 'امسح التواريخ';

  @override
  String get tripTravelers => 'من سيسافر';

  @override
  String get tripReplyLanguage => 'يتحدث إليك المرشد بـ';

  @override
  String get tripLocalLanguage => 'الترجمة الفورية مع السكان المحليين بـ';

  @override
  String get languageSameAsApp => 'مثل لغة التطبيق';

  @override
  String get tripSave => 'احفظ الرحلة';

  @override
  String get tripDelete => 'احذف الرحلة';

  @override
  String tripDeleteConfirm(String title) {
    return 'هل تريد حذف $title؟ يبقى المسافرون محفوظين.';
  }

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionSave => 'حفظ';

  @override
  String get tripActive => 'الرحلة الحالية';

  @override
  String get tripMakeActive => 'اجعلها الرحلة الحالية';

  @override
  String get tripOtherTrips => 'رحلات أخرى';

  @override
  String get tripNeedsDestination => 'اختر وجهة أولًا.';

  @override
  String tripOverlapWarning(String title) {
    return 'تتداخل هذه التواريخ مع $title. تأكد من أنك فتحت الرحلة الصحيحة.';
  }

  @override
  String get tripDataRecovered =>
      'تعذّرت قراءة الرحلات المحفوظة فنُقلت جانبًا على هذا الهاتف. يمكنك بدء رحلة جديدة.';

  @override
  String get travelerAdd => 'أضف مسافرًا';

  @override
  String get travelerName => 'الاسم';

  @override
  String get travelerLabel => 'وصف (اختياري)';

  @override
  String get travelerLabelHint => 'مثل أمي، أو اسم العائلة';

  @override
  String travelerDuplicate(String name) {
    return 'يوجد شخص محفوظ باسم $name. أضف وصفًا حتى لا تختلط تذاكرهما أبدًا.';
  }

  @override
  String get travelerStepFree => 'يحتاج مسارات خالية من الدرج';

  @override
  String get travelerYou => 'أنت';

  @override
  String companionActiveTrip(String title) {
    return 'الرحلة الحالية: $title';
  }

  @override
  String get companionNoTrip =>
      'لا توجد رحلة حالية. اختر رحلة أو ابدأ واحدة من تبويب الرحلة.';

  @override
  String get factLive => 'مباشر';

  @override
  String get factScheduled => 'حسب الجدول';

  @override
  String get factCached => 'آخر قيمة معروفة';

  @override
  String get factEstimated => 'تقدير';

  @override
  String get factUnknown => 'غير معروف';

  @override
  String factCheckedAt(String time) {
    return 'تم التحقق $time';
  }

  @override
  String factSource(String name) {
    return 'المصدر: $name';
  }

  @override
  String get factLiveUnavailable => 'الحالة المباشرة غير متاحة';
}
