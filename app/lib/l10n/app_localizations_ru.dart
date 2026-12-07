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
}
