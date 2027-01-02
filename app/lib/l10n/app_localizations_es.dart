// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'Tu guía es un acompañante de IA, no una persona.';

  @override
  String get translationNotice =>
      'Este idioma lo tradujo una IA y aún no lo ha revisado un hablante nativo.';

  @override
  String get navCompanion => 'Guía';

  @override
  String get navTrip => 'Viaje';

  @override
  String get navWallet => 'Cartera';

  @override
  String get navHelp => 'Ayuda';

  @override
  String get navMore => 'Más';

  @override
  String get screenWelcome => 'Te damos la bienvenida';

  @override
  String get screenCompanion => 'Guía';

  @override
  String get screenTripAndMap => 'Viaje y mapa';

  @override
  String get screenInterpreter => 'Intérprete';

  @override
  String get screenWalletAndScan => 'Cartera y escáner';

  @override
  String get screenHelpAndReminders => 'Ayuda y recordatorios';

  @override
  String get screenPassAndOffers => 'Pase y ofertas';

  @override
  String get screenSettings => 'Ajustes';

  @override
  String get purposeCompanion =>
      'Habla, interpreta, escanea o pide ayuda. Tu viaje activo siempre está a la vista.';

  @override
  String get purposeTrip => 'Tu itinerario, las rutas y el siguiente paso.';

  @override
  String get purposeInterpreter =>
      'Habla con alguien en su idioma, con lo que dicen ambos en pantalla.';

  @override
  String get purposeWallet =>
      'Billetes y pases guardados en su forma original y disponibles sin conexión.';

  @override
  String get purposeHelp =>
      'Números de emergencia y ayuda que funcionan sin conexión y sin pase.';

  @override
  String get purposePass =>
      'Tu pase de viaje, lo que has usado y ofertas si decides verlas.';

  @override
  String get comingLater =>
      'Esta parte llegará en una versión de prueba posterior.';

  @override
  String get helpFindNumbers => 'Números de emergencia de cualquier país';

  @override
  String get coverageTitle => 'Dónde puede ayudarte TravelBuddy';

  @override
  String get coverageSubtitle =>
      'Cada país y territorio, con su estado de cobertura';

  @override
  String get coverageSearchHint => 'Busca un país o territorio';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString países y territorios, $languagesString idiomas. Datos del $date.';
  }

  @override
  String get coverageLoadError => 'No se pudieron leer los datos de cobertura.';

  @override
  String get layerAvailable => 'Disponible, sin revisar';

  @override
  String get layerReviewed => 'Revisado por un hablante local';

  @override
  String get layerVerified => 'Comprobado en un viaje real';

  @override
  String get chipAvailable => 'Disponible';

  @override
  String get chipReviewed => 'Revisado';

  @override
  String get chipVerified => 'Comprobado';

  @override
  String get layerAvailableExplain =>
      'Aquí la app funciona con datos públicos e IA. Nadie lo ha comprobado aún para este lugar.';

  @override
  String get layerReviewedExplain =>
      'Un hablante del idioma local ha revisado la información de emergencia, compra y seguridad.';

  @override
  String get layerVerifiedExplain =>
      'Un viajero real ha usado TravelBuddy aquí y el recorrido principal funcionó.';

  @override
  String get fieldRegion => 'Región';

  @override
  String get fieldCapital => 'Capital';

  @override
  String get fieldCallingCode => 'Prefijo telefónico';

  @override
  String get fieldCurrency => 'Moneda';

  @override
  String get fieldLanguages => 'Idiomas oficiales';

  @override
  String get fieldTimeZones => 'Husos horarios';

  @override
  String get emergencyTitle => 'Números de emergencia';

  @override
  String get emergencyAllServices => 'Todos los servicios';

  @override
  String get emergencyPolice => 'Policía';

  @override
  String get emergencyAmbulance => 'Ambulancia';

  @override
  String get emergencyFire => 'Bomberos';

  @override
  String get emergencyNotes => 'Notas';

  @override
  String get emergencyUnknown =>
      'Se desconoce para este territorio. Pregunta en el lugar o consulta con el operador antes de necesitarlo.';

  @override
  String get emergencyReviewed => 'Comprobado con la fuente oficial.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Tomado de una fuente pública el $date; aún no lo ha revisado un hablante local.';
  }

  @override
  String emergencyCall(String number) {
    return 'Llamar al $number';
  }

  @override
  String get availabilityTitle => 'Disponibilidad';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Rutas de transporte público';

  @override
  String get valueUnknown => 'desconocido';

  @override
  String get valueYes => 'sí';

  @override
  String get valueNo => 'no';

  @override
  String get valueNone => 'ninguno';

  @override
  String get valuePartial => 'parcial';

  @override
  String get valueLimited => 'limitado';

  @override
  String get settingsLanguage => 'Idioma de la app';

  @override
  String get settingsLanguageSystem => 'Igual que el teléfono';

  @override
  String get settingsTheme => 'Apariencia';

  @override
  String get themeSystem => 'Igual que el teléfono';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get settingsTextSize => 'Tamaño del texto';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Reducir movimiento';

  @override
  String get settingsReduceMotionHint =>
      'Menos animaciones. La cara del guía queda quieta.';

  @override
  String get settingsAbout => 'Información y fuentes de datos';

  @override
  String aboutVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get aboutData =>
      'Datos de países adaptados de mledoze/countries (Open Database License). Números de emergencia adaptados de Wikipedia (CC BY-SA 4.0). Husos horarios de IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Licencias de código abierto';

  @override
  String get welcomeHeadline => 'Tu amigo local, viajes adonde viajes';

  @override
  String get welcomeStart => 'Empezar un viaje';

  @override
  String get welcomeLater => 'Echar un vistazo primero';

  @override
  String get tripEmptyTitle => 'Aún no hay ningún viaje';

  @override
  String get tripEmptyBody =>
      'Dile a TravelBuddy adónde vas. No necesita tu ubicación.';

  @override
  String get tripNew => 'Nuevo viaje';

  @override
  String get tripEdit => 'Editar viaje';

  @override
  String get tripDestination => 'Destino';

  @override
  String get tripDestinationPick => 'Elige un país o territorio';

  @override
  String get tripPlace => 'Primer lugar donde estarás';

  @override
  String get tripPlaceHint =>
      'Una ciudad, zona o dirección, por ejemplo Asakusa';

  @override
  String get tripDates => 'Fechas del viaje';

  @override
  String get tripDatesNotSet => 'Fechas sin definir';

  @override
  String tripDatesRange(String start, String end) {
    return '$start a $end';
  }

  @override
  String get tripChooseDates => 'Elegir fechas';

  @override
  String get tripClearDates => 'Borrar fechas';

  @override
  String get tripTravelers => 'Quién viaja';

  @override
  String get tripReplyLanguage => 'El guía te habla en';

  @override
  String get tripLocalLanguage => 'Interpretar con la gente local en';

  @override
  String get languageSameAsApp => 'Igual que la app';

  @override
  String get tripSave => 'Guardar viaje';

  @override
  String get tripDelete => 'Eliminar viaje';

  @override
  String tripDeleteConfirm(String title) {
    return '¿Eliminar $title? Los viajeros se mantienen guardados.';
  }

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get tripActive => 'Viaje activo';

  @override
  String get tripMakeActive => 'Hacer que este sea el viaje activo';

  @override
  String get tripOtherTrips => 'Otros viajes';

  @override
  String get tripNeedsDestination => 'Primero elige un destino.';

  @override
  String tripOverlapWarning(String title) {
    return 'Estas fechas coinciden con $title. Comprueba que abriste el viaje correcto.';
  }

  @override
  String get tripDataRecovered =>
      'Algunos viajes guardados no se pudieron leer y se apartaron en este teléfono. Revisa tus viajes y añade los que falten.';

  @override
  String get travelerAdd => 'Añadir viajero';

  @override
  String get travelerName => 'Nombre';

  @override
  String get travelerLabel => 'Etiqueta (opcional)';

  @override
  String get travelerLabelHint => 'Por ejemplo Mamá, o un apellido';

  @override
  String travelerDuplicate(String name) {
    return 'Ya hay alguien guardado como $name. Añade una etiqueta para que sus billetes nunca se confundan.';
  }

  @override
  String get travelerStepFree => 'Necesita rutas sin escalones';

  @override
  String get travelerYou => 'Tú';

  @override
  String companionActiveTrip(String title) {
    return 'Viaje activo: $title';
  }

  @override
  String get companionNoTrip =>
      'No hay viaje activo. Elige o empieza uno en Viaje.';

  @override
  String get factLive => 'En directo';

  @override
  String get factScheduled => 'Programado';

  @override
  String get factCached => 'Último dato';

  @override
  String get factEstimated => 'Estimación';

  @override
  String get factUnknown => 'Desconocido';

  @override
  String factCheckedAt(String time) {
    return 'consultado a las $time';
  }

  @override
  String factSource(String name) {
    return 'Fuente: $name';
  }

  @override
  String get factLiveUnavailable => 'Estado en directo no disponible';

  @override
  String get medTitle => 'Recordatorios de medicación';

  @override
  String get medSubtitle =>
      'Tu propio horario, recordado a tiempo, incluso sin conexión';

  @override
  String get medNotAdvice =>
      'Los recordatorios siguen el horario que introduces. TravelBuddy no da consejo médico. Consulta a un médico o farmacéutico antes de cambiar un horario.';

  @override
  String get medAdd => 'Añadir recordatorio de medicación';

  @override
  String get medEmpty => 'Aún no hay recordatorios de medicación.';

  @override
  String get medLabel =>
      'Nombre del medicamento, tal como aparece en el envase';

  @override
  String get medInstructions => 'Instrucciones de tu médico o farmacéutico';

  @override
  String get medInstructionsHint =>
      'Se guardan tal como las escribes; la app nunca las cambia';

  @override
  String get medTimes => 'Horas';

  @override
  String get medAddTime => 'Añadir una hora';

  @override
  String get medZone => 'Zona horaria de estas horas';

  @override
  String get medZoneInvalid => 'Elige una zona horaria de la lista.';

  @override
  String get medUsePhoneZone => 'Usar la zona horaria de este teléfono';

  @override
  String get medNeedTime => 'Añade al menos una hora.';

  @override
  String get medNeedLabel => 'Escribe el nombre del medicamento.';

  @override
  String medSimilar(String label) {
    return 'Se parece a $label, que ya está guardado. Revisa ambos antes de confirmar.';
  }

  @override
  String get medReplacement => 'Usar otro horario durante el viaje';

  @override
  String get medReplacementHint =>
      'Solo si tu médico o farmacéutico te dio uno para este viaje.';

  @override
  String get medReview => 'Revisar y confirmar';

  @override
  String get medReviewIntro =>
      'Léelo con atención. Los recordatorios empiezan solo cuando confirmes.';

  @override
  String get medConfirm => 'Confirmar y activar recordatorios';

  @override
  String get medChange => 'Cambiar';

  @override
  String get medDraft => 'Sin confirmar: no hay recordatorios';

  @override
  String get medOn => 'Recordatorios activados';

  @override
  String get medTripScheduleActive => 'Usando el horario del viaje';

  @override
  String get medToday => 'Últimas y próximas 24 horas';

  @override
  String medPreview(String time, String place) {
    return 'Son las $time en $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'Son las $time del día siguiente en $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'Son las $time del día anterior en $place';
  }

  @override
  String get medStatusUpcoming => 'Próxima';

  @override
  String get medStatusDue => 'Toca ahora';

  @override
  String get medStatusSnoozed => 'Pospuesta';

  @override
  String get medStatusTaken => 'Tomada';

  @override
  String get medStatusDismissed => 'Descartada, no marcada como tomada';

  @override
  String get medStatusMissed =>
      'Omitida. Revisa tu plan o consulta a un profesional antes de tomar una dosis tarde.';

  @override
  String get medTaken => 'Tomada';

  @override
  String get medSnooze => 'Posponer 10 min';

  @override
  String get medDismiss => 'Descartar';

  @override
  String get medShowNames =>
      'Mostrar nombres de medicamentos en las notificaciones';

  @override
  String get medShowNamesHint =>
      'Si está desactivado, la pantalla de bloqueo solo dice que es la hora de tu rutina.';

  @override
  String get medClockChange => 'Movida por un cambio de hora';

  @override
  String get medDelete => 'Eliminar recordatorio';

  @override
  String medDeleteConfirm(String label) {
    return '¿Eliminar $label y su historial?';
  }

  @override
  String get notifGenericTitle => 'Recordatorio de rutina';

  @override
  String get notifGenericBody => 'Es la hora de tu rutina.';

  @override
  String notifNamedTitle(String label) {
    return 'Hora de $label';
  }

  @override
  String get medDeliveryOff =>
      'Las notificaciones de TravelBuddy están desactivadas, así que los recordatorios solo aparecen dentro de la app. Puedes permitirlas en los ajustes del teléfono.';

  @override
  String get medDeliveryLate =>
      'Este teléfono puede enviar los recordatorios con unos minutos de retraso. Permite alarmas y recordatorios para TravelBuddy en los ajustes del teléfono para recibirlos a tiempo.';

  @override
  String get medDeliveryNotAsked =>
      'Los recordatorios pedirán permiso para enviar notificaciones cuando confirmes un plan.';

  @override
  String get medRecovered =>
      'Algunos recordatorios guardados no se pudieron leer y se apartaron en este teléfono. Revisa tu lista y añade los que falten.';

  @override
  String get medNextDoses => 'Próximas dosis después de confirmar';

  @override
  String medLastTaken(String when) {
    return 'Última vez marcada como tomada: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'Marcaste una dosis como tomada: $when. Revisa el plan de tu médico o farmacéutico antes de tomar la primera dosis de este horario.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Los recordatorios del teléfono están programados hasta el $date. Abrir TravelBuddy antes programa los siguientes.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Confirmado: los recordatorios solo aparecen dentro de la app';

  @override
  String get setAsideDelete => 'Eliminar la copia apartada';

  @override
  String get saveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get childCardLost => 'Estoy perdido. Por favor, ayúdame.';

  @override
  String childCardName(String name) {
    return 'Me llamo $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Edad: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Alergias y notas médicas: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Por favor, llama a mis padres: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Nos alojamos en: $stay';
  }

  @override
  String get childCardsTitle => 'Tarjetas infantiles';

  @override
  String get childCardsSubtitle =>
      'Una tarjeta en el idioma local para un niño perdido. Funciona sin conexión.';

  @override
  String get childCardAdd => 'Añadir un niño';

  @override
  String get childCardEditTitle => 'Tarjeta infantil';

  @override
  String get childCardFieldName => 'Nombre del niño';

  @override
  String get childCardFieldAge => 'Edad (opcional)';

  @override
  String get childCardFieldNotes => 'Alergias y notas médicas (opcional)';

  @override
  String get childCardFieldPhone => 'Teléfono de un padre o madre';

  @override
  String get childCardFieldStay => 'Dónde se alojan (opcional)';

  @override
  String get childCardPhotoTake => 'Hacer una foto';

  @override
  String get childCardPhotoChoose => 'Elegir una foto';

  @override
  String get childCardPhotoRemove => 'Quitar la foto';

  @override
  String get childCardShare => 'Compartir o imprimir';

  @override
  String get childCardNoTrip =>
      'Elige un viaje activo para mostrar esta tarjeta también en el idioma local.';

  @override
  String childCardNoLocal(String language) {
    return 'La tarjeta aún no está disponible en $language, así que se muestra en inglés.';
  }

  @override
  String get childCardNeedName => 'Escribe el nombre del niño.';

  @override
  String get childCardNeedPhone =>
      'Escribe un número de teléfono al que llamar.';

  @override
  String get childCardAgeInvalid => 'Escribe una edad de 0 a 17.';

  @override
  String childCardDeleteConfirm(String name) {
    return '¿Eliminar la tarjeta de $name? También se eliminará su foto.';
  }

  @override
  String get childCardPrivacy =>
      'Se guarda en este teléfono. TravelBuddy no la envía a ningún sitio salvo que la compartas, pero la copia de seguridad del teléfono puede incluirla.';

  @override
  String get childCardEmpty => 'Aún no hay tarjetas infantiles.';

  @override
  String get childCardEdit => 'Editar tarjeta';

  @override
  String get childCardRecovered =>
      'Algunas tarjetas infantiles guardadas no se pudieron leer y se apartaron en este teléfono. Revisa la lista y añade las que falten.';

  @override
  String get childCardShareFailed =>
      'No se pudo compartir la tarjeta. Inténtalo de nuevo.';

  @override
  String get childCardNoLocalKnown =>
      'No se conoce un idioma local para este destino, así que la tarjeta se muestra en inglés.';

  @override
  String get navToday => 'Hoy';

  @override
  String get navTrips => 'Viajes';

  @override
  String navTalk(String name) {
    return 'Conoce a $name';
  }

  @override
  String get aiGuideLabel => 'Guía con IA';

  @override
  String get todayNoTrip => '¿Adónde vamos?';

  @override
  String get todayStartTrip => 'Empezar un viaje';

  @override
  String get todaySeeTrip => 'Ver mi viaje';

  @override
  String guideGreeting(String name) {
    return '¡Hola! Soy $name, tu guía con IA. Te ayudaré a orientarte, hablar con la gente y viajar con seguridad.';
  }

  @override
  String get guideHear => 'Escuchar a tu guía';

  @override
  String get guideStop => 'Detener';

  @override
  String get guidePreviewNote =>
      'Vista previa: la cara de tu guía con IA y la voz de tu teléfono. La conversación llegará más adelante.';

  @override
  String get guideVoiceFallback =>
      'Tu teléfono aún no tiene voz para este idioma, así que el guía habla en inglés.';

  @override
  String get todayPickTrip => '¿En qué viaje estamos?';

  @override
  String get todayChooseTrip => 'Elegir un viaje';

  @override
  String get guideNoVoice =>
      'Este teléfono no tiene ninguna voz instalada, así que el guía muestra sus palabras solo como subtítulos.';

  @override
  String get childCardDeleteWaiting =>
      'La foto todavía se está guardando, así que la tarjeta no se ha eliminado. Vuelve a pulsar Eliminar en un momento.';

  @override
  String linaAndYou(String name) {
    return '$name y tú';
  }

  @override
  String get linaAndYouHint => 'Su nombre, cómo te llama y lo que recuerda';

  @override
  String get guideNotPerson => 'Tu guía con IA, no una persona';

  @override
  String get guideNameLabel => 'Su nombre';

  @override
  String guideNameHint(String name) {
    return 'Déjalo vacío para usar $name.';
  }

  @override
  String get callMeLabel => 'Cómo te llama';

  @override
  String get callMeNotSet => 'Sin definir';

  @override
  String get callMeHint =>
      'Se guarda en este teléfono. La copia de seguridad de tu teléfono puede incluirlo.';

  @override
  String get toneLabel => 'Cómo habla';

  @override
  String get toneFriendly => 'Cercana';

  @override
  String get toneProfessional => 'Profesional';

  @override
  String get tonePlayful => 'Divertida';

  @override
  String toneNote(String name) {
    return '$name lo usará cuando pueda hablar contigo.';
  }

  @override
  String memoriesTitle(String name) {
    return 'Lo que recuerda $name';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Guardado en este teléfono; la copia de seguridad del propio teléfono puede incluirlo. Mientras hablas con $name, lo lee cuando ayuda y va a Gemini de Google con tu conversación. Borra lo que quieras cuando quieras.';
  }

  @override
  String get memoriesEmpty =>
      'Todavía nada. Añade cosas que deba tener en cuenta, como una alergia o tu comida favorita.';

  @override
  String get memoryAdd => 'Añadir algo';

  @override
  String get memoryAddHint => 'Por ejemplo: soy alérgico a los frutos secos';

  @override
  String get memoryForget => 'Olvidar esto';

  @override
  String get memoriesForgetAll => 'Olvidarlo todo';

  @override
  String memoriesForgetAllConfirm(String name) {
    return '¿Quieres que $name olvide todo lo que recuerda? No se puede deshacer.';
  }

  @override
  String get memoryForgotten => 'Olvidado';

  @override
  String get actionUndo => 'Deshacer';

  @override
  String memoriesFull(String name) {
    return '$name recuerda hasta 50 cosas. Borra una para añadir otra.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return '¡Hola, $you! Soy $name, tu guía con IA. Te ayudaré a orientarte, hablar con la gente y viajar con seguridad.';
  }

  @override
  String guideRecovered(String name) {
    return 'Parte de lo que recordaba $name no se pudo leer y se apartó en este teléfono. Revisa la lista y añade lo que falte.';
  }

  @override
  String get undoChangedSince =>
      'Ha cambiado desde entonces, así que no se puede deshacer.';

  @override
  String helpEmergencyIn(String country) {
    return 'Emergencia en $country';
  }

  @override
  String get helpNoTrip =>
      'Añade un viaje con su destino para ver aquí los números de emergencia de ese país. Los de cualquier país están a un toque, más abajo.';

  @override
  String get helpAllCountries => 'Números de emergencia de cualquier país';

  @override
  String get helpDialerNote =>
      'Cada botón abre el marcador del teléfono con el número escrito; tú pulsas llamar. Funciona sin conexión.';

  @override
  String helpCannotCall(String number) {
    return 'Este dispositivo no puede abrir una llamada. Marca el $number desde un teléfono.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'También: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'Prueba la cara en vídeo de $name (prueba)';
  }

  @override
  String get faceTestTitle => 'Cara en vídeo (prueba)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'Una prueba de una cara realista que habla con la voz en directo de $name. Usa internet y cada sesión dura como máximo $minutes minutos.';
  }

  @override
  String get faceTestStart => 'Empezar';

  @override
  String faceTestSayHello(String name) {
    return 'Pide a $name que salude';
  }

  @override
  String get faceTestHelloPrompt =>
      'Salúdame con cariño en una o dos frases cortas y dime en qué puedes ayudarme en mi viaje.';

  @override
  String get faceTestConnecting => 'Conectando…';

  @override
  String get faceTestEnded => 'La sesión ha terminado.';

  @override
  String get faceTestUnavailable =>
      'La cara en vídeo no está disponible ahora. Inténtalo más tarde.';

  @override
  String get faceTestLimit =>
      'Se han agotado las sesiones de cara en vídeo de hoy. Inténtalo mañana.';

  @override
  String get faceTestOffline =>
      'Sin conexión. Comprueba internet e inténtalo de nuevo.';

  @override
  String guideVoiceNote(String name) {
    return 'Con conexión, $name habla con una voz natural de IA; sin ella, con la voz de tu teléfono.';
  }

  @override
  String convTalk(String name) {
    return 'Habla con $name';
  }

  @override
  String get convStart => 'Empezar a hablar';

  @override
  String get convEnd => 'Terminar la conversación';

  @override
  String get convConnecting => 'Conectando…';

  @override
  String get convListening => 'Te escucho… habla cuando quieras.';

  @override
  String convSpeaking(String name) {
    return '$name está hablando…';
  }

  @override
  String get convInterrupt => 'Interrumpir';

  @override
  String get convEnded => 'La conversación ha terminado.';

  @override
  String convUnavailable(String name) {
    return 'Ahora no es posible hablar con $name. Inténtalo más tarde.';
  }

  @override
  String get convLimit =>
      'Se han agotado las conversaciones de hoy. Inténtalo mañana.';

  @override
  String convMicDenied(String name) {
    return 'El micrófono está desactivado para TravelBuddy. Puedes escribir a $name o permitir el micrófono en los ajustes del teléfono.';
  }

  @override
  String convTypeHint(String name) {
    return 'Escribe a $name';
  }

  @override
  String get convSend => 'Enviar';

  @override
  String get convYou => 'Tú';

  @override
  String convPrivacy(String name) {
    return '$name es una IA. Lo que dices va a Gemini de Google para que te responda; el servidor de TravelBuddy no lo recibe.';
  }

  @override
  String get walletIntro =>
      'Billetes, pases y reservas, guardados en este teléfono. Se abren sin internet.';

  @override
  String get walletAdd => 'Añadir un billete o pase';

  @override
  String get walletEmpty =>
      'Aún no hay nada. Añade una foto de un billete, pase o reserva para llevarlo contigo.';

  @override
  String get walletSectionReady => 'Listos para usar';

  @override
  String get walletSectionUpcoming => 'Próximos';

  @override
  String get walletSectionPast => 'Usados o caducados';

  @override
  String get walletKindTicket => 'Billete';

  @override
  String get walletKindPass => 'Pase';

  @override
  String get walletKindBooking => 'Reserva';

  @override
  String get walletKindDocument => 'Documento';

  @override
  String get walletStatusValid => 'Válido';

  @override
  String get walletStatusUpcoming => 'Aún no válido';

  @override
  String get walletStatusExpired => 'Caducado';

  @override
  String get walletStatusUsed => 'Usado';

  @override
  String walletExpiredBanner(String date) {
    return 'Caducó el $date. Ya no es válido.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Válido desde el $date.';
  }

  @override
  String get walletUsedBanner => 'Lo marcaste como usado.';

  @override
  String get walletMarkUsed => 'Marcar como usado';

  @override
  String get walletMarkNotUsed => 'Marcar como no usado';

  @override
  String get walletEdit => 'Editar';

  @override
  String get walletEditTitle => 'Billete o pase';

  @override
  String get walletFieldKind => 'Qué es';

  @override
  String get walletFieldTitle => 'Nombre';

  @override
  String get walletFieldTitleHint => 'Por ejemplo: tren de Tokio a Kioto';

  @override
  String get walletFieldHolder => 'Para quién es';

  @override
  String get walletFieldHolderHint => 'Déjalo vacío si es tuyo';

  @override
  String get walletFieldNotes => 'Localizador, asiento, notas';

  @override
  String get walletDates => 'Fechas de uso';

  @override
  String get walletDatesNone => 'Sin fechas';

  @override
  String get walletDatesChoose => 'Elegir fechas';

  @override
  String get walletDatesClear => 'Quitar fechas';

  @override
  String get walletNeedTitle => 'Ponle un nombre.';

  @override
  String get walletPrivacy =>
      'Solo se queda en este teléfono. La foto se guarda tal como se tomó.';

  @override
  String walletDeleteConfirm(String title) {
    return '¿Eliminar $title y su foto?';
  }

  @override
  String get walletRecovered =>
      'Algunos elementos guardados de la cartera no se pudieron leer y se apartaron en este teléfono. Revisa la lista y añade los que falten.';

  @override
  String get walletNoPhoto => 'Sin foto';

  @override
  String get walletPhotoHint =>
      'Pellizca para ampliar. Si un lector no puede leerlo, sube el brillo de la pantalla.';

  @override
  String get walletDeleteWaiting =>
      'La foto aún se está guardando, así que no se eliminó. Vuelve a intentarlo en un momento.';

  @override
  String walletForHolder(String name) {
    return 'Para $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'Desde el $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'Hasta el $date';
  }

  @override
  String interpIntro(String name) {
    return 'Habla por turnos, una frase cada vez. $name dice cada una en el otro idioma, en voz alta y en la pantalla.';
  }

  @override
  String get interpYouSpeak => 'Tú hablas';

  @override
  String get interpTheySpeak => 'La otra persona habla';

  @override
  String get interpChoose => 'Elige un idioma';

  @override
  String get interpSwap => 'Intercambiar idiomas';

  @override
  String get interpSame => 'Elige dos idiomas diferentes.';

  @override
  String get interpStart => 'Empezar a interpretar';

  @override
  String get interpHeard => 'Escuchado';

  @override
  String get interpTranslation => 'Traducción';

  @override
  String get interpTypeHint => 'Escribe para traducir';

  @override
  String interpPrivacy(String name) {
    return '$name es una IA y puede equivocarse: en temas médicos, legales o de seguridad, confírmalo con un profesional. Lo que se dice va a Gemini de Google para traducirse; el servidor de TravelBuddy no lo recibe.';
  }

  @override
  String get tripFindFlights => 'Buscar vuelos';

  @override
  String get tripFindStays => 'Buscar alojamiento';

  @override
  String get tripHandoffNote =>
      'Abre el sitio del propio proveedor. Los precios, la reserva y el pago son suyos; TravelBuddy no forma parte de la reserva.';

  @override
  String get tripHandoffFailed =>
      'No se pudo abrir el sitio. Inténtalo de nuevo.';

  @override
  String get budgetTitle => 'Presupuesto del viaje';

  @override
  String get budgetOpen => 'Presupuesto';

  @override
  String budgetCardTotal(String amount) {
    return 'Presupuesto: $amount';
  }

  @override
  String get budgetCardNoDates =>
      'Presupuesto fijado: añade fechas para ver el total';

  @override
  String get budgetIntro =>
      'Tus propias estimaciones, en una moneda. TravelBuddy las suma con exactitud; los precios en los sitios de reserva pueden variar.';

  @override
  String get budgetCurrency => 'Moneda';

  @override
  String get budgetFlights => 'Vuelos, por persona';

  @override
  String get budgetStay => 'Alojamiento, por noche';

  @override
  String get budgetTransport => 'Transporte local, por persona y día';

  @override
  String get budgetFood => 'Comida, por persona y día';

  @override
  String get budgetActivities => 'Actividades y entradas, en total';

  @override
  String budgetMargin(int percent) {
    return 'Margen para imprevistos: $percent %';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noches',
      one: '1 noche',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Subtotal';

  @override
  String budgetMarginLine(int percent) {
    return 'Margen $percent %';
  }

  @override
  String get budgetTotal => 'Total';

  @override
  String get budgetNeedDates =>
      'Añade las fechas del viaje para contar noches y días.';

  @override
  String get budgetRemove => 'Quitar presupuesto';

  @override
  String get budgetBadAmount => 'Usa números enteros hasta 100.000.000.';

  @override
  String get convTapToTalk => 'Toca para hablar';

  @override
  String get convTapToTalkHint =>
      'Para lugares ruidosos: el micrófono solo graba entre «Hablar» y «Listo».';

  @override
  String get convSpeak => 'Hablar';

  @override
  String get convDone => 'Listo';

  @override
  String get convTapToSpeakStatus => 'Toca «Hablar» cuando estés listo.';

  @override
  String get interpShowCard => 'Mostrar a pantalla completa';

  @override
  String get privacyTitle => 'Tus datos y tu privacidad';

  @override
  String get privacySubtitle =>
      'Qué se queda en este teléfono, qué sale de él y cómo borrarlo';

  @override
  String get privacyOnPhone => 'Guardado solo en este teléfono';

  @override
  String privacyMemories(String name) {
    return 'Lo que $name recuerda';
  }

  @override
  String get privacyLeaves => 'Lo que sale de tu teléfono, solo cuando lo usas';

  @override
  String privacyLina(String name) {
    return 'Hablar con $name y el Intérprete: lo que dices va a Gemini de Google para responderlo o traducirlo, junto con lo que $name lee de la app para responderte, como un viaje, un billete, un medicamento o lo que recuerda. El servidor de TravelBuddy no lo recibe.';
  }

  @override
  String privacyFace(String name) {
    return 'La cara en vídeo de $name: solo la voz de $name va a Simli, que mueve su cara. Tu voz no.';
  }

  @override
  String get privacyServer =>
      'El servidor de TravelBuddy: un código de instalación aleatorio para contar el uso diario. Ni nombre, ni viaje, ni palabras.';

  @override
  String get privacyBooking =>
      'Buscar vuelos y Buscar alojamiento: lo que buscas (lugares, fechas, número de viajeros) pasa por el servidor de TravelBuddy hasta el proveedor de viajes, Duffel; un enlace de reserva lo envía directamente a ese sitio cuando lo tocas. Cuando reservas en la app, los nombres, fechas de nacimiento, correo y teléfono de los viajeros siguen el mismo camino hasta Duffel y la aerolínea u hotel. Nuestro servidor no guarda nada de ello.';

  @override
  String get privacyNoTracking => 'Sin publicidad, sin rastreo, sin analítica.';

  @override
  String get privacyPermissions => 'Permisos';

  @override
  String get privacyPermissionsText =>
      'El micrófono, la cámara, las fotos y las notificaciones se piden cuando se necesitan por primera vez. Puedes cambiarlos en cualquier momento.';

  @override
  String get privacyOpenSettings => 'Abrir los ajustes del teléfono';

  @override
  String get privacyDelete => 'Borrar todo';

  @override
  String get privacyDeleteText =>
      'Borra todo lo que aparece en «Guardado solo en este teléfono», con sus fotos, recordatorios y copias de seguridad. Los ajustes se mantienen.';

  @override
  String get privacyDeleteConfirm =>
      '¿Borrar todo lo de este teléfono? No se puede deshacer.';

  @override
  String get privacyDeleted => 'Todo está borrado.';

  @override
  String get rideTitle => 'Registros de trayectos';

  @override
  String get rideSubtitle =>
      'Antes de subir a un taxi o VTC: su foto y su matrícula, listas para compartir.';

  @override
  String get rideAdd => 'Registrar un trayecto';

  @override
  String get rideEmpty =>
      'No hay trayectos registrados. Antes de subir, fotografía el coche y anota su matrícula.';

  @override
  String get ridePlate => 'Matrícula';

  @override
  String get rideCar => 'Coche: color, marca, empresa';

  @override
  String get rideDriver => 'Nombre del conductor, si aparece';

  @override
  String get rideNeedPlate => 'Escribe la matrícula.';

  @override
  String get rideShare => 'Compartir con alguien';

  @override
  String rideShareText(String time, String plate) {
    return 'Trayecto a las $time: matrícula $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Coche: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Conductor: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Se guarda en este teléfono $days días y luego se borra. Solo se comparte si tocas Compartir.';
  }

  @override
  String get rideDeleteConfirm =>
      '¿Borrar este registro de trayecto y su foto?';

  @override
  String get meetTitle => 'Punto de encuentro';

  @override
  String get meetHint =>
      'En un lugar concurrido, elige dónde reuniros si os separáis. Todas las tarjetas de niños lo muestran hasta que termina.';

  @override
  String get meetSet => 'Fijar un punto de encuentro';

  @override
  String get meetChange => 'Cambiar';

  @override
  String get meetRemove => 'Quitar';

  @override
  String get meetPlace => 'Dónde reunirse';

  @override
  String get meetPlaceHint =>
      'Por ejemplo: bajo el reloj grande del vestíbulo principal';

  @override
  String get meetNote => 'Cómo encontrarlo (opcional)';

  @override
  String get meetUntil => 'Se muestra hasta';

  @override
  String get meetUntil2h => 'Dentro de 2 horas';

  @override
  String get meetUntil4h => 'Dentro de 4 horas';

  @override
  String get meetUntilToday => 'El final de hoy';

  @override
  String get meetUntilTomorrow => 'El final de mañana';

  @override
  String get meetNeedPlace => 'Indica dónde reuniros.';

  @override
  String meetActive(String time) {
    return 'Hasta las $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Punto de encuentro: $place';
  }

  @override
  String get costTitle => 'Gastos compartidos';

  @override
  String get costOpen => 'Gastos';

  @override
  String costCardTotal(String amount) {
    return 'Gastado: $amount';
  }

  @override
  String get costIntro =>
      'Lo que gasta el grupo, repartido a partes iguales entre quienes elijas. TravelBuddy lo suma con exactitud y muestra quién debe a quién.';

  @override
  String get costAdd => 'Añadir un gasto';

  @override
  String get costEmpty => 'Aún no hay gastos.';

  @override
  String get costTotal => 'Total gastado';

  @override
  String costOfBudget(String amount) {
    return 'de un presupuesto de $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'Se liquida en $currency';
  }

  @override
  String get costPeople => 'Quién pagó, quién debe';

  @override
  String costGetsBack(String amount) {
    return 'Recupera $amount';
  }

  @override
  String costOwes(String amount) {
    return 'Debe $amount';
  }

  @override
  String get costEven => 'En paz';

  @override
  String get costSettle => 'Para saldar cuentas';

  @override
  String costPays(String from, String to, String amount) {
    return '$from paga a $to $amount';
  }

  @override
  String get costAllSettled => 'Todos están en paz.';

  @override
  String get costEditTitle => 'Gasto';

  @override
  String get costWhat => 'Qué fue';

  @override
  String get costAmount => 'Importe';

  @override
  String costRate(String from, String to) {
    return '1 $from en $to';
  }

  @override
  String costRateNote(String date) {
    return 'Tipo introducido por ti el $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Introduce el tipo de cambio de $currency.';
  }

  @override
  String get costPaidBy => 'Pagado por';

  @override
  String get costSplit => 'Compartido por';

  @override
  String get costKind => 'Tipo';

  @override
  String get costKindFlights => 'Vuelos';

  @override
  String get costKindStay => 'Alojamiento';

  @override
  String get costKindTransport => 'Transporte';

  @override
  String get costKindFood => 'Comida';

  @override
  String get costKindActivities => 'Actividades';

  @override
  String get costKindOther => 'Otros';

  @override
  String get costNeedTitle => 'Indica qué fue.';

  @override
  String get costBadAmount => 'Introduce un importe como 12,50.';

  @override
  String get costNeedSplit => 'Elige quién lo comparte.';

  @override
  String get costDeleteConfirm => '¿Quitar este gasto?';

  @override
  String get costGetsBackShort => 'Recupera';

  @override
  String get costOwesShort => 'Debe';

  @override
  String get helpMoreDetails => 'Más números';

  @override
  String linaDidChange(String name) {
    return '$name hizo este cambio.';
  }

  @override
  String get tripPlan => 'Plan';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Cómo llegar';

  @override
  String planDay(int n) {
    return 'Día $n';
  }

  @override
  String planNote(String name, String date) {
    return 'Investigado por $name el $date. Lugares, horarios y precios pueden cambiar: compruébalo antes de reservar o ir.';
  }

  @override
  String get planSources => 'Fuentes';

  @override
  String get convSearchSuggestions => 'Sugerencias de búsqueda de Google';

  @override
  String get planRemove => 'Quitar plan';

  @override
  String get hereTitle => 'Dónde estás';

  @override
  String get hereSubtitle =>
      'Tu ubicación y un enlace al mapa, para enseñar a un conductor o compartir';

  @override
  String hereWithin(int meters) {
    return 'Con un margen de unos $meters m';
  }

  @override
  String hereAt(String time) {
    return 'Encontrada a las $time';
  }

  @override
  String get hereOpenMaps => 'Abrir en Mapas';

  @override
  String get hereShare => 'Compartir';

  @override
  String get hereUpdate => 'Buscarme otra vez';

  @override
  String get hereOff =>
      'La ubicación está desactivada en este teléfono. Actívala para ver dónde estás.';

  @override
  String get hereDenied =>
      'TravelBuddy no puede usar tu ubicación. Puedes permitirlo en los ajustes del teléfono.';

  @override
  String get hereFailed =>
      'No se pudo encontrar tu ubicación. Inténtalo de nuevo, mejor al aire libre.';

  @override
  String get hereOpenSettings => 'Abrir ajustes';

  @override
  String get hereFinding => 'Buscando dónde estás…';

  @override
  String privacyLocation(String name) {
    return 'Dónde estás: solo cuando tú o $name lo pedís, se envía con tu pregunta a Gemini de Google; nunca se guarda en un servidor.';
  }

  @override
  String convShowLina(String name) {
    return 'Enseñar a $name';
  }

  @override
  String get convPhotoTake => 'Hacer una foto';

  @override
  String get convPhotoChoose => 'Elegir una foto';

  @override
  String get convPhotoPrompt =>
      'Mira esta foto y dime qué significa y qué debo hacer.';

  @override
  String convPhotoShown(String name) {
    return '$name está mirando esto';
  }

  @override
  String privacyCamera(String name) {
    return 'Fotos que enseñas a $name: se envían a Gemini de Google solo cuando tocas Enseñar; nunca se guardan.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Cara en vídeo de $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Desactivada: su voz empieza antes y suena fluida con poca conexión.';

  @override
  String get dirTitle => 'Cómo llegar';

  @override
  String get dirFrom => 'Desde';

  @override
  String get dirTo => 'Hasta';

  @override
  String get dirFromHere => 'Donde estás ahora';

  @override
  String get dirModeDriving => 'Coche o taxi';

  @override
  String get dirModeWalking => 'A pie';

  @override
  String get dirModeTransit => 'Transporte público';

  @override
  String get dirModeBicycling => 'Bicicleta';

  @override
  String get dirShare => 'Compartir ruta';

  @override
  String dirNote(String name) {
    return 'Nota de $name';
  }

  @override
  String get dirMapsNote =>
      'El mapa, el tráfico y los tiempos se abren en tu app de mapas.';

  @override
  String walletShareTip(String name) {
    return 'Billetes en el correo o en Archivos: compártelos con TravelBuddy o enséñaselos a $name con la cámara.';
  }

  @override
  String get dirMapByGoogle => 'Ruta: Google';

  @override
  String dirMinutes(int n) {
    return '$n min';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String get placeDirections => 'Cómo llegar';

  @override
  String placePhotoBy(String author) {
    return 'Foto: $author';
  }

  @override
  String get placePhotosGoogle => 'Fotos e información de Google Maps';

  @override
  String privacyMaps(String name) {
    return 'Lugares y rutas que muestra $name: el nombre del lugar o los dos extremos de una ruta pasan por nuestro servidor hacia Google Maps, y las fotos y el mapa de Google se cargan desde Google; no se guarda nada.';
  }

  @override
  String get extraTraffic => 'Policía de tráfico';

  @override
  String get extraTourist => 'Ayuda al turista';

  @override
  String get extraNonEmergency => 'Policía, no urgente';

  @override
  String get extraMunicipal => 'Policía local';

  @override
  String get extraCoastGuard => 'Guardia costera';

  @override
  String get extraSea => 'Rescate marítimo';

  @override
  String get extraMountain => 'Rescate de montaña';

  @override
  String get extraSearchRescue => 'Búsqueda y rescate';

  @override
  String get extraCivil => 'Protección civil';

  @override
  String get extraGas => 'Fuga de gas';

  @override
  String get extraElectricity => 'Corte de luz';

  @override
  String get extraWater => 'Emergencia de agua';

  @override
  String get extraPoison => 'Información toxicológica';

  @override
  String get extraRoad => 'Asistencia en carretera';

  @override
  String get extraChildren => 'Línea de ayuda infantil';

  @override
  String get extraCrisis => 'Línea de crisis';

  @override
  String get extraViolence => 'Violencia doméstica';

  @override
  String get extraDoctor => 'Médico, no urgente';

  @override
  String get extraForest => 'Incendio forestal';

  @override
  String get extraDeaf => 'Texto o SMS para personas sordas';

  @override
  String get extraMobile => 'Desde un móvil';

  @override
  String get extraSourceEnglish => 'Más de la fuente, en inglés';

  @override
  String talkLimitNext(String time) {
    return 'Las conversaciones de hoy se han agotado. Las nuevas empiezan a las $time.';
  }

  @override
  String get talkLimitStill =>
      'Esto funciona sin conversación, incluso sin conexión:';

  @override
  String get talkLimitHelp => 'Números de emergencia';

  @override
  String get talkLimitWallet => 'Tus billetes y documentos';

  @override
  String get talkLimitToday => 'El plan de hoy';

  @override
  String convLeft(int count) {
    return 'Conversaciones que quedan hoy: $count';
  }

  @override
  String get extraAdvice => 'Línea de consejo en emergencias';

  @override
  String helpDialKeypad(String number) {
    return 'Se ha copiado $number. El iPhone solo marca números con # o * desde el teclado: abre Teléfono, pega y llama.';
  }

  @override
  String get extraFreeCall => 'Llamada gratuita';

  @override
  String get extraPaidCall => 'Llamada con coste';

  @override
  String get photoCameraOff =>
      'La cámara está desactivada para TravelBuddy. Elige una foto o permite la cámara en los ajustes del teléfono.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy no puede ver tus fotos. Haz una foto o permite el acceso a las fotos en los ajustes del teléfono.';

  @override
  String get walletPhotoAdd => 'Añade una foto';

  @override
  String get walletSectionDetails => 'Detalles';

  @override
  String get medYourPlans => 'Tus medicamentos';

  @override
  String get flightsTitle => 'Vuelos';

  @override
  String get flightsFrom => 'Origen';

  @override
  String get flightsTo => 'Destino';

  @override
  String get flightsChoosePlace => 'Elige un aeropuerto o una ciudad';

  @override
  String get flightsPlaceHint => 'Ciudad o aeropuerto';

  @override
  String get flightsPlaceNone =>
      'No hay ningún aeropuerto ni ciudad con ese nombre.';

  @override
  String get flightsSwap => 'Intercambiar origen y destino';

  @override
  String get flightsDates => 'Fechas';

  @override
  String get flightsDepart => 'Ida';

  @override
  String get flightsReturn => 'Vuelta';

  @override
  String get flightsOneWay => 'Solo ida';

  @override
  String get flightsAddReturn => 'Añadir vuelo de vuelta';

  @override
  String get flightsWho => 'Viajeros';

  @override
  String get flightsAdults => 'Adultos';

  @override
  String flightsChildAge(int number) {
    return 'Edad del niño $number';
  }

  @override
  String get flightsAddChild => 'Añadir un niño';

  @override
  String get flightsRemoveChild => 'Quitar este niño';

  @override
  String get flightsCabin => 'Cabina';

  @override
  String get flightsCabinEconomy => 'Turista';

  @override
  String get flightsCabinPremium => 'Turista prémium';

  @override
  String get flightsCabinBusiness => 'Business';

  @override
  String get flightsCabinFirst => 'Primera';

  @override
  String get flightsNonstop => 'Solo directos';

  @override
  String get flightsSearch => 'Buscar vuelos';

  @override
  String get flightsNeedPlaces => 'Elige el origen y el destino.';

  @override
  String get flightsPaidToProvider =>
      'Las tarifas vienen directamente de las aerolíneas, con tasas y cargos incluidos. El pago va a la aerolínea a través de nuestro socio de reservas.';

  @override
  String get flightsSearching => 'Consultando tarifas a las aerolíneas…';

  @override
  String get flightsNone => 'No hay vuelos que coincidan.';

  @override
  String get flightsNoneHint =>
      'Prueba otras fechas o un aeropuerto cercano, o permite escalas.';

  @override
  String get flightsSortCheapest => 'Más barato';

  @override
  String get flightsSortFastest => 'Más rápido';

  @override
  String get flightsSortEarliest => 'Más temprano';

  @override
  String get flightsNonstopLabel => 'Directo';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count escalas',
      one: '1 escala',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viajeros',
      one: '1 viajero',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maletas facturadas',
      one: '1 maleta facturada',
      zero: 'Sin maleta facturada',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count equipajes de mano',
      one: '1 equipaje de mano',
      zero: 'Sin equipaje de mano',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Reembolsable';

  @override
  String get flightsNotRefundable => 'No reembolsable';

  @override
  String get flightsTotalIncluded =>
      'Total para todos, tasas y cargos incluidos';

  @override
  String get flightsTestMode =>
      'Modo de prueba: tarifas de ejemplo de la aerolínea de prueba del proveedor. No se reserva ni se cobra nada de verdad.';

  @override
  String get flightsOff =>
      'La búsqueda de vuelos en TravelBuddy no está disponible ahora. Google Flights tiene estas fechas listas.';

  @override
  String get flightsLimit =>
      'Has usado las búsquedas de vuelos de hoy. Vuelve a intentarlo mañana.';

  @override
  String get flightsOffline =>
      'Las aerolíneas no responden. Comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get flightsRetry => 'Reintentar';

  @override
  String get flightsOpenGoogle => 'Abrir Google Flights';

  @override
  String get flightsOfferGone =>
      'Esta tarifa ya no está disponible. Busca de nuevo las tarifas actuales.';

  @override
  String get flightsRefused =>
      'La aerolínea no aceptó estos datos. Revisa los nombres y la fecha de nacimiento.';

  @override
  String get flightsUnconfirmed =>
      'No llegó la respuesta de la aerolínea. Revisa tu correo por si hay una confirmación antes de volver a intentarlo.';

  @override
  String get flightsBookingOff =>
      'Las reservas dentro de TravelBuddy abrirán pronto. Hasta entonces, reserva esta tarifa con la aerolínea o en Google Flights.';

  @override
  String get flightsSearchAgain => 'Buscar de nuevo';

  @override
  String get flightsReview => 'Revisar y reservar';

  @override
  String get flightsTotalToPay => 'Total a pagar';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Incluye $amount en tasas y cargos';
  }

  @override
  String get flightsCheckingPrice => 'Comprobando la tarifa con la aerolínea…';

  @override
  String flightsPriceChecked(String time) {
    return 'Tarifa comprobada con la aerolínea a las $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'La tarifa cambió de $was a $now. Revísala antes de reservar.';
  }

  @override
  String get flightsOutbound => 'Ida';

  @override
  String flightsLayover(String time, String place) {
    return '$time para cambiar de avión en $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Operado por $airline';
  }

  @override
  String get flightsRules => 'Equipaje y condiciones';

  @override
  String get flightsChanges => 'Cambios';

  @override
  String get flightsRefunds => 'Reembolsos';

  @override
  String get flightsRuleYes => 'Permitido';

  @override
  String flightsRuleFee(String amount) {
    return 'Permitido, cargo de $amount';
  }

  @override
  String get flightsRuleNo => 'No permitido';

  @override
  String get flightsRuleAsk => 'Consulta a la aerolínea';

  @override
  String flightsTraveler(int number) {
    return 'Viajero $number';
  }

  @override
  String get flightsAdult => 'Adulto';

  @override
  String get flightsChild => 'Niño';

  @override
  String get flightsNamesAsPassport =>
      'Nombres exactamente como en el pasaporte.';

  @override
  String get flightsTitleField => 'Tratamiento';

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
  String get flightsGivenNames => 'Nombre(s)';

  @override
  String get flightsFamilyName => 'Apellidos';

  @override
  String get flightsBornOn => 'Fecha de nacimiento';

  @override
  String get flightsSex => 'Sexo, como en el pasaporte';

  @override
  String get flightsFemale => 'Mujer';

  @override
  String get flightsMale => 'Hombre';

  @override
  String get flightsContact => 'Contacto para la aerolínea';

  @override
  String get flightsContactHint =>
      'La aerolínea envía aquí los cambios de horario y retrasos.';

  @override
  String get flightsEmail => 'Correo electrónico';

  @override
  String get flightsPhone => 'Móvil con prefijo del país';

  @override
  String get flightsAccept =>
      'He revisado los nombres y acepto las condiciones de transporte de la aerolínea.';

  @override
  String get flightsConditions => 'Condiciones de transporte de la aerolínea';

  @override
  String get flightsMissing =>
      'Completa los datos de cada viajero para reservar.';

  @override
  String get flightsBadEmail => 'Introduce un correo electrónico válido.';

  @override
  String get flightsBadPhone =>
      'Introduce el móvil con + y el prefijo del país.';

  @override
  String get flightsAcceptFirst =>
      'Marca la casilla para aceptar las condiciones de la aerolínea.';

  @override
  String flightsBook(String amount) {
    return 'Reservar por $amount';
  }

  @override
  String get flightsBooking => 'Reservando con la aerolínea…';

  @override
  String get flightsBooked => 'Reserva hecha';

  @override
  String get flightsReference => 'Código de reserva';

  @override
  String flightsReferenceHint(String airline) {
    return 'Úsalo para facturar y gestionar la reserva con $airline.';
  }

  @override
  String get flightsCopy => 'Copiar el código de reserva';

  @override
  String get flightsCopied => 'Código de reserva copiado';

  @override
  String get flightsTotalPaid => 'Total pagado';

  @override
  String get flightsSavedWallet =>
      'Guardado en tu Cartera con el código de reserva.';

  @override
  String get flightsDone => 'Listo';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Vuelo de $from a $to';
  }

  @override
  String get flightsTestBooking => 'Reserva de prueba: no es un billete real.';

  @override
  String flightsHours(int h) {
    return '$h h';
  }

  @override
  String get travelerChild => 'Menor de 18 años';

  @override
  String get travelerChildAge => 'Edad actual';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age años',
      one: '1 año',
      zero: 'Menos de 1 año',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age años';
  }

  @override
  String get staysTitle => 'Hoteles';

  @override
  String get staysWhere => 'Dónde alojarse';

  @override
  String get staysChoosePlace => 'Elige una ciudad o zona';

  @override
  String get staysSearch => 'Buscar hoteles';

  @override
  String get staysNeedPlace => 'Elige dónde quieres alojarte.';

  @override
  String get staysTooLong => 'Una estancia puede durar como máximo 30 noches.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noches',
      one: '1 noche',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habitaciones',
      one: '1 habitación',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Habitaciones';

  @override
  String get staysPaidToProvider =>
      'Los precios vienen directamente de los hoteles, para toda la estancia. El pago va al hotel a través de nuestro socio de reservas.';

  @override
  String get staysSearching => 'Pidiendo precios a los hoteles…';

  @override
  String get staysTestMode =>
      'Modo de prueba: hoteles de ejemplo del sistema de pruebas del proveedor. No se reserva ni se cobra nada de verdad.';

  @override
  String get staysSortRating => 'Mejor valorados';

  @override
  String get staysNone =>
      'No hay hoteles aquí para estas fechas. Prueba otras fechas o una zona cercana.';

  @override
  String get staysOpenBookingCom => 'Abrir Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Total por $nights noches, impuestos incluidos',
      one: 'Total por 1 noche, impuestos incluidos',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount en el hotel';
  }

  @override
  String staysStars(int count) {
    return 'Hotel de $count estrellas';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opiniones',
      one: '1 opinión',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Elige una habitación';

  @override
  String staysCheckInAfter(String time) {
    return 'Entrada desde las $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Salida hasta las $time';
  }

  @override
  String get staysNoRooms =>
      'No quedan habitaciones para estas fechas. Prueba otras fechas u otro hotel.';

  @override
  String get staysRoom => 'Habitación';

  @override
  String get staysLocalTimes =>
      'Las horas están en la zona horaria de tu teléfono.';

  @override
  String get staysRoomOnly => 'Solo alojamiento';

  @override
  String get staysBreakfast => 'Desayuno incluido';

  @override
  String get staysHalfBoard => 'Desayuno y cena incluidos';

  @override
  String get staysFullBoard => 'Todas las comidas incluidas';

  @override
  String get staysAllInclusive => 'Todo incluido';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Cancelación gratuita hasta $when';
  }

  @override
  String get staysPartRefund => 'Reembolso parcial';

  @override
  String get staysNoRefund => 'No reembolsable';

  @override
  String get staysPayAtHotel => 'Pago en el hotel';

  @override
  String get staysChoose => 'Elegir esta habitación';

  @override
  String get staysYourStay => 'Tu estancia';

  @override
  String get staysCancellation => 'Cancelación';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$amount de vuelta si cancelas antes del $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Más $amount a pagar en el hotel (por ejemplo, tasa turística)';
  }

  @override
  String get staysChecking => 'Comprobando el precio con el hotel…';

  @override
  String staysChecked(String time) {
    return 'Precio comprobado con el hotel a las $time';
  }

  @override
  String get staysBookingSoon =>
      'La reserva dentro de TravelBuddy llegará pronto. Mientras tanto, reserva esta habitación en Booking.com; tus fechas y huéspedes ya están puestos.';

  @override
  String get staysPayAtHotelNote =>
      'Esta tarifa se paga en el hotel, así que se reserva con el hotel: Booking.com tiene tus fechas y huéspedes puestos.';

  @override
  String get staysLeadGuest => 'Huésped';

  @override
  String get staysLeadGuestHint =>
      'La habitación se reserva a este nombre. Lleva un documento que coincida para el check-in.';

  @override
  String get staysRequests => 'Peticiones al hotel (opcional)';

  @override
  String get staysRequestsHint =>
      'Por ejemplo, una habitación tranquila o una llegada tarde. Sin datos de salud.';

  @override
  String get staysAccept =>
      'He revisado el nombre y las fechas y acepto las condiciones de cancelación del hotel.';

  @override
  String get staysAcceptFirst =>
      'Marca la casilla para confirmar el nombre, las fechas y las condiciones de cancelación.';

  @override
  String get staysOtherRooms => 'Otras habitaciones';

  @override
  String get staysBooking => 'Reservando con el hotel…';

  @override
  String get staysReferenceHint =>
      'Muéstralo en el check-in y úsalo para gestionar la reserva con el hotel.';

  @override
  String get staysTestBooking => 'Reserva de prueba: no es una reserva real.';

  @override
  String get planNone => 'Este viaje no tiene plan';

  @override
  String planNoneBody(String name) {
    return 'Pide a $name que lo planifique: su plan, con sus fuentes, aparece aquí.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Pagas a $to $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from te paga $amount';
  }

  @override
  String get hereTypeLabel => 'O escribe dónde estás';

  @override
  String get hereTypeHint =>
      'Una calle, estación o lugar conocido, con la ciudad';

  @override
  String get hereTypeUse => 'Usar este lugar';

  @override
  String hereTypedNote(String name) {
    return 'Escribiste este lugar. $name lo usa hasta que se permita la ubicación del teléfono.';
  }

  @override
  String get hereTypeAgain => 'Escribir otro lugar';

  @override
  String get tripDraftRestored =>
      'Estabas añadiendo este viaje cuando TravelBuddy se cerró. Todo lo que escribiste sigue aquí.';

  @override
  String get tripDraftStartOver => 'Empezar de nuevo';

  @override
  String get rideIdPhoto => 'Identificación del conductor (opcional)';

  @override
  String get rideIdPhotoNote =>
      'Donde los conductores muestran una identificación, una foto ayuda si alguna vez necesitas encontrar el coche.';

  @override
  String get ridePlace => 'Dónde subiste (opcional)';

  @override
  String rideSharePlace(String place) {
    return 'Recogida en: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name necesita tu visto bueno';
  }

  @override
  String get tapConfirm => 'Confirmar';

  @override
  String get tapNotNow => 'Ahora no';

  @override
  String get tapRemember => 'Recordar esto';

  @override
  String get tapForgetAll => 'Olvidar todo lo recordado';

  @override
  String get tapAddTraveler => 'Añadir un viajero al viaje';

  @override
  String get tapDeleteTrip => 'Eliminar este viaje';

  @override
  String get tapSaveWallet => 'Guardar en la Cartera';

  @override
  String get tapMarkUsed => 'Marcar como usado';

  @override
  String get tapMarkNotUsed => 'Marcar como no usado';

  @override
  String get tapDeleteWallet => 'Eliminar de la Cartera';

  @override
  String get tapSaveChildCard => 'Guardar la tarjeta infantil';

  @override
  String get tapDeleteChildCard => 'Eliminar la tarjeta infantil';

  @override
  String get tapConfirmMedicine =>
      'Confirmar el medicamento y activar sus recordatorios';

  @override
  String get tapDeleteMedicine => 'Eliminar el medicamento y su historial';

  @override
  String get tapRecordDose => 'Anotar la dosis';

  @override
  String get tapMedicineNames =>
      'Cambiar cómo los recordatorios muestran los nombres de medicamentos';

  @override
  String get tapSetting => 'Cambiar un ajuste';

  @override
  String get tapDeleteAll => 'Eliminar todo en este teléfono';

  @override
  String get tapDiscardSetAside =>
      'Eliminar la copia guardada tras una recuperación';

  @override
  String get tapGoAhead => 'Adelante';

  @override
  String get lostTitle => 'Cartera o tarjetas perdidas';

  @override
  String get lostSubtitle => 'Pasos tranquilos, en orden';

  @override
  String get lostIntro => 'Un paso cada vez. Toca un paso cuando esté hecho.';

  @override
  String get lostDanger =>
      '¿En peligro o herido? Llama primero al número de emergencias.';

  @override
  String get lostEmergencyNumbers => 'Números de emergencia';

  @override
  String get lostFindPolice => 'Comisaría más cercana';

  @override
  String get lostStepSearch =>
      'Revisa tus bolsos y bolsillos y piensa dónde pagaste por última vez. Si fue en una tienda o un taxi, llámalos.';

  @override
  String get lostStepBlock =>
      'Bloquea tus tarjetas ahora, aunque la cartera pueda aparecer: en la app de tu banco o en el teléfono de su web.';

  @override
  String get lostStepPolice =>
      'Denúncialo en la comisaría más cercana y pide un número de denuncia: bancos y aseguradoras lo piden.';

  @override
  String get lostStepPassport =>
      'Si llevabas el pasaporte o el documento de identidad, contacta con la embajada o el consulado de tu país para reponerlo.';

  @override
  String get lostStepWallet =>
      'Tus billetes, pases y reservas de la Cartera de TravelBuddy siguen en este teléfono.';

  @override
  String get tapKeepsPhoto => 'La foto que mostraste se guarda como original.';

  @override
  String get staysWho => 'Huéspedes';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count huéspedes',
      one: '1 huésped',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'Escribe el nombre del huésped para reservar.';

  @override
  String get privacyExport => 'Exportar mis datos';

  @override
  String privacyExportText(String name) {
    return 'Un archivo con tus viajes, viajeros, cartera, tarjetas infantiles, trayectos, medicamentos y lo que $name recuerda, con sus fotos. Tú eliges dónde guardarlo o enviarlo; TravelBuddy no lo envía a ningún sitio.';
  }

  @override
  String get privacyExportSubject => 'Mis datos de TravelBuddy';

  @override
  String get privacyExportFailed =>
      'No se pudo crear el archivo. Inténtalo de nuevo.';

  @override
  String get familyTitle => 'Necesidades familiares';

  @override
  String get familySubtitle => 'Baños, cambiadores y salas de lactancia cerca';

  @override
  String get familyIntro =>
      'Cada botón abre tu app de mapas en lo que tienes cerca. Horarios, accesos y reseñas son los que muestra la app de mapas; compruébalos allí.';

  @override
  String get familyOpensMaps => 'Abre tu app de mapas cerca';

  @override
  String get familyToilets => 'Baños';

  @override
  String get familyChanging => 'Cambiador de bebés';

  @override
  String get familyNursing => 'Sala de lactancia';

  @override
  String get familyPharmacy => 'Farmacia';

  @override
  String get familyPlayground => 'Parque infantil';

  @override
  String get familyFood => 'Sitios para comer en familia';

  @override
  String familyStroller(String name) {
    return 'Con carrito: pide a $name una ruta. Avisa de una estación o ruta solo con escaleras y dice «no se sabe» cuando la fuente no indica si hay ascensor.';
  }

  @override
  String familyFares(String name) {
    return 'Las tarifas infantiles y las edades gratuitas varían según el operador. $name marca una tarifa infantil como estimación salvo que muestre su fuente.';
  }

  @override
  String get walletCancelBooking => 'Cancelar reserva';

  @override
  String get walletCancelTitle => '¿Cancelar esta reserva?';

  @override
  String walletCancelRefund(String amount) {
    return 'La aerolínea reembolsa $amount.';
  }

  @override
  String get walletCancelNoRefund => 'Esta tarifa no tiene reembolso.';

  @override
  String get walletCancelRefundUnknown =>
      'La aerolínea no ha dicho cuánto reembolsa.';

  @override
  String get walletCancelToPayment =>
      'Vuelve a la forma en que se pagó la reserva.';

  @override
  String get walletCancelToVoucher =>
      'Llega como un bono de la aerolínea, no como dinero.';

  @override
  String get walletCancelCredits =>
      'La aerolínea también da crédito para un vuelo posterior.';

  @override
  String walletCancelUntil(String time) {
    return 'Estas condiciones valen hasta $time.';
  }

  @override
  String get walletCancelTest =>
      'Reserva de prueba: nadie pagó, así que no se mueve dinero.';

  @override
  String get walletCancelKeep => 'Mantener reserva';

  @override
  String get walletCancelled => 'Reserva cancelada.';

  @override
  String walletCancelledNote(String amount) {
    return 'Cancelada con la aerolínea. Reembolso: $amount';
  }

  @override
  String get walletStatusCancelled => 'Cancelada';

  @override
  String walletCancelledBanner(String date) {
    return 'Cancelada con la aerolínea el $date.';
  }

  @override
  String get walletCancelNotYours =>
      'Esta reserva se hizo en otro teléfono. Cancélala con la aerolínea usando la referencia.';

  @override
  String get walletCancelRefused =>
      'La aerolínea no puede cancelarla aquí. Contacta con la aerolínea con la referencia.';

  @override
  String get walletCancelExpired =>
      'Esas condiciones caducaron. Vuelve a pedir las actuales.';

  @override
  String get walletCancelOffline =>
      'La aerolínea no responde. No se canceló nada; inténtalo de nuevo.';

  @override
  String get walletCancelUnconfirmed =>
      'La respuesta se perdió por el camino. Revisa tu correo antes de volver a intentarlo: puede que la reserva esté cancelada.';

  @override
  String get walletCancelLimit =>
      'Este teléfono ha preguntado demasiadas veces hoy. Inténtalo mañana.';

  @override
  String get walletCancelOff =>
      'Cancelar en TravelBuddy no está disponible ahora. Contacta con la aerolínea con la referencia.';

  @override
  String get checkInTitle => 'Aviso de llegada';

  @override
  String get checkInSubtitle =>
      'Si no confirmas a tiempo, se avisa por correo a alguien de confianza';

  @override
  String get checkInIntro =>
      '¿Vas a algún sitio solo? Elige una hora. Si poco después no has confirmado, tu contacto recibe un correo con tu plan y, si quieres, dónde estabas. Lo envía el servidor de TravelBuddy, así que funciona aunque tu teléfono esté apagado o perdido.';

  @override
  String get checkInOff =>
      'Los avisos de llegada aún no están activados. Cuando lo estén, podrás poner uno aquí.';

  @override
  String get checkInWho => 'A quién se avisa';

  @override
  String get checkInYourName => 'Tu nombre, como te conoce';

  @override
  String get checkInContactName => 'Su nombre';

  @override
  String get checkInContactEmail => 'Su correo';

  @override
  String get checkInNameInvalid => 'Usa solo letras.';

  @override
  String get checkInEmailInvalid => 'Escribe una dirección de correo.';

  @override
  String get checkInAsk => 'Pedir que confirme';

  @override
  String checkInAsked(String contact) {
    return 'Hemos enviado un enlace a $contact. Podrás empezar cuando pulse Confirmar en él.';
  }

  @override
  String get checkInRecheck => 'Comprobar de nuevo';

  @override
  String checkInConfirmed(String contact) {
    return '$contact ha confirmado su dirección.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact ha dejado de recibir correos de TravelBuddy. Elige a otra persona.';
  }

  @override
  String get checkInWhen => '¿Cuándo confirmarás?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours h';
  }

  @override
  String get checkInPickTime => 'Elegir hora';

  @override
  String checkInDueText(String time) {
    return 'Confirma antes de las $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Elige una hora entre 5 minutos y 24 horas desde ahora.';

  @override
  String get checkInGrace => 'Avisar por correo tras';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'Si no has confirmado $minutes minutos después de esa hora, $contact recibe un correo.';
  }

  @override
  String get checkInPlan => 'Tu plan (opcional)';

  @override
  String get checkInPlanHint => 'Adónde vas y cómo volverás';

  @override
  String get checkInShare => 'Incluir dónde estoy';

  @override
  String get checkInShareText =>
      'Solo se envía si no confirmas: tu última posición conocida, con su hora y precisión.';

  @override
  String get checkInStart => 'Empezar aviso';

  @override
  String get checkInChannels => 'Cómo se avisa';

  @override
  String checkInChannelEmail(String contact) {
    return 'Correo a $contact';
  }

  @override
  String get checkInChannelEmailAny => 'Correo';

  @override
  String get checkInChannelSms => 'Mensaje de texto (SMS)';

  @override
  String get checkInChannelApp => 'Notificación en su app TravelBuddy';

  @override
  String get checkInReady => 'Listo';

  @override
  String get checkInNotAvailable => 'Aún no disponible';

  @override
  String checkInSentAt(String time) {
    return 'Enviado a las $time';
  }

  @override
  String get checkInNotSent => 'No se pudo enviar';

  @override
  String get checkInBy => 'Confirma antes de';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'Quedan $hours h $minutes min';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'Quedan $minutes min';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Si no has confirmado, $contact recibe un correo a las $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'Ya pasó tu hora. Confirma ahora o $contact recibe un correo a las $time.';
  }

  @override
  String get checkInSafe => 'Estoy bien: terminar aviso';

  @override
  String get checkInExtend => 'Añadir 30 minutos';

  @override
  String get checkInEnded => 'Aviso terminado. No se envió nada.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Aviso terminado. Dile a $contact que estás bien.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'No confirmaste a tiempo. $contact recibió un correo a las $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'No confirmaste a tiempo, pero no se pudo enviar el correo a $contact. Si necesitas ayuda, llama al número de emergencias local.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'El servidor supo de este teléfono por última vez a las $time.';
  }

  @override
  String get checkInReminders =>
      'Este teléfono te lo recordará antes de tu hora.';

  @override
  String get checkInRemindersOff =>
      'Las notificaciones están desactivadas, así que este teléfono no te lo recordará. Vigila la hora.';

  @override
  String get checkInNoLocation =>
      'No se pudo leer tu ubicación, así que no se incluye.';

  @override
  String get checkInReminderTitle => 'Hora de confirmar';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Confirma antes de las $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Abre TravelBuddy y pulsa Estoy bien, o $contact recibe un correo a las $time.';
  }

  @override
  String get checkInChannelName => 'Recordatorios de aviso de llegada';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact aún no ha confirmado. Pídele que abra el correo y pulse Confirmar.';
  }

  @override
  String get checkInTroubleGone =>
      'El servidor ya no tiene este aviso. Ha terminado.';

  @override
  String get checkInTroubleLimit =>
      'Este teléfono ha alcanzado el límite de hoy. Inténtalo mañana.';

  @override
  String get checkInTroubleOffline =>
      'Sin conexión. No cambió nada: inténtalo cuando estés en línea.';

  @override
  String get checkInTroubleBusy =>
      'El servidor está ocupado. No cambió nada: inténtalo en un momento.';

  @override
  String get checkInTroubleRejected => 'No funcionó. No cambió nada.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Primero se terminará tu aviso de llegada: $contact no recibirá ningún correo.';
  }

  @override
  String get privacyCheckIn =>
      'Aviso de llegada: mientras está activo, tu nombre, el nombre y el correo de tu contacto, tu plan y, si quieres, tu ubicación van al servidor de TravelBuddy. Si no confirmas, tu contacto los recibe en un correo. El servidor borra el aviso al terminar (uno incumplido, un día después) y olvida la dirección del contacto tras un año sin uso o al instante si deja de recibir correos.';

  @override
  String get convContinueTitle => 'Continuar donde lo dejaste';

  @override
  String convContinueLast(String said) {
    return 'Últimas palabras: «$said»';
  }

  @override
  String get convContinue => 'Continuar la conversación';

  @override
  String get convStartNew => 'Empezar una conversación nueva';

  @override
  String get convContinueNote =>
      'Puedes continuar una conversación hasta 2 horas después de que termine. Continuar cuenta como una de las conversaciones de hoy.';

  @override
  String get convNotContinued =>
      'No se pudo continuar la conversación anterior. Empieza una nueva.';

  @override
  String get stepperLess => 'quitar uno';

  @override
  String get stepperMore => 'añadir uno';

  @override
  String get tripShareRow => 'Compartir con compañeros de viaje';

  @override
  String get tripShareRowNote =>
      'Verán el viaje en sus teléfonos y también podrán cambiarlo';

  @override
  String tripSharedWith(String names) {
    return 'Compartido con $names';
  }

  @override
  String get tripJoin => 'Unirse a un viaje compartido';

  @override
  String get groupTitle => 'Compartir este viaje';

  @override
  String get groupIntro =>
      'Las personas que invites verán este viaje en sus teléfonos y también podrán cambiarlo. Los cambios llegan a todos cuando sus teléfonos tienen conexión.';

  @override
  String get groupWhatShared => 'Qué se comparte';

  @override
  String get groupShared =>
      'El título, el lugar y las fechas del viaje, su plan y su presupuesto, los nombres de los viajeros y los gastos compartidos.';

  @override
  String get groupNotShared =>
      'Nunca se comparte: tu cartera, medicamentos, fichas de niños, avisos de llegada y conversaciones con Lina.';

  @override
  String get groupKeptBefore =>
      'La copia compartida se guarda en el servidor de TravelBuddy hasta 30 días después de que termine el viaje (un año si el viaje no tiene fechas), o hasta que todos dejen de compartir.';

  @override
  String groupKept(String date) {
    return 'La copia compartida se borra del servidor de TravelBuddy el $date, o en cuanto todos dejen de compartir.';
  }

  @override
  String get groupYourName => 'Tu nombre, tal como lo verán los demás';

  @override
  String get groupNameInvalid =>
      'Usa de 1 a 40 letras, números, espacios, puntos o guiones.';

  @override
  String get groupShareButton => 'Compartir este viaje';

  @override
  String get groupInvite => 'Invitación';

  @override
  String groupInviteNote(String date) {
    return 'Envíala solo a las personas que invitas: cualquiera que la tenga puede unirse hasta el $date.';
  }

  @override
  String get groupInviteSend => 'Enviar la invitación';

  @override
  String get groupInviteCopy => 'Copiar';

  @override
  String get groupInviteCopied => 'Invitación copiada';

  @override
  String get groupInviteNew => 'Crear una invitación nueva';

  @override
  String get groupInviteNewNote => 'La invitación anterior deja de funcionar.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Únete a mi viaje «$trip» en TravelBuddy: en la pestaña Viaje elige «Unirse a un viaje compartido» y pega esta invitación: $code';
  }

  @override
  String get groupMembers => 'Comparten este viaje';

  @override
  String groupMe(String name) {
    return '$name (tú)';
  }

  @override
  String groupLeft(String names) {
    return 'Dejaron de compartir: $names';
  }

  @override
  String get groupSyncNow => 'Sincronizar ahora';

  @override
  String groupUpToDate(String time) {
    return 'Al día · sincronizado a las $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios pendientes de enviar',
      one: '1 cambio pendiente de enviar',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Sin conexión. Tus cambios se quedan en este teléfono y se envían cuando vuelva a tener conexión.';

  @override
  String groupLastChange(String who, String time) {
    return 'Último cambio: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Cambiado en dos teléfonos';

  @override
  String groupConflictBody(String who) {
    return 'También lo cambió $who. Elige qué versión se queda para todos.';
  }

  @override
  String get groupPartTrip => 'Título, lugar y fechas';

  @override
  String get groupPartPlan => 'Plan';

  @override
  String get groupPartBudget => 'Presupuesto';

  @override
  String get groupPartCosts => 'Moneda de los gastos';

  @override
  String get groupPartTraveler => 'Viajero';

  @override
  String get groupPartExpense => 'Gasto';

  @override
  String groupMine(String value) {
    return 'La mía: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'La suya: $value';
  }

  @override
  String get groupDeleted => 'borrado';

  @override
  String get groupKeepMine => 'Quedarme con la mía';

  @override
  String get groupUseTheirs => 'Usar la suya';

  @override
  String get groupLeave => 'Dejar de compartir en este teléfono';

  @override
  String get groupLeaveTitle => '¿Dejar de compartir este viaje?';

  @override
  String get groupLeaveBody =>
      'Ya no recibirás los cambios de los demás, ni ellos los tuyos. El viaje se queda en este teléfono tal como está ahora.';

  @override
  String get groupLeaveYes => 'Dejar de compartir';

  @override
  String get groupGone =>
      'Este viaje ya no está compartido: los demás dejaron de compartir o la copia compartida se borró después del viaje. Tu copia se queda en este teléfono.';

  @override
  String get groupOff =>
      'Compartir viajes no está disponible ahora. Los viajes ya compartidos se siguen sincronizando.';

  @override
  String get groupBusy =>
      'El servidor de TravelBuddy está ocupado. Vuelve a intentarlo en un minuto.';

  @override
  String get groupLimit =>
      'Este teléfono ya compartió o se unió a todos los viajes que puede hoy. Vuelve a intentarlo mañana.';

  @override
  String get groupInviteInvalid =>
      'Esta invitación no funciona. Puede que esté mal escrita, que la haya sustituido una más nueva o que tenga más de 7 días. Pide una nueva.';

  @override
  String get groupFull =>
      'Este viaje ya lo comparten 12 personas, el máximo para un viaje compartido.';

  @override
  String get groupTooLarge =>
      'Este viaje es demasiado grande para compartirlo: su plan o su lista de gastos es muy larga.';

  @override
  String get groupFailed => 'No ha funcionado. Vuelve a intentarlo.';

  @override
  String get groupJoinIntro =>
      'Pega la invitación que te envió un compañero de viaje. El viaje aparecerá en tu teléfono y los cambios llegarán a todos.';

  @override
  String get groupJoinCode => 'Invitación';

  @override
  String get groupJoinButton => 'Unirse al viaje';

  @override
  String get groupJoinBadCode =>
      'Eso no es una invitación de TravelBuddy. Empieza por TB1-.';

  @override
  String groupJoined(String trip) {
    return 'Te uniste a «$trip».';
  }

  @override
  String get privacySharedTrips =>
      'Viajes compartidos: el título, el lugar, las fechas, el plan, el presupuesto, los nombres de los viajeros y los gastos de un viaje compartido, y los nombres de quienes lo comparten, están en el servidor de TravelBuddy hasta 30 días después de que termine el viaje (un año si no tiene fechas), o hasta que todos dejen de compartir.';

  @override
  String get groupWhereTitle => 'Dónde está cada uno';

  @override
  String get groupWhereRowNote =>
      'Mostraos dónde estáis y acordad un punto de encuentro';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas muestran dónde están',
      one: '1 persona muestra dónde está',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Punto de encuentro';

  @override
  String get groupPointNone =>
      'Aún no hay punto de encuentro. Fija uno donde estás, para que todos lo encuentren.';

  @override
  String get groupPointSetHere => 'Fijar aquí un punto de encuentro';

  @override
  String get groupPointMoveHere => 'Moverlo aquí';

  @override
  String get groupPointClear => 'Quitar el punto de encuentro';

  @override
  String groupPointAt(String time) {
    return 'Quedamos a las $time';
  }

  @override
  String get groupPointNoTime => 'Sin hora acordada';

  @override
  String groupPointBy(String name, String time) {
    return 'Fijado por $name a las $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Fijado por ti a las $time';
  }

  @override
  String get groupPointWalk => 'Ir andando';

  @override
  String get groupPointDialogTitle => 'Un punto de encuentro donde estás';

  @override
  String get groupPointHereNote =>
      'El punto es donde estás ahora. Lo verán todos los que comparten este viaje.';

  @override
  String get groupPointLabel => 'Cómo llamarlo';

  @override
  String get groupPointLabelHint => 'Por ejemplo: la puerta este del mercado';

  @override
  String get groupPointLabelInvalid =>
      'Ponle un nombre de hasta 80 caracteres.';

  @override
  String get groupPointTime => 'Hora de encuentro (opcional)';

  @override
  String get groupPointPickTime => 'Elegir una hora';

  @override
  String get groupPointRemoveTime => 'Quitar la hora';

  @override
  String get groupPointSave => 'Fijar el punto de encuentro';

  @override
  String get groupEveryone => 'Todos';

  @override
  String groupWalkToPoint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Unos $minutes min andando hasta el punto de encuentro',
      one: 'Unos 1 min andando hasta el punto de encuentro',
    );
    return '$_temp0';
  }

  @override
  String groupWalkFromYou(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Unos $minutes min andando desde donde estás',
      one: 'Unos 1 min andando desde donde estás',
    );
    return '$_temp0';
  }

  @override
  String groupAway(String distance) {
    return 'A $distance';
  }

  @override
  String get groupUpdatedNow => 'Actualizado ahora mismo';

  @override
  String groupUpdatedAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Actualizado hace $minutes min',
      one: 'Actualizado hace 1 min',
    );
    return '$_temp0';
  }

  @override
  String groupLastSeen(String time) {
    return 'Visto por última vez a las $time';
  }

  @override
  String get groupNotShowing => 'No muestra dónde está';

  @override
  String get groupYouNotShowing => 'No estás mostrando dónde estás';

  @override
  String groupOnMap(String name) {
    return 'Ver a $name en el mapa';
  }

  @override
  String get groupWalkNote =>
      'Los tiempos andando son estimaciones según la distancia en línea recta. La app de mapas muestra la ruta real.';

  @override
  String get groupYourLocation => 'Tu ubicación';

  @override
  String get groupShowIntro =>
      'Muestra a los demás dónde estás durante el tiempo que elijas. Solo se envía mientras TravelBuddy está abierta en tu teléfono, y se detiene sola.';

  @override
  String groupShowHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String get groupShowButton => 'Mostrar dónde estoy';

  @override
  String groupShowingUntil(String time) {
    return 'Los demás pueden ver dónde estás hasta las $time.';
  }

  @override
  String get groupShowingNote =>
      'Se envía mientras TravelBuddy está abierta. Cerrada, los demás ven cuándo se te vio por última vez.';

  @override
  String get groupStopShowing => 'Dejar de mostrar dónde estoy';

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
      'Dónde estás, solo mientras lo muestras a un viaje compartido: tu posición va al servidor de TravelBuddy para las personas que comparten ese viaje, y se borra cuando acaba el tiempo que elegiste, cuando dejas de mostrarla o cuando sales del viaje. Un punto de encuentro se borra 3 horas después de su hora (un día si no tiene).';

  @override
  String get voteTitle => 'Decisiones del grupo';

  @override
  String get voteRowNote =>
      'Pregunta al grupo y cada uno vota desde su teléfono';

  @override
  String get voteNone =>
      'Aún no hay ninguna pregunta para el grupo. Haz una y cada uno vota desde su teléfono.';

  @override
  String get voteAsk => 'Preguntar al grupo';

  @override
  String get voteAskNew => 'Preguntar otra cosa';

  @override
  String voteAskedBy(String name) {
    return 'Pregunta de $name';
  }

  @override
  String get voteAskedByYou => 'Pregunta tuya';

  @override
  String voteClosesAt(String time) {
    return 'La votación cierra a las $time';
  }

  @override
  String get voteOpenUntilCounted =>
      'Abierta hasta que alguien cuente los votos';

  @override
  String voteCountedBy(String name, String time) {
    return 'Contada por $name a las $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Cerrada a las $time';
  }

  @override
  String voteDecided(String option) {
    return 'Decidido: $option';
  }

  @override
  String voteTie(String options) {
    return 'Empate: $options';
  }

  @override
  String get voteNoVotes => 'Nadie votó';

  @override
  String voteProgress(int voted, int total) {
    return 'Votos: $voted de $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Faltan por votar: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votos',
      one: '1 voto',
      zero: 'Sin votos',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Fuera del recuento · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Tu voto';

  @override
  String get voteWithdraw => 'Retirar mi voto';

  @override
  String get voteCount => 'Contar los votos ya';

  @override
  String get voteNeedsTitle => 'Necesidades para las decisiones del grupo';

  @override
  String get voteNeedsNote =>
      'Las personas con las que compartes este viaje las ven. Una opción marcada como no adecuada para ellas queda fuera del recuento.';

  @override
  String get needStepFree => 'Acceso sin escalones';

  @override
  String get needVegetarian => 'Vegetariano';

  @override
  String get needVegan => 'Vegano';

  @override
  String get needHalal => 'Halal';

  @override
  String get needGlutenFree => 'Sin gluten';

  @override
  String get voteChanged =>
      'La votación cambió mientras la mirabas. Esta es la última versión.';

  @override
  String get voteStillOpen =>
      'La pregunta de otra persona sigue abierta. Cuéntala primero o espera a que cierre.';

  @override
  String get voteNewTitle => 'Preguntar al grupo';

  @override
  String get voteNewQuestion => 'Pregunta';

  @override
  String get voteNewQuestionHint => 'Por ejemplo: ¿dónde cenamos esta noche?';

  @override
  String get voteNewOptions => 'Opciones';

  @override
  String voteNewOption(int n) {
    return 'Opción $n';
  }

  @override
  String get voteNewRemove => 'Quitar esta opción';

  @override
  String get voteNewDoesNotSuit => 'No es adecuada para:';

  @override
  String get voteNewNeedQuestion =>
      'Escribe la pregunta, hasta 120 caracteres.';

  @override
  String get voteNewNeedOptions =>
      'Escribe al menos dos opciones distintas, de hasta 80 caracteres cada una.';

  @override
  String get voteNewAdd => 'Añadir una opción';

  @override
  String get voteNewOpenFor => 'La votación cierra';

  @override
  String get voteForCounted => 'Al contarla';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'En $minutes minutos',
      one: 'En 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'En $hours horas',
      one: 'En 1 hora',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'Enviar al grupo';

  @override
  String get privacyGroupVote =>
      'Tus votos y tus necesidades para las decisiones del grupo, solo en un viaje compartido: van al servidor de TravelBuddy para las personas que comparten ese viaje. Una votación se borra un día después de contarse; tus necesidades, cuando las cambias, cuando sales del viaje o con el viaje.';

  @override
  String get tapAskGroup => 'Pedir al grupo que vote';

  @override
  String get arrivalTitle => 'Llegada';

  @override
  String get arrivalRowNote =>
      'Tu primera noche, números de emergencia, dinero. Funciona sin conexión.';

  @override
  String arrivalIn(String country) {
    return 'Llegada a $country';
  }

  @override
  String get arrivalSaved =>
      'Todo lo que hay aquí está guardado en tu teléfono y funciona sin conexión.';

  @override
  String get arrivalStayTitle => 'Tu primera noche';

  @override
  String get arrivalStayNone =>
      'Aún no hay en la Cartera ninguna reserva para tu primera noche. Añádela antes de volar y la tendrás aquí al aterrizar.';

  @override
  String get arrivalStayAdd => 'Añadir una reserva a la Cartera';

  @override
  String get arrivalDirections => 'Cómo llegar en tu app de mapas';

  @override
  String arrivalFaresNone(String country) {
    return 'Las tarifas habituales de taxi y transporte público en $country aún no se han comprobado, así que no se muestran.';
  }

  @override
  String get arrivalEmergencyTitle => 'Números de emergencia';

  @override
  String get arrivalMoneyTitle => 'Dinero y teléfono';

  @override
  String get arrivalCurrency => 'Moneda local';

  @override
  String get arrivalCallingCode => 'Prefijo telefónico del país';

  @override
  String arrivalFacts(String date) {
    return 'Moneda y prefijo de fuentes públicas, a fecha de $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Dónde conseguir efectivo y una SIM o eSIM en $country aún no se ha comprobado.';
  }

  @override
  String get arrivalScamsTitle => 'Timos y costumbres';

  @override
  String arrivalScamsNone(String country) {
    return 'Los timos habituales y las costumbres locales de $country aún no se han revisado, así que no se muestran en lugar de suponerlos.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy aún no conoce el país de este viaje, así que no hay información de llegada.';

  @override
  String get sosTitle => 'Ayuda rápida';

  @override
  String get sosSetupTitle => 'SOS discreto';

  @override
  String get sosHelpNote =>
      'Una forma oculta de compartir dónde estás, una llamada falsa, números de emergencia';

  @override
  String get sosIntro =>
      'Para cuando no puedes llamar abiertamente. La ayuda rápida comparte dónde estás con tu contacto de seguridad durante un tiempo limitado, puede mostrar una llamada entrante falsa para ayudarte a irte y deja los números de emergencia a un toque. No hace ningún ruido y nunca llama a nadie por sí sola.';

  @override
  String get sosHowTitle => 'Cómo abrir la ayuda rápida';

  @override
  String get sosHowIcon =>
      'Mantén pulsado el icono de TravelBuddy en la pantalla de inicio y elige Ayuda rápida';

  @override
  String get sosHowHelp =>
      'O mantén pulsado Ayuda en la parte inferior de la app';

  @override
  String get sosWhoTitle => 'A quién se avisa';

  @override
  String get sosNoContactSetup =>
      'Aún no hay contacto de seguridad. Añade uno: confirma su correo una vez y, si usas la ayuda rápida, recibe un enlace a tu ubicación.';

  @override
  String get sosSetUp => 'Añadir un contacto de seguridad';

  @override
  String get sosShareOffSetup =>
      'Compartir por correo aún no está activado. Mientras tanto, la ayuda rápida te ofrece enviar tu ubicación por mensaje.';

  @override
  String get sosShareFor => 'Compartir mi ubicación durante';

  @override
  String sosMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get sosCallerTitle => 'Llamada falsa de';

  @override
  String get sosCallerDefault => 'Casa';

  @override
  String get sosCallerHint => 'El nombre que muestra la llamada falsa';

  @override
  String get sosTryCall => 'Probar la llamada falsa';

  @override
  String get sosTry => 'Probar la ayuda rápida (no se envía nada)';

  @override
  String get sosFakeCall => 'Llamada entrante falsa';

  @override
  String get sosNeverDials =>
      'Nada aquí llama a nadie por sí solo y la página no hace ningún ruido.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Compartiendo tu ubicación con $name en $seconds s';
  }

  @override
  String get sosCancel => 'Cancelar';

  @override
  String get sosCancelled => 'Cancelado. No se ha enviado nada.';

  @override
  String get sosStarting => 'Compartiendo tu ubicación…';

  @override
  String sosSharing(String name, String time) {
    return 'Compartiendo tu ubicación con $name hasta las $time';
  }

  @override
  String sosSent(String name, String time) {
    return '$name ha recibido un enlace por correo a las $time.';
  }

  @override
  String sosNotSent(String name) {
    return 'No se ha podido enviar el correo a $name. Envía también tu ubicación por mensaje.';
  }

  @override
  String get sosStop => 'Dejar de compartir';

  @override
  String get sosEnded => 'Se ha dejado de compartir. No se envía nada más.';

  @override
  String get sosQueued =>
      'Sin conexión. Tu ubicación se compartirá en cuanto haya, mientras TravelBuddy esté abierta.';

  @override
  String get sosNoContact =>
      'No hay ningún contacto de seguridad, así que tu ubicación no se puede compartir por correo.';

  @override
  String sosNotConfirmed(String name) {
    return '$name aún no ha confirmado su correo, así que no se le puede enviar nada.';
  }

  @override
  String get sosShareOff => 'Compartir por correo aún no está activado.';

  @override
  String get sosShareFailed => 'Esta vez no se ha podido compartir.';

  @override
  String get sosMessageNote =>
      'Puedes enviar tu ubicación tú mismo desde tu app de mensajes.';

  @override
  String get sosSendMessage => 'Enviar mi ubicación por mensaje';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'Necesito ayuda. Estoy aquí: $link (a las $time, con una precisión de unos $meters m).';
  }

  @override
  String get sosMessageNoPlace =>
      'Necesito ayuda. Mi teléfono no ha podido saber dónde estoy.';

  @override
  String get sosTrialNote =>
      'Un ensayo: no se envía nada a nadie. Así es la ayuda rápida.';

  @override
  String get fakeIncoming => 'Llamada entrante';

  @override
  String get fakeAccept => 'Aceptar';

  @override
  String get fakeDecline => 'Rechazar';

  @override
  String get fakeEnd => 'Colgar';

  @override
  String get privacySos =>
      'La ayuda rápida, solo cuando la usas: tu posición va al servidor de TravelBuddy y tu contacto de seguridad recibe un correo con un enlace a ella, actualizado mientras la app está abierta, hasta la hora que elegiste. Después se borra.';
}
