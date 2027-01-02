// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => '你的向导是 AI 伙伴，而不是真人。';

  @override
  String get translationNotice => '此语言由 AI 翻译，尚未经过母语人士审校。';

  @override
  String get navCompanion => '向导';

  @override
  String get navTrip => '行程';

  @override
  String get navWallet => '票夹';

  @override
  String get navHelp => '求助';

  @override
  String get navMore => '更多';

  @override
  String get screenWelcome => '欢迎';

  @override
  String get screenCompanion => '向导';

  @override
  String get screenTripAndMap => '行程与地图';

  @override
  String get screenInterpreter => '口译';

  @override
  String get screenWalletAndScan => '票夹与扫描';

  @override
  String get screenHelpAndReminders => '求助与提醒';

  @override
  String get screenPassAndOffers => '通行证与优惠';

  @override
  String get screenSettings => '设置';

  @override
  String get purposeCompanion => '对话、口译、扫描或求助。当前行程始终可见。';

  @override
  String get purposeTrip => '你的行程、路线和下一步该做什么。';

  @override
  String get purposeInterpreter => '用对方的语言交谈，双方的话都会显示在屏幕上。';

  @override
  String get purposeWallet => '车票和通行证以原样保存，离线也能使用。';

  @override
  String get purposeHelp => '无需网络、无需购买通行证也能使用的紧急电话和帮助。';

  @override
  String get purposePass => '你的旅行通行证、已用额度，以及你愿意查看的优惠。';

  @override
  String get comingLater => '此功能将在后续测试版中提供。';

  @override
  String get helpFindNumbers => '任何国家的紧急电话';

  @override
  String get coverageTitle => 'TravelBuddy 能在哪里帮到你';

  @override
  String get coverageSubtitle => '所有国家和地区及其覆盖状态';

  @override
  String get coverageSearchHint => '搜索国家或地区';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString 个国家和地区，$languagesString 种语言。数据日期：$date。';
  }

  @override
  String get coverageLoadError => '无法读取覆盖数据。';

  @override
  String get layerAvailable => '可用，尚未审核';

  @override
  String get layerReviewed => '已由当地语言使用者审核';

  @override
  String get layerVerified => '已在真实旅行中验证';

  @override
  String get chipAvailable => '可用';

  @override
  String get chipReviewed => '已审核';

  @override
  String get chipVerified => '已验证';

  @override
  String get layerAvailableExplain => '应用在这里依靠公开数据和 AI 运行，尚无人针对此地进行核查。';

  @override
  String get layerReviewedExplain => '一位当地语言使用者已核查紧急、购买和安全相关信息。';

  @override
  String get layerVerifiedExplain => '已有真实旅行者在这里使用 TravelBuddy，核心流程运行正常。';

  @override
  String get fieldRegion => '地区';

  @override
  String get fieldCapital => '首都';

  @override
  String get fieldCallingCode => '国际区号';

  @override
  String get fieldCurrency => '货币';

  @override
  String get fieldLanguages => '官方语言';

  @override
  String get fieldTimeZones => '时区';

  @override
  String get emergencyTitle => '紧急电话';

  @override
  String get emergencyAllServices => '所有紧急服务';

  @override
  String get emergencyPolice => '警察';

  @override
  String get emergencyAmbulance => '救护车';

  @override
  String get emergencyFire => '消防';

  @override
  String get emergencyNotes => '备注';

  @override
  String get emergencyUnknown => '此地区的号码未知。请在需要之前向当地人询问或向运营商确认。';

  @override
  String get emergencyReviewed => '已与官方来源核对。';

  @override
  String emergencyUnreviewed(String date) {
    return '于 $date 取自公开来源；尚未经当地语言使用者核查。';
  }

  @override
  String emergencyCall(String number) {
    return '拨打 $number';
  }

  @override
  String get availabilityTitle => '可用性';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => '公共交通路线';

  @override
  String get valueUnknown => '未知';

  @override
  String get valueYes => '是';

  @override
  String get valueNo => '否';

  @override
  String get valueNone => '无';

  @override
  String get valuePartial => '部分';

  @override
  String get valueLimited => '有限';

  @override
  String get settingsLanguage => '应用语言';

  @override
  String get settingsLanguageSystem => '跟随手机';

  @override
  String get settingsTheme => '外观';

  @override
  String get themeSystem => '跟随手机';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get settingsTextSize => '文字大小';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => '减少动态效果';

  @override
  String get settingsReduceMotionHint => '减少动画，向导的面部保持静止。';

  @override
  String get settingsAbout => '关于与数据来源';

  @override
  String aboutVersion(String version) {
    return '版本 $version';
  }

  @override
  String get aboutData =>
      '国家数据改编自 mledoze/countries（Open Database License）。紧急电话改编自 Wikipedia（CC BY-SA 4.0）。时区数据来自 IANA Time Zone Database。';

  @override
  String get aboutLicences => '开源许可';

  @override
  String get welcomeHeadline => '无论去哪里，都有你的当地朋友';

  @override
  String get welcomeStart => '开始旅行';

  @override
  String get welcomeLater => '先随便看看';

  @override
  String get tripEmptyTitle => '还没有旅行';

  @override
  String get tripEmptyBody => '告诉 TravelBuddy 你要去哪里。不需要你的位置信息。';

  @override
  String get tripNew => '新旅行';

  @override
  String get tripEdit => '编辑旅行';

  @override
  String get tripDestination => '目的地';

  @override
  String get tripDestinationPick => '选择国家或地区';

  @override
  String get tripPlace => '你的第一站';

  @override
  String get tripPlaceHint => '城市、区域或地址，例如浅草';

  @override
  String get tripDates => '旅行日期';

  @override
  String get tripDatesNotSet => '尚未设定日期';

  @override
  String tripDatesRange(String start, String end) {
    return '$start 至 $end';
  }

  @override
  String get tripChooseDates => '选择日期';

  @override
  String get tripClearDates => '清除日期';

  @override
  String get tripTravelers => '同行的人';

  @override
  String get tripReplyLanguage => '向导和你说的语言';

  @override
  String get tripLocalLanguage => '与当地人口译的语言';

  @override
  String get languageSameAsApp => '与应用相同';

  @override
  String get tripSave => '保存旅行';

  @override
  String get tripDelete => '删除旅行';

  @override
  String tripDeleteConfirm(String title) {
    return '删除$title？同行人会保留。';
  }

  @override
  String get actionCancel => '取消';

  @override
  String get actionDelete => '删除';

  @override
  String get actionSave => '保存';

  @override
  String get tripActive => '当前旅行';

  @override
  String get tripMakeActive => '设为当前旅行';

  @override
  String get tripOtherTrips => '其他旅行';

  @override
  String get tripNeedsDestination => '请先选择目的地。';

  @override
  String tripOverlapWarning(String title) {
    return '这些日期与$title重叠。请确认打开的是正确的旅行。';
  }

  @override
  String get tripDataRecovered => '部分已保存的行程无法读取，已在本手机上单独保存。请检查你的行程并补充缺少的行程。';

  @override
  String get travelerAdd => '添加同行人';

  @override
  String get travelerName => '姓名';

  @override
  String get travelerLabel => '标签（可选）';

  @override
  String get travelerLabelHint => '例如：妈妈，或姓氏';

  @override
  String travelerDuplicate(String name) {
    return '已有名为 $name 的人。请添加标签，以免车票混淆。';
  }

  @override
  String get travelerStepFree => '需要无台阶路线';

  @override
  String get travelerYou => '你';

  @override
  String companionActiveTrip(String title) {
    return '当前旅行：$title';
  }

  @override
  String get companionNoTrip => '没有当前旅行。请在「行程」中选择或开始一个。';

  @override
  String get factLive => '实时';

  @override
  String get factScheduled => '时刻表';

  @override
  String get factCached => '最后已知';

  @override
  String get factEstimated => '估计';

  @override
  String get factUnknown => '未知';

  @override
  String factCheckedAt(String time) {
    return '$time 查询';
  }

  @override
  String factSource(String name) {
    return '来源：$name';
  }

  @override
  String get factLiveUnavailable => '实时状态不可用';

  @override
  String get medTitle => '服药提醒';

  @override
  String get medSubtitle => '按你自己的时间表准时提醒，离线也可用';

  @override
  String get medNotAdvice =>
      '提醒按你输入的时间表执行。TravelBuddy 不提供医疗建议。更改时间表前请咨询医生或药剂师。';

  @override
  String get medAdd => '添加服药提醒';

  @override
  String get medEmpty => '还没有服药提醒。';

  @override
  String get medLabel => '药品名称，与包装上完全一致';

  @override
  String get medInstructions => '医生或药剂师的用药说明';

  @override
  String get medInstructionsHint => '按你输入的原样保存，应用绝不会修改';

  @override
  String get medTimes => '时间';

  @override
  String get medAddTime => '添加时间';

  @override
  String get medZone => '这些时间所在的时区';

  @override
  String get medZoneInvalid => '请从列表中选择时区。';

  @override
  String get medUsePhoneZone => '使用本机时区';

  @override
  String get medNeedTime => '请至少添加一个时间。';

  @override
  String get medNeedLabel => '请输入药品名称。';

  @override
  String medSimilar(String label) {
    return '这与已保存的 $label 相似。确认前请核对两者。';
  }

  @override
  String get medReplacement => '旅行期间使用另一个时间表';

  @override
  String get medReplacementHint => '仅在医生或药剂师为这次旅行给了你一个时间表时使用。';

  @override
  String get medReview => '核对并确认';

  @override
  String get medReviewIntro => '请仔细读一遍。确认后才会开始提醒。';

  @override
  String get medConfirm => '确认并开启提醒';

  @override
  String get medChange => '修改';

  @override
  String get medDraft => '未确认：不会提醒';

  @override
  String get medOn => '提醒已开启';

  @override
  String get medTripScheduleActive => '正在使用旅行时间表';

  @override
  String get medToday => '前后 24 小时';

  @override
  String medPreview(String time, String place) {
    return '在$place是 $time';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return '在$place是次日 $time';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return '在$place是前一天 $time';
  }

  @override
  String get medStatusUpcoming => '即将到来';

  @override
  String get medStatusDue => '现在该服药';

  @override
  String get medStatusSnoozed => '已稍后提醒';

  @override
  String get medStatusTaken => '已服用';

  @override
  String get medStatusDismissed => '已关闭，未标记为已服用';

  @override
  String get medStatusMissed => '已错过。服用迟到的剂量前，请核对你的计划或咨询专业人士。';

  @override
  String get medTaken => '已服用';

  @override
  String get medSnooze => '10 分钟后提醒';

  @override
  String get medDismiss => '关闭';

  @override
  String get medShowNames => '在通知中显示药品名称';

  @override
  String get medShowNamesHint => '关闭时，锁屏只会显示“到你的日常事项时间了”。';

  @override
  String get medClockChange => '因时钟调整而移动';

  @override
  String get medDelete => '删除提醒';

  @override
  String medDeleteConfirm(String label) {
    return '删除 $label 及其记录？';
  }

  @override
  String get notifGenericTitle => '日常提醒';

  @override
  String get notifGenericBody => '到你的日常事项时间了。';

  @override
  String notifNamedTitle(String label) {
    return '该服用 $label 了';
  }

  @override
  String get medDeliveryOff => 'TravelBuddy 的通知已关闭，提醒只会在本应用内显示。你可以在手机设置中允许通知。';

  @override
  String get medDeliveryLate =>
      '这部手机的提醒可能会晚几分钟。如需准时提醒，请在手机设置中允许 TravelBuddy 使用闹钟和提醒。';

  @override
  String get medDeliveryNotAsked => '确认计划时，应用会请求发送通知的权限。';

  @override
  String get medRecovered => '部分已保存的服药提醒无法读取，已在本机另行保存。请检查列表并补充缺少的提醒。';

  @override
  String get medNextDoses => '确认后的下几次服药';

  @override
  String medLastTaken(String when) {
    return '最后标记为已服用：$when';
  }

  @override
  String medSwitchWarning(String when) {
    return '你在 $when 已标记服用过一次。服用此时间表的第一剂之前，请核对医生或药剂师的计划。';
  }

  @override
  String medScheduledUntil(String date) {
    return '手机提醒已设置到 $date。在此之前打开 TravelBuddy 即可设置后续提醒。';
  }

  @override
  String get medConfirmedInAppOnly => '已确认：提醒只在应用内显示';

  @override
  String get setAsideDelete => '删除单独保存的副本';

  @override
  String get saveFailed => '无法保存，请重试。';

  @override
  String get childCardLost => '我走丢了，请帮帮我。';

  @override
  String childCardName(String name) {
    return '我叫$name。';
  }

  @override
  String childCardAge(String age) {
    return '年龄：$age';
  }

  @override
  String childCardNotes(String notes) {
    return '过敏和医疗备注：$notes';
  }

  @override
  String childCardCall(String phone) {
    return '请打电话给我的父母：$phone';
  }

  @override
  String childCardStay(String stay) {
    return '我们住在：$stay';
  }

  @override
  String get childCardsTitle => '儿童卡片';

  @override
  String get childCardsSubtitle => '为走失儿童准备的当地语言卡片，可离线使用。';

  @override
  String get childCardAdd => '添加儿童';

  @override
  String get childCardEditTitle => '儿童卡片';

  @override
  String get childCardFieldName => '孩子的名字';

  @override
  String get childCardFieldAge => '年龄（选填）';

  @override
  String get childCardFieldNotes => '过敏和医疗备注（选填）';

  @override
  String get childCardFieldPhone => '家长电话号码';

  @override
  String get childCardFieldStay => '住宿地点（选填）';

  @override
  String get childCardPhotoTake => '拍照';

  @override
  String get childCardPhotoChoose => '选择照片';

  @override
  String get childCardPhotoRemove => '移除照片';

  @override
  String get childCardShare => '分享或打印';

  @override
  String get childCardNoTrip => '请选择一个当前行程，卡片也会用当地语言显示。';

  @override
  String childCardNoLocal(String language) {
    return '卡片暂不支持$language，因此以英语显示。';
  }

  @override
  String get childCardNeedName => '请输入孩子的名字。';

  @override
  String get childCardNeedPhone => '请输入可拨打的电话号码。';

  @override
  String get childCardAgeInvalid => '请输入 0 到 17 之间的年龄。';

  @override
  String childCardDeleteConfirm(String name) {
    return '删除$name的卡片？照片也会一并删除。';
  }

  @override
  String get childCardPrivacy =>
      '保存在这部手机上。除非你分享，TravelBuddy 不会发送到任何地方，但手机自身的备份可能会包含它。';

  @override
  String get childCardEmpty => '还没有儿童卡片。';

  @override
  String get childCardEdit => '编辑卡片';

  @override
  String get childCardRecovered => '部分已保存的儿童卡片无法读取，已在本手机上单独保存。请检查列表并补充缺少的卡片。';

  @override
  String get childCardShareFailed => '无法分享卡片，请重试。';

  @override
  String get childCardNoLocalKnown => '该目的地没有已知的当地语言，因此卡片以英语显示。';

  @override
  String get navToday => '今天';

  @override
  String get navTrips => '行程';

  @override
  String navTalk(String name) {
    return '认识$name';
  }

  @override
  String get aiGuideLabel => 'AI 向导';

  @override
  String get todayNoTrip => '我们去哪儿？';

  @override
  String get todayStartTrip => '开始行程';

  @override
  String get todaySeeTrip => '查看我的行程';

  @override
  String guideGreeting(String name) {
    return '你好！我是$name，你的 AI 向导。我会帮你认路、和人交流，让旅途更安全。';
  }

  @override
  String get guideHear => '听向导说话';

  @override
  String get guideStop => '停止';

  @override
  String get guidePreviewNote => '预览：您的 AI 向导的面孔，配合手机自带的语音。对话功能稍后推出。';

  @override
  String get guideVoiceFallback => '你的手机还没有这种语言的语音，所以向导在说英语。';

  @override
  String get todayPickTrip => '我们在哪个行程中？';

  @override
  String get todayChooseTrip => '选择行程';

  @override
  String get guideNoVoice => '这部手机没有安装可用的语音，因此向导只以字幕显示它说的话。';

  @override
  String get childCardDeleteWaiting => '照片仍在保存中，因此卡片尚未删除。请稍后再点“删除”。';

  @override
  String linaAndYou(String name) {
    return '$name和你';
  }

  @override
  String get linaAndYouHint => '她的名字、她怎么称呼你、她记得什么';

  @override
  String get guideNotPerson => '你的 AI 向导，不是真人';

  @override
  String get guideNameLabel => '她的名字';

  @override
  String guideNameHint(String name) {
    return '留空则使用 $name。';
  }

  @override
  String get callMeLabel => '她怎么称呼你';

  @override
  String get callMeNotSet => '未设置';

  @override
  String get callMeHint => '保存在这部手机上。手机自身的备份可能会包含它。';

  @override
  String get toneLabel => '她的说话方式';

  @override
  String get toneFriendly => '亲切';

  @override
  String get toneProfessional => '专业';

  @override
  String get tonePlayful => '活泼';

  @override
  String toneNote(String name) {
    return '等$name能和你对话时会使用这个设置。';
  }

  @override
  String memoriesTitle(String name) {
    return '$name记得的事';
  }

  @override
  String memoriesPrivacy(String name) {
    return '保存在这部手机上；手机自身的备份可能包含这些内容。你和$name对话时，她会在有帮助时读取，并随对话发送给 Google 的 Gemini。你可以随时删除任何一条。';
  }

  @override
  String get memoriesEmpty => '还没有内容。添加需要她记住的事，比如过敏或爱吃的东西。';

  @override
  String get memoryAdd => '添加';

  @override
  String get memoryAddHint => '例如：我对坚果过敏';

  @override
  String get memoryForget => '忘记这条';

  @override
  String get memoriesForgetAll => '全部忘记';

  @override
  String memoriesForgetAllConfirm(String name) {
    return '要让$name忘记她记得的所有事吗？此操作无法撤销。';
  }

  @override
  String get memoryForgotten => '已忘记';

  @override
  String get actionUndo => '撤销';

  @override
  String memoriesFull(String name) {
    return '$name最多记住 50 件事。删除一件才能添加新的。';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return '你好，$you！我是$name，你的 AI 向导。我会帮你认路、和人交流，让旅途更安全。';
  }

  @override
  String guideRecovered(String name) {
    return '$name记得的部分内容无法读取，已在这部手机上另行保存。请检查列表并补上缺少的内容。';
  }

  @override
  String get undoChangedSince => '之后已有更改，无法撤销。';

  @override
  String helpEmergencyIn(String country) {
    return '$country紧急求助';
  }

  @override
  String get helpNoTrip => '添加带目的地的行程后，这里会显示该国的紧急电话。任何国家的号码都在下方，一点即达。';

  @override
  String get helpAllCountries => '各国紧急电话';

  @override
  String get helpDialerNote => '按钮会打开手机拨号界面并填好号码，由你按下拨打。无网络也可用。';

  @override
  String helpCannotCall(String number) {
    return '此设备无法拨打电话。请用手机拨打$number。';
  }

  @override
  String helpAlsoNumbers(String number) {
    return '另可拨打：$number';
  }

  @override
  String faceTestOpen(String name) {
    return '试试$name的视频面孔（测试）';
  }

  @override
  String get faceTestTitle => '视频面孔（测试）';

  @override
  String faceTestNote(String name, int minutes) {
    return '测试一个用$name实时声音说话的逼真面孔。需要联网，每次最长 $minutes 分钟。';
  }

  @override
  String get faceTestStart => '开始';

  @override
  String faceTestSayHello(String name) {
    return '请$name打个招呼';
  }

  @override
  String get faceTestHelloPrompt => '请用一两句简短的话热情地跟我打招呼，并告诉我旅途中你能帮我做什么。';

  @override
  String get faceTestConnecting => '正在连接…';

  @override
  String get faceTestEnded => '本次已结束。';

  @override
  String get faceTestUnavailable => '视频面孔现在无法使用，请稍后再试。';

  @override
  String get faceTestLimit => '今天的视频面孔次数已用完，请明天再试。';

  @override
  String get faceTestOffline => '没有网络连接。请检查网络后重试。';

  @override
  String guideVoiceNote(String name) {
    return '联网时，$name使用自然的 AI 声音说话，否则使用你手机的声音。';
  }

  @override
  String convTalk(String name) {
    return '和$name对话';
  }

  @override
  String get convStart => '开始说话';

  @override
  String get convEnd => '结束对话';

  @override
  String get convConnecting => '正在连接…';

  @override
  String get convListening => '正在聆听…随时可以说话。';

  @override
  String convSpeaking(String name) {
    return '$name正在说话…';
  }

  @override
  String get convInterrupt => '打断';

  @override
  String get convEnded => '对话已结束。';

  @override
  String convUnavailable(String name) {
    return '现在无法与$name对话，请稍后再试。';
  }

  @override
  String get convLimit => '今天的对话次数已用完，请明天再试。';

  @override
  String convMicDenied(String name) {
    return 'TravelBuddy 的麦克风已关闭。你可以改为打字给$name，或在手机设置中允许使用麦克风。';
  }

  @override
  String convTypeHint(String name) {
    return '打字给$name';
  }

  @override
  String get convSend => '发送';

  @override
  String get convYou => '你';

  @override
  String convPrivacy(String name) {
    return '$name是 AI。你说的话会发送到 Google 的 Gemini 以获得回答；TravelBuddy 的服务器不会收到。';
  }

  @override
  String get walletIntro => '车票、通票和预订都保存在这部手机上，无需联网即可打开。';

  @override
  String get walletAdd => '添加车票或通票';

  @override
  String get walletEmpty => '这里还没有内容。添加车票、通票或预订的照片，随身携带。';

  @override
  String get walletSectionReady => '可以使用';

  @override
  String get walletSectionUpcoming => '即将可用';

  @override
  String get walletSectionPast => '已使用或已过期';

  @override
  String get walletKindTicket => '车票';

  @override
  String get walletKindPass => '通票';

  @override
  String get walletKindBooking => '预订';

  @override
  String get walletKindDocument => '证件';

  @override
  String get walletStatusValid => '有效';

  @override
  String get walletStatusUpcoming => '尚未生效';

  @override
  String get walletStatusExpired => '已过期';

  @override
  String get walletStatusUsed => '已使用';

  @override
  String walletExpiredBanner(String date) {
    return '已于$date过期，不再有效。';
  }

  @override
  String walletUpcomingBanner(String date) {
    return '$date起有效。';
  }

  @override
  String get walletUsedBanner => '你已标记为已使用。';

  @override
  String get walletMarkUsed => '标记为已使用';

  @override
  String get walletMarkNotUsed => '标记为未使用';

  @override
  String get walletEdit => '编辑';

  @override
  String get walletEditTitle => '车票或通票';

  @override
  String get walletFieldKind => '类型';

  @override
  String get walletFieldTitle => '名称';

  @override
  String get walletFieldTitleHint => '例如：东京到京都的火车';

  @override
  String get walletFieldHolder => '给谁用';

  @override
  String get walletFieldHolderHint => '如果是你自己的请留空';

  @override
  String get walletFieldNotes => '预订号、座位、备注';

  @override
  String get walletDates => '可用日期';

  @override
  String get walletDatesNone => '未设置日期';

  @override
  String get walletDatesChoose => '选择日期';

  @override
  String get walletDatesClear => '清除日期';

  @override
  String get walletNeedTitle => '请输入名称。';

  @override
  String get walletPrivacy => '只保存在这部手机上。照片按拍摄时原样保存。';

  @override
  String walletDeleteConfirm(String title) {
    return '删除$title及其照片？';
  }

  @override
  String get walletRecovered => '部分已保存的钱包项目无法读取，已另行保存在这部手机上。请检查列表并补上缺少的项目。';

  @override
  String get walletNoPhoto => '没有照片';

  @override
  String get walletPhotoHint => '双指张开可放大。如果扫描器读不出，请调高屏幕亮度。';

  @override
  String get walletDeleteWaiting => '照片仍在保存，因此未删除该项目。请稍后再试一次。';

  @override
  String walletForHolder(String name) {
    return '给$name';
  }

  @override
  String walletDatesFrom(String date) {
    return '$date起';
  }

  @override
  String walletDatesUntil(String date) {
    return '至$date';
  }

  @override
  String interpIntro(String name) {
    return '轮流说话，每次一句。$name会把每句话用另一种语言说出来，并显示在屏幕上。';
  }

  @override
  String get interpYouSpeak => '你说的语言';

  @override
  String get interpTheySpeak => '对方说的语言';

  @override
  String get interpChoose => '选择语言';

  @override
  String get interpSwap => '交换语言';

  @override
  String get interpSame => '请选择两种不同的语言。';

  @override
  String get interpStart => '开始口译';

  @override
  String get interpHeard => '听到的内容';

  @override
  String get interpTranslation => '译文';

  @override
  String get interpTypeHint => '输入文字翻译';

  @override
  String interpPrivacy(String name) {
    return '$name是人工智能，可能出错：涉及医疗、法律或安全的事项，请向专业人士确认。所说的内容会发送到 Google 的 Gemini 进行翻译；TravelBuddy 的服务器不会收到。';
  }

  @override
  String get tripFindFlights => '查找航班';

  @override
  String get tripFindStays => '查找住宿';

  @override
  String get tripHandoffNote => '将打开服务商自己的网站。价格、预订和付款均由对方负责；TravelBuddy 不参与预订。';

  @override
  String get tripHandoffFailed => '无法打开网站，请重试。';

  @override
  String get budgetTitle => '旅行预算';

  @override
  String get budgetOpen => '预算';

  @override
  String budgetCardTotal(String amount) {
    return '预算：$amount';
  }

  @override
  String get budgetCardNoDates => '已设预算：添加日期即可查看总额';

  @override
  String get budgetIntro => '你自己的估算，使用一种货币。TravelBuddy 会精确相加；预订网站上的价格可能不同。';

  @override
  String get budgetCurrency => '货币';

  @override
  String get budgetFlights => '机票，每人';

  @override
  String get budgetStay => '住宿，每晚';

  @override
  String get budgetTransport => '当地交通，每人每天';

  @override
  String get budgetFood => '餐饮，每人每天';

  @override
  String get budgetActivities => '活动和门票，合计';

  @override
  String budgetMargin(int percent) {
    return '预留应急：$percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => '小计';

  @override
  String budgetMarginLine(int percent) {
    return '预留 $percent%';
  }

  @override
  String get budgetTotal => '总计';

  @override
  String get budgetNeedDates => '添加旅行日期以计算晚数和天数。';

  @override
  String get budgetRemove => '删除预算';

  @override
  String get budgetBadAmount => '请使用不超过 100,000,000 的整数。';

  @override
  String get convTapToTalk => '点按说话';

  @override
  String get convTapToTalkHint => '适合嘈杂环境：麦克风只在“说话”和“完成”之间录音。';

  @override
  String get convSpeak => '说话';

  @override
  String get convDone => '完成';

  @override
  String get convTapToSpeakStatus => '准备好后点按“说话”。';

  @override
  String get interpShowCard => '全屏显示';

  @override
  String get privacyTitle => '你的数据和隐私';

  @override
  String get privacySubtitle => '哪些留在这部手机上、哪些会离开它，以及如何删除';

  @override
  String get privacyOnPhone => '只保存在这部手机上';

  @override
  String privacyMemories(String name) {
    return '$name记住的内容';
  }

  @override
  String get privacyLeaves => '只在你使用时才会离开手机的内容';

  @override
  String privacyLina(String name) {
    return '与$name对话和口译：你说的话会发送给 Google 的 Gemini 来回答或翻译，$name为回答你而从应用中读取的内容（例如旅行、票据、药品或她记住的事）也会一并发送。TravelBuddy 的服务器不会收到。';
  }

  @override
  String privacyFace(String name) {
    return '$name的视频形象：只有$name自己的声音会发送到 Simli，用来驱动她的面部。你的声音不会。';
  }

  @override
  String get privacyServer =>
      'TravelBuddy 的服务器：一个随机安装码，用于统计每日使用次数。没有姓名、行程或对话内容。';

  @override
  String get privacyBooking =>
      '查找航班和查找住宿：你搜索的内容（地点、日期、旅客人数）经由 TravelBuddy 的服务器发送给旅行服务商 Duffel；点按预订链接时会直接发送到该网站。在应用内预订时，旅客的姓名、出生日期、电子邮件和电话以同样的方式发送给 Duffel 以及航空公司或酒店。我们的服务器不保留任何内容。';

  @override
  String get privacyNoTracking => '没有广告，没有跟踪，没有分析。';

  @override
  String get privacyPermissions => '权限';

  @override
  String get privacyPermissionsText => '麦克风、相机、照片和通知会在首次需要时请求。你可以随时更改。';

  @override
  String get privacyOpenSettings => '打开手机设置';

  @override
  String get privacyDelete => '全部删除';

  @override
  String get privacyDeleteText => '删除“只保存在这部手机上”下列出的所有内容，包括照片、提醒和备份副本。设置保留。';

  @override
  String get privacyDeleteConfirm => '删除这部手机上的所有内容？此操作无法撤销。';

  @override
  String get privacyDeleted => '已全部删除。';

  @override
  String get rideTitle => '乘车记录';

  @override
  String get rideSubtitle => '乘坐出租车或网约车前：拍下车辆照片并记下车牌，可随时分享。';

  @override
  String get rideAdd => '记录一次乘车';

  @override
  String get rideEmpty => '还没有乘车记录。上车前，拍下车辆并记下车牌号。';

  @override
  String get ridePlate => '车牌号';

  @override
  String get rideCar => '车辆：颜色、车型、公司';

  @override
  String get rideDriver => '司机姓名（如有显示）';

  @override
  String get rideNeedPlate => '请输入车牌号。';

  @override
  String get rideShare => '分享给他人';

  @override
  String rideShareText(String time, String plate) {
    return '$time乘车：车牌号 $plate。';
  }

  @override
  String rideShareCar(String car) {
    return '车辆：$car。';
  }

  @override
  String rideShareDriver(String driver) {
    return '司机：$driver。';
  }

  @override
  String rideKept(int days) {
    return '在这部手机上保存 $days 天后删除。只有点按分享时才会分享。';
  }

  @override
  String get rideDeleteConfirm => '删除这条乘车记录及其照片？';

  @override
  String get meetTitle => '集合点';

  @override
  String get meetHint => '在人多的地方，约好走散后在哪里会合。在结束前，每张儿童卡都会显示它。';

  @override
  String get meetSet => '设置集合点';

  @override
  String get meetChange => '更改';

  @override
  String get meetRemove => '删除';

  @override
  String get meetPlace => '在哪里会合';

  @override
  String get meetPlaceHint => '例如：大厅的大钟下面';

  @override
  String get meetNote => '怎么找到（可选）';

  @override
  String get meetUntil => '显示到';

  @override
  String get meetUntil2h => '2 小时后';

  @override
  String get meetUntil4h => '4 小时后';

  @override
  String get meetUntilToday => '今天结束时';

  @override
  String get meetUntilTomorrow => '明天结束时';

  @override
  String get meetNeedPlace => '请填写在哪里会合。';

  @override
  String meetActive(String time) {
    return '至 $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return '集合点：$place';
  }

  @override
  String get costTitle => '共同花费';

  @override
  String get costOpen => '花费';

  @override
  String costCardTotal(String amount) {
    return '已花：$amount';
  }

  @override
  String get costIntro => '团队的花费，在你选择的人之间平均分摊。TravelBuddy 会精确计算，并显示谁欠谁多少。';

  @override
  String get costAdd => '添加一笔花费';

  @override
  String get costEmpty => '还没有花费。';

  @override
  String get costTotal => '总花费';

  @override
  String costOfBudget(String amount) {
    return '预算 $amount 中';
  }

  @override
  String costSettleIn(String currency) {
    return '以 $currency 结算';
  }

  @override
  String get costPeople => '谁付了，谁欠钱';

  @override
  String costGetsBack(String amount) {
    return '可收回 $amount';
  }

  @override
  String costOwes(String amount) {
    return '欠 $amount';
  }

  @override
  String get costEven => '已结清';

  @override
  String get costSettle => '结清方式';

  @override
  String costPays(String from, String to, String amount) {
    return '$from 付给 $to $amount';
  }

  @override
  String get costAllSettled => '大家都已结清。';

  @override
  String get costEditTitle => '花费';

  @override
  String get costWhat => '用途';

  @override
  String get costAmount => '金额';

  @override
  String costRate(String from, String to) {
    return '1 $from 合多少 $to';
  }

  @override
  String costRateNote(String date) {
    return '汇率由你在 $date 输入。';
  }

  @override
  String costRateNeeded(String currency) {
    return '请输入 $currency 的汇率。';
  }

  @override
  String get costPaidBy => '付款人';

  @override
  String get costSplit => '分摊人';

  @override
  String get costKind => '类型';

  @override
  String get costKindFlights => '机票';

  @override
  String get costKindStay => '住宿';

  @override
  String get costKindTransport => '交通';

  @override
  String get costKindFood => '餐饮';

  @override
  String get costKindActivities => '活动';

  @override
  String get costKindOther => '其他';

  @override
  String get costNeedTitle => '请填写用途。';

  @override
  String get costBadAmount => '请输入金额，例如 12.50。';

  @override
  String get costNeedSplit => '请选择分摊人。';

  @override
  String get costDeleteConfirm => '删除这笔花费？';

  @override
  String get costGetsBackShort => '可收回';

  @override
  String get costOwesShort => '欠款';

  @override
  String get helpMoreDetails => '更多号码';

  @override
  String linaDidChange(String name) {
    return '$name做了这项更改。';
  }

  @override
  String get tripPlan => '行程';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => '如何前往';

  @override
  String planDay(int n) {
    return '第 $n 天';
  }

  @override
  String planNote(String name, String date) {
    return '由$name于$date查找。地点、时间和价格可能变化：预订或出发前请核实。';
  }

  @override
  String get planSources => '来源';

  @override
  String get convSearchSuggestions => 'Google 搜索建议';

  @override
  String get planRemove => '删除行程';

  @override
  String get hereTitle => '你在哪里';

  @override
  String get hereSubtitle => '你的位置和地图链接，可给司机看或分享';

  @override
  String hereWithin(int meters) {
    return '误差约 $meters 米';
  }

  @override
  String hereAt(String time) {
    return '于 $time 定位';
  }

  @override
  String get hereOpenMaps => '在地图中打开';

  @override
  String get hereShare => '分享';

  @override
  String get hereUpdate => '重新定位';

  @override
  String get hereOff => '这台手机的定位已关闭。打开定位即可查看你在哪里。';

  @override
  String get hereDenied => 'TravelBuddy 无法使用你的位置。你可以在手机设置中允许。';

  @override
  String get hereFailed => '未能找到你的位置。请重试，最好在户外。';

  @override
  String get hereOpenSettings => '打开设置';

  @override
  String get hereFinding => '正在定位…';

  @override
  String privacyLocation(String name) {
    return '你的位置：仅在你或$name询问时随问题发送给 Google 的 Gemini；不保存在服务器上。';
  }

  @override
  String convShowLina(String name) {
    return '给$name看';
  }

  @override
  String get convPhotoTake => '拍照';

  @override
  String get convPhotoChoose => '选择照片';

  @override
  String get convPhotoPrompt => '看看这张照片，告诉我它是什么意思、我该怎么做。';

  @override
  String convPhotoShown(String name) {
    return '$name正在看这张照片';
  }

  @override
  String privacyCamera(String name) {
    return '给$name看的照片：仅在你点按“给她看”时发送给 Google 的 Gemini，从不保存。';
  }

  @override
  String guideVideoFace(String name) {
    return '$name的视频面孔';
  }

  @override
  String get guideVideoFaceHint => '关闭：她的声音更快开始，信号弱时也流畅。';

  @override
  String get dirTitle => '路线';

  @override
  String get dirFrom => '出发地';

  @override
  String get dirTo => '目的地';

  @override
  String get dirFromHere => '你现在的位置';

  @override
  String get dirModeDriving => '汽车或出租车';

  @override
  String get dirModeWalking => '步行';

  @override
  String get dirModeTransit => '公共交通';

  @override
  String get dirModeBicycling => '自行车';

  @override
  String get dirShare => '分享路线';

  @override
  String dirNote(String name) {
    return '$name的提示';
  }

  @override
  String get dirMapsNote => '地图、实时路况和时间会在你的地图应用中打开。';

  @override
  String walletShareTip(String name) {
    return '邮件或文件中的票：分享到 TravelBuddy，或用相机给$name看。';
  }

  @override
  String get dirMapByGoogle => '路线：Google';

  @override
  String dirMinutes(int n) {
    return '$n 分钟';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h 小时 $m 分钟';
  }

  @override
  String get placeDirections => '路线';

  @override
  String placePhotoBy(String author) {
    return '照片：$author';
  }

  @override
  String get placePhotosGoogle => '照片和地点信息来自 Google 地图';

  @override
  String privacyMaps(String name) {
    return '$name展示的地点和路线：地点名称或路线的起点和终点经由我们的服务器发送到 Google 地图，Google 的照片和地图从 Google 加载；不保存任何内容。';
  }

  @override
  String get extraTraffic => '交通警察';

  @override
  String get extraTourist => '游客求助';

  @override
  String get extraNonEmergency => '警察（非紧急）';

  @override
  String get extraMunicipal => '当地警察';

  @override
  String get extraCoastGuard => '海岸警卫队';

  @override
  String get extraSea => '海上救援';

  @override
  String get extraMountain => '山地救援';

  @override
  String get extraSearchRescue => '搜索救援';

  @override
  String get extraCivil => '民防';

  @override
  String get extraGas => '燃气泄漏';

  @override
  String get extraElectricity => '停电';

  @override
  String get extraWater => '供水紧急情况';

  @override
  String get extraPoison => '中毒急救';

  @override
  String get extraRoad => '道路救援';

  @override
  String get extraChildren => '儿童求助热线';

  @override
  String get extraCrisis => '心理危机热线';

  @override
  String get extraViolence => '家庭暴力求助';

  @override
  String get extraDoctor => '医生（非紧急）';

  @override
  String get extraForest => '森林火灾';

  @override
  String get extraDeaf => '聋人文字或短信热线';

  @override
  String get extraMobile => '从手机拨打';

  @override
  String get extraSourceEnglish => '来源中的其他信息（英文）';

  @override
  String talkLimitNext(String time) {
    return '今天的对话已用完。新的对话将于 $time 开始。';
  }

  @override
  String get talkLimitStill => '以下功能无需对话，离线也能用：';

  @override
  String get talkLimitHelp => '紧急电话';

  @override
  String get talkLimitWallet => '你的票据和证件';

  @override
  String get talkLimitToday => '今天的安排';

  @override
  String convLeft(int count) {
    return '今天剩余对话：$count';
  }

  @override
  String get extraAdvice => '紧急咨询热线';

  @override
  String helpDialKeypad(String number) {
    return '已复制 $number。iPhone 只能在拨号键盘上拨打含 # 或 * 的号码：打开“电话”，粘贴后拨打。';
  }

  @override
  String get extraFreeCall => '免费通话';

  @override
  String get extraPaidCall => '需支付通话费';

  @override
  String get photoCameraOff => 'TravelBuddy 的相机已关闭。可以改为选择照片，或在手机设置中允许使用相机。';

  @override
  String get photoLibraryOff => 'TravelBuddy 无法查看你的照片。可以改为拍照，或在手机设置中允许访问照片。';

  @override
  String get walletPhotoAdd => '添加一张照片';

  @override
  String get walletSectionDetails => '详细信息';

  @override
  String get medYourPlans => '你的药品';

  @override
  String get flightsTitle => '航班';

  @override
  String get flightsFrom => '出发地';

  @override
  String get flightsTo => '目的地';

  @override
  String get flightsChoosePlace => '选择机场或城市';

  @override
  String get flightsPlaceHint => '城市或机场';

  @override
  String get flightsPlaceNone => '没有这个名称的机场或城市。';

  @override
  String get flightsSwap => '交换出发地和目的地';

  @override
  String get flightsDates => '日期';

  @override
  String get flightsDepart => '出发';

  @override
  String get flightsReturn => '返程';

  @override
  String get flightsOneWay => '改为单程';

  @override
  String get flightsAddReturn => '添加返程航班';

  @override
  String get flightsWho => '旅客';

  @override
  String get flightsAdults => '成人';

  @override
  String flightsChildAge(int number) {
    return '儿童$number的年龄';
  }

  @override
  String get flightsAddChild => '添加儿童';

  @override
  String get flightsRemoveChild => '移除这名儿童';

  @override
  String get flightsCabin => '舱位';

  @override
  String get flightsCabinEconomy => '经济舱';

  @override
  String get flightsCabinPremium => '超级经济舱';

  @override
  String get flightsCabinBusiness => '商务舱';

  @override
  String get flightsCabinFirst => '头等舱';

  @override
  String get flightsNonstop => '仅直飞';

  @override
  String get flightsSearch => '搜索航班';

  @override
  String get flightsNeedPlaces => '请选择出发地和目的地。';

  @override
  String get flightsPaidToProvider => '票价直接来自航空公司，已含税费。款项通过我们的预订合作伙伴支付给航空公司。';

  @override
  String get flightsSearching => '正在向航空公司询价…';

  @override
  String get flightsNone => '没有符合的航班。';

  @override
  String get flightsNoneHint => '试试其他日期或附近机场，或允许中转。';

  @override
  String get flightsSortCheapest => '最便宜';

  @override
  String get flightsSortFastest => '最快';

  @override
  String get flightsSortEarliest => '最早';

  @override
  String get flightsNonstopLabel => '直飞';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '经停 $count 次',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位旅客',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件托运行李',
      zero: '无托运行李',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件手提行李',
      zero: '无手提行李',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => '可退票';

  @override
  String get flightsNotRefundable => '不可退票';

  @override
  String get flightsTotalIncluded => '所有人的总价，已含税费';

  @override
  String get flightsTestMode => '测试模式：服务商测试航空公司的示例票价。不会真实预订或扣款。';

  @override
  String get flightsOff => 'TravelBuddy 的航班搜索暂时不可用。Google 航班已为你填好这些日期。';

  @override
  String get flightsLimit => '今天的航班搜索次数已用完。请明天再试。';

  @override
  String get flightsOffline => '航空公司没有回应。请检查网络后重试。';

  @override
  String get flightsRetry => '重试';

  @override
  String get flightsOpenGoogle => '打开 Google 航班';

  @override
  String get flightsOfferGone => '此票价已不可用。请重新搜索当前票价。';

  @override
  String get flightsRefused => '航空公司未接受这些信息。请核对姓名和出生日期。';

  @override
  String get flightsUnconfirmed => '没有收到航空公司的回复。重试之前，请先查看邮箱是否有确认邮件。';

  @override
  String get flightsBookingOff =>
      'TravelBuddy 内预订即将开放。在此之前，请在航空公司或 Google 航班预订此票价。';

  @override
  String get flightsSearchAgain => '重新搜索';

  @override
  String get flightsReview => '核对并预订';

  @override
  String get flightsTotalToPay => '应付总额';

  @override
  String flightsTaxIncluded(String amount) {
    return '含税费 $amount';
  }

  @override
  String get flightsCheckingPrice => '正在向航空公司核对票价…';

  @override
  String flightsPriceChecked(String time) {
    return '已于 $time 向航空公司核对票价';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return '票价已从 $was 变为 $now。预订前请核对。';
  }

  @override
  String get flightsOutbound => '去程';

  @override
  String flightsLayover(String time, String place) {
    return '在$place转机 $time';
  }

  @override
  String flightsOperatedBy(String airline) {
    return '由$airline执飞';
  }

  @override
  String get flightsRules => '行李和规则';

  @override
  String get flightsChanges => '改签';

  @override
  String get flightsRefunds => '退票';

  @override
  String get flightsRuleYes => '允许';

  @override
  String flightsRuleFee(String amount) {
    return '允许，手续费 $amount';
  }

  @override
  String get flightsRuleNo => '不允许';

  @override
  String get flightsRuleAsk => '请咨询航空公司';

  @override
  String flightsTraveler(int number) {
    return '旅客 $number';
  }

  @override
  String get flightsAdult => '成人';

  @override
  String get flightsChild => '儿童';

  @override
  String get flightsNamesAsPassport => '姓名须与护照完全一致。';

  @override
  String get flightsTitleField => '称谓';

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
  String get flightsGivenNames => '名';

  @override
  String get flightsFamilyName => '姓';

  @override
  String get flightsBornOn => '出生日期';

  @override
  String get flightsSex => '性别（与护照一致）';

  @override
  String get flightsFemale => '女';

  @override
  String get flightsMale => '男';

  @override
  String get flightsContact => '航空公司联系方式';

  @override
  String get flightsContactHint => '航空公司会把航班变动和延误通知发到这里。';

  @override
  String get flightsEmail => '电子邮件';

  @override
  String get flightsPhone => '手机号码（含国家代码）';

  @override
  String get flightsAccept => '我已核对姓名，并接受航空公司的运输条款。';

  @override
  String get flightsConditions => '航空公司运输条款';

  @override
  String get flightsMissing => '请填写每位旅客的信息后再预订。';

  @override
  String get flightsBadEmail => '请输入有效的电子邮件地址。';

  @override
  String get flightsBadPhone => '请输入以 + 和国家代码开头的手机号码。';

  @override
  String get flightsAcceptFirst => '请勾选以接受航空公司的条款。';

  @override
  String flightsBook(String amount) {
    return '以 $amount 预订';
  }

  @override
  String get flightsBooking => '正在向航空公司预订…';

  @override
  String get flightsBooked => '预订成功';

  @override
  String get flightsReference => '预订编号';

  @override
  String flightsReferenceHint(String airline) {
    return '用于在$airline办理值机和管理预订。';
  }

  @override
  String get flightsCopy => '复制预订编号';

  @override
  String get flightsCopied => '已复制预订编号';

  @override
  String get flightsTotalPaid => '实付总额';

  @override
  String get flightsSavedWallet => '已连同预订编号保存到你的钱包。';

  @override
  String get flightsDone => '完成';

  @override
  String flightsWalletTitle(String from, String to) {
    return '$from至$to航班';
  }

  @override
  String get flightsTestBooking => '测试预订：不是真实机票。';

  @override
  String flightsHours(int h) {
    return '$h 小时';
  }

  @override
  String get travelerChild => '18岁以下儿童';

  @override
  String get travelerChildAge => '现在的年龄';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age岁',
      zero: '不满1岁',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age岁';
  }

  @override
  String get staysTitle => '酒店';

  @override
  String get staysWhere => '住在哪里';

  @override
  String get staysChoosePlace => '选择城市或区域';

  @override
  String get staysSearch => '搜索酒店';

  @override
  String get staysNeedPlace => '请选择您想住的地方。';

  @override
  String get staysTooLong => '一次住宿最多 30 晚。';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 间客房',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => '客房数';

  @override
  String get staysPaidToProvider => '价格直接来自酒店，为整个住宿期间的总价。付款通过我们的预订合作伙伴支付给酒店。';

  @override
  String get staysSearching => '正在向酒店询价…';

  @override
  String get staysTestMode => '测试模式：来自供应商测试系统的示例酒店。不会真正预订或扣款。';

  @override
  String get staysSortRating => '评分最高';

  @override
  String get staysNone => '这些日期此处没有找到酒店。请尝试其他日期或附近区域。';

  @override
  String get staysOpenBookingCom => '打开 Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights 晚总价，含税',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '另在酒店支付 $amount';
  }

  @override
  String staysStars(int count) {
    return '$count 星级酒店';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条评价',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => '选择客房';

  @override
  String staysCheckInAfter(String time) {
    return '$time 起入住';
  }

  @override
  String staysCheckOutBefore(String time) {
    return '$time 前退房';
  }

  @override
  String get staysNoRooms => '这些日期已无空房。请尝试其他日期或其他酒店。';

  @override
  String get staysRoom => '客房';

  @override
  String get staysLocalTimes => '时间按您手机的时区显示。';

  @override
  String get staysRoomOnly => '仅住宿';

  @override
  String get staysBreakfast => '含早餐';

  @override
  String get staysHalfBoard => '含早餐和晚餐';

  @override
  String get staysFullBoard => '含三餐';

  @override
  String get staysAllInclusive => '全包';

  @override
  String staysFreeCancelUntil(String when) {
    return '$when 前免费取消';
  }

  @override
  String get staysPartRefund => '可部分退款';

  @override
  String get staysNoRefund => '不可退款';

  @override
  String get staysPayAtHotel => '到店支付';

  @override
  String get staysChoose => '选择此客房';

  @override
  String get staysYourStay => '您的住宿';

  @override
  String get staysCancellation => '取消';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$when 前取消可退 $amount';
  }

  @override
  String staysDueAtHotel(String amount) {
    return '另在酒店支付 $amount（例如城市税）';
  }

  @override
  String get staysChecking => '正在与酒店核对价格…';

  @override
  String staysChecked(String time) {
    return '已于 $time 与酒店核对价格';
  }

  @override
  String get staysBookingSoon =>
      'TravelBuddy 内预订即将开放。在此之前，请在 Booking.com 预订此客房；日期和人数已填好。';

  @override
  String get staysPayAtHotelNote => '此价格需到店支付，因此需向酒店预订：Booking.com 已填好您的日期和人数。';

  @override
  String get staysLeadGuest => '入住人';

  @override
  String get staysLeadGuestHint => '客房将以此姓名预订。入住时请携带姓名一致的证件。';

  @override
  String get staysRequests => '给酒店的要求（可选）';

  @override
  String get staysRequestsHint => '例如安静的房间或晚到。请勿填写健康信息。';

  @override
  String get staysAccept => '我已核对姓名和日期，并接受酒店的取消条款。';

  @override
  String get staysAcceptFirst => '请勾选以确认姓名、日期和取消条款。';

  @override
  String get staysOtherRooms => '其他客房';

  @override
  String get staysBooking => '正在向酒店预订…';

  @override
  String get staysReferenceHint => '入住时出示，并用它与酒店管理预订。';

  @override
  String get staysTestBooking => '测试预订：并非真实预订。';

  @override
  String get planNone => '这次旅行还没有计划';

  @override
  String planNoneBody(String name) {
    return '请$name来规划：她的计划和来源会显示在这里。';
  }

  @override
  String costYouPay(String to, String amount) {
    return '你付给 $to $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from 付给你 $amount';
  }

  @override
  String get hereTypeLabel => '或输入你所在的位置';

  @override
  String get hereTypeHint => '街道、车站或地标，并写上城市';

  @override
  String get hereTypeUse => '使用这个地点';

  @override
  String hereTypedNote(String name) {
    return '这是你输入的地点。在允许手机定位之前，$name会使用它。';
  }

  @override
  String get hereTypeAgain => '输入其他地点';

  @override
  String get tripDraftRestored => 'TravelBuddy 关闭时你正在添加这次旅行。你输入的内容都还在。';

  @override
  String get tripDraftStartOver => '重新开始';

  @override
  String get rideIdPhoto => '司机证件（可选）';

  @override
  String get rideIdPhotoNote => '司机出示证件时，拍下照片有助于日后找到这辆车。';

  @override
  String get ridePlace => '上车地点（可选）';

  @override
  String rideSharePlace(String place) {
    return '上车地点：$place';
  }

  @override
  String tapTitle(String name) {
    return '$name需要你的确认';
  }

  @override
  String get tapConfirm => '确认';

  @override
  String get tapNotNow => '暂不';

  @override
  String get tapRemember => '记住这一条';

  @override
  String get tapForgetAll => '忘记所有记住的内容';

  @override
  String get tapAddTraveler => '为旅行添加同行者';

  @override
  String get tapDeleteTrip => '删除这次旅行';

  @override
  String get tapSaveWallet => '保存到票夹';

  @override
  String get tapMarkUsed => '标记为已使用';

  @override
  String get tapMarkNotUsed => '标记为未使用';

  @override
  String get tapDeleteWallet => '从票夹删除';

  @override
  String get tapSaveChildCard => '保存儿童卡片';

  @override
  String get tapDeleteChildCard => '删除儿童卡片';

  @override
  String get tapConfirmMedicine => '确认药品并开启提醒';

  @override
  String get tapDeleteMedicine => '删除药品及其记录';

  @override
  String get tapRecordDose => '记录服药';

  @override
  String get tapMedicineNames => '更改提醒中药品名称的显示方式';

  @override
  String get tapSetting => '更改设置';

  @override
  String get tapDeleteAll => '删除这部手机上的所有内容';

  @override
  String get tapDiscardSetAside => '删除恢复后保留的副本';

  @override
  String get tapGoAhead => '继续';

  @override
  String get lostTitle => '钱包或银行卡丢失';

  @override
  String get lostSubtitle => '冷静地按顺序处理';

  @override
  String get lostIntro => '一次一步。完成一步就点一下。';

  @override
  String get lostDanger => '遇到危险或受伤？先拨打紧急电话。';

  @override
  String get lostEmergencyNumbers => '紧急电话';

  @override
  String get lostFindPolice => '最近的派出所';

  @override
  String get lostStepSearch => '检查包和口袋，回想最后一次付款的地方。如果是商店或出租车，给他们打电话。';

  @override
  String get lostStepBlock => '现在就冻结银行卡，即使钱包可能找回：在银行的应用里，或拨打其网站上的电话。';

  @override
  String get lostStepPolice => '到最近的派出所报案，并索取报案编号：银行和保险公司会要。';

  @override
  String get lostStepPassport => '如果护照或身份证件在里面，请联系本国大使馆或领事馆补办。';

  @override
  String get lostStepWallet => '票夹里的车票、通行证和预订仍在这部手机上。';

  @override
  String get tapKeepsPhoto => '你展示的照片会作为原件保存。';

  @override
  String get staysWho => '入住人';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位入住人',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => '请填写入住人姓名后预订。';

  @override
  String get privacyExport => '导出我的数据';

  @override
  String privacyExportText(String name) {
    return '一个文件，包含你的行程、同行者、票夹、儿童卡、乘车记录、药品以及$name记住的内容，并附照片。由你选择保存或发送到哪里；TravelBuddy 不会把它发送到任何地方。';
  }

  @override
  String get privacyExportSubject => '我的 TravelBuddy 数据';

  @override
  String get privacyExportFailed => '无法生成文件，请重试。';

  @override
  String get familyTitle => '亲子需求';

  @override
  String get familySubtitle => '附近的厕所、母婴室、哺乳室';

  @override
  String get familyIntro =>
      '每个按钮都会在地图应用中打开你附近的地点。营业时间、无障碍情况和评价以地图应用显示为准，请在那里确认。';

  @override
  String get familyOpensMaps => '在地图应用中打开附近';

  @override
  String get familyToilets => '厕所';

  @override
  String get familyChanging => '婴儿换尿布室';

  @override
  String get familyNursing => '哺乳室';

  @override
  String get familyPharmacy => '药店';

  @override
  String get familyPlayground => '游乐场';

  @override
  String get familyFood => '适合带孩子的餐厅';

  @override
  String familyStroller(String name) {
    return '推婴儿车出行：请让$name规划路线。她会提醒只有楼梯的车站或路线；如果来源没说明有没有电梯，她会说“不清楚”。';
  }

  @override
  String familyFares(String name) {
    return '儿童票价和免票年龄因运营方而异。除非$name给出来源，否则她会把儿童票价标为估计。';
  }

  @override
  String get walletCancelBooking => '取消预订';

  @override
  String get walletCancelTitle => '取消这个预订？';

  @override
  String walletCancelRefund(String amount) {
    return '航空公司退款$amount。';
  }

  @override
  String get walletCancelNoRefund => '此票价不退款。';

  @override
  String get walletCancelRefundUnknown => '航空公司尚未说明退款金额。';

  @override
  String get walletCancelToPayment => '退回到预订时的付款方式。';

  @override
  String get walletCancelToVoucher => '以航空公司代金券形式退回，而不是现金。';

  @override
  String get walletCancelCredits => '航空公司还会发放可用于以后航班的额度。';

  @override
  String walletCancelUntil(String time) {
    return '这些条件有效至$time。';
  }

  @override
  String get walletCancelTest => '测试预订：没有人付款，因此不会有资金变动。';

  @override
  String get walletCancelKeep => '保留预订';

  @override
  String get walletCancelled => '预订已取消。';

  @override
  String walletCancelledNote(String amount) {
    return '已在航空公司取消。退款：$amount';
  }

  @override
  String get walletStatusCancelled => '已取消';

  @override
  String walletCancelledBanner(String date) {
    return '已于$date在航空公司取消。';
  }

  @override
  String get walletCancelNotYours => '此预订是在另一部手机上完成的。请凭预订编号向航空公司取消。';

  @override
  String get walletCancelRefused => '航空公司无法在这里取消。请凭预订编号联系航空公司。';

  @override
  String get walletCancelExpired => '这些条件已过期。请重新查询当前条件。';

  @override
  String get walletCancelOffline => '航空公司没有响应。没有取消任何内容，请重试。';

  @override
  String get walletCancelUnconfirmed => '回复在途中丢失。重试前请先查看邮件：预订可能已被取消。';

  @override
  String get walletCancelLimit => '此手机今天请求次数过多。请明天再试。';

  @override
  String get walletCancelOff => '目前无法在 TravelBuddy 中取消。请凭预订编号联系航空公司。';

  @override
  String get checkInTitle => '报平安';

  @override
  String get checkInSubtitle => '如果你没按时报平安，信任的人会收到邮件';

  @override
  String get checkInIntro =>
      '独自出门？设定一个时间。如果到时没多久你还没报平安，你的联系人会收到一封邮件，里面有你的计划，还可以附上你所在的位置。由 TravelBuddy 服务器发送，所以即使手机关机或丢失也能送达。';

  @override
  String get checkInOff => '报平安提醒尚未开启。开启后，你可以在这里设置。';

  @override
  String get checkInWho => '通知谁';

  @override
  String get checkInYourName => '对方认识的你的名字';

  @override
  String get checkInContactName => '对方的名字';

  @override
  String get checkInContactEmail => '对方的邮箱';

  @override
  String get checkInNameInvalid => '只能使用文字字母。';

  @override
  String get checkInEmailInvalid => '请输入邮箱地址。';

  @override
  String get checkInAsk => '请对方确认';

  @override
  String checkInAsked(String contact) {
    return '已给$contact发送链接。对方在邮件中点击“确认”后即可开始。';
  }

  @override
  String get checkInRecheck => '再次检查';

  @override
  String checkInConfirmed(String contact) {
    return '$contact已确认邮箱地址。';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact已停止接收 TravelBuddy 的邮件。请选择其他人。';
  }

  @override
  String get checkInWhen => '你何时报平安？';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours 小时';
  }

  @override
  String get checkInPickTime => '选择时间';

  @override
  String checkInDueText(String time) {
    return '请在 $time 前报平安';
  }

  @override
  String get checkInTimeInvalid => '请选择从现在起 5 分钟到 24 小时之间的时间。';

  @override
  String get checkInGrace => '多久后发邮件';

  @override
  String checkInGraceText(String contact, int minutes) {
    return '如果到点后 $minutes 分钟你还没报平安，$contact会收到一封邮件。';
  }

  @override
  String get checkInPlan => '你的计划（可选）';

  @override
  String get checkInPlanHint => '你要去哪里，怎么回来';

  @override
  String get checkInShare => '附上我的位置';

  @override
  String get checkInShareText => '仅在你错过报平安时发送：你最后已知的位置，以及其时间和精度。';

  @override
  String get checkInStart => '开始报平安';

  @override
  String get checkInChannels => '通知方式';

  @override
  String checkInChannelEmail(String contact) {
    return '发邮件给$contact';
  }

  @override
  String get checkInChannelEmailAny => '邮件';

  @override
  String get checkInChannelSms => '短信（SMS）';

  @override
  String get checkInChannelApp => '对方 TravelBuddy 应用内通知';

  @override
  String get checkInReady => '已就绪';

  @override
  String get checkInNotAvailable => '暂不可用';

  @override
  String checkInSentAt(String time) {
    return '已于 $time 发送';
  }

  @override
  String get checkInNotSent => '无法发送';

  @override
  String get checkInBy => '报平安截止';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return '还剩 $hours 小时 $minutes 分钟';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return '还剩 $minutes 分钟';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return '如果你没报平安，$contact会在 $time 收到邮件。';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return '报平安时间已过。现在就报平安，否则$contact会在 $time 收到邮件。';
  }

  @override
  String get checkInSafe => '我很安全：结束';

  @override
  String get checkInExtend => '延长 30 分钟';

  @override
  String get checkInEnded => '已结束报平安。未发送任何内容。';

  @override
  String checkInEndedAfterAlert(String contact) {
    return '已结束报平安。请告诉$contact你很安全。';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return '你错过了报平安。$contact已于 $time 收到邮件。';
  }

  @override
  String checkInMissedFailed(String contact) {
    return '你错过了报平安，但发给$contact的邮件未能发送。如需帮助，请拨打当地紧急电话。';
  }

  @override
  String checkInLastHeard(String time) {
    return '服务器最后一次收到这部手机的消息是在 $time。';
  }

  @override
  String get checkInReminders => '这部手机会在报平安时间前提醒你。';

  @override
  String get checkInRemindersOff => '通知已关闭，这部手机不会提醒你。请留意时间。';

  @override
  String get checkInNoLocation => '无法读取你的位置，因此未附上。';

  @override
  String get checkInReminderTitle => '该报平安了';

  @override
  String checkInReminderSoonTitle(String time) {
    return '请在 $time 前报平安';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return '打开 TravelBuddy 并点击“我很安全”，否则$contact会在 $time 收到邮件。';
  }

  @override
  String get checkInChannelName => '报平安提醒';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact还没有确认。请让对方打开邮件并点击“确认”。';
  }

  @override
  String get checkInTroubleGone => '服务器上已没有这次报平安，它已结束。';

  @override
  String get checkInTroubleLimit => '这部手机已达到今天的上限。请明天再试。';

  @override
  String get checkInTroubleOffline => '没有网络连接。未做任何更改：联网后再试。';

  @override
  String get checkInTroubleBusy => '服务器繁忙。未做任何更改：请稍后再试。';

  @override
  String get checkInTroubleRejected => '操作未成功。未做任何更改。';

  @override
  String checkInDeleteNote(String contact) {
    return '会先结束你的报平安：$contact不会收到邮件。';
  }

  @override
  String get privacyCheckIn =>
      '报平安：进行期间，你的名字、联系人的名字和邮箱、你的计划，以及你选择附上的位置会发送到 TravelBuddy 服务器。如果你错过报平安，联系人会在一封邮件中收到这些信息。报平安结束后服务器会删除它（错过的在一天后删除）；联系人的邮箱在一年未使用后，或对方停止接收邮件时立即被删除。';

  @override
  String get convContinueTitle => '从上次中断处继续';

  @override
  String convContinueLast(String said) {
    return '最后一句：“$said”';
  }

  @override
  String get convContinue => '继续对话';

  @override
  String get convStartNew => '开始新的对话';

  @override
  String get convContinueNote => '对话结束后 2 小时内可以继续。继续对话会计为今天的一次对话。';

  @override
  String get convNotContinued => '无法继续之前的对话。请开始新的对话。';

  @override
  String get stepperLess => '减少一个';

  @override
  String get stepperMore => '增加一个';

  @override
  String get tripShareRow => '与旅伴共享';

  @override
  String get tripShareRowNote => '他们会在自己的手机上看到此行程，也可以修改';

  @override
  String tripSharedWith(String names) {
    return '已与 $names 共享';
  }

  @override
  String get tripJoin => '加入共享行程';

  @override
  String get groupTitle => '共享此行程';

  @override
  String get groupIntro => '你邀请的人会在自己的手机上看到此行程，也可以修改。各人手机联网时，修改会同步给所有人。';

  @override
  String get groupWhatShared => '共享的内容';

  @override
  String get groupShared => '行程的标题、地点和日期，行程安排和预算，旅行者姓名以及共同费用。';

  @override
  String get groupNotShared => '绝不共享：你的钱包、药品、儿童卡片、报平安记录以及与 Lina 的对话。';

  @override
  String get groupKeptBefore =>
      '共享副本会保存在 TravelBuddy 服务器上，直到行程结束后 30 天（无日期的行程为一年），或直到所有人都停止共享。';

  @override
  String groupKept(String date) {
    return '共享副本将于 $date 从 TravelBuddy 服务器删除，或在所有人停止共享后立即删除。';
  }

  @override
  String get groupYourName => '你的名字（其他人看到的）';

  @override
  String get groupNameInvalid => '请使用 1 到 40 个字母、数字、空格、点或连字符。';

  @override
  String get groupShareButton => '共享此行程';

  @override
  String get groupInvite => '邀请码';

  @override
  String groupInviteNote(String date) {
    return '只发送给你邀请的人：持有邀请码的任何人都可以在 $date 之前加入。';
  }

  @override
  String get groupInviteSend => '发送邀请';

  @override
  String get groupInviteCopy => '复制';

  @override
  String get groupInviteCopied => '邀请已复制';

  @override
  String get groupInviteNew => '生成新邀请';

  @override
  String get groupInviteNewNote => '之前的邀请将失效。';

  @override
  String groupInviteMessage(String trip, String code) {
    return '在 TravelBuddy 加入我的行程“$trip”：在“行程”标签中选择“加入共享行程”，然后粘贴此邀请：$code';
  }

  @override
  String get groupMembers => '共享此行程的人';

  @override
  String groupMe(String name) {
    return '$name（你）';
  }

  @override
  String groupLeft(String names) {
    return '已停止共享：$names';
  }

  @override
  String get groupSyncNow => '立即同步';

  @override
  String groupUpToDate(String time) {
    return '已是最新 · $time 同步';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项修改待发送',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline => '没有网络。你的修改保存在本机，恢复联网后会发送。';

  @override
  String groupLastChange(String who, String time) {
    return '最后修改：$who，$time';
  }

  @override
  String get groupConflictsTitle => '在两部手机上都修改了';

  @override
  String groupConflictBody(String who) {
    return '$who 也修改了此项。请选择所有人保留的版本。';
  }

  @override
  String get groupPartTrip => '标题、地点和日期';

  @override
  String get groupPartPlan => '行程安排';

  @override
  String get groupPartBudget => '预算';

  @override
  String get groupPartCosts => '费用币种';

  @override
  String get groupPartTraveler => '旅行者';

  @override
  String get groupPartExpense => '费用';

  @override
  String groupMine(String value) {
    return '我的：$value';
  }

  @override
  String groupTheirs(String value) {
    return '对方的：$value';
  }

  @override
  String get groupDeleted => '已删除';

  @override
  String get groupKeepMine => '保留我的';

  @override
  String get groupUseTheirs => '使用对方的';

  @override
  String get groupLeave => '在本机停止共享';

  @override
  String get groupLeaveTitle => '停止共享此行程？';

  @override
  String get groupLeaveBody => '你将不再收到其他人的修改，他们也不会再收到你的修改。行程会以现在的样子保留在本机上。';

  @override
  String get groupLeaveYes => '停止共享';

  @override
  String get groupGone => '此行程已不再共享：其他人都已停止共享，或共享副本已在行程结束后删除。你的副本仍保留在本机上。';

  @override
  String get groupOff => '目前无法共享行程。已共享的行程会继续同步。';

  @override
  String get groupBusy => 'TravelBuddy 服务器繁忙。请一分钟后再试。';

  @override
  String get groupLimit => '本机今天共享或加入的行程已达上限。请明天再试。';

  @override
  String get groupInviteInvalid => '此邀请无效。可能输入有误、已被新邀请取代，或已超过 7 天。请索取新的邀请。';

  @override
  String get groupFull => '此行程已有 12 人共享，这是共享行程的人数上限。';

  @override
  String get groupTooLarge => '此行程太大，无法共享：行程安排或费用列表太长。';

  @override
  String get groupFailed => '操作失败。请重试。';

  @override
  String get groupJoinIntro => '粘贴旅伴发给你的邀请。行程随后会出现在你的手机上，修改会同步给所有人。';

  @override
  String get groupJoinCode => '邀请码';

  @override
  String get groupJoinButton => '加入行程';

  @override
  String get groupJoinBadCode => '这不是 TravelBuddy 邀请。邀请以 TB1- 开头。';

  @override
  String groupJoined(String trip) {
    return '你已加入“$trip”。';
  }

  @override
  String get privacySharedTrips =>
      '共享行程：共享行程的标题、地点、日期、行程安排、预算、旅行者姓名和费用，以及共享者的姓名，会保存在 TravelBuddy 服务器上，直到行程结束后 30 天（无日期的行程为一年），或直到所有人都停止共享。';

  @override
  String get groupWhereTitle => '大家在哪儿';

  @override
  String get groupWhereRowNote => '互相显示所在位置，并约定集合点';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人正在显示位置',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => '集合点';

  @override
  String get groupPointNone => '还没有集合点。在你所站的地方设一个，方便大家找到。';

  @override
  String get groupPointSetHere => '在这里设集合点';

  @override
  String get groupPointMoveHere => '移到这里';

  @override
  String get groupPointClear => '清除集合点';

  @override
  String groupPointAt(String time) {
    return '$time集合';
  }

  @override
  String get groupPointNoTime => '未约定时间';

  @override
  String groupPointBy(String name, String time) {
    return '由$name于$time设定';
  }

  @override
  String groupPointByYou(String time) {
    return '由你于$time设定';
  }

  @override
  String get groupPointWalk => '步行前往';

  @override
  String get groupPointDialogTitle => '在你所在的地方设集合点';

  @override
  String get groupPointHereNote => '集合点就是你现在站的地方。共享这趟旅行的每个人都会看到。';

  @override
  String get groupPointLabel => '名称';

  @override
  String get groupPointLabelHint => '例如：市场东门';

  @override
  String get groupPointLabelInvalid => '请起一个不超过 80 个字符的名称。';

  @override
  String get groupPointTime => '集合时间（可选）';

  @override
  String get groupPointPickTime => '选择时间';

  @override
  String get groupPointRemoveTime => '去掉时间';

  @override
  String get groupPointSave => '设定集合点';

  @override
  String get groupEveryone => '所有人';

  @override
  String groupWalkToPoint(int minutes) {
    return '步行到集合点约 $minutes 分钟';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return '离你步行约 $minutes 分钟';
  }

  @override
  String groupAway(String distance) {
    return '相距 $distance';
  }

  @override
  String get groupUpdatedNow => '刚刚更新';

  @override
  String groupUpdatedAgo(int minutes) {
    return '$minutes 分钟前更新';
  }

  @override
  String groupLastSeen(String time) {
    return '最后一次出现于 $time';
  }

  @override
  String get groupNotShowing => '未显示位置';

  @override
  String get groupYouNotShowing => '你没有显示自己的位置';

  @override
  String groupOnMap(String name) {
    return '在地图上查看$name';
  }

  @override
  String get groupWalkNote => '步行时间是按直线距离估算的。实际路线请看地图应用。';

  @override
  String get groupYourLocation => '你的位置';

  @override
  String get groupShowIntro =>
      '在你选定的时间内，让其他人看到你在哪儿。只在手机上打开 TravelBuddy 时发送，到时间会自动停止。';

  @override
  String groupShowHours(int hours) {
    return '$hours 小时';
  }

  @override
  String get groupShowButton => '显示我的位置';

  @override
  String groupShowingUntil(String time) {
    return '其他人在 $time 之前可以看到你的位置。';
  }

  @override
  String get groupShowingNote => 'TravelBuddy 打开时发送。关闭后，其他人看到的是你最后一次出现的时间。';

  @override
  String get groupStopShowing => '停止显示我的位置';

  @override
  String distMeters(String n) {
    return '$n 米';
  }

  @override
  String distKm(String n) {
    return '$n 公里';
  }

  @override
  String distMiles(String n) {
    return '$n 英里';
  }

  @override
  String get privacyGroupLocation =>
      '你的位置（仅在你向共享旅行显示时）：你的位置会发送到 TravelBuddy 的服务器，供共享该旅行的人查看；在你选定的时间结束、你停止显示或离开旅行时删除。集合点在集合时间 3 小时后删除（没有时间则一天后）。';

  @override
  String get voteTitle => '小组决定';

  @override
  String get voteRowNote => '向小组提问,每个人用自己的手机投票';

  @override
  String get voteNone => '还没有向小组提出的问题。提一个问题,每个人用自己的手机投票。';

  @override
  String get voteAsk => '问问小组';

  @override
  String get voteAskNew => '问别的问题';

  @override
  String voteAskedBy(String name) {
    return '提问人:$name';
  }

  @override
  String get voteAskedByYou => '提问人:你';

  @override
  String voteClosesAt(String time) {
    return '投票截止于 $time';
  }

  @override
  String get voteOpenUntilCounted => '开放至有人计票';

  @override
  String voteCountedBy(String name, String time) {
    return '计票人:$name,$time';
  }

  @override
  String voteClosedAt(String time) {
    return '$time 截止';
  }

  @override
  String voteDecided(String option) {
    return '已决定:$option';
  }

  @override
  String voteTie(String options) {
    return '平票:$options';
  }

  @override
  String get voteNoVotes => '没有人投票';

  @override
  String voteProgress(int voted, int total) {
    return '已投票:$voted/$total';
  }

  @override
  String voteWaitingFor(String names) {
    return '尚未投票:$names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 票',
      zero: '无人投票',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return '不计入 · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name:$need';
  }

  @override
  String get voteYourChoice => '你的选择';

  @override
  String get voteWithdraw => '撤回我的投票';

  @override
  String get voteCount => '现在计票';

  @override
  String get voteNeedsTitle => '小组选择时的需求';

  @override
  String get voteNeedsNote => '与你共享此行程的人可以看到。标明不符合这些需求的选项不计入票数。';

  @override
  String get needStepFree => '无台阶通行';

  @override
  String get needVegetarian => '素食';

  @override
  String get needVegan => '纯素';

  @override
  String get needHalal => '清真';

  @override
  String get needGlutenFree => '无麸质';

  @override
  String get voteChanged => '你查看时投票有了变化。这是最新情况。';

  @override
  String get voteStillOpen => '别人的问题还在投票中。请先计票,或等它截止。';

  @override
  String get voteNewTitle => '问问小组';

  @override
  String get voteNewQuestion => '问题';

  @override
  String get voteNewQuestionHint => '例如:今晚在哪儿吃饭?';

  @override
  String get voteNewOptions => '选项';

  @override
  String voteNewOption(int n) {
    return '选项 $n';
  }

  @override
  String get voteNewRemove => '删除此选项';

  @override
  String get voteNewDoesNotSuit => '不适合:';

  @override
  String get voteNewNeedQuestion => '请写下问题,最多 120 个字符。';

  @override
  String get voteNewNeedOptions => '请写至少两个不同的选项,每个最多 80 个字符。';

  @override
  String get voteNewAdd => '添加选项';

  @override
  String get voteNewOpenFor => '投票截止';

  @override
  String get voteForCounted => '计票时';

  @override
  String voteForMinutes(int minutes) {
    return '$minutes 分钟后';
  }

  @override
  String voteForHours(int hours) {
    return '$hours 小时后';
  }

  @override
  String get voteNewSend => '发送给小组';

  @override
  String get privacyGroupVote =>
      '你的投票和你在小组选择时的需求,仅限共享行程:会发送到 TravelBuddy 的服务器,供共享该行程的人查看。投票在计票一天后删除;你的需求在你更改、离开行程时或随行程一起删除。';

  @override
  String get tapAskGroup => '请小组投票';

  @override
  String get arrivalTitle => '抵达须知';

  @override
  String get arrivalRowNote => '第一晚、紧急电话、钱。离线可用。';

  @override
  String arrivalIn(String country) {
    return '抵达$country';
  }

  @override
  String get arrivalSaved => '这里的所有内容都已保存在手机上，无网络也能使用。';

  @override
  String get arrivalStayTitle => '第一晚';

  @override
  String get arrivalStayNone => '票夹里还没有第一晚的预订。出发前添加，落地时就能在这里看到。';

  @override
  String get arrivalStayAdd => '在票夹中添加预订';

  @override
  String get arrivalDirections => '在地图应用中查看路线';

  @override
  String arrivalFaresNone(String country) {
    return '$country的常见出租车和公共交通费用尚未核实，因此不显示。';
  }

  @override
  String get arrivalEmergencyTitle => '紧急电话';

  @override
  String get arrivalMoneyTitle => '钱和电话';

  @override
  String get arrivalCurrency => '当地货币';

  @override
  String get arrivalCallingCode => '国家电话区号';

  @override
  String arrivalFacts(String date) {
    return '货币和区号来自公开资料，截至$date。';
  }

  @override
  String arrivalCashSimNone(String country) {
    return '$country的取现地点和 SIM 或 eSIM 购买地点尚未核实。';
  }

  @override
  String get arrivalScamsTitle => '骗局与习俗';

  @override
  String arrivalScamsNone(String country) {
    return '$country的常见骗局和当地习俗尚未审核，因此不作猜测，不显示任何内容。';
  }

  @override
  String get arrivalNoCountry => 'TravelBuddy 还不认识这次旅行的国家，因此没有抵达须知。';

  @override
  String get sosTitle => '快速求助';

  @override
  String get sosSetupTitle => '隐秘求救';

  @override
  String get sosHelpNote => '隐秘地分享位置、假来电、紧急电话';

  @override
  String get sosIntro =>
      '用于无法公开打电话的时候。快速求助会在有限时间内与您的安全联系人分享您的位置，可以显示一个假来电帮您脱身，并让紧急电话一点即拨。它不发出任何声音，也从不自行拨打任何电话。';

  @override
  String get sosHowTitle => '如何打开快速求助';

  @override
  String get sosHowIcon => '在主屏幕上长按 TravelBuddy 图标，然后选择“快速求助”';

  @override
  String get sosHowHelp => '或长按应用底部的“求助”';

  @override
  String get sosWhoTitle => '通知谁';

  @override
  String get sosNoContactSetup =>
      '还没有安全联系人。添加一位：对方确认一次邮箱地址，之后您使用快速求助时，对方会收到您位置的链接。';

  @override
  String get sosSetUp => '添加安全联系人';

  @override
  String get sosShareOffSetup => '邮件分享尚未开启。在此之前，快速求助会提供通过消息发送位置。';

  @override
  String get sosShareFor => '分享我的位置时长';

  @override
  String sosMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get sosCallerTitle => '假来电来自';

  @override
  String get sosCallerDefault => '家';

  @override
  String get sosCallerHint => '假来电显示的名字';

  @override
  String get sosTryCall => '试试假来电';

  @override
  String get sosTry => '试试快速求助（不发送任何内容）';

  @override
  String get sosFakeCall => '假来电';

  @override
  String get sosNeverDials => '这里不会自行拨打任何电话，页面也不发出声音。';

  @override
  String sosCounting(String name, int seconds) {
    return '$seconds 秒后与$name分享您的位置';
  }

  @override
  String get sosCancel => '取消';

  @override
  String get sosCancelled => '已取消，未发送任何内容。';

  @override
  String get sosStarting => '正在分享您的位置…';

  @override
  String sosSharing(String name, String time) {
    return '正在与$name分享您的位置，直到 $time';
  }

  @override
  String sosSent(String name, String time) {
    return '已于 $time 通过邮件向$name发送链接。';
  }

  @override
  String sosNotSent(String name) {
    return '无法向$name发送邮件。请同时通过消息发送您的位置。';
  }

  @override
  String get sosStop => '停止分享';

  @override
  String get sosEnded => '已停止分享，不再发送任何内容。';

  @override
  String get sosQueued => '没有网络。TravelBuddy 打开期间，一旦联网就会分享您的位置。';

  @override
  String get sosNoContact => '未设置安全联系人，因此无法通过邮件分享您的位置。';

  @override
  String sosNotConfirmed(String name) {
    return '$name尚未确认邮箱地址，因此无法发送任何内容。';
  }

  @override
  String get sosShareOff => '邮件分享尚未开启。';

  @override
  String get sosShareFailed => '这次分享没有成功。';

  @override
  String get sosMessageNote => '您可以通过消息应用自己发送位置。';

  @override
  String get sosSendMessage => '通过消息发送我的位置';

  @override
  String sosMessage(String link, String time, int meters) {
    return '我需要帮助。我在这里：$link（$time，精度约 $meters 米）。';
  }

  @override
  String get sosMessageNoPlace => '我需要帮助。我的手机无法确定我的位置。';

  @override
  String get sosTrialNote => '演练：不会向任何人发送内容。快速求助就是这个样子。';

  @override
  String get fakeIncoming => '来电';

  @override
  String get fakeAccept => '接听';

  @override
  String get fakeDecline => '拒绝';

  @override
  String get fakeEnd => '挂断';

  @override
  String get privacySos =>
      '快速求助，仅在您使用时：您的位置发送到 TravelBuddy 的服务器，您的安全联系人会收到一封包含其链接的邮件；应用打开期间会更新，直到您选择的时间，之后删除。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => '你的嚮導是 AI 夥伴，而不是真人。';

  @override
  String get translationNotice => '此語言由 AI 翻譯，尚未經過母語人士審校。';

  @override
  String get navCompanion => '嚮導';

  @override
  String get navTrip => '行程';

  @override
  String get navWallet => '票夾';

  @override
  String get navHelp => '求助';

  @override
  String get navMore => '更多';

  @override
  String get screenWelcome => '歡迎';

  @override
  String get screenCompanion => '嚮導';

  @override
  String get screenTripAndMap => '行程與地圖';

  @override
  String get screenInterpreter => '口譯';

  @override
  String get screenWalletAndScan => '票夾與掃描';

  @override
  String get screenHelpAndReminders => '求助與提醒';

  @override
  String get screenPassAndOffers => '通行證與優惠';

  @override
  String get screenSettings => '設定';

  @override
  String get purposeCompanion => '對話、口譯、掃描或求助。目前的行程始終可見。';

  @override
  String get purposeTrip => '你的行程、路線和下一步該做什麼。';

  @override
  String get purposeInterpreter => '用對方的語言交談，雙方的話都會顯示在螢幕上。';

  @override
  String get purposeWallet => '車票和通行證以原樣保存，離線也能使用。';

  @override
  String get purposeHelp => '無需網路、無需購買通行證也能使用的緊急電話和協助。';

  @override
  String get purposePass => '你的旅行通行證、已用額度，以及你願意查看的優惠。';

  @override
  String get comingLater => '此功能將在後續測試版中提供。';

  @override
  String get helpFindNumbers => '任何國家的緊急電話';

  @override
  String get coverageTitle => 'TravelBuddy 能在哪裡幫到你';

  @override
  String get coverageSubtitle => '所有國家和地區及其涵蓋狀態';

  @override
  String get coverageSearchHint => '搜尋國家或地區';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString 個國家和地區，$languagesString 種語言。資料日期：$date。';
  }

  @override
  String get coverageLoadError => '無法讀取涵蓋資料。';

  @override
  String get layerAvailable => '可用，尚未審核';

  @override
  String get layerReviewed => '已由當地語言使用者審核';

  @override
  String get layerVerified => '已在真實旅行中驗證';

  @override
  String get chipAvailable => '可用';

  @override
  String get chipReviewed => '已審核';

  @override
  String get chipVerified => '已驗證';

  @override
  String get layerAvailableExplain => '應用程式在這裡依靠公開資料和 AI 運作，尚無人針對此地進行核查。';

  @override
  String get layerReviewedExplain => '一位當地語言使用者已核查緊急、購買和安全相關資訊。';

  @override
  String get layerVerifiedExplain => '已有真實旅客在這裡使用 TravelBuddy，核心流程運作正常。';

  @override
  String get fieldRegion => '地區';

  @override
  String get fieldCapital => '首都';

  @override
  String get fieldCallingCode => '國際區碼';

  @override
  String get fieldCurrency => '貨幣';

  @override
  String get fieldLanguages => '官方語言';

  @override
  String get fieldTimeZones => '時區';

  @override
  String get emergencyTitle => '緊急電話';

  @override
  String get emergencyAllServices => '所有緊急服務';

  @override
  String get emergencyPolice => '警察';

  @override
  String get emergencyAmbulance => '救護車';

  @override
  String get emergencyFire => '消防';

  @override
  String get emergencyNotes => '備註';

  @override
  String get emergencyUnknown => '此地區的號碼未知。請在需要之前向當地人詢問或向電信業者確認。';

  @override
  String get emergencyReviewed => '已與官方來源核對。';

  @override
  String emergencyUnreviewed(String date) {
    return '於 $date 取自公開來源；尚未經當地語言使用者核查。';
  }

  @override
  String emergencyCall(String number) {
    return '撥打 $number';
  }

  @override
  String get availabilityTitle => '可用性';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => '大眾運輸路線';

  @override
  String get valueUnknown => '未知';

  @override
  String get valueYes => '是';

  @override
  String get valueNo => '否';

  @override
  String get valueNone => '無';

  @override
  String get valuePartial => '部分';

  @override
  String get valueLimited => '有限';

  @override
  String get settingsLanguage => '應用程式語言';

  @override
  String get settingsLanguageSystem => '跟隨手機';

  @override
  String get settingsTheme => '外觀';

  @override
  String get themeSystem => '跟隨手機';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get settingsTextSize => '文字大小';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => '減少動態效果';

  @override
  String get settingsReduceMotionHint => '減少動畫，嚮導的臉部保持靜止。';

  @override
  String get settingsAbout => '關於與資料來源';

  @override
  String aboutVersion(String version) {
    return '版本 $version';
  }

  @override
  String get aboutData =>
      '國家資料改編自 mledoze/countries（Open Database License）。緊急電話改編自 Wikipedia（CC BY-SA 4.0）。時區資料來自 IANA Time Zone Database。';

  @override
  String get aboutLicences => '開放原始碼授權';

  @override
  String get welcomeHeadline => '無論去哪裡，都有你的當地朋友';

  @override
  String get welcomeStart => '開始旅行';

  @override
  String get welcomeLater => '先隨意看看';

  @override
  String get tripEmptyTitle => '還沒有旅行';

  @override
  String get tripEmptyBody => '告訴 TravelBuddy 你要去哪裡。不需要你的位置資訊。';

  @override
  String get tripNew => '新旅行';

  @override
  String get tripEdit => '編輯旅行';

  @override
  String get tripDestination => '目的地';

  @override
  String get tripDestinationPick => '選擇國家或地區';

  @override
  String get tripPlace => '你的第一站';

  @override
  String get tripPlaceHint => '城市、區域或地址，例如淺草';

  @override
  String get tripDates => '旅行日期';

  @override
  String get tripDatesNotSet => '尚未設定日期';

  @override
  String tripDatesRange(String start, String end) {
    return '$start 至 $end';
  }

  @override
  String get tripChooseDates => '選擇日期';

  @override
  String get tripClearDates => '清除日期';

  @override
  String get tripTravelers => '同行的人';

  @override
  String get tripReplyLanguage => '嚮導和你說的語言';

  @override
  String get tripLocalLanguage => '與當地人口譯的語言';

  @override
  String get languageSameAsApp => '與應用程式相同';

  @override
  String get tripSave => '儲存旅行';

  @override
  String get tripDelete => '刪除旅行';

  @override
  String tripDeleteConfirm(String title) {
    return '刪除$title？同行人會保留。';
  }

  @override
  String get actionCancel => '取消';

  @override
  String get actionDelete => '刪除';

  @override
  String get actionSave => '儲存';

  @override
  String get tripActive => '目前旅行';

  @override
  String get tripMakeActive => '設為目前旅行';

  @override
  String get tripOtherTrips => '其他旅行';

  @override
  String get tripNeedsDestination => '請先選擇目的地。';

  @override
  String tripOverlapWarning(String title) {
    return '這些日期與$title重疊。請確認開啟的是正確的旅行。';
  }

  @override
  String get tripDataRecovered => '部分已儲存的行程無法讀取，已在本手機上另外保存。請檢查你的行程並補上缺少的行程。';

  @override
  String get travelerAdd => '新增同行人';

  @override
  String get travelerName => '姓名';

  @override
  String get travelerLabel => '標籤（選填）';

  @override
  String get travelerLabelHint => '例如：媽媽，或姓氏';

  @override
  String travelerDuplicate(String name) {
    return '已有名為 $name 的人。請加上標籤，以免車票混淆。';
  }

  @override
  String get travelerStepFree => '需要無階梯路線';

  @override
  String get travelerYou => '你';

  @override
  String companionActiveTrip(String title) {
    return '目前旅行：$title';
  }

  @override
  String get companionNoTrip => '沒有目前旅行。請在「行程」中選擇或開始一個。';

  @override
  String get factLive => '即時';

  @override
  String get factScheduled => '時刻表';

  @override
  String get factCached => '最後已知';

  @override
  String get factEstimated => '估計';

  @override
  String get factUnknown => '未知';

  @override
  String factCheckedAt(String time) {
    return '$time 查詢';
  }

  @override
  String factSource(String name) {
    return '來源：$name';
  }

  @override
  String get factLiveUnavailable => '即時狀態無法取得';

  @override
  String get medTitle => '服藥提醒';

  @override
  String get medSubtitle => '依你自己的時間表準時提醒，離線也可用';

  @override
  String get medNotAdvice => '提醒依你輸入的時間表執行。TravelBuddy 不提供醫療建議。變更時間表前請諮詢醫師或藥師。';

  @override
  String get medAdd => '新增服藥提醒';

  @override
  String get medEmpty => '還沒有服藥提醒。';

  @override
  String get medLabel => '藥品名稱，與包裝上完全一致';

  @override
  String get medInstructions => '醫師或藥師的用藥指示';

  @override
  String get medInstructionsHint => '依你輸入的原樣保存，應用程式絕不會修改';

  @override
  String get medTimes => '時間';

  @override
  String get medAddTime => '新增時間';

  @override
  String get medZone => '這些時間所在的時區';

  @override
  String get medZoneInvalid => '請從清單中選擇時區。';

  @override
  String get medUsePhoneZone => '使用本機時區';

  @override
  String get medNeedTime => '請至少新增一個時間。';

  @override
  String get medNeedLabel => '請輸入藥品名稱。';

  @override
  String medSimilar(String label) {
    return '這與已儲存的 $label 相似。確認前請核對兩者。';
  }

  @override
  String get medReplacement => '旅行期間使用另一個時間表';

  @override
  String get medReplacementHint => '僅在醫師或藥師為這次旅行給了你一個時間表時使用。';

  @override
  String get medReview => '核對並確認';

  @override
  String get medReviewIntro => '請仔細讀一遍。確認後才會開始提醒。';

  @override
  String get medConfirm => '確認並開啟提醒';

  @override
  String get medChange => '修改';

  @override
  String get medDraft => '未確認：不會提醒';

  @override
  String get medOn => '提醒已開啟';

  @override
  String get medTripScheduleActive => '正在使用旅行時間表';

  @override
  String get medToday => '前後 24 小時';

  @override
  String medPreview(String time, String place) {
    return '在$place是 $time';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return '在$place是隔天 $time';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return '在$place是前一天 $time';
  }

  @override
  String get medStatusUpcoming => '即將到來';

  @override
  String get medStatusDue => '現在該服藥';

  @override
  String get medStatusSnoozed => '已稍後提醒';

  @override
  String get medStatusTaken => '已服用';

  @override
  String get medStatusDismissed => '已關閉，未標記為已服用';

  @override
  String get medStatusMissed => '已錯過。服用遲到的劑量前，請核對你的計畫或諮詢專業人士。';

  @override
  String get medTaken => '已服用';

  @override
  String get medSnooze => '10 分鐘後提醒';

  @override
  String get medDismiss => '關閉';

  @override
  String get medShowNames => '在通知中顯示藥品名稱';

  @override
  String get medShowNamesHint => '關閉時，鎖定畫面只會顯示「到你的日常事項時間了」。';

  @override
  String get medClockChange => '因時鐘調整而移動';

  @override
  String get medDelete => '刪除提醒';

  @override
  String medDeleteConfirm(String label) {
    return '刪除 $label 及其紀錄？';
  }

  @override
  String get notifGenericTitle => '日常提醒';

  @override
  String get notifGenericBody => '到你的日常事項時間了。';

  @override
  String notifNamedTitle(String label) {
    return '該服用 $label 了';
  }

  @override
  String get medDeliveryOff =>
      'TravelBuddy 的通知已關閉，提醒只會在本應用程式內顯示。你可以在手機設定中允許通知。';

  @override
  String get medDeliveryLate =>
      '這支手機的提醒可能會晚幾分鐘。如需準時提醒，請在手機設定中允許 TravelBuddy 使用鬧鐘和提醒。';

  @override
  String get medDeliveryNotAsked => '確認計畫時，應用程式會請求傳送通知的權限。';

  @override
  String get medRecovered => '部分已儲存的服藥提醒無法讀取，已在本機另行保存。請檢查清單並補上缺少的提醒。';

  @override
  String get medNextDoses => '確認後的下幾次服藥';

  @override
  String medLastTaken(String when) {
    return '最後標記為已服用：$when';
  }

  @override
  String medSwitchWarning(String when) {
    return '你在 $when 已標記服用過一次。服用此時間表的第一劑之前，請核對醫師或藥師的計畫。';
  }

  @override
  String medScheduledUntil(String date) {
    return '手機提醒已設定到 $date。在此之前開啟 TravelBuddy 即可設定後續提醒。';
  }

  @override
  String get medConfirmedInAppOnly => '已確認：提醒只在應用程式內顯示';

  @override
  String get setAsideDelete => '刪除另外保存的副本';

  @override
  String get saveFailed => '無法儲存，請再試一次。';

  @override
  String get childCardLost => '我走失了，請幫幫我。';

  @override
  String childCardName(String name) {
    return '我叫$name。';
  }

  @override
  String childCardAge(String age) {
    return '年齡：$age';
  }

  @override
  String childCardNotes(String notes) {
    return '過敏和醫療備註：$notes';
  }

  @override
  String childCardCall(String phone) {
    return '請打電話給我的父母：$phone';
  }

  @override
  String childCardStay(String stay) {
    return '我們住在：$stay';
  }

  @override
  String get childCardsTitle => '兒童卡片';

  @override
  String get childCardsSubtitle => '為走失兒童準備的當地語言卡片，可離線使用。';

  @override
  String get childCardAdd => '新增兒童';

  @override
  String get childCardEditTitle => '兒童卡片';

  @override
  String get childCardFieldName => '孩子的名字';

  @override
  String get childCardFieldAge => '年齡（選填）';

  @override
  String get childCardFieldNotes => '過敏和醫療備註（選填）';

  @override
  String get childCardFieldPhone => '家長電話號碼';

  @override
  String get childCardFieldStay => '住宿地點（選填）';

  @override
  String get childCardPhotoTake => '拍照';

  @override
  String get childCardPhotoChoose => '選擇照片';

  @override
  String get childCardPhotoRemove => '移除照片';

  @override
  String get childCardShare => '分享或列印';

  @override
  String get childCardNoTrip => '請選擇一個目前的行程，卡片也會以當地語言顯示。';

  @override
  String childCardNoLocal(String language) {
    return '卡片尚未支援$language，因此以英文顯示。';
  }

  @override
  String get childCardNeedName => '請輸入孩子的名字。';

  @override
  String get childCardNeedPhone => '請輸入可撥打的電話號碼。';

  @override
  String get childCardAgeInvalid => '請輸入 0 到 17 之間的年齡。';

  @override
  String childCardDeleteConfirm(String name) {
    return '刪除$name的卡片？照片也會一併刪除。';
  }

  @override
  String get childCardPrivacy =>
      '儲存在這支手機上。除非你分享，TravelBuddy 不會傳送到任何地方，但手機本身的備份可能會包含它。';

  @override
  String get childCardEmpty => '還沒有兒童卡片。';

  @override
  String get childCardEdit => '編輯卡片';

  @override
  String get childCardRecovered => '部分已儲存的兒童卡片無法讀取，已在本手機上另外保存。請檢查列表並補上缺少的卡片。';

  @override
  String get childCardShareFailed => '無法分享卡片，請再試一次。';

  @override
  String get childCardNoLocalKnown => '此目的地沒有已知的當地語言，因此卡片以英文顯示。';

  @override
  String get navToday => '今天';

  @override
  String get navTrips => '行程';

  @override
  String navTalk(String name) {
    return '認識$name';
  }

  @override
  String get aiGuideLabel => 'AI 導遊';

  @override
  String get todayNoTrip => '我們去哪裡？';

  @override
  String get todayStartTrip => '開始行程';

  @override
  String get todaySeeTrip => '查看我的行程';

  @override
  String guideGreeting(String name) {
    return '你好！我是$name，你的 AI 導遊。我會幫你認路、與人交流，讓旅途更安全。';
  }

  @override
  String get guideHear => '聽導遊說話';

  @override
  String get guideStop => '停止';

  @override
  String get guidePreviewNote => '預覽：您的 AI 嚮導的面孔，搭配手機內建的語音。對話功能稍後推出。';

  @override
  String get guideVoiceFallback => '你的手機還沒有這種語言的語音，所以導遊正在說英文。';

  @override
  String get todayPickTrip => '我們在哪個行程中？';

  @override
  String get todayChooseTrip => '選擇行程';

  @override
  String get guideNoVoice => '這支手機沒有安裝可用的語音，因此導遊只以字幕顯示它說的話。';

  @override
  String get childCardDeleteWaiting => '照片仍在儲存中，因此卡片尚未刪除。請稍後再點「刪除」。';

  @override
  String linaAndYou(String name) {
    return '$name和你';
  }

  @override
  String get linaAndYouHint => '她的名字、她怎麼稱呼你、她記得什麼';

  @override
  String get guideNotPerson => '你的 AI 導遊，不是真人';

  @override
  String get guideNameLabel => '她的名字';

  @override
  String guideNameHint(String name) {
    return '留空則使用 $name。';
  }

  @override
  String get callMeLabel => '她怎麼稱呼你';

  @override
  String get callMeNotSet => '未設定';

  @override
  String get callMeHint => '儲存在這支手機上。手機本身的備份可能會包含它。';

  @override
  String get toneLabel => '她的說話方式';

  @override
  String get toneFriendly => '親切';

  @override
  String get toneProfessional => '專業';

  @override
  String get tonePlayful => '活潑';

  @override
  String toneNote(String name) {
    return '等$name能和你對話時會使用這個設定。';
  }

  @override
  String memoriesTitle(String name) {
    return '$name記得的事';
  }

  @override
  String memoriesPrivacy(String name) {
    return '儲存在這支手機上；手機本身的備份可能包含這些內容。你和$name對話時，她會在有幫助時讀取，並隨對話傳送給 Google 的 Gemini。你可以隨時刪除任何一條。';
  }

  @override
  String get memoriesEmpty => '還沒有內容。新增需要她記住的事，例如過敏或愛吃的東西。';

  @override
  String get memoryAdd => '新增';

  @override
  String get memoryAddHint => '例如：我對堅果過敏';

  @override
  String get memoryForget => '忘記這則';

  @override
  String get memoriesForgetAll => '全部忘記';

  @override
  String memoriesForgetAllConfirm(String name) {
    return '要讓$name忘記她記得的所有事嗎？此操作無法復原。';
  }

  @override
  String get memoryForgotten => '已忘記';

  @override
  String get actionUndo => '復原';

  @override
  String memoriesFull(String name) {
    return '$name最多記住 50 件事。刪除一件才能新增。';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return '你好，$you！我是$name，你的 AI 導遊。我會幫你認路、與人交流，讓旅途更安全。';
  }

  @override
  String guideRecovered(String name) {
    return '$name記得的部分內容無法讀取，已在這支手機上另行保存。請檢查清單並補上缺少的內容。';
  }

  @override
  String get undoChangedSince => '之後已有變更，無法復原。';

  @override
  String helpEmergencyIn(String country) {
    return '$country緊急求助';
  }

  @override
  String get helpNoTrip => '新增有目的地的行程後，這裡會顯示該國的緊急電話。任何國家的號碼都在下方，一點即達。';

  @override
  String get helpAllCountries => '各國緊急電話';

  @override
  String get helpDialerNote => '按鈕會開啟手機撥號畫面並填好號碼，由你按下撥打。沒有網路也能用。';

  @override
  String helpCannotCall(String number) {
    return '此裝置無法撥打電話。請用手機撥打$number。';
  }

  @override
  String helpAlsoNumbers(String number) {
    return '另可撥打：$number';
  }

  @override
  String faceTestOpen(String name) {
    return '試試$name的視訊臉孔（測試）';
  }

  @override
  String get faceTestTitle => '視訊臉孔（測試）';

  @override
  String faceTestNote(String name, int minutes) {
    return '測試一個以$name即時聲音說話的逼真臉孔。需要連網，每次最長 $minutes 分鐘。';
  }

  @override
  String get faceTestStart => '開始';

  @override
  String faceTestSayHello(String name) {
    return '請$name打個招呼';
  }

  @override
  String get faceTestHelloPrompt => '請用一兩句簡短的話熱情地跟我打招呼，並告訴我旅途中你能幫我做什麼。';

  @override
  String get faceTestConnecting => '正在連線…';

  @override
  String get faceTestEnded => '本次已結束。';

  @override
  String get faceTestUnavailable => '視訊臉孔目前無法使用，請稍後再試。';

  @override
  String get faceTestLimit => '今天的視訊臉孔次數已用完，請明天再試。';

  @override
  String get faceTestOffline => '沒有網路連線。請檢查網路後再試一次。';

  @override
  String guideVoiceNote(String name) {
    return '連網時，$name使用自然的 AI 聲音說話，否則使用你手機的聲音。';
  }

  @override
  String convTalk(String name) {
    return '和$name對話';
  }

  @override
  String get convStart => '開始說話';

  @override
  String get convEnd => '結束對話';

  @override
  String get convConnecting => '正在連線…';

  @override
  String get convListening => '正在聆聽…隨時可以說話。';

  @override
  String convSpeaking(String name) {
    return '$name正在說話…';
  }

  @override
  String get convInterrupt => '打斷';

  @override
  String get convEnded => '對話已結束。';

  @override
  String convUnavailable(String name) {
    return '目前無法與$name對話，請稍後再試。';
  }

  @override
  String get convLimit => '今天的對話次數已用完，請明天再試。';

  @override
  String convMicDenied(String name) {
    return 'TravelBuddy 的麥克風已關閉。你可以改為輸入文字給$name，或在手機設定中允許使用麥克風。';
  }

  @override
  String convTypeHint(String name) {
    return '輸入文字給$name';
  }

  @override
  String get convSend => '傳送';

  @override
  String get convYou => '你';

  @override
  String convPrivacy(String name) {
    return '$name是 AI。你說的話會傳送到 Google 的 Gemini 以取得回答；TravelBuddy 的伺服器不會收到。';
  }

  @override
  String get walletIntro => '車票、通行證和預訂都儲存在這支手機上，不需網路即可開啟。';

  @override
  String get walletAdd => '新增車票或通行證';

  @override
  String get walletEmpty => '這裡還沒有內容。新增車票、通行證或預訂的照片，隨身帶著。';

  @override
  String get walletSectionReady => '可以使用';

  @override
  String get walletSectionUpcoming => '即將可用';

  @override
  String get walletSectionPast => '已使用或已過期';

  @override
  String get walletKindTicket => '車票';

  @override
  String get walletKindPass => '通行證';

  @override
  String get walletKindBooking => '預訂';

  @override
  String get walletKindDocument => '文件';

  @override
  String get walletStatusValid => '有效';

  @override
  String get walletStatusUpcoming => '尚未生效';

  @override
  String get walletStatusExpired => '已過期';

  @override
  String get walletStatusUsed => '已使用';

  @override
  String walletExpiredBanner(String date) {
    return '已於$date過期，不再有效。';
  }

  @override
  String walletUpcomingBanner(String date) {
    return '$date起有效。';
  }

  @override
  String get walletUsedBanner => '你已標記為已使用。';

  @override
  String get walletMarkUsed => '標記為已使用';

  @override
  String get walletMarkNotUsed => '標記為未使用';

  @override
  String get walletEdit => '編輯';

  @override
  String get walletEditTitle => '車票或通行證';

  @override
  String get walletFieldKind => '類型';

  @override
  String get walletFieldTitle => '名稱';

  @override
  String get walletFieldTitleHint => '例如：東京到京都的火車';

  @override
  String get walletFieldHolder => '給誰用';

  @override
  String get walletFieldHolderHint => '如果是你自己的請留空';

  @override
  String get walletFieldNotes => '預訂編號、座位、備註';

  @override
  String get walletDates => '可用日期';

  @override
  String get walletDatesNone => '未設定日期';

  @override
  String get walletDatesChoose => '選擇日期';

  @override
  String get walletDatesClear => '清除日期';

  @override
  String get walletNeedTitle => '請輸入名稱。';

  @override
  String get walletPrivacy => '只儲存在這支手機上。照片按拍攝時原樣保存。';

  @override
  String walletDeleteConfirm(String title) {
    return '刪除$title及其照片？';
  }

  @override
  String get walletRecovered => '部分已儲存的錢包項目無法讀取，已另外保存在這支手機上。請檢查清單並補上缺少的項目。';

  @override
  String get walletNoPhoto => '沒有照片';

  @override
  String get walletPhotoHint => '雙指張開可放大。如果掃描器讀不到，請調高螢幕亮度。';

  @override
  String get walletDeleteWaiting => '照片仍在儲存，因此未刪除該項目。請稍後再試一次。';

  @override
  String walletForHolder(String name) {
    return '給$name';
  }

  @override
  String walletDatesFrom(String date) {
    return '$date起';
  }

  @override
  String walletDatesUntil(String date) {
    return '至$date';
  }

  @override
  String interpIntro(String name) {
    return '輪流說話，每次一句。$name會把每句話用另一種語言說出來，並顯示在螢幕上。';
  }

  @override
  String get interpYouSpeak => '你說的語言';

  @override
  String get interpTheySpeak => '對方說的語言';

  @override
  String get interpChoose => '選擇語言';

  @override
  String get interpSwap => '交換語言';

  @override
  String get interpSame => '請選擇兩種不同的語言。';

  @override
  String get interpStart => '開始口譯';

  @override
  String get interpHeard => '聽到的內容';

  @override
  String get interpTranslation => '譯文';

  @override
  String get interpTypeHint => '輸入文字翻譯';

  @override
  String interpPrivacy(String name) {
    return '$name是人工智慧，可能出錯：涉及醫療、法律或安全的事項，請向專業人士確認。所說的內容會傳送到 Google 的 Gemini 進行翻譯；TravelBuddy 的伺服器不會收到。';
  }

  @override
  String get tripFindFlights => '尋找航班';

  @override
  String get tripFindStays => '尋找住宿';

  @override
  String get tripHandoffNote => '將開啟服務商自己的網站。價格、預訂和付款均由對方負責；TravelBuddy 不參與預訂。';

  @override
  String get tripHandoffFailed => '無法開啟網站，請再試一次。';

  @override
  String get budgetTitle => '旅行預算';

  @override
  String get budgetOpen => '預算';

  @override
  String budgetCardTotal(String amount) {
    return '預算：$amount';
  }

  @override
  String get budgetCardNoDates => '已設預算：加入日期即可查看總額';

  @override
  String get budgetIntro => '你自己的估算，使用一種貨幣。TravelBuddy 會精確相加；預訂網站上的價格可能不同。';

  @override
  String get budgetCurrency => '貨幣';

  @override
  String get budgetFlights => '機票，每人';

  @override
  String get budgetStay => '住宿，每晚';

  @override
  String get budgetTransport => '當地交通，每人每天';

  @override
  String get budgetFood => '餐飲，每人每天';

  @override
  String get budgetActivities => '活動和門票，合計';

  @override
  String budgetMargin(int percent) {
    return '預留應急：$percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => '小計';

  @override
  String budgetMarginLine(int percent) {
    return '預留 $percent%';
  }

  @override
  String get budgetTotal => '總計';

  @override
  String get budgetNeedDates => '加入旅行日期以計算晚數和天數。';

  @override
  String get budgetRemove => '刪除預算';

  @override
  String get budgetBadAmount => '請使用不超過 100,000,000 的整數。';

  @override
  String get convTapToTalk => '點按說話';

  @override
  String get convTapToTalkHint => '適合嘈雜環境：麥克風只在「說話」和「完成」之間錄音。';

  @override
  String get convSpeak => '說話';

  @override
  String get convDone => '完成';

  @override
  String get convTapToSpeakStatus => '準備好後點按「說話」。';

  @override
  String get interpShowCard => '全螢幕顯示';

  @override
  String get privacyTitle => '你的資料和隱私';

  @override
  String get privacySubtitle => '哪些留在這支手機上、哪些會離開它，以及如何刪除';

  @override
  String get privacyOnPhone => '只儲存在這支手機上';

  @override
  String privacyMemories(String name) {
    return '$name記住的內容';
  }

  @override
  String get privacyLeaves => '只在你使用時才會離開手機的內容';

  @override
  String privacyLina(String name) {
    return '與$name對話和口譯：你說的話會傳送給 Google 的 Gemini 來回答或翻譯，$name為回答你而從應用程式讀取的內容（例如旅行、票券、藥品或她記住的事）也會一併傳送。TravelBuddy 的伺服器不會收到。';
  }

  @override
  String privacyFace(String name) {
    return '$name的視訊形象：只有$name自己的聲音會傳送到 Simli，用來驅動她的臉部。你的聲音不會。';
  }

  @override
  String get privacyServer =>
      'TravelBuddy 的伺服器：一個隨機安裝碼，用於統計每日使用次數。沒有姓名、行程或對話內容。';

  @override
  String get privacyBooking =>
      '查找航班和查找住宿：你搜尋的內容（地點、日期、旅客人數）經由 TravelBuddy 的伺服器傳送給旅遊服務商 Duffel；點按預訂連結時會直接傳送到該網站。在應用程式內預訂時，旅客的姓名、出生日期、電子郵件和電話以同樣的方式傳送給 Duffel 以及航空公司或飯店。我們的伺服器不保留任何內容。';

  @override
  String get privacyNoTracking => '沒有廣告，沒有追蹤，沒有分析。';

  @override
  String get privacyPermissions => '權限';

  @override
  String get privacyPermissionsText => '麥克風、相機、照片和通知會在首次需要時請求。你可以隨時更改。';

  @override
  String get privacyOpenSettings => '開啟手機設定';

  @override
  String get privacyDelete => '全部刪除';

  @override
  String get privacyDeleteText => '刪除「只儲存在這支手機上」下列出的所有內容，包括照片、提醒和備份副本。設定保留。';

  @override
  String get privacyDeleteConfirm => '刪除這支手機上的所有內容？此操作無法復原。';

  @override
  String get privacyDeleted => '已全部刪除。';

  @override
  String get rideTitle => '乘車紀錄';

  @override
  String get rideSubtitle => '搭乘計程車或叫車服務前：拍下車輛照片並記下車牌，可隨時分享。';

  @override
  String get rideAdd => '記錄一次乘車';

  @override
  String get rideEmpty => '還沒有乘車紀錄。上車前，拍下車輛並記下車牌號碼。';

  @override
  String get ridePlate => '車牌號碼';

  @override
  String get rideCar => '車輛：顏色、車型、公司';

  @override
  String get rideDriver => '司機姓名（如有顯示）';

  @override
  String get rideNeedPlate => '請輸入車牌號碼。';

  @override
  String get rideShare => '分享給他人';

  @override
  String rideShareText(String time, String plate) {
    return '$time乘車：車牌號碼 $plate。';
  }

  @override
  String rideShareCar(String car) {
    return '車輛：$car。';
  }

  @override
  String rideShareDriver(String driver) {
    return '司機：$driver。';
  }

  @override
  String rideKept(int days) {
    return '在這支手機上保存 $days 天後刪除。只有點按分享時才會分享。';
  }

  @override
  String get rideDeleteConfirm => '刪除這筆乘車紀錄及其照片？';

  @override
  String get meetTitle => '集合點';

  @override
  String get meetHint => '在人多的地方，約好走散後在哪裡會合。在結束前，每張兒童卡都會顯示它。';

  @override
  String get meetSet => '設定集合點';

  @override
  String get meetChange => '變更';

  @override
  String get meetRemove => '移除';

  @override
  String get meetPlace => '在哪裡會合';

  @override
  String get meetPlaceHint => '例如：大廳的大鐘下面';

  @override
  String get meetNote => '怎麼找到（選填）';

  @override
  String get meetUntil => '顯示到';

  @override
  String get meetUntil2h => '2 小時後';

  @override
  String get meetUntil4h => '4 小時後';

  @override
  String get meetUntilToday => '今天結束時';

  @override
  String get meetUntilTomorrow => '明天結束時';

  @override
  String get meetNeedPlace => '請填寫在哪裡會合。';

  @override
  String meetActive(String time) {
    return '至 $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return '集合點：$place';
  }

  @override
  String get costTitle => '共同花費';

  @override
  String get costOpen => '花費';

  @override
  String costCardTotal(String amount) {
    return '已花：$amount';
  }

  @override
  String get costIntro => '團隊的花費，在你選擇的人之間平均分攤。TravelBuddy 會精確計算，並顯示誰欠誰多少。';

  @override
  String get costAdd => '新增一筆花費';

  @override
  String get costEmpty => '還沒有花費。';

  @override
  String get costTotal => '總花費';

  @override
  String costOfBudget(String amount) {
    return '預算 $amount 中';
  }

  @override
  String costSettleIn(String currency) {
    return '以 $currency 結算';
  }

  @override
  String get costPeople => '誰付了，誰欠錢';

  @override
  String costGetsBack(String amount) {
    return '可收回 $amount';
  }

  @override
  String costOwes(String amount) {
    return '欠 $amount';
  }

  @override
  String get costEven => '已結清';

  @override
  String get costSettle => '結清方式';

  @override
  String costPays(String from, String to, String amount) {
    return '$from 付給 $to $amount';
  }

  @override
  String get costAllSettled => '大家都已結清。';

  @override
  String get costEditTitle => '花費';

  @override
  String get costWhat => '用途';

  @override
  String get costAmount => '金額';

  @override
  String costRate(String from, String to) {
    return '1 $from 合多少 $to';
  }

  @override
  String costRateNote(String date) {
    return '匯率由你在 $date 輸入。';
  }

  @override
  String costRateNeeded(String currency) {
    return '請輸入 $currency 的匯率。';
  }

  @override
  String get costPaidBy => '付款人';

  @override
  String get costSplit => '分攤人';

  @override
  String get costKind => '類型';

  @override
  String get costKindFlights => '機票';

  @override
  String get costKindStay => '住宿';

  @override
  String get costKindTransport => '交通';

  @override
  String get costKindFood => '餐飲';

  @override
  String get costKindActivities => '活動';

  @override
  String get costKindOther => '其他';

  @override
  String get costNeedTitle => '請填寫用途。';

  @override
  String get costBadAmount => '請輸入金額，例如 12.50。';

  @override
  String get costNeedSplit => '請選擇分攤人。';

  @override
  String get costDeleteConfirm => '刪除這筆花費？';

  @override
  String get costGetsBackShort => '可收回';

  @override
  String get costOwesShort => '欠款';

  @override
  String get helpMoreDetails => '更多號碼';

  @override
  String linaDidChange(String name) {
    return '$name做了這項更改。';
  }

  @override
  String get tripPlan => '行程';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => '如何前往';

  @override
  String planDay(int n) {
    return '第 $n 天';
  }

  @override
  String planNote(String name, String date) {
    return '由$name於$date查找。地點、時間和價格可能變動：預訂或出發前請核實。';
  }

  @override
  String get planSources => '來源';

  @override
  String get convSearchSuggestions => 'Google 搜尋建議';

  @override
  String get planRemove => '刪除行程';

  @override
  String get hereTitle => '你在哪裡';

  @override
  String get hereSubtitle => '你的位置和地圖連結，可給司機看或分享';

  @override
  String hereWithin(int meters) {
    return '誤差約 $meters 公尺';
  }

  @override
  String hereAt(String time) {
    return '於 $time 定位';
  }

  @override
  String get hereOpenMaps => '在地圖中開啟';

  @override
  String get hereShare => '分享';

  @override
  String get hereUpdate => '重新定位';

  @override
  String get hereOff => '這支手機的定位已關閉。開啟定位即可查看你在哪裡。';

  @override
  String get hereDenied => 'TravelBuddy 無法使用你的位置。你可以在手機設定中允許。';

  @override
  String get hereFailed => '找不到你的位置。請重試，最好在戶外。';

  @override
  String get hereOpenSettings => '開啟設定';

  @override
  String get hereFinding => '正在定位…';

  @override
  String privacyLocation(String name) {
    return '你的位置：僅在你或$name詢問時隨問題傳送給 Google 的 Gemini；不會保存在伺服器上。';
  }

  @override
  String convShowLina(String name) {
    return '給$name看';
  }

  @override
  String get convPhotoTake => '拍照';

  @override
  String get convPhotoChoose => '選擇照片';

  @override
  String get convPhotoPrompt => '看看這張照片，告訴我它是什麼意思、我該怎麼做。';

  @override
  String convPhotoShown(String name) {
    return '$name正在看這張照片';
  }

  @override
  String privacyCamera(String name) {
    return '給$name看的照片：僅在你點按「給她看」時傳送給 Google 的 Gemini，從不保存。';
  }

  @override
  String guideVideoFace(String name) {
    return '$name的視訊臉孔';
  }

  @override
  String get guideVideoFaceHint => '關閉：她的聲音更快開始，訊號弱時也流暢。';

  @override
  String get dirTitle => '路線';

  @override
  String get dirFrom => '出發地';

  @override
  String get dirTo => '目的地';

  @override
  String get dirFromHere => '你現在的位置';

  @override
  String get dirModeDriving => '汽車或計程車';

  @override
  String get dirModeWalking => '步行';

  @override
  String get dirModeTransit => '大眾運輸';

  @override
  String get dirModeBicycling => '腳踏車';

  @override
  String get dirShare => '分享路線';

  @override
  String dirNote(String name) {
    return '$name的提示';
  }

  @override
  String get dirMapsNote => '地圖、即時路況和時間會在你的地圖 App 中開啟。';

  @override
  String walletShareTip(String name) {
    return '郵件或檔案中的票：分享到 TravelBuddy，或用相機給$name看。';
  }

  @override
  String get dirMapByGoogle => '路線：Google';

  @override
  String dirMinutes(int n) {
    return '$n 分鐘';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h 小時 $m 分鐘';
  }

  @override
  String get placeDirections => '路線';

  @override
  String placePhotoBy(String author) {
    return '相片：$author';
  }

  @override
  String get placePhotosGoogle => '相片和地點資訊來自 Google 地圖';

  @override
  String privacyMaps(String name) {
    return '$name顯示的地點和路線：地點名稱或路線的起點和終點經由我們的伺服器傳送到 Google 地圖，Google 的相片和地圖從 Google 載入；不保存任何內容。';
  }

  @override
  String get extraTraffic => '交通警察';

  @override
  String get extraTourist => '旅客求助';

  @override
  String get extraNonEmergency => '警察（非緊急）';

  @override
  String get extraMunicipal => '當地警察';

  @override
  String get extraCoastGuard => '海岸巡防';

  @override
  String get extraSea => '海上救援';

  @override
  String get extraMountain => '山域救援';

  @override
  String get extraSearchRescue => '搜索救援';

  @override
  String get extraCivil => '民防';

  @override
  String get extraGas => '瓦斯外洩';

  @override
  String get extraElectricity => '停電';

  @override
  String get extraWater => '供水緊急狀況';

  @override
  String get extraPoison => '中毒諮詢';

  @override
  String get extraRoad => '道路救援';

  @override
  String get extraChildren => '兒童求助專線';

  @override
  String get extraCrisis => '心理危機專線';

  @override
  String get extraViolence => '家庭暴力求助';

  @override
  String get extraDoctor => '醫師（非緊急）';

  @override
  String get extraForest => '森林火災';

  @override
  String get extraDeaf => '聽障者文字或簡訊專線';

  @override
  String get extraMobile => '從手機撥打';

  @override
  String get extraSourceEnglish => '來源中的其他資訊（英文）';

  @override
  String talkLimitNext(String time) {
    return '今天的對話已用完。新的對話將於 $time 開始。';
  }

  @override
  String get talkLimitStill => '以下功能不需對話，離線也能用：';

  @override
  String get talkLimitHelp => '緊急電話';

  @override
  String get talkLimitWallet => '你的票券與證件';

  @override
  String get talkLimitToday => '今天的行程';

  @override
  String convLeft(int count) {
    return '今天剩餘對話：$count';
  }

  @override
  String get extraAdvice => '緊急諮詢專線';

  @override
  String helpDialKeypad(String number) {
    return '已複製 $number。iPhone 只能在撥號鍵盤上撥打含 # 或 * 的號碼：打開「電話」，貼上後撥打。';
  }

  @override
  String get extraFreeCall => '免費通話';

  @override
  String get extraPaidCall => '需支付通話費';

  @override
  String get photoCameraOff => 'TravelBuddy 的相機已關閉。可以改為選擇照片，或在手機設定中允許使用相機。';

  @override
  String get photoLibraryOff => 'TravelBuddy 無法查看你的照片。可以改為拍照，或在手機設定中允許存取照片。';

  @override
  String get walletPhotoAdd => '新增一張照片';

  @override
  String get walletSectionDetails => '詳細資料';

  @override
  String get medYourPlans => '你的藥品';

  @override
  String get flightsTitle => '航班';

  @override
  String get flightsFrom => '出發地';

  @override
  String get flightsTo => '目的地';

  @override
  String get flightsChoosePlace => '選擇機場或城市';

  @override
  String get flightsPlaceHint => '城市或機場';

  @override
  String get flightsPlaceNone => '沒有這個名稱的機場或城市。';

  @override
  String get flightsSwap => '交換出發地和目的地';

  @override
  String get flightsDates => '日期';

  @override
  String get flightsDepart => '出發';

  @override
  String get flightsReturn => '回程';

  @override
  String get flightsOneWay => '改為單程';

  @override
  String get flightsAddReturn => '新增回程航班';

  @override
  String get flightsWho => '旅客';

  @override
  String get flightsAdults => '成人';

  @override
  String flightsChildAge(int number) {
    return '兒童$number的年齡';
  }

  @override
  String get flightsAddChild => '新增兒童';

  @override
  String get flightsRemoveChild => '移除這名兒童';

  @override
  String get flightsCabin => '艙等';

  @override
  String get flightsCabinEconomy => '經濟艙';

  @override
  String get flightsCabinPremium => '豪華經濟艙';

  @override
  String get flightsCabinBusiness => '商務艙';

  @override
  String get flightsCabinFirst => '頭等艙';

  @override
  String get flightsNonstop => '僅直飛';

  @override
  String get flightsSearch => '搜尋航班';

  @override
  String get flightsNeedPlaces => '請選擇出發地和目的地。';

  @override
  String get flightsPaidToProvider => '票價直接來自航空公司，已含稅費。款項透過我們的訂位合作夥伴支付給航空公司。';

  @override
  String get flightsSearching => '正在向航空公司詢價…';

  @override
  String get flightsNone => '沒有符合的航班。';

  @override
  String get flightsNoneHint => '試試其他日期或鄰近機場，或允許轉機。';

  @override
  String get flightsSortCheapest => '最便宜';

  @override
  String get flightsSortFastest => '最快';

  @override
  String get flightsSortEarliest => '最早';

  @override
  String get flightsNonstopLabel => '直飛';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '轉機 $count 次',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位旅客',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件託運行李',
      zero: '無託運行李',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件手提行李',
      zero: '無手提行李',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => '可退票';

  @override
  String get flightsNotRefundable => '不可退票';

  @override
  String get flightsTotalIncluded => '所有人的總價，已含稅費';

  @override
  String get flightsTestMode => '測試模式：服務商測試航空公司的範例票價。不會真的訂位或扣款。';

  @override
  String get flightsOff => 'TravelBuddy 的航班搜尋暫時無法使用。Google 航班已為你填好這些日期。';

  @override
  String get flightsLimit => '今天的航班搜尋次數已用完。請明天再試。';

  @override
  String get flightsOffline => '航空公司沒有回應。請檢查網路後重試。';

  @override
  String get flightsRetry => '重試';

  @override
  String get flightsOpenGoogle => '開啟 Google 航班';

  @override
  String get flightsOfferGone => '此票價已無法使用。請重新搜尋目前票價。';

  @override
  String get flightsRefused => '航空公司未接受這些資料。請核對姓名和出生日期。';

  @override
  String get flightsUnconfirmed => '沒有收到航空公司的回覆。重試之前，請先查看信箱是否有確認信。';

  @override
  String get flightsBookingOff =>
      'TravelBuddy 內訂位即將開放。在此之前，請在航空公司或 Google 航班預訂此票價。';

  @override
  String get flightsSearchAgain => '重新搜尋';

  @override
  String get flightsReview => '核對並訂位';

  @override
  String get flightsTotalToPay => '應付總額';

  @override
  String flightsTaxIncluded(String amount) {
    return '含稅費 $amount';
  }

  @override
  String get flightsCheckingPrice => '正在向航空公司核對票價…';

  @override
  String flightsPriceChecked(String time) {
    return '已於 $time 向航空公司核對票價';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return '票價已從 $was 變為 $now。訂位前請核對。';
  }

  @override
  String get flightsOutbound => '去程';

  @override
  String flightsLayover(String time, String place) {
    return '在$place轉機 $time';
  }

  @override
  String flightsOperatedBy(String airline) {
    return '由$airline執飛';
  }

  @override
  String get flightsRules => '行李和規則';

  @override
  String get flightsChanges => '改票';

  @override
  String get flightsRefunds => '退票';

  @override
  String get flightsRuleYes => '允許';

  @override
  String flightsRuleFee(String amount) {
    return '允許，手續費 $amount';
  }

  @override
  String get flightsRuleNo => '不允許';

  @override
  String get flightsRuleAsk => '請洽詢航空公司';

  @override
  String flightsTraveler(int number) {
    return '旅客 $number';
  }

  @override
  String get flightsAdult => '成人';

  @override
  String get flightsChild => '兒童';

  @override
  String get flightsNamesAsPassport => '姓名須與護照完全一致。';

  @override
  String get flightsTitleField => '稱謂';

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
  String get flightsGivenNames => '名';

  @override
  String get flightsFamilyName => '姓';

  @override
  String get flightsBornOn => '出生日期';

  @override
  String get flightsSex => '性別（與護照一致）';

  @override
  String get flightsFemale => '女';

  @override
  String get flightsMale => '男';

  @override
  String get flightsContact => '航空公司聯絡方式';

  @override
  String get flightsContactHint => '航空公司會把航班異動和延誤通知寄到這裡。';

  @override
  String get flightsEmail => '電子郵件';

  @override
  String get flightsPhone => '手機號碼（含國碼）';

  @override
  String get flightsAccept => '我已核對姓名，並接受航空公司的運送條款。';

  @override
  String get flightsConditions => '航空公司運送條款';

  @override
  String get flightsMissing => '請填寫每位旅客的資料後再訂位。';

  @override
  String get flightsBadEmail => '請輸入有效的電子郵件地址。';

  @override
  String get flightsBadPhone => '請輸入以 + 和國碼開頭的手機號碼。';

  @override
  String get flightsAcceptFirst => '請勾選以接受航空公司的條款。';

  @override
  String flightsBook(String amount) {
    return '以 $amount 訂位';
  }

  @override
  String get flightsBooking => '正在向航空公司訂位…';

  @override
  String get flightsBooked => '預訂成功';

  @override
  String get flightsReference => '訂位代號';

  @override
  String flightsReferenceHint(String airline) {
    return '用於在$airline辦理報到和管理訂位。';
  }

  @override
  String get flightsCopy => '複製訂位代號';

  @override
  String get flightsCopied => '已複製訂位代號';

  @override
  String get flightsTotalPaid => '實付總額';

  @override
  String get flightsSavedWallet => '已連同訂位代號存入你的錢包。';

  @override
  String get flightsDone => '完成';

  @override
  String flightsWalletTitle(String from, String to) {
    return '$from至$to航班';
  }

  @override
  String get flightsTestBooking => '測試訂位：不是真的機票。';

  @override
  String flightsHours(int h) {
    return '$h 小時';
  }

  @override
  String get travelerChild => '18歲以下兒童';

  @override
  String get travelerChildAge => '現在的年齡';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age歲',
      zero: '未滿1歲',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age歲';
  }

  @override
  String get staysTitle => '飯店';

  @override
  String get staysWhere => '住在哪裡';

  @override
  String get staysChoosePlace => '選擇城市或區域';

  @override
  String get staysSearch => '搜尋飯店';

  @override
  String get staysNeedPlace => '請選擇您想住的地方。';

  @override
  String get staysTooLong => '一次住宿最多 30 晚。';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 間客房',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => '客房數';

  @override
  String get staysPaidToProvider => '價格直接來自飯店，為整個住宿期間的總價。款項透過我們的訂房合作夥伴支付給飯店。';

  @override
  String get staysSearching => '正在向飯店詢價…';

  @override
  String get staysTestMode => '測試模式：來自供應商測試系統的範例飯店。不會真正訂房或扣款。';

  @override
  String get staysSortRating => '評分最高';

  @override
  String get staysNone => '這些日期此處找不到飯店。請試試其他日期或附近區域。';

  @override
  String get staysOpenBookingCom => '開啟 Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights 晚總價，含稅',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '另在飯店支付 $amount';
  }

  @override
  String staysStars(int count) {
    return '$count 星級飯店';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 則評論',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => '選擇客房';

  @override
  String staysCheckInAfter(String time) {
    return '$time 起入住';
  }

  @override
  String staysCheckOutBefore(String time) {
    return '$time 前退房';
  }

  @override
  String get staysNoRooms => '這些日期已無空房。請試試其他日期或其他飯店。';

  @override
  String get staysRoom => '客房';

  @override
  String get staysLocalTimes => '時間以您手機的時區顯示。';

  @override
  String get staysRoomOnly => '僅住宿';

  @override
  String get staysBreakfast => '含早餐';

  @override
  String get staysHalfBoard => '含早餐和晚餐';

  @override
  String get staysFullBoard => '含三餐';

  @override
  String get staysAllInclusive => '全包';

  @override
  String staysFreeCancelUntil(String when) {
    return '$when 前免費取消';
  }

  @override
  String get staysPartRefund => '可部分退款';

  @override
  String get staysNoRefund => '不可退款';

  @override
  String get staysPayAtHotel => '到店付款';

  @override
  String get staysChoose => '選擇此客房';

  @override
  String get staysYourStay => '您的住宿';

  @override
  String get staysCancellation => '取消';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$when 前取消可退 $amount';
  }

  @override
  String staysDueAtHotel(String amount) {
    return '另在飯店支付 $amount（例如住宿稅）';
  }

  @override
  String get staysChecking => '正在向飯店確認價格…';

  @override
  String staysChecked(String time) {
    return '已於 $time 向飯店確認價格';
  }

  @override
  String get staysBookingSoon =>
      'TravelBuddy 內訂房即將開放。在此之前，請在 Booking.com 預訂此客房；日期和人數已填好。';

  @override
  String get staysPayAtHotelNote => '此價格需到店付款，因此需向飯店預訂：Booking.com 已填好您的日期和人數。';

  @override
  String get staysLeadGuest => '住客';

  @override
  String get staysLeadGuestHint => '客房將以此姓名預訂。入住時請攜帶姓名相符的證件。';

  @override
  String get staysRequests => '給飯店的需求（選填）';

  @override
  String get staysRequestsHint => '例如安靜的房間或晚到。請勿填寫健康資訊。';

  @override
  String get staysAccept => '我已核對姓名和日期，並接受飯店的取消條款。';

  @override
  String get staysAcceptFirst => '請勾選以確認姓名、日期和取消條款。';

  @override
  String get staysOtherRooms => '其他客房';

  @override
  String get staysBooking => '正在向飯店訂房…';

  @override
  String get staysReferenceHint => '入住時出示，並用它向飯店管理訂房。';

  @override
  String get staysTestBooking => '測試訂房：並非真實訂房。';

  @override
  String get planNone => '這次旅行還沒有計劃';

  @override
  String planNoneBody(String name) {
    return '請$name來規劃：她的計劃和來源會顯示在這裡。';
  }

  @override
  String costYouPay(String to, String amount) {
    return '你付給 $to $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from 付給你 $amount';
  }

  @override
  String get hereTypeLabel => '或輸入你所在的位置';

  @override
  String get hereTypeHint => '街道、車站或地標，並寫上城市';

  @override
  String get hereTypeUse => '使用這個地點';

  @override
  String hereTypedNote(String name) {
    return '這是你輸入的地點。在允許手機定位之前，$name會使用它。';
  }

  @override
  String get hereTypeAgain => '輸入其他地點';

  @override
  String get tripDraftRestored => 'TravelBuddy 關閉時你正在新增這次旅行。你輸入的內容都還在。';

  @override
  String get tripDraftStartOver => '重新開始';

  @override
  String get rideIdPhoto => '司機證件（選填）';

  @override
  String get rideIdPhotoNote => '司機出示證件時，拍下照片有助於日後找到這輛車。';

  @override
  String get ridePlace => '上車地點（選填）';

  @override
  String rideSharePlace(String place) {
    return '上車地點：$place';
  }

  @override
  String tapTitle(String name) {
    return '$name需要你的確認';
  }

  @override
  String get tapConfirm => '確認';

  @override
  String get tapNotNow => '暫不';

  @override
  String get tapRemember => '記住這一條';

  @override
  String get tapForgetAll => '忘記所有記住的內容';

  @override
  String get tapAddTraveler => '為旅行新增同行者';

  @override
  String get tapDeleteTrip => '刪除這次旅行';

  @override
  String get tapSaveWallet => '儲存到票夾';

  @override
  String get tapMarkUsed => '標記為已使用';

  @override
  String get tapMarkNotUsed => '標記為未使用';

  @override
  String get tapDeleteWallet => '從票夾刪除';

  @override
  String get tapSaveChildCard => '儲存兒童卡片';

  @override
  String get tapDeleteChildCard => '刪除兒童卡片';

  @override
  String get tapConfirmMedicine => '確認藥品並開啟提醒';

  @override
  String get tapDeleteMedicine => '刪除藥品及其紀錄';

  @override
  String get tapRecordDose => '記錄服藥';

  @override
  String get tapMedicineNames => '變更提醒中藥品名稱的顯示方式';

  @override
  String get tapSetting => '變更設定';

  @override
  String get tapDeleteAll => '刪除這支手機上的所有內容';

  @override
  String get tapDiscardSetAside => '刪除復原後保留的副本';

  @override
  String get tapGoAhead => '繼續';

  @override
  String get lostTitle => '錢包或卡片遺失';

  @override
  String get lostSubtitle => '冷靜地按順序處理';

  @override
  String get lostIntro => '一次一步。完成一步就點一下。';

  @override
  String get lostDanger => '遇到危險或受傷？先撥打緊急電話。';

  @override
  String get lostEmergencyNumbers => '緊急電話';

  @override
  String get lostFindPolice => '最近的警察局';

  @override
  String get lostStepSearch => '檢查包包和口袋，回想最後一次付款的地方。如果是商店或計程車，打電話給他們。';

  @override
  String get lostStepBlock => '現在就停用卡片，即使錢包可能找回：在銀行的應用程式裡，或撥打其網站上的電話。';

  @override
  String get lostStepPolice => '到最近的警察局報案，並索取報案編號：銀行和保險公司會要。';

  @override
  String get lostStepPassport => '如果護照或身分證件在裡面，請聯絡本國大使館或領事館補發。';

  @override
  String get lostStepWallet => '票夾裡的車票、通行證和預訂仍在這支手機上。';

  @override
  String get tapKeepsPhoto => '你展示的照片會作為原件保存。';

  @override
  String get staysWho => '入住人';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位入住人',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => '請填寫入住人姓名後預訂。';

  @override
  String get privacyExport => '匯出我的資料';

  @override
  String privacyExportText(String name) {
    return '一個檔案，包含你的行程、同行者、票夾、兒童卡、乘車紀錄、藥品以及$name記得的內容，並附照片。由你選擇儲存或傳送到哪裡；TravelBuddy 不會把它傳送到任何地方。';
  }

  @override
  String get privacyExportSubject => '我的 TravelBuddy 資料';

  @override
  String get privacyExportFailed => '無法產生檔案，請再試一次。';

  @override
  String get familyTitle => '親子需求';

  @override
  String get familySubtitle => '附近的廁所、尿布台、哺乳室';

  @override
  String get familyIntro =>
      '每個按鈕都會在地圖 App 中打開你附近的地點。營業時間、無障礙情況和評論以地圖 App 顯示為準，請在那裡確認。';

  @override
  String get familyOpensMaps => '在地圖 App 中打開附近';

  @override
  String get familyToilets => '廁所';

  @override
  String get familyChanging => '尿布台';

  @override
  String get familyNursing => '哺乳室';

  @override
  String get familyPharmacy => '藥局';

  @override
  String get familyPlayground => '遊樂場';

  @override
  String get familyFood => '適合帶孩子的餐廳';

  @override
  String familyStroller(String name) {
    return '推嬰兒車出行：請讓$name規劃路線。她會提醒只有樓梯的車站或路線；如果來源沒說明有沒有電梯，她會說「不清楚」。';
  }

  @override
  String familyFares(String name) {
    return '兒童票價和免票年齡因營運者而異。除非$name給出來源，否則她會把兒童票價標為估計。';
  }

  @override
  String get walletCancelBooking => '取消訂位';

  @override
  String get walletCancelTitle => '取消這個訂位？';

  @override
  String walletCancelRefund(String amount) {
    return '航空公司退款$amount。';
  }

  @override
  String get walletCancelNoRefund => '此票價不退款。';

  @override
  String get walletCancelRefundUnknown => '航空公司尚未說明退款金額。';

  @override
  String get walletCancelToPayment => '退回訂位時的付款方式。';

  @override
  String get walletCancelToVoucher => '以航空公司抵用券退回，而不是現金。';

  @override
  String get walletCancelCredits => '航空公司還會發放可用於之後航班的額度。';

  @override
  String walletCancelUntil(String time) {
    return '這些條件有效至$time。';
  }

  @override
  String get walletCancelTest => '測試訂位：沒有人付款，因此不會有金流。';

  @override
  String get walletCancelKeep => '保留訂位';

  @override
  String get walletCancelled => '訂位已取消。';

  @override
  String walletCancelledNote(String amount) {
    return '已在航空公司取消。退款：$amount';
  }

  @override
  String get walletStatusCancelled => '已取消';

  @override
  String walletCancelledBanner(String date) {
    return '已於$date在航空公司取消。';
  }

  @override
  String get walletCancelNotYours => '此訂位是在另一支手機上完成的。請憑訂位代號向航空公司取消。';

  @override
  String get walletCancelRefused => '航空公司無法在這裡取消。請憑訂位代號聯絡航空公司。';

  @override
  String get walletCancelExpired => '這些條件已過期。請重新查詢目前的條件。';

  @override
  String get walletCancelOffline => '航空公司沒有回應。沒有取消任何內容，請再試一次。';

  @override
  String get walletCancelUnconfirmed => '回覆在途中遺失。重試前請先查看電子郵件：訂位可能已被取消。';

  @override
  String get walletCancelLimit => '此手機今天的請求次數過多。請明天再試。';

  @override
  String get walletCancelOff => '目前無法在 TravelBuddy 中取消。請憑訂位代號聯絡航空公司。';

  @override
  String get checkInTitle => '報平安';

  @override
  String get checkInSubtitle => '如果你沒準時報平安，信任的人會收到電子郵件';

  @override
  String get checkInIntro =>
      '獨自出門？設定一個時間。如果到時不久你還沒報平安，你的聯絡人會收到一封電子郵件，內含你的計畫，也可附上你所在的位置。由 TravelBuddy 伺服器寄出，所以即使手機關機或遺失也能送達。';

  @override
  String get checkInOff => '報平安提醒尚未開啟。開啟後，你可以在這裡設定。';

  @override
  String get checkInWho => '通知誰';

  @override
  String get checkInYourName => '對方認識的你的名字';

  @override
  String get checkInContactName => '對方的名字';

  @override
  String get checkInContactEmail => '對方的電子郵件';

  @override
  String get checkInNameInvalid => '只能使用文字字母。';

  @override
  String get checkInEmailInvalid => '請輸入電子郵件地址。';

  @override
  String get checkInAsk => '請對方確認';

  @override
  String checkInAsked(String contact) {
    return '已寄連結給$contact。對方在郵件中點選「確認」後即可開始。';
  }

  @override
  String get checkInRecheck => '再次檢查';

  @override
  String checkInConfirmed(String contact) {
    return '$contact已確認電子郵件地址。';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact已停止接收 TravelBuddy 的郵件。請選擇其他人。';
  }

  @override
  String get checkInWhen => '你何時報平安？';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes 分鐘';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours 小時';
  }

  @override
  String get checkInPickTime => '選擇時間';

  @override
  String checkInDueText(String time) {
    return '請在 $time 前報平安';
  }

  @override
  String get checkInTimeInvalid => '請選擇從現在起 5 分鐘到 24 小時之間的時間。';

  @override
  String get checkInGrace => '多久後寄郵件';

  @override
  String checkInGraceText(String contact, int minutes) {
    return '如果到點後 $minutes 分鐘你還沒報平安，$contact會收到一封郵件。';
  }

  @override
  String get checkInPlan => '你的計畫（選填）';

  @override
  String get checkInPlanHint => '你要去哪裡，怎麼回來';

  @override
  String get checkInShare => '附上我的位置';

  @override
  String get checkInShareText => '只在你錯過報平安時寄出：你最後已知的位置，以及其時間和精確度。';

  @override
  String get checkInStart => '開始報平安';

  @override
  String get checkInChannels => '通知方式';

  @override
  String checkInChannelEmail(String contact) {
    return '寄郵件給$contact';
  }

  @override
  String get checkInChannelEmailAny => '電子郵件';

  @override
  String get checkInChannelSms => '簡訊（SMS）';

  @override
  String get checkInChannelApp => '對方 TravelBuddy App 內通知';

  @override
  String get checkInReady => '已就緒';

  @override
  String get checkInNotAvailable => '尚未提供';

  @override
  String checkInSentAt(String time) {
    return '已於 $time 寄出';
  }

  @override
  String get checkInNotSent => '無法寄出';

  @override
  String get checkInBy => '報平安期限';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return '還剩 $hours 小時 $minutes 分鐘';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return '還剩 $minutes 分鐘';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return '如果你沒報平安，$contact會在 $time 收到郵件。';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return '報平安時間已過。現在就報平安，否則$contact會在 $time 收到郵件。';
  }

  @override
  String get checkInSafe => '我很安全：結束';

  @override
  String get checkInExtend => '延長 30 分鐘';

  @override
  String get checkInEnded => '已結束報平安。沒有寄出任何內容。';

  @override
  String checkInEndedAfterAlert(String contact) {
    return '已結束報平安。請告訴$contact你很安全。';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return '你錯過了報平安。$contact已於 $time 收到郵件。';
  }

  @override
  String checkInMissedFailed(String contact) {
    return '你錯過了報平安，但寄給$contact的郵件未能寄出。如需協助，請撥打當地緊急電話。';
  }

  @override
  String checkInLastHeard(String time) {
    return '伺服器最後一次收到這支手機的訊息是在 $time。';
  }

  @override
  String get checkInReminders => '這支手機會在報平安時間前提醒你。';

  @override
  String get checkInRemindersOff => '通知已關閉，這支手機不會提醒你。請留意時間。';

  @override
  String get checkInNoLocation => '無法讀取你的位置，因此未附上。';

  @override
  String get checkInReminderTitle => '該報平安了';

  @override
  String checkInReminderSoonTitle(String time) {
    return '請在 $time 前報平安';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return '開啟 TravelBuddy 並點選「我很安全」，否則$contact會在 $time 收到郵件。';
  }

  @override
  String get checkInChannelName => '報平安提醒';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact還沒有確認。請對方開啟郵件並點選「確認」。';
  }

  @override
  String get checkInTroubleGone => '伺服器上已沒有這次報平安，它已結束。';

  @override
  String get checkInTroubleLimit => '這支手機已達今天的上限。請明天再試。';

  @override
  String get checkInTroubleOffline => '沒有網路連線。未做任何變更：連線後再試。';

  @override
  String get checkInTroubleBusy => '伺服器忙碌中。未做任何變更：請稍後再試。';

  @override
  String get checkInTroubleRejected => '操作未成功。未做任何變更。';

  @override
  String checkInDeleteNote(String contact) {
    return '會先結束你的報平安：$contact不會收到郵件。';
  }

  @override
  String get privacyCheckIn =>
      '報平安：進行期間，你的名字、聯絡人的名字和電子郵件、你的計畫，以及你選擇附上的位置會傳送到 TravelBuddy 伺服器。如果你錯過報平安，聯絡人會在一封郵件中收到這些資訊。報平安結束後伺服器會刪除它（錯過的在一天後刪除）；聯絡人的電子郵件在一年未使用後，或對方停止接收郵件時立即被刪除。';

  @override
  String get convContinueTitle => '從上次中斷處繼續';

  @override
  String convContinueLast(String said) {
    return '最後一句：「$said」';
  }

  @override
  String get convContinue => '繼續對話';

  @override
  String get convStartNew => '開始新的對話';

  @override
  String get convContinueNote => '對話結束後 2 小時內可以繼續。繼續對話會算作今天的一次對話。';

  @override
  String get convNotContinued => '無法繼續之前的對話。請開始新的對話。';

  @override
  String get stepperLess => '減少一個';

  @override
  String get stepperMore => '增加一個';

  @override
  String get tripShareRow => '與旅伴共享';

  @override
  String get tripShareRowNote => '他們會在自己的手機上看到此行程，也可以修改';

  @override
  String tripSharedWith(String names) {
    return '已與 $names 共享';
  }

  @override
  String get tripJoin => '加入共享行程';

  @override
  String get groupTitle => '共享此行程';

  @override
  String get groupIntro => '你邀請的人會在自己的手機上看到此行程，也可以修改。各人手機連線時，修改會同步給所有人。';

  @override
  String get groupWhatShared => '共享的內容';

  @override
  String get groupShared => '行程的標題、地點和日期，行程安排和預算，旅行者姓名以及共同費用。';

  @override
  String get groupNotShared => '絕不共享：你的錢包、藥品、兒童卡片、報平安紀錄以及與 Lina 的對話。';

  @override
  String get groupKeptBefore =>
      '共享副本會保存在 TravelBuddy 伺服器上，直到行程結束後 30 天（無日期的行程為一年），或直到所有人都停止共享。';

  @override
  String groupKept(String date) {
    return '共享副本將於 $date 從 TravelBuddy 伺服器刪除，或在所有人停止共享後立即刪除。';
  }

  @override
  String get groupYourName => '你的名字（其他人看到的）';

  @override
  String get groupNameInvalid => '請使用 1 到 40 個字母、數字、空格、點或連字號。';

  @override
  String get groupShareButton => '共享此行程';

  @override
  String get groupInvite => '邀請碼';

  @override
  String groupInviteNote(String date) {
    return '只傳送給你邀請的人：持有邀請碼的任何人都可以在 $date 之前加入。';
  }

  @override
  String get groupInviteSend => '傳送邀請';

  @override
  String get groupInviteCopy => '複製';

  @override
  String get groupInviteCopied => '邀請已複製';

  @override
  String get groupInviteNew => '產生新邀請';

  @override
  String get groupInviteNewNote => '之前的邀請將失效。';

  @override
  String groupInviteMessage(String trip, String code) {
    return '在 TravelBuddy 加入我的行程「$trip」：在「行程」分頁選擇「加入共享行程」，然後貼上此邀請：$code';
  }

  @override
  String get groupMembers => '共享此行程的人';

  @override
  String groupMe(String name) {
    return '$name（你）';
  }

  @override
  String groupLeft(String names) {
    return '已停止共享：$names';
  }

  @override
  String get groupSyncNow => '立即同步';

  @override
  String groupUpToDate(String time) {
    return '已是最新 · $time 同步';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項修改待傳送',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline => '沒有網路。你的修改保存在本機，恢復連線後會傳送。';

  @override
  String groupLastChange(String who, String time) {
    return '最後修改：$who，$time';
  }

  @override
  String get groupConflictsTitle => '在兩支手機上都修改了';

  @override
  String groupConflictBody(String who) {
    return '$who 也修改了此項。請選擇所有人保留的版本。';
  }

  @override
  String get groupPartTrip => '標題、地點和日期';

  @override
  String get groupPartPlan => '行程安排';

  @override
  String get groupPartBudget => '預算';

  @override
  String get groupPartCosts => '費用幣別';

  @override
  String get groupPartTraveler => '旅行者';

  @override
  String get groupPartExpense => '費用';

  @override
  String groupMine(String value) {
    return '我的：$value';
  }

  @override
  String groupTheirs(String value) {
    return '對方的：$value';
  }

  @override
  String get groupDeleted => '已刪除';

  @override
  String get groupKeepMine => '保留我的';

  @override
  String get groupUseTheirs => '使用對方的';

  @override
  String get groupLeave => '在本機停止共享';

  @override
  String get groupLeaveTitle => '停止共享此行程？';

  @override
  String get groupLeaveBody => '你將不再收到其他人的修改，他們也不會再收到你的修改。行程會以現在的樣子保留在本機上。';

  @override
  String get groupLeaveYes => '停止共享';

  @override
  String get groupGone => '此行程已不再共享：其他人都已停止共享，或共享副本已在行程結束後刪除。你的副本仍保留在本機上。';

  @override
  String get groupOff => '目前無法共享行程。已共享的行程會繼續同步。';

  @override
  String get groupBusy => 'TravelBuddy 伺服器忙碌中。請一分鐘後再試。';

  @override
  String get groupLimit => '本機今天共享或加入的行程已達上限。請明天再試。';

  @override
  String get groupInviteInvalid => '此邀請無效。可能輸入有誤、已被新邀請取代，或已超過 7 天。請索取新的邀請。';

  @override
  String get groupFull => '此行程已有 12 人共享，這是共享行程的人數上限。';

  @override
  String get groupTooLarge => '此行程太大，無法共享：行程安排或費用清單太長。';

  @override
  String get groupFailed => '操作失敗。請再試一次。';

  @override
  String get groupJoinIntro => '貼上旅伴傳給你的邀請。行程隨後會出現在你的手機上，修改會同步給所有人。';

  @override
  String get groupJoinCode => '邀請碼';

  @override
  String get groupJoinButton => '加入行程';

  @override
  String get groupJoinBadCode => '這不是 TravelBuddy 邀請。邀請以 TB1- 開頭。';

  @override
  String groupJoined(String trip) {
    return '你已加入「$trip」。';
  }

  @override
  String get privacySharedTrips =>
      '共享行程：共享行程的標題、地點、日期、行程安排、預算、旅行者姓名和費用，以及共享者的姓名，會保存在 TravelBuddy 伺服器上，直到行程結束後 30 天（無日期的行程為一年），或直到所有人都停止共享。';

  @override
  String get groupWhereTitle => '大家在哪裡';

  @override
  String get groupWhereRowNote => '互相顯示所在位置，並約好集合點';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人正在顯示位置',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => '集合點';

  @override
  String get groupPointNone => '還沒有集合點。在你站的地方設一個，方便大家找到。';

  @override
  String get groupPointSetHere => '在這裡設集合點';

  @override
  String get groupPointMoveHere => '移到這裡';

  @override
  String get groupPointClear => '清除集合點';

  @override
  String groupPointAt(String time) {
    return '$time集合';
  }

  @override
  String get groupPointNoTime => '未約定時間';

  @override
  String groupPointBy(String name, String time) {
    return '由$name於$time設定';
  }

  @override
  String groupPointByYou(String time) {
    return '由你於$time設定';
  }

  @override
  String get groupPointWalk => '步行前往';

  @override
  String get groupPointDialogTitle => '在你所在的地方設集合點';

  @override
  String get groupPointHereNote => '集合點就是你現在站的地方。共享這趟旅行的每個人都會看到。';

  @override
  String get groupPointLabel => '名稱';

  @override
  String get groupPointLabelHint => '例如：市場東門';

  @override
  String get groupPointLabelInvalid => '請取一個不超過 80 個字元的名稱。';

  @override
  String get groupPointTime => '集合時間（選填）';

  @override
  String get groupPointPickTime => '選擇時間';

  @override
  String get groupPointRemoveTime => '移除時間';

  @override
  String get groupPointSave => '設定集合點';

  @override
  String get groupEveryone => '所有人';

  @override
  String groupWalkToPoint(int minutes) {
    return '步行到集合點約 $minutes 分鐘';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return '離你步行約 $minutes 分鐘';
  }

  @override
  String groupAway(String distance) {
    return '相距 $distance';
  }

  @override
  String get groupUpdatedNow => '剛剛更新';

  @override
  String groupUpdatedAgo(int minutes) {
    return '$minutes 分鐘前更新';
  }

  @override
  String groupLastSeen(String time) {
    return '最後一次出現於 $time';
  }

  @override
  String get groupNotShowing => '未顯示位置';

  @override
  String get groupYouNotShowing => '你沒有顯示自己的位置';

  @override
  String groupOnMap(String name) {
    return '在地圖上查看$name';
  }

  @override
  String get groupWalkNote => '步行時間是依直線距離估算的。實際路線請看地圖 App。';

  @override
  String get groupYourLocation => '你的位置';

  @override
  String get groupShowIntro =>
      '在你選定的時間內，讓其他人看到你在哪裡。只在手機上開著 TravelBuddy 時傳送，時間到會自動停止。';

  @override
  String groupShowHours(int hours) {
    return '$hours 小時';
  }

  @override
  String get groupShowButton => '顯示我的位置';

  @override
  String groupShowingUntil(String time) {
    return '其他人在 $time 之前可以看到你的位置。';
  }

  @override
  String get groupShowingNote => 'TravelBuddy 開著時傳送。關閉後，其他人看到的是你最後一次出現的時間。';

  @override
  String get groupStopShowing => '停止顯示我的位置';

  @override
  String distMeters(String n) {
    return '$n 公尺';
  }

  @override
  String distKm(String n) {
    return '$n 公里';
  }

  @override
  String distMiles(String n) {
    return '$n 英里';
  }

  @override
  String get privacyGroupLocation =>
      '你的位置（僅在你向共享旅行顯示時）：你的位置會傳送到 TravelBuddy 的伺服器，供共享該旅行的人查看；在你選定的時間結束、你停止顯示或離開旅行時刪除。集合點在集合時間 3 小時後刪除（沒有時間則一天後）。';

  @override
  String get voteTitle => '群組決定';

  @override
  String get voteRowNote => '向群組提問，每個人用自己的手機投票';

  @override
  String get voteNone => '還沒有向群組提出的問題。提一個問題，每個人用自己的手機投票。';

  @override
  String get voteAsk => '問問群組';

  @override
  String get voteAskNew => '問別的問題';

  @override
  String voteAskedBy(String name) {
    return '提問人：$name';
  }

  @override
  String get voteAskedByYou => '提問人：你';

  @override
  String voteClosesAt(String time) {
    return '投票截止於 $time';
  }

  @override
  String get voteOpenUntilCounted => '開放至有人計票';

  @override
  String voteCountedBy(String name, String time) {
    return '計票人：$name，$time';
  }

  @override
  String voteClosedAt(String time) {
    return '$time 截止';
  }

  @override
  String voteDecided(String option) {
    return '已決定：$option';
  }

  @override
  String voteTie(String options) {
    return '平手：$options';
  }

  @override
  String get voteNoVotes => '沒有人投票';

  @override
  String voteProgress(int voted, int total) {
    return '已投票：$voted/$total';
  }

  @override
  String voteWaitingFor(String names) {
    return '尚未投票：$names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 票',
      zero: '無人投票',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return '不計入 · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name：$need';
  }

  @override
  String get voteYourChoice => '你的選擇';

  @override
  String get voteWithdraw => '撤回我的投票';

  @override
  String get voteCount => '現在計票';

  @override
  String get voteNeedsTitle => '群組選擇時的需求';

  @override
  String get voteNeedsNote => '與你共享此行程的人可以看到。標明不符合這些需求的選項不計入票數。';

  @override
  String get needStepFree => '無階梯通行';

  @override
  String get needVegetarian => '素食';

  @override
  String get needVegan => '全素';

  @override
  String get needHalal => '清真';

  @override
  String get needGlutenFree => '無麩質';

  @override
  String get voteChanged => '你查看時投票有了變化。這是最新情況。';

  @override
  String get voteStillOpen => '別人的問題還在投票中。請先計票，或等它截止。';

  @override
  String get voteNewTitle => '問問群組';

  @override
  String get voteNewQuestion => '問題';

  @override
  String get voteNewQuestionHint => '例如：今晚在哪裡吃飯？';

  @override
  String get voteNewOptions => '選項';

  @override
  String voteNewOption(int n) {
    return '選項 $n';
  }

  @override
  String get voteNewRemove => '刪除此選項';

  @override
  String get voteNewDoesNotSuit => '不適合：';

  @override
  String get voteNewNeedQuestion => '請寫下問題，最多 120 個字元。';

  @override
  String get voteNewNeedOptions => '請寫至少兩個不同的選項，每個最多 80 個字元。';

  @override
  String get voteNewAdd => '新增選項';

  @override
  String get voteNewOpenFor => '投票截止';

  @override
  String get voteForCounted => '計票時';

  @override
  String voteForMinutes(int minutes) {
    return '$minutes 分鐘後';
  }

  @override
  String voteForHours(int hours) {
    return '$hours 小時後';
  }

  @override
  String get voteNewSend => '傳送給群組';

  @override
  String get privacyGroupVote =>
      '你的投票和你在群組選擇時的需求，僅限共享行程：會傳送到 TravelBuddy 的伺服器，供共享該行程的人查看。投票在計票一天後刪除；你的需求在你變更、離開行程時或隨行程一起刪除。';

  @override
  String get tapAskGroup => '請群組投票';

  @override
  String get arrivalTitle => '抵達須知';

  @override
  String get arrivalRowNote => '第一晚、緊急電話、錢。離線可用。';

  @override
  String arrivalIn(String country) {
    return '抵達$country';
  }

  @override
  String get arrivalSaved => '這裡的所有內容都已儲存在手機上，沒有網路也能使用。';

  @override
  String get arrivalStayTitle => '第一晚';

  @override
  String get arrivalStayNone => '票夾裡還沒有第一晚的訂房。出發前新增，落地時就能在這裡看到。';

  @override
  String get arrivalStayAdd => '在票夾中新增預訂';

  @override
  String get arrivalDirections => '在地圖 App 中查看路線';

  @override
  String arrivalFaresNone(String country) {
    return '$country的一般計程車和大眾運輸費用尚未核實，因此不顯示。';
  }

  @override
  String get arrivalEmergencyTitle => '緊急電話';

  @override
  String get arrivalMoneyTitle => '錢和電話';

  @override
  String get arrivalCurrency => '當地貨幣';

  @override
  String get arrivalCallingCode => '國際電話國碼';

  @override
  String arrivalFacts(String date) {
    return '貨幣和國碼來自公開資料，截至$date。';
  }

  @override
  String arrivalCashSimNone(String country) {
    return '$country的提款地點和 SIM 或 eSIM 購買地點尚未核實。';
  }

  @override
  String get arrivalScamsTitle => '詐騙與習俗';

  @override
  String arrivalScamsNone(String country) {
    return '$country的常見詐騙和當地習俗尚未審核，因此不加猜測，不顯示任何內容。';
  }

  @override
  String get arrivalNoCountry => 'TravelBuddy 還不認識這趟旅行的國家，因此沒有抵達須知。';

  @override
  String get sosTitle => '快速求助';

  @override
  String get sosSetupTitle => '隱密求救';

  @override
  String get sosHelpNote => '隱密分享位置、假來電、緊急電話';

  @override
  String get sosIntro =>
      '用於無法公開打電話的時候。快速求助會在有限時間內與你的安全聯絡人分享你的位置，可以顯示一通假來電幫你脫身，並讓緊急電話一點即撥。它不發出任何聲音，也從不自行撥打任何電話。';

  @override
  String get sosHowTitle => '如何開啟快速求助';

  @override
  String get sosHowIcon => '在主畫面上長按 TravelBuddy 圖示，然後選擇「快速求助」';

  @override
  String get sosHowHelp => '或長按 App 底部的「求助」';

  @override
  String get sosWhoTitle => '通知誰';

  @override
  String get sosNoContactSetup =>
      '還沒有安全聯絡人。新增一位：對方確認一次電子郵件地址，之後你使用快速求助時，對方會收到你位置的連結。';

  @override
  String get sosSetUp => '新增安全聯絡人';

  @override
  String get sosShareOffSetup => '電子郵件分享尚未開啟。在此之前，快速求助會提供透過訊息傳送位置。';

  @override
  String get sosShareFor => '分享我的位置時間';

  @override
  String sosMinutes(int minutes) {
    return '$minutes 分鐘';
  }

  @override
  String get sosCallerTitle => '假來電來自';

  @override
  String get sosCallerDefault => '家';

  @override
  String get sosCallerHint => '假來電顯示的名字';

  @override
  String get sosTryCall => '試試假來電';

  @override
  String get sosTry => '試試快速求助（不傳送任何內容）';

  @override
  String get sosFakeCall => '假來電';

  @override
  String get sosNeverDials => '這裡不會自行撥打任何電話，頁面也不發出聲音。';

  @override
  String sosCounting(String name, int seconds) {
    return '$seconds 秒後與$name分享你的位置';
  }

  @override
  String get sosCancel => '取消';

  @override
  String get sosCancelled => '已取消，未傳送任何內容。';

  @override
  String get sosStarting => '正在分享你的位置…';

  @override
  String sosSharing(String name, String time) {
    return '正在與$name分享你的位置，直到 $time';
  }

  @override
  String sosSent(String name, String time) {
    return '已於 $time 透過電子郵件傳送連結給$name。';
  }

  @override
  String sosNotSent(String name) {
    return '無法傳送電子郵件給$name。請同時透過訊息傳送你的位置。';
  }

  @override
  String get sosStop => '停止分享';

  @override
  String get sosEnded => '已停止分享，不再傳送任何內容。';

  @override
  String get sosQueued => '沒有網路。TravelBuddy 開啟期間，一旦連線就會分享你的位置。';

  @override
  String get sosNoContact => '未設定安全聯絡人，因此無法透過電子郵件分享你的位置。';

  @override
  String sosNotConfirmed(String name) {
    return '$name尚未確認電子郵件地址，因此無法傳送任何內容。';
  }

  @override
  String get sosShareOff => '電子郵件分享尚未開啟。';

  @override
  String get sosShareFailed => '這次分享沒有成功。';

  @override
  String get sosMessageNote => '你可以透過訊息 App 自己傳送位置。';

  @override
  String get sosSendMessage => '透過訊息傳送我的位置';

  @override
  String sosMessage(String link, String time, int meters) {
    return '我需要幫助。我在這裡：$link（$time，精確度約 $meters 公尺）。';
  }

  @override
  String get sosMessageNoPlace => '我需要幫助。我的手機無法確定我的位置。';

  @override
  String get sosTrialNote => '演練：不會傳送任何內容給任何人。快速求助就是這個樣子。';

  @override
  String get fakeIncoming => '來電';

  @override
  String get fakeAccept => '接聽';

  @override
  String get fakeDecline => '拒絕';

  @override
  String get fakeEnd => '掛斷';

  @override
  String get privacySos =>
      '快速求助，僅在你使用時：你的位置會傳到 TravelBuddy 的伺服器，你的安全聯絡人會收到一封附有連結的電子郵件；App 開啟期間會更新，直到你選擇的時間，之後刪除。';
}
