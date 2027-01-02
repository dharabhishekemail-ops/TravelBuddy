// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'Ваш гид — ИИ-компаньон, а не человек.';

  @override
  String get translationNotice =>
      'Этот язык переведён ИИ и ещё не проверен носителем языка.';

  @override
  String get navCompanion => 'Гид';

  @override
  String get navTrip => 'Поездка';

  @override
  String get navWallet => 'Кошелёк';

  @override
  String get navHelp => 'Помощь';

  @override
  String get navMore => 'Ещё';

  @override
  String get screenWelcome => 'Добро пожаловать';

  @override
  String get screenCompanion => 'Гид';

  @override
  String get screenTripAndMap => 'Поездка и карта';

  @override
  String get screenInterpreter => 'Переводчик';

  @override
  String get screenWalletAndScan => 'Кошелёк и сканер';

  @override
  String get screenHelpAndReminders => 'Помощь и напоминания';

  @override
  String get screenPassAndOffers => 'Пропуск и предложения';

  @override
  String get screenSettings => 'Настройки';

  @override
  String get purposeCompanion =>
      'Говорите, переводите, сканируйте или просите о помощи. Текущая поездка всегда на виду.';

  @override
  String get purposeTrip => 'Ваш маршрут, пути и следующий шаг.';

  @override
  String get purposeInterpreter =>
      'Говорите с человеком на его языке, слова обеих сторон видны на экране.';

  @override
  String get purposeWallet =>
      'Билеты и пропуска в исходном виде, доступны без интернета.';

  @override
  String get purposeHelp =>
      'Номера экстренных служб и помощь — без интернета и без покупки пропуска.';

  @override
  String get purposePass =>
      'Ваш пропуск на поездку, расход и предложения, если вы захотите их видеть.';

  @override
  String get comingLater =>
      'Эта часть появится в одной из следующих тестовых версий.';

  @override
  String get helpFindNumbers => 'Экстренные номера любой страны';

  @override
  String get coverageTitle => 'Где TravelBuddy может помочь';

  @override
  String get coverageSubtitle =>
      'Все страны и территории с их статусом покрытия';

  @override
  String get coverageSearchHint => 'Поиск страны или территории';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return 'Стран и территорий: $countriesString, языков: $languagesString. Данные от $date.';
  }

  @override
  String get coverageLoadError => 'Не удалось прочитать данные о покрытии.';

  @override
  String get layerAvailable => 'Доступно, ещё не проверено';

  @override
  String get layerReviewed => 'Проверено местным носителем языка';

  @override
  String get layerVerified => 'Подтверждено в реальной поездке';

  @override
  String get chipAvailable => 'Доступно';

  @override
  String get chipReviewed => 'Проверено';

  @override
  String get chipVerified => 'Подтверждено';

  @override
  String get layerAvailableExplain =>
      'Здесь приложение работает на открытых данных и ИИ. Для этого места его ещё никто не проверял.';

  @override
  String get layerReviewedExplain =>
      'Носитель местного языка проверил сведения об экстренной помощи, покупках и безопасности.';

  @override
  String get layerVerifiedExplain =>
      'Реальный путешественник пользовался здесь TravelBuddy, и основной сценарий сработал.';

  @override
  String get fieldRegion => 'Регион';

  @override
  String get fieldCapital => 'Столица';

  @override
  String get fieldCallingCode => 'Телефонный код';

  @override
  String get fieldCurrency => 'Валюта';

  @override
  String get fieldLanguages => 'Официальные языки';

  @override
  String get fieldTimeZones => 'Часовые пояса';

  @override
  String get emergencyTitle => 'Экстренные номера';

  @override
  String get emergencyAllServices => 'Все службы';

  @override
  String get emergencyPolice => 'Полиция';

  @override
  String get emergencyAmbulance => 'Скорая помощь';

  @override
  String get emergencyFire => 'Пожарная служба';

  @override
  String get emergencyNotes => 'Примечания';

  @override
  String get emergencyUnknown =>
      'Для этой территории неизвестно. Узнайте на месте или у оператора связи заранее.';

  @override
  String get emergencyReviewed => 'Сверено с официальным источником.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Взято из открытого источника $date; ещё не проверено местным носителем языка.';
  }

  @override
  String emergencyCall(String number) {
    return 'Позвонить $number';
  }

  @override
  String get availabilityTitle => 'Доступность';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Маршруты общественного транспорта';

  @override
  String get valueUnknown => 'неизвестно';

  @override
  String get valueYes => 'да';

  @override
  String get valueNo => 'нет';

  @override
  String get valueNone => 'нет';

  @override
  String get valuePartial => 'частично';

  @override
  String get valueLimited => 'ограниченно';

  @override
  String get settingsLanguage => 'Язык приложения';

  @override
  String get settingsLanguageSystem => 'Как на телефоне';

  @override
  String get settingsTheme => 'Оформление';

  @override
  String get themeSystem => 'Как на телефоне';

  @override
  String get themeLight => 'Светлое';

  @override
  String get themeDark => 'Тёмное';

  @override
  String get settingsTextSize => 'Размер текста';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Уменьшить движение';

  @override
  String get settingsReduceMotionHint =>
      'Меньше анимации. Лицо гида остаётся неподвижным.';

  @override
  String get settingsAbout => 'О приложении и источники данных';

  @override
  String aboutVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get aboutData =>
      'Данные о странах адаптированы из mledoze/countries (Open Database License). Экстренные номера адаптированы из Wikipedia (CC BY-SA 4.0). Часовые пояса из IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Лицензии открытого ПО';

  @override
  String get welcomeHeadline => 'Ваш местный друг, куда бы вы ни поехали';

  @override
  String get welcomeStart => 'Начать поездку';

  @override
  String get welcomeLater => 'Сначала осмотреться';

  @override
  String get tripEmptyTitle => 'Поездок пока нет';

  @override
  String get tripEmptyBody =>
      'Расскажите TravelBuddy, куда вы едете. Геолокация не нужна.';

  @override
  String get tripNew => 'Новая поездка';

  @override
  String get tripEdit => 'Изменить поездку';

  @override
  String get tripDestination => 'Направление';

  @override
  String get tripDestinationPick => 'Выберите страну или территорию';

  @override
  String get tripPlace => 'Первое место, где вы будете';

  @override
  String get tripPlaceHint => 'Город, район или адрес, например Асакуса';

  @override
  String get tripDates => 'Даты поездки';

  @override
  String get tripDatesNotSet => 'Даты не заданы';

  @override
  String tripDatesRange(String start, String end) {
    return 'с $start по $end';
  }

  @override
  String get tripChooseDates => 'Выбрать даты';

  @override
  String get tripClearDates => 'Очистить даты';

  @override
  String get tripTravelers => 'Кто едет';

  @override
  String get tripReplyLanguage => 'Гид говорит с вами на';

  @override
  String get tripLocalLanguage => 'Переводить с местными на';

  @override
  String get languageSameAsApp => 'Как в приложении';

  @override
  String get tripSave => 'Сохранить поездку';

  @override
  String get tripDelete => 'Удалить поездку';

  @override
  String tripDeleteConfirm(String title) {
    return 'Удалить «$title»? Путешественники останутся сохранёнными.';
  }

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionDelete => 'Удалить';

  @override
  String get actionSave => 'Сохранить';

  @override
  String get tripActive => 'Текущая поездка';

  @override
  String get tripMakeActive => 'Сделать текущей поездкой';

  @override
  String get tripOtherTrips => 'Другие поездки';

  @override
  String get tripNeedsDestination => 'Сначала выберите направление.';

  @override
  String tripOverlapWarning(String title) {
    return 'Эти даты пересекаются с «$title». Проверьте, что открыта нужная поездка.';
  }

  @override
  String get tripDataRecovered =>
      'Некоторые сохранённые поездки не удалось прочитать, и они отложены на этом телефоне. Проверьте свои поездки и добавьте недостающие.';

  @override
  String get travelerAdd => 'Добавить путешественника';

  @override
  String get travelerName => 'Имя';

  @override
  String get travelerLabel => 'Пометка (необязательно)';

  @override
  String get travelerLabelHint => 'Например, мама или фамилия';

  @override
  String travelerDuplicate(String name) {
    return 'Человек с именем $name уже сохранён. Добавьте пометку, чтобы билеты никогда не перепутались.';
  }

  @override
  String get travelerStepFree => 'Нужны маршруты без ступенек';

  @override
  String get travelerYou => 'Вы';

  @override
  String companionActiveTrip(String title) {
    return 'Текущая поездка: $title';
  }

  @override
  String get companionNoTrip =>
      'Нет текущей поездки. Выберите или начните её во вкладке «Поездка».';

  @override
  String get factLive => 'В реальном времени';

  @override
  String get factScheduled => 'По расписанию';

  @override
  String get factCached => 'Последнее известное';

  @override
  String get factEstimated => 'Оценка';

  @override
  String get factUnknown => 'Неизвестно';

  @override
  String factCheckedAt(String time) {
    return 'проверено в $time';
  }

  @override
  String factSource(String name) {
    return 'Источник: $name';
  }

  @override
  String get factLiveUnavailable => 'Данные в реальном времени недоступны';

  @override
  String get medTitle => 'Напоминания о лекарствах';

  @override
  String get medSubtitle =>
      'Ваш собственный график, вовремя, даже без интернета';

  @override
  String get medNotAdvice =>
      'Напоминания следуют графику, который вы вводите. TravelBuddy не даёт медицинских советов. Прежде чем менять график, посоветуйтесь с врачом или фармацевтом.';

  @override
  String get medAdd => 'Добавить напоминание о лекарстве';

  @override
  String get medEmpty => 'Напоминаний о лекарствах пока нет.';

  @override
  String get medLabel => 'Название лекарства, точно как на упаковке';

  @override
  String get medInstructions => 'Указания врача или фармацевта';

  @override
  String get medInstructionsHint =>
      'Сохраняются точно так, как вы их ввели; приложение их не меняет';

  @override
  String get medTimes => 'Время';

  @override
  String get medAddTime => 'Добавить время';

  @override
  String get medZone => 'Часовой пояс этого времени';

  @override
  String get medZoneInvalid => 'Выберите часовой пояс из списка.';

  @override
  String get medUsePhoneZone => 'Использовать часовой пояс телефона';

  @override
  String get medNeedTime => 'Добавьте хотя бы одно время.';

  @override
  String get medNeedLabel => 'Введите название лекарства.';

  @override
  String medSimilar(String label) {
    return 'Похоже на уже сохранённое «$label». Проверьте оба перед подтверждением.';
  }

  @override
  String get medReplacement => 'Использовать другой график в поездке';

  @override
  String get medReplacementHint =>
      'Только если врач или фармацевт дал вам график для этой поездки.';

  @override
  String get medReview => 'Проверить и подтвердить';

  @override
  String get medReviewIntro =>
      'Внимательно прочитайте. Напоминания начнутся только после подтверждения.';

  @override
  String get medConfirm => 'Подтвердить и включить напоминания';

  @override
  String get medChange => 'Изменить';

  @override
  String get medDraft => 'Не подтверждено: напоминаний нет';

  @override
  String get medOn => 'Напоминания включены';

  @override
  String get medTripScheduleActive => 'Используется график поездки';

  @override
  String get medToday => 'Последние и ближайшие 24 часа';

  @override
  String medPreview(String time, String place) {
    return 'Это $time в месте $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'Это $time следующего дня в месте $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'Это $time предыдущего дня в месте $place';
  }

  @override
  String get medStatusUpcoming => 'Предстоит';

  @override
  String get medStatusDue => 'Пора принять';

  @override
  String get medStatusSnoozed => 'Отложено';

  @override
  String get medStatusTaken => 'Принято';

  @override
  String get medStatusDismissed => 'Закрыто, не отмечено как принятое';

  @override
  String get medStatusMissed =>
      'Пропущено. Прежде чем принять дозу с опозданием, проверьте свой план или спросите специалиста.';

  @override
  String get medTaken => 'Принял(а)';

  @override
  String get medSnooze => 'Отложить на 10 мин';

  @override
  String get medDismiss => 'Закрыть';

  @override
  String get medShowNames => 'Показывать названия лекарств в уведомлениях';

  @override
  String get medShowNamesHint =>
      'Если выключено, на экране блокировки будет только напоминание о вашей привычной процедуре.';

  @override
  String get medClockChange => 'Сдвинуто из-за перевода часов';

  @override
  String get medDelete => 'Удалить напоминание';

  @override
  String medDeleteConfirm(String label) {
    return 'Удалить «$label» и историю?';
  }

  @override
  String get notifGenericTitle => 'Напоминание о привычной процедуре';

  @override
  String get notifGenericBody => 'Пора выполнить привычную процедуру.';

  @override
  String notifNamedTitle(String label) {
    return 'Пора: $label';
  }

  @override
  String get medDeliveryOff =>
      'Уведомления TravelBuddy выключены, поэтому напоминания видны только в приложении. Их можно разрешить в настройках телефона.';

  @override
  String get medDeliveryLate =>
      'На этом телефоне напоминания могут приходить на несколько минут позже. Разрешите TravelBuddy будильники и напоминания в настройках телефона, чтобы они приходили вовремя.';

  @override
  String get medDeliveryNotAsked =>
      'При подтверждении плана приложение попросит разрешение на уведомления.';

  @override
  String get medRecovered =>
      'Часть сохранённых напоминаний не удалось прочитать, они отложены на этом телефоне. Проверьте список и добавьте недостающие.';

  @override
  String get medNextDoses => 'Следующие приёмы после подтверждения';

  @override
  String medLastTaken(String when) {
    return 'Последний раз отмечено как принятое: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'Вы отметили приём $when. Прежде чем принять первую дозу по этому графику, сверьтесь с планом врача или фармацевта.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Напоминания на телефоне настроены до $date. Откройте TravelBuddy раньше, и будут настроены следующие.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Подтверждено: напоминания видны только в приложении';

  @override
  String get setAsideDelete => 'Удалить отложенную копию';

  @override
  String get saveFailed => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get childCardLost => 'Я потерялся. Пожалуйста, помогите мне.';

  @override
  String childCardName(String name) {
    return 'Меня зовут $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Возраст: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Аллергии и медицинские заметки: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Пожалуйста, позвоните моим родителям: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Мы остановились: $stay';
  }

  @override
  String get childCardsTitle => 'Детские карточки';

  @override
  String get childCardsSubtitle =>
      'Карточка на местном языке для потерявшегося ребёнка. Работает без интернета.';

  @override
  String get childCardAdd => 'Добавить ребёнка';

  @override
  String get childCardEditTitle => 'Детская карточка';

  @override
  String get childCardFieldName => 'Имя ребёнка';

  @override
  String get childCardFieldAge => 'Возраст (необязательно)';

  @override
  String get childCardFieldNotes =>
      'Аллергии и медицинские заметки (необязательно)';

  @override
  String get childCardFieldPhone => 'Телефон родителя';

  @override
  String get childCardFieldStay => 'Где вы остановились (необязательно)';

  @override
  String get childCardPhotoTake => 'Сделать фото';

  @override
  String get childCardPhotoChoose => 'Выбрать фото';

  @override
  String get childCardPhotoRemove => 'Удалить фото';

  @override
  String get childCardShare => 'Поделиться или распечатать';

  @override
  String get childCardNoTrip =>
      'Выберите активную поездку, чтобы карточка показывалась и на местном языке.';

  @override
  String childCardNoLocal(String language) {
    return 'Карточка пока недоступна на языке $language, поэтому показана на английском.';
  }

  @override
  String get childCardNeedName => 'Введите имя ребёнка.';

  @override
  String get childCardNeedPhone => 'Введите номер телефона для звонка.';

  @override
  String get childCardAgeInvalid => 'Введите возраст от 0 до 17.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'Удалить карточку: $name? Фото тоже будет удалено.';
  }

  @override
  String get childCardPrivacy =>
      'Хранится на этом телефоне. TravelBuddy никуда её не отправляет, пока вы сами ею не поделитесь, но резервная копия телефона может её включать.';

  @override
  String get childCardEmpty => 'Детских карточек пока нет.';

  @override
  String get childCardEdit => 'Изменить карточку';

  @override
  String get childCardRecovered =>
      'Некоторые сохранённые детские карточки не удалось прочитать, и они отложены на этом телефоне. Проверьте список и добавьте недостающие.';

  @override
  String get childCardShareFailed =>
      'Не удалось поделиться карточкой. Попробуйте ещё раз.';

  @override
  String get childCardNoLocalKnown =>
      'Для этого места не известен местный язык, поэтому карточка показана на английском.';

  @override
  String get navToday => 'Сегодня';

  @override
  String get navTrips => 'Поездки';

  @override
  String navTalk(String name) {
    return 'Знакомьтесь: $name';
  }

  @override
  String get aiGuideLabel => 'ИИ-гид';

  @override
  String get todayNoTrip => 'Куда едем?';

  @override
  String get todayStartTrip => 'Начать поездку';

  @override
  String get todaySeeTrip => 'Моя поездка';

  @override
  String guideGreeting(String name) {
    return 'Здравствуйте! Я $name, ваш ИИ-гид. Я помогу найти дорогу, поговорить с людьми и путешествовать безопасно.';
  }

  @override
  String get guideHear => 'Послушать гида';

  @override
  String get guideStop => 'Стоп';

  @override
  String get guidePreviewNote =>
      'Предпросмотр: лицо вашего ИИ-гида и голос вашего телефона. Разговор появится позже.';

  @override
  String get guideVoiceFallback =>
      'В вашем телефоне пока нет голоса для этого языка, поэтому гид говорит по-английски.';

  @override
  String get todayPickTrip => 'В какой мы поездке?';

  @override
  String get todayChooseTrip => 'Выбрать поездку';

  @override
  String get guideNoVoice =>
      'На этом телефоне не установлен голос, поэтому гид показывает свои слова только субтитрами.';

  @override
  String get childCardDeleteWaiting =>
      'Фото ещё сохраняется, поэтому карточка не удалена. Нажмите «Удалить» ещё раз чуть позже.';

  @override
  String linaAndYou(String name) {
    return '$name и вы';
  }

  @override
  String get linaAndYouHint =>
      'Её имя, как она к вам обращается и что она помнит';

  @override
  String get guideNotPerson => 'Ваш ИИ-гид, а не человек';

  @override
  String get guideNameLabel => 'Её имя';

  @override
  String guideNameHint(String name) {
    return 'Оставьте пустым, чтобы было $name.';
  }

  @override
  String get callMeLabel => 'Как она к вам обращается';

  @override
  String get callMeNotSet => 'Не задано';

  @override
  String get callMeHint =>
      'Хранится на этом телефоне. Резервная копия телефона может его включать.';

  @override
  String get toneLabel => 'Как она говорит';

  @override
  String get toneFriendly => 'Дружелюбно';

  @override
  String get toneProfessional => 'Деловито';

  @override
  String get tonePlayful => 'Весело';

  @override
  String toneNote(String name) {
    return '$name будет так говорить, когда сможет с вами разговаривать.';
  }

  @override
  String memoriesTitle(String name) {
    return 'Что помнит $name';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Хранится на этом телефоне; резервная копия самого телефона может это включать. Во время разговора $name читает это, когда нужно, и оно отправляется в Gemini от Google вместе с разговором. Удаляйте что угодно в любой момент.';
  }

  @override
  String get memoriesEmpty =>
      'Пока ничего. Добавьте то, что ей стоит помнить, например аллергию или любимую еду.';

  @override
  String get memoryAdd => 'Добавить';

  @override
  String get memoryAddHint => 'Например: у меня аллергия на орехи';

  @override
  String get memoryForget => 'Забыть это';

  @override
  String get memoriesForgetAll => 'Забыть всё';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'Пусть $name забудет всё, что помнит? Это нельзя отменить.';
  }

  @override
  String get memoryForgotten => 'Забыто';

  @override
  String get actionUndo => 'Отменить';

  @override
  String memoriesFull(String name) {
    return '$name помнит до 50 вещей. Удалите одну, чтобы добавить другую.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Здравствуйте, $you! Я $name, ваш ИИ-гид. Я помогу найти дорогу, поговорить с людьми и путешествовать безопасно.';
  }

  @override
  String guideRecovered(String name) {
    return 'Часть того, что помнила $name, не удалось прочитать; это отложено на этом телефоне. Проверьте список и добавьте недостающее.';
  }

  @override
  String get undoChangedSince =>
      'С тех пор это изменилось, поэтому отменить нельзя.';

  @override
  String helpEmergencyIn(String country) {
    return 'Экстренная помощь: $country';
  }

  @override
  String get helpNoTrip =>
      'Добавьте поездку с местом назначения, и здесь появятся экстренные номера этой страны. Номера любой страны — одним нажатием ниже.';

  @override
  String get helpAllCountries => 'Экстренные номера любой страны';

  @override
  String get helpDialerNote =>
      'Кнопка открывает набор номера на телефоне с уже введённым номером; звоните вы сами. Работает без интернета.';

  @override
  String helpCannotCall(String number) {
    return 'Это устройство не может открыть звонок. Наберите $number с телефона.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Также: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'Видеолицо: $name (тест)';
  }

  @override
  String get faceTestTitle => 'Видеолицо (тест)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'Тест реалистичного лица: $name говорит живым голосом. Нужен интернет, сеанс длится не больше $minutes минут.';
  }

  @override
  String get faceTestStart => 'Начать';

  @override
  String faceTestSayHello(String name) {
    return 'Пусть $name поздоровается';
  }

  @override
  String get faceTestHelloPrompt =>
      'Пожалуйста, тепло поприветствуй меня одной-двумя короткими фразами и скажи, чем можешь помочь в поездке.';

  @override
  String get faceTestConnecting => 'Подключение…';

  @override
  String get faceTestEnded => 'Сеанс завершён.';

  @override
  String get faceTestUnavailable =>
      'Видеолицо сейчас недоступно. Попробуйте позже.';

  @override
  String get faceTestLimit =>
      'Сеансы видеолица на сегодня закончились. Попробуйте завтра.';

  @override
  String get faceTestOffline =>
      'Нет подключения. Проверьте интернет и попробуйте снова.';

  @override
  String guideVoiceNote(String name) {
    return 'Онлайн $name говорит естественным голосом ИИ, без сети — голосом вашего телефона.';
  }

  @override
  String convTalk(String name) {
    return '$name: разговор';
  }

  @override
  String get convStart => 'Начать разговор';

  @override
  String get convEnd => 'Закончить разговор';

  @override
  String get convConnecting => 'Подключение…';

  @override
  String get convListening => 'Слушаю… говорите, когда захотите.';

  @override
  String convSpeaking(String name) {
    return '$name говорит…';
  }

  @override
  String get convInterrupt => 'Перебить';

  @override
  String get convEnded => 'Разговор завершён.';

  @override
  String convUnavailable(String name) {
    return 'Разговор сейчас недоступен: $name не отвечает. Попробуйте позже.';
  }

  @override
  String get convLimit =>
      'Разговоры на сегодня закончились. Попробуйте завтра.';

  @override
  String convMicDenied(String name) {
    return 'Микрофон для TravelBuddy выключен. Можно писать: $name прочитает. Или разрешите микрофон в настройках телефона.';
  }

  @override
  String convTypeHint(String name) {
    return 'Сообщение — $name прочитает';
  }

  @override
  String get convSend => 'Отправить';

  @override
  String get convYou => 'Вы';

  @override
  String convPrivacy(String name) {
    return '$name — это ИИ. Ваши слова отправляются в Gemini от Google, чтобы получить ответ; сервер TravelBuddy их не получает.';
  }

  @override
  String get walletIntro =>
      'Билеты, абонементы и брони хранятся на этом телефоне. Открываются без интернета.';

  @override
  String get walletAdd => 'Добавить билет или абонемент';

  @override
  String get walletEmpty =>
      'Здесь пока пусто. Добавьте фото билета, абонемента или брони, чтобы он был с вами.';

  @override
  String get walletSectionReady => 'Можно использовать';

  @override
  String get walletSectionUpcoming => 'Предстоящие';

  @override
  String get walletSectionPast => 'Использованные или просроченные';

  @override
  String get walletKindTicket => 'Билет';

  @override
  String get walletKindPass => 'Абонемент';

  @override
  String get walletKindBooking => 'Бронь';

  @override
  String get walletKindDocument => 'Документ';

  @override
  String get walletStatusValid => 'Действует';

  @override
  String get walletStatusUpcoming => 'Ещё не действует';

  @override
  String get walletStatusExpired => 'Просрочен';

  @override
  String get walletStatusUsed => 'Использован';

  @override
  String walletExpiredBanner(String date) {
    return 'Истёк $date. Больше не действует.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Действует с $date.';
  }

  @override
  String get walletUsedBanner => 'Вы отметили его как использованный.';

  @override
  String get walletMarkUsed => 'Отметить как использованный';

  @override
  String get walletMarkNotUsed => 'Отметить как неиспользованный';

  @override
  String get walletEdit => 'Изменить';

  @override
  String get walletEditTitle => 'Билет или абонемент';

  @override
  String get walletFieldKind => 'Что это';

  @override
  String get walletFieldTitle => 'Название';

  @override
  String get walletFieldTitleHint => 'Например: поезд Токио — Киото';

  @override
  String get walletFieldHolder => 'Для кого';

  @override
  String get walletFieldHolderHint => 'Оставьте пустым, если для вас';

  @override
  String get walletFieldNotes => 'Номер брони, место, заметки';

  @override
  String get walletDates => 'Даты действия';

  @override
  String get walletDatesNone => 'Даты не заданы';

  @override
  String get walletDatesChoose => 'Выбрать даты';

  @override
  String get walletDatesClear => 'Убрать даты';

  @override
  String get walletNeedTitle => 'Дайте название.';

  @override
  String get walletPrivacy =>
      'Хранится только на этом телефоне. Фото сохраняется в точности как снято.';

  @override
  String walletDeleteConfirm(String title) {
    return 'Удалить $title вместе с фото?';
  }

  @override
  String get walletRecovered =>
      'Некоторые сохранённые элементы кошелька не удалось прочитать, они отложены на этом телефоне. Проверьте список и добавьте недостающие.';

  @override
  String get walletNoPhoto => 'Нет фото';

  @override
  String get walletPhotoHint =>
      'Разведите пальцы для увеличения. Если сканер не читает, увеличьте яркость экрана.';

  @override
  String get walletDeleteWaiting =>
      'Фото ещё сохраняется, поэтому элемент не удалён. Попробуйте удалить чуть позже.';

  @override
  String walletForHolder(String name) {
    return 'Для: $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'С $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'До $date';
  }

  @override
  String interpIntro(String name) {
    return 'Говорите по очереди, по одной фразе. $name произносит каждую на другом языке вслух и показывает на экране.';
  }

  @override
  String get interpYouSpeak => 'Вы говорите';

  @override
  String get interpTheySpeak => 'Собеседник говорит';

  @override
  String get interpChoose => 'Выберите язык';

  @override
  String get interpSwap => 'Поменять языки';

  @override
  String get interpSame => 'Выберите два разных языка.';

  @override
  String get interpStart => 'Начать перевод';

  @override
  String get interpHeard => 'Услышано';

  @override
  String get interpTranslation => 'Перевод';

  @override
  String get interpTypeHint => 'Введите текст для перевода';

  @override
  String interpPrivacy(String name) {
    return '$name — это ИИ, и она может ошибаться: в медицинских, юридических и связанных с безопасностью вопросах уточните у специалиста. Сказанное отправляется в Gemini от Google для перевода; сервер TravelBuddy его не получает.';
  }

  @override
  String get tripFindFlights => 'Найти авиабилеты';

  @override
  String get tripFindStays => 'Найти жильё';

  @override
  String get tripHandoffNote =>
      'Открывает сайт самого поставщика. Цены, бронирование и оплата — у него; TravelBuddy в бронировании не участвует.';

  @override
  String get tripHandoffFailed =>
      'Не удалось открыть сайт. Попробуйте ещё раз.';

  @override
  String get budgetTitle => 'Бюджет поездки';

  @override
  String get budgetOpen => 'Бюджет';

  @override
  String budgetCardTotal(String amount) {
    return 'Бюджет: $amount';
  }

  @override
  String get budgetCardNoDates =>
      'Бюджет задан: добавьте даты, чтобы увидеть итог';

  @override
  String get budgetIntro =>
      'Ваши собственные оценки в одной валюте. TravelBuddy точно их складывает; цены на сайтах бронирования могут отличаться.';

  @override
  String get budgetCurrency => 'Валюта';

  @override
  String get budgetFlights => 'Авиабилеты, на человека';

  @override
  String get budgetStay => 'Жильё, за ночь';

  @override
  String get budgetTransport => 'Местный транспорт, на человека в день';

  @override
  String get budgetFood => 'Еда, на человека в день';

  @override
  String get budgetActivities => 'Развлечения и билеты, всего';

  @override
  String budgetMargin(int percent) {
    return 'Запас на непредвиденное: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека',
      many: '$count человек',
      few: '$count человека',
      one: '$count человек',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночи',
      many: '$count ночей',
      few: '$count ночи',
      one: '$count ночь',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Промежуточный итог';

  @override
  String budgetMarginLine(int percent) {
    return 'Запас $percent%';
  }

  @override
  String get budgetTotal => 'Итого';

  @override
  String get budgetNeedDates =>
      'Добавьте даты поездки, чтобы посчитать ночи и дни.';

  @override
  String get budgetRemove => 'Удалить бюджет';

  @override
  String get budgetBadAmount => 'Используйте целые числа до 100 000 000.';

  @override
  String get convTapToTalk => 'Нажмите, чтобы говорить';

  @override
  String get convTapToTalkHint =>
      'Для шумных мест: микрофон записывает только между «Говорить» и «Готово».';

  @override
  String get convSpeak => 'Говорить';

  @override
  String get convDone => 'Готово';

  @override
  String get convTapToSpeakStatus => 'Нажмите «Говорить», когда будете готовы.';

  @override
  String get interpShowCard => 'Показать на весь экран';

  @override
  String get privacyTitle => 'Ваши данные и конфиденциальность';

  @override
  String get privacySubtitle =>
      'Что остаётся на этом телефоне, что уходит с него и как это удалить';

  @override
  String get privacyOnPhone => 'Хранится только на этом телефоне';

  @override
  String privacyMemories(String name) {
    return 'Что помнит $name';
  }

  @override
  String get privacyLeaves =>
      'Что уходит с вашего телефона, только когда вы этим пользуетесь';

  @override
  String privacyLina(String name) {
    return '$name и Переводчик: то, что вы говорите, отправляется в Gemini от Google для ответа или перевода вместе с тем, что $name читает в приложении, чтобы ответить: поездка, билет, лекарство или то, что она запомнила. Сервер TravelBuddy этого не получает.';
  }

  @override
  String privacyFace(String name) {
    return 'Видеолицо: $name — в Simli уходит только её собственный голос, чтобы двигать лицо. Ваш голос — нет.';
  }

  @override
  String get privacyServer =>
      'Сервер TravelBuddy: случайный код установки для подсчёта ежедневного использования. Ни имени, ни поездок, ни слов.';

  @override
  String get privacyBooking =>
      'Поиск рейсов и жилья: то, что вы ищете (места, даты, число путешественников), идёт через сервер TravelBuddy к туристическому поставщику Duffel; ссылка на бронирование отправляет это прямо на тот сайт, когда вы её нажимаете. Когда вы бронируете в приложении, имена, даты рождения, e-mail и телефоны путешественников идут тем же путём в Duffel и авиакомпанию или отель. Наш сервер ничего из этого не хранит.';

  @override
  String get privacyNoTracking =>
      'Без рекламы, без отслеживания, без аналитики.';

  @override
  String get privacyPermissions => 'Разрешения';

  @override
  String get privacyPermissionsText =>
      'Микрофон, камера, фото и уведомления запрашиваются, когда впервые нужны. Изменить их можно в любой момент.';

  @override
  String get privacyOpenSettings => 'Открыть настройки телефона';

  @override
  String get privacyDelete => 'Удалить всё';

  @override
  String get privacyDeleteText =>
      'Удаляет всё, что перечислено в разделе «Хранится только на этом телефоне», вместе с фото, напоминаниями и резервными копиями. Настройки остаются.';

  @override
  String get privacyDeleteConfirm =>
      'Удалить всё на этом телефоне? Это нельзя отменить.';

  @override
  String get privacyDeleted => 'Всё удалено.';

  @override
  String get rideTitle => 'Записи поездок';

  @override
  String get rideSubtitle =>
      'Перед такси или машиной по вызову: её фото и номер, готовые к отправке.';

  @override
  String get rideAdd => 'Записать поездку';

  @override
  String get rideEmpty =>
      'Записей поездок нет. Перед посадкой сфотографируйте машину и запишите её номер.';

  @override
  String get ridePlate => 'Номер машины';

  @override
  String get rideCar => 'Машина: цвет, марка, компания';

  @override
  String get rideDriver => 'Имя водителя, если указано';

  @override
  String get rideNeedPlate => 'Введите номер машины.';

  @override
  String get rideShare => 'Поделиться';

  @override
  String rideShareText(String time, String plate) {
    return 'Поездка в $time: номер $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Машина: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Водитель: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Хранится на этом телефоне $days дней, затем удаляется. Отправляется, только когда вы нажимаете «Поделиться».';
  }

  @override
  String get rideDeleteConfirm => 'Удалить эту запись поездки и её фото?';

  @override
  String get meetTitle => 'Место встречи';

  @override
  String get meetHint =>
      'В людном месте выберите, где встретиться, если потеряетесь. Каждая детская карточка показывает его, пока оно действует.';

  @override
  String get meetSet => 'Выбрать место встречи';

  @override
  String get meetChange => 'Изменить';

  @override
  String get meetRemove => 'Убрать';

  @override
  String get meetPlace => 'Где встречаемся';

  @override
  String get meetPlaceHint => 'Например: под большими часами в главном зале';

  @override
  String get meetNote => 'Как его найти (необязательно)';

  @override
  String get meetUntil => 'Показывать до';

  @override
  String get meetUntil2h => 'Через 2 часа';

  @override
  String get meetUntil4h => 'Через 4 часа';

  @override
  String get meetUntilToday => 'До конца дня';

  @override
  String get meetUntilTomorrow => 'До конца завтрашнего дня';

  @override
  String get meetNeedPlace => 'Укажите, где встречаетесь.';

  @override
  String meetActive(String time) {
    return 'До $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Место встречи: $place';
  }

  @override
  String get costTitle => 'Общие расходы';

  @override
  String get costOpen => 'Расходы';

  @override
  String costCardTotal(String amount) {
    return 'Потрачено: $amount';
  }

  @override
  String get costIntro =>
      'Расходы группы поровну между теми, кого вы выберете. TravelBuddy точно всё считает и показывает, кто кому должен.';

  @override
  String get costAdd => 'Добавить расход';

  @override
  String get costEmpty => 'Расходов пока нет.';

  @override
  String get costTotal => 'Всего потрачено';

  @override
  String costOfBudget(String amount) {
    return 'из бюджета $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'Расчёт в $currency';
  }

  @override
  String get costPeople => 'Кто платил, кто должен';

  @override
  String costGetsBack(String amount) {
    return 'Получит $amount';
  }

  @override
  String costOwes(String amount) {
    return 'Должен $amount';
  }

  @override
  String get costEven => 'В расчёте';

  @override
  String get costSettle => 'Чтобы рассчитаться';

  @override
  String costPays(String from, String to, String amount) {
    return '$from платит $to $amount';
  }

  @override
  String get costAllSettled => 'Все в расчёте.';

  @override
  String get costEditTitle => 'Расход';

  @override
  String get costWhat => 'Что это было';

  @override
  String get costAmount => 'Сумма';

  @override
  String costRate(String from, String to) {
    return '1 $from в $to';
  }

  @override
  String costRateNote(String date) {
    return 'Курс введён вами $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Введите курс для $currency.';
  }

  @override
  String get costPaidBy => 'Платил';

  @override
  String get costSplit => 'Делят';

  @override
  String get costKind => 'Вид';

  @override
  String get costKindFlights => 'Авиабилеты';

  @override
  String get costKindStay => 'Жильё';

  @override
  String get costKindTransport => 'Транспорт';

  @override
  String get costKindFood => 'Еда';

  @override
  String get costKindActivities => 'Развлечения';

  @override
  String get costKindOther => 'Другое';

  @override
  String get costNeedTitle => 'Укажите, что это было.';

  @override
  String get costBadAmount => 'Введите сумму, например 12,50.';

  @override
  String get costNeedSplit => 'Выберите, кто делит.';

  @override
  String get costDeleteConfirm => 'Удалить этот расход?';

  @override
  String get costGetsBackShort => 'Получит';

  @override
  String get costOwesShort => 'Должен';

  @override
  String get helpMoreDetails => 'Другие номера';

  @override
  String linaDidChange(String name) {
    return '$name внесла это изменение.';
  }

  @override
  String get tripPlan => 'План';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Как добраться';

  @override
  String planDay(int n) {
    return 'День $n';
  }

  @override
  String planNote(String name, String date) {
    return '$name нашла это $date. Места, время и цены могут меняться: проверьте перед бронированием или поездкой.';
  }

  @override
  String get planSources => 'Источники';

  @override
  String get convSearchSuggestions => 'Подсказки поиска Google';

  @override
  String get planRemove => 'Удалить план';

  @override
  String get hereTitle => 'Где вы';

  @override
  String get hereSubtitle =>
      'Ваше место и ссылка на карту — показать водителю или поделиться';

  @override
  String hereWithin(int meters) {
    return 'Точность около $meters м';
  }

  @override
  String hereAt(String time) {
    return 'Найдено в $time';
  }

  @override
  String get hereOpenMaps => 'Открыть в Картах';

  @override
  String get hereShare => 'Поделиться';

  @override
  String get hereUpdate => 'Найти снова';

  @override
  String get hereOff =>
      'На телефоне выключена геолокация. Включите её, чтобы увидеть, где вы.';

  @override
  String get hereDenied =>
      'TravelBuddy не может использовать ваше местоположение. Разрешите это в настройках телефона.';

  @override
  String get hereFailed =>
      'Не удалось определить местоположение. Попробуйте ещё раз, лучше на открытом месте.';

  @override
  String get hereOpenSettings => 'Открыть настройки';

  @override
  String get hereFinding => 'Определяем, где вы…';

  @override
  String privacyLocation(String name) {
    return 'Где вы: только когда спрашиваете вы или $name, отправляется вместе с вопросом в Gemini от Google; на сервере не хранится.';
  }

  @override
  String convShowLina(String name) {
    return '$name, посмотри';
  }

  @override
  String get convPhotoTake => 'Сделать фото';

  @override
  String get convPhotoChoose => 'Выбрать фото';

  @override
  String get convPhotoPrompt =>
      'Посмотри на это фото и скажи, что оно значит и что мне делать.';

  @override
  String convPhotoShown(String name) {
    return '$name смотрит на это';
  }

  @override
  String privacyCamera(String name) {
    return 'Фото, которые вы показываете (их видит $name): отправляются в Gemini от Google, только когда вы нажимаете «Показать», и не хранятся.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Видеолицо: $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Выключено: голос начинается быстрее и не прерывается при слабой связи.';

  @override
  String get dirTitle => 'Маршрут';

  @override
  String get dirFrom => 'Откуда';

  @override
  String get dirTo => 'Куда';

  @override
  String get dirFromHere => 'Где вы сейчас';

  @override
  String get dirModeDriving => 'Машина или такси';

  @override
  String get dirModeWalking => 'Пешком';

  @override
  String get dirModeTransit => 'Общественный транспорт';

  @override
  String get dirModeBicycling => 'Велосипед';

  @override
  String get dirShare => 'Поделиться маршрутом';

  @override
  String dirNote(String name) {
    return '$name советует';
  }

  @override
  String get dirMapsNote =>
      'Карта, пробки и время откроются в приложении карт.';

  @override
  String walletShareTip(String name) {
    return 'Билеты в почте или файлах: поделитесь ими с TravelBuddy или покажите в камеру — $name их увидит.';
  }

  @override
  String get dirMapByGoogle => 'Маршрут: Google';

  @override
  String dirMinutes(int n) {
    return '$n мин';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String get placeDirections => 'Маршрут';

  @override
  String placePhotoBy(String author) {
    return 'Фото: $author';
  }

  @override
  String get placePhotosGoogle => 'Фото и сведения о месте: Google Карты';

  @override
  String privacyMaps(String name) {
    return 'Места и маршруты, которые показывает $name: название места или начало и конец маршрута передаются через наш сервер в Google Карты, а фото и карта загружаются из Google; ничего не хранится.';
  }

  @override
  String get extraTraffic => 'ГИБДД (дорожная полиция)';

  @override
  String get extraTourist => 'Помощь туристам';

  @override
  String get extraNonEmergency => 'Полиция, не срочно';

  @override
  String get extraMunicipal => 'Местная полиция';

  @override
  String get extraCoastGuard => 'Береговая охрана';

  @override
  String get extraSea => 'Спасение на море';

  @override
  String get extraMountain => 'Горноспасатели';

  @override
  String get extraSearchRescue => 'Поиск и спасение';

  @override
  String get extraCivil => 'Гражданская защита';

  @override
  String get extraGas => 'Утечка газа';

  @override
  String get extraElectricity => 'Отключение электричества';

  @override
  String get extraWater => 'Аварии водоснабжения';

  @override
  String get extraPoison => 'Токсикологический центр';

  @override
  String get extraRoad => 'Помощь на дороге';

  @override
  String get extraChildren => 'Детский телефон доверия';

  @override
  String get extraCrisis => 'Телефон доверия';

  @override
  String get extraViolence => 'Домашнее насилие';

  @override
  String get extraDoctor => 'Врач, не срочно';

  @override
  String get extraForest => 'Лесной пожар';

  @override
  String get extraDeaf => 'Текст или SMS для глухих';

  @override
  String get extraMobile => 'С мобильного телефона';

  @override
  String get extraSourceEnglish => 'Подробнее из источника, на английском';

  @override
  String talkLimitNext(String time) {
    return 'Разговоры на сегодня закончились. Новые начнутся в $time.';
  }

  @override
  String get talkLimitStill =>
      'Это работает без разговора, даже без интернета:';

  @override
  String get talkLimitHelp => 'Экстренные номера';

  @override
  String get talkLimitWallet => 'Ваши билеты и документы';

  @override
  String get talkLimitToday => 'План на сегодня';

  @override
  String convLeft(int count) {
    return 'Осталось разговоров сегодня: $count';
  }

  @override
  String get extraAdvice => 'Линия экстренных консультаций';

  @override
  String helpDialKeypad(String number) {
    return 'Номер $number скопирован. iPhone набирает номера с # или * только с клавиатуры: откройте «Телефон», вставьте номер и позвоните.';
  }

  @override
  String get extraFreeCall => 'Бесплатный звонок';

  @override
  String get extraPaidCall => 'Звонок платный';

  @override
  String get photoCameraOff =>
      'Камера для TravelBuddy выключена. Выберите фото или разрешите камеру в настройках телефона.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy не может видеть ваши фото. Сделайте снимок или разрешите доступ к фото в настройках телефона.';

  @override
  String get walletPhotoAdd => 'Добавьте фото';

  @override
  String get walletSectionDetails => 'Подробности';

  @override
  String get medYourPlans => 'Ваши лекарства';

  @override
  String get flightsTitle => 'Авиабилеты';

  @override
  String get flightsFrom => 'Откуда';

  @override
  String get flightsTo => 'Куда';

  @override
  String get flightsChoosePlace => 'Выберите аэропорт или город';

  @override
  String get flightsPlaceHint => 'Город или аэропорт';

  @override
  String get flightsPlaceNone => 'Нет аэропорта или города с таким названием.';

  @override
  String get flightsSwap => 'Поменять местами откуда и куда';

  @override
  String get flightsDates => 'Даты';

  @override
  String get flightsDepart => 'Туда';

  @override
  String get flightsReturn => 'Обратно';

  @override
  String get flightsOneWay => 'Только в одну сторону';

  @override
  String get flightsAddReturn => 'Добавить обратный рейс';

  @override
  String get flightsWho => 'Пассажиры';

  @override
  String get flightsAdults => 'Взрослые';

  @override
  String flightsChildAge(int number) {
    return 'Возраст ребёнка $number';
  }

  @override
  String get flightsAddChild => 'Добавить ребёнка';

  @override
  String get flightsRemoveChild => 'Убрать этого ребёнка';

  @override
  String get flightsCabin => 'Класс';

  @override
  String get flightsCabinEconomy => 'Эконом';

  @override
  String get flightsCabinPremium => 'Премиум-эконом';

  @override
  String get flightsCabinBusiness => 'Бизнес';

  @override
  String get flightsCabinFirst => 'Первый';

  @override
  String get flightsNonstop => 'Только прямые';

  @override
  String get flightsSearch => 'Найти рейсы';

  @override
  String get flightsNeedPlaces => 'Выберите, откуда и куда вы летите.';

  @override
  String get flightsPaidToProvider =>
      'Цены приходят напрямую от авиакомпаний, с налогами и сборами. Оплата идёт авиакомпании через нашего партнёра по бронированию.';

  @override
  String get flightsSearching => 'Запрашиваем цены у авиакомпаний…';

  @override
  String get flightsNone => 'Подходящих рейсов нет.';

  @override
  String get flightsNoneHint =>
      'Попробуйте другие даты или соседний аэропорт либо разрешите пересадки.';

  @override
  String get flightsSortCheapest => 'Дешевле';

  @override
  String get flightsSortFastest => 'Быстрее';

  @override
  String get flightsSortEarliest => 'Раньше';

  @override
  String get flightsNonstopLabel => 'Прямой';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пересадки',
      many: '$count пересадок',
      few: '$count пересадки',
      one: '$count пересадка',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пассажира',
      many: '$count пассажиров',
      few: '$count пассажира',
      one: '$count пассажир',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count места багажа',
      many: '$count мест багажа',
      few: '$count места багажа',
      one: '$count место багажа',
      zero: 'Без багажа',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count места ручной клади',
      many: '$count мест ручной клади',
      few: '$count места ручной клади',
      one: '$count место ручной клади',
      zero: 'Без ручной клади',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Возвратный';

  @override
  String get flightsNotRefundable => 'Невозвратный';

  @override
  String get flightsTotalIncluded => 'Итого за всех, с налогами и сборами';

  @override
  String get flightsTestMode =>
      'Тестовый режим: примерные цены тестовой авиакомпании поставщика. Ничего не бронируется и не списывается по-настоящему.';

  @override
  String get flightsOff =>
      'Поиск рейсов в TravelBuddy сейчас недоступен. В Google Flights эти даты уже готовы.';

  @override
  String get flightsLimit =>
      'Вы использовали сегодняшние поиски рейсов. Попробуйте завтра.';

  @override
  String get flightsOffline =>
      'Авиакомпании не отвечают. Проверьте подключение и попробуйте ещё раз.';

  @override
  String get flightsRetry => 'Повторить';

  @override
  String get flightsOpenGoogle => 'Открыть Google Flights';

  @override
  String get flightsOfferGone =>
      'Этот тариф больше недоступен. Найдите актуальные цены заново.';

  @override
  String get flightsRefused =>
      'Авиакомпания не приняла эти данные. Проверьте имена и дату рождения.';

  @override
  String get flightsUnconfirmed =>
      'Ответ авиакомпании не пришёл. Прежде чем пробовать снова, проверьте почту — нет ли подтверждения.';

  @override
  String get flightsBookingOff =>
      'Бронирование в TravelBuddy скоро откроется. А пока бронируйте этот тариф у авиакомпании или в Google Flights.';

  @override
  String get flightsSearchAgain => 'Искать снова';

  @override
  String get flightsReview => 'Проверка и бронирование';

  @override
  String get flightsTotalToPay => 'К оплате';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Включая $amount налогов и сборов';
  }

  @override
  String get flightsCheckingPrice => 'Проверяем цену у авиакомпании…';

  @override
  String flightsPriceChecked(String time) {
    return 'Цена проверена у авиакомпании в $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'Цена изменилась с $was на $now. Проверьте её перед бронированием.';
  }

  @override
  String get flightsOutbound => 'Туда';

  @override
  String flightsLayover(String time, String place) {
    return '$time на пересадку в $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Выполняет $airline';
  }

  @override
  String get flightsRules => 'Багаж и правила';

  @override
  String get flightsChanges => 'Изменения';

  @override
  String get flightsRefunds => 'Возврат';

  @override
  String get flightsRuleYes => 'Разрешено';

  @override
  String flightsRuleFee(String amount) {
    return 'Разрешено, сбор $amount';
  }

  @override
  String get flightsRuleNo => 'Не разрешено';

  @override
  String get flightsRuleAsk => 'Уточните у авиакомпании';

  @override
  String flightsTraveler(int number) {
    return 'Пассажир $number';
  }

  @override
  String get flightsAdult => 'Взрослый';

  @override
  String get flightsChild => 'Ребёнок';

  @override
  String get flightsNamesAsPassport => 'Имена точно как в паспорте.';

  @override
  String get flightsTitleField => 'Обращение';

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
  String get flightsGivenNames => 'Имя';

  @override
  String get flightsFamilyName => 'Фамилия';

  @override
  String get flightsBornOn => 'Дата рождения';

  @override
  String get flightsSex => 'Пол, как в паспорте';

  @override
  String get flightsFemale => 'Женский';

  @override
  String get flightsMale => 'Мужской';

  @override
  String get flightsContact => 'Контакты для авиакомпании';

  @override
  String get flightsContactHint =>
      'Сюда авиакомпания пришлёт изменения расписания и задержки.';

  @override
  String get flightsEmail => 'Эл. почта';

  @override
  String get flightsPhone => 'Мобильный номер с кодом страны';

  @override
  String get flightsAccept =>
      'Я проверил(а) имена и принимаю условия перевозки авиакомпании.';

  @override
  String get flightsConditions => 'Условия перевозки авиакомпании';

  @override
  String get flightsMissing =>
      'Заполните данные каждого пассажира, чтобы забронировать.';

  @override
  String get flightsBadEmail => 'Введите действительный адрес эл. почты.';

  @override
  String get flightsBadPhone => 'Введите мобильный номер с + и кодом страны.';

  @override
  String get flightsAcceptFirst =>
      'Отметьте флажок, чтобы принять условия авиакомпании.';

  @override
  String flightsBook(String amount) {
    return 'Забронировать за $amount';
  }

  @override
  String get flightsBooking => 'Бронируем у авиакомпании…';

  @override
  String get flightsBooked => 'Бронирование готово';

  @override
  String get flightsReference => 'Код бронирования';

  @override
  String flightsReferenceHint(String airline) {
    return 'По нему можно зарегистрироваться и управлять бронированием в $airline.';
  }

  @override
  String get flightsCopy => 'Скопировать код бронирования';

  @override
  String get flightsCopied => 'Код бронирования скопирован';

  @override
  String get flightsTotalPaid => 'Оплачено';

  @override
  String get flightsSavedWallet =>
      'Сохранено в кошельке вместе с кодом бронирования.';

  @override
  String get flightsDone => 'Готово';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Рейс $from — $to';
  }

  @override
  String get flightsTestBooking =>
      'Тестовое бронирование: это не настоящий билет.';

  @override
  String flightsHours(int h) {
    return '$h ч';
  }

  @override
  String get travelerChild => 'Ребёнок до 18 лет';

  @override
  String get travelerChildAge => 'Возраст сейчас';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age года',
      many: '$age лет',
      few: '$age года',
      one: '$age год',
      zero: 'Меньше года',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age года',
      many: '$age лет',
      few: '$age года',
      one: '$age год',
    );
    return '$_temp0';
  }

  @override
  String get staysTitle => 'Отели';

  @override
  String get staysWhere => 'Где остановиться';

  @override
  String get staysChoosePlace => 'Выберите город или район';

  @override
  String get staysSearch => 'Найти отели';

  @override
  String get staysNeedPlace => 'Выберите, где хотите остановиться.';

  @override
  String get staysTooLong => 'Проживание — не больше 30 ночей.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночи',
      many: '$count ночей',
      few: '$count ночи',
      one: '$count ночь',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count номера',
      many: '$count номеров',
      few: '$count номера',
      one: '$count номер',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Номера';

  @override
  String get staysPaidToProvider =>
      'Цены приходят прямо от отелей, за всё проживание. Оплата идёт отелю через нашего партнёра по бронированию.';

  @override
  String get staysSearching => 'Запрашиваем цены у отелей…';

  @override
  String get staysTestMode =>
      'Тестовый режим: примеры отелей из тестовой системы поставщика. Ничего не бронируется и не списывается по-настоящему.';

  @override
  String get staysSortRating => 'С лучшими отзывами';

  @override
  String get staysNone =>
      'На эти даты здесь нет отелей. Попробуйте другие даты или соседний район.';

  @override
  String get staysOpenBookingCom => 'Открыть Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Итого за $nights ночи, с налогами',
      many: 'Итого за $nights ночей, с налогами',
      few: 'Итого за $nights ночи, с налогами',
      one: 'Итого за $nights ночь, с налогами',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount в отеле';
  }

  @override
  String staysStars(int count) {
    return 'Отель $count★';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отзыва',
      many: '$count отзывов',
      few: '$count отзыва',
      one: '$count отзыв',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Выберите номер';

  @override
  String staysCheckInAfter(String time) {
    return 'Заезд с $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Выезд до $time';
  }

  @override
  String get staysNoRooms =>
      'На эти даты номеров нет. Попробуйте другие даты или другой отель.';

  @override
  String get staysRoom => 'Номер';

  @override
  String get staysLocalTimes =>
      'Время указано в часовом поясе вашего телефона.';

  @override
  String get staysRoomOnly => 'Без питания';

  @override
  String get staysBreakfast => 'С завтраком';

  @override
  String get staysHalfBoard => 'Завтрак и ужин';

  @override
  String get staysFullBoard => 'Полный пансион';

  @override
  String get staysAllInclusive => 'Всё включено';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Бесплатная отмена до $when';
  }

  @override
  String get staysPartRefund => 'Частичный возврат';

  @override
  String get staysNoRefund => 'Без возврата';

  @override
  String get staysPayAtHotel => 'Оплата в отеле';

  @override
  String get staysChoose => 'Выбрать этот номер';

  @override
  String get staysYourStay => 'Ваше проживание';

  @override
  String get staysCancellation => 'Отмена';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$amount вернут при отмене до $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Плюс $amount оплачивается в отеле (например, туристический налог)';
  }

  @override
  String get staysChecking => 'Проверяем цену в отеле…';

  @override
  String staysChecked(String time) {
    return 'Цена проверена в отеле в $time';
  }

  @override
  String get staysBookingSoon =>
      'Бронирование в TravelBuddy скоро откроется. А пока забронируйте этот номер на Booking.com — даты и гости уже заполнены.';

  @override
  String get staysPayAtHotelNote =>
      'Этот тариф оплачивается в отеле, поэтому бронируется у отеля: на Booking.com даты и гости уже заполнены.';

  @override
  String get staysLeadGuest => 'Гость';

  @override
  String get staysLeadGuestHint =>
      'Номер бронируется на это имя. Возьмите документ с тем же именем для заселения.';

  @override
  String get staysRequests => 'Пожелания отелю (необязательно)';

  @override
  String get staysRequestsHint =>
      'Например, тихий номер или поздний заезд. Без данных о здоровье.';

  @override
  String get staysAccept =>
      'Я проверил(а) имя и даты и принимаю условия отмены отеля.';

  @override
  String get staysAcceptFirst =>
      'Отметьте поле, чтобы подтвердить имя, даты и условия отмены.';

  @override
  String get staysOtherRooms => 'Другие номера';

  @override
  String get staysBooking => 'Бронируем в отеле…';

  @override
  String get staysReferenceHint =>
      'Покажите его при заселении и используйте для управления бронью в отеле.';

  @override
  String get staysTestBooking => 'Тестовая бронь: не настоящее бронирование.';

  @override
  String get planNone => 'У этой поездки нет плана';

  @override
  String planNoneBody(String name) {
    return '$name может составить план: попросите её, и план с источниками появится здесь.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Вы платите $amount — получатель: $to';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from платит вам $amount';
  }

  @override
  String get hereTypeLabel => 'Или введите, где вы';

  @override
  String get hereTypeHint => 'Улица, станция или ориентир, с городом';

  @override
  String get hereTypeUse => 'Использовать это место';

  @override
  String hereTypedNote(String name) {
    return 'Вы ввели это место. $name использует его, пока местоположение телефона не разрешено.';
  }

  @override
  String get hereTypeAgain => 'Ввести другое место';

  @override
  String get tripDraftRestored =>
      'Вы добавляли эту поездку, когда TravelBuddy закрылся. Всё, что вы ввели, сохранилось.';

  @override
  String get tripDraftStartOver => 'Начать заново';

  @override
  String get rideIdPhoto => 'Удостоверение водителя (необязательно)';

  @override
  String get rideIdPhotoNote =>
      'Где водители показывают удостоверение, его фото поможет, если понадобится найти машину.';

  @override
  String get ridePlace => 'Где вы сели (необязательно)';

  @override
  String rideSharePlace(String place) {
    return 'Посадка: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name: нужно ваше согласие';
  }

  @override
  String get tapConfirm => 'Подтвердить';

  @override
  String get tapNotNow => 'Не сейчас';

  @override
  String get tapRemember => 'Запомнить';

  @override
  String get tapForgetAll => 'Забыть всё запомненное';

  @override
  String get tapAddTraveler => 'Добавить путешественника в поездку';

  @override
  String get tapDeleteTrip => 'Удалить эту поездку';

  @override
  String get tapSaveWallet => 'Сохранить в Кошелёк';

  @override
  String get tapMarkUsed => 'Отметить как использованный';

  @override
  String get tapMarkNotUsed => 'Отметить как неиспользованный';

  @override
  String get tapDeleteWallet => 'Удалить из Кошелька';

  @override
  String get tapSaveChildCard => 'Сохранить детскую карточку';

  @override
  String get tapDeleteChildCard => 'Удалить детскую карточку';

  @override
  String get tapConfirmMedicine =>
      'Подтвердить лекарство и включить напоминания';

  @override
  String get tapDeleteMedicine => 'Удалить лекарство и его историю';

  @override
  String get tapRecordDose => 'Записать приём';

  @override
  String get tapMedicineNames =>
      'Изменить, как напоминания показывают названия лекарств';

  @override
  String get tapSetting => 'Изменить настройку';

  @override
  String get tapDeleteAll => 'Удалить всё на этом телефоне';

  @override
  String get tapDiscardSetAside =>
      'Удалить копию, сохранённую после восстановления';

  @override
  String get tapGoAhead => 'Продолжить';

  @override
  String get lostTitle => 'Потерян кошелёк или карты';

  @override
  String get lostSubtitle => 'Спокойные шаги по порядку';

  @override
  String get lostIntro => 'По одному шагу. Нажмите на шаг, когда он сделан.';

  @override
  String get lostDanger =>
      'Вам угрожает опасность или вы ранены? Сначала позвоните в экстренную службу.';

  @override
  String get lostEmergencyNumbers => 'Экстренные номера';

  @override
  String get lostFindPolice => 'Ближайший полицейский участок';

  @override
  String get lostStepSearch =>
      'Проверьте сумки и карманы и вспомните, где вы платили в последний раз. Если это был магазин или такси, позвоните туда.';

  @override
  String get lostStepBlock =>
      'Заблокируйте карты сейчас, даже если кошелёк может найтись: в приложении банка или по телефону с его сайта.';

  @override
  String get lostStepPolice =>
      'Заявите о пропаже в ближайшем полицейском участке и попросите номер заявления: его спрашивают банки и страховщики.';

  @override
  String get lostStepPassport =>
      'Если там были паспорт или удостоверение личности, обратитесь в посольство или консульство своей страны за заменой.';

  @override
  String get lostStepWallet =>
      'Ваши билеты, проездные и брони в разделе «Кошелёк» по-прежнему на этом телефоне.';

  @override
  String get tapKeepsPhoto =>
      'Фото, которое вы показали, сохраняется как оригинал.';

  @override
  String get staysWho => 'Гости';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гостя',
      many: '$count гостей',
      few: '$count гостя',
      one: '$count гость',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing =>
      'Укажите имя и фамилию гостя, чтобы забронировать.';

  @override
  String get privacyExport => 'Экспорт моих данных';

  @override
  String privacyExportText(String name) {
    return 'Файл с вашими поездками, путешественниками, кошельком, карточками детей, поездками на такси, лекарствами и тем, что помнит $name, вместе с фото. Вы сами решаете, где сохранить или куда отправить; TravelBuddy никуда его не отправляет.';
  }

  @override
  String get privacyExportSubject => 'Мои данные TravelBuddy';

  @override
  String get privacyExportFailed =>
      'Не удалось создать файл. Попробуйте ещё раз.';

  @override
  String get familyTitle => 'Для семьи';

  @override
  String get familySubtitle =>
      'Туалеты, пеленальные и комнаты матери и ребёнка рядом';

  @override
  String get familyIntro =>
      'Каждая кнопка открывает ваше приложение карт на том, что рядом. Часы работы, доступ и отзывы — такие, как показывает приложение карт; проверьте их там.';

  @override
  String get familyOpensMaps => 'Открывает карты рядом с вами';

  @override
  String get familyToilets => 'Туалеты';

  @override
  String get familyChanging => 'Пеленальная комната';

  @override
  String get familyNursing => 'Комната для кормления';

  @override
  String get familyPharmacy => 'Аптека';

  @override
  String get familyPlayground => 'Детская площадка';

  @override
  String get familyFood => 'Где поесть с детьми';

  @override
  String familyStroller(String name) {
    return 'С коляской: спросите маршрут — $name предупредит о станции или пути только с лестницами и скажет «неизвестно», если источник не говорит, есть ли лифт.';
  }

  @override
  String familyFares(String name) {
    return 'Детские тарифы и возраст бесплатного проезда зависят от перевозчика. $name помечает детский тариф как оценку, если не показывает источник.';
  }

  @override
  String get walletCancelBooking => 'Отменить бронь';

  @override
  String get walletCancelTitle => 'Отменить эту бронь?';

  @override
  String walletCancelRefund(String amount) {
    return 'Авиакомпания возвращает $amount.';
  }

  @override
  String get walletCancelNoRefund => 'По этому тарифу возврата нет.';

  @override
  String get walletCancelRefundUnknown =>
      'Авиакомпания не сообщила сумму возврата.';

  @override
  String get walletCancelToPayment =>
      'Деньги вернутся тем же способом, каким оплачена бронь.';

  @override
  String get walletCancelToVoucher =>
      'Возврат придёт ваучером авиакомпании, а не деньгами.';

  @override
  String get walletCancelCredits =>
      'Авиакомпания также даёт кредит на будущий перелёт.';

  @override
  String walletCancelUntil(String time) {
    return 'Эти условия действуют до $time.';
  }

  @override
  String get walletCancelTest =>
      'Тестовая бронь: никто не платил, деньги не двигаются.';

  @override
  String get walletCancelKeep => 'Оставить бронь';

  @override
  String get walletCancelled => 'Бронь отменена.';

  @override
  String walletCancelledNote(String amount) {
    return 'Отменено в авиакомпании. Возврат: $amount';
  }

  @override
  String get walletStatusCancelled => 'Отменено';

  @override
  String walletCancelledBanner(String date) {
    return 'Отменено в авиакомпании $date.';
  }

  @override
  String get walletCancelNotYours =>
      'Эта бронь сделана на другом телефоне. Отмените её в авиакомпании по номеру брони.';

  @override
  String get walletCancelRefused =>
      'Авиакомпания не может отменить её здесь. Обратитесь в авиакомпанию с номером брони.';

  @override
  String get walletCancelExpired =>
      'Срок этих условий истёк. Запросите актуальные условия снова.';

  @override
  String get walletCancelOffline =>
      'Авиакомпания не отвечает. Ничего не отменено; попробуйте ещё раз.';

  @override
  String get walletCancelUnconfirmed =>
      'Ответ потерялся по дороге. Проверьте почту, прежде чем пробовать снова: бронь может быть уже отменена.';

  @override
  String get walletCancelLimit =>
      'С этого телефона сегодня было слишком много запросов. Попробуйте завтра.';

  @override
  String get walletCancelOff =>
      'Отмена в TravelBuddy сейчас недоступна. Обратитесь в авиакомпанию с номером брони.';

  @override
  String get checkInTitle => 'Отметка';

  @override
  String get checkInSubtitle =>
      'Если вы не отметитесь вовремя, доверенный человек получит письмо';

  @override
  String get checkInIntro =>
      'Идёте куда-то одни? Укажите время. Если вскоре после него вы не отметитесь, ваш контакт получит одно письмо с вашим планом и, если хотите, местом, где вы были. Письмо отправляет сервер TravelBuddy, поэтому это работает, даже если телефон выключен или потерян.';

  @override
  String get checkInOff =>
      'Оповещения об отметке пока не включены. Когда их включат, здесь можно будет их настроить.';

  @override
  String get checkInWho => 'Кого оповестить';

  @override
  String get checkInYourName => 'Ваше имя, как вас знает этот человек';

  @override
  String get checkInContactName => 'Имя контакта';

  @override
  String get checkInContactEmail => 'E-mail контакта';

  @override
  String get checkInNameInvalid => 'Только буквы.';

  @override
  String get checkInEmailInvalid => 'Введите адрес e-mail.';

  @override
  String get checkInAsk => 'Попросить подтвердить';

  @override
  String checkInAsked(String contact) {
    return 'Ссылка отправлена. Контакт: $contact. Можно начать, когда в письме нажмут «Подтвердить».';
  }

  @override
  String get checkInRecheck => 'Проверить снова';

  @override
  String checkInConfirmed(String contact) {
    return '$contact подтверждает адрес.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact отказывается от писем TravelBuddy. Выберите другого человека.';
  }

  @override
  String get checkInWhen => 'Когда вы отметитесь?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours ч';
  }

  @override
  String get checkInPickTime => 'Выбрать время';

  @override
  String checkInDueText(String time) {
    return 'Отметиться до $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Выберите время от 5 минут до 24 часов от текущего.';

  @override
  String get checkInGrace => 'Письмо отправить через';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'Если через $minutes мин после этого времени вы не отметитесь, $contact получит одно письмо.';
  }

  @override
  String get checkInPlan => 'Ваш план (необязательно)';

  @override
  String get checkInPlanHint => 'Куда вы идёте и как вернётесь';

  @override
  String get checkInShare => 'Добавить, где я';

  @override
  String get checkInShareText =>
      'Отправляется, только если вы не отметитесь: последнее известное место, его время и точность.';

  @override
  String get checkInStart => 'Начать отметку';

  @override
  String get checkInChannels => 'Как оповестить';

  @override
  String checkInChannelEmail(String contact) {
    return 'Письмо (получатель: $contact)';
  }

  @override
  String get checkInChannelEmailAny => 'Письмо';

  @override
  String get checkInChannelSms => 'SMS';

  @override
  String get checkInChannelApp =>
      'Уведомление в приложении TravelBuddy контакта';

  @override
  String get checkInReady => 'Готово';

  @override
  String get checkInNotAvailable => 'Пока недоступно';

  @override
  String checkInSentAt(String time) {
    return 'Отправлено в $time';
  }

  @override
  String get checkInNotSent => 'Не удалось отправить';

  @override
  String get checkInBy => 'Отметиться до';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'Осталось $hours ч $minutes мин';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'Осталось $minutes мин';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Если вы не отметитесь, $contact получит письмо в $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'Время отметки прошло. Отметьтесь сейчас, иначе $contact получит письмо в $time.';
  }

  @override
  String get checkInSafe => 'Всё в порядке: завершить';

  @override
  String get checkInExtend => 'Ещё 30 минут';

  @override
  String get checkInEnded => 'Отметка завершена. Ничего не отправлено.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Отметка завершена. Сообщите, что вы в безопасности (контакт: $contact).';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'Вы пропустили отметку. $contact получил(а) письмо в $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'Вы пропустили отметку, но письмо не удалось отправить (контакт: $contact). Если нужна помощь, звоните по местному номеру экстренных служб.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'Последняя связь сервера с этим телефоном: $time.';
  }

  @override
  String get checkInReminders => 'Телефон напомнит вам до времени отметки.';

  @override
  String get checkInRemindersOff =>
      'Уведомления выключены, поэтому телефон не напомнит. Следите за временем.';

  @override
  String get checkInNoLocation =>
      'Не удалось определить ваше место, поэтому оно не добавлено.';

  @override
  String get checkInReminderTitle => 'Пора отметиться';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Отметьтесь до $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Откройте TravelBuddy и нажмите «Всё в порядке», иначе $contact получит письмо в $time.';
  }

  @override
  String get checkInChannelName => 'Напоминания об отметке';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact пока не подтверждает адрес. Попросите открыть письмо и нажать «Подтвердить».';
  }

  @override
  String get checkInTroubleGone =>
      'На сервере больше нет этой отметки. Она завершена.';

  @override
  String get checkInTroubleLimit =>
      'Этот телефон исчерпал лимит на сегодня. Попробуйте завтра.';

  @override
  String get checkInTroubleOffline =>
      'Нет связи. Ничего не изменилось: попробуйте, когда будете в сети.';

  @override
  String get checkInTroubleBusy =>
      'Сервер занят. Ничего не изменилось: попробуйте чуть позже.';

  @override
  String get checkInTroubleRejected => 'Не получилось. Ничего не изменилось.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Сначала отметка будет завершена: $contact не получит письмо.';
  }

  @override
  String get privacyCheckIn =>
      'Отметка: пока она идёт, ваше имя, имя и e-mail контакта, ваш план и, если хотите, ваше место передаются на сервер TravelBuddy. Если вы не отметитесь, контакт получит их в одном письме. Сервер удаляет отметку, когда она завершается (пропущенную — через сутки), и забывает адрес контакта через год без использования или сразу, если контакт отказывается от писем.';

  @override
  String get convContinueTitle => 'Продолжить с того же места';

  @override
  String convContinueLast(String said) {
    return 'Последние слова: «$said»';
  }

  @override
  String get convContinue => 'Продолжить разговор';

  @override
  String get convStartNew => 'Начать новый разговор';

  @override
  String get convContinueNote =>
      'Разговор можно продолжить в течение 2 часов после его окончания. Продолжение считается одним из сегодняшних разговоров.';

  @override
  String get convNotContinued =>
      'Не удалось продолжить прежний разговор. Начните новый.';

  @override
  String get stepperLess => 'убрать одного';

  @override
  String get stepperMore => 'добавить одного';

  @override
  String get tripShareRow => 'Поделиться с попутчиками';

  @override
  String get tripShareRowNote =>
      'Они увидят поездку на своих телефонах и тоже смогут её менять';

  @override
  String tripSharedWith(String names) {
    return 'Общая с: $names';
  }

  @override
  String get tripJoin => 'Присоединиться к общей поездке';

  @override
  String get groupTitle => 'Поделиться поездкой';

  @override
  String get groupIntro =>
      'Приглашённые увидят эту поездку на своих телефонах и тоже смогут её менять. Изменения доходят до всех, когда их телефоны в сети.';

  @override
  String get groupWhatShared => 'Что видят другие';

  @override
  String get groupShared =>
      'Название, место и даты поездки, её план и бюджет, имена путешественников и общие расходы.';

  @override
  String get groupNotShared =>
      'Никогда не передаются: ваш кошелёк, лекарства, карточки детей, отметки о возвращении и разговоры с Линой.';

  @override
  String get groupKeptBefore =>
      'Общая копия хранится на сервере TravelBuddy до 30 дней после окончания поездки (год — для поездки без дат) или пока все не перестанут делиться.';

  @override
  String groupKept(String date) {
    return 'Общая копия будет удалена с сервера TravelBuddy $date или сразу, как только все перестанут делиться.';
  }

  @override
  String get groupYourName => 'Ваше имя, как его увидят другие';

  @override
  String get groupNameInvalid =>
      'Используйте от 1 до 40 букв, цифр, пробелов, точек или дефисов.';

  @override
  String get groupShareButton => 'Поделиться поездкой';

  @override
  String get groupInvite => 'Приглашение';

  @override
  String groupInviteNote(String date) {
    return 'Отправляйте его только тем, кого приглашаете: любой, у кого оно есть, может присоединиться до $date.';
  }

  @override
  String get groupInviteSend => 'Отправить приглашение';

  @override
  String get groupInviteCopy => 'Копировать';

  @override
  String get groupInviteCopied => 'Приглашение скопировано';

  @override
  String get groupInviteNew => 'Создать новое приглашение';

  @override
  String get groupInviteNewNote => 'Прежнее приглашение перестанет работать.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Присоединяйся к моей поездке «$trip» в TravelBuddy: на вкладке «Поездка» выбери «Присоединиться к общей поездке» и вставь это приглашение: $code';
  }

  @override
  String get groupMembers => 'Участники поездки';

  @override
  String groupMe(String name) {
    return '$name (вы)';
  }

  @override
  String groupLeft(String names) {
    return 'Больше не участвуют: $names';
  }

  @override
  String get groupSyncNow => 'Синхронизировать';

  @override
  String groupUpToDate(String time) {
    return 'Всё отправлено · синхронизация в $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изменения ждут отправки',
      many: '$count изменений ждут отправки',
      few: '$count изменения ждут отправки',
      one: '$count изменение ждёт отправки',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Нет связи. Ваши изменения сохранены на этом телефоне и будут отправлены, когда связь появится.';

  @override
  String groupLastChange(String who, String time) {
    return 'Последнее изменение: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Изменено на двух телефонах';

  @override
  String groupConflictBody(String who) {
    return 'Также изменил(а): $who. Выберите, какой вариант останется у всех.';
  }

  @override
  String get groupPartTrip => 'Название, место и даты';

  @override
  String get groupPartPlan => 'План';

  @override
  String get groupPartBudget => 'Бюджет';

  @override
  String get groupPartCosts => 'Валюта расходов';

  @override
  String get groupPartTraveler => 'Путешественник';

  @override
  String get groupPartExpense => 'Расход';

  @override
  String groupMine(String value) {
    return 'Мой вариант: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'Другой вариант: $value';
  }

  @override
  String get groupDeleted => 'удалено';

  @override
  String get groupKeepMine => 'Оставить мой';

  @override
  String get groupUseTheirs => 'Взять другой';

  @override
  String get groupLeave => 'Перестать делиться на этом телефоне';

  @override
  String get groupLeaveTitle => 'Перестать делиться поездкой?';

  @override
  String get groupLeaveBody =>
      'Вы больше не будете получать изменения других, а они — ваши. Поездка останется на этом телефоне в нынешнем виде.';

  @override
  String get groupLeaveYes => 'Перестать делиться';

  @override
  String get groupGone =>
      'Эта поездка больше не общая: все остальные перестали делиться или общая копия была удалена после поездки. Ваша копия остаётся на этом телефоне.';

  @override
  String get groupOff =>
      'Делиться поездками сейчас нельзя. Уже общие поездки продолжают синхронизироваться.';

  @override
  String get groupBusy =>
      'Сервер TravelBuddy занят. Попробуйте ещё раз через минуту.';

  @override
  String get groupLimit =>
      'С этого телефона сегодня уже поделились или присоединились к максимально возможному числу поездок. Попробуйте завтра.';

  @override
  String get groupInviteInvalid =>
      'Это приглашение не работает. Возможно, оно введено с ошибкой, заменено более новым или ему больше 7 дней. Попросите новое.';

  @override
  String get groupFull =>
      'В этой поездке уже 12 участников — это максимум для общей поездки.';

  @override
  String get groupTooLarge =>
      'Поездка слишком большая, чтобы ею поделиться: её план или список расходов очень длинный.';

  @override
  String get groupFailed => 'Не получилось. Попробуйте ещё раз.';

  @override
  String get groupJoinIntro =>
      'Вставьте приглашение, которое прислал попутчик. Поездка появится на вашем телефоне, и изменения будут доходить до всех.';

  @override
  String get groupJoinCode => 'Приглашение';

  @override
  String get groupJoinButton => 'Присоединиться';

  @override
  String get groupJoinBadCode =>
      'Это не приглашение TravelBuddy. Оно начинается с TB1-.';

  @override
  String groupJoined(String trip) {
    return 'Вы присоединились к поездке «$trip».';
  }

  @override
  String get privacySharedTrips =>
      'Общие поездки: название, место, даты, план, бюджет, имена путешественников и расходы общей поездки, а также имена её участников хранятся на сервере TravelBuddy до 30 дней после окончания поездки (год — для поездки без дат) или пока все не перестанут делиться.';

  @override
  String get groupWhereTitle => 'Где все';

  @override
  String get groupWhereRowNote =>
      'Показывайте друг другу, где вы, и договоритесь о месте встречи';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека показывают, где они',
      many: '$count человек показывают, где они',
      few: '$count человека показывают, где они',
      one: '$count человек показывает, где он',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Место встречи';

  @override
  String get groupPointNone =>
      'Места встречи пока нет. Назначьте его там, где вы стоите, чтобы все его нашли.';

  @override
  String get groupPointSetHere => 'Назначить место встречи здесь';

  @override
  String get groupPointMoveHere => 'Перенести сюда';

  @override
  String get groupPointClear => 'Убрать место встречи';

  @override
  String groupPointAt(String time) {
    return 'Встреча в $time';
  }

  @override
  String get groupPointNoTime => 'Время не назначено';

  @override
  String groupPointBy(String name, String time) {
    return 'Назначено: $name, $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Назначено вами, $time';
  }

  @override
  String get groupPointWalk => 'Пешком туда';

  @override
  String get groupPointDialogTitle => 'Место встречи там, где вы';

  @override
  String get groupPointHereNote =>
      'Место встречи — там, где вы стоите сейчас. Его увидят все, с кем вы делите эту поездку.';

  @override
  String get groupPointLabel => 'Как его назвать';

  @override
  String get groupPointLabelHint => 'Например: восточные ворота рынка';

  @override
  String get groupPointLabelInvalid =>
      'Дайте ему название длиной до 80 символов.';

  @override
  String get groupPointTime => 'Время встречи (необязательно)';

  @override
  String get groupPointPickTime => 'Выбрать время';

  @override
  String get groupPointRemoveTime => 'Убрать время';

  @override
  String get groupPointSave => 'Назначить место встречи';

  @override
  String get groupEveryone => 'Все';

  @override
  String groupWalkToPoint(int minutes) {
    return 'Около $minutes мин пешком до места встречи';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return 'Около $minutes мин пешком от вас';
  }

  @override
  String groupAway(String distance) {
    return 'Расстояние: $distance';
  }

  @override
  String get groupUpdatedNow => 'Обновлено только что';

  @override
  String groupUpdatedAgo(int minutes) {
    return 'Обновлено $minutes мин назад';
  }

  @override
  String groupLastSeen(String time) {
    return 'Последний раз в $time';
  }

  @override
  String get groupNotShowing => 'Не показывает, где находится';

  @override
  String get groupYouNotShowing => 'Вы не показываете, где находитесь';

  @override
  String groupOnMap(String name) {
    return 'На карте: $name';
  }

  @override
  String get groupWalkNote =>
      'Время пешком — оценка по прямой. Настоящий маршрут покажет приложение карт.';

  @override
  String get groupYourLocation => 'Ваше местоположение';

  @override
  String get groupShowIntro =>
      'Покажите остальным, где вы, на выбранное время. Местоположение отправляется, только пока TravelBuddy открыт на вашем телефоне, и перестаёт само.';

  @override
  String groupShowHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0';
  }

  @override
  String get groupShowButton => 'Показать, где я';

  @override
  String groupShowingUntil(String time) {
    return 'Остальные видят, где вы, до $time.';
  }

  @override
  String get groupShowingNote =>
      'Отправляется, пока TravelBuddy открыт. Когда он закрыт, остальные видят, когда вас видели последний раз.';

  @override
  String get groupStopShowing => 'Больше не показывать, где я';

  @override
  String distMeters(String n) {
    return '$n м';
  }

  @override
  String distKm(String n) {
    return '$n км';
  }

  @override
  String distMiles(String n) {
    return '$n ми';
  }

  @override
  String get privacyGroupLocation =>
      'Где вы находитесь — только пока вы показываете это участникам общей поездки: ваше местоположение идёт на сервер TravelBuddy для людей, с которыми вы делите поездку, и удаляется, когда выбранное время заканчивается, когда вы перестаёте показывать его или выходите из поездки. Место встречи удаляется через 3 часа после назначенного времени (через сутки, если времени нет).';

  @override
  String get voteTitle => 'Решения группы';

  @override
  String get voteRowNote =>
      'Спросите группу — каждый голосует со своего телефона';

  @override
  String get voteNone =>
      'Вопросов для группы пока нет. Задайте вопрос — каждый проголосует со своего телефона.';

  @override
  String get voteAsk => 'Спросить группу';

  @override
  String get voteAskNew => 'Спросить о другом';

  @override
  String voteAskedBy(String name) {
    return 'Спрашивает: $name';
  }

  @override
  String get voteAskedByYou => 'Спрашиваете вы';

  @override
  String voteClosesAt(String time) {
    return 'Голосование до $time';
  }

  @override
  String get voteOpenUntilCounted =>
      'Открыто, пока кто-нибудь не подсчитает голоса';

  @override
  String voteCountedBy(String name, String time) {
    return 'Подсчитано: $name, $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Закрыто в $time';
  }

  @override
  String voteDecided(String option) {
    return 'Решено: $option';
  }

  @override
  String voteTie(String options) {
    return 'Ничья: $options';
  }

  @override
  String get voteNoVotes => 'Никто не проголосовал';

  @override
  String voteProgress(int voted, int total) {
    return 'Проголосовали: $voted из $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Ещё не проголосовали: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count голоса',
      many: '$count голосов',
      few: '$count голоса',
      one: '$count голос',
      zero: 'Нет голосов',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Не учитывается · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Ваш голос';

  @override
  String get voteWithdraw => 'Отозвать мой голос';

  @override
  String get voteCount => 'Подсчитать голоса сейчас';

  @override
  String get voteNeedsTitle => 'Потребности при выборе группы';

  @override
  String get voteNeedsNote =>
      'Их видят те, с кем вы делите эту поездку. Вариант, отмеченный как неподходящий для них, не учитывается.';

  @override
  String get needStepFree => 'Без ступенек';

  @override
  String get needVegetarian => 'Вегетарианское';

  @override
  String get needVegan => 'Веганское';

  @override
  String get needHalal => 'Халяль';

  @override
  String get needGlutenFree => 'Без глютена';

  @override
  String get voteChanged =>
      'Голосование изменилось, пока вы его смотрели. Вот последняя версия.';

  @override
  String get voteStillOpen =>
      'Вопрос другого участника ещё открыт. Сначала подсчитайте голоса или дождитесь закрытия.';

  @override
  String get voteNewTitle => 'Спросить группу';

  @override
  String get voteNewQuestion => 'Вопрос';

  @override
  String get voteNewQuestionHint => 'Например: где поужинаем сегодня?';

  @override
  String get voteNewOptions => 'Варианты';

  @override
  String voteNewOption(int n) {
    return 'Вариант $n';
  }

  @override
  String get voteNewRemove => 'Убрать этот вариант';

  @override
  String get voteNewDoesNotSuit => 'Не подходит:';

  @override
  String get voteNewNeedQuestion => 'Напишите вопрос, не больше 120 символов.';

  @override
  String get voteNewNeedOptions =>
      'Напишите хотя бы два разных варианта, каждый не больше 80 символов.';

  @override
  String get voteNewAdd => 'Добавить вариант';

  @override
  String get voteNewOpenFor => 'Голосование закроется';

  @override
  String get voteForCounted => 'При подсчёте';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Через $minutes минуты',
      many: 'Через $minutes минут',
      few: 'Через $minutes минуты',
      one: 'Через $minutes минуту',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Через $hours часа',
      many: 'Через $hours часов',
      few: 'Через $hours часа',
      one: 'Через $hours час',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'Отправить группе';

  @override
  String get privacyGroupVote =>
      'Ваши голоса и потребности при выборе группы, только в общей поездке: они попадают на сервер TravelBuddy для тех, кто делит эту поездку. Голосование удаляется через день после подсчёта; ваши потребности — когда вы их меняете, выходите из поездки или вместе с поездкой.';

  @override
  String get tapAskGroup => 'Предложить группе проголосовать';

  @override
  String get arrivalTitle => 'Прибытие';

  @override
  String get arrivalRowNote =>
      'Первая ночь, экстренные номера, деньги. Работает без сети.';

  @override
  String arrivalIn(String country) {
    return 'Прибытие: $country';
  }

  @override
  String get arrivalSaved =>
      'Всё здесь сохранено на телефоне и работает без подключения.';

  @override
  String get arrivalStayTitle => 'Первая ночь';

  @override
  String get arrivalStayNone =>
      'В Кошельке пока нет брони на первую ночь. Добавьте её до вылета, и после посадки она будет здесь.';

  @override
  String get arrivalStayAdd => 'Добавить бронь в Кошелёк';

  @override
  String get arrivalDirections => 'Маршрут в приложении карт';

  @override
  String arrivalFaresNone(String country) {
    return 'Обычные цены на такси и общественный транспорт ещё не проверены, поэтому не показаны. Страна: $country.';
  }

  @override
  String get arrivalEmergencyTitle => 'Экстренные номера';

  @override
  String get arrivalMoneyTitle => 'Деньги и телефон';

  @override
  String get arrivalCurrency => 'Местная валюта';

  @override
  String get arrivalCallingCode => 'Телефонный код страны';

  @override
  String arrivalFacts(String date) {
    return 'Валюта и код страны из открытых источников, данные на $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Где взять наличные и SIM или eSIM, ещё не проверено. Страна: $country.';
  }

  @override
  String get arrivalScamsTitle => 'Мошенничество и обычаи';

  @override
  String arrivalScamsNone(String country) {
    return 'Частые виды мошенничества и местные обычаи ещё не проверены, поэтому ничего не показано, чтобы не гадать. Страна: $country.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy пока не знает страну этой поездки, поэтому сводки нет.';

  @override
  String get sosTitle => 'Быстрая помощь';

  @override
  String get sosSetupTitle => 'Скрытый SOS';

  @override
  String get sosHelpNote =>
      'Скрытый способ поделиться местоположением, ложный звонок, экстренные номера';

  @override
  String get sosIntro =>
      'Для случаев, когда нельзя позвонить открыто. Быстрая помощь на ограниченное время делится вашим местоположением с контактом для безопасности, может показать ложный входящий звонок, чтобы вы могли уйти, и держит экстренные номера в одном касании. Она не издаёт звуков и никогда никому не звонит сама.';

  @override
  String get sosHowTitle => 'Как открыть быструю помощь';

  @override
  String get sosHowIcon =>
      'Нажмите и удерживайте значок TravelBuddy на главном экране, затем выберите «Быстрая помощь»';

  @override
  String get sosHowHelp =>
      'Или нажмите и удерживайте «Помощь» внизу приложения';

  @override
  String get sosWhoTitle => 'Кому сообщается';

  @override
  String get sosNoContactSetup =>
      'Контакта для безопасности пока нет. Добавьте его: он один раз подтвердит адрес e-mail и получит ссылку на ваше местоположение, если вы воспользуетесь быстрой помощью.';

  @override
  String get sosSetUp => 'Добавить контакт для безопасности';

  @override
  String get sosShareOffSetup =>
      'Отправка по e-mail пока не включена. До тех пор быстрая помощь предложит отправить местоположение сообщением.';

  @override
  String get sosShareFor => 'Делиться местоположением';

  @override
  String sosMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get sosCallerTitle => 'Ложный звонок от';

  @override
  String get sosCallerDefault => 'Дом';

  @override
  String get sosCallerHint => 'Имя, которое покажет ложный звонок';

  @override
  String get sosTryCall => 'Попробовать ложный звонок';

  @override
  String get sosTry => 'Попробовать быструю помощь (ничего не отправляется)';

  @override
  String get sosFakeCall => 'Ложный входящий звонок';

  @override
  String get sosNeverDials =>
      'Здесь ничто не звонит само, а страница не издаёт звуков.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Отправка местоположения через $seconds с. Кому: $name';
  }

  @override
  String get sosCancel => 'Отмена';

  @override
  String get sosCancelled => 'Отменено. Ничего не отправлено.';

  @override
  String get sosStarting => 'Отправка местоположения…';

  @override
  String sosSharing(String name, String time) {
    return 'Местоположение видно до $time. Кому: $name';
  }

  @override
  String sosSent(String name, String time) {
    return 'Ссылка отправлена по e-mail в $time. Кому: $name.';
  }

  @override
  String sosNotSent(String name) {
    return 'Не удалось отправить e-mail. Кому: $name. Отправьте местоположение и сообщением.';
  }

  @override
  String get sosStop => 'Прекратить';

  @override
  String get sosEnded => 'Отправка прекращена. Больше ничего не отправляется.';

  @override
  String get sosQueued =>
      'Нет связи. Местоположение отправится, как только появится связь, пока TravelBuddy открыт.';

  @override
  String get sosNoContact =>
      'Контакт для безопасности не задан, поэтому местоположение нельзя отправить по e-mail.';

  @override
  String sosNotConfirmed(String name) {
    return 'Адрес e-mail ещё не подтверждён, поэтому отправить ничего нельзя. Контакт: $name.';
  }

  @override
  String get sosShareOff => 'Отправка по e-mail пока не включена.';

  @override
  String get sosShareFailed => 'В этот раз отправить не удалось.';

  @override
  String get sosMessageNote =>
      'Вы можете сами отправить местоположение через мессенджер.';

  @override
  String get sosSendMessage => 'Отправить местоположение сообщением';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'Мне нужна помощь. Я здесь: $link (в $time, точность около $meters м).';
  }

  @override
  String get sosMessageNoPlace =>
      'Мне нужна помощь. Телефон не смог определить, где я.';

  @override
  String get sosTrialNote =>
      'Репетиция: никому ничего не отправляется. Так выглядит быстрая помощь.';

  @override
  String get fakeIncoming => 'Входящий звонок';

  @override
  String get fakeAccept => 'Ответить';

  @override
  String get fakeDecline => 'Отклонить';

  @override
  String get fakeEnd => 'Завершить';

  @override
  String get privacySos =>
      'Быстрая помощь, только когда вы ею пользуетесь: ваше местоположение уходит на сервер TravelBuddy, а контакт для безопасности получает одно письмо со ссылкой на него; оно обновляется, пока приложение открыто, до выбранного времени. Затем оно удаляется.';
}
