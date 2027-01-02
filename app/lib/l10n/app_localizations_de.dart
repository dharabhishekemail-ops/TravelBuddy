// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'Dein Guide ist ein KI-Begleiter, kein Mensch.';

  @override
  String get translationNotice =>
      'Diese Sprache wurde von einer KI übersetzt und noch nicht von Muttersprachlern geprüft.';

  @override
  String get navCompanion => 'Guide';

  @override
  String get navTrip => 'Reise';

  @override
  String get navWallet => 'Wallet';

  @override
  String get navHelp => 'Hilfe';

  @override
  String get navMore => 'Mehr';

  @override
  String get screenWelcome => 'Willkommen';

  @override
  String get screenCompanion => 'Guide';

  @override
  String get screenTripAndMap => 'Reise und Karte';

  @override
  String get screenInterpreter => 'Dolmetscher';

  @override
  String get screenWalletAndScan => 'Wallet und Scan';

  @override
  String get screenHelpAndReminders => 'Hilfe und Erinnerungen';

  @override
  String get screenPassAndOffers => 'Pass und Angebote';

  @override
  String get screenSettings => 'Einstellungen';

  @override
  String get purposeCompanion =>
      'Sprechen, dolmetschen, scannen oder um Hilfe bitten. Deine aktuelle Reise bleibt im Blick.';

  @override
  String get purposeTrip =>
      'Dein Reiseplan, deine Routen und der nächste Schritt.';

  @override
  String get purposeInterpreter =>
      'Sprich mit jemandem in seiner Sprache, beide Seiten auf dem Bildschirm.';

  @override
  String get purposeWallet =>
      'Tickets und Pässe im Original gespeichert und offline bereit.';

  @override
  String get purposeHelp =>
      'Notrufnummern und Hilfe, die ohne Verbindung und ohne Pass funktionieren.';

  @override
  String get purposePass =>
      'Dein Reisepass, dein Verbrauch und Angebote, wenn du sie sehen möchtest.';

  @override
  String get comingLater => 'Dieser Teil kommt in einer späteren Testversion.';

  @override
  String get helpFindNumbers => 'Notrufnummern für jedes Land';

  @override
  String get coverageTitle => 'Wo TravelBuddy helfen kann';

  @override
  String get coverageSubtitle =>
      'Jedes Land und Gebiet mit seinem Abdeckungsstatus';

  @override
  String get coverageSearchHint => 'Land oder Gebiet suchen';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString Länder und Gebiete, $languagesString Sprachen. Daten vom $date.';
  }

  @override
  String get coverageLoadError =>
      'Die Abdeckungsdaten konnten nicht gelesen werden.';

  @override
  String get layerAvailable => 'Verfügbar, noch nicht geprüft';

  @override
  String get layerReviewed => 'Von Einheimischen geprüft';

  @override
  String get layerVerified => 'Auf einer echten Reise bestätigt';

  @override
  String get chipAvailable => 'Verfügbar';

  @override
  String get chipReviewed => 'Geprüft';

  @override
  String get chipVerified => 'Bestätigt';

  @override
  String get layerAvailableExplain =>
      'Die App funktioniert hier mit öffentlichen Daten und KI. Für diesen Ort hat sie noch niemand geprüft.';

  @override
  String get layerReviewedExplain =>
      'Eine Person, die die Landessprache spricht, hat Notfall-, Kauf- und Sicherheitsinformationen geprüft.';

  @override
  String get layerVerifiedExplain =>
      'Eine echte reisende Person hat TravelBuddy hier genutzt, und der Kernablauf hat funktioniert.';

  @override
  String get fieldRegion => 'Weltregion';

  @override
  String get fieldCapital => 'Hauptstadt';

  @override
  String get fieldCallingCode => 'Ländervorwahl';

  @override
  String get fieldCurrency => 'Währung';

  @override
  String get fieldLanguages => 'Amtssprachen';

  @override
  String get fieldTimeZones => 'Zeitzonen';

  @override
  String get emergencyTitle => 'Notrufnummern';

  @override
  String get emergencyAllServices => 'Alle Dienste';

  @override
  String get emergencyPolice => 'Polizei';

  @override
  String get emergencyAmbulance => 'Rettungsdienst';

  @override
  String get emergencyFire => 'Feuerwehr';

  @override
  String get emergencyNotes => 'Hinweise';

  @override
  String get emergencyUnknown =>
      'Für dieses Gebiet unbekannt. Frag vor Ort oder beim Netzbetreiber nach, bevor du sie brauchst.';

  @override
  String get emergencyReviewed => 'Mit der offiziellen Quelle abgeglichen.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Am $date aus einer öffentlichen Quelle übernommen; noch nicht von Einheimischen geprüft.';
  }

  @override
  String emergencyCall(String number) {
    return '$number anrufen';
  }

  @override
  String get availabilityTitle => 'Verfügbarkeit';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'ÖPNV-Routen';

  @override
  String get valueUnknown => 'unbekannt';

  @override
  String get valueYes => 'ja';

  @override
  String get valueNo => 'nein';

  @override
  String get valueNone => 'keine';

  @override
  String get valuePartial => 'teilweise';

  @override
  String get valueLimited => 'eingeschränkt';

  @override
  String get settingsLanguage => 'App-Sprache';

  @override
  String get settingsLanguageSystem => 'Wie das Telefon';

  @override
  String get settingsTheme => 'Erscheinungsbild';

  @override
  String get themeSystem => 'Wie das Telefon';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get settingsTextSize => 'Textgröße';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Bewegung reduzieren';

  @override
  String get settingsReduceMotionHint =>
      'Weniger Animationen. Das Gesicht des Guides bleibt still.';

  @override
  String get settingsAbout => 'Info und Datenquellen';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutData =>
      'Länderdaten nach mledoze/countries (Open Database License). Notrufnummern nach Wikipedia (CC BY-SA 4.0). Zeitzonen aus der IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Open-Source-Lizenzen';

  @override
  String get welcomeHeadline => 'Dein Freund vor Ort, wohin du auch reist';

  @override
  String get welcomeStart => 'Reise starten';

  @override
  String get welcomeLater => 'Erst mal umsehen';

  @override
  String get tripEmptyTitle => 'Noch keine Reise';

  @override
  String get tripEmptyBody =>
      'Sag TravelBuddy, wohin du reist. Dein Standort wird nicht benötigt.';

  @override
  String get tripNew => 'Neue Reise';

  @override
  String get tripEdit => 'Reise bearbeiten';

  @override
  String get tripDestination => 'Reiseziel';

  @override
  String get tripDestinationPick => 'Land oder Gebiet wählen';

  @override
  String get tripPlace => 'Erster Ort, an dem du bist';

  @override
  String get tripPlaceHint =>
      'Stadt, Viertel oder Adresse, zum Beispiel Asakusa';

  @override
  String get tripDates => 'Reisedaten';

  @override
  String get tripDatesNotSet => 'Noch keine Daten';

  @override
  String tripDatesRange(String start, String end) {
    return '$start bis $end';
  }

  @override
  String get tripChooseDates => 'Daten wählen';

  @override
  String get tripClearDates => 'Daten löschen';

  @override
  String get tripTravelers => 'Wer reist mit';

  @override
  String get tripReplyLanguage => 'Der Guide spricht mit dir auf';

  @override
  String get tripLocalLanguage => 'Dolmetschen mit Einheimischen auf';

  @override
  String get languageSameAsApp => 'Wie die App';

  @override
  String get tripSave => 'Reise speichern';

  @override
  String get tripDelete => 'Reise löschen';

  @override
  String tripDeleteConfirm(String title) {
    return '$title löschen? Die Reisenden bleiben gespeichert.';
  }

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get actionSave => 'Speichern';

  @override
  String get tripActive => 'Aktuelle Reise';

  @override
  String get tripMakeActive => 'Zur aktuellen Reise machen';

  @override
  String get tripOtherTrips => 'Weitere Reisen';

  @override
  String get tripNeedsDestination => 'Wähle zuerst ein Reiseziel.';

  @override
  String tripOverlapWarning(String title) {
    return 'Diese Daten überschneiden sich mit $title. Prüfe, ob du die richtige Reise geöffnet hast.';
  }

  @override
  String get tripDataRecovered =>
      'Einige gespeicherte Reisen konnten nicht gelesen werden und wurden auf diesem Telefon beiseitegelegt. Prüf deine Reisen und füg fehlende hinzu.';

  @override
  String get travelerAdd => 'Reisende Person hinzufügen';

  @override
  String get travelerName => 'Name';

  @override
  String get travelerLabel => 'Zusatz (optional)';

  @override
  String get travelerLabelHint => 'Zum Beispiel Mama oder ein Nachname';

  @override
  String travelerDuplicate(String name) {
    return 'Jemand namens $name ist schon gespeichert. Füge einen Zusatz hinzu, damit die Tickets nie verwechselt werden.';
  }

  @override
  String get travelerStepFree => 'Braucht stufenlose Wege';

  @override
  String get travelerYou => 'Du';

  @override
  String companionActiveTrip(String title) {
    return 'Aktuelle Reise: $title';
  }

  @override
  String get companionNoTrip =>
      'Keine aktuelle Reise. Wähle oder starte eine unter Reise.';

  @override
  String get factLive => 'Live';

  @override
  String get factScheduled => 'Laut Fahrplan';

  @override
  String get factCached => 'Zuletzt bekannt';

  @override
  String get factEstimated => 'Schätzung';

  @override
  String get factUnknown => 'Unbekannt';

  @override
  String factCheckedAt(String time) {
    return 'geprüft um $time';
  }

  @override
  String factSource(String name) {
    return 'Quelle: $name';
  }

  @override
  String get factLiveUnavailable => 'Live-Status nicht verfügbar';

  @override
  String get medTitle => 'Medikamenten-Erinnerungen';

  @override
  String get medSubtitle =>
      'Dein eigener Plan, pünktlich erinnert, auch offline';

  @override
  String get medNotAdvice =>
      'Erinnerungen folgen dem Plan, den du eingibst. TravelBuddy gibt keinen medizinischen Rat. Frag eine Ärztin, einen Arzt oder die Apotheke, bevor du einen Plan änderst.';

  @override
  String get medAdd => 'Medikamenten-Erinnerung hinzufügen';

  @override
  String get medEmpty => 'Noch keine Medikamenten-Erinnerungen.';

  @override
  String get medLabel => 'Name des Medikaments, genau wie auf der Packung';

  @override
  String get medInstructions => 'Anweisungen von Arzt oder Apotheke';

  @override
  String get medInstructionsHint =>
      'Wird genau so gespeichert, wie du es eingibst; die App ändert es nie';

  @override
  String get medTimes => 'Uhrzeiten';

  @override
  String get medAddTime => 'Uhrzeit hinzufügen';

  @override
  String get medZone => 'Zeitzone dieser Uhrzeiten';

  @override
  String get medZoneInvalid => 'Wähle eine Zeitzone aus der Liste.';

  @override
  String get medUsePhoneZone => 'Zeitzone dieses Telefons verwenden';

  @override
  String get medNeedTime => 'Füge mindestens eine Uhrzeit hinzu.';

  @override
  String get medNeedLabel => 'Gib den Namen des Medikaments ein.';

  @override
  String medSimilar(String label) {
    return 'Das ähnelt $label, das schon gespeichert ist. Prüfe beides, bevor du bestätigst.';
  }

  @override
  String get medReplacement => 'Während der Reise einen anderen Plan verwenden';

  @override
  String get medReplacementHint =>
      'Nur wenn Arzt oder Apotheke dir einen für diese Reise gegeben haben.';

  @override
  String get medReview => 'Prüfen und bestätigen';

  @override
  String get medReviewIntro =>
      'Lies das sorgfältig. Erinnerungen beginnen erst nach deiner Bestätigung.';

  @override
  String get medConfirm => 'Bestätigen und Erinnerungen einschalten';

  @override
  String get medChange => 'Ändern';

  @override
  String get medDraft => 'Nicht bestätigt: keine Erinnerungen';

  @override
  String get medOn => 'Erinnerungen an';

  @override
  String get medTripScheduleActive => 'Reiseplan wird verwendet';

  @override
  String get medToday => 'Letzte und nächste 24 Stunden';

  @override
  String medPreview(String time, String place) {
    return 'Das ist $time in $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'Das ist $time am nächsten Tag in $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'Das ist $time am Vortag in $place';
  }

  @override
  String get medStatusUpcoming => 'Demnächst';

  @override
  String get medStatusDue => 'Jetzt fällig';

  @override
  String get medStatusSnoozed => 'Später erinnern';

  @override
  String get medStatusTaken => 'Genommen';

  @override
  String get medStatusDismissed => 'Geschlossen, nicht als genommen markiert';

  @override
  String get medStatusMissed =>
      'Verpasst. Prüfe deinen Plan oder frag eine Fachperson, bevor du eine Dosis verspätet nimmst.';

  @override
  String get medTaken => 'Genommen';

  @override
  String get medSnooze => 'In 10 Min. erinnern';

  @override
  String get medDismiss => 'Schließen';

  @override
  String get medShowNames => 'Medikamentennamen in Benachrichtigungen anzeigen';

  @override
  String get medShowNamesHint =>
      'Aus: Der Sperrbildschirm sagt nur, dass es Zeit für deine Routine ist.';

  @override
  String get medClockChange => 'Durch Zeitumstellung verschoben';

  @override
  String get medDelete => 'Erinnerung löschen';

  @override
  String medDeleteConfirm(String label) {
    return '$label und den Verlauf löschen?';
  }

  @override
  String get notifGenericTitle => 'Routine-Erinnerung';

  @override
  String get notifGenericBody => 'Es ist Zeit für deine Routine.';

  @override
  String notifNamedTitle(String label) {
    return 'Zeit für $label';
  }

  @override
  String get medDeliveryOff =>
      'Benachrichtigungen von TravelBuddy sind aus, daher erscheinen Erinnerungen nur in der App. Du kannst sie in den Einstellungen des Telefons erlauben.';

  @override
  String get medDeliveryLate =>
      'Auf diesem Telefon können Erinnerungen ein paar Minuten zu spät kommen. Erlaube TravelBuddy in den Einstellungen Wecker und Erinnerungen, damit sie pünktlich kommen.';

  @override
  String get medDeliveryNotAsked =>
      'Beim Bestätigen eines Plans wird um die Erlaubnis für Benachrichtigungen gebeten.';

  @override
  String get medRecovered =>
      'Einige gespeicherte Erinnerungen konnten nicht gelesen werden und wurden auf diesem Telefon beiseitegelegt. Prüfe deine Liste und ergänze fehlende.';

  @override
  String get medNextDoses => 'Nächste Einnahmen nach der Bestätigung';

  @override
  String medLastTaken(String when) {
    return 'Zuletzt als genommen markiert: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'Du hast eine Einnahme am $when als genommen markiert. Prüfe den Plan von Arzt oder Apotheke, bevor du die erste Dosis dieses Plans nimmst.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Erinnerungen auf dem Telefon sind bis $date eingestellt. Öffnest du TravelBuddy vorher, werden die nächsten eingestellt.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Bestätigt: Erinnerungen erscheinen nur in der App';

  @override
  String get setAsideDelete => 'Beiseitegelegte Kopie löschen';

  @override
  String get saveFailed =>
      'Speichern fehlgeschlagen. Bitte versuch es noch einmal.';

  @override
  String get childCardLost => 'Ich habe mich verlaufen. Bitte hilf mir.';

  @override
  String childCardName(String name) {
    return 'Ich heiße $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Alter: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Allergien und medizinische Hinweise: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Bitte ruf meine Eltern an: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Wir wohnen in: $stay';
  }

  @override
  String get childCardsTitle => 'Kinderkarten';

  @override
  String get childCardsSubtitle =>
      'Eine Karte in der Landessprache für ein verlorenes Kind. Funktioniert offline.';

  @override
  String get childCardAdd => 'Kind hinzufügen';

  @override
  String get childCardEditTitle => 'Kinderkarte';

  @override
  String get childCardFieldName => 'Name des Kindes';

  @override
  String get childCardFieldAge => 'Alter (optional)';

  @override
  String get childCardFieldNotes =>
      'Allergien und medizinische Hinweise (optional)';

  @override
  String get childCardFieldPhone => 'Telefonnummer eines Elternteils';

  @override
  String get childCardFieldStay => 'Wo ihr wohnt (optional)';

  @override
  String get childCardPhotoTake => 'Foto aufnehmen';

  @override
  String get childCardPhotoChoose => 'Foto auswählen';

  @override
  String get childCardPhotoRemove => 'Foto entfernen';

  @override
  String get childCardShare => 'Teilen oder drucken';

  @override
  String get childCardNoTrip =>
      'Wähl eine aktive Reise, damit die Karte auch in der Landessprache erscheint.';

  @override
  String childCardNoLocal(String language) {
    return 'Die Karte ist noch nicht auf $language verfügbar und wird daher auf Englisch angezeigt.';
  }

  @override
  String get childCardNeedName => 'Gib den Namen des Kindes ein.';

  @override
  String get childCardNeedPhone => 'Gib eine Telefonnummer zum Anrufen ein.';

  @override
  String get childCardAgeInvalid => 'Gib ein Alter von 0 bis 17 ein.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'Karte für $name löschen? Das Foto wird ebenfalls gelöscht.';
  }

  @override
  String get childCardPrivacy =>
      'Auf diesem Telefon gespeichert. TravelBuddy sendet sie nirgendwohin, außer du teilst sie; die eigene Sicherung deines Telefons kann sie aber enthalten.';

  @override
  String get childCardEmpty => 'Noch keine Kinderkarten.';

  @override
  String get childCardEdit => 'Karte bearbeiten';

  @override
  String get childCardRecovered =>
      'Einige gespeicherte Kinderkarten konnten nicht gelesen werden und wurden auf diesem Telefon beiseitegelegt. Prüf die Liste und füg fehlende hinzu.';

  @override
  String get childCardShareFailed =>
      'Die Karte konnte nicht geteilt werden. Bitte versuch es noch einmal.';

  @override
  String get childCardNoLocalKnown =>
      'Für dieses Reiseziel ist keine Landessprache bekannt, daher wird die Karte auf Englisch angezeigt.';

  @override
  String get navToday => 'Heute';

  @override
  String get navTrips => 'Reisen';

  @override
  String navTalk(String name) {
    return 'Lerne $name kennen';
  }

  @override
  String get aiGuideLabel => 'KI-Guide';

  @override
  String get todayNoTrip => 'Wohin geht es?';

  @override
  String get todayStartTrip => 'Reise beginnen';

  @override
  String get todaySeeTrip => 'Meine Reise ansehen';

  @override
  String guideGreeting(String name) {
    return 'Hallo! Ich bin $name, dein KI-Guide. Ich helfe dir, den Weg zu finden, mit Menschen zu sprechen und auf deiner Reise sicher zu bleiben.';
  }

  @override
  String get guideHear => 'Guide anhören';

  @override
  String get guideStop => 'Stopp';

  @override
  String get guidePreviewNote =>
      'Vorschau: das Gesicht deines KI-Guides mit der Stimme deines Telefons. Gespräche folgen später.';

  @override
  String get guideVoiceFallback =>
      'Dein Telefon hat noch keine Stimme für diese Sprache, deshalb spricht der Guide Englisch.';

  @override
  String get todayPickTrip => 'Auf welcher Reise sind wir?';

  @override
  String get todayChooseTrip => 'Reise auswählen';

  @override
  String get guideNoVoice =>
      'Auf diesem Telefon ist keine Stimme zum Sprechen installiert, deshalb zeigt der Guide seine Worte nur als Untertitel.';

  @override
  String get childCardDeleteWaiting =>
      'Das Foto wird noch gespeichert, daher wurde die Karte nicht gelöscht. Tippe gleich noch einmal auf Löschen.';

  @override
  String linaAndYou(String name) {
    return '$name und du';
  }

  @override
  String get linaAndYouHint =>
      'Ihr Name, wie sie dich nennt und was sie sich merkt';

  @override
  String get guideNotPerson => 'Deine KI-Begleiterin, kein Mensch';

  @override
  String get guideNameLabel => 'Ihr Name';

  @override
  String guideNameHint(String name) {
    return 'Leer lassen für $name.';
  }

  @override
  String get callMeLabel => 'Wie sie dich nennt';

  @override
  String get callMeNotSet => 'Nicht festgelegt';

  @override
  String get callMeHint =>
      'Auf diesem Telefon gespeichert. Die Sicherung deines Telefons kann es enthalten.';

  @override
  String get toneLabel => 'Wie sie spricht';

  @override
  String get toneFriendly => 'Freundlich';

  @override
  String get toneProfessional => 'Sachlich';

  @override
  String get tonePlayful => 'Verspielt';

  @override
  String toneNote(String name) {
    return '$name nutzt das, sobald sie mit dir sprechen kann.';
  }

  @override
  String memoriesTitle(String name) {
    return 'Was $name sich merkt';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Auf diesem Telefon gespeichert; die eigene Sicherung deines Telefons kann es enthalten. Während du mit $name sprichst, liest sie es, wenn es hilft, und es geht mit eurem Gespräch an Googles Gemini. Lösche jederzeit, was du willst.';
  }

  @override
  String get memoriesEmpty =>
      'Noch nichts. Füge hinzu, was sie wissen soll, etwa eine Allergie oder dein Lieblingsessen.';

  @override
  String get memoryAdd => 'Etwas hinzufügen';

  @override
  String get memoryAddHint => 'Zum Beispiel: Ich habe eine Nussallergie';

  @override
  String get memoryForget => 'Vergessen';

  @override
  String get memoriesForgetAll => 'Alles vergessen';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'Soll $name alles vergessen, was sie sich gemerkt hat? Das lässt sich nicht rückgängig machen.';
  }

  @override
  String get memoryForgotten => 'Vergessen';

  @override
  String get actionUndo => 'Rückgängig';

  @override
  String memoriesFull(String name) {
    return '$name merkt sich bis zu 50 Dinge. Lösche eines, um ein neues hinzuzufügen.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Hallo, $you! Ich bin $name, dein KI-Guide. Ich helfe dir, den Weg zu finden, mit Menschen zu sprechen und auf deiner Reise sicher zu bleiben.';
  }

  @override
  String guideRecovered(String name) {
    return 'Einiges, was $name sich gemerkt hat, war nicht lesbar und wurde auf diesem Telefon beiseitegelegt. Prüfe die Liste und ergänze, was fehlt.';
  }

  @override
  String get undoChangedSince =>
      'Das hat sich inzwischen geändert und lässt sich nicht mehr rückgängig machen.';

  @override
  String helpEmergencyIn(String country) {
    return 'Notfall in $country';
  }

  @override
  String get helpNoTrip =>
      'Lege eine Reise mit Reiseziel an, dann stehen die Notrufnummern dieses Landes hier. Die Nummern jedes Landes findest du mit einem Tipp weiter unten.';

  @override
  String get helpAllCountries => 'Notrufnummern für jedes Land';

  @override
  String get helpDialerNote =>
      'Eine Taste öffnet die Telefon-App mit eingetragener Nummer; anrufen musst du selbst. Funktioniert offline.';

  @override
  String helpCannotCall(String number) {
    return 'Dieses Gerät kann keinen Anruf öffnen. Wähle $number von einem Telefon.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Auch: $number';
  }

  @override
  String faceTestOpen(String name) {
    return '${name}s Videogesicht ausprobieren (Test)';
  }

  @override
  String get faceTestTitle => 'Videogesicht (Test)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'Ein Test eines realistischen Gesichts, das mit ${name}s Live-Stimme spricht. Er nutzt das Internet, und eine Sitzung dauert höchstens $minutes Minuten.';
  }

  @override
  String get faceTestStart => 'Starten';

  @override
  String faceTestSayHello(String name) {
    return '$name bitten, Hallo zu sagen';
  }

  @override
  String get faceTestHelloPrompt =>
      'Bitte begrüße mich herzlich in ein oder zwei kurzen Sätzen und sag mir, wobei du mir auf meiner Reise helfen kannst.';

  @override
  String get faceTestConnecting => 'Verbindung wird hergestellt…';

  @override
  String get faceTestEnded => 'Die Sitzung ist beendet.';

  @override
  String get faceTestUnavailable =>
      'Das Videogesicht ist gerade nicht verfügbar. Bitte versuche es später noch einmal.';

  @override
  String get faceTestLimit =>
      'Die Videogesicht-Sitzungen für heute sind aufgebraucht. Bitte versuche es morgen wieder.';

  @override
  String get faceTestOffline =>
      'Keine Verbindung. Prüfe das Internet und versuche es erneut.';

  @override
  String guideVoiceNote(String name) {
    return 'Online spricht $name mit einer natürlichen KI-Stimme, sonst mit der Stimme deines Telefons.';
  }

  @override
  String convTalk(String name) {
    return 'Mit $name sprechen';
  }

  @override
  String get convStart => 'Gespräch beginnen';

  @override
  String get convEnd => 'Gespräch beenden';

  @override
  String get convConnecting => 'Verbindung wird hergestellt…';

  @override
  String get convListening => 'Ich höre zu… sprich, wann du möchtest.';

  @override
  String convSpeaking(String name) {
    return '$name spricht…';
  }

  @override
  String get convInterrupt => 'Unterbrechen';

  @override
  String get convEnded => 'Das Gespräch ist beendet.';

  @override
  String convUnavailable(String name) {
    return 'Ein Gespräch mit $name ist gerade nicht möglich. Bitte versuche es später noch einmal.';
  }

  @override
  String get convLimit =>
      'Die Gespräche für heute sind aufgebraucht. Bitte versuche es morgen wieder.';

  @override
  String convMicDenied(String name) {
    return 'Das Mikrofon ist für TravelBuddy ausgeschaltet. Du kannst $name stattdessen schreiben oder das Mikrofon in den Einstellungen des Telefons erlauben.';
  }

  @override
  String convTypeHint(String name) {
    return 'An $name schreiben';
  }

  @override
  String get convSend => 'Senden';

  @override
  String get convYou => 'Du';

  @override
  String convPrivacy(String name) {
    return '$name ist eine KI. Was du sagst, geht an Gemini von Google, um beantwortet zu werden; der Server von TravelBuddy erhält es nicht.';
  }

  @override
  String get walletIntro =>
      'Tickets, Pässe und Buchungen, auf diesem Telefon gespeichert. Sie öffnen sich ohne Internet.';

  @override
  String get walletAdd => 'Ticket oder Pass hinzufügen';

  @override
  String get walletEmpty =>
      'Noch nichts hier. Füge ein Foto eines Tickets, Passes oder einer Buchung hinzu, um es dabeizuhaben.';

  @override
  String get walletSectionReady => 'Jetzt nutzbar';

  @override
  String get walletSectionUpcoming => 'Demnächst';

  @override
  String get walletSectionPast => 'Benutzt oder abgelaufen';

  @override
  String get walletKindTicket => 'Ticket';

  @override
  String get walletKindPass => 'Pass';

  @override
  String get walletKindBooking => 'Buchung';

  @override
  String get walletKindDocument => 'Dokument';

  @override
  String get walletStatusValid => 'Gültig';

  @override
  String get walletStatusUpcoming => 'Noch nicht gültig';

  @override
  String get walletStatusExpired => 'Abgelaufen';

  @override
  String get walletStatusUsed => 'Benutzt';

  @override
  String walletExpiredBanner(String date) {
    return 'Abgelaufen am $date. Nicht mehr gültig.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Gültig ab $date.';
  }

  @override
  String get walletUsedBanner => 'Du hast dies als benutzt markiert.';

  @override
  String get walletMarkUsed => 'Als benutzt markieren';

  @override
  String get walletMarkNotUsed => 'Als nicht benutzt markieren';

  @override
  String get walletEdit => 'Bearbeiten';

  @override
  String get walletEditTitle => 'Ticket oder Pass';

  @override
  String get walletFieldKind => 'Was es ist';

  @override
  String get walletFieldTitle => 'Name';

  @override
  String get walletFieldTitleHint => 'Zum Beispiel: Zug Tokio nach Kyoto';

  @override
  String get walletFieldHolder => 'Für wen';

  @override
  String get walletFieldHolderHint => 'Leer lassen, wenn es deins ist';

  @override
  String get walletFieldNotes => 'Buchungsnummer, Sitzplatz, Notizen';

  @override
  String get walletDates => 'Gültigkeitstage';

  @override
  String get walletDatesNone => 'Keine Daten festgelegt';

  @override
  String get walletDatesChoose => 'Daten wählen';

  @override
  String get walletDatesClear => 'Daten entfernen';

  @override
  String get walletNeedTitle => 'Gib einen Namen ein.';

  @override
  String get walletPrivacy =>
      'Bleibt nur auf diesem Telefon. Das Foto wird genau so aufbewahrt, wie es aufgenommen wurde.';

  @override
  String walletDeleteConfirm(String title) {
    return '$title und das Foto löschen?';
  }

  @override
  String get walletRecovered =>
      'Einige gespeicherte Wallet-Einträge konnten nicht gelesen werden und wurden auf diesem Telefon beiseitegelegt. Prüfe die Liste und ergänze fehlende.';

  @override
  String get walletNoPhoto => 'Kein Foto';

  @override
  String get walletPhotoHint =>
      'Zum Zoomen mit zwei Fingern ziehen. Kann ein Scanner es nicht lesen, erhöhe die Bildschirmhelligkeit.';

  @override
  String get walletDeleteWaiting =>
      'Das Foto wird noch gespeichert, daher wurde der Eintrag nicht gelöscht. Versuch es gleich noch einmal.';

  @override
  String walletForHolder(String name) {
    return 'Für $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'Ab $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'Bis $date';
  }

  @override
  String interpIntro(String name) {
    return 'Sprecht abwechselnd, einen Satz nach dem anderen. $name sagt jeden Satz in der anderen Sprache, laut und auf dem Bildschirm.';
  }

  @override
  String get interpYouSpeak => 'Du sprichst';

  @override
  String get interpTheySpeak => 'Die andere Person spricht';

  @override
  String get interpChoose => 'Sprache wählen';

  @override
  String get interpSwap => 'Sprachen tauschen';

  @override
  String get interpSame => 'Wähle zwei verschiedene Sprachen.';

  @override
  String get interpStart => 'Dolmetschen starten';

  @override
  String get interpHeard => 'Gehört';

  @override
  String get interpTranslation => 'Übersetzung';

  @override
  String get interpTypeHint => 'Zum Übersetzen tippen';

  @override
  String interpPrivacy(String name) {
    return '$name ist eine KI und kann sich irren: Bei medizinischen, rechtlichen oder Sicherheitsfragen bestätige es mit einer Fachperson. Was gesagt wird, geht zur Übersetzung an Gemini von Google; der Server von TravelBuddy erhält es nicht.';
  }

  @override
  String get tripFindFlights => 'Flüge suchen';

  @override
  String get tripFindStays => 'Unterkünfte suchen';

  @override
  String get tripHandoffNote =>
      'Öffnet die Website des Anbieters. Preise, Buchung und Bezahlung liegen dort; TravelBuddy ist nicht Teil der Buchung.';

  @override
  String get tripHandoffFailed =>
      'Die Website konnte nicht geöffnet werden. Bitte versuch es erneut.';

  @override
  String get budgetTitle => 'Reisebudget';

  @override
  String get budgetOpen => 'Budget';

  @override
  String budgetCardTotal(String amount) {
    return 'Budget: $amount';
  }

  @override
  String get budgetCardNoDates =>
      'Budget festgelegt: Daten hinzufügen für die Summe';

  @override
  String get budgetIntro =>
      'Deine eigenen Schätzungen in einer Währung. TravelBuddy rechnet sie genau zusammen; Preise auf Buchungsseiten können abweichen.';

  @override
  String get budgetCurrency => 'Währung';

  @override
  String get budgetFlights => 'Flüge, pro Person';

  @override
  String get budgetStay => 'Unterkunft, pro Nacht';

  @override
  String get budgetTransport => 'Nahverkehr, pro Person und Tag';

  @override
  String get budgetFood => 'Essen, pro Person und Tag';

  @override
  String get budgetActivities => 'Aktivitäten und Eintritte, insgesamt';

  @override
  String budgetMargin(int percent) {
    return 'Puffer für Unvorhergesehenes: $percent %';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen',
      one: '1 Person',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nächte',
      one: '1 Nacht',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Zwischensumme';

  @override
  String budgetMarginLine(int percent) {
    return 'Puffer $percent %';
  }

  @override
  String get budgetTotal => 'Summe';

  @override
  String get budgetNeedDates =>
      'Füge die Reisedaten hinzu, um Nächte und Tage zu zählen.';

  @override
  String get budgetRemove => 'Budget entfernen';

  @override
  String get budgetBadAmount => 'Verwende ganze Zahlen bis 100.000.000.';

  @override
  String get convTapToTalk => 'Zum Sprechen tippen';

  @override
  String get convTapToTalkHint =>
      'Für laute Orte: Das Mikrofon nimmt nur zwischen „Sprechen“ und „Fertig“ auf.';

  @override
  String get convSpeak => 'Sprechen';

  @override
  String get convDone => 'Fertig';

  @override
  String get convTapToSpeakStatus =>
      'Tippe auf „Sprechen“, wenn du bereit bist.';

  @override
  String get interpShowCard => 'Im Vollbild zeigen';

  @override
  String get privacyTitle => 'Deine Daten und Privatsphäre';

  @override
  String get privacySubtitle =>
      'Was auf diesem Telefon bleibt, was es verlässt, und wie du es löschst';

  @override
  String get privacyOnPhone => 'Nur auf diesem Telefon gespeichert';

  @override
  String privacyMemories(String name) {
    return 'Was $name sich merkt';
  }

  @override
  String get privacyLeaves => 'Was dein Telefon verlässt, nur wenn du es nutzt';

  @override
  String privacyLina(String name) {
    return 'Mit $name sprechen und der Dolmetscher: Was du sagst, geht an Googles Gemini, um beantwortet oder übersetzt zu werden, zusammen mit dem, was $name dafür aus der App liest, etwa eine Reise, ein Ticket, ein Medikament oder was sie sich gemerkt hat. Der Server von TravelBuddy erhält es nicht.';
  }

  @override
  String privacyFace(String name) {
    return 'Das Videogesicht von $name: Nur die Stimme von $name geht an Simli, das ihr Gesicht bewegt. Deine Stimme nicht.';
  }

  @override
  String get privacyServer =>
      'Der Server von TravelBuddy: ein zufälliger Installationscode, um die tägliche Nutzung zu zählen. Kein Name, keine Reise, keine Worte.';

  @override
  String get privacyBooking =>
      'Flüge und Unterkünfte finden: Was du suchst (Orte, Daten, Anzahl der Reisenden), geht über den Server von TravelBuddy an den Reiseanbieter Duffel; ein Buchungslink schickt es direkt an diese Seite, wenn du ihn antippst. Wenn du in der App buchst, gehen Namen, Geburtsdaten, E-Mail und Telefon der Reisenden auf demselben Weg an Duffel und die Fluglinie oder das Hotel. Unser Server speichert nichts davon.';

  @override
  String get privacyNoTracking =>
      'Keine Werbung, kein Tracking, keine Analysen.';

  @override
  String get privacyPermissions => 'Berechtigungen';

  @override
  String get privacyPermissionsText =>
      'Mikrofon, Kamera, Fotos und Mitteilungen werden erst angefragt, wenn sie gebraucht werden. Du kannst sie jederzeit ändern.';

  @override
  String get privacyOpenSettings => 'Telefoneinstellungen öffnen';

  @override
  String get privacyDelete => 'Alles löschen';

  @override
  String get privacyDeleteText =>
      'Löscht alles, was unter „Nur auf diesem Telefon gespeichert“ steht, mit Fotos, Erinnerungen und Sicherungskopien. Die Einstellungen bleiben.';

  @override
  String get privacyDeleteConfirm =>
      'Alles auf diesem Telefon löschen? Das lässt sich nicht rückgängig machen.';

  @override
  String get privacyDeleted => 'Alles ist gelöscht.';

  @override
  String get rideTitle => 'Fahrtnachweise';

  @override
  String get rideSubtitle =>
      'Vor einem Taxi oder Fahrdienst: Foto und Kennzeichen, bereit zum Teilen.';

  @override
  String get rideAdd => 'Fahrt festhalten';

  @override
  String get rideEmpty =>
      'Noch keine Fahrten. Fotografiere vor dem Einsteigen das Auto und notiere das Kennzeichen.';

  @override
  String get ridePlate => 'Kennzeichen';

  @override
  String get rideCar => 'Auto: Farbe, Marke, Firma';

  @override
  String get rideDriver => 'Name des Fahrers, falls angezeigt';

  @override
  String get rideNeedPlate => 'Gib das Kennzeichen ein.';

  @override
  String get rideShare => 'Mit jemandem teilen';

  @override
  String rideShareText(String time, String plate) {
    return 'Fahrt um $time: Kennzeichen $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Auto: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Fahrer: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Wird $days Tage auf diesem Telefon gespeichert und dann gelöscht. Geteilt wird nur, wenn du auf Teilen tippst.';
  }

  @override
  String get rideDeleteConfirm => 'Diesen Fahrtnachweis und sein Foto löschen?';

  @override
  String get meetTitle => 'Treffpunkt';

  @override
  String get meetHint =>
      'An einem belebten Ort einen Treffpunkt für den Fall wählen, dass ihr euch verliert. Jede Kinderkarte zeigt ihn, bis er endet.';

  @override
  String get meetSet => 'Treffpunkt festlegen';

  @override
  String get meetChange => 'Ändern';

  @override
  String get meetRemove => 'Entfernen';

  @override
  String get meetPlace => 'Wo ihr euch trefft';

  @override
  String get meetPlaceHint =>
      'Zum Beispiel: unter der großen Uhr in der Haupthalle';

  @override
  String get meetNote => 'So findet man ihn (optional)';

  @override
  String get meetUntil => 'Angezeigt bis';

  @override
  String get meetUntil2h => 'In 2 Stunden';

  @override
  String get meetUntil4h => 'In 4 Stunden';

  @override
  String get meetUntilToday => 'Heute Abend';

  @override
  String get meetUntilTomorrow => 'Morgen Abend';

  @override
  String get meetNeedPlace => 'Gib an, wo ihr euch trefft.';

  @override
  String meetActive(String time) {
    return 'Bis $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Treffpunkt: $place';
  }

  @override
  String get costTitle => 'Gemeinsame Kosten';

  @override
  String get costOpen => 'Ausgaben';

  @override
  String costCardTotal(String amount) {
    return 'Ausgegeben: $amount';
  }

  @override
  String get costIntro =>
      'Was die Gruppe ausgibt, zu gleichen Teilen unter den gewählten Personen. TravelBuddy rechnet genau und zeigt, wer wem was schuldet.';

  @override
  String get costAdd => 'Ausgabe hinzufügen';

  @override
  String get costEmpty => 'Noch keine Ausgaben.';

  @override
  String get costTotal => 'Insgesamt ausgegeben';

  @override
  String costOfBudget(String amount) {
    return 'von $amount Budget';
  }

  @override
  String costSettleIn(String currency) {
    return 'Abgerechnet in $currency';
  }

  @override
  String get costPeople => 'Wer zahlte, wer schuldet';

  @override
  String costGetsBack(String amount) {
    return 'Bekommt $amount zurück';
  }

  @override
  String costOwes(String amount) {
    return 'Schuldet $amount';
  }

  @override
  String get costEven => 'Ausgeglichen';

  @override
  String get costSettle => 'Zum Ausgleich';

  @override
  String costPays(String from, String to, String amount) {
    return '$from zahlt $to $amount';
  }

  @override
  String get costAllSettled => 'Alle sind ausgeglichen.';

  @override
  String get costEditTitle => 'Ausgabe';

  @override
  String get costWhat => 'Wofür';

  @override
  String get costAmount => 'Betrag';

  @override
  String costRate(String from, String to) {
    return '1 $from in $to';
  }

  @override
  String costRateNote(String date) {
    return 'Kurs von dir eingegeben am $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Gib den Kurs für $currency ein.';
  }

  @override
  String get costPaidBy => 'Bezahlt von';

  @override
  String get costSplit => 'Geteilt von';

  @override
  String get costKind => 'Art';

  @override
  String get costKindFlights => 'Flüge';

  @override
  String get costKindStay => 'Unterkunft';

  @override
  String get costKindTransport => 'Verkehr';

  @override
  String get costKindFood => 'Essen';

  @override
  String get costKindActivities => 'Aktivitäten';

  @override
  String get costKindOther => 'Sonstiges';

  @override
  String get costNeedTitle => 'Gib an, wofür.';

  @override
  String get costBadAmount => 'Gib einen Betrag wie 12,50 ein.';

  @override
  String get costNeedSplit => 'Wähle, wer teilt.';

  @override
  String get costDeleteConfirm => 'Diese Ausgabe entfernen?';

  @override
  String get costGetsBackShort => 'Bekommt zurück';

  @override
  String get costOwesShort => 'Schuldet';

  @override
  String get helpMoreDetails => 'Weitere Nummern';

  @override
  String linaDidChange(String name) {
    return '$name hat das geändert.';
  }

  @override
  String get tripPlan => 'Plan';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Anreise';

  @override
  String planDay(int n) {
    return 'Tag $n';
  }

  @override
  String planNote(String name, String date) {
    return 'Recherchiert von $name am $date. Orte, Zeiten und Preise können sich ändern: prüfe sie, bevor du buchst oder hingehst.';
  }

  @override
  String get planSources => 'Quellen';

  @override
  String get convSearchSuggestions => 'Suchvorschläge von Google';

  @override
  String get planRemove => 'Plan entfernen';

  @override
  String get hereTitle => 'Wo du bist';

  @override
  String get hereSubtitle =>
      'Dein Ort und ein Kartenlink, für den Fahrer oder zum Teilen';

  @override
  String hereWithin(int meters) {
    return 'Auf etwa $meters m genau';
  }

  @override
  String hereAt(String time) {
    return 'Gefunden um $time';
  }

  @override
  String get hereOpenMaps => 'In Karten öffnen';

  @override
  String get hereShare => 'Teilen';

  @override
  String get hereUpdate => 'Erneut suchen';

  @override
  String get hereOff =>
      'Der Standort ist auf diesem Telefon aus. Schalte ihn ein, um zu sehen, wo du bist.';

  @override
  String get hereDenied =>
      'TravelBuddy darf deinen Standort nicht verwenden. Du kannst es in den Einstellungen des Telefons erlauben.';

  @override
  String get hereFailed =>
      'Dein Standort wurde nicht gefunden. Versuch es noch einmal, am besten im Freien.';

  @override
  String get hereOpenSettings => 'Einstellungen öffnen';

  @override
  String get hereFinding => 'Suche, wo du bist …';

  @override
  String privacyLocation(String name) {
    return 'Wo du bist: nur wenn du oder $name fragt, mit deiner Frage an Googles Gemini gesendet; nie auf einem Server gespeichert.';
  }

  @override
  String convShowLina(String name) {
    return '$name zeigen';
  }

  @override
  String get convPhotoTake => 'Foto aufnehmen';

  @override
  String get convPhotoChoose => 'Foto auswählen';

  @override
  String get convPhotoPrompt =>
      'Schau dir dieses Foto an und sag mir, was es bedeutet und was ich tun soll.';

  @override
  String convPhotoShown(String name) {
    return '$name sieht sich das an';
  }

  @override
  String privacyCamera(String name) {
    return 'Fotos, die du $name zeigst: nur nach Tippen auf Zeigen an Googles Gemini gesendet, nie gespeichert.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Videogesicht von $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Aus: Ihre Stimme beginnt schneller und bleibt bei schwacher Verbindung flüssig.';

  @override
  String get dirTitle => 'Route';

  @override
  String get dirFrom => 'Von';

  @override
  String get dirTo => 'Nach';

  @override
  String get dirFromHere => 'Dein aktueller Standort';

  @override
  String get dirModeDriving => 'Auto oder Taxi';

  @override
  String get dirModeWalking => 'Zu Fuß';

  @override
  String get dirModeTransit => 'Öffentliche Verkehrsmittel';

  @override
  String get dirModeBicycling => 'Fahrrad';

  @override
  String get dirShare => 'Route teilen';

  @override
  String dirNote(String name) {
    return 'Hinweis von $name';
  }

  @override
  String get dirMapsNote =>
      'Karte, Verkehrslage und Zeiten öffnen sich in deiner Karten-App.';

  @override
  String walletShareTip(String name) {
    return 'Tickets in Mail oder Dateien: an TravelBuddy teilen oder $name mit der Kamera zeigen.';
  }

  @override
  String get dirMapByGoogle => 'Route von Google';

  @override
  String dirMinutes(int n) {
    return '$n Min.';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h Std. $m Min.';
  }

  @override
  String get placeDirections => 'Route';

  @override
  String placePhotoBy(String author) {
    return 'Foto: $author';
  }

  @override
  String get placePhotosGoogle => 'Fotos und Ortsinfos von Google Maps';

  @override
  String privacyMaps(String name) {
    return 'Orte und Routen, die $name zeigt: Der Ortsname oder die beiden Enden einer Route gehen über unseren Server an Google Maps, Googles Fotos und Karte werden von Google geladen; nichts wird gespeichert.';
  }

  @override
  String get extraTraffic => 'Verkehrspolizei';

  @override
  String get extraTourist => 'Touristenhilfe';

  @override
  String get extraNonEmergency => 'Polizei, nicht dringend';

  @override
  String get extraMunicipal => 'Örtliche Polizei';

  @override
  String get extraCoastGuard => 'Küstenwache';

  @override
  String get extraSea => 'Seenotrettung';

  @override
  String get extraMountain => 'Bergrettung';

  @override
  String get extraSearchRescue => 'Suche und Rettung';

  @override
  String get extraCivil => 'Zivilschutz';

  @override
  String get extraGas => 'Gasleck';

  @override
  String get extraElectricity => 'Stromausfall';

  @override
  String get extraWater => 'Wassernotfall';

  @override
  String get extraPoison => 'Giftnotruf';

  @override
  String get extraRoad => 'Pannenhilfe';

  @override
  String get extraChildren => 'Kinder-Hilfetelefon';

  @override
  String get extraCrisis => 'Krisentelefon';

  @override
  String get extraViolence => 'Häusliche Gewalt';

  @override
  String get extraDoctor => 'Arzt, nicht dringend';

  @override
  String get extraForest => 'Waldbrand';

  @override
  String get extraDeaf => 'Text oder SMS für Gehörlose';

  @override
  String get extraMobile => 'Vom Handy';

  @override
  String get extraSourceEnglish => 'Mehr aus der Quelle, auf Englisch';

  @override
  String talkLimitNext(String time) {
    return 'Die heutigen Gespräche sind aufgebraucht. Neue gibt es ab $time.';
  }

  @override
  String get talkLimitStill => 'Das funktioniert ohne Gespräch, auch offline:';

  @override
  String get talkLimitHelp => 'Notrufnummern';

  @override
  String get talkLimitWallet => 'Deine Tickets und Dokumente';

  @override
  String get talkLimitToday => 'Der Plan für heute';

  @override
  String convLeft(int count) {
    return 'Verbleibende Gespräche heute: $count';
  }

  @override
  String get extraAdvice => 'Notfall-Beratungsnummer';

  @override
  String helpDialKeypad(String number) {
    return '$number kopiert. Das iPhone wählt Nummern mit # oder * nur über die Tastatur: Telefon öffnen, einfügen und anrufen.';
  }

  @override
  String get extraFreeCall => 'Kostenloser Anruf';

  @override
  String get extraPaidCall => 'Anruf kostenpflichtig';

  @override
  String get photoCameraOff =>
      'Die Kamera ist für TravelBuddy aus. Wähle stattdessen ein Foto oder erlaube die Kamera in den Einstellungen des Telefons.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy darf deine Fotos nicht sehen. Mach stattdessen ein Foto oder erlaube Fotos in den Einstellungen des Telefons.';

  @override
  String get walletPhotoAdd => 'Foto hinzufügen';

  @override
  String get walletSectionDetails => 'Details';

  @override
  String get medYourPlans => 'Deine Medikamente';

  @override
  String get flightsTitle => 'Flüge';

  @override
  String get flightsFrom => 'Von';

  @override
  String get flightsTo => 'Nach';

  @override
  String get flightsChoosePlace => 'Flughafen oder Stadt wählen';

  @override
  String get flightsPlaceHint => 'Stadt oder Flughafen';

  @override
  String get flightsPlaceNone =>
      'Kein Flughafen und keine Stadt mit diesem Namen.';

  @override
  String get flightsSwap => 'Von und Nach tauschen';

  @override
  String get flightsDates => 'Daten';

  @override
  String get flightsDepart => 'Hinflug';

  @override
  String get flightsReturn => 'Rückflug';

  @override
  String get flightsOneWay => 'Nur Hinflug';

  @override
  String get flightsAddReturn => 'Rückflug hinzufügen';

  @override
  String get flightsWho => 'Reisende';

  @override
  String get flightsAdults => 'Erwachsene';

  @override
  String flightsChildAge(int number) {
    return 'Alter von Kind $number';
  }

  @override
  String get flightsAddChild => 'Kind hinzufügen';

  @override
  String get flightsRemoveChild => 'Dieses Kind entfernen';

  @override
  String get flightsCabin => 'Klasse';

  @override
  String get flightsCabinEconomy => 'Economy';

  @override
  String get flightsCabinPremium => 'Premium Economy';

  @override
  String get flightsCabinBusiness => 'Business';

  @override
  String get flightsCabinFirst => 'First';

  @override
  String get flightsNonstop => 'Nur Direktflüge';

  @override
  String get flightsSearch => 'Flüge suchen';

  @override
  String get flightsNeedPlaces => 'Wähle, von wo nach wo du fliegst.';

  @override
  String get flightsPaidToProvider =>
      'Die Preise kommen direkt von den Airlines, inklusive Steuern und Gebühren. Die Zahlung geht über unseren Buchungspartner an die Airline.';

  @override
  String get flightsSearching => 'Preise werden bei den Airlines abgefragt…';

  @override
  String get flightsNone => 'Keine passenden Flüge.';

  @override
  String get flightsNoneHint =>
      'Versuche andere Daten oder einen Flughafen in der Nähe, oder erlaube Umstiege.';

  @override
  String get flightsSortCheapest => 'Günstigste';

  @override
  String get flightsSortFastest => 'Schnellste';

  @override
  String get flightsSortEarliest => 'Früheste';

  @override
  String get flightsNonstopLabel => 'Direkt';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Umstiege',
      one: '1 Umstieg',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Reisende',
      one: '1 Reisender',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgabegepäckstücke',
      one: '1 Aufgabegepäckstück',
      zero: 'Kein Aufgabegepäck',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Handgepäckstücke',
      one: '1 Handgepäckstück',
      zero: 'Kein Handgepäck',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Erstattbar';

  @override
  String get flightsNotRefundable => 'Nicht erstattbar';

  @override
  String get flightsTotalIncluded =>
      'Gesamt für alle, inklusive Steuern und Gebühren';

  @override
  String get flightsTestMode =>
      'Testmodus: Beispielpreise der Test-Airline des Anbieters. Nichts wird wirklich gebucht oder belastet.';

  @override
  String get flightsOff =>
      'Die Flugsuche in TravelBuddy ist gerade nicht verfügbar. Google Flights hat diese Daten bereit.';

  @override
  String get flightsLimit =>
      'Du hast die heutigen Flugsuchen aufgebraucht. Versuche es morgen wieder.';

  @override
  String get flightsOffline =>
      'Die Airlines antworten nicht. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get flightsRetry => 'Erneut versuchen';

  @override
  String get flightsOpenGoogle => 'Google Flights öffnen';

  @override
  String get flightsOfferGone =>
      'Dieser Preis ist nicht mehr verfügbar. Suche erneut nach aktuellen Preisen.';

  @override
  String get flightsRefused =>
      'Die Airline hat diese Angaben nicht angenommen. Prüfe die Namen und das Geburtsdatum.';

  @override
  String get flightsUnconfirmed =>
      'Die Antwort der Airline kam nicht an. Sieh in deinen E-Mails nach einer Bestätigung, bevor du es erneut versuchst.';

  @override
  String get flightsBookingOff =>
      'Buchen in TravelBuddy ist bald möglich. Bis dahin buche diesen Preis bei der Airline oder auf Google Flights.';

  @override
  String get flightsSearchAgain => 'Erneut suchen';

  @override
  String get flightsReview => 'Prüfen und buchen';

  @override
  String get flightsTotalToPay => 'Zu zahlen';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Enthält $amount Steuern und Gebühren';
  }

  @override
  String get flightsCheckingPrice => 'Preis wird bei der Airline geprüft…';

  @override
  String flightsPriceChecked(String time) {
    return 'Preis um $time bei der Airline geprüft';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'Der Preis hat sich von $was auf $now geändert. Prüfe ihn vor dem Buchen.';
  }

  @override
  String get flightsOutbound => 'Hinflug';

  @override
  String flightsLayover(String time, String place) {
    return '$time zum Umsteigen in $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Durchgeführt von $airline';
  }

  @override
  String get flightsRules => 'Gepäck und Bedingungen';

  @override
  String get flightsChanges => 'Umbuchung';

  @override
  String get flightsRefunds => 'Erstattung';

  @override
  String get flightsRuleYes => 'Erlaubt';

  @override
  String flightsRuleFee(String amount) {
    return 'Erlaubt, Gebühr $amount';
  }

  @override
  String get flightsRuleNo => 'Nicht erlaubt';

  @override
  String get flightsRuleAsk => 'Bei der Airline erfragen';

  @override
  String flightsTraveler(int number) {
    return 'Reisende Person $number';
  }

  @override
  String get flightsAdult => 'Erwachsen';

  @override
  String get flightsChild => 'Kind';

  @override
  String get flightsNamesAsPassport => 'Namen genau wie im Reisepass.';

  @override
  String get flightsTitleField => 'Anrede';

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
  String get flightsGivenNames => 'Vornamen';

  @override
  String get flightsFamilyName => 'Nachname';

  @override
  String get flightsBornOn => 'Geburtsdatum';

  @override
  String get flightsSex => 'Geschlecht laut Reisepass';

  @override
  String get flightsFemale => 'Weiblich';

  @override
  String get flightsMale => 'Männlich';

  @override
  String get flightsContact => 'Kontakt für die Airline';

  @override
  String get flightsContactHint =>
      'Die Airline schickt Flugplanänderungen und Verspätungen hierher.';

  @override
  String get flightsEmail => 'E-Mail';

  @override
  String get flightsPhone => 'Handynummer mit Ländervorwahl';

  @override
  String get flightsAccept =>
      'Ich habe die Namen geprüft und akzeptiere die Beförderungsbedingungen der Airline.';

  @override
  String get flightsConditions => 'Beförderungsbedingungen der Airline';

  @override
  String get flightsMissing =>
      'Fülle die Angaben aller Reisenden aus, um zu buchen.';

  @override
  String get flightsBadEmail => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get flightsBadPhone =>
      'Gib die Handynummer mit + und Ländervorwahl ein.';

  @override
  String get flightsAcceptFirst =>
      'Setze das Häkchen, um die Bedingungen der Airline zu akzeptieren.';

  @override
  String flightsBook(String amount) {
    return 'Für $amount buchen';
  }

  @override
  String get flightsBooking => 'Buchung bei der Airline…';

  @override
  String get flightsBooked => 'Gebucht';

  @override
  String get flightsReference => 'Buchungscode';

  @override
  String flightsReferenceHint(String airline) {
    return 'Damit checkst du bei $airline ein und verwaltest die Buchung.';
  }

  @override
  String get flightsCopy => 'Buchungscode kopieren';

  @override
  String get flightsCopied => 'Buchungscode kopiert';

  @override
  String get flightsTotalPaid => 'Bezahlt';

  @override
  String get flightsSavedWallet =>
      'Mit Buchungscode in deiner Wallet gespeichert.';

  @override
  String get flightsDone => 'Fertig';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Flug $from nach $to';
  }

  @override
  String get flightsTestBooking => 'Testbuchung: kein echtes Ticket.';

  @override
  String flightsHours(int h) {
    return '$h Std.';
  }

  @override
  String get travelerChild => 'Kind unter 18';

  @override
  String get travelerChildAge => 'Alter heute';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age Jahre',
      one: '1 Jahr',
      zero: 'Unter 1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age Jahre';
  }

  @override
  String get staysTitle => 'Hotels';

  @override
  String get staysWhere => 'Wo übernachten';

  @override
  String get staysChoosePlace => 'Stadt oder Gegend wählen';

  @override
  String get staysSearch => 'Hotels suchen';

  @override
  String get staysNeedPlace => 'Wähle, wo du übernachten möchtest.';

  @override
  String get staysTooLong => 'Ein Aufenthalt dauert höchstens 30 Nächte.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nächte',
      one: '1 Nacht',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zimmer',
      one: '1 Zimmer',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Zimmer';

  @override
  String get staysPaidToProvider =>
      'Die Preise kommen direkt von den Hotels, für den ganzen Aufenthalt. Die Zahlung geht über unseren Buchungspartner an das Hotel.';

  @override
  String get staysSearching => 'Hotels werden nach Preisen gefragt…';

  @override
  String get staysTestMode =>
      'Testmodus: Beispielhotels aus dem Testsystem des Anbieters. Nichts wird wirklich gebucht oder berechnet.';

  @override
  String get staysSortRating => 'Am besten bewertet';

  @override
  String get staysNone =>
      'Hier gibt es für diese Daten keine Hotels. Versuche andere Daten oder eine Gegend in der Nähe.';

  @override
  String get staysOpenBookingCom => 'Booking.com öffnen';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Gesamt für $nights Nächte, inkl. Steuern',
      one: 'Gesamt für 1 Nacht, inkl. Steuern',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount im Hotel';
  }

  @override
  String staysStars(int count) {
    return '$count-Sterne-Hotel';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bewertungen',
      one: '1 Bewertung',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Zimmer wählen';

  @override
  String staysCheckInAfter(String time) {
    return 'Check-in ab $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Check-out bis $time';
  }

  @override
  String get staysNoRooms =>
      'Für diese Daten sind keine Zimmer mehr frei. Versuche andere Daten oder ein anderes Hotel.';

  @override
  String get staysRoom => 'Zimmer';

  @override
  String get staysLocalTimes =>
      'Die Zeiten gelten in der Zeitzone deines Telefons.';

  @override
  String get staysRoomOnly => 'Nur Übernachtung';

  @override
  String get staysBreakfast => 'Mit Frühstück';

  @override
  String get staysHalfBoard => 'Mit Frühstück und Abendessen';

  @override
  String get staysFullBoard => 'Alle Mahlzeiten inklusive';

  @override
  String get staysAllInclusive => 'All inclusive';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Kostenlose Stornierung bis $when';
  }

  @override
  String get staysPartRefund => 'Teilweise erstattbar';

  @override
  String get staysNoRefund => 'Nicht erstattbar';

  @override
  String get staysPayAtHotel => 'Zahlung im Hotel';

  @override
  String get staysChoose => 'Dieses Zimmer wählen';

  @override
  String get staysYourStay => 'Dein Aufenthalt';

  @override
  String get staysCancellation => 'Stornierung';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$amount zurück bei Stornierung vor $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Zusätzlich $amount im Hotel zu zahlen (zum Beispiel Kurtaxe)';
  }

  @override
  String get staysChecking => 'Preis wird beim Hotel geprüft…';

  @override
  String staysChecked(String time) {
    return 'Preis um $time beim Hotel geprüft';
  }

  @override
  String get staysBookingSoon =>
      'Buchen in TravelBuddy kommt bald. Bis dahin buche dieses Zimmer auf Booking.com; deine Daten und Gäste sind schon eingetragen.';

  @override
  String get staysPayAtHotelNote =>
      'Dieser Tarif wird im Hotel bezahlt und daher beim Hotel gebucht: Booking.com hat deine Daten und Gäste eingetragen.';

  @override
  String get staysLeadGuest => 'Gast';

  @override
  String get staysLeadGuestHint =>
      'Das Zimmer wird auf diesen Namen gebucht. Bring einen passenden Ausweis zum Check-in mit.';

  @override
  String get staysRequests => 'Wünsche an das Hotel (optional)';

  @override
  String get staysRequestsHint =>
      'Zum Beispiel ein ruhiges Zimmer oder eine späte Ankunft. Keine Gesundheitsdaten.';

  @override
  String get staysAccept =>
      'Ich habe Name und Daten geprüft und akzeptiere die Stornobedingungen des Hotels.';

  @override
  String get staysAcceptFirst =>
      'Setze das Häkchen, um Name, Daten und Stornobedingungen zu bestätigen.';

  @override
  String get staysOtherRooms => 'Andere Zimmer';

  @override
  String get staysBooking => 'Buchung beim Hotel…';

  @override
  String get staysReferenceHint =>
      'Zeig sie beim Check-in und verwalte damit die Buchung beim Hotel.';

  @override
  String get staysTestBooking => 'Testbuchung: keine echte Reservierung.';

  @override
  String get planNone => 'Für diese Reise gibt es keinen Plan';

  @override
  String planNoneBody(String name) {
    return 'Bitte $name, sie zu planen: Ihr Plan mit seinen Quellen erscheint hier.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Du zahlst $to $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from zahlt dir $amount';
  }

  @override
  String get hereTypeLabel => 'Oder gib ein, wo du bist';

  @override
  String get hereTypeHint =>
      'Eine Straße, ein Bahnhof oder ein Wahrzeichen, mit der Stadt';

  @override
  String get hereTypeUse => 'Diesen Ort verwenden';

  @override
  String hereTypedNote(String name) {
    return 'Du hast diesen Ort eingegeben. $name nutzt ihn, bis der Standort des Telefons erlaubt ist.';
  }

  @override
  String get hereTypeAgain => 'Anderen Ort eingeben';

  @override
  String get tripDraftRestored =>
      'Du hast diese Reise gerade angelegt, als TravelBuddy geschlossen wurde. Alles, was du eingegeben hast, ist noch da.';

  @override
  String get tripDraftStartOver => 'Neu beginnen';

  @override
  String get rideIdPhoto => 'Ausweis des Fahrers (optional)';

  @override
  String get rideIdPhotoNote =>
      'Wo Fahrer einen Ausweis zeigen, hilft ein Foto davon, falls du das Auto je wiederfinden musst.';

  @override
  String get ridePlace => 'Wo du eingestiegen bist (optional)';

  @override
  String rideSharePlace(String place) {
    return 'Abgeholt bei: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name braucht dein OK';
  }

  @override
  String get tapConfirm => 'Bestätigen';

  @override
  String get tapNotNow => 'Jetzt nicht';

  @override
  String get tapRemember => 'Das merken';

  @override
  String get tapForgetAll => 'Alles Gemerkte vergessen';

  @override
  String get tapAddTraveler => 'Reisende Person zur Reise hinzufügen';

  @override
  String get tapDeleteTrip => 'Diese Reise löschen';

  @override
  String get tapSaveWallet => 'In der Wallet speichern';

  @override
  String get tapMarkUsed => 'Als benutzt markieren';

  @override
  String get tapMarkNotUsed => 'Als nicht benutzt markieren';

  @override
  String get tapDeleteWallet => 'Aus der Wallet löschen';

  @override
  String get tapSaveChildCard => 'Kinderkarte speichern';

  @override
  String get tapDeleteChildCard => 'Kinderkarte löschen';

  @override
  String get tapConfirmMedicine =>
      'Medikament bestätigen und Erinnerungen einschalten';

  @override
  String get tapDeleteMedicine => 'Medikament und Verlauf löschen';

  @override
  String get tapRecordDose => 'Einnahme eintragen';

  @override
  String get tapMedicineNames =>
      'Ändern, wie Erinnerungen Medikamentennamen zeigen';

  @override
  String get tapSetting => 'Eine Einstellung ändern';

  @override
  String get tapDeleteAll => 'Alles auf diesem Telefon löschen';

  @override
  String get tapDiscardSetAside =>
      'Die nach einer Wiederherstellung aufbewahrte Kopie löschen';

  @override
  String get tapGoAhead => 'Weiter';

  @override
  String get lostTitle => 'Geldbörse oder Karten verloren';

  @override
  String get lostSubtitle => 'Ruhige Schritte, der Reihe nach';

  @override
  String get lostIntro =>
      'Ein Schritt nach dem anderen. Tippe auf einen Schritt, wenn er erledigt ist.';

  @override
  String get lostDanger => 'In Gefahr oder verletzt? Ruf zuerst den Notruf an.';

  @override
  String get lostEmergencyNumbers => 'Notrufnummern';

  @override
  String get lostFindPolice => 'Nächste Polizeiwache';

  @override
  String get lostStepSearch =>
      'Sieh in deinen Taschen nach und überlege, wo du zuletzt bezahlt hast. War es ein Geschäft oder ein Taxi, ruf dort an.';

  @override
  String get lostStepBlock =>
      'Sperr deine Karten jetzt, auch wenn die Geldbörse wieder auftauchen könnte: in der App deiner Bank oder über die Nummer auf ihrer Website.';

  @override
  String get lostStepPolice =>
      'Melde es bei der nächsten Polizeiwache und lass dir eine Vorgangsnummer geben: Banken und Versicherungen fragen danach.';

  @override
  String get lostStepPassport =>
      'Waren dein Pass oder Ausweis darin, wende dich an die Botschaft oder das Konsulat deines Landes für einen Ersatz.';

  @override
  String get lostStepWallet =>
      'Deine Tickets, Pässe und Buchungen in der Wallet sind weiter auf diesem Telefon.';

  @override
  String get tapKeepsPhoto =>
      'Das Foto, das du gezeigt hast, wird als Original gespeichert.';

  @override
  String get staysWho => 'Gäste';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gäste',
      one: '1 Gast',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'Gib den Namen des Gastes ein, um zu buchen.';

  @override
  String get privacyExport => 'Meine Daten exportieren';

  @override
  String privacyExportText(String name) {
    return 'Eine Datei mit deinen Reisen, Mitreisenden, Wallet, Kinderkarten, Fahrten, Medikamenten und dem, was $name sich merkt, samt Fotos. Du entscheidest, wo du sie speicherst oder hinschickst; TravelBuddy sendet sie nirgendwohin.';
  }

  @override
  String get privacyExportSubject => 'Meine TravelBuddy-Daten';

  @override
  String get privacyExportFailed =>
      'Die Datei konnte nicht erstellt werden. Versuche es noch einmal.';

  @override
  String get familyTitle => 'Für Familien';

  @override
  String get familySubtitle => 'Toiletten, Wickelräume, Stillräume in der Nähe';

  @override
  String get familyIntro =>
      'Jede Schaltfläche öffnet deine Karten-App bei dem, was in deiner Nähe ist. Öffnungszeiten, Zugang und Bewertungen stammen aus der Karten-App; prüfe sie dort.';

  @override
  String get familyOpensMaps => 'Öffnet deine Karten-App in der Nähe';

  @override
  String get familyToilets => 'Toiletten';

  @override
  String get familyChanging => 'Wickelraum';

  @override
  String get familyNursing => 'Stillraum';

  @override
  String get familyPharmacy => 'Apotheke';

  @override
  String get familyPlayground => 'Spielplatz';

  @override
  String get familyFood => 'Familienfreundlich essen';

  @override
  String familyStroller(String name) {
    return 'Mit Kinderwagen: Frag $name nach einer Route. Sie weist auf Bahnhöfe oder Wege nur mit Treppen hin und sagt „nicht bekannt“, wenn die Quelle nicht sagt, ob es einen Aufzug gibt.';
  }

  @override
  String familyFares(String name) {
    return 'Kinderpreise und Freialter sind je nach Betreiber verschieden. $name kennzeichnet einen Kinderpreis als Schätzung, wenn sie keine Quelle zeigt.';
  }

  @override
  String get walletCancelBooking => 'Buchung stornieren';

  @override
  String get walletCancelTitle => 'Diese Buchung stornieren?';

  @override
  String walletCancelRefund(String amount) {
    return 'Die Airline erstattet $amount.';
  }

  @override
  String get walletCancelNoRefund => 'Dieser Tarif wird nicht erstattet.';

  @override
  String get walletCancelRefundUnknown =>
      'Die Airline hat nicht gesagt, wie viel sie erstattet.';

  @override
  String get walletCancelToPayment =>
      'Das Geld geht an das Zahlungsmittel der Buchung zurück.';

  @override
  String get walletCancelToVoucher =>
      'Es kommt als Gutschein der Airline, nicht als Geld.';

  @override
  String get walletCancelCredits =>
      'Die Airline gibt zusätzlich ein Guthaben für einen späteren Flug.';

  @override
  String walletCancelUntil(String time) {
    return 'Diese Bedingungen gelten bis $time.';
  }

  @override
  String get walletCancelTest =>
      'Testbuchung: Niemand hat bezahlt, es fließt kein Geld.';

  @override
  String get walletCancelKeep => 'Buchung behalten';

  @override
  String get walletCancelled => 'Buchung storniert.';

  @override
  String walletCancelledNote(String amount) {
    return 'Bei der Airline storniert. Erstattung: $amount';
  }

  @override
  String get walletStatusCancelled => 'Storniert';

  @override
  String walletCancelledBanner(String date) {
    return 'Am $date bei der Airline storniert.';
  }

  @override
  String get walletCancelNotYours =>
      'Diese Buchung wurde auf einem anderen Telefon gemacht. Storniere sie bei der Airline mit der Buchungsnummer.';

  @override
  String get walletCancelRefused =>
      'Die Airline kann sie hier nicht stornieren. Wende dich mit der Buchungsnummer an die Airline.';

  @override
  String get walletCancelExpired =>
      'Diese Bedingungen sind abgelaufen. Frag erneut nach den aktuellen.';

  @override
  String get walletCancelOffline =>
      'Keine Antwort von der Airline. Nichts wurde storniert; versuche es noch einmal.';

  @override
  String get walletCancelUnconfirmed =>
      'Die Antwort ging unterwegs verloren. Prüfe deine E-Mails, bevor du es erneut versuchst: Die Buchung ist vielleicht storniert.';

  @override
  String get walletCancelLimit =>
      'Dieses Telefon hat heute zu oft gefragt. Versuche es morgen wieder.';

  @override
  String get walletCancelOff =>
      'Stornieren in TravelBuddy ist gerade nicht möglich. Wende dich mit der Buchungsnummer an die Airline.';

  @override
  String get checkInTitle => 'Check-in';

  @override
  String get checkInSubtitle =>
      'Wenn du dich nicht rechtzeitig meldest, bekommt eine Vertrauensperson eine E-Mail';

  @override
  String get checkInIntro =>
      'Allein unterwegs? Leg eine Zeit fest. Hast du dich kurz danach nicht gemeldet, bekommt dein Kontakt eine E-Mail mit deinem Plan und, wenn du willst, deinem Standort. Der TravelBuddy-Server schickt sie, also klappt das auch, wenn dein Handy aus oder weg ist.';

  @override
  String get checkInOff =>
      'Check-in-Warnungen sind noch nicht eingeschaltet. Sobald sie es sind, kannst du hier eine einrichten.';

  @override
  String get checkInWho => 'Wer benachrichtigt wird';

  @override
  String get checkInYourName => 'Dein Name, wie die Person dich kennt';

  @override
  String get checkInContactName => 'Name der Person';

  @override
  String get checkInContactEmail => 'E-Mail der Person';

  @override
  String get checkInNameInvalid => 'Nur Buchstaben.';

  @override
  String get checkInEmailInvalid => 'Gib eine E-Mail-Adresse ein.';

  @override
  String get checkInAsk => 'Um Bestätigung bitten';

  @override
  String checkInAsked(String contact) {
    return 'Wir haben $contact einen Link geschickt. Du kannst starten, sobald dort auf Bestätigen getippt wurde.';
  }

  @override
  String get checkInRecheck => 'Erneut prüfen';

  @override
  String checkInConfirmed(String contact) {
    return '$contact hat die Adresse bestätigt.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact hat E-Mails von TravelBuddy abbestellt. Wähle jemand anderen.';
  }

  @override
  String get checkInWhen => 'Wann meldest du dich?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours Std.';
  }

  @override
  String get checkInPickTime => 'Uhrzeit wählen';

  @override
  String checkInDueText(String time) {
    return 'Melde dich bis $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Wähle eine Zeit zwischen 5 Minuten und 24 Stunden ab jetzt.';

  @override
  String get checkInGrace => 'E-Mail senden nach';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'Hast du dich $minutes Minuten danach nicht gemeldet, bekommt $contact eine E-Mail.';
  }

  @override
  String get checkInPlan => 'Dein Plan (optional)';

  @override
  String get checkInPlanHint => 'Wohin du gehst und wie du zurückkommst';

  @override
  String get checkInShare => 'Meinen Standort mitsenden';

  @override
  String get checkInShareText =>
      'Nur wenn du dich nicht meldest: dein letzter bekannter Standort mit Uhrzeit und Genauigkeit.';

  @override
  String get checkInStart => 'Check-in starten';

  @override
  String get checkInChannels => 'So wird benachrichtigt';

  @override
  String checkInChannelEmail(String contact) {
    return 'E-Mail an $contact';
  }

  @override
  String get checkInChannelEmailAny => 'E-Mail';

  @override
  String get checkInChannelSms => 'SMS';

  @override
  String get checkInChannelApp =>
      'Mitteilung in der TravelBuddy-App der Person';

  @override
  String get checkInReady => 'Bereit';

  @override
  String get checkInNotAvailable => 'Noch nicht verfügbar';

  @override
  String checkInSentAt(String time) {
    return 'Gesendet um $time';
  }

  @override
  String get checkInNotSent => 'Konnte nicht gesendet werden';

  @override
  String get checkInBy => 'Melde dich bis';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'Noch $hours Std. $minutes Min.';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'Noch $minutes Min.';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Wenn du dich nicht meldest, bekommt $contact um $time eine E-Mail.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'Deine Check-in-Zeit ist vorbei. Melde dich jetzt, sonst bekommt $contact um $time eine E-Mail.';
  }

  @override
  String get checkInSafe => 'Alles gut: Check-in beenden';

  @override
  String get checkInExtend => '30 Minuten mehr';

  @override
  String get checkInEnded => 'Check-in beendet. Es wurde nichts gesendet.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Check-in beendet. Sag $contact, dass alles gut ist.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'Du hast dich nicht gemeldet. $contact hat um $time eine E-Mail bekommen.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'Du hast dich nicht gemeldet, aber die E-Mail an $contact konnte nicht gesendet werden. Wenn du Hilfe brauchst, ruf den örtlichen Notruf an.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'Der Server hat zuletzt um $time von diesem Handy gehört.';
  }

  @override
  String get checkInReminders =>
      'Dieses Handy erinnert dich vor deiner Check-in-Zeit.';

  @override
  String get checkInRemindersOff =>
      'Mitteilungen sind aus, daher erinnert dich dieses Handy nicht. Behalte die Zeit im Blick.';

  @override
  String get checkInNoLocation =>
      'Dein Standort konnte nicht gelesen werden und wird nicht mitgesendet.';

  @override
  String get checkInReminderTitle => 'Zeit für deinen Check-in';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Melde dich bis $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Öffne TravelBuddy und tippe auf Alles gut, sonst bekommt $contact um $time eine E-Mail.';
  }

  @override
  String get checkInChannelName => 'Check-in-Erinnerungen';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact hat noch nicht bestätigt. Bitte darum, die E-Mail zu öffnen und auf Bestätigen zu tippen.';
  }

  @override
  String get checkInTroubleGone =>
      'Der Server hat diesen Check-in nicht mehr. Er ist beendet.';

  @override
  String get checkInTroubleLimit =>
      'Dieses Handy hat das heutige Limit erreicht. Versuch es morgen wieder.';

  @override
  String get checkInTroubleOffline =>
      'Keine Verbindung. Nichts wurde geändert: Versuch es, wenn du online bist.';

  @override
  String get checkInTroubleBusy =>
      'Der Server ist ausgelastet. Nichts wurde geändert: Versuch es gleich noch mal.';

  @override
  String get checkInTroubleRejected =>
      'Das hat nicht geklappt. Nichts wurde geändert.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Dein Check-in wird zuerst beendet: $contact bekommt keine E-Mail.';
  }

  @override
  String get privacyCheckIn =>
      'Check-in: Solange einer läuft, gehen dein Name, Name und E-Mail deines Kontakts, dein Plan und, wenn du willst, dein Standort an den TravelBuddy-Server. Meldest du dich nicht, bekommt dein Kontakt sie in einer E-Mail. Der Server löscht einen Check-in, wenn er endet (einen verpassten einen Tag später), und vergisst die Adresse eines Kontakts nach einem Jahr ohne Nutzung oder sofort, wenn E-Mails abbestellt werden.';

  @override
  String get convContinueTitle => 'Dort weitermachen, wo du aufgehört hast';

  @override
  String convContinueLast(String said) {
    return 'Letzte Worte: „$said“';
  }

  @override
  String get convContinue => 'Gespräch fortsetzen';

  @override
  String get convStartNew => 'Neues Gespräch beginnen';

  @override
  String get convContinueNote =>
      'Ein Gespräch kann bis zu 2 Stunden nach seinem Ende fortgesetzt werden. Das Fortsetzen zählt als eines der heutigen Gespräche.';

  @override
  String get convNotContinued =>
      'Das frühere Gespräch konnte nicht fortgesetzt werden. Beginne ein neues.';

  @override
  String get stepperLess => 'eins weniger';

  @override
  String get stepperMore => 'eins mehr';

  @override
  String get tripShareRow => 'Mit Mitreisenden teilen';

  @override
  String get tripShareRowNote =>
      'Sie sehen die Reise auf ihrem Handy und können sie auch ändern';

  @override
  String tripSharedWith(String names) {
    return 'Geteilt mit $names';
  }

  @override
  String get tripJoin => 'Einer geteilten Reise beitreten';

  @override
  String get groupTitle => 'Diese Reise teilen';

  @override
  String get groupIntro =>
      'Wen du einlädst, sieht diese Reise auf dem eigenen Handy und kann sie auch ändern. Änderungen erreichen alle, sobald ihre Handys online sind.';

  @override
  String get groupWhatShared => 'Was geteilt wird';

  @override
  String get groupShared =>
      'Titel, Ort und Daten der Reise, ihr Plan und Budget, die Namen der Reisenden und die geteilten Kosten.';

  @override
  String get groupNotShared =>
      'Nie geteilt: deine Brieftasche, Medikamente, Kinderkarten, Check-ins und Gespräche mit Lina.';

  @override
  String get groupKeptBefore =>
      'Die geteilte Kopie bleibt bis 30 Tage nach Reiseende auf dem Server von TravelBuddy (bei einer Reise ohne Daten ein Jahr) oder bis alle das Teilen beendet haben.';

  @override
  String groupKept(String date) {
    return 'Die geteilte Kopie wird am $date vom Server von TravelBuddy gelöscht, oder sobald alle das Teilen beendet haben.';
  }

  @override
  String get groupYourName => 'Dein Name, wie die anderen ihn sehen';

  @override
  String get groupNameInvalid =>
      'Verwende 1 bis 40 Buchstaben, Ziffern, Leerzeichen, Punkte oder Bindestriche.';

  @override
  String get groupShareButton => 'Diese Reise teilen';

  @override
  String get groupInvite => 'Einladung';

  @override
  String groupInviteNote(String date) {
    return 'Schicke sie nur an die Leute, die du einlädst: Wer sie hat, kann bis zum $date beitreten.';
  }

  @override
  String get groupInviteSend => 'Einladung senden';

  @override
  String get groupInviteCopy => 'Kopieren';

  @override
  String get groupInviteCopied => 'Einladung kopiert';

  @override
  String get groupInviteNew => 'Neue Einladung erstellen';

  @override
  String get groupInviteNewNote =>
      'Die bisherige Einladung funktioniert dann nicht mehr.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Tritt meiner Reise „$trip“ in TravelBuddy bei: Wähle im Tab Reise „Einer geteilten Reise beitreten“ und füge diese Einladung ein: $code';
  }

  @override
  String get groupMembers => 'Teilen diese Reise';

  @override
  String groupMe(String name) {
    return '$name (du)';
  }

  @override
  String groupLeft(String names) {
    return 'Teilen nicht mehr: $names';
  }

  @override
  String get groupSyncNow => 'Jetzt synchronisieren';

  @override
  String groupUpToDate(String time) {
    return 'Aktuell · synchronisiert um $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen warten aufs Senden',
      one: '1 Änderung wartet aufs Senden',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Keine Verbindung. Deine Änderungen bleiben auf diesem Handy und werden gesendet, sobald es wieder online ist.';

  @override
  String groupLastChange(String who, String time) {
    return 'Letzte Änderung: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Auf zwei Handys geändert';

  @override
  String groupConflictBody(String who) {
    return 'Auch geändert von: $who. Wähle, welche Fassung für alle gilt.';
  }

  @override
  String get groupPartTrip => 'Titel, Ort und Daten';

  @override
  String get groupPartPlan => 'Plan';

  @override
  String get groupPartBudget => 'Budget';

  @override
  String get groupPartCosts => 'Währung der Kosten';

  @override
  String get groupPartTraveler => 'Reisende Person';

  @override
  String get groupPartExpense => 'Ausgabe';

  @override
  String groupMine(String value) {
    return 'Meine: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'Die andere: $value';
  }

  @override
  String get groupDeleted => 'gelöscht';

  @override
  String get groupKeepMine => 'Meine behalten';

  @override
  String get groupUseTheirs => 'Die andere nehmen';

  @override
  String get groupLeave => 'Teilen auf diesem Handy beenden';

  @override
  String get groupLeaveTitle => 'Teilen dieser Reise beenden?';

  @override
  String get groupLeaveBody =>
      'Du bekommst die Änderungen der anderen nicht mehr, und sie bekommen deine nicht mehr. Die Reise bleibt so, wie sie jetzt ist, auf diesem Handy.';

  @override
  String get groupLeaveYes => 'Teilen beenden';

  @override
  String get groupGone =>
      'Diese Reise ist nicht mehr geteilt: Alle anderen haben das Teilen beendet, oder die geteilte Kopie wurde nach der Reise gelöscht. Deine Kopie bleibt auf diesem Handy.';

  @override
  String get groupOff =>
      'Reisen teilen ist gerade nicht verfügbar. Bereits geteilte Reisen werden weiter synchronisiert.';

  @override
  String get groupBusy =>
      'Der Server von TravelBuddy ist ausgelastet. Versuche es in einer Minute noch einmal.';

  @override
  String get groupLimit =>
      'Dieses Handy hat heute so viele Reisen geteilt oder ist so vielen beigetreten, wie es kann. Versuche es morgen noch einmal.';

  @override
  String get groupInviteInvalid =>
      'Diese Einladung funktioniert nicht. Vielleicht ist sie falsch eingegeben, durch eine neuere ersetzt oder älter als 7 Tage. Bitte um eine neue.';

  @override
  String get groupFull =>
      'Diese Reise teilen schon 12 Personen, das Maximum für eine geteilte Reise.';

  @override
  String get groupTooLarge =>
      'Diese Reise ist zu groß zum Teilen: Ihr Plan oder ihre Kostenliste ist sehr lang.';

  @override
  String get groupFailed => 'Das hat nicht geklappt. Versuche es noch einmal.';

  @override
  String get groupJoinIntro =>
      'Füge die Einladung ein, die dir eine mitreisende Person geschickt hat. Dann erscheint die Reise auf deinem Handy, und Änderungen erreichen alle.';

  @override
  String get groupJoinCode => 'Einladung';

  @override
  String get groupJoinButton => 'Der Reise beitreten';

  @override
  String get groupJoinBadCode =>
      'Das ist keine Einladung von TravelBuddy. Sie beginnt mit TB1-.';

  @override
  String groupJoined(String trip) {
    return 'Du bist „$trip“ beigetreten.';
  }

  @override
  String get privacySharedTrips =>
      'Geteilte Reisen: Titel, Ort, Daten, Plan, Budget, Namen der Reisenden und Kosten einer geteilten Reise sowie die Namen der Personen, die sie teilen, liegen bis 30 Tage nach Reiseende (bei einer Reise ohne Daten ein Jahr) auf dem Server von TravelBuddy, oder bis alle das Teilen beendet haben.';

  @override
  String get groupWhereTitle => 'Wo alle sind';

  @override
  String get groupWhereRowNote =>
      'Zeigt einander, wo ihr seid, und verabredet einen Treffpunkt';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen zeigen, wo sie sind',
      one: '1 Person zeigt, wo sie ist',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Treffpunkt';

  @override
  String get groupPointNone =>
      'Noch kein Treffpunkt. Lege einen dort fest, wo du gerade stehst, damit alle ihn finden.';

  @override
  String get groupPointSetHere => 'Hier einen Treffpunkt festlegen';

  @override
  String get groupPointMoveHere => 'Hierher verlegen';

  @override
  String get groupPointClear => 'Treffpunkt entfernen';

  @override
  String groupPointAt(String time) {
    return 'Treffen um $time';
  }

  @override
  String get groupPointNoTime => 'Keine Uhrzeit vereinbart';

  @override
  String groupPointBy(String name, String time) {
    return 'Festgelegt von $name um $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Von dir festgelegt um $time';
  }

  @override
  String get groupPointWalk => 'Zu Fuß hin';

  @override
  String get groupPointDialogTitle => 'Ein Treffpunkt, wo du bist';

  @override
  String get groupPointHereNote =>
      'Der Treffpunkt ist dort, wo du gerade stehst. Alle, die diese Reise teilen, sehen ihn.';

  @override
  String get groupPointLabel => 'Wie er heißen soll';

  @override
  String get groupPointLabelHint => 'Zum Beispiel: das Osttor des Markts';

  @override
  String get groupPointLabelInvalid =>
      'Gib ihm einen Namen mit höchstens 80 Zeichen.';

  @override
  String get groupPointTime => 'Uhrzeit des Treffens (optional)';

  @override
  String get groupPointPickTime => 'Uhrzeit wählen';

  @override
  String get groupPointRemoveTime => 'Uhrzeit entfernen';

  @override
  String get groupPointSave => 'Treffpunkt festlegen';

  @override
  String get groupEveryone => 'Alle';

  @override
  String groupWalkToPoint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Etwa $minutes Min. zu Fuß zum Treffpunkt',
      one: 'Etwa 1 Min. zu Fuß zum Treffpunkt',
    );
    return '$_temp0';
  }

  @override
  String groupWalkFromYou(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Etwa $minutes Min. zu Fuß von dir',
      one: 'Etwa 1 Min. zu Fuß von dir',
    );
    return '$_temp0';
  }

  @override
  String groupAway(String distance) {
    return '$distance entfernt';
  }

  @override
  String get groupUpdatedNow => 'Gerade aktualisiert';

  @override
  String groupUpdatedAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Vor $minutes Min. aktualisiert',
      one: 'Vor 1 Min. aktualisiert',
    );
    return '$_temp0';
  }

  @override
  String groupLastSeen(String time) {
    return 'Zuletzt gesehen um $time';
  }

  @override
  String get groupNotShowing => 'Zeigt nicht, wo er oder sie ist';

  @override
  String get groupYouNotShowing => 'Du zeigst nicht, wo du bist';

  @override
  String groupOnMap(String name) {
    return '$name auf der Karte zeigen';
  }

  @override
  String get groupWalkNote =>
      'Gehzeiten sind Schätzungen nach der Luftlinie. Die Karten-App zeigt den echten Weg.';

  @override
  String get groupYourLocation => 'Dein Standort';

  @override
  String get groupShowIntro =>
      'Zeig den anderen, wo du bist, so lange du willst. Der Standort wird nur gesendet, solange TravelBuddy auf deinem Handy geöffnet ist, und endet von selbst.';

  @override
  String groupShowHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String get groupShowButton => 'Zeigen, wo ich bin';

  @override
  String groupShowingUntil(String time) {
    return 'Die anderen sehen bis $time, wo du bist.';
  }

  @override
  String get groupShowingNote =>
      'Gesendet, solange TravelBuddy geöffnet ist. Ist es geschlossen, sehen die anderen, wann du zuletzt gesehen wurdest.';

  @override
  String get groupStopShowing => 'Nicht mehr zeigen, wo ich bin';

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
      'Wo du bist, nur solange du es einer geteilten Reise zeigst: Dein Standort geht für die Personen, die diese Reise teilen, an den Server von TravelBuddy und wird gelöscht, wenn die gewählte Zeit endet, wenn du aufhörst oder wenn du die Reise verlässt. Ein Treffpunkt wird 3 Stunden nach seiner Uhrzeit gelöscht (nach einem Tag, wenn er keine hat).';

  @override
  String get voteTitle => 'Gruppenentscheidungen';

  @override
  String get voteRowNote =>
      'Frag die Gruppe, und alle stimmen auf ihrem Handy ab';

  @override
  String get voteNone =>
      'Noch keine Frage an die Gruppe. Stell eine, und alle stimmen auf ihrem Handy ab.';

  @override
  String get voteAsk => 'Die Gruppe fragen';

  @override
  String get voteAskNew => 'Etwas Neues fragen';

  @override
  String voteAskedBy(String name) {
    return 'Gefragt von $name';
  }

  @override
  String get voteAskedByYou => 'Von dir gefragt';

  @override
  String voteClosesAt(String time) {
    return 'Abstimmung endet um $time';
  }

  @override
  String get voteOpenUntilCounted => 'Offen, bis jemand die Stimmen zählt';

  @override
  String voteCountedBy(String name, String time) {
    return 'Gezählt von $name um $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Beendet um $time';
  }

  @override
  String voteDecided(String option) {
    return 'Entschieden: $option';
  }

  @override
  String voteTie(String options) {
    return 'Gleichstand: $options';
  }

  @override
  String get voteNoVotes => 'Niemand hat abgestimmt';

  @override
  String voteProgress(int voted, int total) {
    return 'Stimmen: $voted von $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Noch nicht abgestimmt: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stimmen',
      one: '1 Stimme',
      zero: 'Keine Stimmen',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Nicht mitgezählt · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Deine Stimme';

  @override
  String get voteWithdraw => 'Meine Stimme zurücknehmen';

  @override
  String get voteCount => 'Stimmen jetzt zählen';

  @override
  String get voteNeedsTitle => 'Bedürfnisse bei Gruppenentscheidungen';

  @override
  String get voteNeedsNote =>
      'Die Leute, mit denen du diese Reise teilst, sehen sie. Eine Option, die als ungeeignet dafür markiert ist, wird nicht mitgezählt.';

  @override
  String get needStepFree => 'Stufenloser Zugang';

  @override
  String get needVegetarian => 'Vegetarisch';

  @override
  String get needVegan => 'Vegan';

  @override
  String get needHalal => 'Halal';

  @override
  String get needGlutenFree => 'Glutenfrei';

  @override
  String get voteChanged =>
      'Die Abstimmung hat sich geändert, während du sie angesehen hast. Das ist der neueste Stand.';

  @override
  String get voteStillOpen =>
      'Die Frage einer anderen Person ist noch offen. Zähl sie zuerst, oder warte, bis sie endet.';

  @override
  String get voteNewTitle => 'Die Gruppe fragen';

  @override
  String get voteNewQuestion => 'Frage';

  @override
  String get voteNewQuestionHint => 'Zum Beispiel: Wo essen wir heute Abend?';

  @override
  String get voteNewOptions => 'Optionen';

  @override
  String voteNewOption(int n) {
    return 'Option $n';
  }

  @override
  String get voteNewRemove => 'Diese Option entfernen';

  @override
  String get voteNewDoesNotSuit => 'Ungeeignet bei:';

  @override
  String get voteNewNeedQuestion => 'Schreib die Frage, höchstens 120 Zeichen.';

  @override
  String get voteNewNeedOptions =>
      'Schreib mindestens zwei verschiedene Optionen, je höchstens 80 Zeichen.';

  @override
  String get voteNewAdd => 'Option hinzufügen';

  @override
  String get voteNewOpenFor => 'Abstimmung endet';

  @override
  String get voteForCounted => 'Beim Zählen';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'In $minutes Minuten',
      one: 'In 1 Minute',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'In $hours Stunden',
      one: 'In 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'An die Gruppe senden';

  @override
  String get privacyGroupVote =>
      'Deine Stimmen und deine Bedürfnisse bei Gruppenentscheidungen, nur in einer geteilten Reise: Sie gehen an den Server von TravelBuddy, für die Leute, die diese Reise teilen. Eine Abstimmung wird einen Tag nach dem Zählen gelöscht; deine Bedürfnisse, wenn du sie änderst, wenn du die Reise verlässt oder mit der Reise.';

  @override
  String get tapAskGroup => 'Die Gruppe abstimmen lassen';

  @override
  String get arrivalTitle => 'Ankunft';

  @override
  String get arrivalRowNote =>
      'Deine erste Nacht, Notrufnummern, Geld. Funktioniert offline.';

  @override
  String arrivalIn(String country) {
    return 'Ankunft: $country';
  }

  @override
  String get arrivalSaved =>
      'Alles hier ist auf deinem Handy gespeichert und funktioniert ohne Verbindung.';

  @override
  String get arrivalStayTitle => 'Deine erste Nacht';

  @override
  String get arrivalStayNone =>
      'Noch keine Buchung für deine erste Nacht in der Wallet. Füge sie vor dem Flug hinzu, dann ist sie bei der Landung hier.';

  @override
  String get arrivalStayAdd => 'Buchung zur Wallet hinzufügen';

  @override
  String get arrivalDirections => 'Route in deiner Karten-App';

  @override
  String arrivalFaresNone(String country) {
    return 'Übliche Taxi- und Nahverkehrspreise für $country sind noch nicht geprüft, deshalb werden keine angezeigt.';
  }

  @override
  String get arrivalEmergencyTitle => 'Notrufnummern';

  @override
  String get arrivalMoneyTitle => 'Geld und Telefon';

  @override
  String get arrivalCurrency => 'Landeswährung';

  @override
  String get arrivalCallingCode => 'Landesvorwahl';

  @override
  String arrivalFacts(String date) {
    return 'Währung und Vorwahl aus öffentlichen Quellen, Stand $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Wo es Bargeld und eine SIM oder eSIM gibt, ist für $country noch nicht geprüft.';
  }

  @override
  String get arrivalScamsTitle => 'Betrugsmaschen und Bräuche';

  @override
  String arrivalScamsNone(String country) {
    return 'Übliche Betrugsmaschen und Bräuche für $country sind noch nicht geprüft, deshalb wird nichts angezeigt statt geraten.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy kennt das Land dieser Reise noch nicht, deshalb gibt es keine Ankunftsinfo.';

  @override
  String get sosTitle => 'Schnelle Hilfe';

  @override
  String get sosSetupTitle => 'Diskreter Notruf';

  @override
  String get sosHelpNote =>
      'Ein versteckter Weg, deinen Standort zu teilen, ein Scheinanruf, Notrufnummern';

  @override
  String get sosIntro =>
      'Für Momente, in denen du nicht offen telefonieren kannst. Die schnelle Hilfe teilt deinen Standort für eine begrenzte Zeit mit deinem Notfallkontakt, kann einen Scheinanruf zeigen, damit du gehen kannst, und legt die Notrufnummern einen Tipp entfernt bereit. Sie macht kein Geräusch und ruft nie von selbst jemanden an.';

  @override
  String get sosHowTitle => 'So öffnest du die schnelle Hilfe';

  @override
  String get sosHowIcon =>
      'Halte das TravelBuddy-Symbol auf dem Startbildschirm gedrückt und wähle Schnelle Hilfe';

  @override
  String get sosHowHelp => 'Oder halte unten in der App Hilfe gedrückt';

  @override
  String get sosWhoTitle => 'Wer benachrichtigt wird';

  @override
  String get sosNoContactSetup =>
      'Noch kein Notfallkontakt. Füge einen hinzu: Er bestätigt seine E-Mail-Adresse einmal und bekommt dann einen Link zu deinem Standort, wenn du die schnelle Hilfe nutzt.';

  @override
  String get sosSetUp => 'Notfallkontakt hinzufügen';

  @override
  String get sosShareOffSetup =>
      'Teilen per E-Mail ist noch nicht eingeschaltet. Bis dahin bietet die schnelle Hilfe an, deinen Standort per Nachricht zu senden.';

  @override
  String get sosShareFor => 'Standort teilen für';

  @override
  String sosMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get sosCallerTitle => 'Scheinanruf von';

  @override
  String get sosCallerDefault => 'Zuhause';

  @override
  String get sosCallerHint => 'Der Name, den der Scheinanruf zeigt';

  @override
  String get sosTryCall => 'Scheinanruf ausprobieren';

  @override
  String get sosTry => 'Schnelle Hilfe ausprobieren (nichts wird gesendet)';

  @override
  String get sosFakeCall => 'Scheinanruf';

  @override
  String get sosNeverDials =>
      'Nichts hier ruft von selbst jemanden an, und die Seite macht kein Geräusch.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Dein Standort wird in $seconds s mit $name geteilt';
  }

  @override
  String get sosCancel => 'Abbrechen';

  @override
  String get sosCancelled => 'Abgebrochen. Nichts wurde gesendet.';

  @override
  String get sosStarting => 'Standort wird geteilt …';

  @override
  String sosSharing(String name, String time) {
    return 'Dein Standort wird bis $time mit $name geteilt';
  }

  @override
  String sosSent(String name, String time) {
    return '$name hat um $time einen Link per E-Mail bekommen.';
  }

  @override
  String sosNotSent(String name) {
    return 'Die E-Mail an $name konnte nicht gesendet werden. Sende deinen Standort zusätzlich per Nachricht.';
  }

  @override
  String get sosStop => 'Teilen beenden';

  @override
  String get sosEnded => 'Teilen beendet. Es wird nichts mehr gesendet.';

  @override
  String get sosQueued =>
      'Keine Verbindung. Dein Standort wird geteilt, sobald es eine gibt, solange TravelBuddy geöffnet ist.';

  @override
  String get sosNoContact =>
      'Kein Notfallkontakt eingerichtet, daher kann dein Standort nicht per E-Mail geteilt werden.';

  @override
  String sosNotConfirmed(String name) {
    return '$name hat die E-Mail-Adresse noch nicht bestätigt, daher kann nichts gesendet werden.';
  }

  @override
  String get sosShareOff => 'Teilen per E-Mail ist noch nicht eingeschaltet.';

  @override
  String get sosShareFailed => 'Das Teilen hat diesmal nicht geklappt.';

  @override
  String get sosMessageNote =>
      'Du kannst deinen Standort selbst über deine Nachrichten-App senden.';

  @override
  String get sosSendMessage => 'Standort per Nachricht senden';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'Ich brauche Hilfe. Hier bin ich: $link (um $time, auf etwa $meters m genau).';
  }

  @override
  String get sosMessageNoPlace =>
      'Ich brauche Hilfe. Mein Handy konnte nicht feststellen, wo ich bin.';

  @override
  String get sosTrialNote =>
      'Eine Probe: Es wird nichts an niemanden gesendet. So sieht die schnelle Hilfe aus.';

  @override
  String get fakeIncoming => 'Eingehender Anruf';

  @override
  String get fakeAccept => 'Annehmen';

  @override
  String get fakeDecline => 'Ablehnen';

  @override
  String get fakeEnd => 'Beenden';

  @override
  String get privacySos =>
      'Schnelle Hilfe, nur wenn du sie nutzt: Dein Standort geht an den Server von TravelBuddy, und dein Notfallkontakt bekommt eine E-Mail mit einem Link dazu, aktualisiert, solange die App geöffnet ist, bis zur gewählten Zeit. Danach wird er gelöscht.';
}
