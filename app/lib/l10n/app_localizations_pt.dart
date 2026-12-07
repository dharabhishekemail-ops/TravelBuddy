// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'Seu guia é um companheiro de IA, não uma pessoa.';

  @override
  String get translationNotice =>
      'Este idioma foi traduzido por IA e ainda não foi revisado por um falante nativo.';

  @override
  String get navCompanion => 'Guia';

  @override
  String get navTrip => 'Viagem';

  @override
  String get navWallet => 'Carteira';

  @override
  String get navHelp => 'Ajuda';

  @override
  String get navMore => 'Mais';

  @override
  String get screenWelcome => 'Boas-vindas';

  @override
  String get screenCompanion => 'Guia';

  @override
  String get screenTripAndMap => 'Viagem e mapa';

  @override
  String get screenInterpreter => 'Intérprete';

  @override
  String get screenWalletAndScan => 'Carteira e leitura';

  @override
  String get screenHelpAndReminders => 'Ajuda e lembretes';

  @override
  String get screenPassAndOffers => 'Passe e ofertas';

  @override
  String get screenSettings => 'Configurações';

  @override
  String get purposeCompanion =>
      'Converse, peça interpretação, leia documentos ou peça ajuda. Sua viagem atual fica sempre à vista.';

  @override
  String get purposeTrip => 'Seu roteiro, as rotas e o próximo passo.';

  @override
  String get purposeInterpreter =>
      'Fale com alguém no idioma da pessoa, com os dois lados na tela.';

  @override
  String get purposeWallet =>
      'Passagens e passes guardados no formato original e prontos sem internet.';

  @override
  String get purposeHelp =>
      'Números de emergência e ajuda que funcionam sem conexão e sem passe.';

  @override
  String get purposePass =>
      'Seu passe de viagem, o que você já usou e ofertas, se quiser vê-las.';

  @override
  String get comingLater => 'Esta parte chega em uma versão de teste futura.';

  @override
  String get helpFindNumbers => 'Números de emergência de qualquer país';

  @override
  String get coverageTitle => 'Onde o TravelBuddy pode ajudar';

  @override
  String get coverageSubtitle =>
      'Cada país e território, com seu status de cobertura';

  @override
  String get coverageSearchHint => 'Pesquise um país ou território';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString países e territórios, $languagesString idiomas. Dados de $date.';
  }

  @override
  String get coverageLoadError => 'Não foi possível ler os dados de cobertura.';

  @override
  String get layerAvailable => 'Disponível, ainda não revisado';

  @override
  String get layerReviewed => 'Revisado por um falante local';

  @override
  String get layerVerified => 'Verificado em uma viagem real';

  @override
  String get chipAvailable => 'Disponível';

  @override
  String get chipReviewed => 'Revisado';

  @override
  String get chipVerified => 'Verificado';

  @override
  String get layerAvailableExplain =>
      'Aqui o app funciona com dados públicos e IA. Ninguém o verificou ainda para este lugar.';

  @override
  String get layerReviewedExplain =>
      'Um falante do idioma local revisou as informações de emergência, compra e segurança.';

  @override
  String get layerVerifiedExplain =>
      'Um viajante real usou o TravelBuddy aqui e o percurso principal funcionou.';

  @override
  String get fieldRegion => 'Região';

  @override
  String get fieldCapital => 'Capital';

  @override
  String get fieldCallingCode => 'Código de discagem';

  @override
  String get fieldCurrency => 'Moeda';

  @override
  String get fieldLanguages => 'Idiomas oficiais';

  @override
  String get fieldTimeZones => 'Fusos horários';

  @override
  String get emergencyTitle => 'Números de emergência';

  @override
  String get emergencyAllServices => 'Todos os serviços';

  @override
  String get emergencyPolice => 'Polícia';

  @override
  String get emergencyAmbulance => 'Ambulância';

  @override
  String get emergencyFire => 'Bombeiros';

  @override
  String get emergencyNotes => 'Observações';

  @override
  String get emergencyUnknown =>
      'Desconhecido para este território. Pergunte no local ou confirme com a operadora antes de precisar.';

  @override
  String get emergencyReviewed => 'Conferido com a fonte oficial.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Obtido de uma fonte pública em $date; ainda não verificado por um falante local.';
  }

  @override
  String emergencyCall(String number) {
    return 'Ligar para $number';
  }

  @override
  String get availabilityTitle => 'Disponibilidade';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Rotas de transporte público';

  @override
  String get valueUnknown => 'desconhecido';

  @override
  String get valueYes => 'sim';

  @override
  String get valueNo => 'não';

  @override
  String get valueNone => 'nenhum';

  @override
  String get valuePartial => 'parcial';

  @override
  String get valueLimited => 'limitado';

  @override
  String get settingsLanguage => 'Idioma do app';

  @override
  String get settingsLanguageSystem => 'Igual ao celular';

  @override
  String get settingsTheme => 'Aparência';

  @override
  String get themeSystem => 'Igual ao celular';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get settingsTextSize => 'Tamanho do texto';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Reduzir movimento';

  @override
  String get settingsReduceMotionHint =>
      'Menos animações. O rosto do guia fica parado.';

  @override
  String get settingsAbout => 'Sobre e fontes de dados';

  @override
  String aboutVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get aboutData =>
      'Dados de países adaptados de mledoze/countries (Open Database License). Números de emergência adaptados da Wikipedia (CC BY-SA 4.0). Fusos horários da IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Licenças de código aberto';
}
