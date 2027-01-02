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

  @override
  String get welcomeHeadline => 'Seu amigo local, aonde quer que você viaje';

  @override
  String get welcomeStart => 'Começar uma viagem';

  @override
  String get welcomeLater => 'Dar uma olhada primeiro';

  @override
  String get tripEmptyTitle => 'Nenhuma viagem ainda';

  @override
  String get tripEmptyBody =>
      'Diga ao TravelBuddy para onde você vai. Ele não precisa da sua localização.';

  @override
  String get tripNew => 'Nova viagem';

  @override
  String get tripEdit => 'Editar viagem';

  @override
  String get tripDestination => 'Destino';

  @override
  String get tripDestinationPick => 'Escolha um país ou território';

  @override
  String get tripPlace => 'Primeiro lugar onde você vai estar';

  @override
  String get tripPlaceHint =>
      'Uma cidade, bairro ou endereço, por exemplo Asakusa';

  @override
  String get tripDates => 'Datas da viagem';

  @override
  String get tripDatesNotSet => 'Datas ainda não definidas';

  @override
  String tripDatesRange(String start, String end) {
    return '$start a $end';
  }

  @override
  String get tripChooseDates => 'Escolher datas';

  @override
  String get tripClearDates => 'Limpar datas';

  @override
  String get tripTravelers => 'Quem vai viajar';

  @override
  String get tripReplyLanguage => 'O guia fala com você em';

  @override
  String get tripLocalLanguage => 'Interpretar com moradores em';

  @override
  String get languageSameAsApp => 'Igual ao app';

  @override
  String get tripSave => 'Salvar viagem';

  @override
  String get tripDelete => 'Excluir viagem';

  @override
  String tripDeleteConfirm(String title) {
    return 'Excluir $title? Os viajantes continuam salvos.';
  }

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String get actionSave => 'Salvar';

  @override
  String get tripActive => 'Viagem atual';

  @override
  String get tripMakeActive => 'Tornar esta a viagem atual';

  @override
  String get tripOtherTrips => 'Outras viagens';

  @override
  String get tripNeedsDestination => 'Escolha um destino primeiro.';

  @override
  String tripOverlapWarning(String title) {
    return 'Estas datas se sobrepõem a $title. Confira se abriu a viagem certa.';
  }

  @override
  String get tripDataRecovered =>
      'Algumas viagens salvas não puderam ser lidas e foram separadas neste telefone. Verifique suas viagens e adicione as que faltarem.';

  @override
  String get travelerAdd => 'Adicionar viajante';

  @override
  String get travelerName => 'Nome';

  @override
  String get travelerLabel => 'Rótulo (opcional)';

  @override
  String get travelerLabelHint => 'Por exemplo Mãe, ou um sobrenome';

  @override
  String travelerDuplicate(String name) {
    return 'Já existe alguém salvo como $name. Adicione um rótulo para que as passagens nunca se misturem.';
  }

  @override
  String get travelerStepFree => 'Precisa de rotas sem degraus';

  @override
  String get travelerYou => 'Você';

  @override
  String companionActiveTrip(String title) {
    return 'Viagem atual: $title';
  }

  @override
  String get companionNoTrip =>
      'Nenhuma viagem atual. Escolha ou comece uma em Viagem.';

  @override
  String get factLive => 'Ao vivo';

  @override
  String get factScheduled => 'Programado';

  @override
  String get factCached => 'Último dado';

  @override
  String get factEstimated => 'Estimativa';

  @override
  String get factUnknown => 'Desconhecido';

  @override
  String factCheckedAt(String time) {
    return 'verificado às $time';
  }

  @override
  String factSource(String name) {
    return 'Fonte: $name';
  }

  @override
  String get factLiveUnavailable => 'Status ao vivo indisponível';

  @override
  String get medTitle => 'Lembretes de remédio';

  @override
  String get medSubtitle =>
      'Seu próprio horário, lembrado na hora, mesmo sem internet';

  @override
  String get medNotAdvice =>
      'Os lembretes seguem o horário que você informa. O TravelBuddy não dá conselhos médicos. Pergunte a um médico ou farmacêutico antes de mudar um horário.';

  @override
  String get medAdd => 'Adicionar lembrete de remédio';

  @override
  String get medEmpty => 'Nenhum lembrete de remédio ainda.';

  @override
  String get medLabel => 'Nome do remédio, exatamente como na embalagem';

  @override
  String get medInstructions => 'Instruções do seu médico ou farmacêutico';

  @override
  String get medInstructionsHint =>
      'Guardadas exatamente como você digitar; o app nunca as altera';

  @override
  String get medTimes => 'Horários';

  @override
  String get medAddTime => 'Adicionar horário';

  @override
  String get medZone => 'Fuso horário destes horários';

  @override
  String get medZoneInvalid => 'Escolha um fuso horário da lista.';

  @override
  String get medUsePhoneZone => 'Usar o fuso horário deste celular';

  @override
  String get medNeedTime => 'Adicione pelo menos um horário.';

  @override
  String get medNeedLabel => 'Digite o nome do remédio.';

  @override
  String medSimilar(String label) {
    return 'Parece com $label, que já está salvo. Confira os dois antes de confirmar.';
  }

  @override
  String get medReplacement => 'Usar outro horário durante a viagem';

  @override
  String get medReplacementHint =>
      'Só se seu médico ou farmacêutico deu um para esta viagem.';

  @override
  String get medReview => 'Conferir e confirmar';

  @override
  String get medReviewIntro =>
      'Leia com atenção. Os lembretes só começam depois que você confirmar.';

  @override
  String get medConfirm => 'Confirmar e ativar lembretes';

  @override
  String get medChange => 'Alterar';

  @override
  String get medDraft => 'Não confirmado: sem lembretes';

  @override
  String get medOn => 'Lembretes ativados';

  @override
  String get medTripScheduleActive => 'Usando o horário da viagem';

  @override
  String get medToday => 'Últimas e próximas 24 horas';

  @override
  String medPreview(String time, String place) {
    return 'São $time em $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'São $time do dia seguinte em $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'São $time do dia anterior em $place';
  }

  @override
  String get medStatusUpcoming => 'Em breve';

  @override
  String get medStatusDue => 'Hora de tomar';

  @override
  String get medStatusSnoozed => 'Adiado';

  @override
  String get medStatusTaken => 'Tomado';

  @override
  String get medStatusDismissed => 'Fechado, não marcado como tomado';

  @override
  String get medStatusMissed =>
      'Perdido. Confira seu plano ou pergunte a um profissional antes de tomar uma dose atrasada.';

  @override
  String get medTaken => 'Tomei';

  @override
  String get medSnooze => 'Adiar 10 min';

  @override
  String get medDismiss => 'Fechar';

  @override
  String get medShowNames => 'Mostrar nomes dos remédios nas notificações';

  @override
  String get medShowNamesHint =>
      'Desativado, a tela de bloqueio só diz que é hora da sua rotina.';

  @override
  String get medClockChange => 'Movido por mudança de horário';

  @override
  String get medDelete => 'Excluir lembrete';

  @override
  String medDeleteConfirm(String label) {
    return 'Excluir $label e o histórico?';
  }

  @override
  String get notifGenericTitle => 'Lembrete de rotina';

  @override
  String get notifGenericBody => 'É hora da sua rotina.';

  @override
  String notifNamedTitle(String label) {
    return 'Hora de $label';
  }

  @override
  String get medDeliveryOff =>
      'As notificações do TravelBuddy estão desativadas, então os lembretes aparecem só dentro do app. Você pode permitir nas configurações do celular.';

  @override
  String get medDeliveryLate =>
      'Este celular pode entregar os lembretes com alguns minutos de atraso. Permita alarmes e lembretes para o TravelBuddy nas configurações do celular para recebê-los na hora.';

  @override
  String get medDeliveryNotAsked =>
      'Os lembretes vão pedir permissão para enviar notificações quando você confirmar um plano.';

  @override
  String get medRecovered =>
      'Alguns lembretes salvos não puderam ser lidos e foram guardados à parte neste celular. Confira sua lista e adicione os que faltarem.';

  @override
  String get medNextDoses => 'Próximas doses depois de confirmar';

  @override
  String medLastTaken(String when) {
    return 'Última vez marcada como tomada: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'Você marcou uma dose como tomada em $when. Confira o plano do seu médico ou farmacêutico antes de tomar a primeira dose deste horário.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Os lembretes do celular estão programados até $date. Abrir o TravelBuddy antes disso programa os próximos.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Confirmado: os lembretes aparecem só dentro do app';

  @override
  String get setAsideDelete => 'Excluir a cópia separada';

  @override
  String get saveFailed => 'Não foi possível salvar. Tente novamente.';

  @override
  String get childCardLost => 'Estou perdido. Por favor, me ajude.';

  @override
  String childCardName(String name) {
    return 'Meu nome é $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Idade: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Alergias e observações médicas: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Por favor, ligue para meus pais: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Estamos hospedados em: $stay';
  }

  @override
  String get childCardsTitle => 'Cartões infantis';

  @override
  String get childCardsSubtitle =>
      'Um cartão no idioma local para uma criança perdida. Funciona offline.';

  @override
  String get childCardAdd => 'Adicionar criança';

  @override
  String get childCardEditTitle => 'Cartão infantil';

  @override
  String get childCardFieldName => 'Nome da criança';

  @override
  String get childCardFieldAge => 'Idade (opcional)';

  @override
  String get childCardFieldNotes => 'Alergias e observações médicas (opcional)';

  @override
  String get childCardFieldPhone => 'Telefone de um dos pais';

  @override
  String get childCardFieldStay => 'Onde vocês estão hospedados (opcional)';

  @override
  String get childCardPhotoTake => 'Tirar foto';

  @override
  String get childCardPhotoChoose => 'Escolher foto';

  @override
  String get childCardPhotoRemove => 'Remover foto';

  @override
  String get childCardShare => 'Compartilhar ou imprimir';

  @override
  String get childCardNoTrip =>
      'Escolha uma viagem ativa para mostrar este cartão também no idioma local.';

  @override
  String childCardNoLocal(String language) {
    return 'O cartão ainda não está disponível em $language, por isso aparece em inglês.';
  }

  @override
  String get childCardNeedName => 'Informe o nome da criança.';

  @override
  String get childCardNeedPhone => 'Informe um telefone para ligar.';

  @override
  String get childCardAgeInvalid => 'Informe uma idade de 0 a 17.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'Excluir o cartão de $name? A foto também será excluída.';
  }

  @override
  String get childCardPrivacy =>
      'Guardado neste telefone. O TravelBuddy não o envia a lugar nenhum, a menos que você o compartilhe, mas o backup do próprio telefone pode incluí-lo.';

  @override
  String get childCardEmpty => 'Nenhum cartão infantil ainda.';

  @override
  String get childCardEdit => 'Editar cartão';

  @override
  String get childCardRecovered =>
      'Alguns cartões infantis salvos não puderam ser lidos e foram separados neste telefone. Verifique a lista e adicione os que faltarem.';

  @override
  String get childCardShareFailed =>
      'Não foi possível compartilhar o cartão. Tente novamente.';

  @override
  String get childCardNoLocalKnown =>
      'Não há um idioma local conhecido para este destino, por isso o cartão aparece em inglês.';

  @override
  String get navToday => 'Hoje';

  @override
  String get navTrips => 'Viagens';

  @override
  String navTalk(String name) {
    return 'Conheça a $name';
  }

  @override
  String get aiGuideLabel => 'Guia com IA';

  @override
  String get todayNoTrip => 'Para onde vamos?';

  @override
  String get todayStartTrip => 'Começar uma viagem';

  @override
  String get todaySeeTrip => 'Ver minha viagem';

  @override
  String guideGreeting(String name) {
    return 'Olá! Sou a $name, sua guia com IA. Vou ajudar você a se orientar, conversar com as pessoas e viajar com segurança.';
  }

  @override
  String get guideHear => 'Ouvir seu guia';

  @override
  String get guideStop => 'Parar';

  @override
  String get guidePreviewNote =>
      'Prévia: o rosto do seu guia de IA com a voz do seu celular. A conversa vem depois.';

  @override
  String get guideVoiceFallback =>
      'Seu telefone ainda não tem voz para este idioma, então o guia está falando em inglês.';

  @override
  String get todayPickTrip => 'Em qual viagem estamos?';

  @override
  String get todayChooseTrip => 'Escolher uma viagem';

  @override
  String get guideNoVoice =>
      'Este telefone não tem nenhuma voz instalada, então o guia mostra suas palavras apenas como legendas.';

  @override
  String get childCardDeleteWaiting =>
      'A foto ainda está sendo salva, então o cartão não foi excluído. Toque em Excluir de novo daqui a pouco.';

  @override
  String linaAndYou(String name) {
    return '$name e você';
  }

  @override
  String get linaAndYouHint =>
      'O nome dela, como ela chama você e o que ela lembra';

  @override
  String get guideNotPerson => 'Sua guia com IA, não uma pessoa';

  @override
  String get guideNameLabel => 'Nome dela';

  @override
  String guideNameHint(String name) {
    return 'Deixe vazio para usar $name.';
  }

  @override
  String get callMeLabel => 'Como ela chama você';

  @override
  String get callMeNotSet => 'Não definido';

  @override
  String get callMeHint =>
      'Guardado neste celular. O backup do próprio celular pode incluí-lo.';

  @override
  String get toneLabel => 'Como ela fala';

  @override
  String get toneFriendly => 'Simpática';

  @override
  String get toneProfessional => 'Profissional';

  @override
  String get tonePlayful => 'Divertida';

  @override
  String toneNote(String name) {
    return 'A $name vai usar isso quando puder conversar com você.';
  }

  @override
  String memoriesTitle(String name) {
    return 'O que a $name lembra';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Guardado neste telefone; o backup do próprio telefone pode incluir. Enquanto você conversa com $name, ela lê quando ajuda, e isso vai para o Gemini do Google com a conversa. Apague o que quiser quando quiser.';
  }

  @override
  String get memoriesEmpty =>
      'Nada ainda. Adicione coisas para ela lembrar, como uma alergia ou sua comida favorita.';

  @override
  String get memoryAdd => 'Adicionar algo';

  @override
  String get memoryAddHint => 'Por exemplo: tenho alergia a castanhas';

  @override
  String get memoryForget => 'Esquecer isto';

  @override
  String get memoriesForgetAll => 'Esquecer tudo';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'Esquecer tudo o que a $name lembra? Não é possível desfazer.';
  }

  @override
  String get memoryForgotten => 'Esquecido';

  @override
  String get actionUndo => 'Desfazer';

  @override
  String memoriesFull(String name) {
    return 'A $name guarda até 50 coisas. Apague uma para adicionar outra.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Olá, $you! Sou a $name, sua guia com IA. Vou ajudar você a se orientar, conversar com as pessoas e viajar com segurança.';
  }

  @override
  String guideRecovered(String name) {
    return 'Parte do que a $name lembrava não pôde ser lida e foi separada neste celular. Confira a lista e adicione o que estiver faltando.';
  }

  @override
  String get undoChangedSince =>
      'Isso mudou desde então, então não dá para desfazer.';

  @override
  String helpEmergencyIn(String country) {
    return 'Emergência em $country';
  }

  @override
  String get helpNoTrip =>
      'Adicione uma viagem com o destino para ver aqui os números de emergência desse país. Os de qualquer país estão a um toque, mais abaixo.';

  @override
  String get helpAllCountries => 'Números de emergência de qualquer país';

  @override
  String get helpDialerNote =>
      'O botão abre o discador do celular com o número preenchido; quem liga é você. Funciona offline.';

  @override
  String helpCannotCall(String number) {
    return 'Este aparelho não consegue abrir uma chamada. Ligue para $number de um telefone.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Também: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'Experimente o rosto em vídeo da $name (teste)';
  }

  @override
  String get faceTestTitle => 'Rosto em vídeo (teste)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'Um teste de um rosto realista que fala com a voz ao vivo da $name. Usa a internet, e cada sessão dura no máximo $minutes minutos.';
  }

  @override
  String get faceTestStart => 'Começar';

  @override
  String faceTestSayHello(String name) {
    return 'Peça à $name para dizer olá';
  }

  @override
  String get faceTestHelloPrompt =>
      'Me cumprimente com carinho em uma ou duas frases curtas e diga em que você pode me ajudar na viagem.';

  @override
  String get faceTestConnecting => 'Conectando…';

  @override
  String get faceTestEnded => 'A sessão terminou.';

  @override
  String get faceTestUnavailable =>
      'O rosto em vídeo não está disponível agora. Tente novamente mais tarde.';

  @override
  String get faceTestLimit =>
      'As sessões de rosto em vídeo de hoje acabaram. Tente novamente amanhã.';

  @override
  String get faceTestOffline =>
      'Sem conexão. Verifique a internet e tente novamente.';

  @override
  String guideVoiceNote(String name) {
    return 'On-line, a $name fala com uma voz natural de IA; fora disso, com a voz do seu celular.';
  }

  @override
  String convTalk(String name) {
    return 'Converse com a $name';
  }

  @override
  String get convStart => 'Começar a falar';

  @override
  String get convEnd => 'Encerrar a conversa';

  @override
  String get convConnecting => 'Conectando…';

  @override
  String get convListening => 'Estou ouvindo… fale quando quiser.';

  @override
  String convSpeaking(String name) {
    return 'A $name está falando…';
  }

  @override
  String get convInterrupt => 'Interromper';

  @override
  String get convEnded => 'A conversa terminou.';

  @override
  String convUnavailable(String name) {
    return 'Não é possível conversar com a $name agora. Tente novamente mais tarde.';
  }

  @override
  String get convLimit =>
      'As conversas de hoje acabaram. Tente novamente amanhã.';

  @override
  String convMicDenied(String name) {
    return 'O microfone está desativado para o TravelBuddy. Você pode digitar para a $name ou permitir o microfone nas configurações do celular.';
  }

  @override
  String convTypeHint(String name) {
    return 'Digite para a $name';
  }

  @override
  String get convSend => 'Enviar';

  @override
  String get convYou => 'Você';

  @override
  String convPrivacy(String name) {
    return 'A $name é uma IA. O que você diz vai para o Gemini do Google para ser respondido; o servidor do TravelBuddy não recebe.';
  }

  @override
  String get walletIntro =>
      'Bilhetes, passes e reservas, guardados neste telefone. Abrem sem internet.';

  @override
  String get walletAdd => 'Adicionar bilhete ou passe';

  @override
  String get walletEmpty =>
      'Ainda não há nada. Adicione a foto de um bilhete, passe ou reserva para levá-lo com você.';

  @override
  String get walletSectionReady => 'Prontos para usar';

  @override
  String get walletSectionUpcoming => 'Em breve';

  @override
  String get walletSectionPast => 'Usados ou vencidos';

  @override
  String get walletKindTicket => 'Bilhete';

  @override
  String get walletKindPass => 'Passe';

  @override
  String get walletKindBooking => 'Reserva';

  @override
  String get walletKindDocument => 'Documento';

  @override
  String get walletStatusValid => 'Válido';

  @override
  String get walletStatusUpcoming => 'Ainda não válido';

  @override
  String get walletStatusExpired => 'Vencido';

  @override
  String get walletStatusUsed => 'Usado';

  @override
  String walletExpiredBanner(String date) {
    return 'Venceu em $date. Não é mais válido.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Válido a partir de $date.';
  }

  @override
  String get walletUsedBanner => 'Você marcou como usado.';

  @override
  String get walletMarkUsed => 'Marcar como usado';

  @override
  String get walletMarkNotUsed => 'Marcar como não usado';

  @override
  String get walletEdit => 'Editar';

  @override
  String get walletEditTitle => 'Bilhete ou passe';

  @override
  String get walletFieldKind => 'O que é';

  @override
  String get walletFieldTitle => 'Nome';

  @override
  String get walletFieldTitleHint => 'Por exemplo: trem de Tóquio a Quioto';

  @override
  String get walletFieldHolder => 'Para quem é';

  @override
  String get walletFieldHolderHint => 'Deixe vazio se for seu';

  @override
  String get walletFieldNotes => 'Código da reserva, assento, notas';

  @override
  String get walletDates => 'Datas de uso';

  @override
  String get walletDatesNone => 'Sem datas';

  @override
  String get walletDatesChoose => 'Escolher datas';

  @override
  String get walletDatesClear => 'Limpar datas';

  @override
  String get walletNeedTitle => 'Dê um nome.';

  @override
  String get walletPrivacy =>
      'Fica só neste telefone. A foto é guardada exatamente como foi tirada.';

  @override
  String walletDeleteConfirm(String title) {
    return 'Excluir $title e a foto?';
  }

  @override
  String get walletRecovered =>
      'Alguns itens salvos da carteira não puderam ser lidos e foram separados neste telefone. Confira a lista e adicione os que faltam.';

  @override
  String get walletNoPhoto => 'Sem foto';

  @override
  String get walletPhotoHint =>
      'Afaste dois dedos para ampliar. Se um leitor não conseguir ler, aumente o brilho da tela.';

  @override
  String get walletDeleteWaiting =>
      'A foto ainda está sendo salva, então o item não foi excluído. Tente excluir de novo em instantes.';

  @override
  String walletForHolder(String name) {
    return 'Para $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'A partir de $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'Até $date';
  }

  @override
  String interpIntro(String name) {
    return 'Falem alternadamente, uma frase de cada vez. $name diz cada uma no outro idioma, em voz alta e na tela.';
  }

  @override
  String get interpYouSpeak => 'Você fala';

  @override
  String get interpTheySpeak => 'A outra pessoa fala';

  @override
  String get interpChoose => 'Escolha um idioma';

  @override
  String get interpSwap => 'Trocar idiomas';

  @override
  String get interpSame => 'Escolha dois idiomas diferentes.';

  @override
  String get interpStart => 'Começar a interpretar';

  @override
  String get interpHeard => 'Ouvido';

  @override
  String get interpTranslation => 'Tradução';

  @override
  String get interpTypeHint => 'Digite para traduzir';

  @override
  String interpPrivacy(String name) {
    return '$name é uma IA e pode errar: em assuntos médicos, jurídicos ou de segurança, confirme com um profissional. O que é dito vai para o Gemini do Google para ser traduzido; o servidor do TravelBuddy não recebe.';
  }

  @override
  String get tripFindFlights => 'Procurar voos';

  @override
  String get tripFindStays => 'Procurar hospedagem';

  @override
  String get tripHandoffNote =>
      'Abre o site do próprio fornecedor. Preços, reserva e pagamento são dele; o TravelBuddy não faz parte da reserva.';

  @override
  String get tripHandoffFailed =>
      'Não foi possível abrir o site. Tente novamente.';

  @override
  String get budgetTitle => 'Orçamento da viagem';

  @override
  String get budgetOpen => 'Orçamento';

  @override
  String budgetCardTotal(String amount) {
    return 'Orçamento: $amount';
  }

  @override
  String get budgetCardNoDates =>
      'Orçamento definido: adicione datas para ver o total';

  @override
  String get budgetIntro =>
      'Suas próprias estimativas, em uma moeda. O TravelBuddy soma tudo com exatidão; os preços nos sites de reserva podem variar.';

  @override
  String get budgetCurrency => 'Moeda';

  @override
  String get budgetFlights => 'Voos, por pessoa';

  @override
  String get budgetStay => 'Hospedagem, por noite';

  @override
  String get budgetTransport => 'Transporte local, por pessoa por dia';

  @override
  String get budgetFood => 'Comida, por pessoa por dia';

  @override
  String get budgetActivities => 'Atividades e ingressos, no total';

  @override
  String budgetMargin(int percent) {
    return 'Margem para imprevistos: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pessoas',
      one: '1 pessoa',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noites',
      one: '1 noite',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Subtotal';

  @override
  String budgetMarginLine(int percent) {
    return 'Margem $percent%';
  }

  @override
  String get budgetTotal => 'Total';

  @override
  String get budgetNeedDates =>
      'Adicione as datas da viagem para contar noites e dias.';

  @override
  String get budgetRemove => 'Remover orçamento';

  @override
  String get budgetBadAmount => 'Use números inteiros até 100.000.000.';

  @override
  String get convTapToTalk => 'Toque para falar';

  @override
  String get convTapToTalkHint =>
      'Para lugares barulhentos: o microfone só grava entre «Falar» e «Pronto».';

  @override
  String get convSpeak => 'Falar';

  @override
  String get convDone => 'Pronto';

  @override
  String get convTapToSpeakStatus => 'Toque em «Falar» quando estiver pronto.';

  @override
  String get interpShowCard => 'Mostrar em tela cheia';

  @override
  String get privacyTitle => 'Seus dados e sua privacidade';

  @override
  String get privacySubtitle =>
      'O que fica neste telefone, o que sai dele e como apagar';

  @override
  String get privacyOnPhone => 'Guardado só neste telefone';

  @override
  String privacyMemories(String name) {
    return 'O que $name lembra';
  }

  @override
  String get privacyLeaves => 'O que sai do seu telefone, só quando você usa';

  @override
  String privacyLina(String name) {
    return 'Conversar com $name e o Intérprete: o que você diz vai para o Gemini do Google para ser respondido ou traduzido, junto com o que $name lê do app para responder, como uma viagem, um bilhete, um medicamento ou o que ela lembra. O servidor do TravelBuddy não recebe isso.';
  }

  @override
  String privacyFace(String name) {
    return 'O rosto em vídeo de $name: só a voz de $name vai para a Simli, que move o rosto dela. A sua voz não.';
  }

  @override
  String get privacyServer =>
      'O servidor do TravelBuddy: um código de instalação aleatório, para contar o uso diário. Sem nome, viagem ou palavras.';

  @override
  String get privacyBooking =>
      'Buscar voos e Buscar hospedagem: o que você procura (lugares, datas, número de viajantes) passa pelo servidor do TravelBuddy até o fornecedor de viagens, Duffel; um link de reserva envia direto para esse site quando você toca nele. Quando você reserva no app, os nomes, datas de nascimento, e-mail e telefone dos viajantes seguem o mesmo caminho até a Duffel e a companhia aérea ou o hotel. Nosso servidor não guarda nada disso.';

  @override
  String get privacyNoTracking =>
      'Sem publicidade, sem rastreamento, sem análises.';

  @override
  String get privacyPermissions => 'Permissões';

  @override
  String get privacyPermissionsText =>
      'Microfone, câmera, fotos e notificações são pedidos quando necessários pela primeira vez. Você pode mudá-los a qualquer momento.';

  @override
  String get privacyOpenSettings => 'Abrir os ajustes do telefone';

  @override
  String get privacyDelete => 'Apagar tudo';

  @override
  String get privacyDeleteText =>
      'Apaga tudo o que aparece em «Guardado só neste telefone», com fotos, lembretes e cópias de segurança. Os ajustes ficam.';

  @override
  String get privacyDeleteConfirm =>
      'Apagar tudo deste telefone? Não é possível desfazer.';

  @override
  String get privacyDeleted => 'Tudo foi apagado.';

  @override
  String get rideTitle => 'Registros de corridas';

  @override
  String get rideSubtitle =>
      'Antes de entrar num táxi ou carro de aplicativo: foto e placa, prontas para compartilhar.';

  @override
  String get rideAdd => 'Registrar uma corrida';

  @override
  String get rideEmpty =>
      'Nenhuma corrida registrada. Antes de entrar, fotografe o carro e anote a placa.';

  @override
  String get ridePlate => 'Placa';

  @override
  String get rideCar => 'Carro: cor, modelo, empresa';

  @override
  String get rideDriver => 'Nome do motorista, se aparecer';

  @override
  String get rideNeedPlate => 'Digite a placa.';

  @override
  String get rideShare => 'Compartilhar com alguém';

  @override
  String rideShareText(String time, String plate) {
    return 'Corrida às $time: placa $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Carro: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Motorista: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Fica neste telefone por $days dias e depois é apagado. Só é compartilhado quando você toca em Compartilhar.';
  }

  @override
  String get rideDeleteConfirm => 'Apagar este registro de corrida e a foto?';

  @override
  String get meetTitle => 'Ponto de encontro';

  @override
  String get meetHint =>
      'Num lugar cheio, escolha onde se encontrar se vocês se separarem. Todos os cartões de criança o mostram até ele terminar.';

  @override
  String get meetSet => 'Definir um ponto de encontro';

  @override
  String get meetChange => 'Alterar';

  @override
  String get meetRemove => 'Remover';

  @override
  String get meetPlace => 'Onde se encontrar';

  @override
  String get meetPlaceHint =>
      'Por exemplo: embaixo do relógio grande do saguão principal';

  @override
  String get meetNote => 'Como encontrá-lo (opcional)';

  @override
  String get meetUntil => 'Mostrado até';

  @override
  String get meetUntil2h => 'Daqui a 2 horas';

  @override
  String get meetUntil4h => 'Daqui a 4 horas';

  @override
  String get meetUntilToday => 'O fim de hoje';

  @override
  String get meetUntilTomorrow => 'O fim de amanhã';

  @override
  String get meetNeedPlace => 'Diga onde se encontrar.';

  @override
  String meetActive(String time) {
    return 'Até $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Ponto de encontro: $place';
  }

  @override
  String get costTitle => 'Despesas compartilhadas';

  @override
  String get costOpen => 'Despesas';

  @override
  String costCardTotal(String amount) {
    return 'Gasto: $amount';
  }

  @override
  String get costIntro =>
      'O que o grupo gasta, dividido igualmente entre as pessoas que você escolher. O TravelBuddy soma com exatidão e mostra quem deve a quem.';

  @override
  String get costAdd => 'Adicionar despesa';

  @override
  String get costEmpty => 'Ainda não há despesas.';

  @override
  String get costTotal => 'Total gasto';

  @override
  String costOfBudget(String amount) {
    return 'de um orçamento de $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'Acertado em $currency';
  }

  @override
  String get costPeople => 'Quem pagou, quem deve';

  @override
  String costGetsBack(String amount) {
    return 'Recebe $amount';
  }

  @override
  String costOwes(String amount) {
    return 'Deve $amount';
  }

  @override
  String get costEven => 'Quite';

  @override
  String get costSettle => 'Para acertar';

  @override
  String costPays(String from, String to, String amount) {
    return '$from paga $amount a $to';
  }

  @override
  String get costAllSettled => 'Todos estão quites.';

  @override
  String get costEditTitle => 'Despesa';

  @override
  String get costWhat => 'O que foi';

  @override
  String get costAmount => 'Valor';

  @override
  String costRate(String from, String to) {
    return '1 $from em $to';
  }

  @override
  String costRateNote(String date) {
    return 'Taxa informada por você em $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Informe a taxa para $currency.';
  }

  @override
  String get costPaidBy => 'Pago por';

  @override
  String get costSplit => 'Dividido por';

  @override
  String get costKind => 'Tipo';

  @override
  String get costKindFlights => 'Voos';

  @override
  String get costKindStay => 'Hospedagem';

  @override
  String get costKindTransport => 'Transporte';

  @override
  String get costKindFood => 'Comida';

  @override
  String get costKindActivities => 'Atividades';

  @override
  String get costKindOther => 'Outros';

  @override
  String get costNeedTitle => 'Diga o que foi.';

  @override
  String get costBadAmount => 'Informe um valor como 12,50.';

  @override
  String get costNeedSplit => 'Escolha quem divide.';

  @override
  String get costDeleteConfirm => 'Remover esta despesa?';

  @override
  String get costGetsBackShort => 'Recebe';

  @override
  String get costOwesShort => 'Deve';

  @override
  String get helpMoreDetails => 'Mais números';

  @override
  String linaDidChange(String name) {
    return '$name fez esta alteração.';
  }

  @override
  String get tripPlan => 'Roteiro';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Como chegar';

  @override
  String planDay(int n) {
    return 'Dia $n';
  }

  @override
  String planNote(String name, String date) {
    return 'Pesquisado por $name em $date. Lugares, horários e preços podem mudar: confira antes de reservar ou ir.';
  }

  @override
  String get planSources => 'Fontes';

  @override
  String get convSearchSuggestions => 'Sugestões de pesquisa do Google';

  @override
  String get planRemove => 'Remover roteiro';

  @override
  String get hereTitle => 'Onde você está';

  @override
  String get hereSubtitle =>
      'Seu local e um link de mapa, para mostrar ao motorista ou compartilhar';

  @override
  String hereWithin(int meters) {
    return 'Com precisão de cerca de $meters m';
  }

  @override
  String hereAt(String time) {
    return 'Encontrado às $time';
  }

  @override
  String get hereOpenMaps => 'Abrir no Mapas';

  @override
  String get hereShare => 'Compartilhar';

  @override
  String get hereUpdate => 'Localizar de novo';

  @override
  String get hereOff =>
      'A localização está desativada neste celular. Ative-a para ver onde você está.';

  @override
  String get hereDenied =>
      'O TravelBuddy não pode usar sua localização. Você pode permitir nos ajustes do celular.';

  @override
  String get hereFailed =>
      'Não foi possível encontrar sua localização. Tente de novo, de preferência ao ar livre.';

  @override
  String get hereOpenSettings => 'Abrir ajustes';

  @override
  String get hereFinding => 'Procurando onde você está…';

  @override
  String privacyLocation(String name) {
    return 'Onde você está: só quando você ou a $name pedirem, enviado com sua pergunta ao Gemini do Google; nunca guardado em servidor.';
  }

  @override
  String convShowLina(String name) {
    return 'Mostrar à $name';
  }

  @override
  String get convPhotoTake => 'Tirar foto';

  @override
  String get convPhotoChoose => 'Escolher foto';

  @override
  String get convPhotoPrompt =>
      'Veja esta foto e me diga o que significa e o que devo fazer.';

  @override
  String convPhotoShown(String name) {
    return 'A $name está vendo isto';
  }

  @override
  String privacyCamera(String name) {
    return 'Fotos que você mostra à $name: enviadas ao Gemini do Google só quando você toca em Mostrar, nunca guardadas.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Rosto em vídeo da $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Desligado: a voz dela começa mais rápido e fica fluida com conexão fraca.';

  @override
  String get dirTitle => 'Rotas';

  @override
  String get dirFrom => 'De';

  @override
  String get dirTo => 'Para';

  @override
  String get dirFromHere => 'Onde você está agora';

  @override
  String get dirModeDriving => 'Carro ou táxi';

  @override
  String get dirModeWalking => 'A pé';

  @override
  String get dirModeTransit => 'Transporte público';

  @override
  String get dirModeBicycling => 'Bicicleta';

  @override
  String get dirShare => 'Compartilhar rota';

  @override
  String dirNote(String name) {
    return 'Dica da $name';
  }

  @override
  String get dirMapsNote =>
      'O mapa, o trânsito e os tempos abrem no seu app de mapas.';

  @override
  String walletShareTip(String name) {
    return 'Bilhetes no e-mail ou em Arquivos: compartilhe com o TravelBuddy ou mostre à $name com a câmera.';
  }

  @override
  String get dirMapByGoogle => 'Rota: Google';

  @override
  String dirMinutes(int n) {
    return '$n min';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String get placeDirections => 'Rotas';

  @override
  String placePhotoBy(String author) {
    return 'Foto: $author';
  }

  @override
  String get placePhotosGoogle => 'Fotos e informações do Google Maps';

  @override
  String privacyMaps(String name) {
    return 'Lugares e rotas que $name mostra: o nome do lugar ou as duas pontas de uma rota passam pelo nosso servidor até o Google Maps, e as fotos e o mapa do Google são carregados do Google; nada é guardado.';
  }

  @override
  String get extraTraffic => 'Polícia de trânsito';

  @override
  String get extraTourist => 'Ajuda ao turista';

  @override
  String get extraNonEmergency => 'Polícia, não urgente';

  @override
  String get extraMunicipal => 'Polícia local';

  @override
  String get extraCoastGuard => 'Guarda costeira';

  @override
  String get extraSea => 'Resgate no mar';

  @override
  String get extraMountain => 'Resgate em montanha';

  @override
  String get extraSearchRescue => 'Busca e resgate';

  @override
  String get extraCivil => 'Defesa civil';

  @override
  String get extraGas => 'Vazamento de gás';

  @override
  String get extraElectricity => 'Falta de luz';

  @override
  String get extraWater => 'Emergência de água';

  @override
  String get extraPoison => 'Centro de intoxicações';

  @override
  String get extraRoad => 'Assistência na estrada';

  @override
  String get extraChildren => 'Linha de ajuda à criança';

  @override
  String get extraCrisis => 'Linha de crise';

  @override
  String get extraViolence => 'Violência doméstica';

  @override
  String get extraDoctor => 'Médico, não urgente';

  @override
  String get extraForest => 'Incêndio florestal';

  @override
  String get extraDeaf => 'Texto ou SMS para pessoas surdas';

  @override
  String get extraMobile => 'De um celular';

  @override
  String get extraSourceEnglish => 'Mais da fonte, em inglês';

  @override
  String talkLimitNext(String time) {
    return 'As conversas de hoje acabaram. Novas começam às $time.';
  }

  @override
  String get talkLimitStill => 'Isto funciona sem conversa, mesmo offline:';

  @override
  String get talkLimitHelp => 'Números de emergência';

  @override
  String get talkLimitWallet => 'Seus bilhetes e documentos';

  @override
  String get talkLimitToday => 'O plano de hoje';

  @override
  String convLeft(int count) {
    return 'Conversas restantes hoje: $count';
  }

  @override
  String get extraAdvice => 'Linha de orientação em emergências';

  @override
  String helpDialKeypad(String number) {
    return '$number copiado. O iPhone só disca números com # ou * pelo teclado: abra o Telefone, cole e ligue.';
  }

  @override
  String get extraFreeCall => 'Chamada gratuita';

  @override
  String get extraPaidCall => 'Chamada paga';

  @override
  String get photoCameraOff =>
      'A câmera está desativada para o TravelBuddy. Escolha uma foto ou permita a câmera nos ajustes do celular.';

  @override
  String get photoLibraryOff =>
      'O TravelBuddy não pode ver suas fotos. Tire uma foto ou permita o acesso às fotos nos ajustes do celular.';

  @override
  String get walletPhotoAdd => 'Adicione uma foto';

  @override
  String get walletSectionDetails => 'Detalhes';

  @override
  String get medYourPlans => 'Seus medicamentos';

  @override
  String get flightsTitle => 'Voos';

  @override
  String get flightsFrom => 'Origem';

  @override
  String get flightsTo => 'Destino';

  @override
  String get flightsChoosePlace => 'Escolha um aeroporto ou cidade';

  @override
  String get flightsPlaceHint => 'Cidade ou aeroporto';

  @override
  String get flightsPlaceNone => 'Nenhum aeroporto ou cidade com esse nome.';

  @override
  String get flightsSwap => 'Trocar origem e destino';

  @override
  String get flightsDates => 'Datas';

  @override
  String get flightsDepart => 'Ida';

  @override
  String get flightsReturn => 'Volta';

  @override
  String get flightsOneWay => 'Só ida';

  @override
  String get flightsAddReturn => 'Adicionar voo de volta';

  @override
  String get flightsWho => 'Viajantes';

  @override
  String get flightsAdults => 'Adultos';

  @override
  String flightsChildAge(int number) {
    return 'Idade da criança $number';
  }

  @override
  String get flightsAddChild => 'Adicionar criança';

  @override
  String get flightsRemoveChild => 'Remover esta criança';

  @override
  String get flightsCabin => 'Cabine';

  @override
  String get flightsCabinEconomy => 'Econômica';

  @override
  String get flightsCabinPremium => 'Econômica premium';

  @override
  String get flightsCabinBusiness => 'Executiva';

  @override
  String get flightsCabinFirst => 'Primeira';

  @override
  String get flightsNonstop => 'Só voos diretos';

  @override
  String get flightsSearch => 'Buscar voos';

  @override
  String get flightsNeedPlaces => 'Escolha a origem e o destino.';

  @override
  String get flightsPaidToProvider =>
      'As tarifas vêm direto das companhias aéreas, com taxas incluídas. O pagamento vai para a companhia por meio do nosso parceiro de reservas.';

  @override
  String get flightsSearching => 'Consultando tarifas nas companhias aéreas…';

  @override
  String get flightsNone => 'Nenhum voo encontrado.';

  @override
  String get flightsNoneHint =>
      'Tente outras datas ou um aeroporto próximo, ou permita escalas.';

  @override
  String get flightsSortCheapest => 'Mais barato';

  @override
  String get flightsSortFastest => 'Mais rápido';

  @override
  String get flightsSortEarliest => 'Mais cedo';

  @override
  String get flightsNonstopLabel => 'Direto';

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
      other: '$count viajantes',
      one: '1 viajante',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagagens despachadas',
      one: '1 bagagem despachada',
      zero: 'Sem bagagem despachada',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagagens de mão',
      one: '1 bagagem de mão',
      zero: 'Sem bagagem de mão',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Reembolsável';

  @override
  String get flightsNotRefundable => 'Não reembolsável';

  @override
  String get flightsTotalIncluded => 'Total para todos, com taxas incluídas';

  @override
  String get flightsTestMode =>
      'Modo de teste: tarifas de exemplo da companhia de teste do provedor. Nada é reservado ou cobrado de verdade.';

  @override
  String get flightsOff =>
      'A busca de voos no TravelBuddy não está disponível agora. O Google Flights já tem estas datas.';

  @override
  String get flightsLimit =>
      'Você usou as buscas de voos de hoje. Tente novamente amanhã.';

  @override
  String get flightsOffline =>
      'As companhias aéreas não estão respondendo. Verifique a conexão e tente novamente.';

  @override
  String get flightsRetry => 'Tentar novamente';

  @override
  String get flightsOpenGoogle => 'Abrir Google Flights';

  @override
  String get flightsOfferGone =>
      'Esta tarifa não está mais disponível. Busque novamente as tarifas atuais.';

  @override
  String get flightsRefused =>
      'A companhia aérea não aceitou estes dados. Confira os nomes e a data de nascimento.';

  @override
  String get flightsUnconfirmed =>
      'A resposta da companhia aérea não chegou. Verifique seu e-mail em busca de uma confirmação antes de tentar novamente.';

  @override
  String get flightsBookingOff =>
      'As reservas dentro do TravelBuddy abrem em breve. Até lá, reserve esta tarifa com a companhia aérea ou no Google Flights.';

  @override
  String get flightsSearchAgain => 'Buscar novamente';

  @override
  String get flightsReview => 'Revisar e reservar';

  @override
  String get flightsTotalToPay => 'Total a pagar';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Inclui $amount em taxas';
  }

  @override
  String get flightsCheckingPrice =>
      'Confirmando a tarifa com a companhia aérea…';

  @override
  String flightsPriceChecked(String time) {
    return 'Tarifa confirmada com a companhia às $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'A tarifa mudou de $was para $now. Confira antes de reservar.';
  }

  @override
  String get flightsOutbound => 'Ida';

  @override
  String flightsLayover(String time, String place) {
    return '$time para trocar de avião em $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Operado por $airline';
  }

  @override
  String get flightsRules => 'Bagagem e regras';

  @override
  String get flightsChanges => 'Alterações';

  @override
  String get flightsRefunds => 'Reembolsos';

  @override
  String get flightsRuleYes => 'Permitido';

  @override
  String flightsRuleFee(String amount) {
    return 'Permitido, taxa de $amount';
  }

  @override
  String get flightsRuleNo => 'Não permitido';

  @override
  String get flightsRuleAsk => 'Pergunte à companhia aérea';

  @override
  String flightsTraveler(int number) {
    return 'Viajante $number';
  }

  @override
  String get flightsAdult => 'Adulto';

  @override
  String get flightsChild => 'Criança';

  @override
  String get flightsNamesAsPassport => 'Nomes exatamente como no passaporte.';

  @override
  String get flightsTitleField => 'Tratamento';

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
  String get flightsGivenNames => 'Nome(s)';

  @override
  String get flightsFamilyName => 'Sobrenome';

  @override
  String get flightsBornOn => 'Data de nascimento';

  @override
  String get flightsSex => 'Sexo, como no passaporte';

  @override
  String get flightsFemale => 'Feminino';

  @override
  String get flightsMale => 'Masculino';

  @override
  String get flightsContact => 'Contato para a companhia aérea';

  @override
  String get flightsContactHint =>
      'A companhia envia aqui mudanças de horário e atrasos.';

  @override
  String get flightsEmail => 'E-mail';

  @override
  String get flightsPhone => 'Celular com código do país';

  @override
  String get flightsAccept =>
      'Conferi os nomes e aceito as condições de transporte da companhia aérea.';

  @override
  String get flightsConditions => 'Condições de transporte da companhia aérea';

  @override
  String get flightsMissing =>
      'Preencha os dados de cada viajante para reservar.';

  @override
  String get flightsBadEmail => 'Informe um e-mail válido.';

  @override
  String get flightsBadPhone => 'Informe o celular com + e o código do país.';

  @override
  String get flightsAcceptFirst =>
      'Marque a caixa para aceitar as condições da companhia aérea.';

  @override
  String flightsBook(String amount) {
    return 'Reservar por $amount';
  }

  @override
  String get flightsBooking => 'Reservando com a companhia aérea…';

  @override
  String get flightsBooked => 'Reserva feita';

  @override
  String get flightsReference => 'Código da reserva';

  @override
  String flightsReferenceHint(String airline) {
    return 'Use-o para fazer check-in e gerenciar a reserva com a $airline.';
  }

  @override
  String get flightsCopy => 'Copiar o código da reserva';

  @override
  String get flightsCopied => 'Código da reserva copiado';

  @override
  String get flightsTotalPaid => 'Total pago';

  @override
  String get flightsSavedWallet =>
      'Salvo na sua Carteira com o código da reserva.';

  @override
  String get flightsDone => 'Concluir';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Voo de $from para $to';
  }

  @override
  String get flightsTestBooking => 'Reserva de teste: não é uma passagem real.';

  @override
  String flightsHours(int h) {
    return '$h h';
  }

  @override
  String get travelerChild => 'Menor de 18 anos';

  @override
  String get travelerChildAge => 'Idade hoje';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age anos',
      one: '1 ano',
      zero: 'Menos de 1 ano',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age anos';
  }

  @override
  String get staysTitle => 'Hotéis';

  @override
  String get staysWhere => 'Onde ficar';

  @override
  String get staysChoosePlace => 'Escolha uma cidade ou área';

  @override
  String get staysSearch => 'Pesquisar hotéis';

  @override
  String get staysNeedPlace => 'Escolha onde quer ficar.';

  @override
  String get staysTooLong => 'Uma estadia pode ter no máximo 30 noites.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noites',
      one: '1 noite',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quartos',
      one: '1 quarto',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Quartos';

  @override
  String get staysPaidToProvider =>
      'Os preços vêm diretamente dos hotéis, para toda a estadia. O pagamento vai para o hotel através do nosso parceiro de reservas.';

  @override
  String get staysSearching => 'A pedir preços aos hotéis…';

  @override
  String get staysTestMode =>
      'Modo de teste: hotéis de exemplo do sistema de testes do fornecedor. Nada é reservado nem cobrado de verdade.';

  @override
  String get staysSortRating => 'Mais bem avaliados';

  @override
  String get staysNone =>
      'Nenhum hotel encontrado aqui nestas datas. Tente outras datas ou uma área próxima.';

  @override
  String get staysOpenBookingCom => 'Abrir Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Total por $nights noites, impostos incluídos',
      one: 'Total por 1 noite, impostos incluídos',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount no hotel';
  }

  @override
  String staysStars(int count) {
    return 'Hotel de $count estrelas';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avaliações',
      one: '1 avaliação',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Escolha um quarto';

  @override
  String staysCheckInAfter(String time) {
    return 'Check-in a partir das $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Check-out até às $time';
  }

  @override
  String get staysNoRooms =>
      'Não há quartos para estas datas. Tente outras datas ou outro hotel.';

  @override
  String get staysRoom => 'Quarto';

  @override
  String get staysLocalTimes =>
      'Os horários estão no fuso horário do seu telemóvel.';

  @override
  String get staysRoomOnly => 'Só alojamento';

  @override
  String get staysBreakfast => 'Pequeno-almoço incluído';

  @override
  String get staysHalfBoard => 'Pequeno-almoço e jantar incluídos';

  @override
  String get staysFullBoard => 'Todas as refeições incluídas';

  @override
  String get staysAllInclusive => 'Tudo incluído';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Cancelamento grátis até $when';
  }

  @override
  String get staysPartRefund => 'Reembolso parcial';

  @override
  String get staysNoRefund => 'Não reembolsável';

  @override
  String get staysPayAtHotel => 'Pagamento no hotel';

  @override
  String get staysChoose => 'Escolher este quarto';

  @override
  String get staysYourStay => 'A sua estadia';

  @override
  String get staysCancellation => 'Cancelamento';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$amount de volta se cancelar antes de $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Mais $amount pagos no hotel (por exemplo, taxa turística)';
  }

  @override
  String get staysChecking => 'A verificar o preço com o hotel…';

  @override
  String staysChecked(String time) {
    return 'Preço verificado com o hotel às $time';
  }

  @override
  String get staysBookingSoon =>
      'A reserva dentro do TravelBuddy chega em breve. Até lá, reserve este quarto no Booking.com; as suas datas e hóspedes já estão preenchidos.';

  @override
  String get staysPayAtHotelNote =>
      'Esta tarifa é paga no hotel, por isso reserva-se com o hotel: o Booking.com tem as suas datas e hóspedes preenchidos.';

  @override
  String get staysLeadGuest => 'Hóspede';

  @override
  String get staysLeadGuestHint =>
      'O quarto é reservado neste nome. Leve um documento correspondente para o check-in.';

  @override
  String get staysRequests => 'Pedidos ao hotel (opcional)';

  @override
  String get staysRequestsHint =>
      'Por exemplo, um quarto sossegado ou uma chegada tardia. Sem dados de saúde.';

  @override
  String get staysAccept =>
      'Verifiquei o nome e as datas e aceito as condições de cancelamento do hotel.';

  @override
  String get staysAcceptFirst =>
      'Marque a caixa para confirmar o nome, as datas e as condições de cancelamento.';

  @override
  String get staysOtherRooms => 'Outros quartos';

  @override
  String get staysBooking => 'A reservar com o hotel…';

  @override
  String get staysReferenceHint =>
      'Mostre-a no check-in e use-a para gerir a reserva com o hotel.';

  @override
  String get staysTestBooking => 'Reserva de teste: não é uma reserva real.';

  @override
  String get planNone => 'Esta viagem não tem plano';

  @override
  String planNoneBody(String name) {
    return 'Peça a $name para a planear: o plano dela, com as fontes, aparece aqui.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Você paga $amount a $to';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from paga $amount a você';
  }

  @override
  String get hereTypeLabel => 'Ou digite onde você está';

  @override
  String get hereTypeHint =>
      'Uma rua, estação ou ponto de referência, com a cidade';

  @override
  String get hereTypeUse => 'Usar este lugar';

  @override
  String hereTypedNote(String name) {
    return 'Você digitou este lugar. $name o usa até que a localização do telefone seja permitida.';
  }

  @override
  String get hereTypeAgain => 'Digitar outro lugar';

  @override
  String get tripDraftRestored =>
      'Você estava adicionando esta viagem quando o TravelBuddy fechou. Tudo o que você digitou continua aqui.';

  @override
  String get tripDraftStartOver => 'Recomeçar';

  @override
  String get rideIdPhoto => 'Identificação do motorista (opcional)';

  @override
  String get rideIdPhotoNote =>
      'Onde os motoristas mostram uma identificação, uma foto ajuda se você precisar encontrar o carro depois.';

  @override
  String get ridePlace => 'Onde você embarcou (opcional)';

  @override
  String rideSharePlace(String place) {
    return 'Embarque em: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name precisa do seu OK';
  }

  @override
  String get tapConfirm => 'Confirmar';

  @override
  String get tapNotNow => 'Agora não';

  @override
  String get tapRemember => 'Lembrar disto';

  @override
  String get tapForgetAll => 'Esquecer tudo o que foi lembrado';

  @override
  String get tapAddTraveler => 'Adicionar um viajante à viagem';

  @override
  String get tapDeleteTrip => 'Excluir esta viagem';

  @override
  String get tapSaveWallet => 'Salvar na Carteira';

  @override
  String get tapMarkUsed => 'Marcar como usado';

  @override
  String get tapMarkNotUsed => 'Marcar como não usado';

  @override
  String get tapDeleteWallet => 'Excluir da Carteira';

  @override
  String get tapSaveChildCard => 'Salvar o cartão infantil';

  @override
  String get tapDeleteChildCard => 'Excluir o cartão infantil';

  @override
  String get tapConfirmMedicine =>
      'Confirmar o medicamento e ativar os lembretes';

  @override
  String get tapDeleteMedicine => 'Excluir o medicamento e o histórico';

  @override
  String get tapRecordDose => 'Registrar a dose';

  @override
  String get tapMedicineNames =>
      'Mudar como os lembretes mostram os nomes dos medicamentos';

  @override
  String get tapSetting => 'Mudar uma configuração';

  @override
  String get tapDeleteAll => 'Excluir tudo neste telefone';

  @override
  String get tapDiscardSetAside =>
      'Excluir a cópia guardada após uma recuperação';

  @override
  String get tapGoAhead => 'Continuar';

  @override
  String get lostTitle => 'Carteira ou cartões perdidos';

  @override
  String get lostSubtitle => 'Passos calmos, em ordem';

  @override
  String get lostIntro =>
      'Um passo de cada vez. Toque num passo quando estiver feito.';

  @override
  String get lostDanger =>
      'Em perigo ou ferido? Ligue primeiro para o número de emergência.';

  @override
  String get lostEmergencyNumbers => 'Números de emergência';

  @override
  String get lostFindPolice => 'Delegacia mais próxima';

  @override
  String get lostStepSearch =>
      'Verifique suas bolsas e bolsos e pense onde pagou pela última vez. Se foi numa loja ou num táxi, ligue para eles.';

  @override
  String get lostStepBlock =>
      'Bloqueie seus cartões agora, mesmo que a carteira possa aparecer: no app do seu banco ou pelo telefone do site dele.';

  @override
  String get lostStepPolice =>
      'Registre a ocorrência na delegacia mais próxima e peça o número do boletim: bancos e seguradoras pedem.';

  @override
  String get lostStepPassport =>
      'Se seu passaporte ou documento estava nela, contate a embaixada ou o consulado do seu país para substituí-lo.';

  @override
  String get lostStepWallet =>
      'Suas passagens, passes e reservas na Carteira do TravelBuddy continuam neste telefone.';

  @override
  String get tapKeepsPhoto =>
      'A foto que você mostrou fica guardada como original.';

  @override
  String get staysWho => 'Hóspedes';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hóspedes',
      one: '1 hóspede',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'Preencha o nome do hóspede para reservar.';

  @override
  String get privacyExport => 'Exportar meus dados';

  @override
  String privacyExportText(String name) {
    return 'Um arquivo com suas viagens, viajantes, carteira, cartões das crianças, corridas, medicamentos e o que $name lembra, com as fotos. Você escolhe onde salvar ou enviar; o TravelBuddy não o envia a lugar nenhum.';
  }

  @override
  String get privacyExportSubject => 'Meus dados do TravelBuddy';

  @override
  String get privacyExportFailed =>
      'Não foi possível criar o arquivo. Tente de novo.';

  @override
  String get familyTitle => 'Necessidades da família';

  @override
  String get familySubtitle =>
      'Banheiros, trocadores e salas de amamentação por perto';

  @override
  String get familyIntro =>
      'Cada botão abre seu app de mapas no que está perto de você. Horários, acesso e avaliações são os que o app de mapas mostra; confira lá.';

  @override
  String get familyOpensMaps => 'Abre seu app de mapas por perto';

  @override
  String get familyToilets => 'Banheiros';

  @override
  String get familyChanging => 'Trocador de bebê';

  @override
  String get familyNursing => 'Sala de amamentação';

  @override
  String get familyPharmacy => 'Farmácia';

  @override
  String get familyPlayground => 'Parquinho';

  @override
  String get familyFood => 'Lugares para comer em família';

  @override
  String familyStroller(String name) {
    return 'Com carrinho de bebê: peça uma rota a $name. Ela avisa quando uma estação ou rota só tem escadas e diz \"não se sabe\" quando a fonte não informa se há elevador.';
  }

  @override
  String familyFares(String name) {
    return 'Tarifas infantis e idades de gratuidade variam conforme a empresa. $name marca uma tarifa infantil como estimativa, a menos que mostre a fonte.';
  }

  @override
  String get walletCancelBooking => 'Cancelar reserva';

  @override
  String get walletCancelTitle => 'Cancelar esta reserva?';

  @override
  String walletCancelRefund(String amount) {
    return 'A companhia reembolsa $amount.';
  }

  @override
  String get walletCancelNoRefund => 'Esta tarifa não tem reembolso.';

  @override
  String get walletCancelRefundUnknown =>
      'A companhia não informou quanto reembolsa.';

  @override
  String get walletCancelToPayment =>
      'Volta para a forma como a reserva foi paga.';

  @override
  String get walletCancelToVoucher =>
      'Vem como voucher da companhia, não em dinheiro.';

  @override
  String get walletCancelCredits =>
      'A companhia também dá crédito para um voo futuro.';

  @override
  String walletCancelUntil(String time) {
    return 'Estas condições valem até $time.';
  }

  @override
  String get walletCancelTest =>
      'Reserva de teste: ninguém pagou, então nenhum dinheiro se move.';

  @override
  String get walletCancelKeep => 'Manter reserva';

  @override
  String get walletCancelled => 'Reserva cancelada.';

  @override
  String walletCancelledNote(String amount) {
    return 'Cancelada com a companhia. Reembolso: $amount';
  }

  @override
  String get walletStatusCancelled => 'Cancelada';

  @override
  String walletCancelledBanner(String date) {
    return 'Cancelada com a companhia em $date.';
  }

  @override
  String get walletCancelNotYours =>
      'Esta reserva foi feita em outro telefone. Cancele com a companhia usando o código.';

  @override
  String get walletCancelRefused =>
      'A companhia não pode cancelar aqui. Fale com a companhia usando o código.';

  @override
  String get walletCancelExpired =>
      'Essas condições expiraram. Peça as condições atuais de novo.';

  @override
  String get walletCancelOffline =>
      'Sem resposta da companhia. Nada foi cancelado; tente de novo.';

  @override
  String get walletCancelUnconfirmed =>
      'A resposta se perdeu no caminho. Confira seu e-mail antes de tentar de novo: a reserva pode estar cancelada.';

  @override
  String get walletCancelLimit =>
      'Este telefone perguntou vezes demais hoje. Tente amanhã.';

  @override
  String get walletCancelOff =>
      'Cancelar no TravelBuddy não está disponível agora. Fale com a companhia usando o código.';

  @override
  String get checkInTitle => 'Check-in de segurança';

  @override
  String get checkInSubtitle =>
      'Se você não fizer check-in a tempo, alguém de confiança recebe um e-mail';

  @override
  String get checkInIntro =>
      'Vai sair sozinho? Escolha um horário. Se pouco depois você não tiver feito check-in, seu contato recebe um e-mail com seu plano e, se quiser, onde você estava. O servidor do TravelBuddy envia, então funciona mesmo com o celular desligado ou perdido.';

  @override
  String get checkInOff =>
      'Os alertas de check-in ainda não estão ativados. Quando estiverem, você poderá configurar um aqui.';

  @override
  String get checkInWho => 'Quem é avisado';

  @override
  String get checkInYourName => 'Seu nome, como a pessoa conhece você';

  @override
  String get checkInContactName => 'Nome da pessoa';

  @override
  String get checkInContactEmail => 'E-mail da pessoa';

  @override
  String get checkInNameInvalid => 'Use só letras.';

  @override
  String get checkInEmailInvalid => 'Digite um endereço de e-mail.';

  @override
  String get checkInAsk => 'Pedir confirmação';

  @override
  String checkInAsked(String contact) {
    return 'Enviamos um link para $contact. Você pode começar quando a pessoa tocar em Confirmar.';
  }

  @override
  String get checkInRecheck => 'Verificar de novo';

  @override
  String checkInConfirmed(String contact) {
    return '$contact confirmou o endereço.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact parou de receber e-mails do TravelBuddy. Escolha outra pessoa.';
  }

  @override
  String get checkInWhen => 'Quando você fará check-in?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours h';
  }

  @override
  String get checkInPickTime => 'Escolher horário';

  @override
  String checkInDueText(String time) {
    return 'Faça check-in até $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Escolha um horário entre 5 minutos e 24 horas a partir de agora.';

  @override
  String get checkInGrace => 'Enviar e-mail depois de';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'Se você não tiver feito check-in $minutes minutos depois desse horário, $contact recebe um e-mail.';
  }

  @override
  String get checkInPlan => 'Seu plano (opcional)';

  @override
  String get checkInPlanHint => 'Aonde você vai e como vai voltar';

  @override
  String get checkInShare => 'Incluir onde estou';

  @override
  String get checkInShareText =>
      'Enviado só se você perder o check-in: sua última posição conhecida, com horário e precisão.';

  @override
  String get checkInStart => 'Iniciar check-in';

  @override
  String get checkInChannels => 'Como a pessoa é avisada';

  @override
  String checkInChannelEmail(String contact) {
    return 'E-mail para $contact';
  }

  @override
  String get checkInChannelEmailAny => 'E-mail';

  @override
  String get checkInChannelSms => 'Mensagem de texto (SMS)';

  @override
  String get checkInChannelApp => 'Notificação no app TravelBuddy da pessoa';

  @override
  String get checkInReady => 'Pronto';

  @override
  String get checkInNotAvailable => 'Ainda não disponível';

  @override
  String checkInSentAt(String time) {
    return 'Enviado às $time';
  }

  @override
  String get checkInNotSent => 'Não foi possível enviar';

  @override
  String get checkInBy => 'Faça check-in até';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'Faltam $hours h $minutes min';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'Faltam $minutes min';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Se você não fizer check-in, $contact recebe um e-mail às $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'Seu horário de check-in passou. Faça agora, ou $contact recebe um e-mail às $time.';
  }

  @override
  String get checkInSafe => 'Estou bem: encerrar';

  @override
  String get checkInExtend => 'Mais 30 minutos';

  @override
  String get checkInEnded => 'Check-in encerrado. Nada foi enviado.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Check-in encerrado. Avise $contact que você está bem.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'Você perdeu o check-in. $contact recebeu um e-mail às $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'Você perdeu o check-in, mas o e-mail para $contact não pôde ser enviado. Se precisar de ajuda, ligue para o número de emergência local.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'O servidor teve notícias deste celular pela última vez às $time.';
  }

  @override
  String get checkInReminders =>
      'Este celular vai lembrar você antes do horário.';

  @override
  String get checkInRemindersOff =>
      'As notificações estão desativadas, então este celular não vai lembrar você. Fique de olho no horário.';

  @override
  String get checkInNoLocation =>
      'Não foi possível ler sua localização, então ela não foi incluída.';

  @override
  String get checkInReminderTitle => 'Hora do check-in';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Faça check-in até $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Abra o TravelBuddy e toque em Estou bem, ou $contact recebe um e-mail às $time.';
  }

  @override
  String get checkInChannelName => 'Lembretes de check-in';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact ainda não confirmou. Peça para abrir o e-mail e tocar em Confirmar.';
  }

  @override
  String get checkInTroubleGone =>
      'O servidor não tem mais este check-in. Ele foi encerrado.';

  @override
  String get checkInTroubleLimit =>
      'Este celular atingiu o limite de hoje. Tente amanhã.';

  @override
  String get checkInTroubleOffline =>
      'Sem conexão. Nada mudou: tente quando estiver on-line.';

  @override
  String get checkInTroubleBusy =>
      'O servidor está ocupado. Nada mudou: tente daqui a pouco.';

  @override
  String get checkInTroubleRejected => 'Não funcionou. Nada mudou.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Seu check-in será encerrado antes: $contact não receberá e-mail.';
  }

  @override
  String get privacyCheckIn =>
      'Check-in: enquanto um estiver ativo, seu nome, o nome e o e-mail do seu contato, seu plano e, se quiser, sua localização vão para o servidor do TravelBuddy. Se você perder o check-in, seu contato recebe isso em um e-mail. O servidor apaga o check-in quando termina (um perdido, um dia depois) e esquece o endereço do contato após um ano sem uso, ou na hora se ele parar os e-mails.';

  @override
  String get convContinueTitle => 'Continuar de onde parou';

  @override
  String convContinueLast(String said) {
    return 'Últimas palavras: “$said”';
  }

  @override
  String get convContinue => 'Continuar a conversa';

  @override
  String get convStartNew => 'Começar uma nova conversa';

  @override
  String get convContinueNote =>
      'Uma conversa pode ser continuada até 2 horas depois de terminar. Continuar conta como uma das conversas de hoje.';

  @override
  String get convNotContinued =>
      'Não foi possível continuar a conversa anterior. Comece uma nova.';

  @override
  String get stepperLess => 'remover um';

  @override
  String get stepperMore => 'adicionar um';

  @override
  String get tripShareRow => 'Partilhar com companheiros de viagem';

  @override
  String get tripShareRowNote =>
      'Eles veem a viagem nos telemóveis deles e também podem alterá-la';

  @override
  String tripSharedWith(String names) {
    return 'Partilhada com $names';
  }

  @override
  String get tripJoin => 'Entrar numa viagem partilhada';

  @override
  String get groupTitle => 'Partilhar esta viagem';

  @override
  String get groupIntro =>
      'As pessoas que convidar veem esta viagem nos telemóveis delas e também podem alterá-la. As alterações chegam a todos quando os telemóveis estão online.';

  @override
  String get groupWhatShared => 'O que é partilhado';

  @override
  String get groupShared =>
      'O título, o local e as datas da viagem, o plano e o orçamento, os nomes dos viajantes e as despesas partilhadas.';

  @override
  String get groupNotShared =>
      'Nunca partilhados: a sua carteira, medicamentos, fichas das crianças, avisos de chegada e conversas com a Lina.';

  @override
  String get groupKeptBefore =>
      'A cópia partilhada fica no servidor da TravelBuddy até 30 dias depois do fim da viagem (um ano para uma viagem sem datas), ou até todos deixarem de partilhar.';

  @override
  String groupKept(String date) {
    return 'A cópia partilhada é apagada do servidor da TravelBuddy em $date, ou assim que todos deixarem de partilhar.';
  }

  @override
  String get groupYourName => 'O seu nome, tal como os outros o vão ver';

  @override
  String get groupNameInvalid =>
      'Use de 1 a 40 letras, números, espaços, pontos ou hífenes.';

  @override
  String get groupShareButton => 'Partilhar esta viagem';

  @override
  String get groupInvite => 'Convite';

  @override
  String groupInviteNote(String date) {
    return 'Envie-o só às pessoas que está a convidar: quem o tiver pode entrar até $date.';
  }

  @override
  String get groupInviteSend => 'Enviar o convite';

  @override
  String get groupInviteCopy => 'Copiar';

  @override
  String get groupInviteCopied => 'Convite copiado';

  @override
  String get groupInviteNew => 'Criar um novo convite';

  @override
  String get groupInviteNewNote => 'O convite anterior deixa de funcionar.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Entra na minha viagem “$trip” na TravelBuddy: no separador Viagem escolhe “Entrar numa viagem partilhada” e cola este convite: $code';
  }

  @override
  String get groupMembers => 'Partilham esta viagem';

  @override
  String groupMe(String name) {
    return '$name (você)';
  }

  @override
  String groupLeft(String names) {
    return 'Deixaram de partilhar: $names';
  }

  @override
  String get groupSyncNow => 'Sincronizar agora';

  @override
  String groupUpToDate(String time) {
    return 'Atualizado · sincronizado às $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alterações por enviar',
      one: '1 alteração por enviar',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Sem ligação. As suas alterações ficam neste telemóvel e são enviadas quando voltar a estar online.';

  @override
  String groupLastChange(String who, String time) {
    return 'Última alteração: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Alterado em dois telemóveis';

  @override
  String groupConflictBody(String who) {
    return 'Também alterado por: $who. Escolha a versão que fica para todos.';
  }

  @override
  String get groupPartTrip => 'Título, local e datas';

  @override
  String get groupPartPlan => 'Plano';

  @override
  String get groupPartBudget => 'Orçamento';

  @override
  String get groupPartCosts => 'Moeda das despesas';

  @override
  String get groupPartTraveler => 'Viajante';

  @override
  String get groupPartExpense => 'Despesa';

  @override
  String groupMine(String value) {
    return 'A minha: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'A outra: $value';
  }

  @override
  String get groupDeleted => 'apagado';

  @override
  String get groupKeepMine => 'Manter a minha';

  @override
  String get groupUseTheirs => 'Usar a outra';

  @override
  String get groupLeave => 'Deixar de partilhar neste telemóvel';

  @override
  String get groupLeaveTitle => 'Deixar de partilhar esta viagem?';

  @override
  String get groupLeaveBody =>
      'Deixa de receber as alterações dos outros, e eles deixam de receber as suas. A viagem fica neste telemóvel tal como está agora.';

  @override
  String get groupLeaveYes => 'Deixar de partilhar';

  @override
  String get groupGone =>
      'Esta viagem já não está partilhada: todos os outros deixaram de partilhar, ou a cópia partilhada foi apagada depois da viagem. A sua cópia fica neste telemóvel.';

  @override
  String get groupOff =>
      'Partilhar viagens não está disponível neste momento. As viagens já partilhadas continuam a sincronizar.';

  @override
  String get groupBusy =>
      'O servidor da TravelBuddy está ocupado. Tente novamente dentro de um minuto.';

  @override
  String get groupLimit =>
      'Este telemóvel já partilhou ou entrou em todas as viagens que pode hoje. Tente novamente amanhã.';

  @override
  String get groupInviteInvalid =>
      'Este convite não funciona. Pode estar mal escrito, ter sido substituído por um mais recente ou ter mais de 7 dias. Peça um novo.';

  @override
  String get groupFull =>
      'Esta viagem já é partilhada por 12 pessoas, o máximo para uma viagem partilhada.';

  @override
  String get groupTooLarge =>
      'Esta viagem é demasiado grande para partilhar: o plano ou a lista de despesas é muito longo.';

  @override
  String get groupFailed => 'Não funcionou. Tente novamente.';

  @override
  String get groupJoinIntro =>
      'Cole o convite que um companheiro de viagem lhe enviou. A viagem aparece então no seu telemóvel e as alterações chegam a todos.';

  @override
  String get groupJoinCode => 'Convite';

  @override
  String get groupJoinButton => 'Entrar na viagem';

  @override
  String get groupJoinBadCode =>
      'Isto não é um convite da TravelBuddy. Começa por TB1-.';

  @override
  String groupJoined(String trip) {
    return 'Entrou em “$trip”.';
  }

  @override
  String get privacySharedTrips =>
      'Viagens partilhadas: o título, o local, as datas, o plano, o orçamento, os nomes dos viajantes e as despesas de uma viagem partilhada, e os nomes das pessoas que a partilham, ficam no servidor da TravelBuddy até 30 dias depois do fim da viagem (um ano para uma viagem sem datas), ou até todos deixarem de partilhar.';

  @override
  String get groupWhereTitle => 'Onde está cada um';

  @override
  String get groupWhereRowNote =>
      'Mostrem uns aos outros onde estão e combinem um ponto de encontro';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pessoas estão mostrando onde estão',
      one: '1 pessoa está mostrando onde está',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Ponto de encontro';

  @override
  String get groupPointNone =>
      'Ainda não há ponto de encontro. Defina um onde você está, para que todos o encontrem.';

  @override
  String get groupPointSetHere => 'Definir um ponto de encontro aqui';

  @override
  String get groupPointMoveHere => 'Mudar para aqui';

  @override
  String get groupPointClear => 'Apagar o ponto de encontro';

  @override
  String groupPointAt(String time) {
    return 'Encontro às $time';
  }

  @override
  String get groupPointNoTime => 'Sem horário combinado';

  @override
  String groupPointBy(String name, String time) {
    return 'Definido por $name às $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Definido por você às $time';
  }

  @override
  String get groupPointWalk => 'Ir a pé';

  @override
  String get groupPointDialogTitle => 'Um ponto de encontro onde você está';

  @override
  String get groupPointHereNote =>
      'O ponto é onde você está agora. Todos que compartilham esta viagem vão vê-lo.';

  @override
  String get groupPointLabel => 'Como chamá-lo';

  @override
  String get groupPointLabelHint => 'Por exemplo: o portão leste do mercado';

  @override
  String get groupPointLabelInvalid => 'Dê a ele um nome de até 80 caracteres.';

  @override
  String get groupPointTime => 'Horário do encontro (opcional)';

  @override
  String get groupPointPickTime => 'Escolher um horário';

  @override
  String get groupPointRemoveTime => 'Tirar o horário';

  @override
  String get groupPointSave => 'Definir o ponto de encontro';

  @override
  String get groupEveryone => 'Todos';

  @override
  String groupWalkToPoint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Cerca de $minutes min a pé até o ponto de encontro',
      one: 'Cerca de 1 min a pé até o ponto de encontro',
    );
    return '$_temp0';
  }

  @override
  String groupWalkFromYou(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Cerca de $minutes min a pé de você',
      one: 'Cerca de 1 min a pé de você',
    );
    return '$_temp0';
  }

  @override
  String groupAway(String distance) {
    return 'A $distance';
  }

  @override
  String get groupUpdatedNow => 'Atualizado agora';

  @override
  String groupUpdatedAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Atualizado há $minutes min',
      one: 'Atualizado há 1 min',
    );
    return '$_temp0';
  }

  @override
  String groupLastSeen(String time) {
    return 'Visto pela última vez às $time';
  }

  @override
  String get groupNotShowing => 'Não está mostrando onde está';

  @override
  String get groupYouNotShowing => 'Você não está mostrando onde está';

  @override
  String groupOnMap(String name) {
    return 'Ver $name no mapa';
  }

  @override
  String get groupWalkNote =>
      'Os tempos a pé são estimativas pela distância em linha reta. O app de mapas mostra o caminho real.';

  @override
  String get groupYourLocation => 'Sua localização';

  @override
  String get groupShowIntro =>
      'Mostre aos outros onde você está, pelo tempo que escolher. Só é enviada enquanto o TravelBuddy está aberto no seu celular, e para sozinha.';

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
  String get groupShowButton => 'Mostrar onde estou';

  @override
  String groupShowingUntil(String time) {
    return 'Os outros podem ver onde você está até as $time.';
  }

  @override
  String get groupShowingNote =>
      'Enviada enquanto o TravelBuddy está aberto. Fechado, os outros veem quando você foi visto pela última vez.';

  @override
  String get groupStopShowing => 'Parar de mostrar onde estou';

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
      'Onde você está, só enquanto você mostra a uma viagem compartilhada: sua posição vai para o servidor do TravelBuddy para as pessoas que compartilham essa viagem, e é apagada quando termina o tempo escolhido, quando você para ou quando sai da viagem. Um ponto de encontro é apagado 3 horas depois do horário (um dia se não tiver).';

  @override
  String get voteTitle => 'Decisões do grupo';

  @override
  String get voteRowNote =>
      'Pergunte ao grupo e cada um vota no próprio telefone';

  @override
  String get voteNone =>
      'Ainda não há pergunta para o grupo. Faça uma e cada um vota no próprio telefone.';

  @override
  String get voteAsk => 'Perguntar ao grupo';

  @override
  String get voteAskNew => 'Perguntar outra coisa';

  @override
  String voteAskedBy(String name) {
    return 'Pergunta de $name';
  }

  @override
  String get voteAskedByYou => 'Pergunta sua';

  @override
  String voteClosesAt(String time) {
    return 'A votação fecha às $time';
  }

  @override
  String get voteOpenUntilCounted => 'Aberta até alguém contar os votos';

  @override
  String voteCountedBy(String name, String time) {
    return 'Contada por $name às $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Fechada às $time';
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
  String get voteNoVotes => 'Ninguém votou';

  @override
  String voteProgress(int voted, int total) {
    return 'Votos: $voted de $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Ainda falta votar: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votos',
      one: '1 voto',
      zero: 'Sem votos',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Fora da contagem · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Seu voto';

  @override
  String get voteWithdraw => 'Retirar meu voto';

  @override
  String get voteCount => 'Contar os votos agora';

  @override
  String get voteNeedsTitle => 'Necessidades para as escolhas do grupo';

  @override
  String get voteNeedsNote =>
      'As pessoas com quem você compartilha esta viagem as veem. Uma opção marcada como inadequada para elas fica fora da contagem.';

  @override
  String get needStepFree => 'Acesso sem degraus';

  @override
  String get needVegetarian => 'Vegetariano';

  @override
  String get needVegan => 'Vegano';

  @override
  String get needHalal => 'Halal';

  @override
  String get needGlutenFree => 'Sem glúten';

  @override
  String get voteChanged =>
      'A votação mudou enquanto você a via. Esta é a mais recente.';

  @override
  String get voteStillOpen =>
      'A pergunta de outra pessoa ainda está aberta. Conte-a primeiro ou espere até que feche.';

  @override
  String get voteNewTitle => 'Perguntar ao grupo';

  @override
  String get voteNewQuestion => 'Pergunta';

  @override
  String get voteNewQuestionHint => 'Por exemplo: onde vamos jantar hoje?';

  @override
  String get voteNewOptions => 'Opções';

  @override
  String voteNewOption(int n) {
    return 'Opção $n';
  }

  @override
  String get voteNewRemove => 'Remover esta opção';

  @override
  String get voteNewDoesNotSuit => 'Não serve para:';

  @override
  String get voteNewNeedQuestion => 'Escreva a pergunta, até 120 caracteres.';

  @override
  String get voteNewNeedOptions =>
      'Escreva pelo menos duas opções diferentes, até 80 caracteres cada.';

  @override
  String get voteNewAdd => 'Adicionar uma opção';

  @override
  String get voteNewOpenFor => 'A votação fecha';

  @override
  String get voteForCounted => 'Ao contar';

  @override
  String voteForMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Em $minutes minutos',
      one: 'Em 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String voteForHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Em $hours horas',
      one: 'Em 1 hora',
    );
    return '$_temp0';
  }

  @override
  String get voteNewSend => 'Enviar ao grupo';

  @override
  String get privacyGroupVote =>
      'Seus votos e suas necessidades para as escolhas do grupo, só numa viagem compartilhada: vão para o servidor do TravelBuddy para as pessoas que compartilham essa viagem. Uma votação é apagada um dia depois de contada; suas necessidades, quando você as muda, quando sai da viagem ou junto com a viagem.';

  @override
  String get tapAskGroup => 'Pedir ao grupo para votar';

  @override
  String get arrivalTitle => 'Chegada';

  @override
  String get arrivalRowNote =>
      'Sua primeira noite, números de emergência, dinheiro. Funciona offline.';

  @override
  String arrivalIn(String country) {
    return 'Chegada: $country';
  }

  @override
  String get arrivalSaved =>
      'Tudo aqui está salvo no seu telefone e funciona sem conexão.';

  @override
  String get arrivalStayTitle => 'Sua primeira noite';

  @override
  String get arrivalStayNone =>
      'Ainda não há na Carteira uma reserva para a primeira noite. Adicione-a antes de viajar e ela estará aqui quando você pousar.';

  @override
  String get arrivalStayAdd => 'Adicionar uma reserva à Carteira';

  @override
  String get arrivalDirections => 'Rotas no seu app de mapas';

  @override
  String arrivalFaresNone(String country) {
    return 'As tarifas habituais de táxi e transporte público em $country ainda não foram verificadas, por isso não são mostradas.';
  }

  @override
  String get arrivalEmergencyTitle => 'Números de emergência';

  @override
  String get arrivalMoneyTitle => 'Dinheiro e telefone';

  @override
  String get arrivalCurrency => 'Moeda local';

  @override
  String get arrivalCallingCode => 'Código de discagem do país';

  @override
  String arrivalFacts(String date) {
    return 'Moeda e código de fontes públicas, em $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Onde conseguir dinheiro e um chip SIM ou eSIM em $country ainda não foi verificado.';
  }

  @override
  String get arrivalScamsTitle => 'Golpes e costumes';

  @override
  String arrivalScamsNone(String country) {
    return 'Os golpes comuns e os costumes locais em $country ainda não foram revisados, por isso nada é mostrado em vez de suposto.';
  }

  @override
  String get arrivalNoCountry =>
      'O TravelBuddy ainda não conhece o país desta viagem, então não há informações de chegada.';

  @override
  String get sosTitle => 'Ajuda rápida';

  @override
  String get sosSetupTitle => 'SOS discreto';

  @override
  String get sosHelpNote =>
      'Um jeito escondido de compartilhar onde você está, uma chamada falsa, números de emergência';

  @override
  String get sosIntro =>
      'Para quando você não pode ligar abertamente. A ajuda rápida compartilha onde você está com seu contato de segurança por um tempo limitado, pode mostrar uma chamada recebida falsa para ajudar você a sair e deixa os números de emergência a um toque. Ela não faz som e nunca liga para ninguém sozinha.';

  @override
  String get sosHowTitle => 'Como abrir a ajuda rápida';

  @override
  String get sosHowIcon =>
      'Toque e segure o ícone do TravelBuddy na tela inicial e escolha Ajuda rápida';

  @override
  String get sosHowHelp => 'Ou toque e segure Ajuda na parte de baixo do app';

  @override
  String get sosWhoTitle => 'Quem é avisado';

  @override
  String get sosNoContactSetup =>
      'Ainda não há contato de segurança. Adicione um: ele confirma o e-mail uma vez e depois recebe um link para sua localização se você usar a ajuda rápida.';

  @override
  String get sosSetUp => 'Adicionar um contato de segurança';

  @override
  String get sosShareOffSetup =>
      'O compartilhamento por e-mail ainda não está ativado. Enquanto isso, a ajuda rápida oferece enviar sua localização por mensagem.';

  @override
  String get sosShareFor => 'Compartilhar minha localização por';

  @override
  String sosMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get sosCallerTitle => 'Chamada falsa de';

  @override
  String get sosCallerDefault => 'Casa';

  @override
  String get sosCallerHint => 'O nome que a chamada falsa mostra';

  @override
  String get sosTryCall => 'Testar a chamada falsa';

  @override
  String get sosTry => 'Testar a ajuda rápida (nada é enviado)';

  @override
  String get sosFakeCall => 'Chamada recebida falsa';

  @override
  String get sosNeverDials =>
      'Nada aqui liga para ninguém sozinho, e a página não faz som.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Compartilhando sua localização com $name em $seconds s';
  }

  @override
  String get sosCancel => 'Cancelar';

  @override
  String get sosCancelled => 'Cancelado. Nada foi enviado.';

  @override
  String get sosStarting => 'Compartilhando sua localização…';

  @override
  String sosSharing(String name, String time) {
    return 'Sua localização está compartilhada com $name até $time';
  }

  @override
  String sosSent(String name, String time) {
    return '$name recebeu um link por e-mail às $time.';
  }

  @override
  String sosNotSent(String name) {
    return 'Não foi possível enviar o e-mail para $name. Envie sua localização por mensagem também.';
  }

  @override
  String get sosStop => 'Parar de compartilhar';

  @override
  String get sosEnded => 'Compartilhamento encerrado. Nada mais é enviado.';

  @override
  String get sosQueued =>
      'Sem conexão. Sua localização será compartilhada assim que houver, enquanto o TravelBuddy estiver aberto.';

  @override
  String get sosNoContact =>
      'Nenhum contato de segurança configurado, então sua localização não pode ser compartilhada por e-mail.';

  @override
  String sosNotConfirmed(String name) {
    return '$name ainda não confirmou o e-mail, então nada pode ser enviado.';
  }

  @override
  String get sosShareOff =>
      'O compartilhamento por e-mail ainda não está ativado.';

  @override
  String get sosShareFailed => 'O compartilhamento não funcionou desta vez.';

  @override
  String get sosMessageNote =>
      'Você pode enviar sua localização pelo seu app de mensagens.';

  @override
  String get sosSendMessage => 'Enviar minha localização por mensagem';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'Preciso de ajuda. Estou aqui: $link (às $time, com precisão de cerca de $meters m).';
  }

  @override
  String get sosMessageNoPlace =>
      'Preciso de ajuda. Meu telefone não conseguiu saber onde estou.';

  @override
  String get sosTrialNote =>
      'Um ensaio: nada é enviado a ninguém. É assim que a ajuda rápida aparece.';

  @override
  String get fakeIncoming => 'Chamada recebida';

  @override
  String get fakeAccept => 'Atender';

  @override
  String get fakeDecline => 'Recusar';

  @override
  String get fakeEnd => 'Encerrar';

  @override
  String get privacySos =>
      'A ajuda rápida, só quando você usa: sua posição vai para o servidor do TravelBuddy e seu contato de segurança recebe um e-mail com um link para ela, atualizada enquanto o app está aberto, até o horário escolhido. Depois, é apagada.';
}
