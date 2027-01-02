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

  @override
  String get welcomeHeadline => 'Votre ami local, où que vous voyagiez';

  @override
  String get welcomeStart => 'Commencer un voyage';

  @override
  String get welcomeLater => 'D’abord jeter un œil';

  @override
  String get tripEmptyTitle => 'Aucun voyage pour l’instant';

  @override
  String get tripEmptyBody =>
      'Dites à TravelBuddy où vous allez. Il n’a pas besoin de votre position.';

  @override
  String get tripNew => 'Nouveau voyage';

  @override
  String get tripEdit => 'Modifier le voyage';

  @override
  String get tripDestination => 'Destination';

  @override
  String get tripDestinationPick => 'Choisir un pays ou un territoire';

  @override
  String get tripPlace => 'Premier lieu où vous serez';

  @override
  String get tripPlaceHint =>
      'Une ville, un quartier ou une adresse, par exemple Asakusa';

  @override
  String get tripDates => 'Dates du voyage';

  @override
  String get tripDatesNotSet => 'Dates non définies';

  @override
  String tripDatesRange(String start, String end) {
    return 'du $start au $end';
  }

  @override
  String get tripChooseDates => 'Choisir les dates';

  @override
  String get tripClearDates => 'Effacer les dates';

  @override
  String get tripTravelers => 'Qui voyage';

  @override
  String get tripReplyLanguage => 'Le guide vous parle en';

  @override
  String get tripLocalLanguage => 'Interpréter avec les gens sur place en';

  @override
  String get languageSameAsApp => 'Comme l’app';

  @override
  String get tripSave => 'Enregistrer le voyage';

  @override
  String get tripDelete => 'Supprimer le voyage';

  @override
  String tripDeleteConfirm(String title) {
    return 'Supprimer $title ? Les voyageurs restent enregistrés.';
  }

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get tripActive => 'Voyage en cours';

  @override
  String get tripMakeActive => 'En faire le voyage en cours';

  @override
  String get tripOtherTrips => 'Autres voyages';

  @override
  String get tripNeedsDestination => 'Choisissez d’abord une destination.';

  @override
  String tripOverlapWarning(String title) {
    return 'Ces dates chevauchent $title. Vérifiez que vous avez ouvert le bon voyage.';
  }

  @override
  String get tripDataRecovered =>
      'Certains voyages enregistrés n\'ont pas pu être lus et ont été mis de côté sur ce téléphone. Vérifiez vos voyages et ajoutez ceux qui manquent.';

  @override
  String get travelerAdd => 'Ajouter un voyageur';

  @override
  String get travelerName => 'Nom';

  @override
  String get travelerLabel => 'Libellé (facultatif)';

  @override
  String get travelerLabelHint => 'Par exemple Maman, ou un nom de famille';

  @override
  String travelerDuplicate(String name) {
    return 'Une personne nommée $name est déjà enregistrée. Ajoutez un libellé pour que ses billets ne soient jamais confondus.';
  }

  @override
  String get travelerStepFree => 'A besoin d’itinéraires sans marches';

  @override
  String get travelerYou => 'Vous';

  @override
  String companionActiveTrip(String title) {
    return 'Voyage en cours : $title';
  }

  @override
  String get companionNoTrip =>
      'Aucun voyage en cours. Choisissez-en ou commencez-en un dans Voyage.';

  @override
  String get factLive => 'En direct';

  @override
  String get factScheduled => 'Prévu';

  @override
  String get factCached => 'Dernière info';

  @override
  String get factEstimated => 'Estimation';

  @override
  String get factUnknown => 'Inconnu';

  @override
  String factCheckedAt(String time) {
    return 'vérifié à $time';
  }

  @override
  String factSource(String name) {
    return 'Source : $name';
  }

  @override
  String get factLiveUnavailable => 'État en direct indisponible';

  @override
  String get medTitle => 'Rappels de médicaments';

  @override
  String get medSubtitle =>
      'Votre propre horaire, rappelé à l’heure, même hors ligne';

  @override
  String get medNotAdvice =>
      'Les rappels suivent l’horaire que vous saisissez. TravelBuddy ne donne aucun conseil médical. Demandez à un médecin ou un pharmacien avant de modifier un horaire.';

  @override
  String get medAdd => 'Ajouter un rappel de médicament';

  @override
  String get medEmpty => 'Aucun rappel de médicament pour l’instant.';

  @override
  String get medLabel => 'Nom du médicament, exactement comme sur la boîte';

  @override
  String get medInstructions => 'Instructions de votre médecin ou pharmacien';

  @override
  String get medInstructionsHint =>
      'Conservées telles que vous les tapez ; l’app ne les modifie jamais';

  @override
  String get medTimes => 'Heures';

  @override
  String get medAddTime => 'Ajouter une heure';

  @override
  String get medZone => 'Fuseau horaire de ces heures';

  @override
  String get medZoneInvalid => 'Choisissez un fuseau horaire dans la liste.';

  @override
  String get medUsePhoneZone => 'Utiliser le fuseau horaire de ce téléphone';

  @override
  String get medNeedTime => 'Ajoutez au moins une heure.';

  @override
  String get medNeedLabel => 'Saisissez le nom du médicament.';

  @override
  String medSimilar(String label) {
    return 'Cela ressemble à $label, déjà enregistré. Vérifiez les deux avant de confirmer.';
  }

  @override
  String get medReplacement => 'Utiliser un autre horaire pendant le voyage';

  @override
  String get medReplacementHint =>
      'Seulement si votre médecin ou pharmacien vous en a donné un pour ce voyage.';

  @override
  String get medReview => 'Vérifier et confirmer';

  @override
  String get medReviewIntro =>
      'Relisez attentivement. Les rappels commencent seulement après votre confirmation.';

  @override
  String get medConfirm => 'Confirmer et activer les rappels';

  @override
  String get medChange => 'Modifier';

  @override
  String get medDraft => 'Non confirmé : aucun rappel';

  @override
  String get medOn => 'Rappels activés';

  @override
  String get medTripScheduleActive => 'Horaire du voyage utilisé';

  @override
  String get medToday => '24 dernières et 24 prochaines heures';

  @override
  String medPreview(String time, String place) {
    return 'Soit $time à $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'Soit $time le lendemain à $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'Soit $time la veille à $place';
  }

  @override
  String get medStatusUpcoming => 'À venir';

  @override
  String get medStatusDue => 'À prendre maintenant';

  @override
  String get medStatusSnoozed => 'Reporté';

  @override
  String get medStatusTaken => 'Pris';

  @override
  String get medStatusDismissed => 'Fermé, non marqué comme pris';

  @override
  String get medStatusMissed =>
      'Manqué. Vérifiez votre plan ou demandez à un professionnel avant de prendre une dose en retard.';

  @override
  String get medTaken => 'Pris';

  @override
  String get medSnooze => 'Reporter de 10 min';

  @override
  String get medDismiss => 'Fermer';

  @override
  String get medShowNames =>
      'Afficher le nom des médicaments dans les notifications';

  @override
  String get medShowNamesHint =>
      'Désactivé, l’écran verrouillé indique seulement que c’est l’heure de votre routine.';

  @override
  String get medClockChange => 'Déplacé par un changement d’heure';

  @override
  String get medDelete => 'Supprimer le rappel';

  @override
  String medDeleteConfirm(String label) {
    return 'Supprimer $label et son historique ?';
  }

  @override
  String get notifGenericTitle => 'Rappel de routine';

  @override
  String get notifGenericBody => 'C’est l’heure de votre routine.';

  @override
  String notifNamedTitle(String label) {
    return 'C’est l’heure de $label';
  }

  @override
  String get medDeliveryOff =>
      'Les notifications de TravelBuddy sont désactivées : les rappels n’apparaissent que dans l’app. Vous pouvez les autoriser dans les réglages du téléphone.';

  @override
  String get medDeliveryLate =>
      'Ce téléphone peut envoyer les rappels avec quelques minutes de retard. Autorisez les alarmes et rappels pour TravelBuddy dans les réglages du téléphone pour des rappels à l’heure.';

  @override
  String get medDeliveryNotAsked =>
      'Les rappels demanderont l’autorisation d’envoyer des notifications quand vous confirmerez un plan.';

  @override
  String get medRecovered =>
      'Certains rappels enregistrés n’ont pas pu être lus et ont été mis de côté sur ce téléphone. Vérifiez votre liste et ajoutez ceux qui manquent.';

  @override
  String get medNextDoses => 'Prochaines prises après confirmation';

  @override
  String medLastTaken(String when) {
    return 'Dernière prise marquée : $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'Vous avez marqué une prise le $when. Vérifiez le plan de votre médecin ou pharmacien avant la première prise de cet horaire.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Les rappels du téléphone sont programmés jusqu’au $date. Ouvrir TravelBuddy avant cette date programme les suivants.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Confirmé : les rappels n’apparaissent que dans l’app';

  @override
  String get setAsideDelete => 'Supprimer la copie mise de côté';

  @override
  String get saveFailed => 'Impossible d\'enregistrer. Veuillez réessayer.';

  @override
  String get childCardLost => 'Je suis perdu. Aidez-moi, s\'il vous plaît.';

  @override
  String childCardName(String name) {
    return 'Je m\'appelle $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Âge : $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Allergies et notes médicales : $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Appelez mes parents, s\'il vous plaît : $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Nous logeons à : $stay';
  }

  @override
  String get childCardsTitle => 'Cartes enfant';

  @override
  String get childCardsSubtitle =>
      'Une carte dans la langue locale pour un enfant perdu. Fonctionne hors ligne.';

  @override
  String get childCardAdd => 'Ajouter un enfant';

  @override
  String get childCardEditTitle => 'Carte enfant';

  @override
  String get childCardFieldName => 'Nom de l\'enfant';

  @override
  String get childCardFieldAge => 'Âge (facultatif)';

  @override
  String get childCardFieldNotes => 'Allergies et notes médicales (facultatif)';

  @override
  String get childCardFieldPhone => 'Numéro de téléphone d\'un parent';

  @override
  String get childCardFieldStay => 'Où vous logez (facultatif)';

  @override
  String get childCardPhotoTake => 'Prendre une photo';

  @override
  String get childCardPhotoChoose => 'Choisir une photo';

  @override
  String get childCardPhotoRemove => 'Retirer la photo';

  @override
  String get childCardShare => 'Partager ou imprimer';

  @override
  String get childCardNoTrip =>
      'Choisissez un voyage actif pour afficher aussi cette carte dans la langue locale.';

  @override
  String childCardNoLocal(String language) {
    return 'La carte n\'est pas encore disponible en $language ; elle s\'affiche donc en anglais.';
  }

  @override
  String get childCardNeedName => 'Saisissez le nom de l\'enfant.';

  @override
  String get childCardNeedPhone =>
      'Saisissez un numéro de téléphone à appeler.';

  @override
  String get childCardAgeInvalid => 'Saisissez un âge de 0 à 17 ans.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'Supprimer la carte de $name ? Sa photo sera aussi supprimée.';
  }

  @override
  String get childCardPrivacy =>
      'Enregistrée sur ce téléphone. TravelBuddy ne l\'envoie nulle part sauf si vous la partagez, mais la sauvegarde de votre téléphone peut l\'inclure.';

  @override
  String get childCardEmpty => 'Aucune carte enfant pour l\'instant.';

  @override
  String get childCardEdit => 'Modifier la carte';

  @override
  String get childCardRecovered =>
      'Certaines cartes enfant enregistrées n\'ont pas pu être lues et ont été mises de côté sur ce téléphone. Vérifiez la liste et ajoutez celles qui manquent.';

  @override
  String get childCardShareFailed =>
      'La carte n\'a pas pu être partagée. Veuillez réessayer.';

  @override
  String get childCardNoLocalKnown =>
      'Aucune langue locale n\'est connue pour cette destination ; la carte s\'affiche donc en anglais.';

  @override
  String get navToday => 'Aujourd\'hui';

  @override
  String get navTrips => 'Voyages';

  @override
  String navTalk(String name) {
    return 'Découvrir $name';
  }

  @override
  String get aiGuideLabel => 'Guide IA';

  @override
  String get todayNoTrip => 'On va où ?';

  @override
  String get todayStartTrip => 'Commencer un voyage';

  @override
  String get todaySeeTrip => 'Voir mon voyage';

  @override
  String guideGreeting(String name) {
    return 'Bonjour ! Je suis $name, votre guide IA. Je vous aiderai à trouver votre chemin, à parler avec les gens et à voyager en sécurité.';
  }

  @override
  String get guideHear => 'Écouter votre guide';

  @override
  String get guideStop => 'Arrêter';

  @override
  String get guidePreviewNote =>
      'Aperçu : le visage de votre guide IA avec la voix de votre téléphone. La conversation viendra plus tard.';

  @override
  String get guideVoiceFallback =>
      'Votre téléphone n\'a pas encore de voix pour cette langue ; le guide parle donc anglais.';

  @override
  String get todayPickTrip => 'Quel voyage fait-on ?';

  @override
  String get todayChooseTrip => 'Choisir un voyage';

  @override
  String get guideNoVoice =>
      'Aucune voix n\'est installée sur ce téléphone ; le guide affiche donc ses paroles en sous-titres uniquement.';

  @override
  String get childCardDeleteWaiting =>
      'La photo est encore en cours d\'enregistrement : la carte n\'a pas été supprimée. Réessayez Supprimer dans un instant.';

  @override
  String linaAndYou(String name) {
    return '$name et vous';
  }

  @override
  String get linaAndYouHint =>
      'Son nom, comment elle vous appelle et ce dont elle se souvient';

  @override
  String get guideNotPerson => 'Votre guide IA, pas une personne';

  @override
  String get guideNameLabel => 'Son nom';

  @override
  String guideNameHint(String name) {
    return 'Laissez vide pour garder $name.';
  }

  @override
  String get callMeLabel => 'Comment elle vous appelle';

  @override
  String get callMeNotSet => 'Non défini';

  @override
  String get callMeHint =>
      'Enregistré sur ce téléphone. La sauvegarde de votre téléphone peut l\'inclure.';

  @override
  String get toneLabel => 'Sa façon de parler';

  @override
  String get toneFriendly => 'Chaleureuse';

  @override
  String get toneProfessional => 'Professionnelle';

  @override
  String get tonePlayful => 'Enjouée';

  @override
  String toneNote(String name) {
    return '$name l\'utilisera dès qu\'elle pourra discuter avec vous.';
  }

  @override
  String memoriesTitle(String name) {
    return 'Ce dont $name se souvient';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Enregistré sur ce téléphone ; la sauvegarde du téléphone peut l\'inclure. Quand vous parlez avec $name, elle le lit quand cela aide, et cela part vers Gemini de Google avec votre conversation. Supprimez ce que vous voulez à tout moment.';
  }

  @override
  String get memoriesEmpty =>
      'Rien pour l\'instant. Ajoutez ce qu\'elle doit garder en tête, comme une allergie ou votre plat préféré.';

  @override
  String get memoryAdd => 'Ajouter quelque chose';

  @override
  String get memoryAddHint => 'Par exemple : je suis allergique aux noix';

  @override
  String get memoryForget => 'Oublier';

  @override
  String get memoriesForgetAll => 'Tout oublier';

  @override
  String memoriesForgetAllConfirm(String name) {
    return '$name doit-elle oublier tout ce dont elle se souvient ? Action irréversible.';
  }

  @override
  String get memoryForgotten => 'Oublié';

  @override
  String get actionUndo => 'Annuler';

  @override
  String memoriesFull(String name) {
    return '$name retient jusqu\'à 50 éléments. Supprimez-en un pour en ajouter un autre.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Bonjour, $you ! Je suis $name, votre guide IA. Je vous aiderai à trouver votre chemin, à parler avec les gens et à voyager en sécurité.';
  }

  @override
  String guideRecovered(String name) {
    return 'Une partie de ce dont $name se souvenait n\'a pas pu être lue et a été mise de côté sur ce téléphone. Vérifiez la liste et ajoutez ce qui manque.';
  }

  @override
  String get undoChangedSince =>
      'Cela a changé depuis : impossible d\'annuler.';

  @override
  String helpEmergencyIn(String country) {
    return 'Urgence : $country';
  }

  @override
  String get helpNoTrip =>
      'Ajoutez un voyage avec sa destination pour voir ici les numéros d\'urgence de ce pays. Ceux de tous les pays sont à un geste, plus bas.';

  @override
  String get helpAllCountries => 'Numéros d\'urgence de tous les pays';

  @override
  String get helpDialerNote =>
      'Un bouton ouvre le clavier du téléphone avec le numéro déjà saisi ; c\'est vous qui appelez. Fonctionne hors ligne.';

  @override
  String helpCannotCall(String number) {
    return 'Cet appareil ne peut pas ouvrir d\'appel. Composez le $number depuis un téléphone.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Aussi : $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'Essayer le visage vidéo de $name (test)';
  }

  @override
  String get faceTestTitle => 'Visage vidéo (test)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'Un test d\'un visage réaliste qui parle avec la voix en direct de $name. Il utilise Internet, et une session dure au plus $minutes minutes.';
  }

  @override
  String get faceTestStart => 'Démarrer';

  @override
  String faceTestSayHello(String name) {
    return 'Demander à $name de dire bonjour';
  }

  @override
  String get faceTestHelloPrompt =>
      'Accueille-moi chaleureusement en une ou deux phrases courtes et dis-moi en quoi tu peux m\'aider pendant mon voyage.';

  @override
  String get faceTestConnecting => 'Connexion…';

  @override
  String get faceTestEnded => 'La session est terminée.';

  @override
  String get faceTestUnavailable =>
      'Le visage vidéo n\'est pas disponible pour le moment. Réessayez plus tard.';

  @override
  String get faceTestLimit =>
      'Les sessions de visage vidéo du jour sont épuisées. Réessayez demain.';

  @override
  String get faceTestOffline =>
      'Pas de connexion. Vérifiez Internet et réessayez.';

  @override
  String guideVoiceNote(String name) {
    return 'En ligne, $name parle avec une voix IA naturelle, sinon avec la voix de votre téléphone.';
  }

  @override
  String convTalk(String name) {
    return 'Parler avec $name';
  }

  @override
  String get convStart => 'Commencer à parler';

  @override
  String get convEnd => 'Terminer la conversation';

  @override
  String get convConnecting => 'Connexion…';

  @override
  String get convListening => 'J\'écoute… parlez quand vous voulez.';

  @override
  String convSpeaking(String name) {
    return '$name parle…';
  }

  @override
  String get convInterrupt => 'Interrompre';

  @override
  String get convEnded => 'La conversation est terminée.';

  @override
  String convUnavailable(String name) {
    return 'Impossible de parler avec $name pour le moment. Réessayez plus tard.';
  }

  @override
  String get convLimit =>
      'Les conversations du jour sont épuisées. Réessayez demain.';

  @override
  String convMicDenied(String name) {
    return 'Le micro est désactivé pour TravelBuddy. Vous pouvez écrire à $name ou autoriser le micro dans les réglages du téléphone.';
  }

  @override
  String convTypeHint(String name) {
    return 'Écrire à $name';
  }

  @override
  String get convSend => 'Envoyer';

  @override
  String get convYou => 'Vous';

  @override
  String convPrivacy(String name) {
    return '$name est une IA. Ce que vous dites est envoyé à Gemini de Google pour vous répondre ; le serveur de TravelBuddy ne le reçoit pas.';
  }

  @override
  String get walletIntro =>
      'Billets, passes et réservations, gardés sur ce téléphone. Ils s\'ouvrent sans internet.';

  @override
  String get walletAdd => 'Ajouter un billet ou un pass';

  @override
  String get walletEmpty =>
      'Rien pour l\'instant. Ajoutez la photo d\'un billet, d\'un pass ou d\'une réservation pour l\'avoir avec vous.';

  @override
  String get walletSectionReady => 'Prêts à utiliser';

  @override
  String get walletSectionUpcoming => 'À venir';

  @override
  String get walletSectionPast => 'Utilisés ou expirés';

  @override
  String get walletKindTicket => 'Billet';

  @override
  String get walletKindPass => 'Pass';

  @override
  String get walletKindBooking => 'Réservation';

  @override
  String get walletKindDocument => 'Document';

  @override
  String get walletStatusValid => 'Valide';

  @override
  String get walletStatusUpcoming => 'Pas encore valide';

  @override
  String get walletStatusExpired => 'Expiré';

  @override
  String get walletStatusUsed => 'Utilisé';

  @override
  String walletExpiredBanner(String date) {
    return 'Expiré le $date. N\'est plus valide.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Valide à partir du $date.';
  }

  @override
  String get walletUsedBanner => 'Vous l\'avez marqué comme utilisé.';

  @override
  String get walletMarkUsed => 'Marquer comme utilisé';

  @override
  String get walletMarkNotUsed => 'Marquer comme non utilisé';

  @override
  String get walletEdit => 'Modifier';

  @override
  String get walletEditTitle => 'Billet ou pass';

  @override
  String get walletFieldKind => 'Ce que c\'est';

  @override
  String get walletFieldTitle => 'Nom';

  @override
  String get walletFieldTitleHint => 'Par exemple : train Tokyo à Kyoto';

  @override
  String get walletFieldHolder => 'Pour qui';

  @override
  String get walletFieldHolderHint => 'Laissez vide si c\'est le vôtre';

  @override
  String get walletFieldNotes => 'Référence, place, notes';

  @override
  String get walletDates => 'Dates d\'utilisation';

  @override
  String get walletDatesNone => 'Aucune date';

  @override
  String get walletDatesChoose => 'Choisir les dates';

  @override
  String get walletDatesClear => 'Effacer les dates';

  @override
  String get walletNeedTitle => 'Donnez-lui un nom.';

  @override
  String get walletPrivacy =>
      'Reste uniquement sur ce téléphone. La photo est gardée telle qu\'elle a été prise.';

  @override
  String walletDeleteConfirm(String title) {
    return 'Supprimer $title et sa photo ?';
  }

  @override
  String get walletRecovered =>
      'Certains éléments enregistrés du portefeuille n\'ont pas pu être lus et ont été mis de côté sur ce téléphone. Vérifiez la liste et ajoutez ceux qui manquent.';

  @override
  String get walletNoPhoto => 'Pas de photo';

  @override
  String get walletPhotoHint =>
      'Pincez pour zoomer. Si un lecteur ne peut pas le lire, augmentez la luminosité de l\'écran.';

  @override
  String get walletDeleteWaiting =>
      'La photo est encore en cours d\'enregistrement, l\'élément n\'a donc pas été supprimé. Réessayez dans un instant.';

  @override
  String walletForHolder(String name) {
    return 'Pour $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'À partir du $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'Jusqu\'au $date';
  }

  @override
  String interpIntro(String name) {
    return 'Parlez à tour de rôle, une phrase à la fois. $name dit chacune dans l\'autre langue, à voix haute et à l\'écran.';
  }

  @override
  String get interpYouSpeak => 'Vous parlez';

  @override
  String get interpTheySpeak => 'L\'autre personne parle';

  @override
  String get interpChoose => 'Choisir une langue';

  @override
  String get interpSwap => 'Inverser les langues';

  @override
  String get interpSame => 'Choisissez deux langues différentes.';

  @override
  String get interpStart => 'Commencer l\'interprétation';

  @override
  String get interpHeard => 'Entendu';

  @override
  String get interpTranslation => 'Traduction';

  @override
  String get interpTypeHint => 'Tapez pour traduire';

  @override
  String interpPrivacy(String name) {
    return '$name est une IA et peut se tromper : pour les questions médicales, juridiques ou de sécurité, vérifiez auprès d\'un professionnel. Ce qui est dit est envoyé à Gemini de Google pour être traduit ; le serveur de TravelBuddy ne le reçoit pas.';
  }

  @override
  String get tripFindFlights => 'Chercher des vols';

  @override
  String get tripFindStays => 'Chercher un hébergement';

  @override
  String get tripHandoffNote =>
      'Ouvre le site du prestataire. Les prix, la réservation et le paiement sont les siens ; TravelBuddy ne fait pas partie de la réservation.';

  @override
  String get tripHandoffFailed =>
      'Le site n\'a pas pu être ouvert. Veuillez réessayer.';

  @override
  String get budgetTitle => 'Budget du voyage';

  @override
  String get budgetOpen => 'Budget';

  @override
  String budgetCardTotal(String amount) {
    return 'Budget : $amount';
  }

  @override
  String get budgetCardNoDates =>
      'Budget défini : ajoutez des dates pour le total';

  @override
  String get budgetIntro =>
      'Vos propres estimations, dans une seule devise. TravelBuddy les additionne exactement ; les prix sur les sites de réservation peuvent différer.';

  @override
  String get budgetCurrency => 'Devise';

  @override
  String get budgetFlights => 'Vols, par personne';

  @override
  String get budgetStay => 'Hébergement, par nuit';

  @override
  String get budgetTransport => 'Transports locaux, par personne et par jour';

  @override
  String get budgetFood => 'Repas, par personne et par jour';

  @override
  String get budgetActivities => 'Activités et billets, au total';

  @override
  String budgetMargin(int percent) {
    return 'Marge pour les imprévus : $percent %';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuits',
      one: '1 nuit',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Sous-total';

  @override
  String budgetMarginLine(int percent) {
    return 'Marge $percent %';
  }

  @override
  String get budgetTotal => 'Total';

  @override
  String get budgetNeedDates =>
      'Ajoutez les dates du voyage pour compter les nuits et les jours.';

  @override
  String get budgetRemove => 'Supprimer le budget';

  @override
  String get budgetBadAmount =>
      'Utilisez des nombres entiers jusqu\'à 100 000 000.';

  @override
  String get convTapToTalk => 'Appuyer pour parler';

  @override
  String get convTapToTalkHint =>
      'Pour les lieux bruyants : le micro n\'enregistre qu\'entre « Parler » et « Terminé ».';

  @override
  String get convSpeak => 'Parler';

  @override
  String get convDone => 'Terminé';

  @override
  String get convTapToSpeakStatus =>
      'Appuyez sur « Parler » quand vous êtes prêt.';

  @override
  String get interpShowCard => 'Afficher en plein écran';

  @override
  String get privacyTitle => 'Vos données et votre vie privée';

  @override
  String get privacySubtitle =>
      'Ce qui reste sur ce téléphone, ce qui en sort, et comment le supprimer';

  @override
  String get privacyOnPhone => 'Conservé uniquement sur ce téléphone';

  @override
  String privacyMemories(String name) {
    return 'Ce dont $name se souvient';
  }

  @override
  String get privacyLeaves =>
      'Ce qui quitte votre téléphone, seulement quand vous l\'utilisez';

  @override
  String privacyLina(String name) {
    return 'Parler avec $name et l\'Interprète : ce que vous dites va à Gemini de Google pour être répondu ou traduit, avec ce que $name lit dans l\'app pour vous répondre, comme un voyage, un billet, un médicament ou ce qu\'elle a retenu. Le serveur de TravelBuddy ne le reçoit pas.';
  }

  @override
  String privacyFace(String name) {
    return 'Le visage vidéo de $name : seule la voix de $name est envoyée à Simli, qui anime son visage. Pas la vôtre.';
  }

  @override
  String get privacyServer =>
      'Le serveur de TravelBuddy : un code d\'installation aléatoire, pour compter l\'usage quotidien. Ni nom, ni voyage, ni paroles.';

  @override
  String get privacyBooking =>
      'Rechercher des vols et des hébergements : ce que vous cherchez (lieux, dates, nombre de voyageurs) passe par le serveur de TravelBuddy jusqu\'au fournisseur de voyages, Duffel ; un lien de réservation l\'envoie directement à ce site quand vous le touchez. Quand vous réservez dans l\'app, les noms, dates de naissance, e-mail et téléphone des voyageurs suivent le même chemin jusqu\'à Duffel et la compagnie ou l\'hôtel. Notre serveur n\'en garde rien.';

  @override
  String get privacyNoTracking =>
      'Pas de publicité, pas de pistage, pas d\'analyses.';

  @override
  String get privacyPermissions => 'Autorisations';

  @override
  String get privacyPermissionsText =>
      'Le micro, l\'appareil photo, les photos et les notifications sont demandés à la première utilisation. Vous pouvez les modifier à tout moment.';

  @override
  String get privacyOpenSettings => 'Ouvrir les réglages du téléphone';

  @override
  String get privacyDelete => 'Tout supprimer';

  @override
  String get privacyDeleteText =>
      'Supprime tout ce qui est listé sous « Conservé uniquement sur ce téléphone », avec ses photos, rappels et copies de sauvegarde. Les réglages restent.';

  @override
  String get privacyDeleteConfirm =>
      'Tout supprimer sur ce téléphone ? Cette action est irréversible.';

  @override
  String get privacyDeleted => 'Tout est supprimé.';

  @override
  String get rideTitle => 'Trajets enregistrés';

  @override
  String get rideSubtitle =>
      'Avant un taxi ou un VTC : sa photo et sa plaque, prêtes à partager.';

  @override
  String get rideAdd => 'Enregistrer un trajet';

  @override
  String get rideEmpty =>
      'Aucun trajet enregistré. Avant de monter, photographiez la voiture et notez sa plaque.';

  @override
  String get ridePlate => 'Plaque d\'immatriculation';

  @override
  String get rideCar => 'Voiture : couleur, modèle, société';

  @override
  String get rideDriver => 'Nom du chauffeur, s\'il est affiché';

  @override
  String get rideNeedPlate => 'Saisissez la plaque d\'immatriculation.';

  @override
  String get rideShare => 'Partager avec quelqu\'un';

  @override
  String rideShareText(String time, String plate) {
    return 'Trajet à $time : plaque $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Voiture : $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Chauffeur : $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Conservé sur ce téléphone pendant $days jours, puis supprimé. Partagé seulement quand vous appuyez sur Partager.';
  }

  @override
  String get rideDeleteConfirm => 'Supprimer ce trajet et sa photo ?';

  @override
  String get meetTitle => 'Point de rendez-vous';

  @override
  String get meetHint =>
      'Dans un lieu animé, choisissez où vous retrouver si vous êtes séparés. Chaque carte enfant l\'affiche jusqu\'à sa fin.';

  @override
  String get meetSet => 'Choisir un point de rendez-vous';

  @override
  String get meetChange => 'Modifier';

  @override
  String get meetRemove => 'Retirer';

  @override
  String get meetPlace => 'Où se retrouver';

  @override
  String get meetPlaceHint =>
      'Par exemple : sous la grande horloge du hall principal';

  @override
  String get meetNote => 'Comment le trouver (facultatif)';

  @override
  String get meetUntil => 'Affiché jusqu\'à';

  @override
  String get meetUntil2h => 'Dans 2 heures';

  @override
  String get meetUntil4h => 'Dans 4 heures';

  @override
  String get meetUntilToday => 'La fin de la journée';

  @override
  String get meetUntilTomorrow => 'La fin de demain';

  @override
  String get meetNeedPlace => 'Indiquez où vous retrouver.';

  @override
  String meetActive(String time) {
    return 'Jusqu\'à $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Point de rendez-vous : $place';
  }

  @override
  String get costTitle => 'Dépenses partagées';

  @override
  String get costOpen => 'Dépenses';

  @override
  String costCardTotal(String amount) {
    return 'Dépensé : $amount';
  }

  @override
  String get costIntro =>
      'Ce que le groupe dépense, partagé à parts égales entre les personnes choisies. TravelBuddy fait les comptes exactement et montre qui doit quoi à qui.';

  @override
  String get costAdd => 'Ajouter une dépense';

  @override
  String get costEmpty => 'Aucune dépense pour l\'instant.';

  @override
  String get costTotal => 'Total dépensé';

  @override
  String costOfBudget(String amount) {
    return 'sur un budget de $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'Réglé en $currency';
  }

  @override
  String get costPeople => 'Qui a payé, qui doit';

  @override
  String costGetsBack(String amount) {
    return 'Récupère $amount';
  }

  @override
  String costOwes(String amount) {
    return 'Doit $amount';
  }

  @override
  String get costEven => 'À jour';

  @override
  String get costSettle => 'Pour équilibrer';

  @override
  String costPays(String from, String to, String amount) {
    return '$from verse $amount à $to';
  }

  @override
  String get costAllSettled => 'Tout le monde est à jour.';

  @override
  String get costEditTitle => 'Dépense';

  @override
  String get costWhat => 'Ce que c\'était';

  @override
  String get costAmount => 'Montant';

  @override
  String costRate(String from, String to) {
    return '1 $from en $to';
  }

  @override
  String costRateNote(String date) {
    return 'Taux saisi par vous le $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Saisissez le taux pour $currency.';
  }

  @override
  String get costPaidBy => 'Payé par';

  @override
  String get costSplit => 'Partagé par';

  @override
  String get costKind => 'Type';

  @override
  String get costKindFlights => 'Vols';

  @override
  String get costKindStay => 'Hébergement';

  @override
  String get costKindTransport => 'Transports';

  @override
  String get costKindFood => 'Repas';

  @override
  String get costKindActivities => 'Activités';

  @override
  String get costKindOther => 'Autre';

  @override
  String get costNeedTitle => 'Indiquez ce que c\'était.';

  @override
  String get costBadAmount => 'Saisissez un montant comme 12,50.';

  @override
  String get costNeedSplit => 'Choisissez qui partage.';

  @override
  String get costDeleteConfirm => 'Supprimer cette dépense ?';

  @override
  String get costGetsBackShort => 'Récupère';

  @override
  String get costOwesShort => 'Doit';

  @override
  String get helpMoreDetails => 'Autres numéros';

  @override
  String linaDidChange(String name) {
    return '$name a fait cette modification.';
  }

  @override
  String get tripPlan => 'Programme';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Comment y aller';

  @override
  String planDay(int n) {
    return 'Jour $n';
  }

  @override
  String planNote(String name, String date) {
    return 'Recherché par $name le $date. Lieux, horaires et prix peuvent changer : vérifiez avant de réserver ou d\'y aller.';
  }

  @override
  String get planSources => 'Sources';

  @override
  String get convSearchSuggestions => 'Suggestions de recherche Google';

  @override
  String get planRemove => 'Supprimer le programme';

  @override
  String get hereTitle => 'Où vous êtes';

  @override
  String get hereSubtitle =>
      'Votre position et un lien de carte, à montrer à un chauffeur ou à partager';

  @override
  String hereWithin(int meters) {
    return 'À environ $meters m près';
  }

  @override
  String hereAt(String time) {
    return 'Trouvée à $time';
  }

  @override
  String get hereOpenMaps => 'Ouvrir dans Plans';

  @override
  String get hereShare => 'Partager';

  @override
  String get hereUpdate => 'Me relocaliser';

  @override
  String get hereOff =>
      'La localisation est désactivée sur ce téléphone. Activez-la pour voir où vous êtes.';

  @override
  String get hereDenied =>
      'TravelBuddy ne peut pas utiliser votre position. Vous pouvez l\'autoriser dans les réglages du téléphone.';

  @override
  String get hereFailed =>
      'Votre position est introuvable. Réessayez, de préférence en extérieur.';

  @override
  String get hereOpenSettings => 'Ouvrir les réglages';

  @override
  String get hereFinding => 'Recherche de votre position…';

  @override
  String privacyLocation(String name) {
    return 'Où vous êtes : seulement quand vous ou $name le demandez, envoyé avec votre question à Gemini de Google ; jamais conservé sur un serveur.';
  }

  @override
  String convShowLina(String name) {
    return 'Montrer à $name';
  }

  @override
  String get convPhotoTake => 'Prendre une photo';

  @override
  String get convPhotoChoose => 'Choisir une photo';

  @override
  String get convPhotoPrompt =>
      'Regarde cette photo et dis-moi ce qu\'elle signifie et ce que je dois faire.';

  @override
  String convPhotoShown(String name) {
    return '$name regarde ceci';
  }

  @override
  String privacyCamera(String name) {
    return 'Photos montrées à $name : envoyées à Gemini de Google seulement quand vous touchez Montrer, jamais conservées.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Visage vidéo de $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Désactivé : sa voix démarre plus vite et reste fluide avec une connexion faible.';

  @override
  String get dirTitle => 'Itinéraire';

  @override
  String get dirFrom => 'Départ';

  @override
  String get dirTo => 'Arrivée';

  @override
  String get dirFromHere => 'Votre position actuelle';

  @override
  String get dirModeDriving => 'Voiture ou taxi';

  @override
  String get dirModeWalking => 'À pied';

  @override
  String get dirModeTransit => 'Transports en commun';

  @override
  String get dirModeBicycling => 'Vélo';

  @override
  String get dirShare => 'Partager l\'itinéraire';

  @override
  String dirNote(String name) {
    return 'Note de $name';
  }

  @override
  String get dirMapsNote =>
      'La carte, le trafic et les durées s\'ouvrent dans votre app de cartes.';

  @override
  String walletShareTip(String name) {
    return 'Billets dans Mail ou Fichiers : partagez-les vers TravelBuddy ou montrez-les à $name avec la caméra.';
  }

  @override
  String get dirMapByGoogle => 'Itinéraire : Google';

  @override
  String dirMinutes(int n) {
    return '$n min';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String get placeDirections => 'Itinéraire';

  @override
  String placePhotoBy(String author) {
    return 'Photo : $author';
  }

  @override
  String get placePhotosGoogle => 'Photos et informations de Google Maps';

  @override
  String privacyMaps(String name) {
    return 'Lieux et itinéraires que $name affiche : le nom du lieu ou les deux extrémités d\'un itinéraire passent par notre serveur vers Google Maps, et les photos et la carte de Google se chargent depuis Google ; rien n\'est conservé.';
  }

  @override
  String get extraTraffic => 'Police de la route';

  @override
  String get extraTourist => 'Aide aux touristes';

  @override
  String get extraNonEmergency => 'Police, non urgent';

  @override
  String get extraMunicipal => 'Police municipale';

  @override
  String get extraCoastGuard => 'Garde-côtes';

  @override
  String get extraSea => 'Sauvetage en mer';

  @override
  String get extraMountain => 'Secours en montagne';

  @override
  String get extraSearchRescue => 'Recherche et sauvetage';

  @override
  String get extraCivil => 'Protection civile';

  @override
  String get extraGas => 'Fuite de gaz';

  @override
  String get extraElectricity => 'Panne de courant';

  @override
  String get extraWater => 'Urgence eau';

  @override
  String get extraPoison => 'Centre antipoison';

  @override
  String get extraRoad => 'Assistance routière';

  @override
  String get extraChildren => 'Écoute enfance';

  @override
  String get extraCrisis => 'Ligne de crise';

  @override
  String get extraViolence => 'Violences conjugales';

  @override
  String get extraDoctor => 'Médecin, non urgent';

  @override
  String get extraForest => 'Feu de forêt';

  @override
  String get extraDeaf => 'Texte ou SMS pour personnes sourdes';

  @override
  String get extraMobile => 'Depuis un mobile';

  @override
  String get extraSourceEnglish =>
      'Plus d\'informations de la source, en anglais';

  @override
  String talkLimitNext(String time) {
    return 'Les conversations du jour sont épuisées. Les nouvelles commencent à $time.';
  }

  @override
  String get talkLimitStill =>
      'Ceci fonctionne sans conversation, même hors ligne :';

  @override
  String get talkLimitHelp => 'Numéros d\'urgence';

  @override
  String get talkLimitWallet => 'Vos billets et documents';

  @override
  String get talkLimitToday => 'Le programme du jour';

  @override
  String convLeft(int count) {
    return 'Conversations restantes aujourd\'hui : $count';
  }

  @override
  String get extraAdvice => 'Ligne de conseil en urgence';

  @override
  String helpDialKeypad(String number) {
    return '$number copié. L\'iPhone ne compose les numéros avec # ou * que depuis le clavier : ouvrez Téléphone, collez et appelez.';
  }

  @override
  String get extraFreeCall => 'Appel gratuit';

  @override
  String get extraPaidCall => 'Appel payant';

  @override
  String get photoCameraOff =>
      'L\'appareil photo est désactivé pour TravelBuddy. Choisissez plutôt une photo, ou autorisez l\'appareil photo dans les réglages du téléphone.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy ne peut pas voir vos photos. Prenez plutôt une photo, ou autorisez l\'accès aux photos dans les réglages du téléphone.';

  @override
  String get walletPhotoAdd => 'Ajoutez une photo';

  @override
  String get walletSectionDetails => 'Détails';

  @override
  String get medYourPlans => 'Vos médicaments';

  @override
  String get flightsTitle => 'Vols';

  @override
  String get flightsFrom => 'Départ';

  @override
  String get flightsTo => 'Arrivée';

  @override
  String get flightsChoosePlace => 'Choisissez un aéroport ou une ville';

  @override
  String get flightsPlaceHint => 'Ville ou aéroport';

  @override
  String get flightsPlaceNone => 'Aucun aéroport ni ville de ce nom.';

  @override
  String get flightsSwap => 'Inverser départ et arrivée';

  @override
  String get flightsDates => 'Dates';

  @override
  String get flightsDepart => 'Aller';

  @override
  String get flightsReturn => 'Retour';

  @override
  String get flightsOneWay => 'Passer en aller simple';

  @override
  String get flightsAddReturn => 'Ajouter un vol retour';

  @override
  String get flightsWho => 'Voyageurs';

  @override
  String get flightsAdults => 'Adultes';

  @override
  String flightsChildAge(int number) {
    return 'Âge de l\'enfant $number';
  }

  @override
  String get flightsAddChild => 'Ajouter un enfant';

  @override
  String get flightsRemoveChild => 'Retirer cet enfant';

  @override
  String get flightsCabin => 'Cabine';

  @override
  String get flightsCabinEconomy => 'Économique';

  @override
  String get flightsCabinPremium => 'Premium économique';

  @override
  String get flightsCabinBusiness => 'Affaires';

  @override
  String get flightsCabinFirst => 'Première';

  @override
  String get flightsNonstop => 'Vols directs uniquement';

  @override
  String get flightsSearch => 'Rechercher des vols';

  @override
  String get flightsNeedPlaces => 'Choisissez le départ et l\'arrivée.';

  @override
  String get flightsPaidToProvider =>
      'Les tarifs viennent directement des compagnies, taxes et frais compris. Le paiement va à la compagnie via notre partenaire de réservation.';

  @override
  String get flightsSearching => 'Interrogation des compagnies aériennes…';

  @override
  String get flightsNone => 'Aucun vol ne correspond.';

  @override
  String get flightsNoneHint =>
      'Essayez d\'autres dates ou un aéroport proche, ou acceptez les escales.';

  @override
  String get flightsSortCheapest => 'Le moins cher';

  @override
  String get flightsSortFastest => 'Le plus rapide';

  @override
  String get flightsSortEarliest => 'Le plus tôt';

  @override
  String get flightsNonstopLabel => 'Direct';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count escales',
      one: '1 escale',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voyageurs',
      one: '1 voyageur',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagages en soute',
      one: '1 bagage en soute',
      zero: 'Aucun bagage en soute',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagages cabine',
      one: '1 bagage cabine',
      zero: 'Aucun bagage cabine',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Remboursable';

  @override
  String get flightsNotRefundable => 'Non remboursable';

  @override
  String get flightsTotalIncluded => 'Total pour tous, taxes et frais compris';

  @override
  String get flightsTestMode =>
      'Mode test : tarifs d\'exemple de la compagnie test du fournisseur. Rien n\'est réservé ni facturé réellement.';

  @override
  String get flightsOff =>
      'La recherche de vols dans TravelBuddy n\'est pas disponible pour le moment. Google Flights a ces dates prêtes.';

  @override
  String get flightsLimit =>
      'Vous avez utilisé les recherches de vols du jour. Réessayez demain.';

  @override
  String get flightsOffline =>
      'Les compagnies ne répondent pas. Vérifiez votre connexion et réessayez.';

  @override
  String get flightsRetry => 'Réessayer';

  @override
  String get flightsOpenGoogle => 'Ouvrir Google Flights';

  @override
  String get flightsOfferGone =>
      'Ce tarif n\'est plus disponible. Relancez la recherche pour les tarifs actuels.';

  @override
  String get flightsRefused =>
      'La compagnie n\'a pas accepté ces informations. Vérifiez les noms et la date de naissance.';

  @override
  String get flightsUnconfirmed =>
      'La réponse de la compagnie n\'est pas arrivée. Vérifiez vos e-mails pour une confirmation avant de réessayer.';

  @override
  String get flightsBookingOff =>
      'La réservation dans TravelBuddy ouvre bientôt. En attendant, réservez ce tarif auprès de la compagnie ou sur Google Flights.';

  @override
  String get flightsSearchAgain => 'Relancer la recherche';

  @override
  String get flightsReview => 'Vérifier et réserver';

  @override
  String get flightsTotalToPay => 'Total à payer';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Dont $amount de taxes et frais';
  }

  @override
  String get flightsCheckingPrice =>
      'Vérification du tarif auprès de la compagnie…';

  @override
  String flightsPriceChecked(String time) {
    return 'Tarif vérifié auprès de la compagnie à $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'Le tarif est passé de $was à $now. Vérifiez-le avant de réserver.';
  }

  @override
  String get flightsOutbound => 'Aller';

  @override
  String flightsLayover(String time, String place) {
    return '$time de correspondance à $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Opéré par $airline';
  }

  @override
  String get flightsRules => 'Bagages et conditions';

  @override
  String get flightsChanges => 'Modifications';

  @override
  String get flightsRefunds => 'Remboursements';

  @override
  String get flightsRuleYes => 'Autorisé';

  @override
  String flightsRuleFee(String amount) {
    return 'Autorisé, frais de $amount';
  }

  @override
  String get flightsRuleNo => 'Non autorisé';

  @override
  String get flightsRuleAsk => 'Demandez à la compagnie';

  @override
  String flightsTraveler(int number) {
    return 'Voyageur $number';
  }

  @override
  String get flightsAdult => 'Adulte';

  @override
  String get flightsChild => 'Enfant';

  @override
  String get flightsNamesAsPassport =>
      'Noms exactement comme sur le passeport.';

  @override
  String get flightsTitleField => 'Civilité';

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
  String get flightsGivenNames => 'Prénoms';

  @override
  String get flightsFamilyName => 'Nom';

  @override
  String get flightsBornOn => 'Date de naissance';

  @override
  String get flightsSex => 'Sexe, comme sur le passeport';

  @override
  String get flightsFemale => 'Femme';

  @override
  String get flightsMale => 'Homme';

  @override
  String get flightsContact => 'Contact pour la compagnie';

  @override
  String get flightsContactHint =>
      'La compagnie envoie ici les changements d\'horaire et les retards.';

  @override
  String get flightsEmail => 'E-mail';

  @override
  String get flightsPhone => 'Mobile avec indicatif du pays';

  @override
  String get flightsAccept =>
      'J\'ai vérifié les noms et j\'accepte les conditions de transport de la compagnie.';

  @override
  String get flightsConditions => 'Conditions de transport de la compagnie';

  @override
  String get flightsMissing =>
      'Remplissez les informations de chaque voyageur pour réserver.';

  @override
  String get flightsBadEmail => 'Saisissez une adresse e-mail valide.';

  @override
  String get flightsBadPhone =>
      'Saisissez le mobile avec + et l\'indicatif du pays.';

  @override
  String get flightsAcceptFirst =>
      'Cochez la case pour accepter les conditions de la compagnie.';

  @override
  String flightsBook(String amount) {
    return 'Réserver pour $amount';
  }

  @override
  String get flightsBooking => 'Réservation auprès de la compagnie…';

  @override
  String get flightsBooked => 'C\'est réservé';

  @override
  String get flightsReference => 'Référence de réservation';

  @override
  String flightsReferenceHint(String airline) {
    return 'Utilisez-la pour l\'enregistrement et la gestion de la réservation avec $airline.';
  }

  @override
  String get flightsCopy => 'Copier la référence de réservation';

  @override
  String get flightsCopied => 'Référence de réservation copiée';

  @override
  String get flightsTotalPaid => 'Total payé';

  @override
  String get flightsSavedWallet =>
      'Enregistré dans votre Portefeuille avec la référence de réservation.';

  @override
  String get flightsDone => 'Terminé';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Vol $from – $to';
  }

  @override
  String get flightsTestBooking =>
      'Réservation test : ce n\'est pas un vrai billet.';

  @override
  String flightsHours(int h) {
    return '$h h';
  }

  @override
  String get travelerChild => 'Enfant de moins de 18 ans';

  @override
  String get travelerChildAge => 'Âge actuel';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age ans',
      one: '1 an',
      zero: 'Moins d\'un an',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age ans';
  }

  @override
  String get staysTitle => 'Hôtels';

  @override
  String get staysWhere => 'Où séjourner';

  @override
  String get staysChoosePlace => 'Choisissez une ville ou un quartier';

  @override
  String get staysSearch => 'Rechercher des hôtels';

  @override
  String get staysNeedPlace => 'Choisissez où vous voulez séjourner.';

  @override
  String get staysTooLong => 'Un séjour dure au plus 30 nuits.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuits',
      one: '1 nuit',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chambres',
      one: '1 chambre',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Chambres';

  @override
  String get staysPaidToProvider =>
      'Les prix viennent directement des hôtels, pour tout le séjour. Le paiement va à l\'hôtel via notre partenaire de réservation.';

  @override
  String get staysSearching => 'Demande des prix aux hôtels…';

  @override
  String get staysTestMode =>
      'Mode test : hôtels fictifs du système de test du fournisseur. Rien n\'est réservé ni débité pour de vrai.';

  @override
  String get staysSortRating => 'Mieux notés';

  @override
  String get staysNone =>
      'Aucun hôtel trouvé ici pour ces dates. Essayez d\'autres dates ou un quartier proche.';

  @override
  String get staysOpenBookingCom => 'Ouvrir Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Total pour $nights nuits, taxes comprises',
      one: 'Total pour 1 nuit, taxes comprises',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount à l\'hôtel';
  }

  @override
  String staysStars(int count) {
    return 'Hôtel $count étoiles';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '1 avis',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Choisissez une chambre';

  @override
  String staysCheckInAfter(String time) {
    return 'Arrivée à partir de $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Départ avant $time';
  }

  @override
  String get staysNoRooms =>
      'Plus de chambres pour ces dates. Essayez d\'autres dates ou un autre hôtel.';

  @override
  String get staysRoom => 'Chambre';

  @override
  String get staysLocalTimes =>
      'Les heures sont dans le fuseau horaire de votre téléphone.';

  @override
  String get staysRoomOnly => 'Chambre seule';

  @override
  String get staysBreakfast => 'Petit-déjeuner inclus';

  @override
  String get staysHalfBoard => 'Petit-déjeuner et dîner inclus';

  @override
  String get staysFullBoard => 'Tous les repas inclus';

  @override
  String get staysAllInclusive => 'Tout compris';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Annulation gratuite jusqu\'au $when';
  }

  @override
  String get staysPartRefund => 'Remboursement partiel';

  @override
  String get staysNoRefund => 'Non remboursable';

  @override
  String get staysPayAtHotel => 'Paiement à l\'hôtel';

  @override
  String get staysChoose => 'Choisir cette chambre';

  @override
  String get staysYourStay => 'Votre séjour';

  @override
  String get staysCancellation => 'Annulation';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$amount remboursé en cas d\'annulation avant le $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Plus $amount payé à l\'hôtel (par exemple la taxe de séjour)';
  }

  @override
  String get staysChecking => 'Vérification du prix auprès de l\'hôtel…';

  @override
  String staysChecked(String time) {
    return 'Prix vérifié auprès de l\'hôtel à $time';
  }

  @override
  String get staysBookingSoon =>
      'La réservation dans TravelBuddy arrive bientôt. En attendant, réservez cette chambre sur Booking.com ; vos dates et voyageurs sont déjà remplis.';

  @override
  String get staysPayAtHotelNote =>
      'Ce tarif se paie à l\'hôtel, il se réserve donc avec l\'hôtel : Booking.com a vos dates et voyageurs remplis.';

  @override
  String get staysLeadGuest => 'Client';

  @override
  String get staysLeadGuestHint =>
      'La chambre est réservée à ce nom. Apportez une pièce d\'identité correspondante pour l\'arrivée.';

  @override
  String get staysRequests => 'Demandes à l\'hôtel (facultatif)';

  @override
  String get staysRequestsHint =>
      'Par exemple une chambre calme ou une arrivée tardive. Pas de données de santé.';

  @override
  String get staysAccept =>
      'J\'ai vérifié le nom et les dates et j\'accepte les conditions d\'annulation de l\'hôtel.';

  @override
  String get staysAcceptFirst =>
      'Cochez la case pour confirmer le nom, les dates et les conditions d\'annulation.';

  @override
  String get staysOtherRooms => 'Autres chambres';

  @override
  String get staysBooking => 'Réservation auprès de l\'hôtel…';

  @override
  String get staysReferenceHint =>
      'Présentez-la à l\'arrivée et utilisez-la pour gérer la réservation avec l\'hôtel.';

  @override
  String get staysTestBooking =>
      'Réservation test : pas une vraie réservation.';

  @override
  String get planNone => 'Ce voyage n\'a pas de programme';

  @override
  String planNoneBody(String name) {
    return 'Demandez à $name de le préparer : son programme, avec ses sources, s\'affiche ici.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Vous versez $amount à $to';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from vous verse $amount';
  }

  @override
  String get hereTypeLabel => 'Ou saisissez où vous êtes';

  @override
  String get hereTypeHint =>
      'Une rue, une gare ou un lieu connu, avec la ville';

  @override
  String get hereTypeUse => 'Utiliser ce lieu';

  @override
  String hereTypedNote(String name) {
    return 'Vous avez saisi ce lieu. $name l\'utilise tant que la localisation du téléphone n\'est pas autorisée.';
  }

  @override
  String get hereTypeAgain => 'Saisir un autre lieu';

  @override
  String get tripDraftRestored =>
      'Vous ajoutiez ce voyage quand TravelBuddy s\'est fermé. Tout ce que vous aviez saisi est encore là.';

  @override
  String get tripDraftStartOver => 'Recommencer';

  @override
  String get rideIdPhoto => 'Carte professionnelle du chauffeur (facultatif)';

  @override
  String get rideIdPhotoNote =>
      'Là où les chauffeurs affichent une carte, une photo aide si vous devez un jour retrouver la voiture.';

  @override
  String get ridePlace => 'Où vous êtes monté (facultatif)';

  @override
  String rideSharePlace(String place) {
    return 'Pris en charge à : $place';
  }

  @override
  String tapTitle(String name) {
    return '$name attend votre accord';
  }

  @override
  String get tapConfirm => 'Confirmer';

  @override
  String get tapNotNow => 'Pas maintenant';

  @override
  String get tapRemember => 'Retenir ceci';

  @override
  String get tapForgetAll => 'Tout oublier';

  @override
  String get tapAddTraveler => 'Ajouter un voyageur au voyage';

  @override
  String get tapDeleteTrip => 'Supprimer ce voyage';

  @override
  String get tapSaveWallet => 'Enregistrer dans le Portefeuille';

  @override
  String get tapMarkUsed => 'Marquer comme utilisé';

  @override
  String get tapMarkNotUsed => 'Marquer comme non utilisé';

  @override
  String get tapDeleteWallet => 'Supprimer du Portefeuille';

  @override
  String get tapSaveChildCard => 'Enregistrer la carte enfant';

  @override
  String get tapDeleteChildCard => 'Supprimer la carte enfant';

  @override
  String get tapConfirmMedicine =>
      'Confirmer le médicament et activer ses rappels';

  @override
  String get tapDeleteMedicine => 'Supprimer le médicament et son historique';

  @override
  String get tapRecordDose => 'Noter la prise';

  @override
  String get tapMedicineNames =>
      'Changer l\'affichage des noms de médicaments dans les rappels';

  @override
  String get tapSetting => 'Modifier un réglage';

  @override
  String get tapDeleteAll => 'Tout supprimer sur ce téléphone';

  @override
  String get tapDiscardSetAside =>
      'Supprimer la copie gardée après une récupération';

  @override
  String get tapGoAhead => 'Continuer';

  @override
  String get lostTitle => 'Portefeuille ou cartes perdus';

  @override
  String get lostSubtitle => 'Des étapes calmes, dans l\'ordre';

  @override
  String get lostIntro =>
      'Une étape à la fois. Touchez une étape une fois faite.';

  @override
  String get lostDanger =>
      'En danger ou blessé ? Appelez d\'abord le numéro d\'urgence.';

  @override
  String get lostEmergencyNumbers => 'Numéros d\'urgence';

  @override
  String get lostFindPolice => 'Commissariat le plus proche';

  @override
  String get lostStepSearch =>
      'Vérifiez vos sacs et vos poches, puis repensez à l\'endroit où vous avez payé en dernier. Si c\'était un magasin ou un taxi, appelez-les.';

  @override
  String get lostStepBlock =>
      'Faites opposition sur vos cartes maintenant, même si le portefeuille peut réapparaître : dans l\'app de votre banque ou au numéro indiqué sur son site.';

  @override
  String get lostStepPolice =>
      'Déclarez-le au commissariat le plus proche et demandez un numéro de déclaration : banques et assureurs le demandent.';

  @override
  String get lostStepPassport =>
      'Si votre passeport ou votre pièce d\'identité s\'y trouvait, contactez l\'ambassade ou le consulat de votre pays pour le remplacer.';

  @override
  String get lostStepWallet =>
      'Vos billets, pass et réservations du Portefeuille de TravelBuddy sont toujours sur ce téléphone.';

  @override
  String get tapKeepsPhoto =>
      'La photo que vous avez montrée est gardée comme original.';

  @override
  String get staysWho => 'Voyageurs';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voyageurs',
      one: '1 voyageur',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'Indiquez le nom du voyageur pour réserver.';

  @override
  String get privacyExport => 'Exporter mes données';

  @override
  String privacyExportText(String name) {
    return 'Un fichier avec vos voyages, voyageurs, portefeuille, fiches enfants, trajets, médicaments et ce dont $name se souvient, avec leurs photos. Vous choisissez où l\'enregistrer ou l\'envoyer ; TravelBuddy ne l\'envoie nulle part.';
  }

  @override
  String get privacyExportSubject => 'Mes données TravelBuddy';

  @override
  String get privacyExportFailed =>
      'Le fichier n\'a pas pu être créé. Réessayez.';

  @override
  String get familyTitle => 'Besoins des familles';

  @override
  String get familySubtitle =>
      'Toilettes, tables à langer, salles d\'allaitement à proximité';

  @override
  String get familyIntro =>
      'Chaque bouton ouvre votre app de cartes sur ce qui est près de vous. Horaires, accès et avis sont ceux qu\'affiche l\'app de cartes ; vérifiez-les là-bas.';

  @override
  String get familyOpensMaps => 'Ouvre votre app de cartes à proximité';

  @override
  String get familyToilets => 'Toilettes';

  @override
  String get familyChanging => 'Table à langer';

  @override
  String get familyNursing => 'Salle d\'allaitement';

  @override
  String get familyPharmacy => 'Pharmacie';

  @override
  String get familyPlayground => 'Aire de jeux';

  @override
  String get familyFood => 'Où manger en famille';

  @override
  String familyStroller(String name) {
    return 'Avec une poussette : demandez un itinéraire à $name. Elle signale une gare ou un trajet avec seulement des escaliers, et dit « inconnu » quand la source ne précise pas s\'il y a un ascenseur.';
  }

  @override
  String familyFares(String name) {
    return 'Les tarifs enfants et les âges de gratuité varient selon l\'opérateur. $name indique un tarif enfant comme estimation sauf si elle en montre la source.';
  }

  @override
  String get walletCancelBooking => 'Annuler la réservation';

  @override
  String get walletCancelTitle => 'Annuler cette réservation ?';

  @override
  String walletCancelRefund(String amount) {
    return 'La compagnie rembourse $amount.';
  }

  @override
  String get walletCancelNoRefund => 'Ce tarif n\'est pas remboursable.';

  @override
  String get walletCancelRefundUnknown =>
      'La compagnie n\'a pas indiqué le montant remboursé.';

  @override
  String get walletCancelToPayment =>
      'Le remboursement revient au moyen de paiement utilisé.';

  @override
  String get walletCancelToVoucher =>
      'Il arrive sous forme d\'avoir de la compagnie, pas d\'argent.';

  @override
  String get walletCancelCredits =>
      'La compagnie émet aussi un crédit pour un vol ultérieur.';

  @override
  String walletCancelUntil(String time) {
    return 'Ces conditions valent jusqu\'au $time.';
  }

  @override
  String get walletCancelTest =>
      'Réservation de test : personne n\'a payé, aucun argent ne bouge.';

  @override
  String get walletCancelKeep => 'Garder la réservation';

  @override
  String get walletCancelled => 'Réservation annulée.';

  @override
  String walletCancelledNote(String amount) {
    return 'Annulée auprès de la compagnie. Remboursement : $amount';
  }

  @override
  String get walletStatusCancelled => 'Annulée';

  @override
  String walletCancelledBanner(String date) {
    return 'Annulée auprès de la compagnie le $date.';
  }

  @override
  String get walletCancelNotYours =>
      'Cette réservation a été faite sur un autre téléphone. Annulez-la auprès de la compagnie avec la référence.';

  @override
  String get walletCancelRefused =>
      'La compagnie ne peut pas l\'annuler ici. Contactez-la avec la référence.';

  @override
  String get walletCancelExpired =>
      'Ces conditions ont expiré. Redemandez les conditions actuelles.';

  @override
  String get walletCancelOffline =>
      'Pas de réponse de la compagnie. Rien n\'a été annulé ; réessayez.';

  @override
  String get walletCancelUnconfirmed =>
      'La réponse s\'est perdue en route. Vérifiez vos e-mails avant de réessayer : la réservation est peut-être annulée.';

  @override
  String get walletCancelLimit =>
      'Ce téléphone a trop demandé aujourd\'hui. Réessayez demain.';

  @override
  String get walletCancelOff =>
      'L\'annulation dans TravelBuddy n\'est pas ouverte pour l\'instant. Contactez la compagnie avec la référence.';

  @override
  String get checkInTitle => 'Pointage d\'arrivée';

  @override
  String get checkInSubtitle =>
      'Si vous ne pointez pas à temps, une personne de confiance reçoit un e-mail';

  @override
  String get checkInIntro =>
      'Vous sortez seul ? Fixez une heure. Si vous n\'avez pas pointé peu après, votre contact reçoit un e-mail avec votre programme et, si vous le souhaitez, l\'endroit où vous étiez. Le serveur TravelBuddy l\'envoie, donc cela fonctionne même si votre téléphone est éteint ou perdu.';

  @override
  String get checkInOff =>
      'Les alertes de pointage ne sont pas encore activées. Quand elles le seront, vous pourrez en régler une ici.';

  @override
  String get checkInWho => 'Qui est prévenu';

  @override
  String get checkInYourName => 'Votre nom, tel qu\'il vous connaît';

  @override
  String get checkInContactName => 'Son nom';

  @override
  String get checkInContactEmail => 'Son e-mail';

  @override
  String get checkInNameInvalid => 'Lettres uniquement.';

  @override
  String get checkInEmailInvalid => 'Saisissez une adresse e-mail.';

  @override
  String get checkInAsk => 'Lui demander de confirmer';

  @override
  String checkInAsked(String contact) {
    return 'Nous avons envoyé un lien à $contact. Vous pourrez commencer dès que cette personne aura appuyé sur Confirmer.';
  }

  @override
  String get checkInRecheck => 'Vérifier à nouveau';

  @override
  String checkInConfirmed(String contact) {
    return '$contact a confirmé son adresse.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact a arrêté les e-mails de TravelBuddy. Choisissez quelqu\'un d\'autre.';
  }

  @override
  String get checkInWhen => 'Quand pointerez-vous ?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours h';
  }

  @override
  String get checkInPickTime => 'Choisir une heure';

  @override
  String checkInDueText(String time) {
    return 'Pointer avant $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Choisissez une heure entre 5 minutes et 24 heures à partir de maintenant.';

  @override
  String get checkInGrace => 'Envoyer l\'e-mail après';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'Si vous n\'avez pas pointé $minutes minutes après cette heure, $contact reçoit un e-mail.';
  }

  @override
  String get checkInPlan => 'Votre programme (facultatif)';

  @override
  String get checkInPlanHint => 'Où vous allez et comment vous rentrerez';

  @override
  String get checkInShare => 'Inclure ma position';

  @override
  String get checkInShareText =>
      'Envoyée seulement si vous manquez le pointage : votre dernière position connue, avec son heure et sa précision.';

  @override
  String get checkInStart => 'Lancer le pointage';

  @override
  String get checkInChannels => 'Comment la personne est prévenue';

  @override
  String checkInChannelEmail(String contact) {
    return 'E-mail à $contact';
  }

  @override
  String get checkInChannelEmailAny => 'E-mail';

  @override
  String get checkInChannelSms => 'SMS';

  @override
  String get checkInChannelApp => 'Notification dans son app TravelBuddy';

  @override
  String get checkInReady => 'Prêt';

  @override
  String get checkInNotAvailable => 'Pas encore disponible';

  @override
  String checkInSentAt(String time) {
    return 'Envoyé à $time';
  }

  @override
  String get checkInNotSent => 'Envoi impossible';

  @override
  String get checkInBy => 'Pointer avant';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'Encore $hours h $minutes min';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'Encore $minutes min';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Si vous n\'avez pas pointé, $contact reçoit un e-mail à $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'L\'heure de pointage est passée. Pointez maintenant, sinon $contact reçoit un e-mail à $time.';
  }

  @override
  String get checkInSafe => 'Tout va bien : terminer';

  @override
  String get checkInExtend => 'Ajouter 30 minutes';

  @override
  String get checkInEnded => 'Pointage terminé. Rien n\'a été envoyé.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Pointage terminé. Dites à $contact que tout va bien.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'Vous avez manqué le pointage. $contact a reçu un e-mail à $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'Vous avez manqué le pointage, mais l\'e-mail à $contact n\'a pas pu être envoyé. Si vous avez besoin d\'aide, appelez le numéro d\'urgence local.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'Le serveur a eu des nouvelles de ce téléphone pour la dernière fois à $time.';
  }

  @override
  String get checkInReminders =>
      'Ce téléphone vous le rappellera avant l\'heure.';

  @override
  String get checkInRemindersOff =>
      'Les notifications sont désactivées : ce téléphone ne vous le rappellera pas. Surveillez l\'heure.';

  @override
  String get checkInNoLocation =>
      'Votre position n\'a pas pu être lue ; elle n\'est pas incluse.';

  @override
  String get checkInReminderTitle => 'C\'est l\'heure de pointer';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Pointez avant $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Ouvrez TravelBuddy et appuyez sur Tout va bien, sinon $contact reçoit un e-mail à $time.';
  }

  @override
  String get checkInChannelName => 'Rappels de pointage';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact n\'a pas encore confirmé. Demandez-lui d\'ouvrir l\'e-mail et d\'appuyer sur Confirmer.';
  }

  @override
  String get checkInTroubleGone =>
      'Le serveur n\'a plus ce pointage. Il est terminé.';

  @override
  String get checkInTroubleLimit =>
      'Ce téléphone a atteint la limite du jour. Réessayez demain.';

  @override
  String get checkInTroubleOffline =>
      'Pas de connexion. Rien n\'a changé : réessayez une fois en ligne.';

  @override
  String get checkInTroubleBusy =>
      'Le serveur est occupé. Rien n\'a changé : réessayez dans un instant.';

  @override
  String get checkInTroubleRejected =>
      'Cela n\'a pas marché. Rien n\'a changé.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Votre pointage sera d\'abord terminé : $contact ne recevra pas d\'e-mail.';
  }

  @override
  String get privacyCheckIn =>
      'Pointage : pendant qu\'il est actif, votre nom, le nom et l\'e-mail de votre contact, votre programme et, si vous le souhaitez, votre position vont au serveur de TravelBuddy. Si vous le manquez, votre contact les reçoit dans un e-mail. Le serveur supprime le pointage à sa fin (un pointage manqué, un jour après) et oublie l\'adresse du contact après un an sans usage, ou aussitôt s\'il arrête les e-mails.';

  @override
  String get convContinueTitle => 'Reprendre là où vous en étiez';

  @override
  String convContinueLast(String said) {
    return 'Derniers mots : « $said »';
  }

  @override
  String get convContinue => 'Reprendre la conversation';

  @override
  String get convStartNew => 'Commencer une nouvelle conversation';

  @override
  String get convContinueNote =>
      'Une conversation peut être reprise jusqu\'à 2 heures après sa fin. La reprendre compte comme une des conversations du jour.';

  @override
  String get convNotContinued =>
      'La conversation précédente n\'a pas pu être reprise. Commencez-en une nouvelle.';

  @override
  String get stepperLess => 'retirer un';

  @override
  String get stepperMore => 'ajouter un';

  @override
  String get tripShareRow => 'Partager avec vos compagnons de voyage';

  @override
  String get tripShareRowNote =>
      'Ils voient le voyage sur leur téléphone et peuvent aussi le modifier';

  @override
  String tripSharedWith(String names) {
    return 'Partagé avec $names';
  }

  @override
  String get tripJoin => 'Rejoindre un voyage partagé';

  @override
  String get groupTitle => 'Partager ce voyage';

  @override
  String get groupIntro =>
      'Les personnes que vous invitez voient ce voyage sur leur téléphone et peuvent aussi le modifier. Les modifications parviennent à tous quand leur téléphone est connecté.';

  @override
  String get groupWhatShared => 'Ce qui est partagé';

  @override
  String get groupShared =>
      'Le titre, le lieu et les dates du voyage, son programme et son budget, les noms des voyageurs et les dépenses partagées.';

  @override
  String get groupNotShared =>
      'Jamais partagés : votre portefeuille, vos médicaments, les fiches enfants, les signalements d\'arrivée et les conversations avec Lina.';

  @override
  String get groupKeptBefore =>
      'La copie partagée reste sur le serveur de TravelBuddy jusqu\'à 30 jours après la fin du voyage (un an pour un voyage sans dates), ou jusqu\'à ce que tout le monde ait arrêté de partager.';

  @override
  String groupKept(String date) {
    return 'La copie partagée est supprimée du serveur de TravelBuddy le $date, ou dès que tout le monde a arrêté de partager.';
  }

  @override
  String get groupYourName => 'Votre nom, tel que les autres le verront';

  @override
  String get groupNameInvalid =>
      'Utilisez de 1 à 40 lettres, chiffres, espaces, points ou tirets.';

  @override
  String get groupShareButton => 'Partager ce voyage';

  @override
  String get groupInvite => 'Invitation';

  @override
  String groupInviteNote(String date) {
    return 'Envoyez-la seulement aux personnes que vous invitez : toute personne qui l\'a peut rejoindre jusqu\'au $date.';
  }

  @override
  String get groupInviteSend => 'Envoyer l\'invitation';

  @override
  String get groupInviteCopy => 'Copier';

  @override
  String get groupInviteCopied => 'Invitation copiée';

  @override
  String get groupInviteNew => 'Créer une nouvelle invitation';

  @override
  String get groupInviteNewNote =>
      'L\'invitation précédente ne fonctionne plus.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Rejoins mon voyage « $trip » dans TravelBuddy : dans l\'onglet Voyage, choisis « Rejoindre un voyage partagé » et colle cette invitation : $code';
  }

  @override
  String get groupMembers => 'Partagent ce voyage';

  @override
  String groupMe(String name) {
    return '$name (vous)';
  }

  @override
  String groupLeft(String names) {
    return 'Ont arrêté de partager : $names';
  }

  @override
  String get groupSyncNow => 'Synchroniser';

  @override
  String groupUpToDate(String time) {
    return 'À jour · synchronisé à $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications en attente d\'envoi',
      one: '1 modification en attente d\'envoi',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Pas de connexion. Vos modifications restent sur ce téléphone et sont envoyées dès qu\'il est reconnecté.';

  @override
  String groupLastChange(String who, String time) {
    return 'Dernière modification : $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Modifié sur deux téléphones';

  @override
  String groupConflictBody(String who) {
    return 'Modifié aussi par : $who. Choisissez la version que tout le monde garde.';
  }

  @override
  String get groupPartTrip => 'Titre, lieu et dates';

  @override
  String get groupPartPlan => 'Programme';

  @override
  String get groupPartBudget => 'Budget';

  @override
  String get groupPartCosts => 'Devise des dépenses';

  @override
  String get groupPartTraveler => 'Voyageur';

  @override
  String get groupPartExpense => 'Dépense';

  @override
  String groupMine(String value) {
    return 'La mienne : $value';
  }

  @override
  String groupTheirs(String value) {
    return 'L\'autre : $value';
  }

  @override
  String get groupDeleted => 'supprimé';

  @override
  String get groupKeepMine => 'Garder la mienne';

  @override
  String get groupUseTheirs => 'Prendre l\'autre';

  @override
  String get groupLeave => 'Arrêter de partager sur ce téléphone';

  @override
  String get groupLeaveTitle => 'Arrêter de partager ce voyage ?';

  @override
  String get groupLeaveBody =>
      'Vous ne recevrez plus les modifications des autres, et ils ne recevront plus les vôtres. Le voyage reste sur ce téléphone tel qu\'il est maintenant.';

  @override
  String get groupLeaveYes => 'Arrêter de partager';

  @override
  String get groupGone =>
      'Ce voyage n\'est plus partagé : les autres ont arrêté de partager, ou la copie partagée a été supprimée après le voyage. Votre copie reste sur ce téléphone.';

  @override
  String get groupOff =>
      'Le partage de voyages n\'est pas disponible pour le moment. Les voyages déjà partagés continuent de se synchroniser.';

  @override
  String get groupBusy =>
      'Le serveur de TravelBuddy est occupé. Réessayez dans une minute.';

  @override
  String get groupLimit =>
      'Ce téléphone a partagé ou rejoint autant de voyages qu\'il le peut aujourd\'hui. Réessayez demain.';

  @override
  String get groupInviteInvalid =>
      'Cette invitation ne fonctionne pas. Elle est peut-être mal saisie, remplacée par une plus récente ou vieille de plus de 7 jours. Demandez-en une nouvelle.';

  @override
  String get groupFull =>
      'Ce voyage est déjà partagé par 12 personnes, le maximum pour un voyage partagé.';

  @override
  String get groupTooLarge =>
      'Ce voyage est trop volumineux pour être partagé : son programme ou sa liste de dépenses est très long.';

  @override
  String get groupFailed => 'Cela n\'a pas fonctionné. Réessayez.';

  @override
  String get groupJoinIntro =>
      'Collez l\'invitation qu\'un compagnon de voyage vous a envoyée. Le voyage apparaît alors sur votre téléphone et les modifications parviennent à tous.';

  @override
  String get groupJoinCode => 'Invitation';

  @override
  String get groupJoinButton => 'Rejoindre le voyage';

  @override
  String get groupJoinBadCode =>
      'Ce n\'est pas une invitation TravelBuddy. Elle commence par TB1-.';

  @override
  String groupJoined(String trip) {
    return 'Vous avez rejoint « $trip ».';
  }

  @override
  String get privacySharedTrips =>
      'Voyages partagés : le titre, le lieu, les dates, le programme, le budget, les noms des voyageurs et les dépenses d\'un voyage partagé, ainsi que les noms des personnes qui le partagent, sont sur le serveur de TravelBuddy jusqu\'à 30 jours après la fin du voyage (un an pour un voyage sans dates), ou jusqu\'à ce que tout le monde ait arrêté de partager.';

  @override
  String get groupWhereTitle => 'Où est chacun';

  @override
  String get groupWhereRowNote =>
      'Montrez-vous où vous êtes et convenez d\'un point de rendez-vous';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes montrent où elles sont',
      one: '1 personne montre où elle est',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Point de rendez-vous';

  @override
  String get groupPointNone =>
      'Pas encore de point de rendez-vous. Fixez-en un là où vous êtes, pour que tout le monde le trouve.';

  @override
  String get groupPointSetHere => 'Fixer un point de rendez-vous ici';

  @override
  String get groupPointMoveHere => 'Le déplacer ici';

  @override
  String get groupPointClear => 'Effacer le point de rendez-vous';

  @override
  String groupPointAt(String time) {
    return 'Rendez-vous à $time';
  }

  @override
  String get groupPointNoTime => 'Pas d\'heure convenue';

  @override
  String groupPointBy(String name, String time) {
    return 'Fixé par $name à $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Fixé par vous à $time';
  }

  @override
  String get groupPointWalk => 'Y aller à pied';

  @override
  String get groupPointDialogTitle => 'Un point de rendez-vous là où vous êtes';

  @override
  String get groupPointHereNote =>
      'Le point est là où vous vous trouvez maintenant. Tous ceux qui partagent ce voyage le verront.';

  @override
  String get groupPointLabel => 'Comment l\'appeler';

  @override
  String get groupPointLabelHint => 'Par exemple : la porte est du marché';

  @override
  String get groupPointLabelInvalid =>
      'Donnez-lui un nom de 80 caractères au plus.';

  @override
  String get groupPointTime => 'Heure du rendez-vous (facultatif)';

  @override
  String get groupPointPickTime => 'Choisir une heure';

  @override
  String get groupPointRemoveTime => 'Retirer l\'heure';

  @override
  String get groupPointSave => 'Fixer le point de rendez-vous';

  @override
  String get groupEveryone => 'Tout le monde';

  @override
  String groupWalkToPoint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Environ $minutes min à pied jusqu\'au point de rendez-vous',
      one: 'Environ 1 min à pied jusqu\'au point de rendez-vous',
    );
    return '$_temp0';
  }

  @override
  String groupWalkFromYou(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Environ $minutes min à pied de vous',
      one: 'Environ 1 min à pied de vous',
    );
    return '$_temp0';
  }

  @override
  String groupAway(String distance) {
    return 'À $distance';
  }

  @override
  String get groupUpdatedNow => 'Mis à jour à l\'instant';

  @override
  String groupUpdatedAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Mis à jour il y a $minutes min',
      one: 'Mis à jour il y a 1 min',
    );
    return '$_temp0';
  }

  @override
  String groupLastSeen(String time) {
    return 'Vu pour la dernière fois à $time';
  }

  @override
  String get groupNotShowing => 'Ne montre pas où il ou elle est';

  @override
  String get groupYouNotShowing => 'Vous ne montrez pas où vous êtes';

  @override
  String groupOnMap(String name) {
    return 'Voir $name sur la carte';
  }

  @override
  String get groupWalkNote =>
      'Les temps de marche sont estimés d\'après la distance à vol d\'oiseau. L\'app de cartes montre le vrai trajet.';

  @override
  String get groupYourLocation => 'Votre position';

  @override
  String get groupShowIntro =>
      'Montrez aux autres où vous êtes, aussi longtemps que vous le choisissez. La position n\'est envoyée que lorsque TravelBuddy est ouverte sur votre téléphone, et s\'arrête d\'elle-même.';

  @override
  String groupShowHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
    );
    return '$_temp0';
  }

  @override
  String get groupShowButton => 'Montrer où je suis';

  @override
  String groupShowingUntil(String time) {
    return 'Les autres peuvent voir où vous êtes jusqu\'à $time.';
  }

  @override
  String get groupShowingNote =>
      'Envoyée tant que TravelBuddy est ouverte. Fermée, les autres voient quand vous avez été vu pour la dernière fois.';

  @override
  String get groupStopShowing => 'Ne plus montrer où je suis';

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
      'Où vous êtes, seulement pendant que vous le montrez à un voyage partagé : votre position va au serveur de TravelBuddy pour les personnes qui partagent ce voyage, et elle est supprimée à la fin de la durée choisie, quand vous arrêtez ou quand vous quittez le voyage. Un point de rendez-vous est supprimé 3 heures après son heure (un jour s\'il n\'en a pas).';

  @override
  String get voteTitle => 'Décisions du groupe';

  @override
  String get voteRowNote =>
      'Posez une question au groupe : chacun vote depuis son téléphone';

  @override
  String get voteNone =>
      'Pas encore de question pour le groupe. Posez-en une : chacun vote depuis son téléphone.';

  @override
  String get voteAsk => 'Demander au groupe';

  @override
  String get voteAskNew => 'Poser une autre question';

  @override
  String voteAskedBy(String name) {
    return 'Question de $name';
  }

  @override
  String get voteAskedByYou => 'Votre question';

  @override
  String voteClosesAt(String time) {
    return 'Fin du vote à $time';
  }

  @override
  String get voteOpenUntilCounted =>
      'Ouvert jusqu\'à ce que quelqu\'un compte les votes';

  @override
  String voteCountedBy(String name, String time) {
    return 'Compté par $name à $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Clos à $time';
  }

  @override
  String voteDecided(String option) {
    return 'Décidé : $option';
  }

  @override
  String voteTie(String options) {
    return 'Égalité : $options';
  }

  @override
  String get voteNoVotes => 'Personne n\'a voté';

  @override
  String voteProgress(int voted, int total) {
    return 'Votes : $voted sur $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Doivent encore voter : $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '1 vote',
      zero: 'Aucun vote',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Hors décompte · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name : $need';
  }

  @override
  String get voteYourChoice => 'Votre vote';

  @override
  String get voteWithdraw => 'Retirer mon vote';

  @override
  String get voteCount => 'Compter les votes maintenant';

  @override
  String get voteNeedsTitle => 'Besoins pour les choix du groupe';

  @override
  String get voteNeedsNote =>
      'Les personnes avec qui vous partagez ce voyage les voient. Une option indiquée comme ne leur convenant pas est exclue du décompte.';

  @override
  String get needStepFree => 'Accès sans marches';

  @override
  String get needVegetarian => 'Végétarien';

  @override
  String get needVegan => 'Végan';

  @override
  String get needHalal => 'Halal';

  @override
  String get needGlutenFree => 'Sans gluten';

  @override
  String get voteChanged =>
      'Le vote a changé pendant que vous le regardiez. Voici la dernière version.';

  @override
  String get voteStillOpen =>
      'La question de quelqu\'un d\'autre est encore ouverte. Comptez-la d\'abord, ou attendez qu\'elle se termine.';

  @override
  String get voteNewTitle => 'Demander au groupe';

  @override
  String get voteNewQuestion => 'Question';

  @override
  String get voteNewQuestionHint => 'Par exemple : où dîne-t-on ce soir ?';

  @override
  String get voteNewOptions => 'Options';

  @override
  String voteNewOption(int n) {
    return 'Option $n';
  }

  @override
  String get voteNewRemove => 'Retirer cette option';

  @override
  String get voteNewDoesNotSuit => 'Ne convient pas :';

  @override
  String get voteNewNeedQuestion =>
      'Écrivez la question, 120 caractères au plus.';

  @override
  String get voteNewNeedOptions =>
      'Écrivez au moins deux options différentes, de 80 caractères au plus chacune.';

  @override
  String get voteNewAdd => 'Ajouter une option';

  @override
  String get voteNewOpenFor => 'Fin du vote';

  @override
  String get voteForCounted => 'Au décompte';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Dans $minutes minutes',
      one: 'Dans 1 minute',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Dans $hours heures',
      one: 'Dans 1 heure',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'Envoyer au groupe';

  @override
  String get privacyGroupVote =>
      'Vos votes et vos besoins pour les choix du groupe, uniquement dans un voyage partagé : ils vont au serveur de TravelBuddy pour les personnes qui partagent ce voyage. Un vote est supprimé un jour après son décompte ; vos besoins, quand vous les changez, quand vous quittez le voyage ou avec le voyage.';

  @override
  String get tapAskGroup => 'Demander au groupe de voter';

  @override
  String get arrivalTitle => 'Arrivée';

  @override
  String get arrivalRowNote =>
      'Votre première nuit, numéros d\'urgence, argent. Fonctionne hors ligne.';

  @override
  String arrivalIn(String country) {
    return 'Arrivée : $country';
  }

  @override
  String get arrivalSaved =>
      'Tout ce qui figure ici est enregistré sur votre téléphone et fonctionne sans connexion.';

  @override
  String get arrivalStayTitle => 'Votre première nuit';

  @override
  String get arrivalStayNone =>
      'Aucune réservation pour votre première nuit dans le Portefeuille pour l\'instant. Ajoutez-la avant de partir, elle sera ici à l\'atterrissage.';

  @override
  String get arrivalStayAdd => 'Ajouter une réservation au Portefeuille';

  @override
  String get arrivalDirections => 'Itinéraire dans votre app de cartes';

  @override
  String arrivalFaresNone(String country) {
    return 'Les tarifs habituels des taxis et des transports en commun pour $country n\'ont pas encore été vérifiés ; aucun n\'est donc affiché.';
  }

  @override
  String get arrivalEmergencyTitle => 'Numéros d\'urgence';

  @override
  String get arrivalMoneyTitle => 'Argent et téléphone';

  @override
  String get arrivalCurrency => 'Monnaie locale';

  @override
  String get arrivalCallingCode => 'Indicatif téléphonique du pays';

  @override
  String arrivalFacts(String date) {
    return 'Monnaie et indicatif issus de sources publiques, au $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Où trouver des espèces et une carte SIM ou eSIM pour $country n\'a pas encore été vérifié.';
  }

  @override
  String get arrivalScamsTitle => 'Arnaques et coutumes';

  @override
  String arrivalScamsNone(String country) {
    return 'Les arnaques courantes et les coutumes locales pour $country n\'ont pas encore été vérifiées ; rien n\'est donc affiché plutôt que deviné.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy ne connaît pas encore le pays de ce voyage ; il n\'y a donc pas de fiche d\'arrivée.';

  @override
  String get sosTitle => 'Aide rapide';

  @override
  String get sosSetupTitle => 'SOS discret';

  @override
  String get sosHelpNote =>
      'Un moyen caché de partager où vous êtes, un faux appel, les numéros d\'urgence';

  @override
  String get sosIntro =>
      'Pour quand vous ne pouvez pas appeler ouvertement. L\'aide rapide partage où vous êtes avec votre contact de sécurité pendant un temps limité, peut afficher un faux appel entrant pour vous aider à partir et met les numéros d\'urgence à portée d\'un toucher. Elle ne fait aucun bruit et n\'appelle jamais personne d\'elle-même.';

  @override
  String get sosHowTitle => 'Ouvrir l\'aide rapide';

  @override
  String get sosHowIcon =>
      'Appuyez longuement sur l\'icône TravelBuddy de l\'écran d\'accueil, puis choisissez Aide rapide';

  @override
  String get sosHowHelp => 'Ou appuyez longuement sur Aide en bas de l\'app';

  @override
  String get sosWhoTitle => 'Qui est prévenu';

  @override
  String get sosNoContactSetup =>
      'Pas encore de contact de sécurité. Ajoutez-en un : il confirme son adresse e-mail une fois, puis reçoit un lien vers votre position si vous utilisez l\'aide rapide.';

  @override
  String get sosSetUp => 'Ajouter un contact de sécurité';

  @override
  String get sosShareOffSetup =>
      'Le partage par e-mail n\'est pas encore activé. En attendant, l\'aide rapide vous propose d\'envoyer votre position par message.';

  @override
  String get sosShareFor => 'Partager ma position pendant';

  @override
  String sosMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get sosCallerTitle => 'Faux appel de';

  @override
  String get sosCallerDefault => 'Maison';

  @override
  String get sosCallerHint => 'Le nom affiché par le faux appel';

  @override
  String get sosTryCall => 'Essayer le faux appel';

  @override
  String get sosTry => 'Essayer l\'aide rapide (rien n\'est envoyé)';

  @override
  String get sosFakeCall => 'Faux appel entrant';

  @override
  String get sosNeverDials =>
      'Rien ici n\'appelle personne de soi-même, et la page ne fait aucun bruit.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Partage de votre position avec $name dans $seconds s';
  }

  @override
  String get sosCancel => 'Annuler';

  @override
  String get sosCancelled => 'Annulé. Rien n\'a été envoyé.';

  @override
  String get sosStarting => 'Partage de votre position…';

  @override
  String sosSharing(String name, String time) {
    return 'Votre position est partagée avec $name jusqu\'à $time';
  }

  @override
  String sosSent(String name, String time) {
    return '$name a reçu un lien par e-mail à $time.';
  }

  @override
  String sosNotSent(String name) {
    return 'L\'e-mail à $name n\'a pas pu être envoyé. Envoyez aussi votre position par message.';
  }

  @override
  String get sosStop => 'Arrêter le partage';

  @override
  String get sosEnded => 'Partage arrêté. Plus rien n\'est envoyé.';

  @override
  String get sosQueued =>
      'Pas de connexion. Votre position sera partagée dès qu\'il y en aura une, tant que TravelBuddy est ouverte.';

  @override
  String get sosNoContact =>
      'Aucun contact de sécurité n\'est défini : votre position ne peut pas être partagée par e-mail.';

  @override
  String sosNotConfirmed(String name) {
    return '$name n\'a pas encore confirmé son adresse e-mail : rien ne peut lui être envoyé.';
  }

  @override
  String get sosShareOff => 'Le partage par e-mail n\'est pas encore activé.';

  @override
  String get sosShareFailed => 'Le partage n\'a pas fonctionné cette fois.';

  @override
  String get sosMessageNote =>
      'Vous pouvez envoyer votre position vous-même, depuis votre app de messagerie.';

  @override
  String get sosSendMessage => 'Envoyer ma position par message';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'J\'ai besoin d\'aide. Je suis ici : $link (à $time, précision d\'environ $meters m).';
  }

  @override
  String get sosMessageNoPlace =>
      'J\'ai besoin d\'aide. Mon téléphone n\'a pas trouvé où je suis.';

  @override
  String get sosTrialNote =>
      'Un essai : rien n\'est envoyé à personne. Voici à quoi ressemble l\'aide rapide.';

  @override
  String get fakeIncoming => 'Appel entrant';

  @override
  String get fakeAccept => 'Accepter';

  @override
  String get fakeDecline => 'Refuser';

  @override
  String get fakeEnd => 'Raccrocher';

  @override
  String get privacySos =>
      'L\'aide rapide, seulement quand vous l\'utilisez : votre position va au serveur de TravelBuddy et votre contact de sécurité reçoit un e-mail avec un lien vers elle, mise à jour tant que l\'app est ouverte, jusqu\'à l\'heure choisie. Ensuite, elle est supprimée.';
}
