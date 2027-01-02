// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure => 'ガイドは人ではなく、AIのコンパニオンです。';

  @override
  String get translationNotice => 'この言語はAIが翻訳したもので、まだネイティブスピーカーによる確認を受けていません。';

  @override
  String get navCompanion => 'ガイド';

  @override
  String get navTrip => '旅程';

  @override
  String get navWallet => 'ウォレット';

  @override
  String get navHelp => 'ヘルプ';

  @override
  String get navMore => 'その他';

  @override
  String get screenWelcome => 'ようこそ';

  @override
  String get screenCompanion => 'ガイド';

  @override
  String get screenTripAndMap => '旅程と地図';

  @override
  String get screenInterpreter => '通訳';

  @override
  String get screenWalletAndScan => 'ウォレットとスキャン';

  @override
  String get screenHelpAndReminders => 'ヘルプとリマインダー';

  @override
  String get screenPassAndOffers => 'パスとお得情報';

  @override
  String get screenSettings => '設定';

  @override
  String get purposeCompanion => '話す、通訳する、スキャンする、助けを求める。進行中の旅はいつでも表示されます。';

  @override
  String get purposeTrip => '旅程、ルート、そして次にすること。';

  @override
  String get purposeInterpreter => '相手の言語で会話できます。双方の言葉が画面に表示されます。';

  @override
  String get purposeWallet => 'チケットやパスを元の形のまま保存し、オフラインでも使えます。';

  @override
  String get purposeHelp => '通信がなくても、パスがなくても使える緊急番号とヘルプ。';

  @override
  String get purposePass => 'トリップパス、使用状況、そして希望する場合のお得情報。';

  @override
  String get comingLater => 'この機能は今後のテスト版で追加されます。';

  @override
  String get helpFindNumbers => '各国の緊急番号';

  @override
  String get coverageTitle => 'TravelBuddyが使える場所';

  @override
  String get coverageSubtitle => 'すべての国と地域、およびその対応状況';

  @override
  String get coverageSearchHint => '国や地域を検索';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesStringの国と地域、$languagesStringの言語。$date時点のデータ。';
  }

  @override
  String get coverageLoadError => '対応状況のデータを読み込めませんでした。';

  @override
  String get layerAvailable => '利用可能(未確認)';

  @override
  String get layerReviewed => '現地の話者が確認済み';

  @override
  String get layerVerified => '実際の旅で検証済み';

  @override
  String get chipAvailable => '利用可能';

  @override
  String get chipReviewed => '確認済み';

  @override
  String get chipVerified => '検証済み';

  @override
  String get layerAvailableExplain => '公開データとAIで動作します。この場所についてはまだ誰も確認していません。';

  @override
  String get layerReviewedExplain => '現地の言語の話者が、緊急・購入・安全に関する情報を確認しました。';

  @override
  String get layerVerifiedExplain =>
      '実際の旅行者がここでTravelBuddyを使い、主要な流れが正しく機能しました。';

  @override
  String get fieldRegion => '地域';

  @override
  String get fieldCapital => '首都';

  @override
  String get fieldCallingCode => '国番号';

  @override
  String get fieldCurrency => '通貨';

  @override
  String get fieldLanguages => '公用語';

  @override
  String get fieldTimeZones => 'タイムゾーン';

  @override
  String get emergencyTitle => '緊急番号';

  @override
  String get emergencyAllServices => 'すべての緊急サービス';

  @override
  String get emergencyPolice => '警察';

  @override
  String get emergencyAmbulance => '救急';

  @override
  String get emergencyFire => '消防';

  @override
  String get emergencyNotes => '備考';

  @override
  String get emergencyUnknown => 'この地域の番号は不明です。必要になる前に、現地で尋ねるか通信事業者に確認してください。';

  @override
  String get emergencyReviewed => '公式情報と照合済みです。';

  @override
  String emergencyUnreviewed(String date) {
    return '$dateに公開情報から取得。現地の話者による確認はまだです。';
  }

  @override
  String emergencyCall(String number) {
    return '$numberに電話';
  }

  @override
  String get availabilityTitle => '提供状況';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => '公共交通機関のルート';

  @override
  String get valueUnknown => '不明';

  @override
  String get valueYes => 'はい';

  @override
  String get valueNo => 'いいえ';

  @override
  String get valueNone => 'なし';

  @override
  String get valuePartial => '一部';

  @override
  String get valueLimited => '限定的';

  @override
  String get settingsLanguage => 'アプリの言語';

  @override
  String get settingsLanguageSystem => '端末と同じ';

  @override
  String get settingsTheme => '外観';

  @override
  String get themeSystem => '端末と同じ';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get settingsTextSize => '文字サイズ';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => '動きを減らす';

  @override
  String get settingsReduceMotionHint => 'アニメーションを減らします。ガイドの顔は静止します。';

  @override
  String get settingsAbout => 'アプリ情報とデータの出典';

  @override
  String aboutVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get aboutData =>
      '国のデータは mledoze/countries(Open Database License)を改変して使用。緊急番号は Wikipedia(CC BY-SA 4.0)を改変して使用。タイムゾーンは IANA Time Zone Database より。';

  @override
  String get aboutLicences => 'オープンソースライセンス';

  @override
  String get welcomeHeadline => '旅先でも、あなたの地元の友だち';

  @override
  String get welcomeStart => '旅を始める';

  @override
  String get welcomeLater => 'まずは見てみる';

  @override
  String get tripEmptyTitle => 'まだ旅がありません';

  @override
  String get tripEmptyBody => '行き先を教えてください。位置情報は必要ありません。';

  @override
  String get tripNew => '新しい旅';

  @override
  String get tripEdit => '旅を編集';

  @override
  String get tripDestination => '行き先';

  @override
  String get tripDestinationPick => '国または地域を選ぶ';

  @override
  String get tripPlace => '最初に行く場所';

  @override
  String get tripPlaceHint => '市区町村、地域、住所など(例:浅草)';

  @override
  String get tripDates => '旅行日程';

  @override
  String get tripDatesNotSet => '日程は未設定';

  @override
  String tripDatesRange(String start, String end) {
    return '$start〜$end';
  }

  @override
  String get tripChooseDates => '日程を選ぶ';

  @override
  String get tripClearDates => '日程を消す';

  @override
  String get tripTravelers => '旅行する人';

  @override
  String get tripReplyLanguage => 'ガイドが話す言語';

  @override
  String get tripLocalLanguage => '現地の人との通訳言語';

  @override
  String get languageSameAsApp => 'アプリと同じ';

  @override
  String get tripSave => '旅を保存';

  @override
  String get tripDelete => '旅を削除';

  @override
  String tripDeleteConfirm(String title) {
    return '$titleを削除しますか?旅行者の情報は残ります。';
  }

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionDelete => '削除';

  @override
  String get actionSave => '保存';

  @override
  String get tripActive => '進行中の旅';

  @override
  String get tripMakeActive => 'この旅を進行中にする';

  @override
  String get tripOtherTrips => 'ほかの旅';

  @override
  String get tripNeedsDestination => '先に行き先を選んでください。';

  @override
  String tripOverlapWarning(String title) {
    return 'この日程は$titleと重なっています。開いている旅が正しいか確認してください。';
  }

  @override
  String get tripDataRecovered =>
      '保存された旅行の一部を読み込めなかったため、このスマートフォンに別途保管しました。旅行を確認し、足りないものを追加してください。';

  @override
  String get travelerAdd => '旅行者を追加';

  @override
  String get travelerName => '名前';

  @override
  String get travelerLabel => 'ラベル(任意)';

  @override
  String get travelerLabelHint => '例:母、または名字';

  @override
  String travelerDuplicate(String name) {
    return '$nameという人がすでに登録されています。チケットが混ざらないようにラベルを付けてください。';
  }

  @override
  String get travelerStepFree => '段差のないルートが必要';

  @override
  String get travelerYou => 'あなた';

  @override
  String companionActiveTrip(String title) {
    return '進行中の旅:$title';
  }

  @override
  String get companionNoTrip => '進行中の旅はありません。「旅程」で選ぶか始めてください。';

  @override
  String get factLive => 'リアルタイム';

  @override
  String get factScheduled => '時刻表';

  @override
  String get factCached => '最終取得';

  @override
  String get factEstimated => '推定';

  @override
  String get factUnknown => '不明';

  @override
  String factCheckedAt(String time) {
    return '$timeに確認';
  }

  @override
  String factSource(String name) {
    return '出典:$name';
  }

  @override
  String get factLiveUnavailable => 'リアルタイム情報は利用できません';

  @override
  String get medTitle => '服薬リマインダー';

  @override
  String get medSubtitle => 'ご自身の予定どおりに、オフラインでもお知らせ';

  @override
  String get medNotAdvice =>
      'リマインダーは入力された予定に従います。TravelBuddyは医療上の助言を行いません。予定を変える前に医師または薬剤師に相談してください。';

  @override
  String get medAdd => '服薬リマインダーを追加';

  @override
  String get medEmpty => '服薬リマインダーはまだありません。';

  @override
  String get medLabel => '薬の名前(パッケージの表記どおり)';

  @override
  String get medInstructions => '医師または薬剤師からの指示';

  @override
  String get medInstructionsHint => '入力したとおりに保存され、アプリが変更することはありません';

  @override
  String get medTimes => '時刻';

  @override
  String get medAddTime => '時刻を追加';

  @override
  String get medZone => 'これらの時刻のタイムゾーン';

  @override
  String get medZoneInvalid => '一覧からタイムゾーンを選んでください。';

  @override
  String get medUsePhoneZone => 'この端末のタイムゾーンを使う';

  @override
  String get medNeedTime => '時刻を1つ以上追加してください。';

  @override
  String get medNeedLabel => '薬の名前を入力してください。';

  @override
  String medSimilar(String label) {
    return 'すでに保存されている$labelと似ています。確定する前に両方を確認してください。';
  }

  @override
  String get medReplacement => '旅行中は別の予定を使う';

  @override
  String get medReplacementHint => '医師または薬剤師からこの旅行用の予定をもらっている場合のみ。';

  @override
  String get medReview => '確認して確定';

  @override
  String get medReviewIntro => 'よく読み返してください。リマインダーは確定後に始まります。';

  @override
  String get medConfirm => '確定してリマインダーをオンにする';

  @override
  String get medChange => '変更';

  @override
  String get medDraft => '未確定:リマインダーなし';

  @override
  String get medOn => 'リマインダーオン';

  @override
  String get medTripScheduleActive => '旅行用の予定を使用中';

  @override
  String get medToday => '前後24時間';

  @override
  String medPreview(String time, String place) {
    return '$placeでは$timeです';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return '$placeでは翌日の$timeです';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return '$placeでは前日の$timeです';
  }

  @override
  String get medStatusUpcoming => '予定';

  @override
  String get medStatusDue => '服用時刻です';

  @override
  String get medStatusSnoozed => 'スヌーズ中';

  @override
  String get medStatusTaken => '服用済み';

  @override
  String get medStatusDismissed => '閉じました(服用済みにはしていません)';

  @override
  String get medStatusMissed => '服用しそびれました。遅れて飲む前に、予定を確認するか専門家に相談してください。';

  @override
  String get medTaken => '服用済み';

  @override
  String get medSnooze => '10分後に再通知';

  @override
  String get medDismiss => '閉じる';

  @override
  String get medShowNames => '通知に薬の名前を表示する';

  @override
  String get medShowNamesHint => 'オフの場合、ロック画面には「いつもの習慣の時間です」とだけ表示されます。';

  @override
  String get medClockChange => '時刻の切り替えで移動';

  @override
  String get medDelete => 'リマインダーを削除';

  @override
  String medDeleteConfirm(String label) {
    return '$labelとその記録を削除しますか?';
  }

  @override
  String get notifGenericTitle => '習慣のリマインダー';

  @override
  String get notifGenericBody => 'いつもの習慣の時間です。';

  @override
  String notifNamedTitle(String label) {
    return '$labelの時間です';
  }

  @override
  String get medDeliveryOff =>
      'TravelBuddyの通知がオフのため、リマインダーはアプリ内にのみ表示されます。端末の設定で許可できます。';

  @override
  String get medDeliveryLate =>
      'この端末ではリマインダーが数分遅れることがあります。時間どおりに届くよう、端末の設定でTravelBuddyのアラームとリマインダーを許可してください。';

  @override
  String get medDeliveryNotAsked => '予定を確定すると、通知の送信許可をお願いします。';

  @override
  String get medRecovered =>
      '保存された服薬リマインダーの一部を読み込めなかったため、この端末内に別途保管しました。一覧を確認し、足りないものを追加してください。';

  @override
  String get medNextDoses => '確定後の次の服用';

  @override
  String medLastTaken(String when) {
    return '最後に服用済みにした日時:$when';
  }

  @override
  String medSwitchWarning(String when) {
    return '$whenに服用済みとして記録されています。この予定の最初の服用の前に、医師または薬剤師の計画を確認してください。';
  }

  @override
  String medScheduledUntil(String date) {
    return '端末のリマインダーは$dateまで設定されています。それまでにTravelBuddyを開くと、次の分が設定されます。';
  }

  @override
  String get medConfirmedInAppOnly => '確定済み:リマインダーはアプリ内にのみ表示';

  @override
  String get setAsideDelete => '別途保管したコピーを削除';

  @override
  String get saveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String get childCardLost => '迷子になりました。助けてください。';

  @override
  String childCardName(String name) {
    return 'わたしの名前は$nameです。';
  }

  @override
  String childCardAge(String age) {
    return '年齢：$age';
  }

  @override
  String childCardNotes(String notes) {
    return 'アレルギー・医療メモ：$notes';
  }

  @override
  String childCardCall(String phone) {
    return '親に電話してください：$phone';
  }

  @override
  String childCardStay(String stay) {
    return '滞在先：$stay';
  }

  @override
  String get childCardsTitle => '子ども用カード';

  @override
  String get childCardsSubtitle => '迷子になった子どものための現地語のカード。オフラインで使えます。';

  @override
  String get childCardAdd => '子どもを追加';

  @override
  String get childCardEditTitle => '子ども用カード';

  @override
  String get childCardFieldName => '子どもの名前';

  @override
  String get childCardFieldAge => '年齢（任意）';

  @override
  String get childCardFieldNotes => 'アレルギー・医療メモ（任意）';

  @override
  String get childCardFieldPhone => '保護者の電話番号';

  @override
  String get childCardFieldStay => '滞在先（任意）';

  @override
  String get childCardPhotoTake => '写真を撮る';

  @override
  String get childCardPhotoChoose => '写真を選ぶ';

  @override
  String get childCardPhotoRemove => '写真を削除';

  @override
  String get childCardShare => '共有または印刷';

  @override
  String get childCardNoTrip => '現地語でも表示するには、旅行を選んでアクティブにしてください。';

  @override
  String childCardNoLocal(String language) {
    return 'このカードはまだ$languageに対応していないため、英語で表示しています。';
  }

  @override
  String get childCardNeedName => '子どもの名前を入力してください。';

  @override
  String get childCardNeedPhone => '連絡先の電話番号を入力してください。';

  @override
  String get childCardAgeInvalid => '0〜17の年齢を入力してください。';

  @override
  String childCardDeleteConfirm(String name) {
    return '$nameのカードを削除しますか？写真も削除されます。';
  }

  @override
  String get childCardPrivacy =>
      'この端末に保存されます。共有しない限りTravelBuddyがどこかへ送ることはありませんが、端末自体のバックアップに含まれる場合があります。';

  @override
  String get childCardEmpty => '子ども用カードはまだありません。';

  @override
  String get childCardEdit => 'カードを編集';

  @override
  String get childCardRecovered =>
      '保存された子ども用カードの一部を読み込めなかったため、この端末に別途保管しました。一覧を確認し、足りないものを追加してください。';

  @override
  String get childCardShareFailed => 'カードを共有できませんでした。もう一度お試しください。';

  @override
  String get childCardNoLocalKnown => 'この目的地の現地語が不明なため、カードは英語で表示しています。';

  @override
  String get navToday => '今日';

  @override
  String get navTrips => '旅行';

  @override
  String navTalk(String name) {
    return '$nameに会う';
  }

  @override
  String get aiGuideLabel => 'AIガイド';

  @override
  String get todayNoTrip => 'どこへ行きましょう？';

  @override
  String get todayStartTrip => '旅行を始める';

  @override
  String get todaySeeTrip => '旅行を見る';

  @override
  String guideGreeting(String name) {
    return 'こんにちは！AIガイドの$nameです。道案内や人との会話、安全な旅をお手伝いします。';
  }

  @override
  String get guideHear => 'ガイドの声を聞く';

  @override
  String get guideStop => '停止';

  @override
  String get guidePreviewNote => 'プレビュー：AIガイドの顔と、スマートフォン本体の音声です。会話機能は今後追加されます。';

  @override
  String get guideVoiceFallback => 'この端末にはまだこの言語の音声がないため、ガイドは英語で話しています。';

  @override
  String get todayPickTrip => 'どの旅行中ですか？';

  @override
  String get todayChooseTrip => '旅行を選ぶ';

  @override
  String get guideNoVoice => 'この端末には読み上げ用の音声がないため、ガイドの言葉は字幕でのみ表示されます。';

  @override
  String get childCardDeleteWaiting =>
      '写真をまだ保存中のため、カードは削除されていません。少し待ってからもう一度「削除」を押してください。';

  @override
  String linaAndYou(String name) {
    return '$nameとあなた';
  }

  @override
  String get linaAndYouHint => '名前、あなたの呼び方、覚えていること';

  @override
  String get guideNotPerson => 'あなたのAIガイドです（人間ではありません）';

  @override
  String get guideNameLabel => '名前';

  @override
  String guideNameHint(String name) {
    return '空欄にすると$nameになります。';
  }

  @override
  String get callMeLabel => 'あなたの呼び方';

  @override
  String get callMeNotSet => '未設定';

  @override
  String get callMeHint => 'このスマートフォンに保存されます。スマートフォン本体のバックアップに含まれる場合があります。';

  @override
  String get toneLabel => '話し方';

  @override
  String get toneFriendly => 'フレンドリー';

  @override
  String get toneProfessional => 'ていねい';

  @override
  String get tonePlayful => '陽気';

  @override
  String toneNote(String name) {
    return '会話ができるようになると、$nameがこの話し方を使います。';
  }

  @override
  String memoriesTitle(String name) {
    return '$nameが覚えていること';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'このスマートフォンに保存されます。スマートフォン自体のバックアップに含まれることがあります。$nameと話している間、役立つときに$nameが読み取り、会話とともにGoogleのGeminiに送られます。いつでも削除できます。';
  }

  @override
  String get memoriesEmpty => 'まだありません。アレルギーや好きな食べ物など、覚えておいてほしいことを追加しましょう。';

  @override
  String get memoryAdd => '追加する';

  @override
  String get memoryAddHint => '例：ナッツアレルギーがあります';

  @override
  String get memoryForget => '忘れる';

  @override
  String get memoriesForgetAll => 'すべて忘れる';

  @override
  String memoriesForgetAllConfirm(String name) {
    return '$nameが覚えていることをすべて忘れますか？元に戻せません。';
  }

  @override
  String get memoryForgotten => '忘れました';

  @override
  String get actionUndo => '元に戻す';

  @override
  String memoriesFull(String name) {
    return '$nameが覚えられるのは50件までです。追加するには1件削除してください。';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'こんにちは、$youさん！AIガイドの$nameです。道案内や人との会話、安全な旅をお手伝いします。';
  }

  @override
  String guideRecovered(String name) {
    return '$nameが覚えていた内容の一部を読み込めなかったため、このスマートフォンに別に保管しました。一覧を確認し、足りないものを追加してください。';
  }

  @override
  String get undoChangedSince => 'その後に変更されたため、元に戻せません。';

  @override
  String helpEmergencyIn(String country) {
    return '$countryでの緊急時';
  }

  @override
  String get helpNoTrip =>
      '目的地を入れた旅行を追加すると、その国の緊急番号がここに表示されます。どの国の番号も、下からワンタップで見られます。';

  @override
  String get helpAllCountries => 'すべての国の緊急番号';

  @override
  String get helpDialerNote =>
      'ボタンを押すと番号が入力された状態で電話アプリが開きます。発信はご自身で行います。オフラインでも使えます。';

  @override
  String helpCannotCall(String number) {
    return 'この端末では電話をかけられません。電話機から$numberにかけてください。';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'ほかに: $number';
  }

  @override
  String faceTestOpen(String name) {
    return '$nameのビデオの顔を試す（テスト）';
  }

  @override
  String get faceTestTitle => 'ビデオの顔（テスト）';

  @override
  String faceTestNote(String name, int minutes) {
    return '$nameのライブの声で話すリアルな顔のテストです。インターネットを使い、1回のセッションは最長$minutes分です。';
  }

  @override
  String get faceTestStart => '開始';

  @override
  String faceTestSayHello(String name) {
    return '$nameにあいさつしてもらう';
  }

  @override
  String get faceTestHelloPrompt => '短い一、二文で温かくあいさつして、旅行で何を手伝えるか教えてください。';

  @override
  String get faceTestConnecting => '接続しています…';

  @override
  String get faceTestEnded => 'セッションが終了しました。';

  @override
  String get faceTestUnavailable => 'ビデオの顔は今は使えません。後でもう一度お試しください。';

  @override
  String get faceTestLimit => '今日のビデオの顔のセッションは使い切りました。明日もう一度お試しください。';

  @override
  String get faceTestOffline => '接続がありません。インターネットを確認して、もう一度お試しください。';

  @override
  String guideVoiceNote(String name) {
    return 'オンラインのとき$nameは自然なAIの声で話し、オフラインのときはスマートフォンの声で話します。';
  }

  @override
  String convTalk(String name) {
    return '$nameと話す';
  }

  @override
  String get convStart => '話しはじめる';

  @override
  String get convEnd => '会話を終える';

  @override
  String get convConnecting => '接続しています…';

  @override
  String get convListening => '聞いています… いつでも話してください。';

  @override
  String convSpeaking(String name) {
    return '$nameが話しています…';
  }

  @override
  String get convInterrupt => 'さえぎる';

  @override
  String get convEnded => '会話が終わりました。';

  @override
  String convUnavailable(String name) {
    return '今は$nameと話せません。後でもう一度お試しください。';
  }

  @override
  String get convLimit => '今日の会話は使い切りました。明日もう一度お試しください。';

  @override
  String convMicDenied(String name) {
    return 'TravelBuddyのマイクがオフです。代わりに$nameに文字で伝えるか、スマートフォンの設定でマイクを許可してください。';
  }

  @override
  String convTypeHint(String name) {
    return '$nameに入力する';
  }

  @override
  String get convSend => '送信';

  @override
  String get convYou => 'あなた';

  @override
  String convPrivacy(String name) {
    return '$nameはAIです。あなたの言葉は回答のためにGoogleのGeminiに送られます。TravelBuddyのサーバーは受け取りません。';
  }

  @override
  String get walletIntro => 'チケット、パス、予約をこの端末に保管。インターネットなしで開けます。';

  @override
  String get walletAdd => 'チケットやパスを追加';

  @override
  String get walletEmpty => 'まだ何もありません。チケット、パス、予約の写真を追加すると持ち歩けます。';

  @override
  String get walletSectionReady => '使用可能';

  @override
  String get walletSectionUpcoming => 'これから';

  @override
  String get walletSectionPast => '使用済み・期限切れ';

  @override
  String get walletKindTicket => 'チケット';

  @override
  String get walletKindPass => 'パス';

  @override
  String get walletKindBooking => '予約';

  @override
  String get walletKindDocument => '書類';

  @override
  String get walletStatusValid => '有効';

  @override
  String get walletStatusUpcoming => 'まだ有効ではありません';

  @override
  String get walletStatusExpired => '期限切れ';

  @override
  String get walletStatusUsed => '使用済み';

  @override
  String walletExpiredBanner(String date) {
    return '$dateに期限切れ。もう有効ではありません。';
  }

  @override
  String walletUpcomingBanner(String date) {
    return '$dateから有効。';
  }

  @override
  String get walletUsedBanner => '使用済みにしました。';

  @override
  String get walletMarkUsed => '使用済みにする';

  @override
  String get walletMarkNotUsed => '未使用に戻す';

  @override
  String get walletEdit => '編集';

  @override
  String get walletEditTitle => 'チケットまたはパス';

  @override
  String get walletFieldKind => '種類';

  @override
  String get walletFieldTitle => '名前';

  @override
  String get walletFieldTitleHint => '例：東京から京都の新幹線';

  @override
  String get walletFieldHolder => '誰のものか';

  @override
  String get walletFieldHolderHint => 'ご自身のものなら空欄のまま';

  @override
  String get walletFieldNotes => '予約番号、座席、メモ';

  @override
  String get walletDates => '使える日付';

  @override
  String get walletDatesNone => '日付なし';

  @override
  String get walletDatesChoose => '日付を選ぶ';

  @override
  String get walletDatesClear => '日付を消す';

  @override
  String get walletNeedTitle => '名前を入れてください。';

  @override
  String get walletPrivacy => 'この端末にのみ保存されます。写真は撮影したまま保管されます。';

  @override
  String walletDeleteConfirm(String title) {
    return '$titleと写真を削除しますか？';
  }

  @override
  String get walletRecovered =>
      '保存したウォレットの項目の一部を読み込めず、この端末に別に保管しました。一覧を確認し、足りないものを追加してください。';

  @override
  String get walletNoPhoto => '写真なし';

  @override
  String get walletPhotoHint => '2本の指で拡大できます。読み取り機が読めないときは画面を明るくしてください。';

  @override
  String get walletDeleteWaiting => '写真の保存中のため削除されませんでした。少ししてからもう一度削除してください。';

  @override
  String walletForHolder(String name) {
    return '$nameさん用';
  }

  @override
  String walletDatesFrom(String date) {
    return '$dateから';
  }

  @override
  String walletDatesUntil(String date) {
    return '$dateまで';
  }

  @override
  String interpIntro(String name) {
    return '一文ずつ交互に話してください。$nameがそれぞれを相手の言語で、声と画面で伝えます。';
  }

  @override
  String get interpYouSpeak => 'あなたの言語';

  @override
  String get interpTheySpeak => '相手の言語';

  @override
  String get interpChoose => '言語を選ぶ';

  @override
  String get interpSwap => '言語を入れ替える';

  @override
  String get interpSame => '異なる2つの言語を選んでください。';

  @override
  String get interpStart => '通訳を始める';

  @override
  String get interpHeard => '聞き取った内容';

  @override
  String get interpTranslation => '翻訳';

  @override
  String get interpTypeHint => '入力して翻訳';

  @override
  String interpPrivacy(String name) {
    return '$nameはAIで、間違えることがあります。医療・法律・安全に関わることは専門家に確認してください。話した内容は翻訳のためGoogleのGeminiに送られます。TravelBuddyのサーバーは受け取りません。';
  }

  @override
  String get tripFindFlights => '航空券を探す';

  @override
  String get tripFindStays => '宿泊先を探す';

  @override
  String get tripHandoffNote =>
      '提供元のサイトが開きます。料金・予約・支払いは提供元で行われ、TravelBuddy は予約に関与しません。';

  @override
  String get tripHandoffFailed => 'サイトを開けませんでした。もう一度お試しください。';

  @override
  String get budgetTitle => '旅行の予算';

  @override
  String get budgetOpen => '予算';

  @override
  String budgetCardTotal(String amount) {
    return '予算：$amount';
  }

  @override
  String get budgetCardNoDates => '予算あり：日付を入れると合計が出ます';

  @override
  String get budgetIntro =>
      'ご自身の見積もりを1つの通貨で。TravelBuddy が正確に合計します。予約サイトの料金とは異なる場合があります。';

  @override
  String get budgetCurrency => '通貨';

  @override
  String get budgetFlights => '航空券（1人あたり）';

  @override
  String get budgetStay => '宿泊（1泊あたり）';

  @override
  String get budgetTransport => '現地の交通（1人1日あたり）';

  @override
  String get budgetFood => '食事（1人1日あたり）';

  @override
  String get budgetActivities => 'アクティビティ・入場券（合計）';

  @override
  String budgetMargin(int percent) {
    return '予備費：$percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count泊',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => '小計';

  @override
  String budgetMarginLine(int percent) {
    return '予備費 $percent%';
  }

  @override
  String get budgetTotal => '合計';

  @override
  String get budgetNeedDates => '泊数と日数を数えるには旅行の日付を入れてください。';

  @override
  String get budgetRemove => '予算を削除';

  @override
  String get budgetBadAmount => '1億までの整数で入力してください。';

  @override
  String get convTapToTalk => 'タップして話す';

  @override
  String get convTapToTalkHint => '騒がしい場所向け：マイクは「話す」と「完了」の間だけ録音します。';

  @override
  String get convSpeak => '話す';

  @override
  String get convDone => '完了';

  @override
  String get convTapToSpeakStatus => '準備ができたら「話す」をタップしてください。';

  @override
  String get interpShowCard => '全画面で見せる';

  @override
  String get privacyTitle => 'あなたのデータとプライバシー';

  @override
  String get privacySubtitle => 'この端末に残るもの、外に出るもの、そして削除';

  @override
  String get privacyOnPhone => 'この端末にのみ保存';

  @override
  String privacyMemories(String name) {
    return '$nameが覚えていること';
  }

  @override
  String get privacyLeaves => '使うときだけ、端末の外に出るもの';

  @override
  String privacyLina(String name) {
    return '$nameとの会話と通訳：あなたの話した内容は、回答や翻訳のためにGoogleのGeminiに送られます。$nameが答えるためにアプリから読み取る内容（旅行、チケット、薬、覚えていることなど）も一緒に送られます。TravelBuddyのサーバーには届きません。';
  }

  @override
  String privacyFace(String name) {
    return '$nameのビデオの顔：$name自身の声だけがSimliに送られ、顔を動かします。あなたの声は送られません。';
  }

  @override
  String get privacyServer =>
      'TravelBuddyのサーバー：1日の利用回数を数えるためのランダムなインストールコードだけ。名前・旅行・会話は送られません。';

  @override
  String get privacyBooking =>
      'フライト検索と宿泊検索：検索内容（場所、日付、人数）はTravelBuddyのサーバーを通って旅行事業者のDuffelに送られます。予約リンクはタップしたときにそのサイトへ直接送ります。アプリで予約すると、旅行者の名前、生年月日、メール、電話番号が同じ経路でDuffelと航空会社またはホテルに送られます。当社のサーバーには何も残りません。';

  @override
  String get privacyNoTracking => '広告なし、トラッキングなし、分析なし。';

  @override
  String get privacyPermissions => '許可';

  @override
  String get privacyPermissionsText =>
      'マイク、カメラ、写真、通知の許可は、初めて必要になったときに求めます。いつでも変更できます。';

  @override
  String get privacyOpenSettings => '端末の設定を開く';

  @override
  String get privacyDelete => 'すべて削除';

  @override
  String get privacyDeleteText =>
      '「この端末にのみ保存」の一覧にあるものすべてを、写真・リマインダー・バックアップごと削除します。設定は残ります。';

  @override
  String get privacyDeleteConfirm => 'この端末のデータをすべて削除しますか？元に戻せません。';

  @override
  String get privacyDeleted => 'すべて削除しました。';

  @override
  String get rideTitle => '乗車記録';

  @override
  String get rideSubtitle => 'タクシーや配車サービスに乗る前に：車の写真とナンバーを記録し、すぐ共有できます。';

  @override
  String get rideAdd => '乗車を記録';

  @override
  String get rideEmpty => '乗車記録はまだありません。乗る前に車の写真を撮り、ナンバーを控えましょう。';

  @override
  String get ridePlate => 'ナンバー';

  @override
  String get rideCar => '車：色・車種・会社';

  @override
  String get rideDriver => '運転手の名前（表示があれば）';

  @override
  String get rideNeedPlate => 'ナンバーを入力してください。';

  @override
  String get rideShare => '誰かと共有';

  @override
  String rideShareText(String time, String plate) {
    return '$timeに乗車：ナンバー $plate。';
  }

  @override
  String rideShareCar(String car) {
    return '車：$car。';
  }

  @override
  String rideShareDriver(String driver) {
    return '運転手：$driver。';
  }

  @override
  String rideKept(int days) {
    return 'この端末に$days日間保存された後、削除されます。共有をタップしたときだけ共有されます。';
  }

  @override
  String get rideDeleteConfirm => 'この乗車記録と写真を削除しますか？';

  @override
  String get meetTitle => '待ち合わせ場所';

  @override
  String get meetHint =>
      '混雑した場所では、はぐれたときの待ち合わせ場所を決めましょう。終わるまで、すべての子どもカードに表示されます。';

  @override
  String get meetSet => '待ち合わせ場所を決める';

  @override
  String get meetChange => '変更';

  @override
  String get meetRemove => '削除';

  @override
  String get meetPlace => '待ち合わせる場所';

  @override
  String get meetPlaceHint => '例：メインホールの大時計の下';

  @override
  String get meetNote => '見つけ方（任意）';

  @override
  String get meetUntil => '表示する期間';

  @override
  String get meetUntil2h => '今から2時間';

  @override
  String get meetUntil4h => '今から4時間';

  @override
  String get meetUntilToday => '今日の終わりまで';

  @override
  String get meetUntilTomorrow => '明日の終わりまで';

  @override
  String get meetNeedPlace => '待ち合わせる場所を入れてください。';

  @override
  String meetActive(String time) {
    return '$timeまで';
  }

  @override
  String childCardMeetingPoint(String place) {
    return '待ち合わせ場所：$place';
  }

  @override
  String get costTitle => '共有の費用';

  @override
  String get costOpen => '費用';

  @override
  String costCardTotal(String amount) {
    return '支出：$amount';
  }

  @override
  String get costIntro =>
      'グループの支出を、選んだ人で均等に割ります。TravelBuddy が正確に計算し、誰が誰にいくら払うかを示します。';

  @override
  String get costAdd => '費用を追加';

  @override
  String get costEmpty => 'まだ費用はありません。';

  @override
  String get costTotal => '支出の合計';

  @override
  String costOfBudget(String amount) {
    return '予算 $amount のうち';
  }

  @override
  String costSettleIn(String currency) {
    return '$currencyで精算';
  }

  @override
  String get costPeople => '誰が払い、誰が払うか';

  @override
  String costGetsBack(String amount) {
    return '$amount 受け取る';
  }

  @override
  String costOwes(String amount) {
    return '$amount 支払う';
  }

  @override
  String get costEven => '精算済み';

  @override
  String get costSettle => '精算するには';

  @override
  String costPays(String from, String to, String amount) {
    return '$fromが$toに$amountを払う';
  }

  @override
  String get costAllSettled => '全員精算済みです。';

  @override
  String get costEditTitle => '費用';

  @override
  String get costWhat => '内容';

  @override
  String get costAmount => '金額';

  @override
  String costRate(String from, String to) {
    return '1 $from = ? $to';
  }

  @override
  String costRateNote(String date) {
    return '$dateにあなたが入力したレート。';
  }

  @override
  String costRateNeeded(String currency) {
    return '$currencyのレートを入力してください。';
  }

  @override
  String get costPaidBy => '支払った人';

  @override
  String get costSplit => '割る人';

  @override
  String get costKind => '種類';

  @override
  String get costKindFlights => '航空券';

  @override
  String get costKindStay => '宿泊';

  @override
  String get costKindTransport => '交通';

  @override
  String get costKindFood => '食事';

  @override
  String get costKindActivities => 'アクティビティ';

  @override
  String get costKindOther => 'その他';

  @override
  String get costNeedTitle => '内容を入れてください。';

  @override
  String get costBadAmount => '12.50 のように金額を入れてください。';

  @override
  String get costNeedSplit => '割る人を選んでください。';

  @override
  String get costDeleteConfirm => 'この費用を削除しますか？';

  @override
  String get costGetsBackShort => '受け取る';

  @override
  String get costOwesShort => '支払う';

  @override
  String get helpMoreDetails => 'その他の番号';

  @override
  String linaDidChange(String name) {
    return '$nameがこの変更をしました。';
  }

  @override
  String get tripPlan => 'プラン';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日間',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'アクセス';

  @override
  String planDay(int n) {
    return '$n日目';
  }

  @override
  String planNote(String name, String date) {
    return '$nameが$dateに調べました。場所・時間・料金は変わることがあります。予約や外出の前にご確認ください。';
  }

  @override
  String get planSources => '情報源';

  @override
  String get convSearchSuggestions => 'Google の検索候補';

  @override
  String get planRemove => 'プランを削除';

  @override
  String get hereTitle => '現在地';

  @override
  String get hereSubtitle => '現在地と地図リンク。運転手に見せたり共有したり';

  @override
  String hereWithin(int meters) {
    return '誤差 約$meters m';
  }

  @override
  String hereAt(String time) {
    return '$time に取得';
  }

  @override
  String get hereOpenMaps => 'マップで開く';

  @override
  String get hereShare => '共有';

  @override
  String get hereUpdate => 'もう一度探す';

  @override
  String get hereOff => 'この端末の位置情報がオフです。現在地を見るにはオンにしてください。';

  @override
  String get hereDenied => 'TravelBuddy は位置情報を使えません。端末の設定で許可できます。';

  @override
  String get hereFailed => '現在地が見つかりませんでした。できれば屋外でもう一度お試しください。';

  @override
  String get hereOpenSettings => '設定を開く';

  @override
  String get hereFinding => '現在地を探しています…';

  @override
  String privacyLocation(String name) {
    return '現在地：あなたか$nameが尋ねたときだけ、質問と一緒に Google の Gemini に送られます。サーバーには保存されません。';
  }

  @override
  String convShowLina(String name) {
    return '$nameに見せる';
  }

  @override
  String get convPhotoTake => '写真を撮る';

  @override
  String get convPhotoChoose => '写真を選ぶ';

  @override
  String get convPhotoPrompt => 'この写真を見て、何を意味するか、どうすればいいか教えて。';

  @override
  String convPhotoShown(String name) {
    return '$nameが見ています';
  }

  @override
  String privacyCamera(String name) {
    return '$nameに見せる写真：「見せる」をタップしたときだけ Google の Gemini に送られ、保存されません。';
  }

  @override
  String guideVideoFace(String name) {
    return '$nameのビデオ顔';
  }

  @override
  String get guideVideoFaceHint => 'オフ：声が早く始まり、電波が弱くてもなめらかです。';

  @override
  String get dirTitle => '経路';

  @override
  String get dirFrom => '出発';

  @override
  String get dirTo => '到着';

  @override
  String get dirFromHere => '現在地';

  @override
  String get dirModeDriving => '車・タクシー';

  @override
  String get dirModeWalking => '徒歩';

  @override
  String get dirModeTransit => '公共交通機関';

  @override
  String get dirModeBicycling => '自転車';

  @override
  String get dirShare => '経路を共有';

  @override
  String dirNote(String name) {
    return '$nameのメモ';
  }

  @override
  String get dirMapsNote => '地図・渋滞情報・所要時間はマップアプリで表示されます。';

  @override
  String walletShareTip(String name) {
    return 'メールやファイルのチケットは TravelBuddy に共有するか、カメラで$nameに見せてください。';
  }

  @override
  String get dirMapByGoogle => '経路：Google';

  @override
  String dirMinutes(int n) {
    return '$n分';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h時間$m分';
  }

  @override
  String get placeDirections => '経路';

  @override
  String placePhotoBy(String author) {
    return '写真：$author';
  }

  @override
  String get placePhotosGoogle => '写真と情報：Google マップ';

  @override
  String privacyMaps(String name) {
    return '$nameが表示する場所と経路：場所の名前や経路の両端は当社サーバー経由で Google マップに送られ、写真と地図は Google から読み込まれます。何も保存されません。';
  }

  @override
  String get extraTraffic => '交通警察';

  @override
  String get extraTourist => '観光客向け窓口';

  @override
  String get extraNonEmergency => '警察（緊急でない用件）';

  @override
  String get extraMunicipal => '地域の警察';

  @override
  String get extraCoastGuard => '海上保安庁';

  @override
  String get extraSea => '海難救助';

  @override
  String get extraMountain => '山岳救助';

  @override
  String get extraSearchRescue => '捜索救助';

  @override
  String get extraCivil => '民間防衛';

  @override
  String get extraGas => 'ガス漏れ';

  @override
  String get extraElectricity => '停電';

  @override
  String get extraWater => '水道の緊急';

  @override
  String get extraPoison => '中毒情報';

  @override
  String get extraRoad => 'ロードサービス';

  @override
  String get extraChildren => '子どもの相談窓口';

  @override
  String get extraCrisis => '心の相談窓口';

  @override
  String get extraViolence => '家庭内暴力の相談';

  @override
  String get extraDoctor => '医師（緊急でない用件）';

  @override
  String get extraForest => '森林火災';

  @override
  String get extraDeaf => '聴覚障害者向けのテキスト・SMS';

  @override
  String get extraMobile => '携帯電話から';

  @override
  String get extraSourceEnglish => '情報源からの補足（英語）';

  @override
  String talkLimitNext(String time) {
    return '本日の会話は使い切りました。次は $time から使えます。';
  }

  @override
  String get talkLimitStill => '会話がなくても、オフラインでも使えます：';

  @override
  String get talkLimitHelp => '緊急番号';

  @override
  String get talkLimitWallet => 'チケットと書類';

  @override
  String get talkLimitToday => '今日の予定';

  @override
  String convLeft(int count) {
    return '本日の残り会話数：$count';
  }

  @override
  String get extraAdvice => '緊急相談ダイヤル';

  @override
  String helpDialKeypad(String number) {
    return '$number をコピーしました。iPhoneでは # や * を含む番号はキーパッドからのみ発信できます。電話アプリを開き、貼り付けて発信してください。';
  }

  @override
  String get extraFreeCall => '通話無料';

  @override
  String get extraPaidCall => '通話料がかかります';

  @override
  String get photoCameraOff =>
      'TravelBuddy のカメラがオフです。代わりに写真を選ぶか、端末の設定でカメラを許可してください。';

  @override
  String get photoLibraryOff =>
      'TravelBuddy は写真を見られません。代わりに写真を撮るか、端末の設定で写真へのアクセスを許可してください。';

  @override
  String get walletPhotoAdd => '写真を追加';

  @override
  String get walletSectionDetails => '詳細';

  @override
  String get medYourPlans => 'あなたの薬';

  @override
  String get flightsTitle => 'フライト';

  @override
  String get flightsFrom => '出発地';

  @override
  String get flightsTo => '目的地';

  @override
  String get flightsChoosePlace => '空港または都市を選択';

  @override
  String get flightsPlaceHint => '都市または空港';

  @override
  String get flightsPlaceNone => 'その名前の空港や都市はありません。';

  @override
  String get flightsSwap => '出発地と目的地を入れ替える';

  @override
  String get flightsDates => '日程';

  @override
  String get flightsDepart => '出発日';

  @override
  String get flightsReturn => '復路';

  @override
  String get flightsOneWay => '片道にする';

  @override
  String get flightsAddReturn => '復路を追加';

  @override
  String get flightsWho => '旅行者';

  @override
  String get flightsAdults => '大人';

  @override
  String flightsChildAge(int number) {
    return '子ども$numberの年齢';
  }

  @override
  String get flightsAddChild => '子どもを追加';

  @override
  String get flightsRemoveChild => 'この子どもを削除';

  @override
  String get flightsCabin => '座席クラス';

  @override
  String get flightsCabinEconomy => 'エコノミー';

  @override
  String get flightsCabinPremium => 'プレミアムエコノミー';

  @override
  String get flightsCabinBusiness => 'ビジネス';

  @override
  String get flightsCabinFirst => 'ファースト';

  @override
  String get flightsNonstop => '直行便のみ';

  @override
  String get flightsSearch => 'フライトを検索';

  @override
  String get flightsNeedPlaces => '出発地と目的地を選んでください。';

  @override
  String get flightsPaidToProvider =>
      '運賃は航空会社から直接届き、税金・手数料込みです。お支払いは予約パートナーを通じて航空会社に渡ります。';

  @override
  String get flightsSearching => '航空会社に運賃を問い合わせています…';

  @override
  String get flightsNone => '該当するフライトはありません。';

  @override
  String get flightsNoneHint => '別の日程や近くの空港を試すか、乗り継ぎを許可してください。';

  @override
  String get flightsSortCheapest => '最安';

  @override
  String get flightsSortFastest => '最速';

  @override
  String get flightsSortEarliest => '出発が早い順';

  @override
  String get flightsNonstopLabel => '直行便';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '乗り継ぎ$count回',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '旅行者$count名',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '受託手荷物$count個',
      zero: '受託手荷物なし',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '機内持ち込み手荷物$count個',
      zero: '機内持ち込み手荷物なし',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => '払い戻し可';

  @override
  String get flightsNotRefundable => '払い戻し不可';

  @override
  String get flightsTotalIncluded => '全員分の合計、税金・手数料込み';

  @override
  String get flightsTestMode =>
      'テストモード：プロバイダーのテスト航空会社のサンプル運賃です。実際の予約や請求は行われません。';

  @override
  String get flightsOff =>
      'TravelBuddyのフライト検索は現在ご利用いただけません。Googleフライトでこの日程をすぐに確認できます。';

  @override
  String get flightsLimit => '本日のフライト検索の上限に達しました。明日もう一度お試しください。';

  @override
  String get flightsOffline => '航空会社から応答がありません。接続を確認してもう一度お試しください。';

  @override
  String get flightsRetry => '再試行';

  @override
  String get flightsOpenGoogle => 'Googleフライトを開く';

  @override
  String get flightsOfferGone => 'この運賃はもう利用できません。最新の運賃を再検索してください。';

  @override
  String get flightsRefused => '航空会社がこの情報を受け付けませんでした。氏名と生年月日を確認してください。';

  @override
  String get flightsUnconfirmed =>
      '航空会社からの応答が届きませんでした。再度お試しになる前に、確認メールが届いていないかご確認ください。';

  @override
  String get flightsBookingOff =>
      'TravelBuddy内での予約はまもなく開始します。それまでは航空会社またはGoogleフライトでこの運賃をご予約ください。';

  @override
  String get flightsSearchAgain => '再検索';

  @override
  String get flightsReview => '確認して予約';

  @override
  String get flightsTotalToPay => 'お支払い合計';

  @override
  String flightsTaxIncluded(String amount) {
    return '税金・手数料 $amount を含む';
  }

  @override
  String get flightsCheckingPrice => '航空会社に運賃を確認しています…';

  @override
  String flightsPriceChecked(String time) {
    return '$time に航空会社で運賃を確認済み';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return '運賃が $was から $now に変わりました。予約前にご確認ください。';
  }

  @override
  String get flightsOutbound => '往路';

  @override
  String flightsLayover(String time, String place) {
    return '$placeで乗り継ぎ $time';
  }

  @override
  String flightsOperatedBy(String airline) {
    return '運航：$airline';
  }

  @override
  String get flightsRules => '手荷物と条件';

  @override
  String get flightsChanges => '変更';

  @override
  String get flightsRefunds => '払い戻し';

  @override
  String get flightsRuleYes => '可';

  @override
  String flightsRuleFee(String amount) {
    return '可（手数料 $amount）';
  }

  @override
  String get flightsRuleNo => '不可';

  @override
  String get flightsRuleAsk => '航空会社にお問い合わせください';

  @override
  String flightsTraveler(int number) {
    return '旅行者$number';
  }

  @override
  String get flightsAdult => '大人';

  @override
  String get flightsChild => '子ども';

  @override
  String get flightsNamesAsPassport => 'パスポートの記載どおりの氏名。';

  @override
  String get flightsTitleField => '敬称';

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
  String get flightsGivenNames => '名（ミドルネームを含む）';

  @override
  String get flightsFamilyName => '姓';

  @override
  String get flightsBornOn => '生年月日';

  @override
  String get flightsSex => '性別（パスポートの記載どおり）';

  @override
  String get flightsFemale => '女性';

  @override
  String get flightsMale => '男性';

  @override
  String get flightsContact => '航空会社への連絡先';

  @override
  String get flightsContactHint => 'スケジュール変更や遅延の連絡がここに届きます。';

  @override
  String get flightsEmail => 'メール';

  @override
  String get flightsPhone => '携帯電話番号（国番号付き）';

  @override
  String get flightsAccept => '氏名を確認し、航空会社の運送約款に同意します。';

  @override
  String get flightsConditions => '航空会社の運送約款';

  @override
  String get flightsMissing => '予約するには全員の情報を入力してください。';

  @override
  String get flightsBadEmail => '有効なメールアドレスを入力してください。';

  @override
  String get flightsBadPhone => '携帯電話番号を + と国番号から入力してください。';

  @override
  String get flightsAcceptFirst => '航空会社の条件に同意するにはチェックを入れてください。';

  @override
  String flightsBook(String amount) {
    return '$amountで予約';
  }

  @override
  String get flightsBooking => '航空会社で予約しています…';

  @override
  String get flightsBooked => '予約が完了しました';

  @override
  String get flightsReference => '予約番号';

  @override
  String flightsReferenceHint(String airline) {
    return '$airlineでのチェックインや予約の管理に使います。';
  }

  @override
  String get flightsCopy => '予約番号をコピー';

  @override
  String get flightsCopied => '予約番号をコピーしました';

  @override
  String get flightsTotalPaid => 'お支払い合計';

  @override
  String get flightsSavedWallet => '予約番号とともにウォレットに保存しました。';

  @override
  String get flightsDone => '完了';

  @override
  String flightsWalletTitle(String from, String to) {
    return '$from発$to行きのフライト';
  }

  @override
  String get flightsTestBooking => 'テスト予約：本物の航空券ではありません。';

  @override
  String flightsHours(int h) {
    return '$h時間';
  }

  @override
  String get travelerChild => '18歳未満の子ども';

  @override
  String get travelerChildAge => '現在の年齢';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age歳',
      zero: '1歳未満',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age歳';
  }

  @override
  String get staysTitle => 'ホテル';

  @override
  String get staysWhere => '宿泊先';

  @override
  String get staysChoosePlace => '都市やエリアを選択';

  @override
  String get staysSearch => 'ホテルを検索';

  @override
  String get staysNeedPlace => '宿泊したい場所を選んでください。';

  @override
  String get staysTooLong => '宿泊は最長30泊までです。';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count泊',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count室',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => '部屋数';

  @override
  String get staysPaidToProvider =>
      '料金はホテルから直接届く全宿泊期間の金額です。お支払いは予約パートナーを通じてホテルに届きます。';

  @override
  String get staysSearching => 'ホテルに料金を問い合わせています…';

  @override
  String get staysTestMode => 'テストモード：提供元のテストシステムのサンプルホテルです。実際の予約や請求は行われません。';

  @override
  String get staysSortRating => '評価の高い順';

  @override
  String get staysNone => 'この日程ではこの付近にホテルが見つかりません。別の日程か近くのエリアをお試しください。';

  @override
  String get staysOpenBookingCom => 'Booking.comを開く';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights泊の合計（税込）',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return 'ホテルで別途 $amount';
  }

  @override
  String staysStars(int count) {
    return '$countつ星ホテル';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '口コミ$count件',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => '部屋を選択';

  @override
  String staysCheckInAfter(String time) {
    return 'チェックイン $timeから';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'チェックアウト $timeまで';
  }

  @override
  String get staysNoRooms => 'この日程で空いている部屋はありません。別の日程か別のホテルをお試しください。';

  @override
  String get staysRoom => '客室';

  @override
  String get staysLocalTimes => '時刻はお使いの電話のタイムゾーンで表示しています。';

  @override
  String get staysRoomOnly => '素泊まり';

  @override
  String get staysBreakfast => '朝食付き';

  @override
  String get staysHalfBoard => '朝食・夕食付き';

  @override
  String get staysFullBoard => '3食付き';

  @override
  String get staysAllInclusive => 'オールインクルーシブ';

  @override
  String staysFreeCancelUntil(String when) {
    return '$whenまで無料キャンセル';
  }

  @override
  String get staysPartRefund => '一部返金可';

  @override
  String get staysNoRefund => '返金不可';

  @override
  String get staysPayAtHotel => 'ホテルで支払い';

  @override
  String get staysChoose => 'この部屋を選ぶ';

  @override
  String get staysYourStay => 'ご宿泊';

  @override
  String get staysCancellation => 'キャンセル';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$whenまでのキャンセルで$amount返金';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'ほかにホテルで$amountを支払い（宿泊税など）';
  }

  @override
  String get staysChecking => 'ホテルに料金を確認しています…';

  @override
  String staysChecked(String time) {
    return '$timeにホテルで料金を確認しました';
  }

  @override
  String get staysBookingSoon =>
      'TravelBuddy内での予約はまもなく開始します。それまではBooking.comでこの部屋を予約できます（日程と人数は入力済み）。';

  @override
  String get staysPayAtHotelNote =>
      'この料金はホテルで支払うため、ホテルで予約します。Booking.comに日程と人数が入力されています。';

  @override
  String get staysLeadGuest => '宿泊者';

  @override
  String get staysLeadGuestHint => 'この名前で予約されます。チェックインには同じ名前の身分証明書をお持ちください。';

  @override
  String get staysRequests => 'ホテルへのリクエスト（任意）';

  @override
  String get staysRequestsHint => '例：静かな部屋、遅い到着など。健康に関する情報は書かないでください。';

  @override
  String get staysAccept => '名前と日程を確認し、ホテルのキャンセル規定に同意します。';

  @override
  String get staysAcceptFirst => '名前・日程・キャンセル規定を確認してチェックを入れてください。';

  @override
  String get staysOtherRooms => 'ほかの部屋';

  @override
  String get staysBooking => 'ホテルに予約しています…';

  @override
  String get staysReferenceHint => 'チェックイン時に提示し、ホテルでの予約管理に使ってください。';

  @override
  String get staysTestBooking => 'テスト予約：実際の予約ではありません。';

  @override
  String get planNone => 'この旅行にはプランがありません';

  @override
  String planNoneBody(String name) {
    return '$nameにプランを頼むと、出典付きのプランがここに表示されます。';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'あなたが$toに$amountを払う';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$fromからあなたに$amount';
  }

  @override
  String get hereTypeLabel => 'または現在地を入力';

  @override
  String get hereTypeHint => '通り、駅、目印と都市名';

  @override
  String get hereTypeUse => 'この場所を使う';

  @override
  String hereTypedNote(String name) {
    return '入力した場所です。スマートフォンの位置情報が許可されるまで、$nameはこの場所を使います。';
  }

  @override
  String get hereTypeAgain => '別の場所を入力';

  @override
  String get tripDraftRestored =>
      'TravelBuddy が閉じたとき、この旅行を追加している途中でした。入力した内容はすべて残っています。';

  @override
  String get tripDraftStartOver => '最初からやり直す';

  @override
  String get rideIdPhoto => '運転手の乗務員証（任意）';

  @override
  String get rideIdPhotoNote => '乗務員証が掲示されている場合、その写真があれば車を探すときに役立ちます。';

  @override
  String get ridePlace => '乗車した場所（任意）';

  @override
  String rideSharePlace(String place) {
    return '乗車場所：$place';
  }

  @override
  String tapTitle(String name) {
    return '$nameがあなたの確認を待っています';
  }

  @override
  String get tapConfirm => '確定';

  @override
  String get tapNotNow => '今はしない';

  @override
  String get tapRemember => 'これを覚えておく';

  @override
  String get tapForgetAll => '覚えていることをすべて忘れる';

  @override
  String get tapAddTraveler => '旅行に同行者を追加';

  @override
  String get tapDeleteTrip => 'この旅行を削除';

  @override
  String get tapSaveWallet => 'ウォレットに保存';

  @override
  String get tapMarkUsed => '使用済みにする';

  @override
  String get tapMarkNotUsed => '未使用に戻す';

  @override
  String get tapDeleteWallet => 'ウォレットから削除';

  @override
  String get tapSaveChildCard => '子ども用カードを保存';

  @override
  String get tapDeleteChildCard => '子ども用カードを削除';

  @override
  String get tapConfirmMedicine => '薬を確定してリマインダーをオンにする';

  @override
  String get tapDeleteMedicine => '薬とその履歴を削除';

  @override
  String get tapRecordDose => '服用を記録';

  @override
  String get tapMedicineNames => 'リマインダーでの薬の名前の表示を変更';

  @override
  String get tapSetting => '設定を変更';

  @override
  String get tapDeleteAll => 'このスマートフォンのすべてを削除';

  @override
  String get tapDiscardSetAside => '復元時に保管したコピーを削除';

  @override
  String get tapGoAhead => '続ける';

  @override
  String get lostTitle => '財布やカードをなくしたとき';

  @override
  String get lostSubtitle => '落ち着いて、順番に';

  @override
  String get lostIntro => '一つずつ進めます。済んだ手順をタップしてください。';

  @override
  String get lostDanger => '危険な状況やけががあるときは、まず緊急番号に電話してください。';

  @override
  String get lostEmergencyNumbers => '緊急番号';

  @override
  String get lostFindPolice => '最寄りの警察署';

  @override
  String get lostStepSearch =>
      'かばんとポケットを確かめ、最後に支払った場所を思い出してください。店やタクシーなら、そこに電話しましょう。';

  @override
  String get lostStepBlock =>
      '財布が見つかるかもしれなくても、今すぐカードを止めてください。銀行のアプリか、銀行のウェブサイトにある電話番号で。';

  @override
  String get lostStepPolice => '最寄りの警察署に届け出て、受理番号をもらってください。銀行や保険会社に聞かれます。';

  @override
  String get lostStepPassport => 'パスポートや身分証明書が入っていたら、自国の大使館か領事館に再発行を相談してください。';

  @override
  String get lostStepWallet => 'ウォレットのチケット、パス、予約はこの電話にそのまま残っています。';

  @override
  String get tapKeepsPhoto => '見せた写真は原本として保存されます。';

  @override
  String get staysWho => '宿泊者';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '宿泊者$count名',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => '予約するには宿泊者の氏名を入力してください。';

  @override
  String get privacyExport => 'データを書き出す';

  @override
  String privacyExportText(String name) {
    return '旅行、同行者、ウォレット、子どもカード、乗車記録、薬、$nameが覚えていることを写真とともに1つのファイルにします。保存先や送り先はあなたが選びます。TravelBuddyはどこにも送信しません。';
  }

  @override
  String get privacyExportSubject => 'TravelBuddyのデータ';

  @override
  String get privacyExportFailed => 'ファイルを作成できませんでした。もう一度お試しください。';

  @override
  String get familyTitle => '家族向け';

  @override
  String get familySubtitle => '近くのトイレ、おむつ替え、授乳室';

  @override
  String get familyIntro =>
      '各ボタンで地図アプリが開き、近くの場所を表示します。営業時間、アクセス、レビューは地図アプリの表示どおりです。そちらで確認してください。';

  @override
  String get familyOpensMaps => '近くを地図アプリで開く';

  @override
  String get familyToilets => 'トイレ';

  @override
  String get familyChanging => 'おむつ替えスペース';

  @override
  String get familyNursing => '授乳室';

  @override
  String get familyPharmacy => '薬局';

  @override
  String get familyPlayground => '公園・遊び場';

  @override
  String get familyFood => '子ども連れで食事できる店';

  @override
  String familyStroller(String name) {
    return 'ベビーカーの場合：$nameにルートを聞いてください。階段しかない駅やルートを知らせ、エレベーターの有無が情報源にないときは「不明」と伝えます。';
  }

  @override
  String familyFares(String name) {
    return '子ども運賃や無料になる年齢は事業者によって異なります。$nameは出典を示さない限り、子ども運賃を目安として表示します。';
  }

  @override
  String get walletCancelBooking => '予約をキャンセル';

  @override
  String get walletCancelTitle => 'この予約をキャンセルしますか？';

  @override
  String walletCancelRefund(String amount) {
    return '航空会社の返金額は$amountです。';
  }

  @override
  String get walletCancelNoRefund => 'この運賃は返金されません。';

  @override
  String get walletCancelRefundUnknown => '航空会社は返金額を示していません。';

  @override
  String get walletCancelToPayment => '予約の支払い方法に返金されます。';

  @override
  String get walletCancelToVoucher => 'お金ではなく航空会社のバウチャーで返金されます。';

  @override
  String get walletCancelCredits => '航空会社は後日のフライトに使えるクレジットも発行します。';

  @override
  String walletCancelUntil(String time) {
    return 'この条件は$timeまで有効です。';
  }

  @override
  String get walletCancelTest => 'テスト予約：誰も支払っていないため、お金は動きません。';

  @override
  String get walletCancelKeep => '予約を残す';

  @override
  String get walletCancelled => '予約をキャンセルしました。';

  @override
  String walletCancelledNote(String amount) {
    return '航空会社でキャンセル済み。返金：$amount';
  }

  @override
  String get walletStatusCancelled => 'キャンセル済み';

  @override
  String walletCancelledBanner(String date) {
    return '$dateに航空会社でキャンセル済み。';
  }

  @override
  String get walletCancelNotYours =>
      'この予約は別の電話で行われました。予約番号を使って航空会社でキャンセルしてください。';

  @override
  String get walletCancelRefused =>
      '航空会社はここではキャンセルできません。予約番号を伝えて航空会社に連絡してください。';

  @override
  String get walletCancelExpired => '条件の期限が切れました。もう一度最新の条件を確認してください。';

  @override
  String get walletCancelOffline =>
      '航空会社から応答がありません。何もキャンセルされていません。もう一度お試しください。';

  @override
  String get walletCancelUnconfirmed =>
      '応答が途中で失われました。再試行する前にメールを確認してください。予約はキャンセルされている可能性があります。';

  @override
  String get walletCancelLimit => 'この電話から今日はリクエストが多すぎます。明日もう一度お試しください。';

  @override
  String get walletCancelOff =>
      'TravelBuddyでのキャンセルは現在利用できません。予約番号を伝えて航空会社に連絡してください。';

  @override
  String get checkInTitle => 'チェックイン';

  @override
  String get checkInSubtitle => '時間までにチェックインしないと、信頼できる人にメールが届きます';

  @override
  String get checkInIntro =>
      '一人で出かけますか？時間を決めましょう。その少し後までにチェックインしないと、連絡先にあなたの予定と、希望すれば居場所を書いたメールが1通届きます。TravelBuddyのサーバーが送るので、スマホの電源が切れたり紛失したりしても届きます。';

  @override
  String get checkInOff => 'チェックイン通知はまだオンになっていません。オンになると、ここで設定できます。';

  @override
  String get checkInWho => '知らせる相手';

  @override
  String get checkInYourName => '相手が知っているあなたの名前';

  @override
  String get checkInContactName => '相手の名前';

  @override
  String get checkInContactEmail => '相手のメールアドレス';

  @override
  String get checkInNameInvalid => '文字だけを使ってください。';

  @override
  String get checkInEmailInvalid => 'メールアドレスを入力してください。';

  @override
  String get checkInAsk => '確認を依頼';

  @override
  String checkInAsked(String contact) {
    return '$contactさんにリンクを送りました。メール内の「確認」が押されたら開始できます。';
  }

  @override
  String get checkInRecheck => 'もう一度確認';

  @override
  String checkInConfirmed(String contact) {
    return '$contactさんがアドレスを確認しました。';
  }

  @override
  String checkInStopped(String contact) {
    return '$contactさんはTravelBuddyからのメールを停止しました。別の人を選んでください。';
  }

  @override
  String get checkInWhen => 'いつチェックインしますか？';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours時間';
  }

  @override
  String get checkInPickTime => '時刻を選ぶ';

  @override
  String checkInDueText(String time) {
    return '$timeまでにチェックイン';
  }

  @override
  String get checkInTimeInvalid => '今から5分後〜24時間後の時刻を選んでください。';

  @override
  String get checkInGrace => 'メールを送るまで';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'その時刻から$minutes分たってもチェックインがないと、$contactさんにメールが1通届きます。';
  }

  @override
  String get checkInPlan => '予定（任意）';

  @override
  String get checkInPlanHint => '行き先と帰り方';

  @override
  String get checkInShare => '現在地を含める';

  @override
  String get checkInShareText => 'チェックインしなかった場合だけ送られます：最後にわかった位置と、その時刻・精度。';

  @override
  String get checkInStart => 'チェックインを開始';

  @override
  String get checkInChannels => '知らせ方';

  @override
  String checkInChannelEmail(String contact) {
    return '$contactさんへのメール';
  }

  @override
  String get checkInChannelEmailAny => 'メール';

  @override
  String get checkInChannelSms => 'SMS';

  @override
  String get checkInChannelApp => '相手のTravelBuddyアプリへの通知';

  @override
  String get checkInReady => '準備完了';

  @override
  String get checkInNotAvailable => 'まだ利用できません';

  @override
  String checkInSentAt(String time) {
    return '$timeに送信';
  }

  @override
  String get checkInNotSent => '送信できませんでした';

  @override
  String get checkInBy => 'チェックイン期限';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return '残り$hours時間$minutes分';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return '残り$minutes分';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'チェックインしないと、$timeに$contactさんへメールが届きます。';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'チェックインの時刻を過ぎました。今チェックインしないと、$timeに$contactさんへメールが届きます。';
  }

  @override
  String get checkInSafe => '無事です：終了';

  @override
  String get checkInExtend => '30分延長';

  @override
  String get checkInEnded => 'チェックインを終了しました。何も送られていません。';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'チェックインを終了しました。$contactさんに無事を伝えてください。';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'チェックインしませんでした。$timeに$contactさんへメールが届きました。';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'チェックインしませんでしたが、$contactさんへのメールを送れませんでした。助けが必要なら、現地の緊急番号に電話してください。';
  }

  @override
  String checkInLastHeard(String time) {
    return 'サーバーがこのスマホと最後に通信したのは$timeです。';
  }

  @override
  String get checkInReminders => 'チェックインの時刻の前にこのスマホでお知らせします。';

  @override
  String get checkInRemindersOff => '通知がオフのため、このスマホではお知らせできません。時間に気をつけてください。';

  @override
  String get checkInNoLocation => '現在地を取得できなかったため、含めていません。';

  @override
  String get checkInReminderTitle => 'チェックインの時間です';

  @override
  String checkInReminderSoonTitle(String time) {
    return '$timeまでにチェックイン';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'TravelBuddyを開いて「無事です」をタップしないと、$timeに$contactさんへメールが届きます。';
  }

  @override
  String get checkInChannelName => 'チェックインのお知らせ';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contactさんはまだ確認していません。メールを開いて「確認」を押すよう頼んでください。';
  }

  @override
  String get checkInTroubleGone => 'サーバーにこのチェックインはもうありません。終了しています。';

  @override
  String get checkInTroubleLimit => 'このスマホは今日の上限に達しました。明日もう一度お試しください。';

  @override
  String get checkInTroubleOffline => '接続がありません。何も変わっていません。オンラインになってからお試しください。';

  @override
  String get checkInTroubleBusy => 'サーバーが混み合っています。何も変わっていません。少ししてからお試しください。';

  @override
  String get checkInTroubleRejected => 'うまくいきませんでした。何も変わっていません。';

  @override
  String checkInDeleteNote(String contact) {
    return '先にチェックインが終了します：$contactさんにメールは届きません。';
  }

  @override
  String get privacyCheckIn =>
      'チェックイン：実行中は、あなたの名前、連絡先の名前とメールアドレス、予定、希望すれば現在地がTravelBuddyのサーバーに送られます。チェックインしなかった場合、連絡先はそれを1通のメールで受け取ります。サーバーはチェックインが終わると削除し（未チェックインの場合は1日後）、連絡先のアドレスは1年間使われないか、メールが停止されるとすぐに消去します。';

  @override
  String get convContinueTitle => '前回の続きから';

  @override
  String convContinueLast(String said) {
    return '最後の言葉：「$said」';
  }

  @override
  String get convContinue => '会話を続ける';

  @override
  String get convStartNew => '新しい会話を始める';

  @override
  String get convContinueNote => '会話は終了後2時間まで続けられます。続けると、今日の会話の1回として数えられます。';

  @override
  String get convNotContinued => '前回の会話を続けられませんでした。新しい会話を始めてください。';

  @override
  String get stepperLess => '1つ減らす';

  @override
  String get stepperMore => '1つ増やす';

  @override
  String get tripShareRow => '旅行仲間と共有';

  @override
  String get tripShareRowNote => '仲間のスマートフォンにも旅行が表示され、変更もできます';

  @override
  String tripSharedWith(String names) {
    return '共有相手：$names';
  }

  @override
  String get tripJoin => '共有された旅行に参加';

  @override
  String get groupTitle => 'この旅行を共有';

  @override
  String get groupIntro =>
      '招待した人のスマートフォンにもこの旅行が表示され、変更もできます。変更は各自のスマートフォンがオンラインのときに全員に届きます。';

  @override
  String get groupWhatShared => '共有される内容';

  @override
  String get groupShared => '旅行のタイトル・場所・日程、プランと予算、旅行者の名前、共有の費用。';

  @override
  String get groupNotShared => '共有されないもの：ウォレット、薬、お子さまカード、帰着確認、Linaとの会話。';

  @override
  String get groupKeptBefore =>
      '共有コピーは、旅行終了から30日後（日程のない旅行は1年後）まで、または全員が共有をやめるまでTravelBuddyのサーバーに保存されます。';

  @override
  String groupKept(String date) {
    return '共有コピーは$dateに、または全員が共有をやめた時点でTravelBuddyのサーバーから削除されます。';
  }

  @override
  String get groupYourName => 'ほかの人に表示されるあなたの名前';

  @override
  String get groupNameInvalid => '文字・数字・スペース・ピリオド・ハイフンを1〜40文字で入力してください。';

  @override
  String get groupShareButton => 'この旅行を共有';

  @override
  String get groupInvite => '招待コード';

  @override
  String groupInviteNote(String date) {
    return '招待する相手にだけ送ってください。このコードがあれば$dateまで誰でも参加できます。';
  }

  @override
  String get groupInviteSend => '招待を送る';

  @override
  String get groupInviteCopy => 'コピー';

  @override
  String get groupInviteCopied => '招待をコピーしました';

  @override
  String get groupInviteNew => '新しい招待を作成';

  @override
  String get groupInviteNewNote => '以前の招待は使えなくなります。';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'TravelBuddyで私の旅行「$trip」に参加してね。旅行タブで「共有された旅行に参加」を選んで、この招待を貼り付けて：$code';
  }

  @override
  String get groupMembers => 'この旅行を共有している人';

  @override
  String groupMe(String name) {
    return '$name（あなた）';
  }

  @override
  String groupLeft(String names) {
    return '共有をやめた人：$names';
  }

  @override
  String get groupSyncNow => '今すぐ同期';

  @override
  String groupUpToDate(String time) {
    return '最新 · $timeに同期';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未送信の変更$count件',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline => '接続がありません。変更はこのスマートフォンに保存され、オンラインに戻ったときに送信されます。';

  @override
  String groupLastChange(String who, String time) {
    return '最後の変更：$who、$time';
  }

  @override
  String get groupConflictsTitle => '2台のスマートフォンで変更';

  @override
  String groupConflictBody(String who) {
    return '変更した人：$who。全員が使うほうを選んでください。';
  }

  @override
  String get groupPartTrip => 'タイトル・場所・日程';

  @override
  String get groupPartPlan => 'プラン';

  @override
  String get groupPartBudget => '予算';

  @override
  String get groupPartCosts => '費用の通貨';

  @override
  String get groupPartTraveler => '旅行者';

  @override
  String get groupPartExpense => '費用';

  @override
  String groupMine(String value) {
    return '自分：$value';
  }

  @override
  String groupTheirs(String value) {
    return '相手：$value';
  }

  @override
  String get groupDeleted => '削除済み';

  @override
  String get groupKeepMine => '自分のものを残す';

  @override
  String get groupUseTheirs => '相手のものを使う';

  @override
  String get groupLeave => 'このスマートフォンでの共有をやめる';

  @override
  String get groupLeaveTitle => 'この旅行の共有をやめますか？';

  @override
  String get groupLeaveBody =>
      'ほかの人の変更は届かなくなり、あなたの変更もほかの人に届かなくなります。旅行は現在の状態のままこのスマートフォンに残ります。';

  @override
  String get groupLeaveYes => '共有をやめる';

  @override
  String get groupGone =>
      'この旅行はもう共有されていません。ほかの全員が共有をやめたか、旅行後に共有コピーが削除されました。あなたのコピーはこのスマートフォンに残ります。';

  @override
  String get groupOff => '現在、旅行の共有は利用できません。すでに共有中の旅行は引き続き同期されます。';

  @override
  String get groupBusy => 'TravelBuddyのサーバーが混み合っています。1分後にもう一度お試しください。';

  @override
  String get groupLimit => 'このスマートフォンは今日、共有や参加ができる上限に達しました。明日もう一度お試しください。';

  @override
  String get groupInviteInvalid =>
      'この招待は使えません。入力ミス、新しい招待への置き換え、または7日を過ぎている可能性があります。新しい招待を頼んでください。';

  @override
  String get groupFull => 'この旅行はすでに12人が共有しています。共有できる人数の上限です。';

  @override
  String get groupTooLarge => 'この旅行は大きすぎて共有できません。プランまたは費用のリストがとても長くなっています。';

  @override
  String get groupFailed => 'うまくいきませんでした。もう一度お試しください。';

  @override
  String get groupJoinIntro =>
      '旅行仲間から届いた招待を貼り付けてください。旅行があなたのスマートフォンに表示され、変更が全員に届くようになります。';

  @override
  String get groupJoinCode => '招待コード';

  @override
  String get groupJoinButton => '旅行に参加';

  @override
  String get groupJoinBadCode => 'TravelBuddyの招待ではありません。招待はTB1-で始まります。';

  @override
  String groupJoined(String trip) {
    return '「$trip」に参加しました。';
  }

  @override
  String get privacySharedTrips =>
      '共有された旅行：共有旅行のタイトル・場所・日程・プラン・予算・旅行者の名前・費用と、共有している人の名前は、旅行終了から30日後（日程のない旅行は1年後）まで、または全員が共有をやめるまでTravelBuddyのサーバーに保存されます。';

  @override
  String get groupWhereTitle => 'みんなの居場所';

  @override
  String get groupWhereRowNote => 'お互いの居場所を見せ合い、集合場所を決めます';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人が居場所を表示中',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => '集合場所';

  @override
  String get groupPointNone => '集合場所はまだありません。みんなが見つけられるよう、今いる場所に決めてください。';

  @override
  String get groupPointSetHere => 'ここを集合場所にする';

  @override
  String get groupPointMoveHere => 'ここに移す';

  @override
  String get groupPointClear => '集合場所を消す';

  @override
  String groupPointAt(String time) {
    return '$timeに集合';
  }

  @override
  String get groupPointNoTime => '時刻は未定';

  @override
  String groupPointBy(String name, String time) {
    return '$nameさんが$timeに設定';
  }

  @override
  String groupPointByYou(String time) {
    return 'あなたが$timeに設定';
  }

  @override
  String get groupPointWalk => '歩いて行く';

  @override
  String get groupPointDialogTitle => '今いる場所を集合場所に';

  @override
  String get groupPointHereNote => '集合場所は、あなたが今立っている場所です。この旅行を共有している全員に表示されます。';

  @override
  String get groupPointLabel => '呼び名';

  @override
  String get groupPointLabelHint => '例：市場の東門';

  @override
  String get groupPointLabelInvalid => '80文字以内の名前を付けてください。';

  @override
  String get groupPointTime => '集合時刻（任意）';

  @override
  String get groupPointPickTime => '時刻を選ぶ';

  @override
  String get groupPointRemoveTime => '時刻を外す';

  @override
  String get groupPointSave => '集合場所を決める';

  @override
  String get groupEveryone => 'メンバー';

  @override
  String groupWalkToPoint(int minutes) {
    return '集合場所まで徒歩約$minutes分';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return 'あなたから徒歩約$minutes分';
  }

  @override
  String groupAway(String distance) {
    return '$distance先';
  }

  @override
  String get groupUpdatedNow => 'たった今更新';

  @override
  String groupUpdatedAgo(int minutes) {
    return '$minutes分前に更新';
  }

  @override
  String groupLastSeen(String time) {
    return '最終確認 $time';
  }

  @override
  String get groupNotShowing => '居場所を表示していません';

  @override
  String get groupYouNotShowing => 'あなたは居場所を表示していません';

  @override
  String groupOnMap(String name) {
    return '$nameさんを地図で見る';
  }

  @override
  String get groupWalkNote => '徒歩時間は直線距離からの目安です。実際の道順は地図アプリで確認できます。';

  @override
  String get groupYourLocation => 'あなたの居場所';

  @override
  String get groupShowIntro =>
      '選んだ時間だけ、ほかのメンバーに居場所を見せます。送信されるのはスマートフォンでTravelBuddyを開いている間だけで、時間が来ると自動で止まります。';

  @override
  String groupShowHours(int hours) {
    return '$hours時間';
  }

  @override
  String get groupShowButton => '居場所を表示する';

  @override
  String groupShowingUntil(String time) {
    return '$timeまで、ほかのメンバーにあなたの居場所が表示されます。';
  }

  @override
  String get groupShowingNote =>
      'TravelBuddyを開いている間に送信します。閉じているときは、最後に確認された時刻が表示されます。';

  @override
  String get groupStopShowing => '居場所の表示をやめる';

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
    return '$n マイル';
  }

  @override
  String get privacyGroupLocation =>
      '居場所（共有した旅行に表示している間だけ）：位置情報はその旅行を共有している人のためにTravelBuddyのサーバーに送られ、選んだ時間が終わったとき、表示をやめたとき、旅行から抜けたときに削除されます。集合場所は集合時刻の3時間後（時刻がなければ1日後）に削除されます。';

  @override
  String get voteTitle => 'グループで決める';

  @override
  String get voteRowNote => 'グループに質問すると、みんなが自分の電話から投票できます';

  @override
  String get voteNone => 'グループへの質問はまだありません。質問すると、みんなが自分の電話から投票できます。';

  @override
  String get voteAsk => 'グループに聞く';

  @override
  String get voteAskNew => '別のことを聞く';

  @override
  String voteAskedBy(String name) {
    return '質問:$nameさん';
  }

  @override
  String get voteAskedByYou => '質問:あなた';

  @override
  String voteClosesAt(String time) {
    return '投票の締め切り $time';
  }

  @override
  String get voteOpenUntilCounted => '誰かが集計するまで受付中';

  @override
  String voteCountedBy(String name, String time) {
    return '集計:$nameさん($time)';
  }

  @override
  String voteClosedAt(String time) {
    return '$timeに締め切り';
  }

  @override
  String voteDecided(String option) {
    return '決定:$option';
  }

  @override
  String voteTie(String options) {
    return '同数:$options';
  }

  @override
  String get voteNoVotes => '投票はありませんでした';

  @override
  String voteProgress(int voted, int total) {
    return '投票済み:$total人中$voted人';
  }

  @override
  String voteWaitingFor(String names) {
    return '未投票:$names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count票',
      zero: '0票',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return '集計の対象外 · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name:$need';
  }

  @override
  String get voteYourChoice => 'あなたの票';

  @override
  String get voteWithdraw => '自分の票を取り消す';

  @override
  String get voteCount => '今すぐ集計する';

  @override
  String get voteNeedsTitle => 'グループで選ぶときの条件';

  @override
  String get voteNeedsNote => 'この旅行を共有している人に表示されます。合わないと示された選択肢は集計の対象外になります。';

  @override
  String get needStepFree => '段差なし';

  @override
  String get needVegetarian => 'ベジタリアン';

  @override
  String get needVegan => 'ヴィーガン';

  @override
  String get needHalal => 'ハラール';

  @override
  String get needGlutenFree => 'グルテンフリー';

  @override
  String get voteChanged => '見ている間に投票が変わりました。これが最新の状態です。';

  @override
  String get voteStillOpen => 'ほかの人の質問がまだ受付中です。先に集計するか、締め切りまでお待ちください。';

  @override
  String get voteNewTitle => 'グループに聞く';

  @override
  String get voteNewQuestion => '質問';

  @override
  String get voteNewQuestionHint => '例:今夜はどこで食べる?';

  @override
  String get voteNewOptions => '選択肢';

  @override
  String voteNewOption(int n) {
    return '選択肢 $n';
  }

  @override
  String get voteNewRemove => 'この選択肢を削除';

  @override
  String get voteNewDoesNotSuit => '合わない条件:';

  @override
  String get voteNewNeedQuestion => '質問を120文字以内で書いてください。';

  @override
  String get voteNewNeedOptions => '異なる選択肢を2つ以上、それぞれ80文字以内で書いてください。';

  @override
  String get voteNewAdd => '選択肢を追加';

  @override
  String get voteNewOpenFor => '投票の締め切り';

  @override
  String get voteForCounted => '集計したとき';

  @override
  String voteForMinutes(int minutes) {
    return '$minutes分後';
  }

  @override
  String voteForHours(int hours) {
    return '$hours時間後';
  }

  @override
  String get voteNewSend => 'グループに送る';

  @override
  String get privacyGroupVote =>
      'あなたの票と、グループで選ぶときの条件(共有した旅行のみ):その旅行を共有している人のために TravelBuddy のサーバーに送られます。投票は集計の1日後に、条件は変更したとき、旅行から抜けたとき、または旅行と一緒に削除されます。';

  @override
  String get tapAskGroup => 'グループに投票してもらう';

  @override
  String get arrivalTitle => '到着時の案内';

  @override
  String get arrivalRowNote => '最初の夜、緊急番号、お金。オフラインで使えます。';

  @override
  String arrivalIn(String country) {
    return '$countryに到着';
  }

  @override
  String get arrivalSaved => 'ここにある情報はすべて端末に保存され、通信なしで使えます。';

  @override
  String get arrivalStayTitle => '最初の夜';

  @override
  String get arrivalStayNone =>
      'ウォレットに最初の夜の予約がまだありません。出発前に追加すれば、到着時にここに表示されます。';

  @override
  String get arrivalStayAdd => 'ウォレットに予約を追加';

  @override
  String get arrivalDirections => '地図アプリで経路を表示';

  @override
  String arrivalFaresNone(String country) {
    return '$countryのタクシーや公共交通の一般的な料金はまだ確認されていないため、表示していません。';
  }

  @override
  String get arrivalEmergencyTitle => '緊急番号';

  @override
  String get arrivalMoneyTitle => 'お金と電話';

  @override
  String get arrivalCurrency => '現地通貨';

  @override
  String get arrivalCallingCode => '国番号';

  @override
  String arrivalFacts(String date) {
    return '通貨と国番号は公開情報より（$date時点）。';
  }

  @override
  String arrivalCashSimNone(String country) {
    return '$countryでの現金やSIM・eSIMの入手先はまだ確認されていません。';
  }

  @override
  String get arrivalScamsTitle => '詐欺と習慣';

  @override
  String arrivalScamsNone(String country) {
    return '$countryのよくある詐欺や現地の習慣はまだ確認されていないため、推測せず何も表示していません。';
  }

  @override
  String get arrivalNoCountry => 'TravelBuddyはこの旅行の国をまだ知らないため、案内はありません。';

  @override
  String get sosTitle => 'クイックヘルプ';

  @override
  String get sosSetupTitle => 'ひそかなSOS';

  @override
  String get sosHelpNote => '居場所をひそかに共有、偽の着信、緊急番号';

  @override
  String get sosIntro =>
      '堂々と電話できないときのために。クイックヘルプは、限られた時間だけ居場所を安全連絡先と共有し、その場を離れるための偽の着信を表示でき、緊急番号をワンタップで使えるようにします。音は出さず、自分から誰かに電話することはありません。';

  @override
  String get sosHowTitle => 'クイックヘルプの開き方';

  @override
  String get sosHowIcon => 'ホーム画面のTravelBuddyアイコンを長押しして、クイックヘルプを選びます';

  @override
  String get sosHowHelp => 'またはアプリ下部の「ヘルプ」を長押しします';

  @override
  String get sosWhoTitle => '知らせる相手';

  @override
  String get sosNoContactSetup =>
      '安全連絡先がまだありません。追加すると、相手がメールアドレスを一度確認し、クイックヘルプを使ったときに居場所へのリンクを受け取ります。';

  @override
  String get sosSetUp => '安全連絡先を追加';

  @override
  String get sosShareOffSetup =>
      'メールでの共有はまだオンになっていません。それまでは、クイックヘルプがメッセージで居場所を送ることを提案します。';

  @override
  String get sosShareFor => '居場所を共有する時間';

  @override
  String sosMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get sosCallerTitle => '偽の着信の発信者';

  @override
  String get sosCallerDefault => '自宅';

  @override
  String get sosCallerHint => '偽の着信に表示する名前';

  @override
  String get sosTryCall => '偽の着信を試す';

  @override
  String get sosTry => 'クイックヘルプを試す（何も送信されません）';

  @override
  String get sosFakeCall => '偽の着信';

  @override
  String get sosNeverDials => 'ここから自動で電話をかけることはなく、このページは音を出しません。';

  @override
  String sosCounting(String name, int seconds) {
    return '$seconds秒後に$nameと居場所を共有します';
  }

  @override
  String get sosCancel => 'キャンセル';

  @override
  String get sosCancelled => 'キャンセルしました。何も送信されていません。';

  @override
  String get sosStarting => '居場所を共有しています…';

  @override
  String sosSharing(String name, String time) {
    return '$timeまで$nameと居場所を共有中';
  }

  @override
  String sosSent(String name, String time) {
    return '$timeに$nameへメールでリンクを送りました。';
  }

  @override
  String sosNotSent(String name) {
    return '$nameへのメールを送れませんでした。メッセージでも居場所を送ってください。';
  }

  @override
  String get sosStop => '共有をやめる';

  @override
  String get sosEnded => '共有をやめました。これ以上何も送信されません。';

  @override
  String get sosQueued => '接続がありません。TravelBuddyを開いている間、接続され次第、居場所を共有します。';

  @override
  String get sosNoContact => '安全連絡先が設定されていないため、メールで居場所を共有できません。';

  @override
  String sosNotConfirmed(String name) {
    return '$nameがまだメールアドレスを確認していないため、何も送れません。';
  }

  @override
  String get sosShareOff => 'メールでの共有はまだオンになっていません。';

  @override
  String get sosShareFailed => '今回は共有できませんでした。';

  @override
  String get sosMessageNote => 'メッセージアプリから自分で居場所を送ることができます。';

  @override
  String get sosSendMessage => 'メッセージで居場所を送る';

  @override
  String sosMessage(String link, String time, int meters) {
    return '助けが必要です。今ここにいます: $link（$time時点、精度約$meters m）。';
  }

  @override
  String get sosMessageNoPlace => '助けが必要です。電話で現在地がわかりませんでした。';

  @override
  String get sosTrialNote => '練習です。誰にも何も送信されません。クイックヘルプはこのように表示されます。';

  @override
  String get fakeIncoming => '着信';

  @override
  String get fakeAccept => '応答';

  @override
  String get fakeDecline => '拒否';

  @override
  String get fakeEnd => '終了';

  @override
  String get privacySos =>
      'クイックヘルプは使ったときだけ：位置がTravelBuddyのサーバーに送られ、安全連絡先にそのリンク付きのメールが1通届きます。位置はアプリを開いている間、選んだ時刻まで更新され、その後削除されます。';
}
