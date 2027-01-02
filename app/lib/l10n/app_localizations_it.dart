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

  @override
  String get welcomeHeadline => 'Il tuo amico del posto, ovunque tu vada';

  @override
  String get welcomeStart => 'Inizia un viaggio';

  @override
  String get welcomeLater => 'Prima dai un’occhiata';

  @override
  String get tripEmptyTitle => 'Ancora nessun viaggio';

  @override
  String get tripEmptyBody =>
      'Di’ a TravelBuddy dove vai. Non serve la tua posizione.';

  @override
  String get tripNew => 'Nuovo viaggio';

  @override
  String get tripEdit => 'Modifica viaggio';

  @override
  String get tripDestination => 'Destinazione';

  @override
  String get tripDestinationPick => 'Scegli un paese o territorio';

  @override
  String get tripPlace => 'Primo luogo in cui sarai';

  @override
  String get tripPlaceHint =>
      'Una città, zona o indirizzo, per esempio Asakusa';

  @override
  String get tripDates => 'Date del viaggio';

  @override
  String get tripDatesNotSet => 'Date non ancora impostate';

  @override
  String tripDatesRange(String start, String end) {
    return 'dal $start al $end';
  }

  @override
  String get tripChooseDates => 'Scegli le date';

  @override
  String get tripClearDates => 'Cancella le date';

  @override
  String get tripTravelers => 'Chi viaggia';

  @override
  String get tripReplyLanguage => 'La guida ti parla in';

  @override
  String get tripLocalLanguage => 'Interpreta con la gente del posto in';

  @override
  String get languageSameAsApp => 'Come l’app';

  @override
  String get tripSave => 'Salva viaggio';

  @override
  String get tripDelete => 'Elimina viaggio';

  @override
  String tripDeleteConfirm(String title) {
    return 'Eliminare $title? I viaggiatori restano salvati.';
  }

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionDelete => 'Elimina';

  @override
  String get actionSave => 'Salva';

  @override
  String get tripActive => 'Viaggio in corso';

  @override
  String get tripMakeActive => 'Rendilo il viaggio in corso';

  @override
  String get tripOtherTrips => 'Altri viaggi';

  @override
  String get tripNeedsDestination => 'Scegli prima una destinazione.';

  @override
  String tripOverlapWarning(String title) {
    return 'Queste date si sovrappongono a $title. Controlla di aver aperto il viaggio giusto.';
  }

  @override
  String get tripDataRecovered =>
      'Alcuni viaggi salvati non sono stati letti e sono stati messi da parte su questo telefono. Controlla i tuoi viaggi e aggiungi quelli mancanti.';

  @override
  String get travelerAdd => 'Aggiungi un viaggiatore';

  @override
  String get travelerName => 'Nome';

  @override
  String get travelerLabel => 'Etichetta (facoltativa)';

  @override
  String get travelerLabelHint => 'Per esempio Mamma, o un cognome';

  @override
  String travelerDuplicate(String name) {
    return 'C’è già una persona salvata come $name. Aggiungi un’etichetta così i biglietti non si confonderanno mai.';
  }

  @override
  String get travelerStepFree => 'Ha bisogno di percorsi senza gradini';

  @override
  String get travelerYou => 'Tu';

  @override
  String companionActiveTrip(String title) {
    return 'Viaggio in corso: $title';
  }

  @override
  String get companionNoTrip =>
      'Nessun viaggio in corso. Scegline o iniziane uno in Viaggio.';

  @override
  String get factLive => 'In tempo reale';

  @override
  String get factScheduled => 'Da orario';

  @override
  String get factCached => 'Ultimo dato';

  @override
  String get factEstimated => 'Stima';

  @override
  String get factUnknown => 'Sconosciuto';

  @override
  String factCheckedAt(String time) {
    return 'verificato alle $time';
  }

  @override
  String factSource(String name) {
    return 'Fonte: $name';
  }

  @override
  String get factLiveUnavailable => 'Stato in tempo reale non disponibile';

  @override
  String get medTitle => 'Promemoria dei farmaci';

  @override
  String get medSubtitle =>
      'Il tuo orario, ricordato puntualmente, anche offline';

  @override
  String get medNotAdvice =>
      'I promemoria seguono l’orario che inserisci. TravelBuddy non dà consigli medici. Chiedi a un medico o farmacista prima di cambiare un orario.';

  @override
  String get medAdd => 'Aggiungi un promemoria';

  @override
  String get medEmpty => 'Ancora nessun promemoria dei farmaci.';

  @override
  String get medLabel => 'Nome del farmaco, esattamente come sulla confezione';

  @override
  String get medInstructions => 'Istruzioni del medico o del farmacista';

  @override
  String get medInstructionsHint =>
      'Salvate esattamente come le scrivi; l’app non le modifica mai';

  @override
  String get medTimes => 'Orari';

  @override
  String get medAddTime => 'Aggiungi un orario';

  @override
  String get medZone => 'Fuso orario di questi orari';

  @override
  String get medZoneInvalid => 'Scegli un fuso orario dall’elenco.';

  @override
  String get medUsePhoneZone => 'Usa il fuso orario di questo telefono';

  @override
  String get medNeedTime => 'Aggiungi almeno un orario.';

  @override
  String get medNeedLabel => 'Inserisci il nome del farmaco.';

  @override
  String medSimilar(String label) {
    return 'Sembra simile a $label, già salvato. Controlla entrambi prima di confermare.';
  }

  @override
  String get medReplacement => 'Usa un orario diverso durante il viaggio';

  @override
  String get medReplacementHint =>
      'Solo se il medico o il farmacista te ne ha dato uno per questo viaggio.';

  @override
  String get medReview => 'Controlla e conferma';

  @override
  String get medReviewIntro =>
      'Rileggi con attenzione. I promemoria partono solo dopo la conferma.';

  @override
  String get medConfirm => 'Conferma e attiva i promemoria';

  @override
  String get medChange => 'Modifica';

  @override
  String get medDraft => 'Non confermato: nessun promemoria';

  @override
  String get medOn => 'Promemoria attivi';

  @override
  String get medTripScheduleActive => 'Si usa l’orario di viaggio';

  @override
  String get medToday => 'Ultime e prossime 24 ore';

  @override
  String medPreview(String time, String place) {
    return 'Cioè le $time a $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'Cioè le $time del giorno dopo a $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'Cioè le $time del giorno prima a $place';
  }

  @override
  String get medStatusUpcoming => 'In arrivo';

  @override
  String get medStatusDue => 'Da prendere ora';

  @override
  String get medStatusSnoozed => 'Posticipato';

  @override
  String get medStatusTaken => 'Preso';

  @override
  String get medStatusDismissed => 'Chiuso, non segnato come preso';

  @override
  String get medStatusMissed =>
      'Saltato. Controlla il tuo piano o chiedi a un professionista prima di prendere una dose in ritardo.';

  @override
  String get medTaken => 'Preso';

  @override
  String get medSnooze => 'Posticipa di 10 min';

  @override
  String get medDismiss => 'Chiudi';

  @override
  String get medShowNames => 'Mostra il nome dei farmaci nelle notifiche';

  @override
  String get medShowNamesHint =>
      'Se disattivato, la schermata di blocco dice solo che è l’ora della tua routine.';

  @override
  String get medClockChange => 'Spostato da un cambio d’ora';

  @override
  String get medDelete => 'Elimina promemoria';

  @override
  String medDeleteConfirm(String label) {
    return 'Eliminare $label e la sua cronologia?';
  }

  @override
  String get notifGenericTitle => 'Promemoria della routine';

  @override
  String get notifGenericBody => 'È l’ora della tua routine.';

  @override
  String notifNamedTitle(String label) {
    return 'È l’ora di $label';
  }

  @override
  String get medDeliveryOff =>
      'Le notifiche di TravelBuddy sono disattivate, quindi i promemoria compaiono solo nell’app. Puoi consentirle nelle impostazioni del telefono.';

  @override
  String get medDeliveryLate =>
      'Questo telefono può consegnare i promemoria con qualche minuto di ritardo. Consenti sveglie e promemoria a TravelBuddy nelle impostazioni del telefono per riceverli puntuali.';

  @override
  String get medDeliveryNotAsked =>
      'I promemoria chiederanno il permesso di inviare notifiche quando confermi un piano.';

  @override
  String get medRecovered =>
      'Alcuni promemoria salvati non si potevano leggere e sono stati messi da parte su questo telefono. Controlla l’elenco e aggiungi quelli mancanti.';

  @override
  String get medNextDoses => 'Prossime dosi dopo la conferma';

  @override
  String medLastTaken(String when) {
    return 'Ultima volta segnato come preso: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'Hai segnato una dose come presa il $when. Controlla il piano del medico o del farmacista prima di prendere la prima dose di questo orario.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'I promemoria del telefono sono impostati fino al $date. Aprendo TravelBuddy prima, vengono impostati i successivi.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Confermato: i promemoria compaiono solo nell’app';

  @override
  String get setAsideDelete => 'Elimina la copia messa da parte';

  @override
  String get saveFailed => 'Impossibile salvare. Riprova.';

  @override
  String get childCardLost => 'Mi sono perso. Per favore, aiutami.';

  @override
  String childCardName(String name) {
    return 'Mi chiamo $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Età: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Allergie e note mediche: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Per favore, chiama i miei genitori: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Alloggiamo presso: $stay';
  }

  @override
  String get childCardsTitle => 'Schede bambino';

  @override
  String get childCardsSubtitle =>
      'Una scheda nella lingua locale per un bambino smarrito. Funziona offline.';

  @override
  String get childCardAdd => 'Aggiungi un bambino';

  @override
  String get childCardEditTitle => 'Scheda bambino';

  @override
  String get childCardFieldName => 'Nome del bambino';

  @override
  String get childCardFieldAge => 'Età (facoltativa)';

  @override
  String get childCardFieldNotes => 'Allergie e note mediche (facoltative)';

  @override
  String get childCardFieldPhone => 'Numero di telefono di un genitore';

  @override
  String get childCardFieldStay => 'Dove alloggiate (facoltativo)';

  @override
  String get childCardPhotoTake => 'Scatta una foto';

  @override
  String get childCardPhotoChoose => 'Scegli una foto';

  @override
  String get childCardPhotoRemove => 'Rimuovi la foto';

  @override
  String get childCardShare => 'Condividi o stampa';

  @override
  String get childCardNoTrip =>
      'Scegli un viaggio attivo per mostrare questa scheda anche nella lingua locale.';

  @override
  String childCardNoLocal(String language) {
    return 'La scheda non è ancora disponibile in $language, quindi è mostrata in inglese.';
  }

  @override
  String get childCardNeedName => 'Inserisci il nome del bambino.';

  @override
  String get childCardNeedPhone =>
      'Inserisci un numero di telefono da chiamare.';

  @override
  String get childCardAgeInvalid => 'Inserisci un\'età da 0 a 17.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'Eliminare la scheda di $name? Anche la foto verrà eliminata.';
  }

  @override
  String get childCardPrivacy =>
      'Salvata su questo telefono. TravelBuddy non la invia da nessuna parte se non la condividi, ma il backup del telefono potrebbe includerla.';

  @override
  String get childCardEmpty => 'Nessuna scheda bambino.';

  @override
  String get childCardEdit => 'Modifica scheda';

  @override
  String get childCardRecovered =>
      'Alcune schede bambino salvate non sono state lette e sono state messe da parte su questo telefono. Controlla l\'elenco e aggiungi quelle mancanti.';

  @override
  String get childCardShareFailed =>
      'Impossibile condividere la scheda. Riprova.';

  @override
  String get childCardNoLocalKnown =>
      'Non è nota una lingua locale per questa destinazione, quindi la scheda è mostrata in inglese.';

  @override
  String get navToday => 'Oggi';

  @override
  String get navTrips => 'Viaggi';

  @override
  String navTalk(String name) {
    return 'Conosci $name';
  }

  @override
  String get aiGuideLabel => 'Guida IA';

  @override
  String get todayNoTrip => 'Dove andiamo?';

  @override
  String get todayStartTrip => 'Inizia un viaggio';

  @override
  String get todaySeeTrip => 'Vedi il mio viaggio';

  @override
  String guideGreeting(String name) {
    return 'Ciao! Sono $name, la tua guida IA. Ti aiuterò a orientarti, a parlare con le persone e a viaggiare in sicurezza.';
  }

  @override
  String get guideHear => 'Ascolta la tua guida';

  @override
  String get guideStop => 'Ferma';

  @override
  String get guidePreviewNote =>
      'Anteprima: il volto della tua guida IA con la voce del tuo telefono. La conversazione arriverà più avanti.';

  @override
  String get guideVoiceFallback =>
      'Il tuo telefono non ha ancora una voce per questa lingua, quindi la guida parla in inglese.';

  @override
  String get todayPickTrip => 'In quale viaggio siamo?';

  @override
  String get todayChooseTrip => 'Scegli un viaggio';

  @override
  String get guideNoVoice =>
      'Su questo telefono non è installata alcuna voce, quindi la guida mostra le sue parole solo come sottotitoli.';

  @override
  String get childCardDeleteWaiting =>
      'La foto è ancora in fase di salvataggio, quindi la scheda non è stata eliminata. Riprova Elimina tra un momento.';

  @override
  String linaAndYou(String name) {
    return '$name e te';
  }

  @override
  String get linaAndYouHint => 'Il suo nome, come ti chiama e cosa ricorda';

  @override
  String get guideNotPerson => 'La tua guida IA, non una persona';

  @override
  String get guideNameLabel => 'Il suo nome';

  @override
  String guideNameHint(String name) {
    return 'Lascia vuoto per usare $name.';
  }

  @override
  String get callMeLabel => 'Come ti chiama';

  @override
  String get callMeNotSet => 'Non impostato';

  @override
  String get callMeHint =>
      'Salvato su questo telefono. Il backup del tuo telefono potrebbe includerlo.';

  @override
  String get toneLabel => 'Come parla';

  @override
  String get toneFriendly => 'Cordiale';

  @override
  String get toneProfessional => 'Professionale';

  @override
  String get tonePlayful => 'Giocosa';

  @override
  String toneNote(String name) {
    return '$name lo userà quando potrà parlare con te.';
  }

  @override
  String memoriesTitle(String name) {
    return 'Cosa ricorda $name';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Salvato su questo telefono; il backup del telefono può includerlo. Mentre parli con $name, lei lo legge quando serve e va a Gemini di Google con la conversazione. Elimina ciò che vuoi in qualsiasi momento.';
  }

  @override
  String get memoriesEmpty =>
      'Ancora niente. Aggiungi cose da tenere a mente, come un\'allergia o il tuo piatto preferito.';

  @override
  String get memoryAdd => 'Aggiungi qualcosa';

  @override
  String get memoryAddHint => 'Ad esempio: sono allergico alla frutta a guscio';

  @override
  String get memoryForget => 'Dimentica';

  @override
  String get memoriesForgetAll => 'Dimentica tutto';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'Vuoi che $name dimentichi tutto ciò che ricorda? L\'azione non si può annullare.';
  }

  @override
  String get memoryForgotten => 'Dimenticato';

  @override
  String get actionUndo => 'Annulla';

  @override
  String memoriesFull(String name) {
    return '$name ricorda fino a 50 cose. Eliminane una per aggiungerne un\'altra.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Ciao, $you! Sono $name, la tua guida IA. Ti aiuterò a orientarti, a parlare con le persone e a viaggiare in sicurezza.';
  }

  @override
  String guideRecovered(String name) {
    return 'Parte di ciò che $name ricordava non era leggibile ed è stata messa da parte su questo telefono. Controlla l\'elenco e aggiungi ciò che manca.';
  }

  @override
  String get undoChangedSince =>
      'Nel frattempo è cambiato, quindi non si può annullare.';

  @override
  String helpEmergencyIn(String country) {
    return 'Emergenza in $country';
  }

  @override
  String get helpNoTrip =>
      'Aggiungi un viaggio con la sua destinazione per vedere qui i numeri di emergenza di quel paese. Quelli di qualsiasi paese sono a un tocco, più in basso.';

  @override
  String get helpAllCountries => 'Numeri di emergenza di qualsiasi paese';

  @override
  String get helpDialerNote =>
      'Un pulsante apre il tastierino del telefono con il numero già inserito; sei tu a chiamare. Funziona offline.';

  @override
  String helpCannotCall(String number) {
    return 'Questo dispositivo non può aprire una chiamata. Componi il $number da un telefono.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Anche: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'Prova il volto video di $name (test)';
  }

  @override
  String get faceTestTitle => 'Volto video (test)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'Un test di un volto realistico che parla con la voce dal vivo di $name. Usa internet e una sessione dura al massimo $minutes minuti.';
  }

  @override
  String get faceTestStart => 'Avvia';

  @override
  String faceTestSayHello(String name) {
    return 'Chiedi a $name di salutare';
  }

  @override
  String get faceTestHelloPrompt =>
      'Salutami con calore in una o due frasi brevi e dimmi in cosa puoi aiutarmi durante il viaggio.';

  @override
  String get faceTestConnecting => 'Connessione…';

  @override
  String get faceTestEnded => 'La sessione è terminata.';

  @override
  String get faceTestUnavailable =>
      'Il volto video non è disponibile al momento. Riprova più tardi.';

  @override
  String get faceTestLimit =>
      'Le sessioni di volto video di oggi sono esaurite. Riprova domani.';

  @override
  String get faceTestOffline =>
      'Nessuna connessione. Controlla internet e riprova.';

  @override
  String guideVoiceNote(String name) {
    return 'Online, $name parla con una voce IA naturale, altrimenti con la voce del tuo telefono.';
  }

  @override
  String convTalk(String name) {
    return 'Parla con $name';
  }

  @override
  String get convStart => 'Inizia a parlare';

  @override
  String get convEnd => 'Termina la conversazione';

  @override
  String get convConnecting => 'Connessione…';

  @override
  String get convListening => 'Ti ascolto… parla quando vuoi.';

  @override
  String convSpeaking(String name) {
    return '$name sta parlando…';
  }

  @override
  String get convInterrupt => 'Interrompi';

  @override
  String get convEnded => 'La conversazione è terminata.';

  @override
  String convUnavailable(String name) {
    return 'Al momento non è possibile parlare con $name. Riprova più tardi.';
  }

  @override
  String get convLimit =>
      'Le conversazioni di oggi sono esaurite. Riprova domani.';

  @override
  String convMicDenied(String name) {
    return 'Il microfono è disattivato per TravelBuddy. Puoi scrivere a $name oppure consentire il microfono nelle impostazioni del telefono.';
  }

  @override
  String convTypeHint(String name) {
    return 'Scrivi a $name';
  }

  @override
  String get convSend => 'Invia';

  @override
  String get convYou => 'Tu';

  @override
  String convPrivacy(String name) {
    return '$name è un\'IA. Ciò che dici va a Gemini di Google per ricevere una risposta; il server di TravelBuddy non lo riceve.';
  }

  @override
  String get walletIntro =>
      'Biglietti, pass e prenotazioni, conservati su questo telefono. Si aprono senza internet.';

  @override
  String get walletAdd => 'Aggiungi un biglietto o un pass';

  @override
  String get walletEmpty =>
      'Ancora niente. Aggiungi la foto di un biglietto, un pass o una prenotazione per averlo con te.';

  @override
  String get walletSectionReady => 'Pronti all\'uso';

  @override
  String get walletSectionUpcoming => 'In arrivo';

  @override
  String get walletSectionPast => 'Usati o scaduti';

  @override
  String get walletKindTicket => 'Biglietto';

  @override
  String get walletKindPass => 'Pass';

  @override
  String get walletKindBooking => 'Prenotazione';

  @override
  String get walletKindDocument => 'Documento';

  @override
  String get walletStatusValid => 'Valido';

  @override
  String get walletStatusUpcoming => 'Non ancora valido';

  @override
  String get walletStatusExpired => 'Scaduto';

  @override
  String get walletStatusUsed => 'Usato';

  @override
  String walletExpiredBanner(String date) {
    return 'Scaduto il $date. Non è più valido.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Valido dal $date.';
  }

  @override
  String get walletUsedBanner => 'L\'hai segnato come usato.';

  @override
  String get walletMarkUsed => 'Segna come usato';

  @override
  String get walletMarkNotUsed => 'Segna come non usato';

  @override
  String get walletEdit => 'Modifica';

  @override
  String get walletEditTitle => 'Biglietto o pass';

  @override
  String get walletFieldKind => 'Che cos\'è';

  @override
  String get walletFieldTitle => 'Nome';

  @override
  String get walletFieldTitleHint => 'Per esempio: treno da Tokyo a Kyoto';

  @override
  String get walletFieldHolder => 'Per chi è';

  @override
  String get walletFieldHolderHint => 'Lascia vuoto se è tuo';

  @override
  String get walletFieldNotes => 'Codice di prenotazione, posto, note';

  @override
  String get walletDates => 'Date di utilizzo';

  @override
  String get walletDatesNone => 'Nessuna data';

  @override
  String get walletDatesChoose => 'Scegli le date';

  @override
  String get walletDatesClear => 'Cancella le date';

  @override
  String get walletNeedTitle => 'Dagli un nome.';

  @override
  String get walletPrivacy =>
      'Resta solo su questo telefono. La foto è conservata esattamente come è stata scattata.';

  @override
  String walletDeleteConfirm(String title) {
    return 'Eliminare $title e la sua foto?';
  }

  @override
  String get walletRecovered =>
      'Alcuni elementi salvati del portafoglio non sono stati letti e sono stati messi da parte su questo telefono. Controlla l\'elenco e aggiungi quelli mancanti.';

  @override
  String get walletNoPhoto => 'Nessuna foto';

  @override
  String get walletPhotoHint =>
      'Allarga con due dita per ingrandire. Se un lettore non riesce a leggerlo, aumenta la luminosità dello schermo.';

  @override
  String get walletDeleteWaiting =>
      'La foto è ancora in salvataggio, quindi l\'elemento non è stato eliminato. Riprova tra un momento.';

  @override
  String walletForHolder(String name) {
    return 'Per $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'Dal $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'Fino al $date';
  }

  @override
  String interpIntro(String name) {
    return 'Parlate a turno, una frase alla volta. $name dice ciascuna nell\'altra lingua, ad alta voce e sullo schermo.';
  }

  @override
  String get interpYouSpeak => 'Tu parli';

  @override
  String get interpTheySpeak => 'L\'altra persona parla';

  @override
  String get interpChoose => 'Scegli una lingua';

  @override
  String get interpSwap => 'Scambia le lingue';

  @override
  String get interpSame => 'Scegli due lingue diverse.';

  @override
  String get interpStart => 'Inizia a interpretare';

  @override
  String get interpHeard => 'Sentito';

  @override
  String get interpTranslation => 'Traduzione';

  @override
  String get interpTypeHint => 'Scrivi per tradurre';

  @override
  String interpPrivacy(String name) {
    return '$name è un\'IA e può sbagliare: per questioni mediche, legali o di sicurezza, verifica con un professionista. Ciò che viene detto va a Gemini di Google per essere tradotto; il server di TravelBuddy non lo riceve.';
  }

  @override
  String get tripFindFlights => 'Cerca voli';

  @override
  String get tripFindStays => 'Cerca alloggi';

  @override
  String get tripHandoffNote =>
      'Apre il sito del fornitore. Prezzi, prenotazione e pagamento sono suoi; TravelBuddy non fa parte della prenotazione.';

  @override
  String get tripHandoffFailed => 'Impossibile aprire il sito. Riprova.';

  @override
  String get budgetTitle => 'Budget del viaggio';

  @override
  String get budgetOpen => 'Budget';

  @override
  String budgetCardTotal(String amount) {
    return 'Budget: $amount';
  }

  @override
  String get budgetCardNoDates =>
      'Budget impostato: aggiungi le date per il totale';

  @override
  String get budgetIntro =>
      'Le tue stime, in una sola valuta. TravelBuddy le somma esattamente; i prezzi sui siti di prenotazione possono variare.';

  @override
  String get budgetCurrency => 'Valuta';

  @override
  String get budgetFlights => 'Voli, a persona';

  @override
  String get budgetStay => 'Alloggio, a notte';

  @override
  String get budgetTransport => 'Trasporti locali, a persona al giorno';

  @override
  String get budgetFood => 'Cibo, a persona al giorno';

  @override
  String get budgetActivities => 'Attività e biglietti, in totale';

  @override
  String budgetMargin(int percent) {
    return 'Margine per gli imprevisti: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti',
      one: '1 notte',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Subtotale';

  @override
  String budgetMarginLine(int percent) {
    return 'Margine $percent%';
  }

  @override
  String get budgetTotal => 'Totale';

  @override
  String get budgetNeedDates =>
      'Aggiungi le date del viaggio per contare notti e giorni.';

  @override
  String get budgetRemove => 'Rimuovi budget';

  @override
  String get budgetBadAmount => 'Usa numeri interi fino a 100.000.000.';

  @override
  String get convTapToTalk => 'Tocca per parlare';

  @override
  String get convTapToTalkHint =>
      'Per i luoghi rumorosi: il microfono registra solo tra «Parla» e «Fatto».';

  @override
  String get convSpeak => 'Parla';

  @override
  String get convDone => 'Fatto';

  @override
  String get convTapToSpeakStatus => 'Tocca «Parla» quando sei pronto.';

  @override
  String get interpShowCard => 'Mostra a schermo intero';

  @override
  String get privacyTitle => 'I tuoi dati e la tua privacy';

  @override
  String get privacySubtitle =>
      'Cosa resta su questo telefono, cosa ne esce e come eliminarlo';

  @override
  String get privacyOnPhone => 'Conservato solo su questo telefono';

  @override
  String privacyMemories(String name) {
    return 'Cosa ricorda $name';
  }

  @override
  String get privacyLeaves => 'Cosa esce dal tuo telefono, solo quando lo usi';

  @override
  String privacyLina(String name) {
    return 'Parlare con $name e l\'Interprete: ciò che dici va a Gemini di Google per ricevere risposta o traduzione, insieme a ciò che $name legge dall\'app per risponderti, come un viaggio, un biglietto, un farmaco o ciò che ricorda. Il server di TravelBuddy non lo riceve.';
  }

  @override
  String privacyFace(String name) {
    return 'Il volto video di $name: solo la voce di $name va a Simli, che ne muove il volto. La tua voce no.';
  }

  @override
  String get privacyServer =>
      'Il server di TravelBuddy: un codice di installazione casuale, per contare l\'uso giornaliero. Nessun nome, viaggio o parola.';

  @override
  String get privacyBooking =>
      'Cerca voli e Cerca alloggi: ciò che cerchi (luoghi, date, numero di viaggiatori) passa dal server di TravelBuddy al fornitore di viaggi, Duffel; un link di prenotazione lo invia direttamente a quel sito quando lo tocchi. Quando prenoti nell\'app, nomi, date di nascita, email e telefono dei viaggiatori seguono la stessa strada verso Duffel e la compagnia aerea o l\'hotel. Il nostro server non ne conserva nulla.';

  @override
  String get privacyNoTracking =>
      'Niente pubblicità, niente tracciamento, niente analisi.';

  @override
  String get privacyPermissions => 'Autorizzazioni';

  @override
  String get privacyPermissionsText =>
      'Microfono, fotocamera, foto e notifiche vengono richiesti quando servono la prima volta. Puoi cambiarli in qualsiasi momento.';

  @override
  String get privacyOpenSettings => 'Apri le impostazioni del telefono';

  @override
  String get privacyDelete => 'Elimina tutto';

  @override
  String get privacyDeleteText =>
      'Elimina tutto ciò che è elencato sotto «Conservato solo su questo telefono», con foto, promemoria e copie di backup. Le impostazioni restano.';

  @override
  String get privacyDeleteConfirm =>
      'Eliminare tutto da questo telefono? Non si può annullare.';

  @override
  String get privacyDeleted => 'Tutto è stato eliminato.';

  @override
  String get rideTitle => 'Registro corse';

  @override
  String get rideSubtitle =>
      'Prima di un taxi o di un\'auto NCC: foto e targa, pronte da condividere.';

  @override
  String get rideAdd => 'Registra una corsa';

  @override
  String get rideEmpty =>
      'Nessuna corsa registrata. Prima di salire, fotografa l\'auto e annota la targa.';

  @override
  String get ridePlate => 'Targa';

  @override
  String get rideCar => 'Auto: colore, modello, compagnia';

  @override
  String get rideDriver => 'Nome dell\'autista, se indicato';

  @override
  String get rideNeedPlate => 'Inserisci la targa.';

  @override
  String get rideShare => 'Condividi con qualcuno';

  @override
  String rideShareText(String time, String plate) {
    return 'Corsa alle $time: targa $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Auto: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Autista: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Conservato su questo telefono per $days giorni, poi eliminato. Condiviso solo quando tocchi Condividi.';
  }

  @override
  String get rideDeleteConfirm => 'Eliminare questa corsa e la sua foto?';

  @override
  String get meetTitle => 'Punto d\'incontro';

  @override
  String get meetHint =>
      'In un luogo affollato, scegli dove ritrovarvi se vi separate. Ogni scheda bambino lo mostra fino alla fine.';

  @override
  String get meetSet => 'Imposta un punto d\'incontro';

  @override
  String get meetChange => 'Cambia';

  @override
  String get meetRemove => 'Rimuovi';

  @override
  String get meetPlace => 'Dove ritrovarsi';

  @override
  String get meetPlaceHint =>
      'Per esempio: sotto il grande orologio dell\'atrio principale';

  @override
  String get meetNote => 'Come trovarlo (facoltativo)';

  @override
  String get meetUntil => 'Mostrato fino a';

  @override
  String get meetUntil2h => 'Tra 2 ore';

  @override
  String get meetUntil4h => 'Tra 4 ore';

  @override
  String get meetUntilToday => 'La fine di oggi';

  @override
  String get meetUntilTomorrow => 'La fine di domani';

  @override
  String get meetNeedPlace => 'Indica dove ritrovarvi.';

  @override
  String meetActive(String time) {
    return 'Fino alle $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Punto d\'incontro: $place';
  }

  @override
  String get costTitle => 'Spese condivise';

  @override
  String get costOpen => 'Spese';

  @override
  String costCardTotal(String amount) {
    return 'Speso: $amount';
  }

  @override
  String get costIntro =>
      'Quello che spende il gruppo, diviso in parti uguali tra le persone scelte. TravelBuddy fa i conti esatti e mostra chi deve a chi.';

  @override
  String get costAdd => 'Aggiungi una spesa';

  @override
  String get costEmpty => 'Ancora nessuna spesa.';

  @override
  String get costTotal => 'Totale speso';

  @override
  String costOfBudget(String amount) {
    return 'su un budget di $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'Si salda in $currency';
  }

  @override
  String get costPeople => 'Chi ha pagato, chi deve';

  @override
  String costGetsBack(String amount) {
    return 'Riceve $amount';
  }

  @override
  String costOwes(String amount) {
    return 'Deve $amount';
  }

  @override
  String get costEven => 'In pari';

  @override
  String get costSettle => 'Per saldare';

  @override
  String costPays(String from, String to, String amount) {
    return '$from paga $amount a $to';
  }

  @override
  String get costAllSettled => 'Tutti sono in pari.';

  @override
  String get costEditTitle => 'Spesa';

  @override
  String get costWhat => 'Che cos\'era';

  @override
  String get costAmount => 'Importo';

  @override
  String costRate(String from, String to) {
    return '1 $from in $to';
  }

  @override
  String costRateNote(String date) {
    return 'Tasso inserito da te il $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Inserisci il tasso per $currency.';
  }

  @override
  String get costPaidBy => 'Pagato da';

  @override
  String get costSplit => 'Diviso tra';

  @override
  String get costKind => 'Tipo';

  @override
  String get costKindFlights => 'Voli';

  @override
  String get costKindStay => 'Alloggio';

  @override
  String get costKindTransport => 'Trasporti';

  @override
  String get costKindFood => 'Cibo';

  @override
  String get costKindActivities => 'Attività';

  @override
  String get costKindOther => 'Altro';

  @override
  String get costNeedTitle => 'Indica che cos\'era.';

  @override
  String get costBadAmount => 'Inserisci un importo come 12,50.';

  @override
  String get costNeedSplit => 'Scegli chi la divide.';

  @override
  String get costDeleteConfirm => 'Rimuovere questa spesa?';

  @override
  String get costGetsBackShort => 'Riceve';

  @override
  String get costOwesShort => 'Deve';

  @override
  String get helpMoreDetails => 'Altri numeri';

  @override
  String linaDidChange(String name) {
    return '$name ha fatto questa modifica.';
  }

  @override
  String get tripPlan => 'Programma';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Come arrivare';

  @override
  String planDay(int n) {
    return 'Giorno $n';
  }

  @override
  String planNote(String name, String date) {
    return 'Ricercato da $name il $date. Luoghi, orari e prezzi possono cambiare: controlla prima di prenotare o andare.';
  }

  @override
  String get planSources => 'Fonti';

  @override
  String get convSearchSuggestions => 'Suggerimenti di ricerca di Google';

  @override
  String get planRemove => 'Rimuovi programma';

  @override
  String get hereTitle => 'Dove sei';

  @override
  String get hereSubtitle =>
      'Il tuo luogo e un link alla mappa, da mostrare a un autista o condividere';

  @override
  String hereWithin(int meters) {
    return 'Con una precisione di circa $meters m';
  }

  @override
  String hereAt(String time) {
    return 'Trovato alle $time';
  }

  @override
  String get hereOpenMaps => 'Apri in Mappe';

  @override
  String get hereShare => 'Condividi';

  @override
  String get hereUpdate => 'Trovami di nuovo';

  @override
  String get hereOff =>
      'La posizione è disattivata su questo telefono. Attivala per vedere dove sei.';

  @override
  String get hereDenied =>
      'TravelBuddy non può usare la tua posizione. Puoi consentirlo nelle impostazioni del telefono.';

  @override
  String get hereFailed =>
      'Impossibile trovare la tua posizione. Riprova, meglio all\'aperto.';

  @override
  String get hereOpenSettings => 'Apri impostazioni';

  @override
  String get hereFinding => 'Cerco dove sei…';

  @override
  String privacyLocation(String name) {
    return 'Dove sei: solo quando lo chiedete tu o $name, inviato con la tua domanda a Gemini di Google; mai conservato su un server.';
  }

  @override
  String convShowLina(String name) {
    return 'Mostra a $name';
  }

  @override
  String get convPhotoTake => 'Scatta una foto';

  @override
  String get convPhotoChoose => 'Scegli una foto';

  @override
  String get convPhotoPrompt =>
      'Guarda questa foto e dimmi cosa significa e cosa devo fare.';

  @override
  String convPhotoShown(String name) {
    return '$name sta guardando questo';
  }

  @override
  String privacyCamera(String name) {
    return 'Foto mostrate a $name: inviate a Gemini di Google solo quando tocchi Mostra, mai conservate.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Volto video di $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Disattivato: la sua voce parte prima e resta fluida con connessione debole.';

  @override
  String get dirTitle => 'Indicazioni';

  @override
  String get dirFrom => 'Da';

  @override
  String get dirTo => 'A';

  @override
  String get dirFromHere => 'Dove sei ora';

  @override
  String get dirModeDriving => 'Auto o taxi';

  @override
  String get dirModeWalking => 'A piedi';

  @override
  String get dirModeTransit => 'Mezzi pubblici';

  @override
  String get dirModeBicycling => 'Bicicletta';

  @override
  String get dirShare => 'Condividi percorso';

  @override
  String dirNote(String name) {
    return 'Nota di $name';
  }

  @override
  String get dirMapsNote =>
      'Mappa, traffico e tempi si aprono nella tua app di mappe.';

  @override
  String walletShareTip(String name) {
    return 'Biglietti in Mail o File: condividili con TravelBuddy o mostrali a $name con la fotocamera.';
  }

  @override
  String get dirMapByGoogle => 'Percorso: Google';

  @override
  String dirMinutes(int n) {
    return '$n min';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String get placeDirections => 'Indicazioni';

  @override
  String placePhotoBy(String author) {
    return 'Foto: $author';
  }

  @override
  String get placePhotosGoogle => 'Foto e informazioni da Google Maps';

  @override
  String privacyMaps(String name) {
    return 'Luoghi e percorsi che $name mostra: il nome del luogo o i due estremi di un percorso passano dal nostro server a Google Maps, e le foto e la mappa di Google si caricano da Google; non viene conservato nulla.';
  }

  @override
  String get extraTraffic => 'Polizia stradale';

  @override
  String get extraTourist => 'Assistenza turisti';

  @override
  String get extraNonEmergency => 'Polizia, non urgente';

  @override
  String get extraMunicipal => 'Polizia locale';

  @override
  String get extraCoastGuard => 'Guardia costiera';

  @override
  String get extraSea => 'Soccorso in mare';

  @override
  String get extraMountain => 'Soccorso alpino';

  @override
  String get extraSearchRescue => 'Ricerca e soccorso';

  @override
  String get extraCivil => 'Protezione civile';

  @override
  String get extraGas => 'Fuga di gas';

  @override
  String get extraElectricity => 'Blackout';

  @override
  String get extraWater => 'Emergenza acqua';

  @override
  String get extraPoison => 'Centro antiveleni';

  @override
  String get extraRoad => 'Soccorso stradale';

  @override
  String get extraChildren => 'Telefono azzurro per bambini';

  @override
  String get extraCrisis => 'Linea di crisi';

  @override
  String get extraViolence => 'Violenza domestica';

  @override
  String get extraDoctor => 'Medico, non urgente';

  @override
  String get extraForest => 'Incendio boschivo';

  @override
  String get extraDeaf => 'Testo o SMS per persone sorde';

  @override
  String get extraMobile => 'Da cellulare';

  @override
  String get extraSourceEnglish => 'Altro dalla fonte, in inglese';

  @override
  String talkLimitNext(String time) {
    return 'Le conversazioni di oggi sono finite. Le nuove iniziano alle $time.';
  }

  @override
  String get talkLimitStill =>
      'Queste funzioni vanno senza conversazione, anche offline:';

  @override
  String get talkLimitHelp => 'Numeri di emergenza';

  @override
  String get talkLimitWallet => 'I tuoi biglietti e documenti';

  @override
  String get talkLimitToday => 'Il programma di oggi';

  @override
  String convLeft(int count) {
    return 'Conversazioni rimaste oggi: $count';
  }

  @override
  String get extraAdvice => 'Linea di consulenza per emergenze';

  @override
  String helpDialKeypad(String number) {
    return '$number copiato. L\'iPhone compone i numeri con # o * solo dalla tastiera: apri Telefono, incolla e chiama.';
  }

  @override
  String get extraFreeCall => 'Chiamata gratuita';

  @override
  String get extraPaidCall => 'Chiamata a pagamento';

  @override
  String get photoCameraOff =>
      'La fotocamera è disattivata per TravelBuddy. Scegli una foto oppure consenti la fotocamera nelle impostazioni del telefono.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy non può vedere le tue foto. Scatta una foto oppure consenti l\'accesso alle foto nelle impostazioni del telefono.';

  @override
  String get walletPhotoAdd => 'Aggiungi una foto';

  @override
  String get walletSectionDetails => 'Dettagli';

  @override
  String get medYourPlans => 'I tuoi farmaci';

  @override
  String get flightsTitle => 'Voli';

  @override
  String get flightsFrom => 'Da';

  @override
  String get flightsTo => 'A';

  @override
  String get flightsChoosePlace => 'Scegli un aeroporto o una città';

  @override
  String get flightsPlaceHint => 'Città o aeroporto';

  @override
  String get flightsPlaceNone => 'Nessun aeroporto o città con questo nome.';

  @override
  String get flightsSwap => 'Inverti partenza e arrivo';

  @override
  String get flightsDates => 'Date';

  @override
  String get flightsDepart => 'Andata';

  @override
  String get flightsReturn => 'Ritorno';

  @override
  String get flightsOneWay => 'Solo andata';

  @override
  String get flightsAddReturn => 'Aggiungi un volo di ritorno';

  @override
  String get flightsWho => 'Viaggiatori';

  @override
  String get flightsAdults => 'Adulti';

  @override
  String flightsChildAge(int number) {
    return 'Età del bambino $number';
  }

  @override
  String get flightsAddChild => 'Aggiungi un bambino';

  @override
  String get flightsRemoveChild => 'Rimuovi questo bambino';

  @override
  String get flightsCabin => 'Classe';

  @override
  String get flightsCabinEconomy => 'Economy';

  @override
  String get flightsCabinPremium => 'Premium economy';

  @override
  String get flightsCabinBusiness => 'Business';

  @override
  String get flightsCabinFirst => 'Prima';

  @override
  String get flightsNonstop => 'Solo voli diretti';

  @override
  String get flightsSearch => 'Cerca voli';

  @override
  String get flightsNeedPlaces => 'Scegli da dove e per dove voli.';

  @override
  String get flightsPaidToProvider =>
      'Le tariffe arrivano direttamente dalle compagnie aeree, tasse e spese incluse. Il pagamento va alla compagnia tramite il nostro partner di prenotazione.';

  @override
  String get flightsSearching => 'Chiediamo le tariffe alle compagnie aeree…';

  @override
  String get flightsNone => 'Nessun volo corrisponde.';

  @override
  String get flightsNoneHint =>
      'Prova altre date o un aeroporto vicino, oppure consenti gli scali.';

  @override
  String get flightsSortCheapest => 'Più economico';

  @override
  String get flightsSortFastest => 'Più veloce';

  @override
  String get flightsSortEarliest => 'Più presto';

  @override
  String get flightsNonstopLabel => 'Diretto';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scali',
      one: '1 scalo',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viaggiatori',
      one: '1 viaggiatore',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagagli in stiva',
      one: '1 bagaglio in stiva',
      zero: 'Nessun bagaglio in stiva',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagagli a mano',
      one: '1 bagaglio a mano',
      zero: 'Nessun bagaglio a mano',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Rimborsabile';

  @override
  String get flightsNotRefundable => 'Non rimborsabile';

  @override
  String get flightsTotalIncluded => 'Totale per tutti, tasse e spese incluse';

  @override
  String get flightsTestMode =>
      'Modalità test: tariffe di esempio della compagnia di prova del fornitore. Nulla viene prenotato o addebitato davvero.';

  @override
  String get flightsOff =>
      'La ricerca voli in TravelBuddy non è disponibile ora. Google Flights ha già queste date.';

  @override
  String get flightsLimit =>
      'Hai usato le ricerche voli di oggi. Riprova domani.';

  @override
  String get flightsOffline =>
      'Le compagnie aeree non rispondono. Controlla la connessione e riprova.';

  @override
  String get flightsRetry => 'Riprova';

  @override
  String get flightsOpenGoogle => 'Apri Google Flights';

  @override
  String get flightsOfferGone =>
      'Questa tariffa non è più disponibile. Cerca di nuovo le tariffe attuali.';

  @override
  String get flightsRefused =>
      'La compagnia non ha accettato questi dati. Controlla i nomi e la data di nascita.';

  @override
  String get flightsUnconfirmed =>
      'La risposta della compagnia non è arrivata. Controlla l\'email per una conferma prima di riprovare.';

  @override
  String get flightsBookingOff =>
      'La prenotazione in TravelBuddy aprirà presto. Fino ad allora, prenota questa tariffa con la compagnia o su Google Flights.';

  @override
  String get flightsSearchAgain => 'Cerca di nuovo';

  @override
  String get flightsReview => 'Rivedi e prenota';

  @override
  String get flightsTotalToPay => 'Totale da pagare';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Include $amount di tasse e spese';
  }

  @override
  String get flightsCheckingPrice => 'Verifica della tariffa con la compagnia…';

  @override
  String flightsPriceChecked(String time) {
    return 'Tariffa verificata con la compagnia alle $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'La tariffa è passata da $was a $now. Controllala prima di prenotare.';
  }

  @override
  String get flightsOutbound => 'Andata';

  @override
  String flightsLayover(String time, String place) {
    return '$time per cambiare aereo a $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Operato da $airline';
  }

  @override
  String get flightsRules => 'Bagagli e regole';

  @override
  String get flightsChanges => 'Modifiche';

  @override
  String get flightsRefunds => 'Rimborsi';

  @override
  String get flightsRuleYes => 'Consentito';

  @override
  String flightsRuleFee(String amount) {
    return 'Consentito, penale $amount';
  }

  @override
  String get flightsRuleNo => 'Non consentito';

  @override
  String get flightsRuleAsk => 'Chiedi alla compagnia';

  @override
  String flightsTraveler(int number) {
    return 'Viaggiatore $number';
  }

  @override
  String get flightsAdult => 'Adulto';

  @override
  String get flightsChild => 'Bambino';

  @override
  String get flightsNamesAsPassport => 'Nomi esattamente come sul passaporto.';

  @override
  String get flightsTitleField => 'Titolo';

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
  String get flightsGivenNames => 'Nome/i';

  @override
  String get flightsFamilyName => 'Cognome';

  @override
  String get flightsBornOn => 'Data di nascita';

  @override
  String get flightsSex => 'Sesso, come sul passaporto';

  @override
  String get flightsFemale => 'Femmina';

  @override
  String get flightsMale => 'Maschio';

  @override
  String get flightsContact => 'Contatto per la compagnia';

  @override
  String get flightsContactHint =>
      'La compagnia invia qui cambi d\'orario e ritardi.';

  @override
  String get flightsEmail => 'Email';

  @override
  String get flightsPhone => 'Cellulare con prefisso internazionale';

  @override
  String get flightsAccept =>
      'Ho controllato i nomi e accetto le condizioni di trasporto della compagnia.';

  @override
  String get flightsConditions => 'Condizioni di trasporto della compagnia';

  @override
  String get flightsMissing =>
      'Compila i dati di ogni viaggiatore per prenotare.';

  @override
  String get flightsBadEmail => 'Inserisci un indirizzo email valido.';

  @override
  String get flightsBadPhone =>
      'Inserisci il cellulare con + e il prefisso internazionale.';

  @override
  String get flightsAcceptFirst =>
      'Spunta la casella per accettare le condizioni della compagnia.';

  @override
  String flightsBook(String amount) {
    return 'Prenota a $amount';
  }

  @override
  String get flightsBooking => 'Prenotazione con la compagnia…';

  @override
  String get flightsBooked => 'Prenotazione fatta';

  @override
  String get flightsReference => 'Codice di prenotazione';

  @override
  String flightsReferenceHint(String airline) {
    return 'Usalo per il check-in e per gestire la prenotazione con $airline.';
  }

  @override
  String get flightsCopy => 'Copia il codice di prenotazione';

  @override
  String get flightsCopied => 'Codice di prenotazione copiato';

  @override
  String get flightsTotalPaid => 'Totale pagato';

  @override
  String get flightsSavedWallet =>
      'Salvato nel tuo Wallet con il codice di prenotazione.';

  @override
  String get flightsDone => 'Fatto';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Volo da $from a $to';
  }

  @override
  String get flightsTestBooking =>
      'Prenotazione di prova: non è un biglietto vero.';

  @override
  String flightsHours(int h) {
    return '$h h';
  }

  @override
  String get travelerChild => 'Minore di 18 anni';

  @override
  String get travelerChildAge => 'Età oggi';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age anni',
      one: '1 anno',
      zero: 'Meno di 1 anno',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age anni';
  }

  @override
  String get staysTitle => 'Hotel';

  @override
  String get staysWhere => 'Dove alloggiare';

  @override
  String get staysChoosePlace => 'Scegli una città o una zona';

  @override
  String get staysSearch => 'Cerca hotel';

  @override
  String get staysNeedPlace => 'Scegli dove vuoi alloggiare.';

  @override
  String get staysTooLong => 'Un soggiorno dura al massimo 30 notti.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti',
      one: '1 notte',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count camere',
      one: '1 camera',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Camere';

  @override
  String get staysPaidToProvider =>
      'I prezzi arrivano direttamente dagli hotel, per tutto il soggiorno. Il pagamento va all\'hotel tramite il nostro partner di prenotazione.';

  @override
  String get staysSearching => 'Chiedo i prezzi agli hotel…';

  @override
  String get staysTestMode =>
      'Modalità di prova: hotel di esempio dal sistema di prova del fornitore. Nulla viene prenotato o addebitato davvero.';

  @override
  String get staysSortRating => 'I più votati';

  @override
  String get staysNone =>
      'Nessun hotel qui per queste date. Prova altre date o una zona vicina.';

  @override
  String get staysOpenBookingCom => 'Apri Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Totale per $nights notti, tasse incluse',
      one: 'Totale per 1 notte, tasse incluse',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount in hotel';
  }

  @override
  String staysStars(int count) {
    return 'Hotel a $count stelle';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recensioni',
      one: '1 recensione',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Scegli una camera';

  @override
  String staysCheckInAfter(String time) {
    return 'Check-in dalle $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Check-out entro le $time';
  }

  @override
  String get staysNoRooms =>
      'Nessuna camera per queste date. Prova altre date o un altro hotel.';

  @override
  String get staysRoom => 'Camera';

  @override
  String get staysLocalTimes =>
      'Gli orari sono nel fuso orario del tuo telefono.';

  @override
  String get staysRoomOnly => 'Solo pernottamento';

  @override
  String get staysBreakfast => 'Colazione inclusa';

  @override
  String get staysHalfBoard => 'Colazione e cena incluse';

  @override
  String get staysFullBoard => 'Tutti i pasti inclusi';

  @override
  String get staysAllInclusive => 'All inclusive';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Cancellazione gratuita fino al $when';
  }

  @override
  String get staysPartRefund => 'Rimborso parziale';

  @override
  String get staysNoRefund => 'Non rimborsabile';

  @override
  String get staysPayAtHotel => 'Pagamento in hotel';

  @override
  String get staysChoose => 'Scegli questa camera';

  @override
  String get staysYourStay => 'Il tuo soggiorno';

  @override
  String get staysCancellation => 'Cancellazione';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$amount rimborsati se cancelli prima del $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Più $amount da pagare in hotel (ad esempio la tassa di soggiorno)';
  }

  @override
  String get staysChecking => 'Verifica del prezzo con l\'hotel…';

  @override
  String staysChecked(String time) {
    return 'Prezzo verificato con l\'hotel alle $time';
  }

  @override
  String get staysBookingSoon =>
      'La prenotazione in TravelBuddy arriverà presto. Nel frattempo prenota questa camera su Booking.com; date e ospiti sono già inseriti.';

  @override
  String get staysPayAtHotelNote =>
      'Questa tariffa si paga in hotel, quindi si prenota con l\'hotel: Booking.com ha date e ospiti già inseriti.';

  @override
  String get staysLeadGuest => 'Ospite';

  @override
  String get staysLeadGuestHint =>
      'La camera è prenotata a questo nome. Porta un documento corrispondente per il check-in.';

  @override
  String get staysRequests => 'Richieste all\'hotel (facoltativo)';

  @override
  String get staysRequestsHint =>
      'Ad esempio una camera silenziosa o un arrivo tardi. Nessun dato sulla salute.';

  @override
  String get staysAccept =>
      'Ho controllato nome e date e accetto le condizioni di cancellazione dell\'hotel.';

  @override
  String get staysAcceptFirst =>
      'Spunta la casella per confermare nome, date e condizioni di cancellazione.';

  @override
  String get staysOtherRooms => 'Altre camere';

  @override
  String get staysBooking => 'Prenotazione con l\'hotel…';

  @override
  String get staysReferenceHint =>
      'Mostralo al check-in e usalo per gestire la prenotazione con l\'hotel.';

  @override
  String get staysTestBooking =>
      'Prenotazione di prova: non è una prenotazione reale.';

  @override
  String get planNone => 'Questo viaggio non ha un piano';

  @override
  String planNoneBody(String name) {
    return 'Chiedi a $name di pianificarlo: il suo piano, con le fonti, compare qui.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Paghi $amount a $to';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from ti paga $amount';
  }

  @override
  String get hereTypeLabel => 'Oppure scrivi dove sei';

  @override
  String get hereTypeHint =>
      'Una via, una stazione o un luogo noto, con la città';

  @override
  String get hereTypeUse => 'Usa questo luogo';

  @override
  String hereTypedNote(String name) {
    return 'Hai scritto questo luogo. $name lo usa finché la posizione del telefono non è consentita.';
  }

  @override
  String get hereTypeAgain => 'Scrivi un altro luogo';

  @override
  String get tripDraftRestored =>
      'Stavi aggiungendo questo viaggio quando TravelBuddy si è chiuso. Tutto quello che avevi inserito è ancora qui.';

  @override
  String get tripDraftStartOver => 'Ricomincia';

  @override
  String get rideIdPhoto => 'Tesserino dell\'autista (facoltativo)';

  @override
  String get rideIdPhotoNote =>
      'Dove gli autisti espongono un tesserino, una foto aiuta se un giorno dovessi ritrovare l\'auto.';

  @override
  String get ridePlace => 'Dove sei salito (facoltativo)';

  @override
  String rideSharePlace(String place) {
    return 'Preso a: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name ha bisogno del tuo OK';
  }

  @override
  String get tapConfirm => 'Conferma';

  @override
  String get tapNotNow => 'Non ora';

  @override
  String get tapRemember => 'Ricorda questo';

  @override
  String get tapForgetAll => 'Dimentica tutto';

  @override
  String get tapAddTraveler => 'Aggiungi un viaggiatore al viaggio';

  @override
  String get tapDeleteTrip => 'Elimina questo viaggio';

  @override
  String get tapSaveWallet => 'Salva nel Portafoglio';

  @override
  String get tapMarkUsed => 'Segna come usato';

  @override
  String get tapMarkNotUsed => 'Segna come non usato';

  @override
  String get tapDeleteWallet => 'Elimina dal Portafoglio';

  @override
  String get tapSaveChildCard => 'Salva la scheda bambino';

  @override
  String get tapDeleteChildCard => 'Elimina la scheda bambino';

  @override
  String get tapConfirmMedicine => 'Conferma il farmaco e attiva i promemoria';

  @override
  String get tapDeleteMedicine => 'Elimina il farmaco e la sua cronologia';

  @override
  String get tapRecordDose => 'Registra la dose';

  @override
  String get tapMedicineNames =>
      'Cambia come i promemoria mostrano i nomi dei farmaci';

  @override
  String get tapSetting => 'Cambia un\'impostazione';

  @override
  String get tapDeleteAll => 'Elimina tutto su questo telefono';

  @override
  String get tapDiscardSetAside => 'Elimina la copia tenuta dopo un ripristino';

  @override
  String get tapGoAhead => 'Procedi';

  @override
  String get lostTitle => 'Portafoglio o carte smarriti';

  @override
  String get lostSubtitle => 'Passi calmi, in ordine';

  @override
  String get lostIntro => 'Un passo alla volta. Tocca un passo quando è fatto.';

  @override
  String get lostDanger =>
      'In pericolo o ferito? Chiama prima il numero di emergenza.';

  @override
  String get lostEmergencyNumbers => 'Numeri di emergenza';

  @override
  String get lostFindPolice => 'Stazione di polizia più vicina';

  @override
  String get lostStepSearch =>
      'Controlla borse e tasche, poi ripensa a dove hai pagato l\'ultima volta. Se era un negozio o un taxi, chiamali.';

  @override
  String get lostStepBlock =>
      'Blocca subito le carte, anche se il portafoglio potrebbe ricomparire: nell\'app della tua banca o al numero sul suo sito.';

  @override
  String get lostStepPolice =>
      'Denuncialo alla stazione di polizia più vicina e chiedi il numero della denuncia: banche e assicurazioni lo chiedono.';

  @override
  String get lostStepPassport =>
      'Se c\'erano il passaporto o un documento d\'identità, contatta l\'ambasciata o il consolato del tuo paese per sostituirli.';

  @override
  String get lostStepWallet =>
      'I tuoi biglietti, abbonamenti e prenotazioni nel Portafoglio di TravelBuddy sono ancora su questo telefono.';

  @override
  String get tapKeepsPhoto =>
      'La foto che hai mostrato viene conservata come originale.';

  @override
  String get staysWho => 'Ospiti';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ospiti',
      one: '1 ospite',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'Inserisci il nome dell\'ospite per prenotare.';

  @override
  String get privacyExport => 'Esporta i miei dati';

  @override
  String privacyExportText(String name) {
    return 'Un file con i tuoi viaggi, viaggiatori, portafoglio, schede dei bambini, corse, medicinali e ciò che $name ricorda, con le foto. Scegli tu dove salvarlo o inviarlo; TravelBuddy non lo invia da nessuna parte.';
  }

  @override
  String get privacyExportSubject => 'I miei dati di TravelBuddy';

  @override
  String get privacyExportFailed => 'Impossibile creare il file. Riprova.';

  @override
  String get familyTitle => 'Per le famiglie';

  @override
  String get familySubtitle => 'Bagni, fasciatoi e sale allattamento vicino';

  @override
  String get familyIntro =>
      'Ogni pulsante apre la tua app di mappe su ciò che hai vicino. Orari, accessi e recensioni sono quelli mostrati dall\'app di mappe; verificali lì.';

  @override
  String get familyOpensMaps => 'Apre la tua app di mappe qui vicino';

  @override
  String get familyToilets => 'Bagni';

  @override
  String get familyChanging => 'Fasciatoio';

  @override
  String get familyNursing => 'Sala allattamento';

  @override
  String get familyPharmacy => 'Farmacia';

  @override
  String get familyPlayground => 'Parco giochi';

  @override
  String get familyFood => 'Dove mangiare in famiglia';

  @override
  String familyStroller(String name) {
    return 'Con il passeggino: chiedi a $name un percorso. Segnala una stazione o un percorso con sole scale e dice \"non noto\" quando la fonte non dice se c\'è un ascensore.';
  }

  @override
  String familyFares(String name) {
    return 'Tariffe ridotte per bambini ed età gratuite cambiano secondo l\'operatore. $name indica una tariffa bambini come stima, a meno che ne mostri la fonte.';
  }

  @override
  String get walletCancelBooking => 'Annulla prenotazione';

  @override
  String get walletCancelTitle => 'Annullare questa prenotazione?';

  @override
  String walletCancelRefund(String amount) {
    return 'La compagnia rimborsa $amount.';
  }

  @override
  String get walletCancelNoRefund => 'Questa tariffa non è rimborsabile.';

  @override
  String get walletCancelRefundUnknown =>
      'La compagnia non ha detto quanto rimborsa.';

  @override
  String get walletCancelToPayment =>
      'Torna al metodo con cui è stata pagata la prenotazione.';

  @override
  String get walletCancelToVoucher =>
      'Arriva come voucher della compagnia, non in denaro.';

  @override
  String get walletCancelCredits =>
      'La compagnia emette anche un credito per un volo futuro.';

  @override
  String walletCancelUntil(String time) {
    return 'Queste condizioni valgono fino al $time.';
  }

  @override
  String get walletCancelTest =>
      'Prenotazione di prova: nessuno ha pagato, nessun denaro si muove.';

  @override
  String get walletCancelKeep => 'Tieni la prenotazione';

  @override
  String get walletCancelled => 'Prenotazione annullata.';

  @override
  String walletCancelledNote(String amount) {
    return 'Annullata con la compagnia. Rimborso: $amount';
  }

  @override
  String get walletStatusCancelled => 'Annullata';

  @override
  String walletCancelledBanner(String date) {
    return 'Annullata con la compagnia il $date.';
  }

  @override
  String get walletCancelNotYours =>
      'Questa prenotazione è stata fatta su un altro telefono. Annullala con la compagnia usando il codice.';

  @override
  String get walletCancelRefused =>
      'La compagnia non può annullarla qui. Contatta la compagnia con il codice.';

  @override
  String get walletCancelExpired =>
      'Queste condizioni sono scadute. Chiedi di nuovo quelle attuali.';

  @override
  String get walletCancelOffline =>
      'Nessuna risposta dalla compagnia. Non è stato annullato nulla; riprova.';

  @override
  String get walletCancelUnconfirmed =>
      'La risposta si è persa per strada. Controlla la tua email prima di riprovare: la prenotazione potrebbe essere annullata.';

  @override
  String get walletCancelLimit =>
      'Questo telefono ha chiesto troppe volte oggi. Riprova domani.';

  @override
  String get walletCancelOff =>
      'L\'annullamento in TravelBuddy non è disponibile ora. Contatta la compagnia con il codice.';

  @override
  String get checkInTitle => 'Check-in di sicurezza';

  @override
  String get checkInSubtitle =>
      'Se non fai check-in in tempo, una persona di fiducia riceve un\'e-mail';

  @override
  String get checkInIntro =>
      'Esci da solo? Scegli un orario. Se poco dopo non hai fatto check-in, il tuo contatto riceve un\'e-mail con il tuo programma e, se vuoi, dove eri. La invia il server di TravelBuddy, quindi funziona anche se il telefono è spento o perso.';

  @override
  String get checkInOff =>
      'Gli avvisi di check-in non sono ancora attivi. Quando lo saranno, potrai impostarne uno qui.';

  @override
  String get checkInWho => 'Chi viene avvisato';

  @override
  String get checkInYourName => 'Il tuo nome, come ti conosce';

  @override
  String get checkInContactName => 'Nome della persona';

  @override
  String get checkInContactEmail => 'E-mail della persona';

  @override
  String get checkInNameInvalid => 'Usa solo lettere.';

  @override
  String get checkInEmailInvalid => 'Inserisci un indirizzo e-mail.';

  @override
  String get checkInAsk => 'Chiedi conferma';

  @override
  String checkInAsked(String contact) {
    return 'Abbiamo inviato un link a $contact. Potrai iniziare quando avrà toccato Conferma.';
  }

  @override
  String get checkInRecheck => 'Controlla di nuovo';

  @override
  String checkInConfirmed(String contact) {
    return '$contact ha confermato l\'indirizzo.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact ha bloccato le e-mail di TravelBuddy. Scegli un\'altra persona.';
  }

  @override
  String get checkInWhen => 'Quando farai check-in?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours h';
  }

  @override
  String get checkInPickTime => 'Scegli un orario';

  @override
  String checkInDueText(String time) {
    return 'Fai check-in entro le $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Scegli un orario tra 5 minuti e 24 ore da adesso.';

  @override
  String get checkInGrace => 'Invia l\'e-mail dopo';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'Se non hai fatto check-in $minutes minuti dopo quell\'orario, $contact riceve un\'e-mail.';
  }

  @override
  String get checkInPlan => 'Il tuo programma (facoltativo)';

  @override
  String get checkInPlanHint => 'Dove vai e come tornerai';

  @override
  String get checkInShare => 'Includi dove sono';

  @override
  String get checkInShareText =>
      'Inviata solo se salti il check-in: la tua ultima posizione nota, con orario e precisione.';

  @override
  String get checkInStart => 'Avvia check-in';

  @override
  String get checkInChannels => 'Come viene avvisata';

  @override
  String checkInChannelEmail(String contact) {
    return 'E-mail a $contact';
  }

  @override
  String get checkInChannelEmailAny => 'E-mail';

  @override
  String get checkInChannelSms => 'SMS';

  @override
  String get checkInChannelApp => 'Notifica nella sua app TravelBuddy';

  @override
  String get checkInReady => 'Pronto';

  @override
  String get checkInNotAvailable => 'Non ancora disponibile';

  @override
  String checkInSentAt(String time) {
    return 'Inviata alle $time';
  }

  @override
  String get checkInNotSent => 'Invio non riuscito';

  @override
  String get checkInBy => 'Fai check-in entro';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'Mancano $hours h $minutes min';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'Mancano $minutes min';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Se non fai check-in, $contact riceve un\'e-mail alle $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'L\'orario è passato. Fai check-in ora, o $contact riceve un\'e-mail alle $time.';
  }

  @override
  String get checkInSafe => 'Sto bene: termina';

  @override
  String get checkInExtend => 'Aggiungi 30 minuti';

  @override
  String get checkInEnded => 'Check-in terminato. Non è stato inviato nulla.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Check-in terminato. Fai sapere a $contact che stai bene.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'Hai saltato il check-in. $contact ha ricevuto un\'e-mail alle $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'Hai saltato il check-in, ma l\'e-mail a $contact non è stata inviata. Se ti serve aiuto, chiama il numero di emergenza locale.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'Il server ha sentito questo telefono l\'ultima volta alle $time.';
  }

  @override
  String get checkInReminders =>
      'Questo telefono te lo ricorderà prima dell\'orario.';

  @override
  String get checkInRemindersOff =>
      'Le notifiche sono disattivate, quindi questo telefono non te lo ricorderà. Tieni d\'occhio l\'ora.';

  @override
  String get checkInNoLocation =>
      'Non è stato possibile leggere la tua posizione, quindi non è inclusa.';

  @override
  String get checkInReminderTitle => 'È ora del check-in';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Fai check-in entro le $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Apri TravelBuddy e tocca Sto bene, o $contact riceve un\'e-mail alle $time.';
  }

  @override
  String get checkInChannelName => 'Promemoria di check-in';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact non ha ancora confermato. Chiedi di aprire l\'e-mail e toccare Conferma.';
  }

  @override
  String get checkInTroubleGone =>
      'Il server non ha più questo check-in. È terminato.';

  @override
  String get checkInTroubleLimit =>
      'Questo telefono ha raggiunto il limite di oggi. Riprova domani.';

  @override
  String get checkInTroubleOffline =>
      'Nessuna connessione. Non è cambiato nulla: riprova quando sei online.';

  @override
  String get checkInTroubleBusy =>
      'Il server è occupato. Non è cambiato nulla: riprova tra poco.';

  @override
  String get checkInTroubleRejected =>
      'Non ha funzionato. Non è cambiato nulla.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Prima verrà terminato il tuo check-in: $contact non riceverà e-mail.';
  }

  @override
  String get privacyCheckIn =>
      'Check-in: finché è attivo, il tuo nome, il nome e l\'e-mail del tuo contatto, il tuo programma e, se vuoi, la tua posizione vanno al server di TravelBuddy. Se lo salti, il tuo contatto li riceve in un\'e-mail. Il server cancella il check-in quando finisce (uno saltato, un giorno dopo) e dimentica l\'indirizzo del contatto dopo un anno senza uso, o subito se blocca le e-mail.';

  @override
  String get convContinueTitle => 'Riprendi da dove eri rimasto';

  @override
  String convContinueLast(String said) {
    return 'Ultime parole: «$said»';
  }

  @override
  String get convContinue => 'Riprendi la conversazione';

  @override
  String get convStartNew => 'Inizia una nuova conversazione';

  @override
  String get convContinueNote =>
      'Una conversazione si può riprendere fino a 2 ore dopo la fine. Riprenderla conta come una delle conversazioni di oggi.';

  @override
  String get convNotContinued =>
      'Non è stato possibile riprendere la conversazione precedente. Iniziane una nuova.';

  @override
  String get stepperLess => 'togli uno';

  @override
  String get stepperMore => 'aggiungi uno';

  @override
  String get tripShareRow => 'Condividi con i compagni di viaggio';

  @override
  String get tripShareRowNote =>
      'Vedono il viaggio sui loro telefoni e possono anche modificarlo';

  @override
  String tripSharedWith(String names) {
    return 'Condiviso con $names';
  }

  @override
  String get tripJoin => 'Unisciti a un viaggio condiviso';

  @override
  String get groupTitle => 'Condividi questo viaggio';

  @override
  String get groupIntro =>
      'Le persone che inviti vedono questo viaggio sui loro telefoni e possono anche modificarlo. Le modifiche arrivano a tutti quando i loro telefoni sono online.';

  @override
  String get groupWhatShared => 'Cosa viene condiviso';

  @override
  String get groupShared =>
      'Il titolo, il luogo e le date del viaggio, il programma e il budget, i nomi dei viaggiatori e le spese condivise.';

  @override
  String get groupNotShared =>
      'Mai condivisi: il tuo portafoglio, i medicinali, le schede dei bambini, i check-in e le conversazioni con Lina.';

  @override
  String get groupKeptBefore =>
      'La copia condivisa resta sul server di TravelBuddy fino a 30 giorni dopo la fine del viaggio (un anno per un viaggio senza date), o finché tutti non smettono di condividere.';

  @override
  String groupKept(String date) {
    return 'La copia condivisa viene eliminata dal server di TravelBuddy il $date, o appena tutti smettono di condividere.';
  }

  @override
  String get groupYourName => 'Il tuo nome, come lo vedranno gli altri';

  @override
  String get groupNameInvalid =>
      'Usa da 1 a 40 lettere, numeri, spazi, punti o trattini.';

  @override
  String get groupShareButton => 'Condividi questo viaggio';

  @override
  String get groupInvite => 'Invito';

  @override
  String groupInviteNote(String date) {
    return 'Invialo solo alle persone che inviti: chiunque lo abbia può unirsi fino al $date.';
  }

  @override
  String get groupInviteSend => 'Invia l\'invito';

  @override
  String get groupInviteCopy => 'Copia';

  @override
  String get groupInviteCopied => 'Invito copiato';

  @override
  String get groupInviteNew => 'Crea un nuovo invito';

  @override
  String get groupInviteNewNote => 'L\'invito precedente smette di funzionare.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Unisciti al mio viaggio «$trip» su TravelBuddy: nella scheda Viaggio scegli «Unisciti a un viaggio condiviso» e incolla questo invito: $code';
  }

  @override
  String get groupMembers => 'Condividono questo viaggio';

  @override
  String groupMe(String name) {
    return '$name (tu)';
  }

  @override
  String groupLeft(String names) {
    return 'Hanno smesso di condividere: $names';
  }

  @override
  String get groupSyncNow => 'Sincronizza ora';

  @override
  String groupUpToDate(String time) {
    return 'Aggiornato · sincronizzato alle $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifiche in attesa di invio',
      one: '1 modifica in attesa di invio',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Nessuna connessione. Le tue modifiche restano su questo telefono e vengono inviate quando torna online.';

  @override
  String groupLastChange(String who, String time) {
    return 'Ultima modifica: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Modificato su due telefoni';

  @override
  String groupConflictBody(String who) {
    return 'Modificato anche da: $who. Scegli quale versione tengono tutti.';
  }

  @override
  String get groupPartTrip => 'Titolo, luogo e date';

  @override
  String get groupPartPlan => 'Programma';

  @override
  String get groupPartBudget => 'Budget';

  @override
  String get groupPartCosts => 'Valuta delle spese';

  @override
  String get groupPartTraveler => 'Viaggiatore';

  @override
  String get groupPartExpense => 'Spesa';

  @override
  String groupMine(String value) {
    return 'La mia: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'L\'altra: $value';
  }

  @override
  String get groupDeleted => 'eliminato';

  @override
  String get groupKeepMine => 'Tieni la mia';

  @override
  String get groupUseTheirs => 'Usa l\'altra';

  @override
  String get groupLeave => 'Smetti di condividere su questo telefono';

  @override
  String get groupLeaveTitle => 'Smettere di condividere questo viaggio?';

  @override
  String get groupLeaveBody =>
      'Non riceverai più le modifiche degli altri, e loro non riceveranno più le tue. Il viaggio resta su questo telefono così com\'è ora.';

  @override
  String get groupLeaveYes => 'Smetti di condividere';

  @override
  String get groupGone =>
      'Questo viaggio non è più condiviso: tutti gli altri hanno smesso di condividere, o la copia condivisa è stata eliminata dopo il viaggio. La tua copia resta su questo telefono.';

  @override
  String get groupOff =>
      'La condivisione dei viaggi non è disponibile ora. I viaggi già condivisi continuano a sincronizzarsi.';

  @override
  String get groupBusy =>
      'Il server di TravelBuddy è occupato. Riprova tra un minuto.';

  @override
  String get groupLimit =>
      'Questo telefono ha già condiviso o raggiunto tutti i viaggi possibili per oggi. Riprova domani.';

  @override
  String get groupInviteInvalid =>
      'Questo invito non funziona. Forse è scritto male, è stato sostituito da uno più recente o ha più di 7 giorni. Chiedine uno nuovo.';

  @override
  String get groupFull =>
      'Questo viaggio è già condiviso da 12 persone, il massimo per un viaggio condiviso.';

  @override
  String get groupTooLarge =>
      'Questo viaggio è troppo grande da condividere: il programma o l\'elenco delle spese è molto lungo.';

  @override
  String get groupFailed => 'Non ha funzionato. Riprova.';

  @override
  String get groupJoinIntro =>
      'Incolla l\'invito che ti ha mandato un compagno di viaggio. Il viaggio comparirà sul tuo telefono e le modifiche arriveranno a tutti.';

  @override
  String get groupJoinCode => 'Invito';

  @override
  String get groupJoinButton => 'Unisciti al viaggio';

  @override
  String get groupJoinBadCode =>
      'Questo non è un invito di TravelBuddy. Inizia con TB1-.';

  @override
  String groupJoined(String trip) {
    return 'Ti sei unito a «$trip».';
  }

  @override
  String get privacySharedTrips =>
      'Viaggi condivisi: il titolo, il luogo, le date, il programma, il budget, i nomi dei viaggiatori e le spese di un viaggio condiviso, e i nomi di chi lo condivide, restano sul server di TravelBuddy fino a 30 giorni dopo la fine del viaggio (un anno per un viaggio senza date), o finché tutti non smettono di condividere.';

  @override
  String get groupWhereTitle => 'Dove sono tutti';

  @override
  String get groupWhereRowNote =>
      'Mostratevi dove siete e accordatevi su un punto d\'incontro';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone mostrano dove si trovano',
      one: '1 persona mostra dove si trova',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Punto d\'incontro';

  @override
  String get groupPointNone =>
      'Ancora nessun punto d\'incontro. Fissane uno dove ti trovi, così tutti lo trovano.';

  @override
  String get groupPointSetHere => 'Fissa qui un punto d\'incontro';

  @override
  String get groupPointMoveHere => 'Spostalo qui';

  @override
  String get groupPointClear => 'Togli il punto d\'incontro';

  @override
  String groupPointAt(String time) {
    return 'Ci vediamo alle $time';
  }

  @override
  String get groupPointNoTime => 'Nessun orario concordato';

  @override
  String groupPointBy(String name, String time) {
    return 'Fissato da $name alle $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Fissato da te alle $time';
  }

  @override
  String get groupPointWalk => 'Vai a piedi';

  @override
  String get groupPointDialogTitle => 'Un punto d\'incontro dove ti trovi';

  @override
  String get groupPointHereNote =>
      'Il punto è dove ti trovi ora. Lo vedranno tutti quelli che condividono questo viaggio.';

  @override
  String get groupPointLabel => 'Come chiamarlo';

  @override
  String get groupPointLabelHint => 'Per esempio: la porta est del mercato';

  @override
  String get groupPointLabelInvalid =>
      'Dagli un nome di al massimo 80 caratteri.';

  @override
  String get groupPointTime => 'Ora dell\'incontro (facoltativa)';

  @override
  String get groupPointPickTime => 'Scegli un orario';

  @override
  String get groupPointRemoveTime => 'Togli l\'orario';

  @override
  String get groupPointSave => 'Fissa il punto d\'incontro';

  @override
  String get groupEveryone => 'Tutti';

  @override
  String groupWalkToPoint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Circa $minutes min a piedi dal punto d\'incontro',
      one: 'Circa 1 min a piedi dal punto d\'incontro',
    );
    return '$_temp0';
  }

  @override
  String groupWalkFromYou(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Circa $minutes min a piedi da te',
      one: 'Circa 1 min a piedi da te',
    );
    return '$_temp0';
  }

  @override
  String groupAway(String distance) {
    return 'A $distance';
  }

  @override
  String get groupUpdatedNow => 'Aggiornato ora';

  @override
  String groupUpdatedAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Aggiornato $minutes min fa',
      one: 'Aggiornato 1 min fa',
    );
    return '$_temp0';
  }

  @override
  String groupLastSeen(String time) {
    return 'Visto l\'ultima volta alle $time';
  }

  @override
  String get groupNotShowing => 'Non mostra dove si trova';

  @override
  String get groupYouNotShowing => 'Non stai mostrando dove ti trovi';

  @override
  String groupOnMap(String name) {
    return 'Vedi $name sulla mappa';
  }

  @override
  String get groupWalkNote =>
      'I tempi a piedi sono stime basate sulla distanza in linea d\'aria. L\'app delle mappe mostra il percorso reale.';

  @override
  String get groupYourLocation => 'La tua posizione';

  @override
  String get groupShowIntro =>
      'Mostra agli altri dove ti trovi, per il tempo che scegli. Viene inviata solo mentre TravelBuddy è aperta sul tuo telefono, e si ferma da sola.';

  @override
  String groupShowHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '1 ora',
    );
    return '$_temp0';
  }

  @override
  String get groupShowButton => 'Mostra dove sono';

  @override
  String groupShowingUntil(String time) {
    return 'Gli altri possono vedere dove ti trovi fino alle $time.';
  }

  @override
  String get groupShowingNote =>
      'Inviata mentre TravelBuddy è aperta. Quando è chiusa, gli altri vedono quando sei stato visto l\'ultima volta.';

  @override
  String get groupStopShowing => 'Smetti di mostrare dove sono';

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
      'Dove ti trovi, solo mentre lo mostri a un viaggio condiviso: la tua posizione va al server di TravelBuddy per le persone che condividono quel viaggio, e viene cancellata quando finisce il tempo scelto, quando smetti o quando lasci il viaggio. Un punto d\'incontro viene cancellato 3 ore dopo il suo orario (un giorno se non ne ha).';

  @override
  String get voteTitle => 'Decisioni del gruppo';

  @override
  String get voteRowNote =>
      'Chiedi al gruppo e ognuno vota dal proprio telefono';

  @override
  String get voteNone =>
      'Ancora nessuna domanda per il gruppo. Fanne una e ognuno vota dal proprio telefono.';

  @override
  String get voteAsk => 'Chiedi al gruppo';

  @override
  String get voteAskNew => 'Chiedi altro';

  @override
  String voteAskedBy(String name) {
    return 'Domanda di $name';
  }

  @override
  String get voteAskedByYou => 'Domanda tua';

  @override
  String voteClosesAt(String time) {
    return 'Il voto si chiude alle $time';
  }

  @override
  String get voteOpenUntilCounted => 'Aperto finché qualcuno non conta i voti';

  @override
  String voteCountedBy(String name, String time) {
    return 'Contato da $name alle $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Chiuso alle $time';
  }

  @override
  String voteDecided(String option) {
    return 'Deciso: $option';
  }

  @override
  String voteTie(String options) {
    return 'Parità: $options';
  }

  @override
  String get voteNoVotes => 'Nessuno ha votato';

  @override
  String voteProgress(int voted, int total) {
    return 'Voti: $voted su $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Devono ancora votare: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voti',
      one: '1 voto',
      zero: 'Nessun voto',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Escluso dal conteggio · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Il tuo voto';

  @override
  String get voteWithdraw => 'Ritira il mio voto';

  @override
  String get voteCount => 'Conta i voti ora';

  @override
  String get voteNeedsTitle => 'Esigenze per le scelte del gruppo';

  @override
  String get voteNeedsNote =>
      'Le persone con cui condividi questo viaggio le vedono. Un\'opzione segnata come non adatta viene esclusa dal conteggio.';

  @override
  String get needStepFree => 'Accesso senza gradini';

  @override
  String get needVegetarian => 'Vegetariano';

  @override
  String get needVegan => 'Vegano';

  @override
  String get needHalal => 'Halal';

  @override
  String get needGlutenFree => 'Senza glutine';

  @override
  String get voteChanged =>
      'Il voto è cambiato mentre lo guardavi. Questa è la versione più recente.';

  @override
  String get voteStillOpen =>
      'La domanda di un\'altra persona è ancora aperta. Contala prima, o aspetta che si chiuda.';

  @override
  String get voteNewTitle => 'Chiedi al gruppo';

  @override
  String get voteNewQuestion => 'Domanda';

  @override
  String get voteNewQuestionHint => 'Per esempio: dove ceniamo stasera?';

  @override
  String get voteNewOptions => 'Opzioni';

  @override
  String voteNewOption(int n) {
    return 'Opzione $n';
  }

  @override
  String get voteNewRemove => 'Rimuovi questa opzione';

  @override
  String get voteNewDoesNotSuit => 'Non adatta a:';

  @override
  String get voteNewNeedQuestion =>
      'Scrivi la domanda, al massimo 120 caratteri.';

  @override
  String get voteNewNeedOptions =>
      'Scrivi almeno due opzioni diverse, al massimo 80 caratteri ciascuna.';

  @override
  String get voteNewAdd => 'Aggiungi un\'opzione';

  @override
  String get voteNewOpenFor => 'Il voto si chiude';

  @override
  String get voteForCounted => 'Al conteggio';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Tra $minutes minuti',
      one: 'Tra 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Tra $hours ore',
      one: 'Tra 1 ora',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'Invia al gruppo';

  @override
  String get privacyGroupVote =>
      'I tuoi voti e le tue esigenze per le scelte del gruppo, solo in un viaggio condiviso: vanno al server di TravelBuddy per le persone che condividono quel viaggio. Un voto viene eliminato un giorno dopo il conteggio; le tue esigenze quando le cambi, quando lasci il viaggio o con il viaggio.';

  @override
  String get tapAskGroup => 'Chiedi al gruppo di votare';

  @override
  String get arrivalTitle => 'Arrivo';

  @override
  String get arrivalRowNote =>
      'La tua prima notte, numeri di emergenza, denaro. Funziona offline.';

  @override
  String arrivalIn(String country) {
    return 'Arrivo: $country';
  }

  @override
  String get arrivalSaved =>
      'Tutto quello che c\'è qui è salvato sul telefono e funziona senza connessione.';

  @override
  String get arrivalStayTitle => 'La tua prima notte';

  @override
  String get arrivalStayNone =>
      'Nel Portafoglio non c\'è ancora una prenotazione per la prima notte. Aggiungila prima di partire e la troverai qui all\'atterraggio.';

  @override
  String get arrivalStayAdd => 'Aggiungi una prenotazione al Portafoglio';

  @override
  String get arrivalDirections => 'Indicazioni nella tua app di mappe';

  @override
  String arrivalFaresNone(String country) {
    return 'Le tariffe abituali di taxi e mezzi pubblici per $country non sono ancora state verificate, quindi non vengono mostrate.';
  }

  @override
  String get arrivalEmergencyTitle => 'Numeri di emergenza';

  @override
  String get arrivalMoneyTitle => 'Denaro e telefono';

  @override
  String get arrivalCurrency => 'Valuta locale';

  @override
  String get arrivalCallingCode => 'Prefisso internazionale del paese';

  @override
  String arrivalFacts(String date) {
    return 'Valuta e prefisso da fonti pubbliche, aggiornati al $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Dove trovare contanti e una SIM o eSIM per $country non è ancora stato verificato.';
  }

  @override
  String get arrivalScamsTitle => 'Truffe e usanze';

  @override
  String arrivalScamsNone(String country) {
    return 'Le truffe più comuni e le usanze locali per $country non sono ancora state verificate, quindi non vengono mostrate invece di essere indovinate.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy non conosce ancora il paese di questo viaggio, quindi non c\'è una guida all\'arrivo.';

  @override
  String get sosTitle => 'Aiuto rapido';

  @override
  String get sosSetupTitle => 'SOS discreto';

  @override
  String get sosHelpNote =>
      'Un modo nascosto per condividere dove sei, una finta chiamata, i numeri di emergenza';

  @override
  String get sosIntro =>
      'Per quando non puoi chiamare apertamente. L\'aiuto rapido condivide dove sei con il tuo contatto di sicurezza per un tempo limitato, può mostrare una finta chiamata in arrivo per aiutarti ad andartene e mette i numeri di emergenza a un tocco. Non fa alcun suono e non chiama mai nessuno da solo.';

  @override
  String get sosHowTitle => 'Come aprire l\'aiuto rapido';

  @override
  String get sosHowIcon =>
      'Tieni premuta l\'icona di TravelBuddy nella schermata Home, poi scegli Aiuto rapido';

  @override
  String get sosHowHelp => 'Oppure tieni premuto Aiuto in fondo all\'app';

  @override
  String get sosWhoTitle => 'Chi viene avvisato';

  @override
  String get sosNoContactSetup =>
      'Nessun contatto di sicurezza. Aggiungine uno: conferma il suo indirizzo e-mail una volta, poi riceve un link alla tua posizione se usi l\'aiuto rapido.';

  @override
  String get sosSetUp => 'Aggiungi un contatto di sicurezza';

  @override
  String get sosShareOffSetup =>
      'La condivisione via e-mail non è ancora attiva. Nel frattempo l\'aiuto rapido ti propone di inviare la tua posizione con un messaggio.';

  @override
  String get sosShareFor => 'Condividi la mia posizione per';

  @override
  String sosMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get sosCallerTitle => 'Finta chiamata da';

  @override
  String get sosCallerDefault => 'Casa';

  @override
  String get sosCallerHint => 'Il nome mostrato dalla finta chiamata';

  @override
  String get sosTryCall => 'Prova la finta chiamata';

  @override
  String get sosTry => 'Prova l\'aiuto rapido (non viene inviato nulla)';

  @override
  String get sosFakeCall => 'Finta chiamata in arrivo';

  @override
  String get sosNeverDials =>
      'Qui niente chiama nessuno da solo e la pagina non fa alcun suono.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Condivisione della posizione con $name tra $seconds s';
  }

  @override
  String get sosCancel => 'Annulla';

  @override
  String get sosCancelled => 'Annullato. Non è stato inviato nulla.';

  @override
  String get sosStarting => 'Condivisione della posizione…';

  @override
  String sosSharing(String name, String time) {
    return 'La tua posizione è condivisa con $name fino alle $time';
  }

  @override
  String sosSent(String name, String time) {
    return '$name ha ricevuto un link via e-mail alle $time.';
  }

  @override
  String sosNotSent(String name) {
    return 'Non è stato possibile inviare l\'e-mail a $name. Invia la posizione anche con un messaggio.';
  }

  @override
  String get sosStop => 'Interrompi la condivisione';

  @override
  String get sosEnded => 'Condivisione interrotta. Non viene inviato altro.';

  @override
  String get sosQueued =>
      'Nessuna connessione. La tua posizione verrà condivisa appena c\'è, finché TravelBuddy è aperta.';

  @override
  String get sosNoContact =>
      'Nessun contatto di sicurezza impostato: la tua posizione non può essere condivisa via e-mail.';

  @override
  String sosNotConfirmed(String name) {
    return '$name non ha ancora confermato l\'indirizzo e-mail, quindi non si può inviare nulla.';
  }

  @override
  String get sosShareOff => 'La condivisione via e-mail non è ancora attiva.';

  @override
  String get sosShareFailed =>
      'Questa volta la condivisione non ha funzionato.';

  @override
  String get sosMessageNote =>
      'Puoi inviare tu la tua posizione con la tua app di messaggi.';

  @override
  String get sosSendMessage => 'Invia la mia posizione con un messaggio';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'Ho bisogno di aiuto. Sono qui: $link (alle $time, con una precisione di circa $meters m).';
  }

  @override
  String get sosMessageNoPlace =>
      'Ho bisogno di aiuto. Il mio telefono non è riuscito a trovare dove sono.';

  @override
  String get sosTrialNote =>
      'Una prova: non viene inviato nulla a nessuno. Ecco come appare l\'aiuto rapido.';

  @override
  String get fakeIncoming => 'Chiamata in arrivo';

  @override
  String get fakeAccept => 'Rispondi';

  @override
  String get fakeDecline => 'Rifiuta';

  @override
  String get fakeEnd => 'Chiudi';

  @override
  String get privacySos =>
      'L\'aiuto rapido, solo quando lo usi: la tua posizione va al server di TravelBuddy e il tuo contatto di sicurezza riceve un\'e-mail con un link, aggiornata mentre l\'app è aperta, fino all\'ora scelta. Poi viene cancellata.';
}
