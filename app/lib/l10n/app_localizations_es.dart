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
}
