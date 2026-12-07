// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure =>
      'Hướng dẫn viên của bạn là bạn đồng hành AI, không phải người thật.';

  @override
  String get translationNotice =>
      'Ngôn ngữ này được AI dịch và chưa được người bản ngữ xem lại.';

  @override
  String get navCompanion => 'Hướng dẫn';

  @override
  String get navTrip => 'Chuyến đi';

  @override
  String get navWallet => 'Ví';

  @override
  String get navHelp => 'Trợ giúp';

  @override
  String get navMore => 'Thêm';

  @override
  String get screenWelcome => 'Chào mừng';

  @override
  String get screenCompanion => 'Hướng dẫn viên';

  @override
  String get screenTripAndMap => 'Chuyến đi và bản đồ';

  @override
  String get screenInterpreter => 'Phiên dịch';

  @override
  String get screenWalletAndScan => 'Ví và quét';

  @override
  String get screenHelpAndReminders => 'Trợ giúp và nhắc nhở';

  @override
  String get screenPassAndOffers => 'Vé chuyến đi và ưu đãi';

  @override
  String get screenSettings => 'Cài đặt';

  @override
  String get purposeCompanion =>
      'Trò chuyện, nhờ phiên dịch, quét hoặc nhờ giúp đỡ. Chuyến đi hiện tại luôn hiển thị.';

  @override
  String get purposeTrip =>
      'Lịch trình, tuyến đường và bước tiếp theo của bạn.';

  @override
  String get purposeInterpreter =>
      'Nói chuyện với ai đó bằng ngôn ngữ của họ, lời của cả hai bên hiện trên màn hình.';

  @override
  String get purposeWallet =>
      'Vé và thẻ được giữ nguyên bản gốc, dùng được cả khi ngoại tuyến.';

  @override
  String get purposeHelp =>
      'Số khẩn cấp và trợ giúp hoạt động khi không có mạng và không cần mua vé.';

  @override
  String get purposePass =>
      'Vé chuyến đi của bạn, mức đã dùng và ưu đãi nếu bạn muốn xem.';

  @override
  String get comingLater => 'Phần này sẽ có trong bản thử nghiệm sau.';

  @override
  String get helpFindNumbers => 'Số khẩn cấp của mọi quốc gia';

  @override
  String get coverageTitle => 'Nơi TravelBuddy có thể giúp bạn';

  @override
  String get coverageSubtitle =>
      'Mọi quốc gia và vùng lãnh thổ, kèm trạng thái hỗ trợ';

  @override
  String get coverageSearchHint => 'Tìm quốc gia hoặc vùng lãnh thổ';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString quốc gia và vùng lãnh thổ, $languagesString ngôn ngữ. Dữ liệu ngày $date.';
  }

  @override
  String get coverageLoadError => 'Không đọc được dữ liệu hỗ trợ.';

  @override
  String get layerAvailable => 'Có sẵn, chưa được xem xét';

  @override
  String get layerReviewed => 'Đã được người bản địa xem xét';

  @override
  String get layerVerified => 'Đã kiểm chứng trong chuyến đi thật';

  @override
  String get chipAvailable => 'Có sẵn';

  @override
  String get chipReviewed => 'Đã xem xét';

  @override
  String get chipVerified => 'Đã kiểm chứng';

  @override
  String get layerAvailableExplain =>
      'Ở đây ứng dụng hoạt động bằng dữ liệu công khai và AI. Chưa ai kiểm tra cho nơi này.';

  @override
  String get layerReviewedExplain =>
      'Một người nói ngôn ngữ địa phương đã kiểm tra thông tin khẩn cấp, mua hàng và an toàn.';

  @override
  String get layerVerifiedExplain =>
      'Một du khách thật đã dùng TravelBuddy ở đây và hành trình chính hoạt động tốt.';

  @override
  String get fieldRegion => 'Khu vực';

  @override
  String get fieldCapital => 'Thủ đô';

  @override
  String get fieldCallingCode => 'Mã quốc gia';

  @override
  String get fieldCurrency => 'Tiền tệ';

  @override
  String get fieldLanguages => 'Ngôn ngữ chính thức';

  @override
  String get fieldTimeZones => 'Múi giờ';

  @override
  String get emergencyTitle => 'Số khẩn cấp';

  @override
  String get emergencyAllServices => 'Tất cả dịch vụ';

  @override
  String get emergencyPolice => 'Cảnh sát';

  @override
  String get emergencyAmbulance => 'Cấp cứu';

  @override
  String get emergencyFire => 'Cứu hỏa';

  @override
  String get emergencyNotes => 'Ghi chú';

  @override
  String get emergencyUnknown =>
      'Chưa rõ với vùng này. Hãy hỏi người địa phương hoặc nhà mạng trước khi bạn cần đến.';

  @override
  String get emergencyReviewed => 'Đã đối chiếu với nguồn chính thức.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Lấy từ nguồn công khai ngày $date; chưa được người bản địa kiểm tra.';
  }

  @override
  String emergencyCall(String number) {
    return 'Gọi $number';
  }

  @override
  String get availabilityTitle => 'Mức độ khả dụng';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Tuyến giao thông công cộng';

  @override
  String get valueUnknown => 'không rõ';

  @override
  String get valueYes => 'có';

  @override
  String get valueNo => 'không';

  @override
  String get valueNone => 'không có';

  @override
  String get valuePartial => 'một phần';

  @override
  String get valueLimited => 'hạn chế';

  @override
  String get settingsLanguage => 'Ngôn ngữ ứng dụng';

  @override
  String get settingsLanguageSystem => 'Giống điện thoại';

  @override
  String get settingsTheme => 'Giao diện';

  @override
  String get themeSystem => 'Giống điện thoại';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get settingsTextSize => 'Cỡ chữ';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Giảm chuyển động';

  @override
  String get settingsReduceMotionHint =>
      'Ít hiệu ứng động hơn. Khuôn mặt hướng dẫn viên đứng yên.';

  @override
  String get settingsAbout => 'Giới thiệu và nguồn dữ liệu';

  @override
  String aboutVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get aboutData =>
      'Dữ liệu quốc gia phỏng theo mledoze/countries (Open Database License). Số khẩn cấp phỏng theo Wikipedia (CC BY-SA 4.0). Múi giờ từ IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Giấy phép mã nguồn mở';
}
