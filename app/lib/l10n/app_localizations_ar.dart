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
      'تعذّرت قراءة بعض الرحلات المحفوظة وتم الاحتفاظ بها جانبًا على هذا الهاتف. تحقّق من رحلاتك وأضف أي رحلة ناقصة.';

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

  @override
  String get medTitle => 'تذكيرات الدواء';

  @override
  String get medSubtitle => 'جدولك أنت، بتذكير في الوقت المحدد، حتى دون اتصال';

  @override
  String get medNotAdvice =>
      'تتبع التذكيرات الجدول الذي تدخله. لا يقدّم TravelBuddy نصائح طبية. استشر طبيبًا أو صيدليًا قبل تغيير أي جدول.';

  @override
  String get medAdd => 'أضف تذكير دواء';

  @override
  String get medEmpty => 'لا توجد تذكيرات دواء بعد.';

  @override
  String get medLabel => 'اسم الدواء كما هو مكتوب على العبوة تمامًا';

  @override
  String get medInstructions => 'تعليمات طبيبك أو الصيدلي';

  @override
  String get medInstructionsHint =>
      'تُحفظ كما تكتبها تمامًا، ولا يغيّرها التطبيق أبدًا';

  @override
  String get medTimes => 'الأوقات';

  @override
  String get medAddTime => 'أضف وقتًا';

  @override
  String get medZone => 'المنطقة الزمنية لهذه الأوقات';

  @override
  String get medZoneInvalid => 'اختر منطقة زمنية من القائمة.';

  @override
  String get medUsePhoneZone => 'استخدم المنطقة الزمنية لهذا الهاتف';

  @override
  String get medNeedTime => 'أضف وقتًا واحدًا على الأقل.';

  @override
  String get medNeedLabel => 'أدخل اسم الدواء.';

  @override
  String medSimilar(String label) {
    return 'يشبه هذا $label المحفوظ مسبقًا. تحقّق من الاثنين قبل التأكيد.';
  }

  @override
  String get medReplacement => 'استخدم جدولًا مختلفًا أثناء الرحلة';

  @override
  String get medReplacementHint =>
      'فقط إذا أعطاك طبيبك أو الصيدلي جدولًا لهذه الرحلة.';

  @override
  String get medReview => 'راجع وأكّد';

  @override
  String get medReviewIntro =>
      'اقرأ هذا بعناية. تبدأ التذكيرات فقط بعد أن تؤكّد.';

  @override
  String get medConfirm => 'أكّد وشغّل التذكيرات';

  @override
  String get medChange => 'تغيير';

  @override
  String get medDraft => 'غير مؤكَّد: لا تذكيرات';

  @override
  String get medOn => 'التذكيرات مفعّلة';

  @override
  String get medTripScheduleActive => 'يُستخدم جدول الرحلة';

  @override
  String get medToday => 'الساعات الـ 24 الماضية والقادمة';

  @override
  String medPreview(String time, String place) {
    return 'أي $time في $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'أي $time في اليوم التالي في $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'أي $time في اليوم السابق في $place';
  }

  @override
  String get medStatusUpcoming => 'قادم';

  @override
  String get medStatusDue => 'حان وقت الجرعة';

  @override
  String get medStatusSnoozed => 'مؤجَّل';

  @override
  String get medStatusTaken => 'تم تناولها';

  @override
  String get medStatusDismissed => 'أُغلِق، ولم يُسجَّل كجرعة متناولة';

  @override
  String get medStatusMissed =>
      'فاتت. راجع خطتك أو اسأل مختصًا قبل تناول جرعة متأخرة.';

  @override
  String get medTaken => 'تناولتها';

  @override
  String get medSnooze => 'ذكّرني بعد 10 دقائق';

  @override
  String get medDismiss => 'إغلاق';

  @override
  String get medShowNames => 'أظهر أسماء الأدوية في الإشعارات';

  @override
  String get medShowNamesHint =>
      'عند الإيقاف، تقول شاشة القفل فقط إن موعد روتينك قد حان.';

  @override
  String get medClockChange => 'نُقل بسبب تغيير الساعة';

  @override
  String get medDelete => 'احذف التذكير';

  @override
  String medDeleteConfirm(String label) {
    return 'هل تريد حذف $label وسجلّه؟';
  }

  @override
  String get notifGenericTitle => 'تذكير بالروتين';

  @override
  String get notifGenericBody => 'حان موعد روتينك.';

  @override
  String notifNamedTitle(String label) {
    return 'حان موعد $label';
  }

  @override
  String get medDeliveryOff =>
      'إشعارات TravelBuddy متوقفة، لذا تظهر التذكيرات داخل التطبيق فقط. يمكنك السماح بها من إعدادات الهاتف.';

  @override
  String get medDeliveryLate =>
      'قد يصل التذكير على هذا الهاتف متأخرًا بضع دقائق. اسمح لـ TravelBuddy بالمنبهات والتذكيرات من إعدادات الهاتف لتصلك في موعدها.';

  @override
  String get medDeliveryNotAsked =>
      'سيطلب التطبيق إذن إرسال الإشعارات عندما تؤكّد جدولًا.';

  @override
  String get medRecovered =>
      'تعذّرت قراءة بعض تذكيرات الدواء المحفوظة فنُقلت جانبًا على هذا الهاتف. راجع قائمتك وأضف ما ينقص.';

  @override
  String get medNextDoses => 'الجرعات التالية بعد التأكيد';

  @override
  String medLastTaken(String when) {
    return 'آخر تسجيل كجرعة متناولة: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'لقد سجّلت جرعة على أنها متناولة $when. راجع خطة طبيبك أو الصيدلي قبل تناول أول جرعة في هذا الجدول.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'تذكيرات الهاتف مضبوطة حتى $date. افتح TravelBuddy قبل ذلك لضبط التذكيرات التالية.';
  }

  @override
  String get medConfirmedInAppOnly => 'مؤكَّد: تظهر التذكيرات داخل التطبيق فقط';

  @override
  String get setAsideDelete => 'حذف النسخة المحفوظة جانبًا';

  @override
  String get saveFailed => 'تعذّر الحفظ. يُرجى المحاولة مرة أخرى.';

  @override
  String get childCardLost => 'أنا تائه. من فضلك ساعدني.';

  @override
  String childCardName(String name) {
    return 'اسمي $name.';
  }

  @override
  String childCardAge(String age) {
    return 'العمر: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'الحساسية والملاحظات الطبية: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'من فضلك اتصل بوالديّ: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'نحن نقيم في: $stay';
  }

  @override
  String get childCardsTitle => 'بطاقات الأطفال';

  @override
  String get childCardsSubtitle =>
      'بطاقة باللغة المحلية لطفل تائه. تعمل دون اتصال.';

  @override
  String get childCardAdd => 'إضافة طفل';

  @override
  String get childCardEditTitle => 'بطاقة الطفل';

  @override
  String get childCardFieldName => 'اسم الطفل';

  @override
  String get childCardFieldAge => 'العمر (اختياري)';

  @override
  String get childCardFieldNotes => 'الحساسية والملاحظات الطبية (اختياري)';

  @override
  String get childCardFieldPhone => 'رقم هاتف الوالد';

  @override
  String get childCardFieldStay => 'مكان إقامتكم (اختياري)';

  @override
  String get childCardPhotoTake => 'التقاط صورة';

  @override
  String get childCardPhotoChoose => 'اختيار صورة';

  @override
  String get childCardPhotoRemove => 'إزالة الصورة';

  @override
  String get childCardShare => 'مشاركة أو طباعة';

  @override
  String get childCardNoTrip =>
      'اختر رحلة نشطة لعرض هذه البطاقة باللغة المحلية أيضًا.';

  @override
  String childCardNoLocal(String language) {
    return 'البطاقة غير متاحة بلغة $language بعد، لذا تُعرض بالإنجليزية.';
  }

  @override
  String get childCardNeedName => 'أدخل اسم الطفل.';

  @override
  String get childCardNeedPhone => 'أدخل رقم هاتف للاتصال.';

  @override
  String get childCardAgeInvalid => 'أدخل عمرًا من 0 إلى 17.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'حذف بطاقة $name؟ ستُحذف صورتها أيضًا.';
  }

  @override
  String get childCardPrivacy =>
      'محفوظة على هذا الهاتف. لا يرسلها TravelBuddy إلى أي مكان إلا إذا شاركتها، لكن النسخ الاحتياطي لهاتفك قد يتضمنها.';

  @override
  String get childCardEmpty => 'لا توجد بطاقات أطفال بعد.';

  @override
  String get childCardEdit => 'تعديل البطاقة';

  @override
  String get childCardRecovered =>
      'تعذّرت قراءة بعض بطاقات الأطفال المحفوظة وتم الاحتفاظ بها جانبًا على هذا الهاتف. راجع القائمة وأضف أي بطاقة ناقصة.';

  @override
  String get childCardShareFailed =>
      'تعذّرت مشاركة البطاقة. يُرجى المحاولة مرة أخرى.';

  @override
  String get childCardNoLocalKnown =>
      'لا توجد لغة محلية معروفة لهذه الوجهة، لذا تُعرض البطاقة بالإنجليزية.';

  @override
  String get navToday => 'اليوم';

  @override
  String get navTrips => 'الرحلات';

  @override
  String navTalk(String name) {
    return 'تعرّف على $name';
  }

  @override
  String get aiGuideLabel => 'مرشد بالذكاء الاصطناعي';

  @override
  String get todayNoTrip => 'إلى أين نذهب؟';

  @override
  String get todayStartTrip => 'ابدأ رحلة';

  @override
  String get todaySeeTrip => 'عرض رحلتي';

  @override
  String guideGreeting(String name) {
    return 'مرحبًا! أنا $name، مرشدتك بالذكاء الاصطناعي. سأساعدك في معرفة طريقك والتحدث مع الناس والبقاء آمنًا في رحلتك.';
  }

  @override
  String get guideHear => 'استمع إلى مرشدك';

  @override
  String get guideStop => 'إيقاف';

  @override
  String get guidePreviewNote =>
      'معاينة: وجه دليلك الذكي بصوت هاتفك. المحادثة تأتي لاحقًا.';

  @override
  String get guideVoiceFallback =>
      'لا يوجد في هاتفك صوت لهذه اللغة بعد، لذا يتحدث المرشد بالإنجليزية.';

  @override
  String get todayPickTrip => 'في أي رحلة نحن؟';

  @override
  String get todayChooseTrip => 'اختر رحلة';

  @override
  String get guideNoVoice =>
      'لا يوجد في هذا الهاتف صوت مثبّت للتحدث، لذا يعرض المرشد كلماته كتعليقات فقط.';

  @override
  String get childCardDeleteWaiting =>
      'لا تزال الصورة قيد الحفظ، لذلك لم تُحذف البطاقة. اضغط «حذف» مرة أخرى بعد لحظة.';

  @override
  String linaAndYou(String name) {
    return '$name وأنت';
  }

  @override
  String get linaAndYouHint => 'اسمها، وما تناديك به، وما تتذكره';

  @override
  String get guideNotPerson => 'مرشدتك بالذكاء الاصطناعي، وليست إنسانًا';

  @override
  String get guideNameLabel => 'اسمها';

  @override
  String guideNameHint(String name) {
    return 'اتركه فارغًا لاستخدام $name.';
  }

  @override
  String get callMeLabel => 'ما تناديك به';

  @override
  String get callMeNotSet => 'غير محدد';

  @override
  String get callMeHint =>
      'محفوظ على هذا الهاتف. قد تتضمنه النسخة الاحتياطية لهاتفك.';

  @override
  String get toneLabel => 'طريقة كلامها';

  @override
  String get toneFriendly => 'ودودة';

  @override
  String get toneProfessional => 'مهنية';

  @override
  String get tonePlayful => 'مرحة';

  @override
  String toneNote(String name) {
    return 'ستستخدم $name هذا عندما تستطيع التحدث معك.';
  }

  @override
  String memoriesTitle(String name) {
    return 'ما تتذكره $name';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'محفوظة على هذا الهاتف؛ وقد تتضمنها النسخة الاحتياطية للهاتف نفسه. أثناء حديثك مع $name تقرؤها عندما تفيد، وتُرسل إلى Gemini من Google مع محادثتك. احذف ما تشاء في أي وقت.';
  }

  @override
  String get memoriesEmpty =>
      'لا شيء بعد. أضف أشياء تريدها أن تتذكرها، مثل حساسية أو طعامك المفضل.';

  @override
  String get memoryAdd => 'أضف شيئًا';

  @override
  String get memoryAddHint => 'مثال: لديّ حساسية من المكسرات';

  @override
  String get memoryForget => 'انسَ هذا';

  @override
  String get memoriesForgetAll => 'انسَ كل شيء';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'هل تريد أن تنسى $name كل ما تتذكره؟ لا يمكن التراجع عن ذلك.';
  }

  @override
  String get memoryForgotten => 'نُسي';

  @override
  String get actionUndo => 'تراجع';

  @override
  String memoriesFull(String name) {
    return 'تحتفظ $name بما يصل إلى 50 شيئًا. احذف واحدًا لإضافة آخر.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'مرحبًا يا $you! أنا $name، مرشدتك بالذكاء الاصطناعي. سأساعدك في معرفة طريقك والتحدث مع الناس والبقاء آمنًا في رحلتك.';
  }

  @override
  String guideRecovered(String name) {
    return 'تعذّرت قراءة بعض ما تتذكره $name، فحُفظ جانبًا على هذا الهاتف. راجع القائمة وأضف ما ينقص.';
  }

  @override
  String get undoChangedSince => 'تغيّر منذ ذلك الحين، لذا لا يمكن التراجع.';

  @override
  String helpEmergencyIn(String country) {
    return 'الطوارئ في $country';
  }

  @override
  String get helpNoTrip =>
      'أضف رحلة مع وجهتها لترى أرقام الطوارئ في ذلك البلد هنا. أرقام أي بلد على بُعد نقرة واحدة في الأسفل.';

  @override
  String get helpAllCountries => 'أرقام الطوارئ لأي بلد';

  @override
  String get helpDialerNote =>
      'يفتح الزر لوحة الاتصال في هاتفك والرقم مكتوب؛ أنت من يضغط اتصال. يعمل دون إنترنت.';

  @override
  String helpCannotCall(String number) {
    return 'لا يستطيع هذا الجهاز فتح مكالمة هاتفية. اطلب $number من هاتف.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'أيضًا: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'جرّب وجه $name المرئي (تجربة)';
  }

  @override
  String get faceTestTitle => 'الوجه المرئي (تجربة)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'تجربة لوجه واقعي يتحدث بصوت $name المباشر. تستخدم الإنترنت، وتستمر الجلسة $minutes دقائق على الأكثر.';
  }

  @override
  String get faceTestStart => 'ابدأ';

  @override
  String faceTestSayHello(String name) {
    return 'اطلب من $name أن تلقي التحية';
  }

  @override
  String get faceTestHelloPrompt =>
      'من فضلك رحّبي بي بحرارة في جملة أو جملتين قصيرتين، وأخبريني بما يمكنك مساعدتي فيه في رحلتي.';

  @override
  String get faceTestConnecting => 'جارٍ الاتصال…';

  @override
  String get faceTestEnded => 'انتهت الجلسة.';

  @override
  String get faceTestUnavailable =>
      'الوجه المرئي غير متاح الآن. يُرجى المحاولة لاحقًا.';

  @override
  String get faceTestLimit =>
      'نفدت جلسات الوجه المرئي لهذا اليوم. يُرجى المحاولة غدًا.';

  @override
  String get faceTestOffline =>
      'لا يوجد اتصال. تحقّق من الإنترنت وحاول مرة أخرى.';

  @override
  String guideVoiceNote(String name) {
    return 'تتحدث $name بصوت ذكاء اصطناعي طبيعي عندما تكون متصلًا بالإنترنت، وبصوت هاتفك في غير ذلك.';
  }

  @override
  String convTalk(String name) {
    return 'تحدّث مع $name';
  }

  @override
  String get convStart => 'ابدأ الحديث';

  @override
  String get convEnd => 'إنهاء المحادثة';

  @override
  String get convConnecting => 'جارٍ الاتصال…';

  @override
  String get convListening => 'أستمع… تحدّث متى شئت.';

  @override
  String convSpeaking(String name) {
    return '$name تتحدث…';
  }

  @override
  String get convInterrupt => 'مقاطعة';

  @override
  String get convEnded => 'انتهت المحادثة.';

  @override
  String convUnavailable(String name) {
    return 'التحدث مع $name غير متاح الآن. يُرجى المحاولة لاحقًا.';
  }

  @override
  String get convLimit => 'نفدت محادثات اليوم. يُرجى المحاولة غدًا.';

  @override
  String convMicDenied(String name) {
    return 'الميكروفون مغلق لتطبيق TravelBuddy. يمكنك الكتابة إلى $name بدلًا من ذلك، أو السماح بالميكروفون من إعدادات الهاتف.';
  }

  @override
  String convTypeHint(String name) {
    return 'اكتب إلى $name';
  }

  @override
  String get convSend => 'إرسال';

  @override
  String get convYou => 'أنت';

  @override
  String convPrivacy(String name) {
    return '$name ذكاء اصطناعي. ما تقوله يُرسل إلى Gemini من Google للرد عليك؛ ولا يتلقاه خادم TravelBuddy.';
  }

  @override
  String get walletIntro =>
      'تذاكر وتصاريح وحجوزات محفوظة على هذا الهاتف. تفتح دون إنترنت.';

  @override
  String get walletAdd => 'إضافة تذكرة أو تصريح';

  @override
  String get walletEmpty =>
      'لا شيء هنا بعد. أضف صورة تذكرة أو تصريح أو حجز لتبقى معك.';

  @override
  String get walletSectionReady => 'جاهزة للاستخدام';

  @override
  String get walletSectionUpcoming => 'قادمة';

  @override
  String get walletSectionPast => 'مستخدمة أو منتهية';

  @override
  String get walletKindTicket => 'تذكرة';

  @override
  String get walletKindPass => 'تصريح';

  @override
  String get walletKindBooking => 'حجز';

  @override
  String get walletKindDocument => 'مستند';

  @override
  String get walletStatusValid => 'صالحة';

  @override
  String get walletStatusUpcoming => 'ليست صالحة بعد';

  @override
  String get walletStatusExpired => 'منتهية';

  @override
  String get walletStatusUsed => 'مستخدمة';

  @override
  String walletExpiredBanner(String date) {
    return 'انتهت في $date. لم تعد صالحة.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'صالحة من $date.';
  }

  @override
  String get walletUsedBanner => 'حددت هذا كمستخدم.';

  @override
  String get walletMarkUsed => 'تحديد كمستخدم';

  @override
  String get walletMarkNotUsed => 'تحديد كغير مستخدم';

  @override
  String get walletEdit => 'تعديل';

  @override
  String get walletEditTitle => 'تذكرة أو تصريح';

  @override
  String get walletFieldKind => 'ما هو';

  @override
  String get walletFieldTitle => 'الاسم';

  @override
  String get walletFieldTitleHint => 'مثال: قطار طوكيو إلى كيوتو';

  @override
  String get walletFieldHolder => 'لمن هو';

  @override
  String get walletFieldHolderHint => 'اتركه فارغًا إذا كان لك';

  @override
  String get walletFieldNotes => 'رقم الحجز، المقعد، ملاحظات';

  @override
  String get walletDates => 'تواريخ الاستخدام';

  @override
  String get walletDatesNone => 'لم تُحدد تواريخ';

  @override
  String get walletDatesChoose => 'اختيار التواريخ';

  @override
  String get walletDatesClear => 'مسح التواريخ';

  @override
  String get walletNeedTitle => 'أعطه اسمًا.';

  @override
  String get walletPrivacy =>
      'يبقى على هذا الهاتف فقط. تُحفظ الصورة كما التُقطت تمامًا.';

  @override
  String walletDeleteConfirm(String title) {
    return 'حذف $title وصورته؟';
  }

  @override
  String get walletRecovered =>
      'تعذّرت قراءة بعض عناصر المحفظة المحفوظة ووُضعت جانبًا على هذا الهاتف. راجع القائمة وأضف ما ينقص.';

  @override
  String get walletNoPhoto => 'لا توجد صورة';

  @override
  String get walletPhotoHint =>
      'قرّب بإصبعين. إذا لم يستطع الماسح قراءتها، ارفع سطوع الشاشة.';

  @override
  String get walletDeleteWaiting =>
      'ما زالت الصورة تُحفظ، لذا لم يُحذف العنصر. حاول الحذف مرة أخرى بعد قليل.';

  @override
  String walletForHolder(String name) {
    return 'لـ $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'من $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'حتى $date';
  }

  @override
  String interpIntro(String name) {
    return 'تحدّثا بالتناوب، جملة واحدة في كل مرة. تقول $name كل جملة باللغة الأخرى بصوت عالٍ وعلى الشاشة.';
  }

  @override
  String get interpYouSpeak => 'أنت تتحدث';

  @override
  String get interpTheySpeak => 'هم يتحدثون';

  @override
  String get interpChoose => 'اختر لغة';

  @override
  String get interpSwap => 'تبديل اللغتين';

  @override
  String get interpSame => 'اختر لغتين مختلفتين.';

  @override
  String get interpStart => 'بدء الترجمة';

  @override
  String get interpHeard => 'المسموع';

  @override
  String get interpTranslation => 'الترجمة';

  @override
  String get interpTypeHint => 'اكتب للترجمة';

  @override
  String interpPrivacy(String name) {
    return '$name ذكاء اصطناعي وقد تخطئ: في الأمور الطبية أو القانونية أو المتعلقة بالسلامة، تحقّق من مختص. ما يُقال يُرسل إلى Gemini من Google لترجمته؛ ولا يتلقاه خادم TravelBuddy.';
  }

  @override
  String get tripFindFlights => 'البحث عن رحلات طيران';

  @override
  String get tripFindStays => 'البحث عن إقامة';

  @override
  String get tripHandoffNote =>
      'يفتح موقع المزوّد نفسه. الأسعار والحجز والدفع لديه؛ وTravelBuddy ليس طرفًا في الحجز.';

  @override
  String get tripHandoffFailed => 'تعذّر فتح الموقع. يُرجى المحاولة مرة أخرى.';

  @override
  String get budgetTitle => 'ميزانية الرحلة';

  @override
  String get budgetOpen => 'الميزانية';

  @override
  String budgetCardTotal(String amount) {
    return 'الميزانية: $amount';
  }

  @override
  String get budgetCardNoDates =>
      'الميزانية محددة: أضف التواريخ لرؤية الإجمالي';

  @override
  String get budgetIntro =>
      'تقديراتك الخاصة بعملة واحدة. يجمعها TravelBuddy بدقة؛ وقد تختلف الأسعار في مواقع الحجز.';

  @override
  String get budgetCurrency => 'العملة';

  @override
  String get budgetFlights => 'الطيران، للشخص';

  @override
  String get budgetStay => 'الإقامة، لليلة';

  @override
  String get budgetTransport => 'المواصلات المحلية، للشخص في اليوم';

  @override
  String get budgetFood => 'الطعام، للشخص في اليوم';

  @override
  String get budgetActivities => 'الأنشطة والتذاكر، الإجمالي';

  @override
  String budgetMargin(int percent) {
    return 'هامش للطوارئ: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص',
      many: '$count شخصًا',
      few: '$count أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة',
      many: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتان',
      one: 'ليلة واحدة',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'المجموع الفرعي';

  @override
  String budgetMarginLine(int percent) {
    return 'هامش $percent%';
  }

  @override
  String get budgetTotal => 'الإجمالي';

  @override
  String get budgetNeedDates => 'أضف تواريخ الرحلة لحساب الليالي والأيام.';

  @override
  String get budgetRemove => 'إزالة الميزانية';

  @override
  String get budgetBadAmount => 'استخدم أرقامًا صحيحة حتى 100,000,000.';

  @override
  String get convTapToTalk => 'انقر للتحدث';

  @override
  String get convTapToTalkHint =>
      'للأماكن المزدحمة: لا يسجّل الميكروفون إلا بين «تحدّث» و«تم».';

  @override
  String get convSpeak => 'تحدّث';

  @override
  String get convDone => 'تم';

  @override
  String get convTapToSpeakStatus => 'انقر «تحدّث» عندما تكون جاهزًا.';

  @override
  String get interpShowCard => 'عرض بملء الشاشة';

  @override
  String get privacyTitle => 'بياناتك وخصوصيتك';

  @override
  String get privacySubtitle => 'ما يبقى على هذا الهاتف، وما يغادره، وحذفه';

  @override
  String get privacyOnPhone => 'محفوظ على هذا الهاتف فقط';

  @override
  String privacyMemories(String name) {
    return 'ما تتذكره $name';
  }

  @override
  String get privacyLeaves => 'ما يغادر هاتفك، فقط عند استخدامه';

  @override
  String privacyLina(String name) {
    return 'التحدث مع $name والمترجم: ما تقوله يُرسل إلى Gemini من Google للرد عليه أو ترجمته، مع ما تقرؤه $name من التطبيق لتجيبك، مثل رحلة أو تذكرة أو دواء أو ما تتذكره. لا يتلقاه خادم TravelBuddy.';
  }

  @override
  String privacyFace(String name) {
    return 'الوجه المرئي لـ $name: يُرسل صوت $name فقط إلى Simli لتحريك وجهها. أما صوتك فلا.';
  }

  @override
  String get privacyServer =>
      'خادم TravelBuddy: رمز تثبيت عشوائي لحساب الاستخدام اليومي. لا اسم ولا رحلة ولا كلمات.';

  @override
  String get privacyBooking =>
      'البحث عن رحلات وإقامات: ما تبحث عنه (الأماكن والتواريخ وعدد المسافرين) يمر عبر خادم TravelBuddy إلى مزوّد السفر Duffel؛ ورابط الحجز يرسله مباشرة إلى ذلك الموقع عند النقر عليه. عند الحجز في التطبيق تذهب أسماء المسافرين وتواريخ ميلادهم وبريدهم وهاتفهم بالطريقة نفسها إلى Duffel وشركة الطيران أو الفندق. لا يحتفظ خادمنا بأي شيء منها.';

  @override
  String get privacyNoTracking => 'لا إعلانات، ولا تتبّع، ولا تحليلات.';

  @override
  String get privacyPermissions => 'الأذونات';

  @override
  String get privacyPermissionsText =>
      'يُطلب الميكروفون والكاميرا والصور والإشعارات عند الحاجة إليها أول مرة. ويمكنك تغييرها في أي وقت.';

  @override
  String get privacyOpenSettings => 'فتح إعدادات الهاتف';

  @override
  String get privacyDelete => 'حذف كل شيء';

  @override
  String get privacyDeleteText =>
      'يحذف كل ما هو مدرج تحت «محفوظ على هذا الهاتف فقط» مع صوره وتذكيراته ونسخه الاحتياطية. وتبقى الإعدادات.';

  @override
  String get privacyDeleteConfirm =>
      'حذف كل شيء على هذا الهاتف؟ لا يمكن التراجع عن ذلك.';

  @override
  String get privacyDeleted => 'تم حذف كل شيء.';

  @override
  String get rideTitle => 'سجلات الرحلات';

  @override
  String get rideSubtitle =>
      'قبل ركوب سيارة أجرة أو سيارة نقل: صورتها ورقم لوحتها، جاهزان للمشاركة.';

  @override
  String get rideAdd => 'تسجيل رحلة';

  @override
  String get rideEmpty =>
      'لا توجد رحلات مسجّلة. قبل الركوب، صوّر السيارة ودوّن رقم لوحتها.';

  @override
  String get ridePlate => 'رقم اللوحة';

  @override
  String get rideCar => 'السيارة: اللون والطراز والشركة';

  @override
  String get rideDriver => 'اسم السائق إن كان ظاهرًا';

  @override
  String get rideNeedPlate => 'أدخل رقم اللوحة.';

  @override
  String get rideShare => 'مشاركة مع شخص';

  @override
  String rideShareText(String time, String plate) {
    return 'رحلة في $time: رقم اللوحة $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'السيارة: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'السائق: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'يُحفظ على هذا الهاتف لمدة $days يومًا ثم يُحذف. ولا يُشارك إلا عند النقر على «مشاركة».';
  }

  @override
  String get rideDeleteConfirm => 'حذف سجل الرحلة هذا وصورته؟';

  @override
  String get meetTitle => 'نقطة الالتقاء';

  @override
  String get meetHint =>
      'في مكان مزدحم، اختر مكانًا للالتقاء إذا افترقتم. تظهره كل بطاقة طفل حتى ينتهي.';

  @override
  String get meetSet => 'تحديد نقطة التقاء';

  @override
  String get meetChange => 'تغيير';

  @override
  String get meetRemove => 'إزالة';

  @override
  String get meetPlace => 'مكان الالتقاء';

  @override
  String get meetPlaceHint => 'مثال: تحت الساعة الكبيرة في القاعة الرئيسية';

  @override
  String get meetNote => 'كيفية الوصول إليه (اختياري)';

  @override
  String get meetUntil => 'يظهر حتى';

  @override
  String get meetUntil2h => 'بعد ساعتين';

  @override
  String get meetUntil4h => 'بعد 4 ساعات';

  @override
  String get meetUntilToday => 'نهاية اليوم';

  @override
  String get meetUntilTomorrow => 'نهاية الغد';

  @override
  String get meetNeedPlace => 'حدّد مكان الالتقاء.';

  @override
  String meetActive(String time) {
    return 'حتى $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'نقطة الالتقاء: $place';
  }

  @override
  String get costTitle => 'التكاليف المشتركة';

  @override
  String get costOpen => 'المصاريف';

  @override
  String costCardTotal(String amount) {
    return 'المُنفق: $amount';
  }

  @override
  String get costIntro =>
      'ما تنفقه المجموعة، مقسومًا بالتساوي بين من تختارهم. يجمعه TravelBuddy بدقة ويوضح من يدين لمن.';

  @override
  String get costAdd => 'إضافة مصروف';

  @override
  String get costEmpty => 'لا مصاريف بعد.';

  @override
  String get costTotal => 'إجمالي المُنفق';

  @override
  String costOfBudget(String amount) {
    return 'من ميزانية $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'التسوية بعملة $currency';
  }

  @override
  String get costPeople => 'من دفع ومن عليه';

  @override
  String costGetsBack(String amount) {
    return 'يستردّ $amount';
  }

  @override
  String costOwes(String amount) {
    return 'عليه $amount';
  }

  @override
  String get costEven => 'متعادل';

  @override
  String get costSettle => 'للتسوية';

  @override
  String costPays(String from, String to, String amount) {
    return '$from يدفع لـ $to مبلغ $amount';
  }

  @override
  String get costAllSettled => 'الجميع متعادلون.';

  @override
  String get costEditTitle => 'مصروف';

  @override
  String get costWhat => 'ما هو';

  @override
  String get costAmount => 'المبلغ';

  @override
  String costRate(String from, String to) {
    return '1 $from بعملة $to';
  }

  @override
  String costRateNote(String date) {
    return 'سعر أدخلته في $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'أدخل سعر الصرف لـ $currency.';
  }

  @override
  String get costPaidBy => 'دفعه';

  @override
  String get costSplit => 'يتقاسمه';

  @override
  String get costKind => 'النوع';

  @override
  String get costKindFlights => 'طيران';

  @override
  String get costKindStay => 'إقامة';

  @override
  String get costKindTransport => 'مواصلات';

  @override
  String get costKindFood => 'طعام';

  @override
  String get costKindActivities => 'أنشطة';

  @override
  String get costKindOther => 'أخرى';

  @override
  String get costNeedTitle => 'اذكر ما هو.';

  @override
  String get costBadAmount => 'أدخل مبلغًا مثل 12.50.';

  @override
  String get costNeedSplit => 'اختر من يتقاسمه.';

  @override
  String get costDeleteConfirm => 'إزالة هذا المصروف؟';

  @override
  String get costGetsBackShort => 'يستردّ';

  @override
  String get costOwesShort => 'عليه';

  @override
  String get helpMoreDetails => 'أرقام أخرى';

  @override
  String linaDidChange(String name) {
    return 'أجرت $name هذا التغيير.';
  }

  @override
  String get tripPlan => 'الخطة';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'الوصول';

  @override
  String planDay(int n) {
    return 'اليوم $n';
  }

  @override
  String planNote(String name, String date) {
    return 'بحثت $name في $date. قد تتغير الأماكن والمواعيد والأسعار: تحقّق قبل الحجز أو الذهاب.';
  }

  @override
  String get planSources => 'المصادر';

  @override
  String get convSearchSuggestions => 'اقتراحات البحث من Google';

  @override
  String get planRemove => 'إزالة الخطة';

  @override
  String get hereTitle => 'موقعك';

  @override
  String get hereSubtitle => 'مكانك ورابط خريطة، لتريه للسائق أو تشاركه';

  @override
  String hereWithin(int meters) {
    return 'بدقة نحو $meters م';
  }

  @override
  String hereAt(String time) {
    return 'حُدّد في $time';
  }

  @override
  String get hereOpenMaps => 'فتح في الخرائط';

  @override
  String get hereShare => 'مشاركة';

  @override
  String get hereUpdate => 'تحديد موقعي مجددًا';

  @override
  String get hereOff =>
      'خدمة الموقع متوقفة في هذا الهاتف. شغّلها لترى أين أنت.';

  @override
  String get hereDenied =>
      'لا يمكن لـ TravelBuddy استخدام موقعك. يمكنك السماح بذلك من إعدادات الهاتف.';

  @override
  String get hereFailed =>
      'تعذّر العثور على موقعك. حاول مجددًا، ويفضَّل في مكان مفتوح.';

  @override
  String get hereOpenSettings => 'فتح الإعدادات';

  @override
  String get hereFinding => 'جارٍ تحديد موقعك…';

  @override
  String privacyLocation(String name) {
    return 'موقعك: فقط عندما تسأل أنت أو $name، يُرسل مع سؤالك إلى Gemini من Google، ولا يُحفظ على أي خادم.';
  }

  @override
  String convShowLina(String name) {
    return 'أرِ $name';
  }

  @override
  String get convPhotoTake => 'التقاط صورة';

  @override
  String get convPhotoChoose => 'اختيار صورة';

  @override
  String get convPhotoPrompt =>
      'انظري إلى هذه الصورة وقولي لي ماذا تعني وماذا أفعل.';

  @override
  String convPhotoShown(String name) {
    return '$name تنظر إلى هذه';
  }

  @override
  String privacyCamera(String name) {
    return 'الصور التي تريها لـ $name: تُرسل إلى Gemini من Google فقط عند النقر على «أرِ»، ولا تُحفظ أبدًا.';
  }

  @override
  String guideVideoFace(String name) {
    return 'وجه $name المرئي';
  }

  @override
  String get guideVideoFaceHint =>
      'عند الإيقاف: يبدأ صوتها أسرع ويبقى سلسًا مع الاتصال الضعيف.';

  @override
  String get dirTitle => 'الاتجاهات';

  @override
  String get dirFrom => 'من';

  @override
  String get dirTo => 'إلى';

  @override
  String get dirFromHere => 'موقعك الآن';

  @override
  String get dirModeDriving => 'سيارة أو أجرة';

  @override
  String get dirModeWalking => 'سيرًا';

  @override
  String get dirModeTransit => 'مواصلات عامة';

  @override
  String get dirModeBicycling => 'دراجة';

  @override
  String get dirShare => 'مشاركة المسار';

  @override
  String dirNote(String name) {
    return 'ملاحظة $name';
  }

  @override
  String get dirMapsNote =>
      'تفتح الخريطة وحركة المرور والأوقات في تطبيق الخرائط.';

  @override
  String walletShareTip(String name) {
    return 'التذاكر في البريد أو الملفات: شاركها مع TravelBuddy، أو أرِها لـ $name بالكاميرا.';
  }

  @override
  String get dirMapByGoogle => 'المسار: Google';

  @override
  String dirMinutes(int n) {
    return '$n د';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h س $m د';
  }

  @override
  String get placeDirections => 'الاتجاهات';

  @override
  String placePhotoBy(String author) {
    return 'صورة: $author';
  }

  @override
  String get placePhotosGoogle => 'الصور ومعلومات المكان من خرائط Google';

  @override
  String privacyMaps(String name) {
    return 'الأماكن والمسارات التي تعرضها $name: يُرسَل اسم المكان أو طرفا المسار عبر خادمنا إلى خرائط Google، وتُحمَّل صور Google وخريطتها من Google؛ ولا يُحفظ شيء.';
  }

  @override
  String get extraTraffic => 'شرطة المرور';

  @override
  String get extraTourist => 'مساعدة السياح';

  @override
  String get extraNonEmergency => 'الشرطة، لغير الطوارئ';

  @override
  String get extraMunicipal => 'الشرطة المحلية';

  @override
  String get extraCoastGuard => 'خفر السواحل';

  @override
  String get extraSea => 'الإنقاذ البحري';

  @override
  String get extraMountain => 'الإنقاذ الجبلي';

  @override
  String get extraSearchRescue => 'البحث والإنقاذ';

  @override
  String get extraCivil => 'الدفاع المدني';

  @override
  String get extraGas => 'تسرب الغاز';

  @override
  String get extraElectricity => 'انقطاع الكهرباء';

  @override
  String get extraWater => 'طوارئ المياه';

  @override
  String get extraPoison => 'مركز السموم';

  @override
  String get extraRoad => 'المساعدة على الطريق';

  @override
  String get extraChildren => 'خط مساعدة الأطفال';

  @override
  String get extraCrisis => 'خط الأزمات';

  @override
  String get extraViolence => 'العنف الأسري';

  @override
  String get extraDoctor => 'طبيب، لغير الطوارئ';

  @override
  String get extraForest => 'حرائق الغابات';

  @override
  String get extraDeaf => 'رسائل نصية للصم';

  @override
  String get extraMobile => 'من الهاتف المحمول';

  @override
  String get extraSourceEnglish => 'المزيد من المصدر، بالإنجليزية';

  @override
  String talkLimitNext(String time) {
    return 'انتهت محادثات اليوم. تبدأ المحادثات الجديدة في $time.';
  }

  @override
  String get talkLimitStill => 'هذه تعمل دون محادثة، حتى دون اتصال:';

  @override
  String get talkLimitHelp => 'أرقام الطوارئ';

  @override
  String get talkLimitWallet => 'تذاكرك ومستنداتك';

  @override
  String get talkLimitToday => 'خطة اليوم';

  @override
  String convLeft(int count) {
    return 'المحادثات المتبقية اليوم: $count';
  }

  @override
  String get extraAdvice => 'خط المشورة في الطوارئ';

  @override
  String helpDialKeypad(String number) {
    return 'تم نسخ $number. لا يتصل iPhone بالأرقام التي فيها # أو * إلا من لوحة الأرقام: افتح تطبيق الهاتف والصق الرقم ثم اتصل.';
  }

  @override
  String get extraFreeCall => 'مكالمة مجانية';

  @override
  String get extraPaidCall => 'تُطبَّق رسوم الاتصال';

  @override
  String get photoCameraOff =>
      'الكاميرا متوقفة لتطبيق TravelBuddy. اختر صورة بدلًا من ذلك، أو اسمح بالكاميرا في إعدادات الهاتف.';

  @override
  String get photoLibraryOff =>
      'لا يمكن لتطبيق TravelBuddy رؤية صورك. التقط صورة بدلًا من ذلك، أو اسمح بالصور في إعدادات الهاتف.';

  @override
  String get walletPhotoAdd => 'أضف صورة له';

  @override
  String get walletSectionDetails => 'التفاصيل';

  @override
  String get medYourPlans => 'أدويتك';

  @override
  String get flightsTitle => 'الرحلات الجوية';

  @override
  String get flightsFrom => 'من';

  @override
  String get flightsTo => 'إلى';

  @override
  String get flightsChoosePlace => 'اختر مطارًا أو مدينة';

  @override
  String get flightsPlaceHint => 'مدينة أو مطار';

  @override
  String get flightsPlaceNone => 'لا يوجد مطار أو مدينة بهذا الاسم.';

  @override
  String get flightsSwap => 'تبديل المغادرة والوصول';

  @override
  String get flightsDates => 'التواريخ';

  @override
  String get flightsDepart => 'المغادرة';

  @override
  String get flightsReturn => 'العودة';

  @override
  String get flightsOneWay => 'اجعلها ذهابًا فقط';

  @override
  String get flightsAddReturn => 'إضافة رحلة عودة';

  @override
  String get flightsWho => 'المسافرون';

  @override
  String get flightsAdults => 'البالغون';

  @override
  String flightsChildAge(int number) {
    return 'عمر الطفل $number';
  }

  @override
  String get flightsAddChild => 'إضافة طفل';

  @override
  String get flightsRemoveChild => 'إزالة هذا الطفل';

  @override
  String get flightsCabin => 'الدرجة';

  @override
  String get flightsCabinEconomy => 'السياحية';

  @override
  String get flightsCabinPremium => 'السياحية المميزة';

  @override
  String get flightsCabinBusiness => 'رجال الأعمال';

  @override
  String get flightsCabinFirst => 'الأولى';

  @override
  String get flightsNonstop => 'رحلات مباشرة فقط';

  @override
  String get flightsSearch => 'ابحث عن رحلات';

  @override
  String get flightsNeedPlaces => 'اختر مدينتي المغادرة والوصول.';

  @override
  String get flightsPaidToProvider =>
      'تأتي الأسعار مباشرة من شركات الطيران، شاملة الضرائب والرسوم. يذهب الدفع إلى شركة الطيران عبر شريك الحجز لدينا.';

  @override
  String get flightsSearching => 'نسأل شركات الطيران عن الأسعار…';

  @override
  String get flightsNone => 'لا توجد رحلات مطابقة.';

  @override
  String get flightsNoneHint =>
      'جرّب تواريخ أخرى أو مطارًا قريبًا، أو اسمح بالتوقفات.';

  @override
  String get flightsSortCheapest => 'الأرخص';

  @override
  String get flightsSortFastest => 'الأسرع';

  @override
  String get flightsSortEarliest => 'الأبكر';

  @override
  String get flightsNonstopLabel => 'مباشرة';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توقف',
      many: '$count توقفًا',
      few: '$count توقفات',
      two: 'توقفان',
      one: 'توقف واحد',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مسافر',
      many: '$count مسافرًا',
      few: '$count مسافرين',
      two: 'مسافران',
      one: 'مسافر واحد',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حقيبة مسجلة',
      many: '$count حقيبة مسجلة',
      few: '$count حقائب مسجلة',
      two: 'حقيبتان مسجلتان',
      one: 'حقيبة مسجلة واحدة',
      zero: 'بلا حقيبة مسجلة',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حقيبة مقصورة',
      many: '$count حقيبة مقصورة',
      few: '$count حقائب مقصورة',
      two: 'حقيبتا مقصورة',
      one: 'حقيبة مقصورة واحدة',
      zero: 'بلا حقيبة مقصورة',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'قابلة للاسترداد';

  @override
  String get flightsNotRefundable => 'غير قابلة للاسترداد';

  @override
  String get flightsTotalIncluded => 'الإجمالي للجميع، شامل الضرائب والرسوم';

  @override
  String get flightsTestMode =>
      'وضع الاختبار: أسعار تجريبية من شركة الطيران التجريبية لدى المزوّد. لا يُحجز أو يُدفع شيء فعليًا.';

  @override
  String get flightsOff =>
      'البحث عن الرحلات في TravelBuddy غير متاح الآن. هذه التواريخ جاهزة في Google Flights.';

  @override
  String get flightsLimit =>
      'استخدمت عمليات البحث عن الرحلات لهذا اليوم. حاول مجددًا غدًا.';

  @override
  String get flightsOffline =>
      'شركات الطيران لا تستجيب. تحقق من اتصالك وحاول مجددًا.';

  @override
  String get flightsRetry => 'حاول مجددًا';

  @override
  String get flightsOpenGoogle => 'فتح Google Flights';

  @override
  String get flightsOfferGone =>
      'هذا السعر لم يعد متاحًا. ابحث مجددًا عن الأسعار الحالية.';

  @override
  String get flightsRefused =>
      'لم تقبل شركة الطيران هذه البيانات. تحقق من الأسماء وتاريخ الميلاد.';

  @override
  String get flightsUnconfirmed =>
      'لم يصل رد شركة الطيران. تحقق من بريدك الإلكتروني بحثًا عن تأكيد قبل المحاولة مجددًا.';

  @override
  String get flightsBookingOff =>
      'الحجز داخل TravelBuddy سيفتح قريبًا. حتى ذلك الحين، احجز هذا السعر لدى شركة الطيران أو على Google Flights.';

  @override
  String get flightsSearchAgain => 'ابحث مجددًا';

  @override
  String get flightsReview => 'المراجعة والحجز';

  @override
  String get flightsTotalToPay => 'الإجمالي المستحق';

  @override
  String flightsTaxIncluded(String amount) {
    return 'يشمل $amount ضرائب ورسومًا';
  }

  @override
  String get flightsCheckingPrice => 'نتحقق من السعر لدى شركة الطيران…';

  @override
  String flightsPriceChecked(String time) {
    return 'تم التحقق من السعر لدى شركة الطيران عند $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'تغيّر السعر من $was إلى $now. راجعه قبل الحجز.';
  }

  @override
  String get flightsOutbound => 'الذهاب';

  @override
  String flightsLayover(String time, String place) {
    return '$time لتغيير الطائرة في $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'تشغّلها $airline';
  }

  @override
  String get flightsRules => 'الحقائب والشروط';

  @override
  String get flightsChanges => 'التغيير';

  @override
  String get flightsRefunds => 'الاسترداد';

  @override
  String get flightsRuleYes => 'مسموح';

  @override
  String flightsRuleFee(String amount) {
    return 'مسموح، برسوم $amount';
  }

  @override
  String get flightsRuleNo => 'غير مسموح';

  @override
  String get flightsRuleAsk => 'اسأل شركة الطيران';

  @override
  String flightsTraveler(int number) {
    return 'المسافر $number';
  }

  @override
  String get flightsAdult => 'بالغ';

  @override
  String get flightsChild => 'طفل';

  @override
  String get flightsNamesAsPassport => 'الأسماء كما في جواز السفر تمامًا.';

  @override
  String get flightsTitleField => 'اللقب';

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
  String get flightsGivenNames => 'الاسم الأول';

  @override
  String get flightsFamilyName => 'اسم العائلة';

  @override
  String get flightsBornOn => 'تاريخ الميلاد';

  @override
  String get flightsSex => 'الجنس، كما في جواز السفر';

  @override
  String get flightsFemale => 'أنثى';

  @override
  String get flightsMale => 'ذكر';

  @override
  String get flightsContact => 'وسيلة تواصل شركة الطيران';

  @override
  String get flightsContactHint =>
      'ترسل شركة الطيران تغييرات المواعيد والتأخيرات إلى هنا.';

  @override
  String get flightsEmail => 'البريد الإلكتروني';

  @override
  String get flightsPhone => 'رقم الجوال مع رمز الدولة';

  @override
  String get flightsAccept =>
      'راجعت الأسماء وأوافق على شروط النقل لدى شركة الطيران.';

  @override
  String get flightsConditions => 'شروط النقل لدى شركة الطيران';

  @override
  String get flightsMissing => 'املأ بيانات كل مسافر للحجز.';

  @override
  String get flightsBadEmail => 'أدخل بريدًا إلكترونيًا صالحًا.';

  @override
  String get flightsBadPhone => 'أدخل رقم الجوال مع + ورمز الدولة.';

  @override
  String get flightsAcceptFirst =>
      'ضع علامة في المربع للموافقة على شروط شركة الطيران.';

  @override
  String flightsBook(String amount) {
    return 'احجز مقابل $amount';
  }

  @override
  String get flightsBooking => 'نحجز لدى شركة الطيران…';

  @override
  String get flightsBooked => 'تم الحجز';

  @override
  String get flightsReference => 'رقم الحجز';

  @override
  String flightsReferenceHint(String airline) {
    return 'استخدمه لتسجيل الوصول وإدارة الحجز لدى $airline.';
  }

  @override
  String get flightsCopy => 'نسخ رقم الحجز';

  @override
  String get flightsCopied => 'تم نسخ رقم الحجز';

  @override
  String get flightsTotalPaid => 'الإجمالي المدفوع';

  @override
  String get flightsSavedWallet => 'حُفظ في محفظتك مع رقم الحجز.';

  @override
  String get flightsDone => 'تم';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'رحلة من $from إلى $to';
  }

  @override
  String get flightsTestBooking => 'حجز تجريبي: ليس تذكرة حقيقية.';

  @override
  String flightsHours(int h) {
    return '$h س';
  }

  @override
  String get travelerChild => 'طفل دون 18 عامًا';

  @override
  String get travelerChildAge => 'العمر اليوم';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age سنة',
      many: '$age سنة',
      few: '$age سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
      zero: 'أقل من سنة',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return 'العمر $age';
  }

  @override
  String get staysTitle => 'الفنادق';

  @override
  String get staysWhere => 'مكان الإقامة';

  @override
  String get staysChoosePlace => 'اختر مدينة أو منطقة';

  @override
  String get staysSearch => 'ابحث عن فنادق';

  @override
  String get staysNeedPlace => 'اختر المكان الذي تريد الإقامة فيه.';

  @override
  String get staysTooLong => 'الإقامة 30 ليلة على الأكثر.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة',
      many: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتان',
      one: 'ليلة واحدة',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غرفة',
      many: '$count غرفة',
      few: '$count غرف',
      two: 'غرفتان',
      one: 'غرفة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'الغرف';

  @override
  String get staysPaidToProvider =>
      'الأسعار تأتي مباشرة من الفنادق، عن الإقامة كاملة. يذهب الدفع إلى الفندق عبر شريك الحجز لدينا.';

  @override
  String get staysSearching => 'نسأل الفنادق عن الأسعار…';

  @override
  String get staysTestMode =>
      'وضع الاختبار: فنادق تجريبية من نظام الاختبار لدى المزوّد. لا يُحجز أو يُخصم شيء فعلاً.';

  @override
  String get staysSortRating => 'الأعلى تقييمًا';

  @override
  String get staysNone =>
      'لا توجد فنادق هنا في هذه التواريخ. جرّب تواريخ أخرى أو منطقة قريبة.';

  @override
  String get staysOpenBookingCom => 'افتح Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'الإجمالي لـ $nights ليلة، شامل الضرائب',
      many: 'الإجمالي لـ $nights ليلة، شامل الضرائب',
      few: 'الإجمالي لـ $nights ليالٍ، شامل الضرائب',
      two: 'الإجمالي لليلتين، شامل الضرائب',
      one: 'الإجمالي لليلة واحدة، شامل الضرائب',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount في الفندق';
  }

  @override
  String staysStars(int count) {
    return 'فندق $count نجوم';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'اختر غرفة';

  @override
  String staysCheckInAfter(String time) {
    return 'تسجيل الوصول من $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'تسجيل المغادرة حتى $time';
  }

  @override
  String get staysNoRooms =>
      'لا توجد غرف متاحة في هذه التواريخ. جرّب تواريخ أخرى أو فندقًا آخر.';

  @override
  String get staysRoom => 'غرفة';

  @override
  String get staysLocalTimes => 'الأوقات بتوقيت هاتفك.';

  @override
  String get staysRoomOnly => 'غرفة فقط';

  @override
  String get staysBreakfast => 'الإفطار مشمول';

  @override
  String get staysHalfBoard => 'الإفطار والعشاء مشمولان';

  @override
  String get staysFullBoard => 'جميع الوجبات مشمولة';

  @override
  String get staysAllInclusive => 'شامل كليًا';

  @override
  String staysFreeCancelUntil(String when) {
    return 'إلغاء مجاني حتى $when';
  }

  @override
  String get staysPartRefund => 'قابل للاسترداد جزئيًا';

  @override
  String get staysNoRefund => 'غير قابل للاسترداد';

  @override
  String get staysPayAtHotel => 'الدفع في الفندق';

  @override
  String get staysChoose => 'اختر هذه الغرفة';

  @override
  String get staysYourStay => 'إقامتك';

  @override
  String get staysCancellation => 'الإلغاء';

  @override
  String staysRefundBefore(String amount, String when) {
    return 'استرداد $amount عند الإلغاء قبل $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'بالإضافة إلى $amount تُدفع في الفندق (مثل ضريبة المدينة)';
  }

  @override
  String get staysChecking => 'نتحقق من السعر مع الفندق…';

  @override
  String staysChecked(String time) {
    return 'تم التحقق من السعر مع الفندق الساعة $time';
  }

  @override
  String get staysBookingSoon =>
      'الحجز داخل TravelBuddy سيُتاح قريبًا. حتى ذلك الحين احجز هذه الغرفة على Booking.com؛ تواريخك وعدد الضيوف معبأة.';

  @override
  String get staysPayAtHotelNote =>
      'هذا السعر يُدفع في الفندق، لذا يُحجز مع الفندق: Booking.com معبأ بتواريخك وعدد الضيوف.';

  @override
  String get staysLeadGuest => 'الضيف';

  @override
  String get staysLeadGuestHint =>
      'تُحجز الغرفة بهذا الاسم. أحضر هوية مطابقة لتسجيل الوصول.';

  @override
  String get staysRequests => 'طلبات للفندق (اختياري)';

  @override
  String get staysRequestsHint =>
      'مثل غرفة هادئة أو وصول متأخر. دون معلومات صحية.';

  @override
  String get staysAccept =>
      'راجعت الاسم والتواريخ وأقبل شروط الإلغاء لدى الفندق.';

  @override
  String get staysAcceptFirst =>
      'ضع علامة لتأكيد الاسم والتواريخ وشروط الإلغاء.';

  @override
  String get staysOtherRooms => 'غرف أخرى';

  @override
  String get staysBooking => 'جارٍ الحجز مع الفندق…';

  @override
  String get staysReferenceHint =>
      'أظهره عند تسجيل الوصول واستخدمه لإدارة الحجز مع الفندق.';

  @override
  String get staysTestBooking => 'حجز تجريبي: ليس حجزًا حقيقيًا.';

  @override
  String get planNone => 'لا توجد خطة لهذه الرحلة';

  @override
  String planNoneBody(String name) {
    return 'اطلب من $name أن تخطط لها: تظهر خطتها مع مصادرها هنا.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'تدفع لـ $to مبلغ $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from يدفع لك مبلغ $amount';
  }

  @override
  String get hereTypeLabel => 'أو اكتب مكانك';

  @override
  String get hereTypeHint => 'شارع أو محطة أو معلم، مع المدينة';

  @override
  String get hereTypeUse => 'استخدم هذا المكان';

  @override
  String hereTypedNote(String name) {
    return 'كتبت هذا المكان. تستخدمه $name حتى يُسمح بموقع الهاتف.';
  }

  @override
  String get hereTypeAgain => 'اكتب مكانًا آخر';

  @override
  String get tripDraftRestored =>
      'كنت تضيف هذه الرحلة عندما أُغلق TravelBuddy. كل ما أدخلته ما زال هنا.';

  @override
  String get tripDraftStartOver => 'البدء من جديد';

  @override
  String get rideIdPhoto => 'بطاقة هوية السائق (اختياري)';

  @override
  String get rideIdPhotoNote =>
      'حيث يعرض السائقون بطاقة هوية، تساعد صورتها إن احتجت يومًا إلى العثور على السيارة.';

  @override
  String get ridePlace => 'مكان الركوب (اختياري)';

  @override
  String rideSharePlace(String place) {
    return 'مكان الركوب: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name تحتاج إلى موافقتك';
  }

  @override
  String get tapConfirm => 'تأكيد';

  @override
  String get tapNotNow => 'ليس الآن';

  @override
  String get tapRemember => 'تذكُّر هذا';

  @override
  String get tapForgetAll => 'نسيان كل ما تم تذكّره';

  @override
  String get tapAddTraveler => 'إضافة مسافر إلى الرحلة';

  @override
  String get tapDeleteTrip => 'حذف هذه الرحلة';

  @override
  String get tapSaveWallet => 'الحفظ في المحفظة';

  @override
  String get tapMarkUsed => 'وضع علامة مستخدَم';

  @override
  String get tapMarkNotUsed => 'وضع علامة غير مستخدَم';

  @override
  String get tapDeleteWallet => 'الحذف من المحفظة';

  @override
  String get tapSaveChildCard => 'حفظ بطاقة الطفل';

  @override
  String get tapDeleteChildCard => 'حذف بطاقة الطفل';

  @override
  String get tapConfirmMedicine => 'تأكيد الدواء وتشغيل تذكيراته';

  @override
  String get tapDeleteMedicine => 'حذف الدواء وسجله';

  @override
  String get tapRecordDose => 'تسجيل الجرعة';

  @override
  String get tapMedicineNames => 'تغيير طريقة عرض أسماء الأدوية في التذكيرات';

  @override
  String get tapSetting => 'تغيير إعداد';

  @override
  String get tapDeleteAll => 'حذف كل شيء على هذا الهاتف';

  @override
  String get tapDiscardSetAside => 'حذف النسخة المحفوظة بعد الاستعادة';

  @override
  String get tapGoAhead => 'متابعة';

  @override
  String get lostTitle => 'فقدان المحفظة أو البطاقات';

  @override
  String get lostSubtitle => 'خطوات هادئة بالترتيب';

  @override
  String get lostIntro => 'خطوة واحدة في كل مرة. انقر على الخطوة عند إنجازها.';

  @override
  String get lostDanger => 'في خطر أو مصاب؟ اتصل برقم الطوارئ أولًا.';

  @override
  String get lostEmergencyNumbers => 'أرقام الطوارئ';

  @override
  String get lostFindPolice => 'أقرب مركز شرطة';

  @override
  String get lostStepSearch =>
      'تحقّق من حقائبك وجيوبك، ثم تذكّر آخر مكان دفعت فيه. إن كان متجرًا أو سيارة أجرة فاتصل بهم.';

  @override
  String get lostStepBlock =>
      'أوقف بطاقاتك الآن حتى لو قد تظهر المحفظة: من تطبيق مصرفك أو عبر رقم الهاتف على موقعه.';

  @override
  String get lostStepPolice =>
      'أبلغ عنها في أقرب مركز شرطة واطلب رقم البلاغ: تطلبه المصارف وشركات التأمين.';

  @override
  String get lostStepPassport =>
      'إن كان جواز سفرك أو بطاقة هويتك فيها، فاتصل بسفارة بلدك أو قنصليته لاستبداله.';

  @override
  String get lostStepWallet =>
      'تذاكرك وبطاقات التنقل والحجوزات في محفظة TravelBuddy ما زالت على هذا الهاتف.';

  @override
  String get tapKeepsPhoto => 'تُحفظ الصورة التي عرضتها بوصفها الأصل.';

  @override
  String get staysWho => 'النزلاء';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نزيل',
      many: '$count نزيلًا',
      few: '$count نزلاء',
      two: 'نزيلان',
      one: 'نزيل واحد',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'أدخل اسم النزيل لإتمام الحجز.';

  @override
  String get privacyExport => 'تصدير بياناتي';

  @override
  String privacyExportText(String name) {
    return 'ملف يضم رحلاتك والمسافرين والمحفظة وبطاقات الأطفال والمشاوير والأدوية وما تتذكره $name، مع الصور. أنت تختار أين تحفظه أو إلى أين ترسله؛ ولا يرسله TravelBuddy إلى أي مكان.';
  }

  @override
  String get privacyExportSubject => 'بياناتي في TravelBuddy';

  @override
  String get privacyExportFailed => 'تعذّر إنشاء الملف. حاول مرة أخرى.';

  @override
  String get familyTitle => 'احتياجات العائلة';

  @override
  String get familySubtitle =>
      'دورات مياه وغرف تغيير الحفاضات وغرف الرضاعة بالقرب منك';

  @override
  String get familyIntro =>
      'كل زر يفتح تطبيق الخرائط على ما هو قريب منك. ساعات العمل وسهولة الوصول والتقييمات كما يعرضها تطبيق الخرائط؛ تحقّق منها هناك.';

  @override
  String get familyOpensMaps => 'يفتح تطبيق الخرائط بالقرب منك';

  @override
  String get familyToilets => 'دورات المياه';

  @override
  String get familyChanging => 'غرفة تغيير الحفاضات';

  @override
  String get familyNursing => 'غرفة الرضاعة';

  @override
  String get familyPharmacy => 'صيدلية';

  @override
  String get familyPlayground => 'ملعب أطفال';

  @override
  String get familyFood => 'أماكن طعام مناسبة للعائلات';

  @override
  String familyStroller(String name) {
    return 'مع عربة أطفال: اطلب من $name مسارًا. تنبّهك إلى محطة أو مسار فيه درج فقط، وتقول «غير معروف» عندما لا يذكر المصدر وجود مصعد.';
  }

  @override
  String familyFares(String name) {
    return 'تختلف أسعار الأطفال وأعمار الإعفاء حسب المشغّل. تعرض $name سعر الطفل على أنه تقدير ما لم تُظهر مصدره.';
  }

  @override
  String get walletCancelBooking => 'إلغاء الحجز';

  @override
  String get walletCancelTitle => 'هل تريد إلغاء هذا الحجز؟';

  @override
  String walletCancelRefund(String amount) {
    return 'تستردّ شركة الطيران $amount.';
  }

  @override
  String get walletCancelNoRefund => 'هذه الأجرة غير قابلة للاسترداد.';

  @override
  String get walletCancelRefundUnknown =>
      'لم تذكر شركة الطيران قيمة الاسترداد.';

  @override
  String get walletCancelToPayment =>
      'يعود المبلغ إلى وسيلة الدفع التي دُفع بها الحجز.';

  @override
  String get walletCancelToVoucher => 'يأتي كقسيمة من شركة الطيران، لا كمال.';

  @override
  String get walletCancelCredits =>
      'تُصدر شركة الطيران أيضًا رصيدًا لرحلة لاحقة.';

  @override
  String walletCancelUntil(String time) {
    return 'هذه الشروط سارية حتى $time.';
  }

  @override
  String get walletCancelTest => 'حجز تجريبي: لم يدفع أحد، فلا تنتقل أي أموال.';

  @override
  String get walletCancelKeep => 'الإبقاء على الحجز';

  @override
  String get walletCancelled => 'أُلغي الحجز.';

  @override
  String walletCancelledNote(String amount) {
    return 'أُلغي لدى شركة الطيران. الاسترداد: $amount';
  }

  @override
  String get walletStatusCancelled => 'ملغى';

  @override
  String walletCancelledBanner(String date) {
    return 'أُلغي لدى شركة الطيران في $date.';
  }

  @override
  String get walletCancelNotYours =>
      'تمّ هذا الحجز على هاتف آخر. ألغِه لدى شركة الطيران باستخدام رقم الحجز.';

  @override
  String get walletCancelRefused =>
      'لا تستطيع شركة الطيران إلغاءه هنا. تواصل معها برقم الحجز.';

  @override
  String get walletCancelExpired =>
      'انتهت صلاحية تلك الشروط. اطلب الشروط الحالية مرة أخرى.';

  @override
  String get walletCancelOffline =>
      'لا ردّ من شركة الطيران. لم يُلغَ شيء؛ حاول مرة أخرى.';

  @override
  String get walletCancelUnconfirmed =>
      'ضاع الرد في الطريق. تحقّق من بريدك قبل المحاولة مجددًا: ربما أُلغي الحجز.';

  @override
  String get walletCancelLimit => 'طلب هذا الهاتف مرات كثيرة اليوم. حاول غدًا.';

  @override
  String get walletCancelOff =>
      'الإلغاء في TravelBuddy غير متاح الآن. تواصل مع شركة الطيران برقم الحجز.';

  @override
  String get checkInTitle => 'تسجيل الوصول';

  @override
  String get checkInSubtitle =>
      'إن لم تسجّل وصولك في الوقت المحدد، تصل رسالة بريد إلى شخص تثق به';

  @override
  String get checkInIntro =>
      'ستخرج وحدك؟ حدّد وقتًا. إن لم تسجّل وصولك بعده بقليل، يتلقى جهة اتصالك رسالة بريد واحدة بخطتك، ومكانك إن أردت. يرسلها خادم TravelBuddy، لذا تعمل حتى إن كان هاتفك مطفأً أو مفقودًا.';

  @override
  String get checkInOff =>
      'تنبيهات تسجيل الوصول غير مفعّلة بعد. عند تفعيلها يمكنك ضبط واحد هنا.';

  @override
  String get checkInWho => 'من يُبلَّغ';

  @override
  String get checkInYourName => 'اسمك كما يعرفك';

  @override
  String get checkInContactName => 'اسمه';

  @override
  String get checkInContactEmail => 'بريده الإلكتروني';

  @override
  String get checkInNameInvalid => 'استخدم الحروف فقط.';

  @override
  String get checkInEmailInvalid => 'أدخل عنوان بريد إلكتروني.';

  @override
  String get checkInAsk => 'اطلب منه التأكيد';

  @override
  String checkInAsked(String contact) {
    return 'أرسلنا رابطًا إلى $contact. يمكنك البدء بعد الضغط على «تأكيد» فيه.';
  }

  @override
  String get checkInRecheck => 'تحقّق مجددًا';

  @override
  String checkInConfirmed(String contact) {
    return 'أكّد $contact عنوان بريده.';
  }

  @override
  String checkInStopped(String contact) {
    return 'أوقف $contact رسائل TravelBuddy. اختر شخصًا آخر.';
  }

  @override
  String get checkInWhen => 'متى ستسجّل وصولك؟';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours س';
  }

  @override
  String get checkInPickTime => 'اختر وقتًا';

  @override
  String checkInDueText(String time) {
    return 'سجّل وصولك قبل $time';
  }

  @override
  String get checkInTimeInvalid => 'اختر وقتًا بين 5 دقائق و24 ساعة من الآن.';

  @override
  String get checkInGrace => 'أرسل البريد بعد';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'إن لم تسجّل وصولك بعد $minutes دقيقة من ذلك الوقت، يتلقى $contact رسالة بريد واحدة.';
  }

  @override
  String get checkInPlan => 'خطتك (اختياري)';

  @override
  String get checkInPlanHint => 'إلى أين تذهب وكيف ستعود';

  @override
  String get checkInShare => 'أرفق مكاني';

  @override
  String get checkInShareText =>
      'لا يُرسل إلا إن فاتك تسجيل الوصول: آخر موقع معروف لك، مع وقته ودقته.';

  @override
  String get checkInStart => 'ابدأ تسجيل الوصول';

  @override
  String get checkInChannels => 'طريقة الإبلاغ';

  @override
  String checkInChannelEmail(String contact) {
    return 'بريد إلى $contact';
  }

  @override
  String get checkInChannelEmailAny => 'بريد إلكتروني';

  @override
  String get checkInChannelSms => 'رسالة نصية (SMS)';

  @override
  String get checkInChannelApp => 'إشعار في تطبيق TravelBuddy لديه';

  @override
  String get checkInReady => 'جاهز';

  @override
  String get checkInNotAvailable => 'غير متاح بعد';

  @override
  String checkInSentAt(String time) {
    return 'أُرسل عند $time';
  }

  @override
  String get checkInNotSent => 'تعذّر الإرسال';

  @override
  String get checkInBy => 'سجّل وصولك قبل';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'بقي $hours س $minutes د';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'بقي $minutes د';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'إن لم تسجّل وصولك، يتلقى $contact رسالة بريد عند $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'مضى وقت تسجيل الوصول. سجّل الآن، وإلا يتلقى $contact رسالة بريد عند $time.';
  }

  @override
  String get checkInSafe => 'أنا بخير: إنهاء';

  @override
  String get checkInExtend => 'أضف 30 دقيقة';

  @override
  String get checkInEnded => 'انتهى تسجيل الوصول. لم يُرسل شيء.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'انتهى تسجيل الوصول. أخبر $contact أنك بخير.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'فاتك تسجيل الوصول. تلقى $contact رسالة بريد عند $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'فاتك تسجيل الوصول، لكن تعذّر إرسال البريد إلى $contact. إن احتجت مساعدة فاتصل برقم الطوارئ المحلي.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'آخر اتصال للخادم بهذا الهاتف كان عند $time.';
  }

  @override
  String get checkInReminders => 'سيذكّرك هذا الهاتف قبل وقت تسجيل الوصول.';

  @override
  String get checkInRemindersOff =>
      'الإشعارات متوقفة، لذا لن يذكّرك هذا الهاتف. انتبه للوقت.';

  @override
  String get checkInNoLocation => 'تعذّرت قراءة موقعك، لذا لم يُرفق.';

  @override
  String get checkInReminderTitle => 'حان وقت تسجيل الوصول';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'سجّل وصولك قبل $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'افتح TravelBuddy واضغط «أنا بخير»، وإلا يتلقى $contact رسالة بريد عند $time.';
  }

  @override
  String get checkInChannelName => 'تذكيرات تسجيل الوصول';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return 'لم يؤكّد $contact بعد. اطلب منه فتح الرسالة والضغط على «تأكيد».';
  }

  @override
  String get checkInTroubleGone => 'لم يعد هذا التسجيل لدى الخادم. لقد انتهى.';

  @override
  String get checkInTroubleLimit => 'بلغ هذا الهاتف حدّ اليوم. حاول غدًا.';

  @override
  String get checkInTroubleOffline =>
      'لا يوجد اتصال. لم يتغيّر شيء: حاول عند الاتصال.';

  @override
  String get checkInTroubleBusy =>
      'الخادم مشغول. لم يتغيّر شيء: حاول بعد قليل.';

  @override
  String get checkInTroubleRejected => 'لم ينجح ذلك. لم يتغيّر شيء.';

  @override
  String checkInDeleteNote(String contact) {
    return 'سيُنهى تسجيل وصولك أولًا: لن يتلقى $contact أي رسالة.';
  }

  @override
  String get privacyCheckIn =>
      'تسجيل الوصول: أثناء سريانه، يُرسل اسمك واسم جهة اتصالك وبريدها وخطتك، وموقعك إن أردت، إلى خادم TravelBuddy. إن فاتك التسجيل، تتلقاها جهة اتصالك في رسالة بريد واحدة. يحذف الخادم التسجيل عند انتهائه (والفائت بعد يوم)، وينسى عنوان جهة الاتصال بعد سنة دون استخدام أو فورًا إن أوقفت الرسائل.';

  @override
  String get convContinueTitle => 'تابع من حيث توقفت';

  @override
  String convContinueLast(String said) {
    return 'آخر ما قيل: «$said»';
  }

  @override
  String get convContinue => 'متابعة المحادثة';

  @override
  String get convStartNew => 'بدء محادثة جديدة';

  @override
  String get convContinueNote =>
      'يمكن متابعة المحادثة حتى ساعتين بعد انتهائها. وتُحتسب المتابعة محادثةً من محادثات اليوم.';

  @override
  String get convNotContinued =>
      'تعذّرت متابعة المحادثة السابقة. ابدأ محادثة جديدة.';

  @override
  String get stepperLess => 'إزالة واحد';

  @override
  String get stepperMore => 'إضافة واحد';

  @override
  String get tripShareRow => 'المشاركة مع رفاق السفر';

  @override
  String get tripShareRowNote =>
      'يرون الرحلة على هواتفهم ويمكنهم تعديلها أيضًا';

  @override
  String tripSharedWith(String names) {
    return 'مُشارَكة مع: $names';
  }

  @override
  String get tripJoin => 'الانضمام إلى رحلة مُشارَكة';

  @override
  String get groupTitle => 'مشاركة هذه الرحلة';

  @override
  String get groupIntro =>
      'يرى من تدعوهم هذه الرحلة على هواتفهم ويمكنهم تعديلها أيضًا. تصل التعديلات إلى الجميع عندما تكون هواتفهم متصلة بالإنترنت.';

  @override
  String get groupWhatShared => 'ما الذي تتم مشاركته';

  @override
  String get groupShared =>
      'عنوان الرحلة ومكانها وتواريخها، وخطتها وميزانيتها، وأسماء المسافرين، والتكاليف المشتركة.';

  @override
  String get groupNotShared =>
      'لا تُشارَك أبدًا: محفظتك، والأدوية، وبطاقات الأطفال، وتسجيلات الاطمئنان، والمحادثات مع Lina.';

  @override
  String get groupKeptBefore =>
      'تبقى النسخة المُشارَكة على خادم TravelBuddy حتى 30 يومًا بعد انتهاء الرحلة (سنة للرحلة بلا تواريخ)، أو حتى يتوقف الجميع عن المشاركة.';

  @override
  String groupKept(String date) {
    return 'تُحذف النسخة المُشارَكة من خادم TravelBuddy في $date، أو فور توقف الجميع عن المشاركة.';
  }

  @override
  String get groupYourName => 'اسمك كما سيراه الآخرون';

  @override
  String get groupNameInvalid =>
      'استخدم من 1 إلى 40 حرفًا أو رقمًا أو مسافة أو نقطة أو شرطة.';

  @override
  String get groupShareButton => 'مشاركة هذه الرحلة';

  @override
  String get groupInvite => 'الدعوة';

  @override
  String groupInviteNote(String date) {
    return 'أرسلها فقط إلى من تدعوهم: يمكن لأي شخص لديه الدعوة الانضمام حتى $date.';
  }

  @override
  String get groupInviteSend => 'إرسال الدعوة';

  @override
  String get groupInviteCopy => 'نسخ';

  @override
  String get groupInviteCopied => 'تم نسخ الدعوة';

  @override
  String get groupInviteNew => 'إنشاء دعوة جديدة';

  @override
  String get groupInviteNewNote => 'تتوقف الدعوة السابقة عن العمل.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'انضم إلى رحلتي «$trip» في TravelBuddy: في علامة التبويب «الرحلة» اختر «الانضمام إلى رحلة مُشارَكة» والصق هذه الدعوة: $code';
  }

  @override
  String get groupMembers => 'المشاركون في هذه الرحلة';

  @override
  String groupMe(String name) {
    return '$name (أنت)';
  }

  @override
  String groupLeft(String names) {
    return 'توقفوا عن المشاركة: $names';
  }

  @override
  String get groupSyncNow => 'مزامنة الآن';

  @override
  String groupUpToDate(String time) {
    return 'محدَّثة · تمت المزامنة الساعة $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعديل بانتظار الإرسال',
      many: '$count تعديلًا بانتظار الإرسال',
      few: '$count تعديلات بانتظار الإرسال',
      two: 'تعديلان بانتظار الإرسال',
      one: 'تعديل واحد بانتظار الإرسال',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'لا يوجد اتصال. تبقى تعديلاتك على هذا الهاتف وتُرسَل عند عودة الاتصال.';

  @override
  String groupLastChange(String who, String time) {
    return 'آخر تعديل: $who، $time';
  }

  @override
  String get groupConflictsTitle => 'عُدِّل على هاتفين';

  @override
  String groupConflictBody(String who) {
    return 'عدّله أيضًا: $who. اختر النسخة التي يحتفظ بها الجميع.';
  }

  @override
  String get groupPartTrip => 'العنوان والمكان والتواريخ';

  @override
  String get groupPartPlan => 'الخطة';

  @override
  String get groupPartBudget => 'الميزانية';

  @override
  String get groupPartCosts => 'عملة التكاليف';

  @override
  String get groupPartTraveler => 'مسافر';

  @override
  String get groupPartExpense => 'مصروف';

  @override
  String groupMine(String value) {
    return 'نسختي: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'النسخة الأخرى: $value';
  }

  @override
  String get groupDeleted => 'محذوف';

  @override
  String get groupKeepMine => 'الاحتفاظ بنسختي';

  @override
  String get groupUseTheirs => 'استخدام النسخة الأخرى';

  @override
  String get groupLeave => 'إيقاف المشاركة على هذا الهاتف';

  @override
  String get groupLeaveTitle => 'إيقاف مشاركة هذه الرحلة؟';

  @override
  String get groupLeaveBody =>
      'لن تصلك تعديلات الآخرين بعد الآن، ولن تصلهم تعديلاتك. تبقى الرحلة على هذا الهاتف كما هي الآن.';

  @override
  String get groupLeaveYes => 'إيقاف المشاركة';

  @override
  String get groupGone =>
      'لم تعد هذه الرحلة مُشارَكة: توقف الآخرون جميعًا عن المشاركة، أو حُذفت النسخة المُشارَكة بعد الرحلة. تبقى نسختك على هذا الهاتف.';

  @override
  String get groupOff =>
      'مشاركة الرحلات غير متاحة الآن. تستمر مزامنة الرحلات المُشارَكة مسبقًا.';

  @override
  String get groupBusy => 'خادم TravelBuddy مشغول. حاول مرة أخرى بعد دقيقة.';

  @override
  String get groupLimit =>
      'بلغ هذا الهاتف الحد الأقصى اليوم لمشاركة الرحلات أو الانضمام إليها. حاول مرة أخرى غدًا.';

  @override
  String get groupInviteInvalid =>
      'هذه الدعوة لا تعمل. ربما كُتبت بشكل خاطئ، أو استُبدلت بدعوة أحدث، أو مضى عليها أكثر من 7 أيام. اطلب دعوة جديدة.';

  @override
  String get groupFull =>
      'يشارك في هذه الرحلة 12 شخصًا بالفعل، وهو الحد الأقصى للرحلة المُشارَكة.';

  @override
  String get groupTooLarge =>
      'هذه الرحلة كبيرة جدًا على المشاركة: خطتها أو قائمة تكاليفها طويلة جدًا.';

  @override
  String get groupFailed => 'لم ينجح ذلك. حاول مرة أخرى.';

  @override
  String get groupJoinIntro =>
      'الصق الدعوة التي أرسلها إليك رفيق السفر. ستظهر الرحلة بعدها على هاتفك، وتصل التعديلات إلى الجميع.';

  @override
  String get groupJoinCode => 'الدعوة';

  @override
  String get groupJoinButton => 'الانضمام إلى الرحلة';

  @override
  String get groupJoinBadCode =>
      'هذه ليست دعوة من TravelBuddy. تبدأ الدعوة بـ TB1-.';

  @override
  String groupJoined(String trip) {
    return 'انضممت إلى «$trip».';
  }

  @override
  String get privacySharedTrips =>
      'الرحلات المُشارَكة: عنوان الرحلة المُشارَكة ومكانها وتواريخها وخطتها وميزانيتها وأسماء المسافرين وتكاليفها، وأسماء المشاركين فيها، تبقى على خادم TravelBuddy حتى 30 يومًا بعد انتهاء الرحلة (سنة للرحلة بلا تواريخ)، أو حتى يتوقف الجميع عن المشاركة.';

  @override
  String get groupWhereTitle => 'أين الجميع';

  @override
  String get groupWhereRowNote => 'أروا بعضكم أين أنتم، واتفقوا على نقطة لقاء';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص يُظهرون أماكنهم',
      many: '$count شخصًا يُظهرون أماكنهم',
      few: '$count أشخاص يُظهرون أماكنهم',
      two: 'شخصان يُظهران مكانهما',
      one: 'شخص واحد يُظهر مكانه',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'نقطة اللقاء';

  @override
  String get groupPointNone =>
      'لا توجد نقطة لقاء بعد. حدّد واحدة حيث تقف، ليجدها الجميع.';

  @override
  String get groupPointSetHere => 'تحديد نقطة لقاء هنا';

  @override
  String get groupPointMoveHere => 'نقلها إلى هنا';

  @override
  String get groupPointClear => 'إزالة نقطة اللقاء';

  @override
  String groupPointAt(String time) {
    return 'اللقاء الساعة $time';
  }

  @override
  String get groupPointNoTime => 'لم يُتفق على وقت';

  @override
  String groupPointBy(String name, String time) {
    return 'حدّدها $name الساعة $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'حدّدتها أنت الساعة $time';
  }

  @override
  String get groupPointWalk => 'الذهاب سيرًا';

  @override
  String get groupPointDialogTitle => 'نقطة لقاء حيث أنت';

  @override
  String get groupPointHereNote =>
      'النقطة هي المكان الذي تقف فيه الآن. سيراها كل من يشارك هذه الرحلة.';

  @override
  String get groupPointLabel => 'ماذا نسميها';

  @override
  String get groupPointLabelHint => 'مثلًا: البوابة الشرقية للسوق';

  @override
  String get groupPointLabelInvalid => 'أعطها اسمًا لا يزيد على 80 حرفًا.';

  @override
  String get groupPointTime => 'وقت اللقاء (اختياري)';

  @override
  String get groupPointPickTime => 'اختيار وقت';

  @override
  String get groupPointRemoveTime => 'إزالة الوقت';

  @override
  String get groupPointSave => 'تحديد نقطة اللقاء';

  @override
  String get groupEveryone => 'الجميع';

  @override
  String groupWalkToPoint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'نحو $minutes دقيقة سيرًا إلى نقطة اللقاء',
      many: 'نحو $minutes دقيقة سيرًا إلى نقطة اللقاء',
      few: 'نحو $minutes دقائق سيرًا إلى نقطة اللقاء',
      two: 'نحو دقيقتين سيرًا إلى نقطة اللقاء',
      one: 'نحو دقيقة سيرًا إلى نقطة اللقاء',
    );
    return '$_temp0';
  }

  @override
  String groupWalkFromYou(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'نحو $minutes دقيقة سيرًا منك',
      many: 'نحو $minutes دقيقة سيرًا منك',
      few: 'نحو $minutes دقائق سيرًا منك',
      two: 'نحو دقيقتين سيرًا منك',
      one: 'نحو دقيقة سيرًا منك',
    );
    return '$_temp0';
  }

  @override
  String groupAway(String distance) {
    return 'على بعد $distance';
  }

  @override
  String get groupUpdatedNow => 'حُدّث الآن';

  @override
  String groupUpdatedAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'حُدّث قبل $minutes دقيقة',
      many: 'حُدّث قبل $minutes دقيقة',
      few: 'حُدّث قبل $minutes دقائق',
      two: 'حُدّث قبل دقيقتين',
      one: 'حُدّث قبل دقيقة',
    );
    return '$_temp0';
  }

  @override
  String groupLastSeen(String time) {
    return 'آخر ظهور الساعة $time';
  }

  @override
  String get groupNotShowing => 'لا يُظهر مكانه';

  @override
  String get groupYouNotShowing => 'أنت لا تُظهر مكانك';

  @override
  String groupOnMap(String name) {
    return 'إظهار $name على الخريطة';
  }

  @override
  String get groupWalkNote =>
      'أوقات السير تقديرية حسب المسافة المستقيمة. تطبيق الخرائط يُظهر الطريق الفعلي.';

  @override
  String get groupYourLocation => 'موقعك';

  @override
  String get groupShowIntro =>
      'أرِ الآخرين مكانك للمدة التي تختارها. لا يُرسل إلا وتطبيق TravelBuddy مفتوح على هاتفك، ويتوقف من تلقاء نفسه.';

  @override
  String groupShowHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ساعة',
      many: '$hours ساعة',
      few: '$hours ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get groupShowButton => 'إظهار مكاني';

  @override
  String groupShowingUntil(String time) {
    return 'يستطيع الآخرون رؤية مكانك حتى الساعة $time.';
  }

  @override
  String get groupShowingNote =>
      'يُرسل ما دام TravelBuddy مفتوحًا. عندما يُغلق، يرى الآخرون آخر مرة ظهرت فيها.';

  @override
  String get groupStopShowing => 'إيقاف إظهار مكاني';

  @override
  String distMeters(String n) {
    return '$n م';
  }

  @override
  String distKm(String n) {
    return '$n كم';
  }

  @override
  String distMiles(String n) {
    return '$n ميل';
  }

  @override
  String get privacyGroupLocation =>
      'مكانك، فقط ما دمت تُظهره لرحلة مشتركة: يذهب موقعك إلى خادم TravelBuddy للأشخاص الذين يشاركون تلك الرحلة، ويُحذف عند انتهاء المدة التي اخترتها، أو عندما تتوقف، أو عندما تغادر الرحلة. تُحذف نقطة اللقاء بعد 3 ساعات من موعدها (بعد يوم إن لم يكن لها موعد).';

  @override
  String get voteTitle => 'قرارات المجموعة';

  @override
  String get voteRowNote => 'اسأل المجموعة، ويصوّت كل واحد من هاتفه';

  @override
  String get voteNone =>
      'لا يوجد سؤال للمجموعة بعد. اطرح سؤالًا، ويصوّت كل واحد من هاتفه.';

  @override
  String get voteAsk => 'اسأل المجموعة';

  @override
  String get voteAskNew => 'اسأل عن شيء جديد';

  @override
  String voteAskedBy(String name) {
    return 'سؤال من $name';
  }

  @override
  String get voteAskedByYou => 'سؤالك';

  @override
  String voteClosesAt(String time) {
    return 'ينتهي التصويت الساعة $time';
  }

  @override
  String get voteOpenUntilCounted => 'مفتوح حتى يعدّ أحدٌ الأصوات';

  @override
  String voteCountedBy(String name, String time) {
    return 'عدّها $name الساعة $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'انتهى الساعة $time';
  }

  @override
  String voteDecided(String option) {
    return 'تقرّر: $option';
  }

  @override
  String voteTie(String options) {
    return 'تعادل: $options';
  }

  @override
  String get voteNoVotes => 'لم يصوّت أحد';

  @override
  String voteProgress(int voted, int total) {
    return 'الأصوات: $voted من $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'لم يصوّت بعد: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صوت',
      many: '$count صوتًا',
      few: '$count أصوات',
      two: 'صوتان',
      one: 'صوت واحد',
      zero: 'لا أصوات',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'خارج العدّ · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'صوتك';

  @override
  String get voteWithdraw => 'سحب صوتي';

  @override
  String get voteCount => 'عدّ الأصوات الآن';

  @override
  String get voteNeedsTitle => 'الاحتياجات في اختيارات المجموعة';

  @override
  String get voteNeedsNote =>
      'يراها من تشاركهم هذه الرحلة. الخيار المُعلَّم بأنه لا يناسبها يُستبعد من العدّ.';

  @override
  String get needStepFree => 'دخول بلا درجات';

  @override
  String get needVegetarian => 'نباتي';

  @override
  String get needVegan => 'نباتي صرف';

  @override
  String get needHalal => 'حلال';

  @override
  String get needGlutenFree => 'خالٍ من الغلوتين';

  @override
  String get voteChanged =>
      'تغيّر التصويت بينما كنت تنظر إليه. هذا أحدث ما فيه.';

  @override
  String get voteStillOpen =>
      'سؤال شخص آخر ما زال مفتوحًا. عُدّ أصواته أولًا، أو انتظر حتى ينتهي.';

  @override
  String get voteNewTitle => 'اسأل المجموعة';

  @override
  String get voteNewQuestion => 'السؤال';

  @override
  String get voteNewQuestionHint => 'مثلًا: أين نتعشى الليلة؟';

  @override
  String get voteNewOptions => 'الخيارات';

  @override
  String voteNewOption(int n) {
    return 'الخيار $n';
  }

  @override
  String get voteNewRemove => 'إزالة هذا الخيار';

  @override
  String get voteNewDoesNotSuit => 'لا يناسب:';

  @override
  String get voteNewNeedQuestion => 'اكتب السؤال، حتى 120 حرفًا.';

  @override
  String get voteNewNeedOptions =>
      'اكتب خيارين مختلفين على الأقل، حتى 80 حرفًا لكل منهما.';

  @override
  String get voteNewAdd => 'إضافة خيار';

  @override
  String get voteNewOpenFor => 'ينتهي التصويت';

  @override
  String get voteForCounted => 'عند العدّ';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'بعد $minutes دقيقة',
      many: 'بعد $minutes دقيقة',
      few: 'بعد $minutes دقائق',
      two: 'بعد دقيقتين',
      one: 'بعد دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'بعد $hours ساعة',
      many: 'بعد $hours ساعة',
      few: 'بعد $hours ساعات',
      two: 'بعد ساعتين',
      one: 'بعد ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'إرسال إلى المجموعة';

  @override
  String get privacyGroupVote =>
      'أصواتك واحتياجاتك في اختيارات المجموعة، في رحلة مشتركة فقط: تذهب إلى خادم TravelBuddy للأشخاص الذين يشاركون تلك الرحلة. يُحذف التصويت بعد يوم من عدّه، وتُحذف احتياجاتك عندما تغيّرها أو تغادر الرحلة أو مع الرحلة.';

  @override
  String get tapAskGroup => 'اطلب من المجموعة التصويت';

  @override
  String get arrivalTitle => 'الوصول';

  @override
  String get arrivalRowNote =>
      'ليلتك الأولى وأرقام الطوارئ والمال. يعمل دون اتصال.';

  @override
  String arrivalIn(String country) {
    return 'الوصول إلى $country';
  }

  @override
  String get arrivalSaved => 'كل ما هنا محفوظ على هاتفك ويعمل دون اتصال.';

  @override
  String get arrivalStayTitle => 'ليلتك الأولى';

  @override
  String get arrivalStayNone =>
      'لا يوجد في المحفظة حجز لليلتك الأولى بعد. أضفه قبل السفر وستجده هنا عند الهبوط.';

  @override
  String get arrivalStayAdd => 'إضافة حجز إلى المحفظة';

  @override
  String get arrivalDirections => 'الاتجاهات في تطبيق الخرائط';

  @override
  String arrivalFaresNone(String country) {
    return 'لم يتم التحقق بعد من أجرة سيارات الأجرة والنقل العام المعتادة في $country، لذلك لا تُعرض.';
  }

  @override
  String get arrivalEmergencyTitle => 'أرقام الطوارئ';

  @override
  String get arrivalMoneyTitle => 'المال والهاتف';

  @override
  String get arrivalCurrency => 'العملة المحلية';

  @override
  String get arrivalCallingCode => 'رمز الاتصال الدولي للبلد';

  @override
  String arrivalFacts(String date) {
    return 'العملة ورمز الاتصال من مصادر عامة، حتى $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'لم يتم التحقق بعد من أماكن الحصول على النقود وشريحة SIM أو eSIM في $country.';
  }

  @override
  String get arrivalScamsTitle => 'الاحتيال والعادات';

  @override
  String arrivalScamsNone(String country) {
    return 'لم تتم مراجعة أساليب الاحتيال الشائعة والعادات المحلية في $country بعد، لذلك لا يُعرض شيء بدلًا من التخمين.';
  }

  @override
  String get arrivalNoCountry =>
      'لا يعرف TravelBuddy بلد هذه الرحلة بعد، لذلك لا توجد معلومات وصول.';

  @override
  String get sosTitle => 'مساعدة سريعة';

  @override
  String get sosSetupTitle => 'استغاثة خفية';

  @override
  String get sosHelpNote =>
      'طريقة خفية لمشاركة مكانك، ومكالمة وهمية، وأرقام الطوارئ';

  @override
  String get sosIntro =>
      'لحين لا تستطيع الاتصال علنًا. تشارك المساعدة السريعة مكانك مع جهة اتصال الأمان لمدة محدودة، ويمكنها عرض مكالمة واردة وهمية لتساعدك على المغادرة، وتضع أرقام الطوارئ على بعد لمسة. لا تصدر أي صوت ولا تتصل بأحد من تلقاء نفسها أبدًا.';

  @override
  String get sosHowTitle => 'كيف تفتح المساعدة السريعة';

  @override
  String get sosHowIcon =>
      'اضغط مطولًا على أيقونة TravelBuddy في الشاشة الرئيسية، ثم اختر مساعدة سريعة';

  @override
  String get sosHowHelp => 'أو اضغط مطولًا على «مساعدة» أسفل التطبيق';

  @override
  String get sosWhoTitle => 'من يتم إبلاغه';

  @override
  String get sosNoContactSetup =>
      'لا توجد جهة اتصال أمان بعد. أضف واحدة: تؤكد عنوان بريدها مرة واحدة، ثم تتلقى رابطًا لمكانك إذا استخدمت المساعدة السريعة.';

  @override
  String get sosSetUp => 'إضافة جهة اتصال أمان';

  @override
  String get sosShareOffSetup =>
      'المشاركة بالبريد الإلكتروني غير مفعّلة بعد. حتى ذلك الحين، تعرض المساعدة السريعة إرسال مكانك برسالة.';

  @override
  String get sosShareFor => 'مشاركة مكاني لمدة';

  @override
  String sosMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String get sosCallerTitle => 'مكالمة وهمية من';

  @override
  String get sosCallerDefault => 'المنزل';

  @override
  String get sosCallerHint => 'الاسم الذي تعرضه المكالمة الوهمية';

  @override
  String get sosTryCall => 'جرّب المكالمة الوهمية';

  @override
  String get sosTry => 'جرّب المساعدة السريعة (لا يُرسل شيء)';

  @override
  String get sosFakeCall => 'مكالمة واردة وهمية';

  @override
  String get sosNeverDials =>
      'لا شيء هنا يتصل بأحد من تلقاء نفسه، والصفحة لا تصدر أي صوت.';

  @override
  String sosCounting(String name, int seconds) {
    return 'مشاركة مكانك مع $name خلال $seconds ث';
  }

  @override
  String get sosCancel => 'إلغاء';

  @override
  String get sosCancelled => 'تم الإلغاء. لم يُرسل شيء.';

  @override
  String get sosStarting => 'جارٍ مشاركة مكانك…';

  @override
  String sosSharing(String name, String time) {
    return 'تتم مشاركة مكانك مع $name حتى $time';
  }

  @override
  String sosSent(String name, String time) {
    return 'أُرسل إلى $name رابط بالبريد الإلكتروني في $time.';
  }

  @override
  String sosNotSent(String name) {
    return 'تعذّر إرسال البريد إلى $name. أرسل مكانك برسالة أيضًا.';
  }

  @override
  String get sosStop => 'إيقاف المشاركة';

  @override
  String get sosEnded => 'توقفت المشاركة. لن يُرسل شيء آخر.';

  @override
  String get sosQueued =>
      'لا يوجد اتصال. ستتم مشاركة مكانك فور توفره، ما دام TravelBuddy مفتوحًا.';

  @override
  String get sosNoContact =>
      'لا توجد جهة اتصال أمان، لذا لا يمكن مشاركة مكانك بالبريد الإلكتروني.';

  @override
  String sosNotConfirmed(String name) {
    return 'لم يؤكد $name عنوان بريده بعد، لذا لا يمكن إرسال شيء إليه.';
  }

  @override
  String get sosShareOff => 'المشاركة بالبريد الإلكتروني غير مفعّلة بعد.';

  @override
  String get sosShareFailed => 'لم تنجح المشاركة هذه المرة.';

  @override
  String get sosMessageNote => 'يمكنك إرسال مكانك بنفسك عبر تطبيق الرسائل.';

  @override
  String get sosSendMessage => 'إرسال مكاني برسالة';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'أحتاج إلى مساعدة. هذا مكاني: $link (في $time، بدقة نحو $meters م).';
  }

  @override
  String get sosMessageNoPlace =>
      'أحتاج إلى مساعدة. لم يتمكن هاتفي من معرفة مكاني.';

  @override
  String get sosTrialNote =>
      'تجربة: لا يُرسل شيء إلى أحد. هكذا تبدو المساعدة السريعة.';

  @override
  String get fakeIncoming => 'مكالمة واردة';

  @override
  String get fakeAccept => 'قبول';

  @override
  String get fakeDecline => 'رفض';

  @override
  String get fakeEnd => 'إنهاء';

  @override
  String get privacySos =>
      'المساعدة السريعة، فقط عند استخدامها: يذهب موقعك إلى خادم TravelBuddy وتتلقى جهة اتصال الأمان رسالة بريد واحدة برابط إليه، يتحدث ما دام التطبيق مفتوحًا، حتى الوقت الذي اخترته. ثم يُحذف.';
}
