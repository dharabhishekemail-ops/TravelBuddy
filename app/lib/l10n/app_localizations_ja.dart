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
      '保存された旅を読み込めなかったため、この端末内に別途保管しました。新しい旅を始められます。';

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
}
