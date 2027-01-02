// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => '가이드는 사람이 아니라 AI 동반자입니다.';

  @override
  String get translationNotice => '이 언어는 AI가 번역했으며 아직 원어민의 검토를 거치지 않았습니다.';

  @override
  String get navCompanion => '가이드';

  @override
  String get navTrip => '여행';

  @override
  String get navWallet => '지갑';

  @override
  String get navHelp => '도움';

  @override
  String get navMore => '더보기';

  @override
  String get screenWelcome => '환영합니다';

  @override
  String get screenCompanion => '가이드';

  @override
  String get screenTripAndMap => '여행과 지도';

  @override
  String get screenInterpreter => '통역';

  @override
  String get screenWalletAndScan => '지갑과 스캔';

  @override
  String get screenHelpAndReminders => '도움과 알림';

  @override
  String get screenPassAndOffers => '패스와 혜택';

  @override
  String get screenSettings => '설정';

  @override
  String get purposeCompanion =>
      '대화하고, 통역하고, 스캔하거나 도움을 요청하세요. 진행 중인 여행이 항상 보입니다.';

  @override
  String get purposeTrip => '여행 일정, 경로, 그리고 다음에 할 일.';

  @override
  String get purposeInterpreter => '상대방의 언어로 대화하세요. 양쪽의 말이 모두 화면에 표시됩니다.';

  @override
  String get purposeWallet => '티켓과 패스를 원본 그대로 보관하고 오프라인에서도 사용할 수 있습니다.';

  @override
  String get purposeHelp => '인터넷이나 패스 없이도 이용할 수 있는 긴급 번호와 도움.';

  @override
  String get purposePass => '여행 패스, 사용량, 그리고 원하면 볼 수 있는 혜택.';

  @override
  String get comingLater => '이 기능은 이후 테스트 빌드에서 제공됩니다.';

  @override
  String get helpFindNumbers => '모든 국가의 긴급 번호';

  @override
  String get coverageTitle => 'TravelBuddy를 쓸 수 있는 곳';

  @override
  String get coverageSubtitle => '모든 국가와 지역, 그리고 지원 상태';

  @override
  String get coverageSearchHint => '국가 또는 지역 검색';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '국가 및 지역 $countriesString곳, 언어 $languagesString개. $date 기준 데이터.';
  }

  @override
  String get coverageLoadError => '지원 범위 데이터를 읽을 수 없습니다.';

  @override
  String get layerAvailable => '이용 가능, 미검토';

  @override
  String get layerReviewed => '현지어 사용자가 검토함';

  @override
  String get layerVerified => '실제 여행에서 확인됨';

  @override
  String get chipAvailable => '이용 가능';

  @override
  String get chipReviewed => '검토됨';

  @override
  String get chipVerified => '확인됨';

  @override
  String get layerAvailableExplain =>
      '이곳에서는 공개 데이터와 AI로 작동합니다. 아직 이 장소에 대해 확인한 사람은 없습니다.';

  @override
  String get layerReviewedExplain => '현지 언어 사용자가 긴급, 구매, 안전 관련 정보를 확인했습니다.';

  @override
  String get layerVerifiedExplain =>
      '실제 여행자가 이곳에서 TravelBuddy를 사용했고 핵심 기능이 제대로 작동했습니다.';

  @override
  String get fieldRegion => '지역';

  @override
  String get fieldCapital => '수도';

  @override
  String get fieldCallingCode => '국가 번호';

  @override
  String get fieldCurrency => '통화';

  @override
  String get fieldLanguages => '공용어';

  @override
  String get fieldTimeZones => '시간대';

  @override
  String get emergencyTitle => '긴급 번호';

  @override
  String get emergencyAllServices => '모든 긴급 서비스';

  @override
  String get emergencyPolice => '경찰';

  @override
  String get emergencyAmbulance => '구급차';

  @override
  String get emergencyFire => '소방';

  @override
  String get emergencyNotes => '참고';

  @override
  String get emergencyUnknown =>
      '이 지역의 번호는 알려지지 않았습니다. 필요해지기 전에 현지에서 물어보거나 통신사에 확인하세요.';

  @override
  String get emergencyReviewed => '공식 출처와 대조했습니다.';

  @override
  String emergencyUnreviewed(String date) {
    return '$date에 공개 출처에서 가져왔으며 아직 현지어 사용자가 확인하지 않았습니다.';
  }

  @override
  String emergencyCall(String number) {
    return '$number에 전화';
  }

  @override
  String get availabilityTitle => '제공 여부';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => '대중교통 경로';

  @override
  String get valueUnknown => '알 수 없음';

  @override
  String get valueYes => '예';

  @override
  String get valueNo => '아니요';

  @override
  String get valueNone => '없음';

  @override
  String get valuePartial => '일부';

  @override
  String get valueLimited => '제한적';

  @override
  String get settingsLanguage => '앱 언어';

  @override
  String get settingsLanguageSystem => '휴대폰과 동일';

  @override
  String get settingsTheme => '화면 모드';

  @override
  String get themeSystem => '휴대폰과 동일';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get settingsTextSize => '글자 크기';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => '동작 줄이기';

  @override
  String get settingsReduceMotionHint => '애니메이션이 줄어들고 가이드의 얼굴이 움직이지 않습니다.';

  @override
  String get settingsAbout => '앱 정보 및 데이터 출처';

  @override
  String aboutVersion(String version) {
    return '버전 $version';
  }

  @override
  String get aboutData =>
      '국가 데이터는 mledoze/countries(Open Database License)를 수정하여 사용했습니다. 긴급 번호는 Wikipedia(CC BY-SA 4.0)를 수정하여 사용했습니다. 시간대는 IANA Time Zone Database에서 가져왔습니다.';

  @override
  String get aboutLicences => '오픈소스 라이선스';

  @override
  String get welcomeHeadline => '어디로 여행하든 곁에 있는 현지 친구';

  @override
  String get welcomeStart => '여행 시작하기';

  @override
  String get welcomeLater => '먼저 둘러보기';

  @override
  String get tripEmptyTitle => '아직 여행이 없습니다';

  @override
  String get tripEmptyBody => '어디로 가는지 TravelBuddy에 알려 주세요. 위치 정보는 필요하지 않습니다.';

  @override
  String get tripNew => '새 여행';

  @override
  String get tripEdit => '여행 편집';

  @override
  String get tripDestination => '목적지';

  @override
  String get tripDestinationPick => '국가 또는 지역 선택';

  @override
  String get tripPlace => '처음 머무를 곳';

  @override
  String get tripPlaceHint => '도시, 지역 또는 주소 (예: 아사쿠사)';

  @override
  String get tripDates => '여행 날짜';

  @override
  String get tripDatesNotSet => '날짜 미정';

  @override
  String tripDatesRange(String start, String end) {
    return '$start~$end';
  }

  @override
  String get tripChooseDates => '날짜 선택';

  @override
  String get tripClearDates => '날짜 지우기';

  @override
  String get tripTravelers => '함께 여행하는 사람';

  @override
  String get tripReplyLanguage => '가이드가 사용하는 언어';

  @override
  String get tripLocalLanguage => '현지인과 통역할 언어';

  @override
  String get languageSameAsApp => '앱과 동일';

  @override
  String get tripSave => '여행 저장';

  @override
  String get tripDelete => '여행 삭제';

  @override
  String tripDeleteConfirm(String title) {
    return '$title을(를) 삭제할까요? 여행자 정보는 유지됩니다.';
  }

  @override
  String get actionCancel => '취소';

  @override
  String get actionDelete => '삭제';

  @override
  String get actionSave => '저장';

  @override
  String get tripActive => '진행 중인 여행';

  @override
  String get tripMakeActive => '진행 중인 여행으로 설정';

  @override
  String get tripOtherTrips => '다른 여행';

  @override
  String get tripNeedsDestination => '먼저 목적지를 선택하세요.';

  @override
  String tripOverlapWarning(String title) {
    return '이 날짜는 $title과(와) 겹칩니다. 올바른 여행을 열었는지 확인하세요.';
  }

  @override
  String get tripDataRecovered =>
      '저장된 일부 여행을 읽을 수 없어 이 휴대폰에 따로 보관했습니다. 여행 목록을 확인하고 빠진 여행을 추가하세요.';

  @override
  String get travelerAdd => '여행자 추가';

  @override
  String get travelerName => '이름';

  @override
  String get travelerLabel => '라벨 (선택)';

  @override
  String get travelerLabelHint => '예: 엄마 또는 성';

  @override
  String travelerDuplicate(String name) {
    return '$name(이)라는 사람이 이미 저장되어 있습니다. 티켓이 섞이지 않도록 라벨을 추가하세요.';
  }

  @override
  String get travelerStepFree => '계단 없는 경로 필요';

  @override
  String get travelerYou => '나';

  @override
  String companionActiveTrip(String title) {
    return '진행 중인 여행: $title';
  }

  @override
  String get companionNoTrip => '진행 중인 여행이 없습니다. 여행 탭에서 선택하거나 시작하세요.';

  @override
  String get factLive => '실시간';

  @override
  String get factScheduled => '시간표';

  @override
  String get factCached => '마지막 확인값';

  @override
  String get factEstimated => '추정';

  @override
  String get factUnknown => '알 수 없음';

  @override
  String factCheckedAt(String time) {
    return '$time 확인';
  }

  @override
  String factSource(String name) {
    return '출처: $name';
  }

  @override
  String get factLiveUnavailable => '실시간 정보를 사용할 수 없음';

  @override
  String get medTitle => '복약 알림';

  @override
  String get medSubtitle => '나만의 일정대로 제때 알림, 오프라인에서도';

  @override
  String get medNotAdvice =>
      '알림은 입력한 일정을 따릅니다. TravelBuddy는 의학적 조언을 하지 않습니다. 일정을 바꾸기 전에 의사나 약사와 상의하세요.';

  @override
  String get medAdd => '복약 알림 추가';

  @override
  String get medEmpty => '아직 복약 알림이 없습니다.';

  @override
  String get medLabel => '약 이름 (포장에 적힌 그대로)';

  @override
  String get medInstructions => '의사나 약사의 지시';

  @override
  String get medInstructionsHint => '입력한 그대로 보관되며 앱이 바꾸지 않습니다';

  @override
  String get medTimes => '시간';

  @override
  String get medAddTime => '시간 추가';

  @override
  String get medZone => '이 시간들의 시간대';

  @override
  String get medZoneInvalid => '목록에서 시간대를 선택하세요.';

  @override
  String get medUsePhoneZone => '이 휴대폰의 시간대 사용';

  @override
  String get medNeedTime => '시간을 하나 이상 추가하세요.';

  @override
  String get medNeedLabel => '약 이름을 입력하세요.';

  @override
  String medSimilar(String label) {
    return '이미 저장된 $label과(와) 비슷합니다. 확정하기 전에 둘 다 확인하세요.';
  }

  @override
  String get medReplacement => '여행 중 다른 일정 사용';

  @override
  String get medReplacementHint => '의사나 약사가 이번 여행용 일정을 준 경우에만 사용하세요.';

  @override
  String get medReview => '확인 후 확정';

  @override
  String get medReviewIntro => '주의해서 다시 읽어 보세요. 확정한 후에만 알림이 시작됩니다.';

  @override
  String get medConfirm => '확정하고 알림 켜기';

  @override
  String get medChange => '변경';

  @override
  String get medDraft => '확정 안 됨: 알림 없음';

  @override
  String get medOn => '알림 켜짐';

  @override
  String get medTripScheduleActive => '여행 일정 사용 중';

  @override
  String get medToday => '지난 24시간과 앞으로 24시간';

  @override
  String medPreview(String time, String place) {
    return '$place에서는 $time입니다';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return '$place에서는 다음 날 $time입니다';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return '$place에서는 전날 $time입니다';
  }

  @override
  String get medStatusUpcoming => '예정';

  @override
  String get medStatusDue => '지금 복용';

  @override
  String get medStatusSnoozed => '다시 알림 대기';

  @override
  String get medStatusTaken => '복용함';

  @override
  String get medStatusDismissed => '닫음, 복용으로 표시하지 않음';

  @override
  String get medStatusMissed => '놓쳤습니다. 늦게 복용하기 전에 일정을 확인하거나 전문가에게 문의하세요.';

  @override
  String get medTaken => '복용함';

  @override
  String get medSnooze => '10분 후 다시 알림';

  @override
  String get medDismiss => '닫기';

  @override
  String get medShowNames => '알림에 약 이름 표시';

  @override
  String get medShowNamesHint => '끄면 잠금 화면에는 일과 시간이라는 안내만 표시됩니다.';

  @override
  String get medClockChange => '시간 변경으로 이동됨';

  @override
  String get medDelete => '알림 삭제';

  @override
  String medDeleteConfirm(String label) {
    return '$label과(와) 기록을 삭제할까요?';
  }

  @override
  String get notifGenericTitle => '일과 알림';

  @override
  String get notifGenericBody => '일과 시간입니다.';

  @override
  String notifNamedTitle(String label) {
    return '$label 복용 시간';
  }

  @override
  String get medDeliveryOff =>
      'TravelBuddy 알림이 꺼져 있어 알림은 앱 안에서만 표시됩니다. 휴대폰 설정에서 허용할 수 있습니다.';

  @override
  String get medDeliveryLate =>
      '이 휴대폰에서는 알림이 몇 분 늦게 올 수 있습니다. 제시간에 받으려면 휴대폰 설정에서 TravelBuddy의 알람 및 리마인더를 허용하세요.';

  @override
  String get medDeliveryNotAsked => '일정을 확정하면 알림 전송 권한을 요청합니다.';

  @override
  String get medRecovered =>
      '저장된 복약 알림 일부를 읽을 수 없어 이 휴대폰에 따로 보관했습니다. 목록을 확인하고 빠진 알림을 추가하세요.';

  @override
  String get medNextDoses => '확정 후 다음 복용';

  @override
  String medLastTaken(String when) {
    return '마지막으로 복용 표시: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return '$when에 복용함으로 표시했습니다. 이 일정의 첫 복용 전에 의사나 약사의 계획을 확인하세요.';
  }

  @override
  String medScheduledUntil(String date) {
    return '휴대폰 알림이 $date까지 설정되어 있습니다. 그 전에 TravelBuddy를 열면 다음 알림이 설정됩니다.';
  }

  @override
  String get medConfirmedInAppOnly => '확정됨: 알림은 앱 안에서만 표시됩니다';

  @override
  String get setAsideDelete => '따로 보관한 사본 삭제';

  @override
  String get saveFailed => '저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get childCardLost => '길을 잃었어요. 도와주세요.';

  @override
  String childCardName(String name) {
    return '제 이름은 $name이에요.';
  }

  @override
  String childCardAge(String age) {
    return '나이: $age';
  }

  @override
  String childCardNotes(String notes) {
    return '알레르기 및 의료 메모: $notes';
  }

  @override
  String childCardCall(String phone) {
    return '부모님께 전화해 주세요: $phone';
  }

  @override
  String childCardStay(String stay) {
    return '저희 숙소: $stay';
  }

  @override
  String get childCardsTitle => '어린이 카드';

  @override
  String get childCardsSubtitle => '길 잃은 아이를 위한 현지 언어 카드입니다. 오프라인에서도 작동합니다.';

  @override
  String get childCardAdd => '아이 추가';

  @override
  String get childCardEditTitle => '어린이 카드';

  @override
  String get childCardFieldName => '아이 이름';

  @override
  String get childCardFieldAge => '나이(선택)';

  @override
  String get childCardFieldNotes => '알레르기 및 의료 메모(선택)';

  @override
  String get childCardFieldPhone => '보호자 전화번호';

  @override
  String get childCardFieldStay => '숙소(선택)';

  @override
  String get childCardPhotoTake => '사진 찍기';

  @override
  String get childCardPhotoChoose => '사진 선택';

  @override
  String get childCardPhotoRemove => '사진 삭제';

  @override
  String get childCardShare => '공유 또는 인쇄';

  @override
  String get childCardNoTrip => '이 카드를 현지 언어로도 보려면 활성 여행을 선택하세요.';

  @override
  String childCardNoLocal(String language) {
    return '이 카드는 아직 $language로 제공되지 않아 영어로 표시됩니다.';
  }

  @override
  String get childCardNeedName => '아이 이름을 입력하세요.';

  @override
  String get childCardNeedPhone => '연락할 전화번호를 입력하세요.';

  @override
  String get childCardAgeInvalid => '0~17 사이의 나이를 입력하세요.';

  @override
  String childCardDeleteConfirm(String name) {
    return '$name의 카드를 삭제할까요? 사진도 함께 삭제됩니다.';
  }

  @override
  String get childCardPrivacy =>
      '이 휴대폰에 저장됩니다. 직접 공유하지 않는 한 TravelBuddy는 어디에도 보내지 않지만, 휴대폰 자체 백업에는 포함될 수 있습니다.';

  @override
  String get childCardEmpty => '아직 어린이 카드가 없습니다.';

  @override
  String get childCardEdit => '카드 편집';

  @override
  String get childCardRecovered =>
      '저장된 일부 어린이 카드를 읽을 수 없어 이 휴대폰에 따로 보관했습니다. 목록을 확인하고 빠진 카드를 추가하세요.';

  @override
  String get childCardShareFailed => '카드를 공유하지 못했습니다. 다시 시도하세요.';

  @override
  String get childCardNoLocalKnown => '이 목적지의 현지 언어를 알 수 없어 카드가 영어로 표시됩니다.';

  @override
  String get navToday => '오늘';

  @override
  String get navTrips => '여행';

  @override
  String navTalk(String name) {
    return '$name 만나기';
  }

  @override
  String get aiGuideLabel => 'AI 가이드';

  @override
  String get todayNoTrip => '어디로 갈까요?';

  @override
  String get todayStartTrip => '여행 시작';

  @override
  String get todaySeeTrip => '내 여행 보기';

  @override
  String guideGreeting(String name) {
    return '안녕하세요! 저는 AI 가이드, $name입니다. 길 찾기, 사람들과의 대화, 안전한 여행을 도와드릴게요.';
  }

  @override
  String get guideHear => '가이드 목소리 듣기';

  @override
  String get guideStop => '정지';

  @override
  String get guidePreviewNote =>
      '미리 보기: AI 가이드의 얼굴과 휴대폰 자체 음성입니다. 대화 기능은 나중에 제공됩니다.';

  @override
  String get guideVoiceFallback => '휴대폰에 아직 이 언어의 음성이 없어 가이드가 영어로 말합니다.';

  @override
  String get todayPickTrip => '어떤 여행 중인가요?';

  @override
  String get todayChooseTrip => '여행 선택';

  @override
  String get guideNoVoice => '이 휴대폰에는 설치된 음성이 없어 가이드의 말은 자막으로만 표시됩니다.';

  @override
  String get childCardDeleteWaiting =>
      '사진을 아직 저장 중이어서 카드가 삭제되지 않았습니다. 잠시 후 다시 삭제를 눌러 주세요.';

  @override
  String linaAndYou(String name) {
    return '나와 $name';
  }

  @override
  String get linaAndYouHint => '이름, 나를 부르는 호칭, 기억하는 것';

  @override
  String get guideNotPerson => '사람이 아닌 AI 가이드예요';

  @override
  String get guideNameLabel => '이름';

  @override
  String guideNameHint(String name) {
    return '비워 두면 기본 이름($name)을 써요.';
  }

  @override
  String get callMeLabel => '나를 부르는 호칭';

  @override
  String get callMeNotSet => '설정 안 함';

  @override
  String get callMeHint => '이 휴대폰에 저장돼요. 휴대폰 자체 백업에 포함될 수 있어요.';

  @override
  String get toneLabel => '말투';

  @override
  String get toneFriendly => '친근하게';

  @override
  String get toneProfessional => '격식 있게';

  @override
  String get tonePlayful => '유쾌하게';

  @override
  String toneNote(String name) {
    return '대화가 가능해지면 $name의 말투에 반영돼요.';
  }

  @override
  String memoriesTitle(String name) {
    return '$name의 기억';
  }

  @override
  String memoriesPrivacy(String name) {
    return '이 휴대폰에 저장됩니다. 휴대폰 자체 백업에 포함될 수 있습니다. $name와(과) 대화하는 동안 도움이 될 때 읽으며, 대화와 함께 Google의 Gemini로 전송됩니다. 언제든지 삭제할 수 있습니다.';
  }

  @override
  String get memoriesEmpty => '아직 없어요. 알레르기나 좋아하는 음식처럼 기억해 줬으면 하는 것을 추가하세요.';

  @override
  String get memoryAdd => '추가하기';

  @override
  String get memoryAddHint => '예: 견과류 알레르기가 있어요';

  @override
  String get memoryForget => '잊기';

  @override
  String get memoriesForgetAll => '모두 잊기';

  @override
  String memoriesForgetAllConfirm(String name) {
    return '$name의 기억을 모두 지울까요? 되돌릴 수 없어요.';
  }

  @override
  String get memoryForgotten => '잊었어요';

  @override
  String get actionUndo => '되돌리기';

  @override
  String memoriesFull(String name) {
    return '$name의 기억은 최대 50개예요. 새로 추가하려면 하나를 지우세요.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return '안녕하세요, $you 님! 저는 AI 가이드, $name입니다. 길 찾기, 사람들과의 대화, 안전한 여행을 도와드릴게요.';
  }

  @override
  String guideRecovered(String name) {
    return '$name의 기억 일부를 읽을 수 없어 이 휴대폰에 따로 보관했어요. 목록을 확인하고 빠진 것을 추가하세요.';
  }

  @override
  String get undoChangedSince => '그 사이에 바뀌어서 되돌릴 수 없어요.';

  @override
  String helpEmergencyIn(String country) {
    return '$country 긴급 상황';
  }

  @override
  String get helpNoTrip =>
      '목적지가 있는 여행을 추가하면 그 나라의 긴급 번호가 여기에 표시돼요. 다른 나라 번호는 아래에서 한 번만 누르면 볼 수 있어요.';

  @override
  String get helpAllCountries => '모든 나라의 긴급 번호';

  @override
  String get helpDialerNote =>
      '버튼을 누르면 번호가 입력된 전화 앱이 열려요. 통화는 직접 누르세요. 오프라인에서도 작동해요.';

  @override
  String helpCannotCall(String number) {
    return '이 기기에서는 전화를 걸 수 없어요. 휴대폰으로 $number에 전화하세요.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return '다른 번호: $number';
  }

  @override
  String faceTestOpen(String name) {
    return '$name의 영상 얼굴 체험하기(테스트)';
  }

  @override
  String get faceTestTitle => '영상 얼굴(테스트)';

  @override
  String faceTestNote(String name, int minutes) {
    return '$name의 실시간 목소리로 말하는 사실적인 얼굴 테스트입니다. 인터넷을 사용하며, 한 세션은 최대 $minutes분입니다.';
  }

  @override
  String get faceTestStart => '시작';

  @override
  String faceTestSayHello(String name) {
    return '$name에게 인사해 달라고 하기';
  }

  @override
  String get faceTestHelloPrompt =>
      '짧은 한두 문장으로 따뜻하게 인사하고, 내 여행에서 무엇을 도와줄 수 있는지 알려 줘.';

  @override
  String get faceTestConnecting => '연결 중…';

  @override
  String get faceTestEnded => '세션이 끝났어요.';

  @override
  String get faceTestUnavailable => '지금은 영상 얼굴을 사용할 수 없어요. 나중에 다시 시도해 주세요.';

  @override
  String get faceTestLimit => '오늘의 영상 얼굴 세션을 모두 사용했어요. 내일 다시 시도해 주세요.';

  @override
  String get faceTestOffline => '연결이 없어요. 인터넷을 확인하고 다시 시도해 주세요.';

  @override
  String guideVoiceNote(String name) {
    return '온라인일 때 $name은(는) 자연스러운 AI 목소리로, 오프라인일 때는 휴대폰 목소리로 말해요.';
  }

  @override
  String convTalk(String name) {
    return '$name와(과) 대화하기';
  }

  @override
  String get convStart => '말하기 시작';

  @override
  String get convEnd => '대화 끝내기';

  @override
  String get convConnecting => '연결 중…';

  @override
  String get convListening => '듣고 있어요… 언제든 말씀하세요.';

  @override
  String convSpeaking(String name) {
    return '$name이(가) 말하고 있어요…';
  }

  @override
  String get convInterrupt => '끼어들기';

  @override
  String get convEnded => '대화가 끝났어요.';

  @override
  String convUnavailable(String name) {
    return '지금은 $name와(과) 대화할 수 없어요. 나중에 다시 시도해 주세요.';
  }

  @override
  String get convLimit => '오늘의 대화를 모두 사용했어요. 내일 다시 시도해 주세요.';

  @override
  String convMicDenied(String name) {
    return 'TravelBuddy의 마이크가 꺼져 있어요. 대신 $name에게 입력하거나 휴대폰 설정에서 마이크를 허용하세요.';
  }

  @override
  String convTypeHint(String name) {
    return '$name에게 입력';
  }

  @override
  String get convSend => '보내기';

  @override
  String get convYou => '나';

  @override
  String convPrivacy(String name) {
    return '$name은(는) AI예요. 말씀하신 내용은 답변을 위해 Google Gemini로 전송되며, TravelBuddy 서버는 받지 않아요.';
  }

  @override
  String get walletIntro => '티켓, 패스, 예약을 이 휴대폰에 보관합니다. 인터넷 없이 열립니다.';

  @override
  String get walletAdd => '티켓 또는 패스 추가';

  @override
  String get walletEmpty => '아직 아무것도 없습니다. 티켓, 패스, 예약 사진을 추가해 늘 지니고 다니세요.';

  @override
  String get walletSectionReady => '사용 가능';

  @override
  String get walletSectionUpcoming => '예정';

  @override
  String get walletSectionPast => '사용됨 또는 만료';

  @override
  String get walletKindTicket => '티켓';

  @override
  String get walletKindPass => '패스';

  @override
  String get walletKindBooking => '예약';

  @override
  String get walletKindDocument => '서류';

  @override
  String get walletStatusValid => '유효';

  @override
  String get walletStatusUpcoming => '아직 유효하지 않음';

  @override
  String get walletStatusExpired => '만료됨';

  @override
  String get walletStatusUsed => '사용됨';

  @override
  String walletExpiredBanner(String date) {
    return '$date에 만료되었습니다. 더 이상 유효하지 않습니다.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return '$date부터 유효합니다.';
  }

  @override
  String get walletUsedBanner => '사용됨으로 표시했습니다.';

  @override
  String get walletMarkUsed => '사용됨으로 표시';

  @override
  String get walletMarkNotUsed => '사용 안 함으로 표시';

  @override
  String get walletEdit => '편집';

  @override
  String get walletEditTitle => '티켓 또는 패스';

  @override
  String get walletFieldKind => '종류';

  @override
  String get walletFieldTitle => '이름';

  @override
  String get walletFieldTitleHint => '예: 도쿄에서 교토 가는 기차';

  @override
  String get walletFieldHolder => '누구의 것인지';

  @override
  String get walletFieldHolderHint => '본인 것이면 비워 두세요';

  @override
  String get walletFieldNotes => '예약 번호, 좌석, 메모';

  @override
  String get walletDates => '사용할 수 있는 날짜';

  @override
  String get walletDatesNone => '날짜 없음';

  @override
  String get walletDatesChoose => '날짜 선택';

  @override
  String get walletDatesClear => '날짜 지우기';

  @override
  String get walletNeedTitle => '이름을 입력하세요.';

  @override
  String get walletPrivacy => '이 휴대폰에만 보관됩니다. 사진은 찍은 그대로 보관됩니다.';

  @override
  String walletDeleteConfirm(String title) {
    return '$title과(와) 사진을 삭제할까요?';
  }

  @override
  String get walletRecovered =>
      '저장된 지갑 항목 일부를 읽지 못해 이 휴대폰에 따로 보관했습니다. 목록을 확인하고 빠진 항목을 추가하세요.';

  @override
  String get walletNoPhoto => '사진 없음';

  @override
  String get walletPhotoHint => '두 손가락으로 확대하세요. 스캐너가 읽지 못하면 화면 밝기를 높이세요.';

  @override
  String get walletDeleteWaiting =>
      '사진을 아직 저장하는 중이라 항목이 삭제되지 않았습니다. 잠시 후 다시 삭제하세요.';

  @override
  String walletForHolder(String name) {
    return '$name님용';
  }

  @override
  String walletDatesFrom(String date) {
    return '$date부터';
  }

  @override
  String walletDatesUntil(String date) {
    return '$date까지';
  }

  @override
  String interpIntro(String name) {
    return '한 문장씩 번갈아 말하세요. $name이(가) 각 문장을 다른 언어로 소리 내어 말하고 화면에도 보여 줍니다.';
  }

  @override
  String get interpYouSpeak => '내 언어';

  @override
  String get interpTheySpeak => '상대방 언어';

  @override
  String get interpChoose => '언어 선택';

  @override
  String get interpSwap => '언어 바꾸기';

  @override
  String get interpSame => '서로 다른 두 언어를 선택하세요.';

  @override
  String get interpStart => '통역 시작';

  @override
  String get interpHeard => '들은 내용';

  @override
  String get interpTranslation => '번역';

  @override
  String get interpTypeHint => '입력해서 번역';

  @override
  String interpPrivacy(String name) {
    return '$name은(는) AI이며 실수할 수 있습니다. 의료, 법률, 안전 관련 사항은 전문가에게 확인하세요. 말한 내용은 번역을 위해 Google의 Gemini로 전송되며 TravelBuddy 서버는 받지 않습니다.';
  }

  @override
  String get tripFindFlights => '항공편 찾기';

  @override
  String get tripFindStays => '숙소 찾기';

  @override
  String get tripHandoffNote =>
      '제공업체의 사이트가 열립니다. 가격, 예약, 결제는 해당 업체에서 이루어지며 TravelBuddy는 예약에 관여하지 않습니다.';

  @override
  String get tripHandoffFailed => '사이트를 열지 못했습니다. 다시 시도하세요.';

  @override
  String get budgetTitle => '여행 예산';

  @override
  String get budgetOpen => '예산';

  @override
  String budgetCardTotal(String amount) {
    return '예산: $amount';
  }

  @override
  String get budgetCardNoDates => '예산 설정됨: 합계를 보려면 날짜를 추가하세요';

  @override
  String get budgetIntro =>
      '직접 정한 예상 금액을 한 가지 통화로 입력하세요. TravelBuddy가 정확히 합산합니다. 예약 사이트의 가격과 다를 수 있습니다.';

  @override
  String get budgetCurrency => '통화';

  @override
  String get budgetFlights => '항공권, 1인당';

  @override
  String get budgetStay => '숙소, 1박당';

  @override
  String get budgetTransport => '현지 교통, 1인 1일당';

  @override
  String get budgetFood => '식비, 1인 1일당';

  @override
  String get budgetActivities => '활동 및 입장권, 합계';

  @override
  String budgetMargin(int percent) {
    return '예비비: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count박',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => '소계';

  @override
  String budgetMarginLine(int percent) {
    return '예비비 $percent%';
  }

  @override
  String get budgetTotal => '합계';

  @override
  String get budgetNeedDates => '박 수와 일 수를 세려면 여행 날짜를 추가하세요.';

  @override
  String get budgetRemove => '예산 삭제';

  @override
  String get budgetBadAmount => '1억 이하의 정수를 입력하세요.';

  @override
  String get convTapToTalk => '탭해서 말하기';

  @override
  String get convTapToTalkHint => '시끄러운 곳용: 마이크는 \'말하기\'와 \'완료\' 사이에만 녹음합니다.';

  @override
  String get convSpeak => '말하기';

  @override
  String get convDone => '완료';

  @override
  String get convTapToSpeakStatus => '준비되면 \'말하기\'를 탭하세요.';

  @override
  String get interpShowCard => '전체 화면으로 보여 주기';

  @override
  String get privacyTitle => '내 데이터와 개인정보';

  @override
  String get privacySubtitle => '이 휴대폰에 남는 것, 밖으로 나가는 것, 그리고 삭제';

  @override
  String get privacyOnPhone => '이 휴대폰에만 저장됨';

  @override
  String privacyMemories(String name) {
    return '$name이(가) 기억하는 것';
  }

  @override
  String get privacyLeaves => '사용할 때만 휴대폰 밖으로 나가는 것';

  @override
  String privacyLina(String name) {
    return '$name와(과) 대화 및 통역: 말씀하신 내용은 답변이나 번역을 위해 Google의 Gemini로 전송되며, $name이(가) 답하기 위해 앱에서 읽는 내용(여행, 티켓, 약, 기억한 내용 등)도 함께 전송됩니다. TravelBuddy 서버는 받지 않습니다.';
  }

  @override
  String privacyFace(String name) {
    return '$name의 영상 얼굴: $name 본인의 목소리만 Simli로 전송되어 얼굴을 움직입니다. 내 목소리는 전송되지 않습니다.';
  }

  @override
  String get privacyServer =>
      'TravelBuddy 서버: 하루 사용량을 세기 위한 무작위 설치 코드뿐입니다. 이름, 여행, 대화 내용은 없습니다.';

  @override
  String get privacyBooking =>
      '항공편 찾기와 숙소 찾기: 검색한 내용(장소, 날짜, 인원)은 TravelBuddy 서버를 거쳐 여행 공급자 Duffel로 전송되며, 예약 링크는 탭할 때 해당 사이트로 바로 보냅니다. 앱에서 예약하면 여행자의 이름, 생년월일, 이메일, 전화번호가 같은 경로로 Duffel과 항공사 또는 호텔에 전송됩니다. 저희 서버에는 아무것도 남지 않습니다.';

  @override
  String get privacyNoTracking => '광고 없음, 추적 없음, 분석 없음.';

  @override
  String get privacyPermissions => '권한';

  @override
  String get privacyPermissionsText =>
      '마이크, 카메라, 사진, 알림 권한은 처음 필요할 때 요청합니다. 언제든지 바꿀 수 있습니다.';

  @override
  String get privacyOpenSettings => '휴대폰 설정 열기';

  @override
  String get privacyDelete => '모두 삭제';

  @override
  String get privacyDeleteText =>
      '\'이 휴대폰에만 저장됨\' 아래에 나열된 모든 것을 사진, 알림, 백업 사본과 함께 삭제합니다. 설정은 남습니다.';

  @override
  String get privacyDeleteConfirm => '이 휴대폰의 모든 데이터를 삭제할까요? 되돌릴 수 없습니다.';

  @override
  String get privacyDeleted => '모두 삭제되었습니다.';

  @override
  String get rideTitle => '탑승 기록';

  @override
  String get rideSubtitle =>
      '택시나 차량 호출 서비스를 타기 전에: 차량 사진과 번호판을 기록해 바로 공유할 수 있습니다.';

  @override
  String get rideAdd => '탑승 기록하기';

  @override
  String get rideEmpty => '탑승 기록이 없습니다. 타기 전에 차량 사진을 찍고 번호판을 적어 두세요.';

  @override
  String get ridePlate => '번호판';

  @override
  String get rideCar => '차량: 색상, 차종, 회사';

  @override
  String get rideDriver => '운전자 이름(표시된 경우)';

  @override
  String get rideNeedPlate => '번호판을 입력하세요.';

  @override
  String get rideShare => '다른 사람과 공유';

  @override
  String rideShareText(String time, String plate) {
    return '$time 탑승: 번호판 $plate.';
  }

  @override
  String rideShareCar(String car) {
    return '차량: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return '운전자: $driver.';
  }

  @override
  String rideKept(int days) {
    return '이 휴대폰에 $days일 동안 보관된 후 삭제됩니다. 공유를 탭할 때만 공유됩니다.';
  }

  @override
  String get rideDeleteConfirm => '이 탑승 기록과 사진을 삭제할까요?';

  @override
  String get meetTitle => '만남의 장소';

  @override
  String get meetHint =>
      '붐비는 곳에서는 서로 떨어졌을 때 만날 곳을 정하세요. 끝날 때까지 모든 어린이 카드에 표시됩니다.';

  @override
  String get meetSet => '만남의 장소 정하기';

  @override
  String get meetChange => '변경';

  @override
  String get meetRemove => '삭제';

  @override
  String get meetPlace => '만날 곳';

  @override
  String get meetPlaceHint => '예: 중앙 홀의 큰 시계 아래';

  @override
  String get meetNote => '찾는 방법(선택)';

  @override
  String get meetUntil => '표시 기간';

  @override
  String get meetUntil2h => '지금부터 2시간';

  @override
  String get meetUntil4h => '지금부터 4시간';

  @override
  String get meetUntilToday => '오늘 하루 끝까지';

  @override
  String get meetUntilTomorrow => '내일 하루 끝까지';

  @override
  String get meetNeedPlace => '만날 곳을 입력하세요.';

  @override
  String meetActive(String time) {
    return '$time까지';
  }

  @override
  String childCardMeetingPoint(String place) {
    return '만남의 장소: $place';
  }

  @override
  String get costTitle => '공동 경비';

  @override
  String get costOpen => '경비';

  @override
  String costCardTotal(String amount) {
    return '지출: $amount';
  }

  @override
  String get costIntro =>
      '그룹이 쓴 돈을 선택한 사람끼리 똑같이 나눕니다. TravelBuddy가 정확히 계산하고 누가 누구에게 얼마를 줘야 하는지 보여 줍니다.';

  @override
  String get costAdd => '경비 추가';

  @override
  String get costEmpty => '아직 경비가 없습니다.';

  @override
  String get costTotal => '총 지출';

  @override
  String costOfBudget(String amount) {
    return '예산 $amount 중';
  }

  @override
  String costSettleIn(String currency) {
    return '$currency로 정산';
  }

  @override
  String get costPeople => '누가 냈고 누가 줘야 하나';

  @override
  String costGetsBack(String amount) {
    return '$amount 돌려받음';
  }

  @override
  String costOwes(String amount) {
    return '$amount 줘야 함';
  }

  @override
  String get costEven => '정산 완료';

  @override
  String get costSettle => '정산하려면';

  @override
  String costPays(String from, String to, String amount) {
    return '$from이(가) $to에게 $amount 지급';
  }

  @override
  String get costAllSettled => '모두 정산되었습니다.';

  @override
  String get costEditTitle => '경비';

  @override
  String get costWhat => '내용';

  @override
  String get costAmount => '금액';

  @override
  String costRate(String from, String to) {
    return '1 $from = ? $to';
  }

  @override
  String costRateNote(String date) {
    return '$date에 직접 입력한 환율.';
  }

  @override
  String costRateNeeded(String currency) {
    return '$currency 환율을 입력하세요.';
  }

  @override
  String get costPaidBy => '낸 사람';

  @override
  String get costSplit => '나눌 사람';

  @override
  String get costKind => '종류';

  @override
  String get costKindFlights => '항공권';

  @override
  String get costKindStay => '숙소';

  @override
  String get costKindTransport => '교통';

  @override
  String get costKindFood => '식비';

  @override
  String get costKindActivities => '활동';

  @override
  String get costKindOther => '기타';

  @override
  String get costNeedTitle => '내용을 입력하세요.';

  @override
  String get costBadAmount => '12.50처럼 금액을 입력하세요.';

  @override
  String get costNeedSplit => '나눌 사람을 선택하세요.';

  @override
  String get costDeleteConfirm => '이 경비를 삭제할까요?';

  @override
  String get costGetsBackShort => '돌려받음';

  @override
  String get costOwesShort => '줘야 함';

  @override
  String get helpMoreDetails => '다른 번호';

  @override
  String linaDidChange(String name) {
    return '$name이(가) 이렇게 바꿨어요.';
  }

  @override
  String get tripPlan => '일정';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => '가는 방법';

  @override
  String planDay(int n) {
    return '$n일차';
  }

  @override
  String planNote(String name, String date) {
    return '$name이(가) $date에 찾아봤어요. 장소·시간·가격은 바뀔 수 있으니 예약하거나 가기 전에 확인하세요.';
  }

  @override
  String get planSources => '출처';

  @override
  String get convSearchSuggestions => 'Google 검색 추천';

  @override
  String get planRemove => '일정 삭제';

  @override
  String get hereTitle => '현재 위치';

  @override
  String get hereSubtitle => '현재 위치와 지도 링크, 기사님께 보여 주거나 공유';

  @override
  String hereWithin(int meters) {
    return '약 ${meters}m 이내';
  }

  @override
  String hereAt(String time) {
    return '$time에 찾음';
  }

  @override
  String get hereOpenMaps => '지도에서 열기';

  @override
  String get hereShare => '공유';

  @override
  String get hereUpdate => '다시 찾기';

  @override
  String get hereOff => '이 휴대폰의 위치가 꺼져 있어요. 위치를 보려면 켜 주세요.';

  @override
  String get hereDenied => 'TravelBuddy가 위치를 사용할 수 없어요. 휴대폰 설정에서 허용할 수 있어요.';

  @override
  String get hereFailed => '위치를 찾지 못했어요. 가능하면 야외에서 다시 시도하세요.';

  @override
  String get hereOpenSettings => '설정 열기';

  @override
  String get hereFinding => '위치를 찾는 중…';

  @override
  String privacyLocation(String name) {
    return '현재 위치: 사용자나 $name이(가) 물을 때만 질문과 함께 Google Gemini로 보내지며, 서버에 저장되지 않아요.';
  }

  @override
  String convShowLina(String name) {
    return '$name에게 보여 주기';
  }

  @override
  String get convPhotoTake => '사진 찍기';

  @override
  String get convPhotoChoose => '사진 선택';

  @override
  String get convPhotoPrompt => '이 사진을 보고 무슨 뜻인지, 내가 뭘 하면 되는지 알려 줘.';

  @override
  String convPhotoShown(String name) {
    return '$name이(가) 보고 있어요';
  }

  @override
  String privacyCamera(String name) {
    return '$name에게 보여 준 사진: \'보여 주기\'를 누를 때만 Google Gemini로 보내지며 보관되지 않아요.';
  }

  @override
  String guideVideoFace(String name) {
    return '$name의 영상 얼굴';
  }

  @override
  String get guideVideoFaceHint => '끄면: 목소리가 더 빨리 시작되고 연결이 약해도 끊기지 않아요.';

  @override
  String get dirTitle => '길찾기';

  @override
  String get dirFrom => '출발';

  @override
  String get dirTo => '도착';

  @override
  String get dirFromHere => '현재 위치';

  @override
  String get dirModeDriving => '자동차·택시';

  @override
  String get dirModeWalking => '도보';

  @override
  String get dirModeTransit => '대중교통';

  @override
  String get dirModeBicycling => '자전거';

  @override
  String get dirShare => '경로 공유';

  @override
  String dirNote(String name) {
    return '$name의 메모';
  }

  @override
  String get dirMapsNote => '지도, 실시간 교통, 소요 시간은 지도 앱에서 열려요.';

  @override
  String walletShareTip(String name) {
    return '메일이나 파일에 있는 티켓은 TravelBuddy로 공유하거나 카메라로 $name에게 보여 주세요.';
  }

  @override
  String get dirMapByGoogle => '경로: Google';

  @override
  String dirMinutes(int n) {
    return '$n분';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h시간 $m분';
  }

  @override
  String get placeDirections => '길찾기';

  @override
  String placePhotoBy(String author) {
    return '사진: $author';
  }

  @override
  String get placePhotosGoogle => '사진 및 장소 정보: Google 지도';

  @override
  String privacyMaps(String name) {
    return '$name이(가) 보여 주는 장소와 경로: 장소 이름이나 경로의 양 끝은 당사 서버를 거쳐 Google 지도로 전송되고, Google의 사진과 지도는 Google에서 불러옵니다. 아무것도 보관하지 않습니다.';
  }

  @override
  String get extraTraffic => '교통경찰';

  @override
  String get extraTourist => '관광객 안내';

  @override
  String get extraNonEmergency => '경찰(긴급하지 않은 경우)';

  @override
  String get extraMunicipal => '지역 경찰';

  @override
  String get extraCoastGuard => '해양경찰';

  @override
  String get extraSea => '해상 구조';

  @override
  String get extraMountain => '산악 구조';

  @override
  String get extraSearchRescue => '수색 구조';

  @override
  String get extraCivil => '민방위';

  @override
  String get extraGas => '가스 누출';

  @override
  String get extraElectricity => '정전';

  @override
  String get extraWater => '수도 긴급';

  @override
  String get extraPoison => '중독 상담';

  @override
  String get extraRoad => '긴급 출동 서비스';

  @override
  String get extraChildren => '아동 상담 전화';

  @override
  String get extraCrisis => '위기 상담 전화';

  @override
  String get extraViolence => '가정폭력 상담';

  @override
  String get extraDoctor => '의사(긴급하지 않은 경우)';

  @override
  String get extraForest => '산불';

  @override
  String get extraDeaf => '청각장애인용 문자·SMS';

  @override
  String get extraMobile => '휴대전화에서';

  @override
  String get extraSourceEnglish => '출처의 추가 정보(영어)';

  @override
  String talkLimitNext(String time) {
    return '오늘의 대화를 모두 사용했습니다. 새 대화는 $time에 시작됩니다.';
  }

  @override
  String get talkLimitStill => '대화 없이도, 오프라인에서도 사용할 수 있습니다:';

  @override
  String get talkLimitHelp => '긴급 전화번호';

  @override
  String get talkLimitWallet => '내 티켓과 서류';

  @override
  String get talkLimitToday => '오늘의 일정';

  @override
  String convLeft(int count) {
    return '오늘 남은 대화: $count';
  }

  @override
  String get extraAdvice => '응급 상담 전화';

  @override
  String helpDialKeypad(String number) {
    return '$number을(를) 복사했습니다. iPhone에서는 # 또는 *가 있는 번호를 키패드에서만 걸 수 있습니다. 전화 앱을 열고 붙여넣은 뒤 전화하세요.';
  }

  @override
  String get extraFreeCall => '무료 통화';

  @override
  String get extraPaidCall => '통화 요금 부과';

  @override
  String get photoCameraOff =>
      'TravelBuddy의 카메라가 꺼져 있습니다. 대신 사진을 선택하거나 휴대폰 설정에서 카메라를 허용하세요.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy가 사진을 볼 수 없습니다. 대신 사진을 찍거나 휴대폰 설정에서 사진 접근을 허용하세요.';

  @override
  String get walletPhotoAdd => '사진 추가';

  @override
  String get walletSectionDetails => '세부 정보';

  @override
  String get medYourPlans => '내 약';

  @override
  String get flightsTitle => '항공편';

  @override
  String get flightsFrom => '출발지';

  @override
  String get flightsTo => '도착지';

  @override
  String get flightsChoosePlace => '공항 또는 도시 선택';

  @override
  String get flightsPlaceHint => '도시 또는 공항';

  @override
  String get flightsPlaceNone => '그런 이름의 공항이나 도시가 없습니다.';

  @override
  String get flightsSwap => '출발지와 도착지 바꾸기';

  @override
  String get flightsDates => '날짜';

  @override
  String get flightsDepart => '출발';

  @override
  String get flightsReturn => '귀국';

  @override
  String get flightsOneWay => '편도로 변경';

  @override
  String get flightsAddReturn => '귀국편 추가';

  @override
  String get flightsWho => '여행자';

  @override
  String get flightsAdults => '성인';

  @override
  String flightsChildAge(int number) {
    return '어린이 $number 나이';
  }

  @override
  String get flightsAddChild => '어린이 추가';

  @override
  String get flightsRemoveChild => '이 어린이 삭제';

  @override
  String get flightsCabin => '좌석 등급';

  @override
  String get flightsCabinEconomy => '일반석';

  @override
  String get flightsCabinPremium => '프리미엄 일반석';

  @override
  String get flightsCabinBusiness => '비즈니스';

  @override
  String get flightsCabinFirst => '일등석';

  @override
  String get flightsNonstop => '직항만';

  @override
  String get flightsSearch => '항공편 검색';

  @override
  String get flightsNeedPlaces => '출발지와 도착지를 선택하세요.';

  @override
  String get flightsPaidToProvider =>
      '요금은 항공사에서 바로 오며 세금과 수수료가 포함됩니다. 결제는 예약 파트너를 통해 항공사로 전달됩니다.';

  @override
  String get flightsSearching => '항공사에 요금을 문의하는 중…';

  @override
  String get flightsNone => '맞는 항공편이 없습니다.';

  @override
  String get flightsNoneHint => '다른 날짜나 가까운 공항을 시도하거나 경유를 허용하세요.';

  @override
  String get flightsSortCheapest => '최저가';

  @override
  String get flightsSortFastest => '최단 시간';

  @override
  String get flightsSortEarliest => '가장 이른 출발';

  @override
  String get flightsNonstopLabel => '직항';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '경유 $count회',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '여행자 $count명',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '위탁 수하물 $count개',
      zero: '위탁 수하물 없음',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기내 수하물 $count개',
      zero: '기내 수하물 없음',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => '환불 가능';

  @override
  String get flightsNotRefundable => '환불 불가';

  @override
  String get flightsTotalIncluded => '전원 합계, 세금 및 수수료 포함';

  @override
  String get flightsTestMode =>
      '테스트 모드: 제공업체 테스트 항공사의 샘플 요금입니다. 실제로 예약되거나 결제되지 않습니다.';

  @override
  String get flightsOff =>
      '지금은 TravelBuddy에서 항공편 검색을 사용할 수 없습니다. Google 항공편에 이 날짜가 준비되어 있습니다.';

  @override
  String get flightsLimit => '오늘의 항공편 검색 한도를 모두 사용했습니다. 내일 다시 시도하세요.';

  @override
  String get flightsOffline => '항공사가 응답하지 않습니다. 연결을 확인하고 다시 시도하세요.';

  @override
  String get flightsRetry => '다시 시도';

  @override
  String get flightsOpenGoogle => 'Google 항공편 열기';

  @override
  String get flightsOfferGone => '이 요금은 더 이상 이용할 수 없습니다. 현재 요금을 다시 검색하세요.';

  @override
  String get flightsRefused => '항공사가 이 정보를 받아들이지 않았습니다. 이름과 생년월일을 확인하세요.';

  @override
  String get flightsUnconfirmed =>
      '항공사의 응답이 오지 않았습니다. 다시 시도하기 전에 이메일로 확인서가 왔는지 확인하세요.';

  @override
  String get flightsBookingOff =>
      'TravelBuddy 안에서의 예약이 곧 열립니다. 그때까지는 항공사나 Google 항공편에서 이 요금을 예약하세요.';

  @override
  String get flightsSearchAgain => '다시 검색';

  @override
  String get flightsReview => '확인 후 예약';

  @override
  String get flightsTotalToPay => '결제 총액';

  @override
  String flightsTaxIncluded(String amount) {
    return '세금 및 수수료 $amount 포함';
  }

  @override
  String get flightsCheckingPrice => '항공사에 요금을 확인하는 중…';

  @override
  String flightsPriceChecked(String time) {
    return '$time에 항공사에서 요금 확인됨';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return '요금이 $was에서 $now(으)로 바뀌었습니다. 예약 전에 확인하세요.';
  }

  @override
  String get flightsOutbound => '가는 편';

  @override
  String flightsLayover(String time, String place) {
    return '$place에서 환승 $time';
  }

  @override
  String flightsOperatedBy(String airline) {
    return '운항: $airline';
  }

  @override
  String get flightsRules => '수하물 및 규정';

  @override
  String get flightsChanges => '변경';

  @override
  String get flightsRefunds => '환불';

  @override
  String get flightsRuleYes => '가능';

  @override
  String flightsRuleFee(String amount) {
    return '가능, 수수료 $amount';
  }

  @override
  String get flightsRuleNo => '불가';

  @override
  String get flightsRuleAsk => '항공사에 문의하세요';

  @override
  String flightsTraveler(int number) {
    return '여행자 $number';
  }

  @override
  String get flightsAdult => '성인';

  @override
  String get flightsChild => '어린이';

  @override
  String get flightsNamesAsPassport => '여권과 똑같은 이름.';

  @override
  String get flightsTitleField => '호칭';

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
  String get flightsGivenNames => '이름';

  @override
  String get flightsFamilyName => '성';

  @override
  String get flightsBornOn => '생년월일';

  @override
  String get flightsSex => '성별(여권 기준)';

  @override
  String get flightsFemale => '여성';

  @override
  String get flightsMale => '남성';

  @override
  String get flightsContact => '항공사 연락처';

  @override
  String get flightsContactHint => '항공사가 일정 변경과 지연 소식을 여기로 보냅니다.';

  @override
  String get flightsEmail => '이메일';

  @override
  String get flightsPhone => '국가 번호를 포함한 휴대전화 번호';

  @override
  String get flightsAccept => '이름을 확인했으며 항공사 운송 약관에 동의합니다.';

  @override
  String get flightsConditions => '항공사 운송 약관';

  @override
  String get flightsMissing => '예약하려면 모든 여행자 정보를 입력하세요.';

  @override
  String get flightsBadEmail => '올바른 이메일 주소를 입력하세요.';

  @override
  String get flightsBadPhone => '+와 국가 번호로 시작하는 휴대전화 번호를 입력하세요.';

  @override
  String get flightsAcceptFirst => '항공사 약관에 동의하려면 상자에 체크하세요.';

  @override
  String flightsBook(String amount) {
    return '$amount에 예약';
  }

  @override
  String get flightsBooking => '항공사에 예약하는 중…';

  @override
  String get flightsBooked => '예약이 완료되었습니다';

  @override
  String get flightsReference => '예약 번호';

  @override
  String flightsReferenceHint(String airline) {
    return '$airline에서 체크인하고 예약을 관리할 때 사용하세요.';
  }

  @override
  String get flightsCopy => '예약 번호 복사';

  @override
  String get flightsCopied => '예약 번호를 복사했습니다';

  @override
  String get flightsTotalPaid => '결제 총액';

  @override
  String get flightsSavedWallet => '예약 번호와 함께 지갑에 저장했습니다.';

  @override
  String get flightsDone => '완료';

  @override
  String flightsWalletTitle(String from, String to) {
    return '$from발 $to행 항공편';
  }

  @override
  String get flightsTestBooking => '테스트 예약: 실제 항공권이 아닙니다.';

  @override
  String flightsHours(int h) {
    return '$h시간';
  }

  @override
  String get travelerChild => '18세 미만 어린이';

  @override
  String get travelerChildAge => '현재 나이';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age세',
      zero: '1세 미만',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age세';
  }

  @override
  String get staysTitle => '호텔';

  @override
  String get staysWhere => '숙박 장소';

  @override
  String get staysChoosePlace => '도시 또는 지역 선택';

  @override
  String get staysSearch => '호텔 검색';

  @override
  String get staysNeedPlace => '숙박할 곳을 선택하세요.';

  @override
  String get staysTooLong => '숙박은 최대 30박까지입니다.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count박',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '객실 $count개',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => '객실 수';

  @override
  String get staysPaidToProvider =>
      '요금은 호텔에서 직접 받은 전체 숙박 요금입니다. 결제는 예약 파트너를 통해 호텔로 전달됩니다.';

  @override
  String get staysSearching => '호텔에 요금을 묻는 중…';

  @override
  String get staysTestMode =>
      '테스트 모드: 제공업체 테스트 시스템의 샘플 호텔입니다. 실제로 예약되거나 청구되지 않습니다.';

  @override
  String get staysSortRating => '평점 높은 순';

  @override
  String get staysNone => '이 날짜에는 이 지역에 호텔이 없습니다. 다른 날짜나 가까운 지역을 시도해 보세요.';

  @override
  String get staysOpenBookingCom => 'Booking.com 열기';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights박 총액, 세금 포함',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '호텔에서 $amount 추가';
  }

  @override
  String staysStars(int count) {
    return '$count성급 호텔';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '후기 $count개',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => '객실 선택';

  @override
  String staysCheckInAfter(String time) {
    return '체크인 $time부터';
  }

  @override
  String staysCheckOutBefore(String time) {
    return '체크아웃 $time까지';
  }

  @override
  String get staysNoRooms => '이 날짜에 남은 객실이 없습니다. 다른 날짜나 다른 호텔을 시도해 보세요.';

  @override
  String get staysRoom => '객실';

  @override
  String get staysLocalTimes => '시간은 휴대전화의 시간대로 표시됩니다.';

  @override
  String get staysRoomOnly => '객실만';

  @override
  String get staysBreakfast => '조식 포함';

  @override
  String get staysHalfBoard => '조식 및 석식 포함';

  @override
  String get staysFullBoard => '모든 식사 포함';

  @override
  String get staysAllInclusive => '올 인클루시브';

  @override
  String staysFreeCancelUntil(String when) {
    return '$when까지 무료 취소';
  }

  @override
  String get staysPartRefund => '일부 환불 가능';

  @override
  String get staysNoRefund => '환불 불가';

  @override
  String get staysPayAtHotel => '호텔에서 결제';

  @override
  String get staysChoose => '이 객실 선택';

  @override
  String get staysYourStay => '숙박 정보';

  @override
  String get staysCancellation => '취소';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$when 전 취소 시 $amount 환불';
  }

  @override
  String staysDueAtHotel(String amount) {
    return '호텔에서 $amount 추가 결제(예: 도시세)';
  }

  @override
  String get staysChecking => '호텔에 요금을 확인하는 중…';

  @override
  String staysChecked(String time) {
    return '$time에 호텔에서 요금 확인';
  }

  @override
  String get staysBookingSoon =>
      'TravelBuddy 안에서 예약은 곧 열립니다. 그때까지는 Booking.com에서 이 객실을 예약하세요. 날짜와 인원이 입력되어 있습니다.';

  @override
  String get staysPayAtHotelNote =>
      '이 요금은 호텔에서 결제하므로 호텔에서 예약합니다. Booking.com에 날짜와 인원이 입력되어 있습니다.';

  @override
  String get staysLeadGuest => '투숙객';

  @override
  String get staysLeadGuestHint =>
      '이 이름으로 객실이 예약됩니다. 체크인할 때 이름이 같은 신분증을 가져오세요.';

  @override
  String get staysRequests => '호텔 요청 사항(선택)';

  @override
  String get staysRequestsHint => '예: 조용한 객실, 늦은 도착. 건강 정보는 적지 마세요.';

  @override
  String get staysAccept => '이름과 날짜를 확인했으며 호텔의 취소 규정에 동의합니다.';

  @override
  String get staysAcceptFirst => '이름, 날짜, 취소 규정을 확인하려면 체크하세요.';

  @override
  String get staysOtherRooms => '다른 객실';

  @override
  String get staysBooking => '호텔에 예약하는 중…';

  @override
  String get staysReferenceHint => '체크인할 때 보여 주고 호텔에서 예약을 관리할 때 사용하세요.';

  @override
  String get staysTestBooking => '테스트 예약: 실제 예약이 아닙니다.';

  @override
  String get planNone => '이 여행에는 일정이 없습니다';

  @override
  String planNoneBody(String name) {
    return '$name에게 일정을 부탁하세요. 출처와 함께 여기에 표시됩니다.';
  }

  @override
  String costYouPay(String to, String amount) {
    return '내가 $to에게 $amount 지급';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from이(가) 나에게 $amount 지급';
  }

  @override
  String get hereTypeLabel => '또는 현재 위치를 입력하세요';

  @override
  String get hereTypeHint => '거리, 역 또는 랜드마크와 도시';

  @override
  String get hereTypeUse => '이 장소 사용';

  @override
  String hereTypedNote(String name) {
    return '직접 입력한 장소입니다. 휴대전화 위치가 허용될 때까지 $name이(가) 이 장소를 사용합니다.';
  }

  @override
  String get hereTypeAgain => '다른 장소 입력';

  @override
  String get tripDraftRestored =>
      'TravelBuddy가 닫힐 때 이 여행을 추가하던 중이었습니다. 입력한 내용은 모두 그대로 있습니다.';

  @override
  String get tripDraftStartOver => '처음부터 다시';

  @override
  String get rideIdPhoto => '운전자 자격증 (선택)';

  @override
  String get rideIdPhotoNote =>
      '운전자가 자격증을 게시하는 곳이라면, 사진을 찍어 두면 나중에 차를 찾을 때 도움이 됩니다.';

  @override
  String get ridePlace => '탑승한 곳 (선택)';

  @override
  String rideSharePlace(String place) {
    return '탑승 위치: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name이(가) 확인을 기다립니다';
  }

  @override
  String get tapConfirm => '확인';

  @override
  String get tapNotNow => '나중에';

  @override
  String get tapRemember => '이것 기억하기';

  @override
  String get tapForgetAll => '기억한 내용 모두 잊기';

  @override
  String get tapAddTraveler => '여행에 동행자 추가';

  @override
  String get tapDeleteTrip => '이 여행 삭제';

  @override
  String get tapSaveWallet => '지갑에 저장';

  @override
  String get tapMarkUsed => '사용함으로 표시';

  @override
  String get tapMarkNotUsed => '사용 안 함으로 표시';

  @override
  String get tapDeleteWallet => '지갑에서 삭제';

  @override
  String get tapSaveChildCard => '어린이 카드 저장';

  @override
  String get tapDeleteChildCard => '어린이 카드 삭제';

  @override
  String get tapConfirmMedicine => '약을 확정하고 알림 켜기';

  @override
  String get tapDeleteMedicine => '약과 기록 삭제';

  @override
  String get tapRecordDose => '복용 기록';

  @override
  String get tapMedicineNames => '알림에 약 이름을 표시하는 방식 변경';

  @override
  String get tapSetting => '설정 변경';

  @override
  String get tapDeleteAll => '이 휴대폰의 모든 항목 삭제';

  @override
  String get tapDiscardSetAside => '복구 후 보관한 사본 삭제';

  @override
  String get tapGoAhead => '계속';

  @override
  String get lostTitle => '지갑이나 카드를 잃어버렸을 때';

  @override
  String get lostSubtitle => '차분하게, 순서대로';

  @override
  String get lostIntro => '한 번에 한 단계씩. 끝난 단계를 탭하세요.';

  @override
  String get lostDanger => '위험하거나 다쳤나요? 먼저 긴급 번호로 전화하세요.';

  @override
  String get lostEmergencyNumbers => '긴급 번호';

  @override
  String get lostFindPolice => '가장 가까운 경찰서';

  @override
  String get lostStepSearch =>
      '가방과 주머니를 확인하고, 마지막으로 결제한 곳을 떠올려 보세요. 가게나 택시였다면 그곳에 전화하세요.';

  @override
  String get lostStepBlock =>
      '지갑을 찾을 수도 있더라도 지금 카드를 정지하세요. 은행 앱에서, 또는 은행 웹사이트의 전화번호로.';

  @override
  String get lostStepPolice => '가장 가까운 경찰서에 신고하고 신고 번호를 받으세요. 은행과 보험사가 요구합니다.';

  @override
  String get lostStepPassport => '여권이나 신분증이 들어 있었다면 자국 대사관이나 영사관에 재발급을 문의하세요.';

  @override
  String get lostStepWallet => 'TravelBuddy 지갑 탭의 티켓, 패스, 예약은 이 휴대폰에 그대로 있습니다.';

  @override
  String get tapKeepsPhoto => '보여 준 사진이 원본으로 저장됩니다.';

  @override
  String get staysWho => '투숙객';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '투숙객 $count명',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => '예약하려면 투숙객 이름을 입력하세요.';

  @override
  String get privacyExport => '내 데이터 내보내기';

  @override
  String privacyExportText(String name) {
    return '여행, 동행자, 지갑, 아이 카드, 승차 기록, 약, $name이(가) 기억하는 내용을 사진과 함께 하나의 파일로 만듭니다. 저장하거나 보낼 곳은 직접 고르세요. TravelBuddy는 어디에도 보내지 않습니다.';
  }

  @override
  String get privacyExportSubject => '내 TravelBuddy 데이터';

  @override
  String get privacyExportFailed => '파일을 만들지 못했습니다. 다시 시도하세요.';

  @override
  String get familyTitle => '가족 여행';

  @override
  String get familySubtitle => '근처 화장실, 기저귀 교환대, 수유실';

  @override
  String get familyIntro =>
      '각 버튼은 지도 앱에서 주변 장소를 엽니다. 영업시간, 접근성, 리뷰는 지도 앱에 표시된 대로이니 거기서 확인하세요.';

  @override
  String get familyOpensMaps => '주변을 지도 앱에서 열기';

  @override
  String get familyToilets => '화장실';

  @override
  String get familyChanging => '기저귀 교환실';

  @override
  String get familyNursing => '수유실';

  @override
  String get familyPharmacy => '약국';

  @override
  String get familyPlayground => '놀이터';

  @override
  String get familyFood => '아이와 함께 식사하기 좋은 곳';

  @override
  String familyStroller(String name) {
    return '유모차와 함께라면 $name에게 경로를 물어보세요. 계단만 있는 역이나 경로를 알려 주고, 정보에 엘리베이터 여부가 없으면 \"알 수 없음\"이라고 말합니다.';
  }

  @override
  String familyFares(String name) {
    return '어린이 요금과 무료 나이는 운영사마다 다릅니다. $name은(는) 출처를 보여 주지 않는 한 어린이 요금을 추정치로 표시합니다.';
  }

  @override
  String get walletCancelBooking => '예약 취소';

  @override
  String get walletCancelTitle => '이 예약을 취소할까요?';

  @override
  String walletCancelRefund(String amount) {
    return '항공사가 $amount을(를) 환불합니다.';
  }

  @override
  String get walletCancelNoRefund => '이 운임은 환불되지 않습니다.';

  @override
  String get walletCancelRefundUnknown => '항공사가 환불 금액을 알려 주지 않았습니다.';

  @override
  String get walletCancelToPayment => '예약을 결제한 수단으로 환불됩니다.';

  @override
  String get walletCancelToVoucher => '현금이 아닌 항공사 바우처로 환불됩니다.';

  @override
  String get walletCancelCredits => '항공사가 나중 항공편에 쓸 크레딧도 발행합니다.';

  @override
  String walletCancelUntil(String time) {
    return '이 조건은 $time까지 유효합니다.';
  }

  @override
  String get walletCancelTest => '테스트 예약: 아무도 결제하지 않아 돈이 움직이지 않습니다.';

  @override
  String get walletCancelKeep => '예약 유지';

  @override
  String get walletCancelled => '예약이 취소되었습니다.';

  @override
  String walletCancelledNote(String amount) {
    return '항공사에서 취소됨. 환불: $amount';
  }

  @override
  String get walletStatusCancelled => '취소됨';

  @override
  String walletCancelledBanner(String date) {
    return '$date에 항공사에서 취소됨.';
  }

  @override
  String get walletCancelNotYours => '이 예약은 다른 휴대폰에서 했습니다. 예약 번호로 항공사에서 취소하세요.';

  @override
  String get walletCancelRefused =>
      '항공사가 여기서는 취소할 수 없습니다. 예약 번호를 가지고 항공사에 문의하세요.';

  @override
  String get walletCancelExpired => '조건이 만료되었습니다. 현재 조건을 다시 요청하세요.';

  @override
  String get walletCancelOffline => '항공사 응답이 없습니다. 아무것도 취소되지 않았으니 다시 시도하세요.';

  @override
  String get walletCancelUnconfirmed =>
      '응답이 도중에 사라졌습니다. 다시 시도하기 전에 이메일을 확인하세요. 예약이 취소되었을 수 있습니다.';

  @override
  String get walletCancelLimit => '이 휴대폰은 오늘 요청을 너무 많이 했습니다. 내일 다시 시도하세요.';

  @override
  String get walletCancelOff =>
      '지금은 TravelBuddy에서 취소할 수 없습니다. 예약 번호를 가지고 항공사에 문의하세요.';

  @override
  String get checkInTitle => '안부 체크인';

  @override
  String get checkInSubtitle => '제시간에 체크인하지 않으면 믿을 만한 사람에게 이메일이 갑니다';

  @override
  String get checkInIntro =>
      '혼자 나가시나요? 시간을 정하세요. 그 시간이 조금 지나도 체크인하지 않으면, 연락처에 있는 분께 일정과 원하면 위치가 담긴 이메일이 한 통 갑니다. TravelBuddy 서버가 보내므로 휴대폰이 꺼지거나 분실돼도 전달됩니다.';

  @override
  String get checkInOff => '체크인 알림이 아직 켜지지 않았습니다. 켜지면 여기서 설정할 수 있습니다.';

  @override
  String get checkInWho => '알릴 사람';

  @override
  String get checkInYourName => '상대가 아는 내 이름';

  @override
  String get checkInContactName => '상대 이름';

  @override
  String get checkInContactEmail => '상대 이메일';

  @override
  String get checkInNameInvalid => '문자만 입력하세요.';

  @override
  String get checkInEmailInvalid => '이메일 주소를 입력하세요.';

  @override
  String get checkInAsk => '확인 요청하기';

  @override
  String checkInAsked(String contact) {
    return '$contact님에게 링크를 보냈습니다. 메일에서 \'확인\'을 누르면 시작할 수 있습니다.';
  }

  @override
  String get checkInRecheck => '다시 확인';

  @override
  String checkInConfirmed(String contact) {
    return '$contact님이 주소를 확인했습니다.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact님이 TravelBuddy 이메일을 차단했습니다. 다른 사람을 선택하세요.';
  }

  @override
  String get checkInWhen => '언제 체크인할까요?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours시간';
  }

  @override
  String get checkInPickTime => '시간 선택';

  @override
  String checkInDueText(String time) {
    return '$time까지 체크인';
  }

  @override
  String get checkInTimeInvalid => '지금부터 5분에서 24시간 사이의 시간을 선택하세요.';

  @override
  String get checkInGrace => '이메일 보낼 때까지';

  @override
  String checkInGraceText(String contact, int minutes) {
    return '그 시간에서 $minutes분이 지나도 체크인하지 않으면 $contact님에게 이메일이 한 통 갑니다.';
  }

  @override
  String get checkInPlan => '일정 (선택)';

  @override
  String get checkInPlanHint => '어디로 가서 어떻게 돌아올지';

  @override
  String get checkInShare => '내 위치 포함';

  @override
  String get checkInShareText => '체크인을 놓친 경우에만 보냅니다: 마지막으로 확인된 위치와 그 시각, 정확도.';

  @override
  String get checkInStart => '체크인 시작';

  @override
  String get checkInChannels => '알리는 방법';

  @override
  String checkInChannelEmail(String contact) {
    return '$contact님에게 이메일';
  }

  @override
  String get checkInChannelEmailAny => '이메일';

  @override
  String get checkInChannelSms => '문자 메시지(SMS)';

  @override
  String get checkInChannelApp => '상대의 TravelBuddy 앱 알림';

  @override
  String get checkInReady => '준비됨';

  @override
  String get checkInNotAvailable => '아직 지원되지 않음';

  @override
  String checkInSentAt(String time) {
    return '$time에 보냄';
  }

  @override
  String get checkInNotSent => '보내지 못함';

  @override
  String get checkInBy => '체크인 기한';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return '$hours시간 $minutes분 남음';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return '$minutes분 남음';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return '체크인하지 않으면 $time에 $contact님에게 이메일이 갑니다.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return '체크인 시간이 지났습니다. 지금 체크인하지 않으면 $time에 $contact님에게 이메일이 갑니다.';
  }

  @override
  String get checkInSafe => '안전해요: 종료';

  @override
  String get checkInExtend => '30분 연장';

  @override
  String get checkInEnded => '체크인을 종료했습니다. 아무것도 보내지 않았습니다.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return '체크인을 종료했습니다. $contact님에게 안전하다고 알려 주세요.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return '체크인을 놓쳤습니다. $time에 $contact님에게 이메일이 갔습니다.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return '체크인을 놓쳤지만 $contact님에게 이메일을 보내지 못했습니다. 도움이 필요하면 현지 긴급 번호로 전화하세요.';
  }

  @override
  String checkInLastHeard(String time) {
    return '서버가 이 휴대폰과 마지막으로 연결된 시간은 $time입니다.';
  }

  @override
  String get checkInReminders => '체크인 시간 전에 이 휴대폰이 알려 드립니다.';

  @override
  String get checkInRemindersOff => '알림이 꺼져 있어 이 휴대폰이 알려 드릴 수 없습니다. 시간을 확인하세요.';

  @override
  String get checkInNoLocation => '위치를 읽을 수 없어 포함하지 않았습니다.';

  @override
  String get checkInReminderTitle => '체크인할 시간입니다';

  @override
  String checkInReminderSoonTitle(String time) {
    return '$time까지 체크인하세요';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'TravelBuddy를 열고 \'안전해요\'를 누르지 않으면 $time에 $contact님에게 이메일이 갑니다.';
  }

  @override
  String get checkInChannelName => '체크인 알림';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact님이 아직 확인하지 않았습니다. 메일을 열고 \'확인\'을 눌러 달라고 부탁하세요.';
  }

  @override
  String get checkInTroubleGone => '서버에 이 체크인이 더 이상 없습니다. 종료되었습니다.';

  @override
  String get checkInTroubleLimit => '이 휴대폰은 오늘 한도에 도달했습니다. 내일 다시 시도하세요.';

  @override
  String get checkInTroubleOffline =>
      '연결되지 않았습니다. 바뀐 것은 없습니다. 온라인일 때 다시 시도하세요.';

  @override
  String get checkInTroubleBusy => '서버가 바쁩니다. 바뀐 것은 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get checkInTroubleRejected => '실패했습니다. 바뀐 것은 없습니다.';

  @override
  String checkInDeleteNote(String contact) {
    return '체크인이 먼저 종료됩니다: $contact님에게 이메일이 가지 않습니다.';
  }

  @override
  String get privacyCheckIn =>
      '안부 체크인: 진행 중에는 내 이름, 연락처의 이름과 이메일, 일정, 원하면 위치가 TravelBuddy 서버로 전송됩니다. 체크인을 놓치면 연락처에게 이메일 한 통으로 전달됩니다. 서버는 체크인이 끝나면 삭제하고(놓친 경우 하루 뒤), 연락처 주소는 1년간 쓰이지 않거나 이메일을 차단하면 즉시 삭제합니다.';

  @override
  String get convContinueTitle => '이어서 대화하기';

  @override
  String convContinueLast(String said) {
    return '마지막 말: “$said”';
  }

  @override
  String get convContinue => '대화 이어가기';

  @override
  String get convStartNew => '새 대화 시작';

  @override
  String get convContinueNote =>
      '대화는 끝난 뒤 2시간까지 이어갈 수 있습니다. 이어가면 오늘의 대화 1회로 계산됩니다.';

  @override
  String get convNotContinued => '이전 대화를 이어갈 수 없었습니다. 새 대화를 시작하세요.';

  @override
  String get stepperLess => '하나 줄이기';

  @override
  String get stepperMore => '하나 늘리기';

  @override
  String get tripShareRow => '여행 동행과 공유';

  @override
  String get tripShareRowNote => '동행도 자신의 휴대폰에서 여행을 보고 바꿀 수 있습니다';

  @override
  String tripSharedWith(String names) {
    return '공유 대상: $names';
  }

  @override
  String get tripJoin => '공유된 여행에 참여';

  @override
  String get groupTitle => '이 여행 공유';

  @override
  String get groupIntro =>
      '초대한 사람은 자신의 휴대폰에서 이 여행을 보고 바꿀 수도 있습니다. 변경 사항은 각자의 휴대폰이 온라인일 때 모두에게 전달됩니다.';

  @override
  String get groupWhatShared => '공유되는 내용';

  @override
  String get groupShared => '여행 제목, 장소, 날짜, 일정과 예산, 여행자 이름, 공동 경비.';

  @override
  String get groupNotShared => '공유되지 않는 것: 지갑, 약, 어린이 카드, 귀가 확인, Lina와의 대화.';

  @override
  String get groupKeptBefore =>
      '공유 사본은 여행이 끝나고 30일 후까지(날짜 없는 여행은 1년) 또는 모두가 공유를 멈출 때까지 TravelBuddy 서버에 보관됩니다.';

  @override
  String groupKept(String date) {
    return '공유 사본은 $date에, 또는 모두가 공유를 멈추는 즉시 TravelBuddy 서버에서 삭제됩니다.';
  }

  @override
  String get groupYourName => '다른 사람에게 보일 내 이름';

  @override
  String get groupNameInvalid => '글자, 숫자, 공백, 점, 하이픈을 1~40자로 입력하세요.';

  @override
  String get groupShareButton => '이 여행 공유';

  @override
  String get groupInvite => '초대 코드';

  @override
  String groupInviteNote(String date) {
    return '초대하는 사람에게만 보내세요. 이 코드가 있으면 누구나 $date까지 참여할 수 있습니다.';
  }

  @override
  String get groupInviteSend => '초대 보내기';

  @override
  String get groupInviteCopy => '복사';

  @override
  String get groupInviteCopied => '초대를 복사했습니다';

  @override
  String get groupInviteNew => '새 초대 만들기';

  @override
  String get groupInviteNewNote => '이전 초대는 더 이상 작동하지 않습니다.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'TravelBuddy에서 내 여행 “$trip”에 참여해 줘: 여행 탭에서 “공유된 여행에 참여”를 선택하고 이 초대를 붙여넣어: $code';
  }

  @override
  String get groupMembers => '이 여행을 공유하는 사람';

  @override
  String groupMe(String name) {
    return '$name (나)';
  }

  @override
  String groupLeft(String names) {
    return '공유를 멈춘 사람: $names';
  }

  @override
  String get groupSyncNow => '지금 동기화';

  @override
  String groupUpToDate(String time) {
    return '최신 상태 · $time에 동기화됨';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보내지 않은 변경 $count개',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline => '연결이 없습니다. 변경 사항은 이 휴대폰에 남아 있다가 다시 온라인이 되면 전송됩니다.';

  @override
  String groupLastChange(String who, String time) {
    return '마지막 변경: $who, $time';
  }

  @override
  String get groupConflictsTitle => '두 휴대폰에서 변경됨';

  @override
  String groupConflictBody(String who) {
    return '변경한 사람: $who. 모두가 사용할 버전을 선택하세요.';
  }

  @override
  String get groupPartTrip => '제목, 장소, 날짜';

  @override
  String get groupPartPlan => '일정';

  @override
  String get groupPartBudget => '예산';

  @override
  String get groupPartCosts => '경비 통화';

  @override
  String get groupPartTraveler => '여행자';

  @override
  String get groupPartExpense => '경비';

  @override
  String groupMine(String value) {
    return '내 것: $value';
  }

  @override
  String groupTheirs(String value) {
    return '상대방 것: $value';
  }

  @override
  String get groupDeleted => '삭제됨';

  @override
  String get groupKeepMine => '내 것 유지';

  @override
  String get groupUseTheirs => '상대방 것 사용';

  @override
  String get groupLeave => '이 휴대폰에서 공유 멈추기';

  @override
  String get groupLeaveTitle => '이 여행 공유를 멈출까요?';

  @override
  String get groupLeaveBody =>
      '다른 사람의 변경 사항을 더 이상 받지 않고, 다른 사람도 내 변경 사항을 받지 않습니다. 여행은 지금 상태 그대로 이 휴대폰에 남습니다.';

  @override
  String get groupLeaveYes => '공유 멈추기';

  @override
  String get groupGone =>
      '이 여행은 더 이상 공유되지 않습니다. 다른 모든 사람이 공유를 멈췄거나 여행 후 공유 사본이 삭제되었습니다. 내 사본은 이 휴대폰에 남아 있습니다.';

  @override
  String get groupOff => '지금은 여행 공유를 사용할 수 없습니다. 이미 공유된 여행은 계속 동기화됩니다.';

  @override
  String get groupBusy => 'TravelBuddy 서버가 바쁩니다. 1분 후에 다시 시도하세요.';

  @override
  String get groupLimit =>
      '이 휴대폰은 오늘 공유하거나 참여할 수 있는 여행 수의 한도에 도달했습니다. 내일 다시 시도하세요.';

  @override
  String get groupInviteInvalid =>
      '이 초대는 작동하지 않습니다. 잘못 입력했거나, 새 초대로 바뀌었거나, 7일이 지났을 수 있습니다. 새 초대를 요청하세요.';

  @override
  String get groupFull => '이 여행은 이미 12명이 공유하고 있으며, 공유 여행의 최대 인원입니다.';

  @override
  String get groupTooLarge => '이 여행은 너무 커서 공유할 수 없습니다. 일정 또는 경비 목록이 너무 깁니다.';

  @override
  String get groupFailed => '실패했습니다. 다시 시도하세요.';

  @override
  String get groupJoinIntro =>
      '여행 동행이 보낸 초대를 붙여넣으세요. 그러면 여행이 내 휴대폰에 나타나고 변경 사항이 모두에게 전달됩니다.';

  @override
  String get groupJoinCode => '초대 코드';

  @override
  String get groupJoinButton => '여행에 참여';

  @override
  String get groupJoinBadCode => 'TravelBuddy 초대가 아닙니다. 초대는 TB1-로 시작합니다.';

  @override
  String groupJoined(String trip) {
    return '“$trip”에 참여했습니다.';
  }

  @override
  String get privacySharedTrips =>
      '공유된 여행: 공유 여행의 제목, 장소, 날짜, 일정, 예산, 여행자 이름과 경비, 그리고 공유하는 사람들의 이름은 여행이 끝나고 30일 후까지(날짜 없는 여행은 1년) 또는 모두가 공유를 멈출 때까지 TravelBuddy 서버에 보관됩니다.';

  @override
  String get groupWhereTitle => '모두 어디에 있나요';

  @override
  String get groupWhereRowNote => '서로 위치를 보여 주고 만날 장소를 정하세요';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명이 위치를 보여 주는 중',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => '만날 장소';

  @override
  String get groupPointNone => '아직 만날 장소가 없습니다. 모두 찾을 수 있도록 지금 서 있는 곳으로 정하세요.';

  @override
  String get groupPointSetHere => '여기를 만날 장소로 정하기';

  @override
  String get groupPointMoveHere => '여기로 옮기기';

  @override
  String get groupPointClear => '만날 장소 지우기';

  @override
  String groupPointAt(String time) {
    return '$time에 만나요';
  }

  @override
  String get groupPointNoTime => '시간 미정';

  @override
  String groupPointBy(String name, String time) {
    return '정한 사람: $name, $time';
  }

  @override
  String groupPointByYou(String time) {
    return '내가 정함, $time';
  }

  @override
  String get groupPointWalk => '걸어서 가기';

  @override
  String get groupPointDialogTitle => '지금 있는 곳을 만날 장소로';

  @override
  String get groupPointHereNote => '만날 장소는 지금 서 있는 곳입니다. 이 여행을 공유하는 모두에게 보입니다.';

  @override
  String get groupPointLabel => '부를 이름';

  @override
  String get groupPointLabelHint => '예: 시장 동문';

  @override
  String get groupPointLabelInvalid => '80자 이내로 이름을 지어 주세요.';

  @override
  String get groupPointTime => '만날 시간(선택)';

  @override
  String get groupPointPickTime => '시간 선택';

  @override
  String get groupPointRemoveTime => '시간 빼기';

  @override
  String get groupPointSave => '만날 장소 정하기';

  @override
  String get groupEveryone => '모두';

  @override
  String groupWalkToPoint(int minutes) {
    return '만날 장소까지 걸어서 약 $minutes분';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return '나에게서 걸어서 약 $minutes분';
  }

  @override
  String groupAway(String distance) {
    return '$distance 떨어짐';
  }

  @override
  String get groupUpdatedNow => '방금 업데이트됨';

  @override
  String groupUpdatedAgo(int minutes) {
    return '$minutes분 전 업데이트됨';
  }

  @override
  String groupLastSeen(String time) {
    return '마지막 확인 $time';
  }

  @override
  String get groupNotShowing => '위치를 보여 주지 않음';

  @override
  String get groupYouNotShowing => '내 위치를 보여 주지 않고 있습니다';

  @override
  String groupOnMap(String name) {
    return '지도에서 보기: $name';
  }

  @override
  String get groupWalkNote => '걷는 시간은 직선 거리로 어림한 값입니다. 실제 길은 지도 앱에서 볼 수 있습니다.';

  @override
  String get groupYourLocation => '내 위치';

  @override
  String get groupShowIntro =>
      '고른 시간 동안 다른 사람에게 내 위치를 보여 줍니다. 휴대폰에서 TravelBuddy가 열려 있을 때만 보내며, 시간이 되면 저절로 멈춥니다.';

  @override
  String groupShowHours(int hours) {
    return '$hours시간';
  }

  @override
  String get groupShowButton => '내 위치 보여 주기';

  @override
  String groupShowingUntil(String time) {
    return '$time까지 다른 사람이 내 위치를 볼 수 있습니다.';
  }

  @override
  String get groupShowingNote =>
      'TravelBuddy가 열려 있는 동안 보냅니다. 닫혀 있으면 다른 사람에게는 마지막으로 확인된 시간이 보입니다.';

  @override
  String get groupStopShowing => '내 위치 그만 보여 주기';

  @override
  String distMeters(String n) {
    return '${n}m';
  }

  @override
  String distKm(String n) {
    return '${n}km';
  }

  @override
  String distMiles(String n) {
    return '$n마일';
  }

  @override
  String get privacyGroupLocation =>
      '내 위치(공유 여행에 보여 주는 동안만): 위치는 그 여행을 공유하는 사람들을 위해 TravelBuddy 서버로 가며, 고른 시간이 끝나거나 그만 보여 주거나 여행에서 나가면 삭제됩니다. 만날 장소는 약속 시간 3시간 뒤(시간이 없으면 하루 뒤)에 삭제됩니다.';

  @override
  String get voteTitle => '그룹 결정';

  @override
  String get voteRowNote => '그룹에 물어보면 모두 각자 휴대폰으로 투표해요';

  @override
  String get voteNone => '아직 그룹에 한 질문이 없어요. 질문하면 모두 각자 휴대폰으로 투표해요.';

  @override
  String get voteAsk => '그룹에 물어보기';

  @override
  String get voteAskNew => '새로 물어보기';

  @override
  String voteAskedBy(String name) {
    return '질문: $name';
  }

  @override
  String get voteAskedByYou => '질문: 나';

  @override
  String voteClosesAt(String time) {
    return '투표 마감 $time';
  }

  @override
  String get voteOpenUntilCounted => '누군가 집계할 때까지 진행';

  @override
  String voteCountedBy(String name, String time) {
    return '집계: $name, $time';
  }

  @override
  String voteClosedAt(String time) {
    return '$time 마감';
  }

  @override
  String voteDecided(String option) {
    return '결정: $option';
  }

  @override
  String voteTie(String options) {
    return '동점: $options';
  }

  @override
  String get voteNoVotes => '아무도 투표하지 않았어요';

  @override
  String voteProgress(int voted, int total) {
    return '투표 참여: $total명 중 $voted명';
  }

  @override
  String voteWaitingFor(String names) {
    return '아직 투표 안 함: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count표',
      zero: '투표 없음',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return '집계 제외 · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => '내 투표';

  @override
  String get voteWithdraw => '내 투표 취소';

  @override
  String get voteCount => '지금 집계하기';

  @override
  String get voteNeedsTitle => '그룹 선택 시 필요 사항';

  @override
  String get voteNeedsNote =>
      '이 여행을 함께 공유하는 사람들에게 보여요. 맞지 않는다고 표시된 선택지는 집계에서 빠져요.';

  @override
  String get needStepFree => '계단 없는 접근';

  @override
  String get needVegetarian => '채식';

  @override
  String get needVegan => '비건';

  @override
  String get needHalal => '할랄';

  @override
  String get needGlutenFree => '글루텐 프리';

  @override
  String get voteChanged => '보는 동안 투표가 바뀌었어요. 이것이 최신 상태예요.';

  @override
  String get voteStillOpen =>
      '다른 사람의 질문이 아직 진행 중이에요. 먼저 집계하거나 마감될 때까지 기다려 주세요.';

  @override
  String get voteNewTitle => '그룹에 물어보기';

  @override
  String get voteNewQuestion => '질문';

  @override
  String get voteNewQuestionHint => '예: 오늘 저녁 어디서 먹을까?';

  @override
  String get voteNewOptions => '선택지';

  @override
  String voteNewOption(int n) {
    return '선택지 $n';
  }

  @override
  String get voteNewRemove => '이 선택지 삭제';

  @override
  String get voteNewDoesNotSuit => '맞지 않음:';

  @override
  String get voteNewNeedQuestion => '질문을 120자 이내로 써 주세요.';

  @override
  String get voteNewNeedOptions => '서로 다른 선택지를 두 개 이상, 각각 80자 이내로 써 주세요.';

  @override
  String get voteNewAdd => '선택지 추가';

  @override
  String get voteNewOpenFor => '투표 마감';

  @override
  String get voteForCounted => '집계할 때';

  @override
  String voteForMinutes(int minutes) {
    return '$minutes분 후';
  }

  @override
  String voteForHours(int hours) {
    return '$hours시간 후';
  }

  @override
  String get voteNewSend => '그룹에 보내기';

  @override
  String get privacyGroupVote =>
      '내 투표와 그룹 선택 시 필요 사항(공유한 여행에서만): 그 여행을 공유하는 사람들을 위해 TravelBuddy 서버로 전송돼요. 투표는 집계 하루 뒤에, 필요 사항은 바꾸거나 여행에서 나가거나 여행이 삭제될 때 함께 삭제돼요.';

  @override
  String get tapAskGroup => '그룹에 투표 요청';

  @override
  String get arrivalTitle => '도착 안내';

  @override
  String get arrivalRowNote => '첫날 밤, 긴급 번호, 돈. 오프라인에서도 작동합니다.';

  @override
  String arrivalIn(String country) {
    return '$country 도착';
  }

  @override
  String get arrivalSaved => '여기 있는 모든 정보는 휴대폰에 저장되어 연결 없이도 작동합니다.';

  @override
  String get arrivalStayTitle => '첫날 밤';

  @override
  String get arrivalStayNone =>
      '아직 지갑에 첫날 밤 예약이 없습니다. 출발 전에 추가하면 도착했을 때 여기에 있습니다.';

  @override
  String get arrivalStayAdd => '지갑에 예약 추가';

  @override
  String get arrivalDirections => '지도 앱에서 길 안내';

  @override
  String arrivalFaresNone(String country) {
    return '$country의 일반적인 택시 및 대중교통 요금은 아직 확인되지 않아 표시하지 않습니다.';
  }

  @override
  String get arrivalEmergencyTitle => '긴급 번호';

  @override
  String get arrivalMoneyTitle => '돈과 전화';

  @override
  String get arrivalCurrency => '현지 통화';

  @override
  String get arrivalCallingCode => '국가 번호';

  @override
  String arrivalFacts(String date) {
    return '통화와 국가 번호는 공개 자료 기준, $date 현재.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return '$country에서 현금과 SIM 또는 eSIM을 구할 곳은 아직 확인되지 않았습니다.';
  }

  @override
  String get arrivalScamsTitle => '사기와 관습';

  @override
  String arrivalScamsNone(String country) {
    return '$country의 흔한 사기와 현지 관습은 아직 검토되지 않아 추측하지 않고 표시하지 않습니다.';
  }

  @override
  String get arrivalNoCountry => 'TravelBuddy가 아직 이 여행의 국가를 알지 못해 안내가 없습니다.';

  @override
  String get sosTitle => '빠른 도움';

  @override
  String get sosSetupTitle => '조용한 SOS';

  @override
  String get sosHelpNote => '위치를 몰래 공유하는 방법, 가짜 전화, 긴급 번호';

  @override
  String get sosIntro =>
      '드러내 놓고 전화할 수 없을 때를 위해. 빠른 도움은 정해진 시간 동안 안전 연락처와 위치를 공유하고, 자리를 뜰 수 있도록 가짜 수신 전화를 보여 주며, 긴급 번호를 한 번의 탭으로 준비합니다. 소리를 내지 않으며 스스로 누구에게도 전화하지 않습니다.';

  @override
  String get sosHowTitle => '빠른 도움 여는 방법';

  @override
  String get sosHowIcon => '홈 화면의 TravelBuddy 아이콘을 길게 누른 다음 빠른 도움을 선택하세요';

  @override
  String get sosHowHelp => '또는 앱 아래쪽의 도움을 길게 누르세요';

  @override
  String get sosWhoTitle => '알림 받는 사람';

  @override
  String get sosNoContactSetup =>
      '아직 안전 연락처가 없습니다. 추가하세요: 상대가 이메일 주소를 한 번 확인하면, 빠른 도움을 사용할 때 내 위치 링크를 받습니다.';

  @override
  String get sosSetUp => '안전 연락처 추가';

  @override
  String get sosShareOffSetup =>
      '이메일 공유가 아직 켜지지 않았습니다. 그때까지 빠른 도움은 메시지로 위치를 보내도록 제안합니다.';

  @override
  String get sosShareFor => '위치 공유 시간';

  @override
  String sosMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get sosCallerTitle => '가짜 전화 발신자';

  @override
  String get sosCallerDefault => '집';

  @override
  String get sosCallerHint => '가짜 전화에 표시할 이름';

  @override
  String get sosTryCall => '가짜 전화 체험';

  @override
  String get sosTry => '빠른 도움 체험(아무것도 보내지 않음)';

  @override
  String get sosFakeCall => '가짜 수신 전화';

  @override
  String get sosNeverDials => '여기서는 아무것도 스스로 전화하지 않으며 페이지는 소리를 내지 않습니다.';

  @override
  String sosCounting(String name, int seconds) {
    return '$seconds초 후 $name님과 위치를 공유합니다';
  }

  @override
  String get sosCancel => '취소';

  @override
  String get sosCancelled => '취소했습니다. 아무것도 보내지 않았습니다.';

  @override
  String get sosStarting => '위치를 공유하는 중…';

  @override
  String sosSharing(String name, String time) {
    return '$time까지 $name님과 위치를 공유하는 중';
  }

  @override
  String sosSent(String name, String time) {
    return '$time에 $name님에게 이메일로 링크를 보냈습니다.';
  }

  @override
  String sosNotSent(String name) {
    return '$name님에게 이메일을 보내지 못했습니다. 메시지로도 위치를 보내세요.';
  }

  @override
  String get sosStop => '공유 중지';

  @override
  String get sosEnded => '공유를 중지했습니다. 더 이상 보내지 않습니다.';

  @override
  String get sosQueued => '연결이 없습니다. TravelBuddy가 열려 있는 동안 연결되는 즉시 위치를 공유합니다.';

  @override
  String get sosNoContact => '안전 연락처가 없어 이메일로 위치를 공유할 수 없습니다.';

  @override
  String sosNotConfirmed(String name) {
    return '$name님이 아직 이메일 주소를 확인하지 않아 아무것도 보낼 수 없습니다.';
  }

  @override
  String get sosShareOff => '이메일 공유가 아직 켜지지 않았습니다.';

  @override
  String get sosShareFailed => '이번에는 공유하지 못했습니다.';

  @override
  String get sosMessageNote => '메시지 앱으로 직접 위치를 보낼 수 있습니다.';

  @override
  String get sosSendMessage => '메시지로 위치 보내기';

  @override
  String sosMessage(String link, String time, int meters) {
    return '도움이 필요해요. 여기 있어요: $link ($time 기준, 약 ${meters}m 정확도).';
  }

  @override
  String get sosMessageNoPlace => '도움이 필요해요. 휴대폰이 제 위치를 찾지 못했어요.';

  @override
  String get sosTrialNote => '연습입니다. 누구에게도 아무것도 보내지 않습니다. 빠른 도움은 이렇게 보입니다.';

  @override
  String get fakeIncoming => '수신 전화';

  @override
  String get fakeAccept => '받기';

  @override
  String get fakeDecline => '거절';

  @override
  String get fakeEnd => '종료';

  @override
  String get privacySos =>
      '빠른 도움은 사용할 때만: 위치가 TravelBuddy 서버로 가고, 안전 연락처는 그 링크가 담긴 이메일 한 통을 받습니다. 위치는 앱이 열려 있는 동안 선택한 시간까지 업데이트되며 그 후 삭제됩니다.';
}
