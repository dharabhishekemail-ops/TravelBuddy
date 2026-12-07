// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure =>
      'Votre guide est un compagnon IA, pas une personne.';

  @override
  String get translationNotice =>
      'Cette langue a été traduite par une IA et n’a pas encore été relue par un locuteur natif.';

  @override
  String get navCompanion => 'Guide';

  @override
  String get navTrip => 'Voyage';

  @override
  String get navWallet => 'Portefeuille';

  @override
  String get navHelp => 'Aide';

  @override
  String get navMore => 'Plus';

  @override
  String get screenWelcome => 'Bienvenue';

  @override
  String get screenCompanion => 'Guide';

  @override
  String get screenTripAndMap => 'Voyage et carte';

  @override
  String get screenInterpreter => 'Interprète';

  @override
  String get screenWalletAndScan => 'Portefeuille et scan';

  @override
  String get screenHelpAndReminders => 'Aide et rappels';

  @override
  String get screenPassAndOffers => 'Pass et offres';

  @override
  String get screenSettings => 'Réglages';

  @override
  String get purposeCompanion =>
      'Parlez, faites interpréter, scannez ou demandez de l’aide. Votre voyage en cours reste visible.';

  @override
  String get purposeTrip =>
      'Votre itinéraire, vos trajets et la prochaine étape.';

  @override
  String get purposeInterpreter =>
      'Parlez avec quelqu’un dans sa langue, les deux côtés affichés à l’écran.';

  @override
  String get purposeWallet =>
      'Billets et pass conservés dans leur forme d’origine, disponibles hors ligne.';

  @override
  String get purposeHelp =>
      'Numéros d’urgence et aide disponibles sans connexion et sans pass.';

  @override
  String get purposePass =>
      'Votre pass voyage, ce que vous avez utilisé, et des offres si vous le souhaitez.';

  @override
  String get comingLater =>
      'Cette partie arrive dans une prochaine version de test.';

  @override
  String get helpFindNumbers => 'Numéros d’urgence de tous les pays';

  @override
  String get coverageTitle => 'Où TravelBuddy peut vous aider';

  @override
  String get coverageSubtitle =>
      'Chaque pays et territoire, avec son état de couverture';

  @override
  String get coverageSearchHint => 'Rechercher un pays ou un territoire';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString pays et territoires, $languagesString langues. Données du $date.';
  }

  @override
  String get coverageLoadError =>
      'Impossible de lire les données de couverture.';

  @override
  String get layerAvailable => 'Disponible, pas encore vérifié';

  @override
  String get layerReviewed => 'Vérifié par un locuteur local';

  @override
  String get layerVerified => 'Validé lors d’un vrai voyage';

  @override
  String get chipAvailable => 'Disponible';

  @override
  String get chipReviewed => 'Vérifié';

  @override
  String get chipVerified => 'Validé';

  @override
  String get layerAvailableExplain =>
      'Ici, l’app fonctionne avec des données publiques et l’IA. Personne ne l’a encore vérifiée pour ce lieu.';

  @override
  String get layerReviewedExplain =>
      'Un locuteur de la langue locale a vérifié les informations d’urgence, d’achat et de sécurité.';

  @override
  String get layerVerifiedExplain =>
      'Un vrai voyageur a utilisé TravelBuddy ici et le parcours principal a fonctionné.';

  @override
  String get fieldRegion => 'Région';

  @override
  String get fieldCapital => 'Capitale';

  @override
  String get fieldCallingCode => 'Indicatif téléphonique';

  @override
  String get fieldCurrency => 'Monnaie';

  @override
  String get fieldLanguages => 'Langues officielles';

  @override
  String get fieldTimeZones => 'Fuseaux horaires';

  @override
  String get emergencyTitle => 'Numéros d’urgence';

  @override
  String get emergencyAllServices => 'Tous les services';

  @override
  String get emergencyPolice => 'Police';

  @override
  String get emergencyAmbulance => 'Ambulance';

  @override
  String get emergencyFire => 'Pompiers';

  @override
  String get emergencyNotes => 'Remarques';

  @override
  String get emergencyUnknown =>
      'Inconnu pour ce territoire. Renseignez-vous sur place ou auprès de l’opérateur avant d’en avoir besoin.';

  @override
  String get emergencyReviewed => 'Vérifié auprès de la source officielle.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Issu d’une source publique le $date ; pas encore vérifié par un locuteur local.';
  }

  @override
  String emergencyCall(String number) {
    return 'Appeler le $number';
  }

  @override
  String get availabilityTitle => 'Disponibilité';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Itinéraires en transports en commun';

  @override
  String get valueUnknown => 'inconnu';

  @override
  String get valueYes => 'oui';

  @override
  String get valueNo => 'non';

  @override
  String get valueNone => 'aucun';

  @override
  String get valuePartial => 'partiel';

  @override
  String get valueLimited => 'limité';

  @override
  String get settingsLanguage => 'Langue de l’app';

  @override
  String get settingsLanguageSystem => 'Comme le téléphone';

  @override
  String get settingsTheme => 'Apparence';

  @override
  String get themeSystem => 'Comme le téléphone';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get settingsTextSize => 'Taille du texte';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Réduire les animations';

  @override
  String get settingsReduceMotionHint =>
      'Moins d’animations. Le visage du guide reste immobile.';

  @override
  String get settingsAbout => 'À propos et sources des données';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutData =>
      'Données des pays adaptées de mledoze/countries (Open Database License). Numéros d’urgence adaptés de Wikipedia (CC BY-SA 4.0). Fuseaux horaires issus de l’IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Licences open source';
}
