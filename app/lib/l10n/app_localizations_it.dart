// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'La tua guida è un compagno IA, non una persona.';

  @override
  String get translationNotice =>
      'Questa lingua è stata tradotta da un’IA e non è ancora stata revisionata da un madrelingua.';

  @override
  String get navCompanion => 'Guida';

  @override
  String get navTrip => 'Viaggio';

  @override
  String get navWallet => 'Portafoglio';

  @override
  String get navHelp => 'Aiuto';

  @override
  String get navMore => 'Altro';

  @override
  String get screenWelcome => 'Benvenuto';

  @override
  String get screenCompanion => 'Guida';

  @override
  String get screenTripAndMap => 'Viaggio e mappa';

  @override
  String get screenInterpreter => 'Interprete';

  @override
  String get screenWalletAndScan => 'Portafoglio e scansione';

  @override
  String get screenHelpAndReminders => 'Aiuto e promemoria';

  @override
  String get screenPassAndOffers => 'Pass e offerte';

  @override
  String get screenSettings => 'Impostazioni';

  @override
  String get purposeCompanion =>
      'Parla, fai interpretare, scansiona o chiedi aiuto. Il viaggio in corso resta sempre visibile.';

  @override
  String get purposeTrip =>
      'Il tuo itinerario, i percorsi e il prossimo passo.';

  @override
  String get purposeInterpreter =>
      'Parla con qualcuno nella sua lingua, con entrambe le parti sullo schermo.';

  @override
  String get purposeWallet =>
      'Biglietti e pass conservati in originale e disponibili offline.';

  @override
  String get purposeHelp =>
      'Numeri di emergenza e aiuto che funzionano senza connessione e senza pass.';

  @override
  String get purposePass =>
      'Il tuo pass di viaggio, quanto hai usato e le offerte, se vuoi vederle.';

  @override
  String get comingLater =>
      'Questa parte arriverà in una versione di prova successiva.';

  @override
  String get helpFindNumbers => 'Numeri di emergenza di qualsiasi paese';

  @override
  String get coverageTitle => 'Dove TravelBuddy può aiutarti';

  @override
  String get coverageSubtitle =>
      'Ogni paese e territorio, con il suo stato di copertura';

  @override
  String get coverageSearchHint => 'Cerca un paese o territorio';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString paesi e territori, $languagesString lingue. Dati del $date.';
  }

  @override
  String get coverageLoadError => 'Impossibile leggere i dati di copertura.';

  @override
  String get layerAvailable => 'Disponibile, non ancora verificato';

  @override
  String get layerReviewed => 'Revisionato da un parlante locale';

  @override
  String get layerVerified => 'Confermato in un viaggio reale';

  @override
  String get chipAvailable => 'Disponibile';

  @override
  String get chipReviewed => 'Revisionato';

  @override
  String get chipVerified => 'Confermato';

  @override
  String get layerAvailableExplain =>
      'Qui l’app funziona con dati pubblici e IA. Nessuno l’ha ancora verificata per questo luogo.';

  @override
  String get layerReviewedExplain =>
      'Un parlante della lingua locale ha controllato le informazioni su emergenze, acquisti e sicurezza.';

  @override
  String get layerVerifiedExplain =>
      'Un viaggiatore reale ha usato TravelBuddy qui e il percorso principale ha funzionato.';

  @override
  String get fieldRegion => 'Regione';

  @override
  String get fieldCapital => 'Capitale';

  @override
  String get fieldCallingCode => 'Prefisso telefonico';

  @override
  String get fieldCurrency => 'Valuta';

  @override
  String get fieldLanguages => 'Lingue ufficiali';

  @override
  String get fieldTimeZones => 'Fusi orari';

  @override
  String get emergencyTitle => 'Numeri di emergenza';

  @override
  String get emergencyAllServices => 'Tutti i servizi';

  @override
  String get emergencyPolice => 'Polizia';

  @override
  String get emergencyAmbulance => 'Ambulanza';

  @override
  String get emergencyFire => 'Vigili del fuoco';

  @override
  String get emergencyNotes => 'Note';

  @override
  String get emergencyUnknown =>
      'Sconosciuto per questo territorio. Chiedi sul posto o verifica con l’operatore prima di averne bisogno.';

  @override
  String get emergencyReviewed => 'Verificato con la fonte ufficiale.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Preso da una fonte pubblica il $date; non ancora verificato da un parlante locale.';
  }

  @override
  String emergencyCall(String number) {
    return 'Chiama il $number';
  }

  @override
  String get availabilityTitle => 'Disponibilità';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Percorsi con i mezzi pubblici';

  @override
  String get valueUnknown => 'sconosciuto';

  @override
  String get valueYes => 'sì';

  @override
  String get valueNo => 'no';

  @override
  String get valueNone => 'nessuno';

  @override
  String get valuePartial => 'parziale';

  @override
  String get valueLimited => 'limitato';

  @override
  String get settingsLanguage => 'Lingua dell’app';

  @override
  String get settingsLanguageSystem => 'Come il telefono';

  @override
  String get settingsTheme => 'Aspetto';

  @override
  String get themeSystem => 'Come il telefono';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get settingsTextSize => 'Dimensione del testo';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Riduci movimento';

  @override
  String get settingsReduceMotionHint =>
      'Meno animazioni. Il volto della guida resta fermo.';

  @override
  String get settingsAbout => 'Informazioni e fonti dei dati';

  @override
  String aboutVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get aboutData =>
      'Dati sui paesi adattati da mledoze/countries (Open Database License). Numeri di emergenza adattati da Wikipedia (CC BY-SA 4.0). Fusi orari dall’IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Licenze open source';
}
