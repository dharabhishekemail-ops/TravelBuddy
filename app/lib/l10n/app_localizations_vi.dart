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

  @override
  String get welcomeHeadline => 'Người bạn địa phương của bạn, dù bạn đi đâu';

  @override
  String get welcomeStart => 'Bắt đầu chuyến đi';

  @override
  String get welcomeLater => 'Xem qua trước';

  @override
  String get tripEmptyTitle => 'Chưa có chuyến đi nào';

  @override
  String get tripEmptyBody =>
      'Cho TravelBuddy biết bạn sẽ đi đâu. Không cần vị trí của bạn.';

  @override
  String get tripNew => 'Chuyến đi mới';

  @override
  String get tripEdit => 'Sửa chuyến đi';

  @override
  String get tripDestination => 'Điểm đến';

  @override
  String get tripDestinationPick => 'Chọn quốc gia hoặc vùng lãnh thổ';

  @override
  String get tripPlace => 'Nơi đầu tiên bạn sẽ đến';

  @override
  String get tripPlaceHint => 'Thành phố, khu vực hoặc địa chỉ, ví dụ Asakusa';

  @override
  String get tripDates => 'Ngày đi';

  @override
  String get tripDatesNotSet => 'Chưa đặt ngày';

  @override
  String tripDatesRange(String start, String end) {
    return '$start đến $end';
  }

  @override
  String get tripChooseDates => 'Chọn ngày';

  @override
  String get tripClearDates => 'Xóa ngày';

  @override
  String get tripTravelers => 'Ai đi cùng';

  @override
  String get tripReplyLanguage => 'Hướng dẫn viên nói với bạn bằng';

  @override
  String get tripLocalLanguage => 'Phiên dịch với người địa phương bằng';

  @override
  String get languageSameAsApp => 'Giống ứng dụng';

  @override
  String get tripSave => 'Lưu chuyến đi';

  @override
  String get tripDelete => 'Xóa chuyến đi';

  @override
  String tripDeleteConfirm(String title) {
    return 'Xóa $title? Thông tin người đi vẫn được giữ.';
  }

  @override
  String get actionCancel => 'Hủy';

  @override
  String get actionDelete => 'Xóa';

  @override
  String get actionSave => 'Lưu';

  @override
  String get tripActive => 'Chuyến đi hiện tại';

  @override
  String get tripMakeActive => 'Đặt làm chuyến đi hiện tại';

  @override
  String get tripOtherTrips => 'Chuyến đi khác';

  @override
  String get tripNeedsDestination => 'Hãy chọn điểm đến trước.';

  @override
  String tripOverlapWarning(String title) {
    return 'Những ngày này trùng với $title. Hãy kiểm tra bạn đã mở đúng chuyến đi.';
  }

  @override
  String get tripDataRecovered =>
      'Không thể đọc một số chuyến đi đã lưu và chúng đã được để riêng trên điện thoại này. Hãy kiểm tra các chuyến đi và thêm những chuyến còn thiếu.';

  @override
  String get travelerAdd => 'Thêm người đi';

  @override
  String get travelerName => 'Tên';

  @override
  String get travelerLabel => 'Nhãn (không bắt buộc)';

  @override
  String get travelerLabelHint => 'Ví dụ Mẹ, hoặc họ';

  @override
  String travelerDuplicate(String name) {
    return 'Đã có người tên $name. Hãy thêm nhãn để vé của họ không bao giờ bị lẫn.';
  }

  @override
  String get travelerStepFree => 'Cần lộ trình không có bậc thang';

  @override
  String get travelerYou => 'Bạn';

  @override
  String companionActiveTrip(String title) {
    return 'Chuyến đi hiện tại: $title';
  }

  @override
  String get companionNoTrip =>
      'Chưa có chuyến đi hiện tại. Chọn hoặc bắt đầu trong Chuyến đi.';

  @override
  String get factLive => 'Trực tiếp';

  @override
  String get factScheduled => 'Theo lịch';

  @override
  String get factCached => 'Thông tin gần nhất';

  @override
  String get factEstimated => 'Ước tính';

  @override
  String get factUnknown => 'Không rõ';

  @override
  String factCheckedAt(String time) {
    return 'kiểm tra lúc $time';
  }

  @override
  String factSource(String name) {
    return 'Nguồn: $name';
  }

  @override
  String get factLiveUnavailable => 'Không có trạng thái trực tiếp';

  @override
  String get medTitle => 'Nhắc uống thuốc';

  @override
  String get medSubtitle =>
      'Lịch của riêng bạn, nhắc đúng giờ, cả khi ngoại tuyến';

  @override
  String get medNotAdvice =>
      'Lời nhắc theo đúng lịch bạn nhập. TravelBuddy không đưa ra lời khuyên y tế. Hãy hỏi bác sĩ hoặc dược sĩ trước khi đổi lịch.';

  @override
  String get medAdd => 'Thêm lời nhắc uống thuốc';

  @override
  String get medEmpty => 'Chưa có lời nhắc uống thuốc nào.';

  @override
  String get medLabel => 'Tên thuốc, đúng như trên bao bì';

  @override
  String get medInstructions => 'Hướng dẫn của bác sĩ hoặc dược sĩ';

  @override
  String get medInstructionsHint =>
      'Được giữ đúng như bạn nhập; ứng dụng không bao giờ thay đổi';

  @override
  String get medTimes => 'Giờ';

  @override
  String get medAddTime => 'Thêm giờ';

  @override
  String get medZone => 'Múi giờ của các giờ này';

  @override
  String get medZoneInvalid => 'Chọn múi giờ trong danh sách.';

  @override
  String get medUsePhoneZone => 'Dùng múi giờ của điện thoại này';

  @override
  String get medNeedTime => 'Thêm ít nhất một giờ.';

  @override
  String get medNeedLabel => 'Nhập tên thuốc.';

  @override
  String medSimilar(String label) {
    return 'Tên này giống $label đã lưu. Hãy kiểm tra cả hai trước khi xác nhận.';
  }

  @override
  String get medReplacement => 'Dùng lịch khác trong chuyến đi';

  @override
  String get medReplacementHint =>
      'Chỉ khi bác sĩ hoặc dược sĩ đã cho bạn lịch cho chuyến đi này.';

  @override
  String get medReview => 'Kiểm tra và xác nhận';

  @override
  String get medReviewIntro =>
      'Hãy đọc lại cẩn thận. Lời nhắc chỉ bắt đầu sau khi bạn xác nhận.';

  @override
  String get medConfirm => 'Xác nhận và bật lời nhắc';

  @override
  String get medChange => 'Thay đổi';

  @override
  String get medDraft => 'Chưa xác nhận: không có lời nhắc';

  @override
  String get medOn => 'Lời nhắc đang bật';

  @override
  String get medTripScheduleActive => 'Đang dùng lịch chuyến đi';

  @override
  String get medToday => '24 giờ qua và 24 giờ tới';

  @override
  String medPreview(String time, String place) {
    return 'Tức là $time tại $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'Tức là $time ngày hôm sau tại $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'Tức là $time ngày hôm trước tại $place';
  }

  @override
  String get medStatusUpcoming => 'Sắp tới';

  @override
  String get medStatusDue => 'Đến giờ uống';

  @override
  String get medStatusSnoozed => 'Đã hoãn';

  @override
  String get medStatusTaken => 'Đã uống';

  @override
  String get medStatusDismissed => 'Đã đóng, chưa đánh dấu là đã uống';

  @override
  String get medStatusMissed =>
      'Đã lỡ. Hãy xem lại kế hoạch hoặc hỏi chuyên gia trước khi uống liều muộn.';

  @override
  String get medTaken => 'Đã uống';

  @override
  String get medSnooze => 'Nhắc lại sau 10 phút';

  @override
  String get medDismiss => 'Đóng';

  @override
  String get medShowNames => 'Hiện tên thuốc trong thông báo';

  @override
  String get medShowNamesHint =>
      'Khi tắt, màn hình khóa chỉ báo đã đến giờ thói quen của bạn.';

  @override
  String get medClockChange => 'Bị dời do đổi giờ';

  @override
  String get medDelete => 'Xóa lời nhắc';

  @override
  String medDeleteConfirm(String label) {
    return 'Xóa $label và lịch sử?';
  }

  @override
  String get notifGenericTitle => 'Nhắc thói quen';

  @override
  String get notifGenericBody => 'Đã đến giờ thói quen của bạn.';

  @override
  String notifNamedTitle(String label) {
    return 'Đến giờ $label';
  }

  @override
  String get medDeliveryOff =>
      'Thông báo của TravelBuddy đang tắt nên lời nhắc chỉ hiện trong ứng dụng này. Bạn có thể cho phép trong phần cài đặt điện thoại.';

  @override
  String get medDeliveryLate =>
      'Điện thoại này có thể gửi lời nhắc trễ vài phút. Hãy cho phép báo thức và lời nhắc cho TravelBuddy trong cài đặt điện thoại để nhận đúng giờ.';

  @override
  String get medDeliveryNotAsked =>
      'Khi bạn xác nhận kế hoạch, ứng dụng sẽ xin quyền gửi thông báo.';

  @override
  String get medRecovered =>
      'Không đọc được một số lời nhắc uống thuốc đã lưu nên chúng đã được cất riêng trên điện thoại này. Hãy kiểm tra danh sách và thêm những lời nhắc còn thiếu.';

  @override
  String get medNextDoses => 'Các liều tiếp theo sau khi xác nhận';

  @override
  String medLastTaken(String when) {
    return 'Lần cuối đánh dấu đã uống: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'Bạn đã đánh dấu một liều là đã uống lúc $when. Hãy xem lại kế hoạch của bác sĩ hoặc dược sĩ trước khi uống liều đầu tiên của lịch này.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Lời nhắc trên điện thoại được đặt đến $date. Mở TravelBuddy trước ngày đó để đặt các lời nhắc tiếp theo.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Đã xác nhận: lời nhắc chỉ hiện trong ứng dụng';

  @override
  String get setAsideDelete => 'Xóa bản sao để riêng';

  @override
  String get saveFailed => 'Không thể lưu. Vui lòng thử lại.';

  @override
  String get childCardLost => 'Cháu bị lạc. Xin hãy giúp cháu.';

  @override
  String childCardName(String name) {
    return 'Cháu tên là $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Tuổi: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Dị ứng và ghi chú y tế: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Xin hãy gọi cho bố mẹ cháu: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Chúng cháu đang ở: $stay';
  }

  @override
  String get childCardsTitle => 'Thẻ trẻ em';

  @override
  String get childCardsSubtitle =>
      'Thẻ bằng ngôn ngữ địa phương cho trẻ bị lạc. Dùng được khi không có mạng.';

  @override
  String get childCardAdd => 'Thêm trẻ';

  @override
  String get childCardEditTitle => 'Thẻ trẻ em';

  @override
  String get childCardFieldName => 'Tên của trẻ';

  @override
  String get childCardFieldAge => 'Tuổi (không bắt buộc)';

  @override
  String get childCardFieldNotes => 'Dị ứng và ghi chú y tế (không bắt buộc)';

  @override
  String get childCardFieldPhone => 'Số điện thoại của bố mẹ';

  @override
  String get childCardFieldStay => 'Nơi bạn đang ở (không bắt buộc)';

  @override
  String get childCardPhotoTake => 'Chụp ảnh';

  @override
  String get childCardPhotoChoose => 'Chọn ảnh';

  @override
  String get childCardPhotoRemove => 'Xóa ảnh';

  @override
  String get childCardShare => 'Chia sẻ hoặc in';

  @override
  String get childCardNoTrip =>
      'Hãy chọn một chuyến đi đang dùng để hiện thẻ này cả bằng ngôn ngữ địa phương.';

  @override
  String childCardNoLocal(String language) {
    return 'Thẻ chưa có bằng tiếng $language, nên được hiện bằng tiếng Anh.';
  }

  @override
  String get childCardNeedName => 'Nhập tên của trẻ.';

  @override
  String get childCardNeedPhone => 'Nhập số điện thoại để gọi.';

  @override
  String get childCardAgeInvalid => 'Nhập tuổi từ 0 đến 17.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'Xóa thẻ của $name? Ảnh cũng sẽ bị xóa.';
  }

  @override
  String get childCardPrivacy =>
      'Được lưu trên điện thoại này. TravelBuddy không gửi đi đâu trừ khi bạn chia sẻ, nhưng bản sao lưu của điện thoại có thể bao gồm nó.';

  @override
  String get childCardEmpty => 'Chưa có thẻ trẻ em nào.';

  @override
  String get childCardEdit => 'Sửa thẻ';

  @override
  String get childCardRecovered =>
      'Không thể đọc một số thẻ trẻ em đã lưu và chúng đã được để riêng trên điện thoại này. Hãy kiểm tra danh sách và thêm những thẻ còn thiếu.';

  @override
  String get childCardShareFailed => 'Không thể chia sẻ thẻ. Vui lòng thử lại.';

  @override
  String get childCardNoLocalKnown =>
      'Không rõ ngôn ngữ địa phương của điểm đến này, nên thẻ được hiện bằng tiếng Anh.';

  @override
  String get navToday => 'Hôm nay';

  @override
  String get navTrips => 'Chuyến đi';

  @override
  String navTalk(String name) {
    return 'Gặp $name';
  }

  @override
  String get aiGuideLabel => 'Hướng dẫn viên AI';

  @override
  String get todayNoTrip => 'Chúng ta đi đâu?';

  @override
  String get todayStartTrip => 'Bắt đầu chuyến đi';

  @override
  String get todaySeeTrip => 'Xem chuyến đi';

  @override
  String guideGreeting(String name) {
    return 'Xin chào! Tôi là $name, hướng dẫn viên AI của bạn. Tôi sẽ giúp bạn tìm đường, trò chuyện với mọi người và đi lại an toàn.';
  }

  @override
  String get guideHear => 'Nghe hướng dẫn viên';

  @override
  String get guideStop => 'Dừng';

  @override
  String get guidePreviewNote =>
      'Xem trước: khuôn mặt hướng dẫn viên AI của bạn với giọng nói của chính điện thoại. Tính năng trò chuyện sẽ có sau.';

  @override
  String get guideVoiceFallback =>
      'Điện thoại của bạn chưa có giọng cho ngôn ngữ này, nên hướng dẫn viên đang nói tiếng Anh.';

  @override
  String get todayPickTrip => 'Chúng ta đang ở chuyến đi nào?';

  @override
  String get todayChooseTrip => 'Chọn chuyến đi';

  @override
  String get guideNoVoice =>
      'Điện thoại này chưa cài giọng đọc nào, nên hướng dẫn viên chỉ hiện lời nói dưới dạng phụ đề.';

  @override
  String get childCardDeleteWaiting =>
      'Ảnh vẫn đang được lưu nên thẻ chưa bị xóa. Hãy thử Xóa lại sau giây lát.';

  @override
  String linaAndYou(String name) {
    return '$name và bạn';
  }

  @override
  String get linaAndYouHint =>
      'Tên cô ấy, cách cô ấy gọi bạn và những gì cô ấy nhớ';

  @override
  String get guideNotPerson =>
      'Hướng dẫn viên AI của bạn, không phải người thật';

  @override
  String get guideNameLabel => 'Tên cô ấy';

  @override
  String guideNameHint(String name) {
    return 'Để trống để dùng tên $name.';
  }

  @override
  String get callMeLabel => 'Cách cô ấy gọi bạn';

  @override
  String get callMeNotSet => 'Chưa đặt';

  @override
  String get callMeHint =>
      'Lưu trên điện thoại này. Bản sao lưu của điện thoại có thể bao gồm thông tin này.';

  @override
  String get toneLabel => 'Cách cô ấy nói chuyện';

  @override
  String get toneFriendly => 'Thân thiện';

  @override
  String get toneProfessional => 'Chuyên nghiệp';

  @override
  String get tonePlayful => 'Vui nhộn';

  @override
  String toneNote(String name) {
    return '$name sẽ dùng cách này khi có thể trò chuyện với bạn.';
  }

  @override
  String memoriesTitle(String name) {
    return 'Những gì $name nhớ';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Lưu trên điện thoại này; bản sao lưu của chính điện thoại có thể bao gồm. Khi bạn trò chuyện với $name, cô ấy đọc khi có ích và chúng được gửi đến Gemini của Google cùng cuộc trò chuyện. Xóa bất cứ điều gì, bất cứ lúc nào.';
  }

  @override
  String get memoriesEmpty =>
      'Chưa có gì. Hãy thêm những điều cần ghi nhớ, như dị ứng hay món ăn yêu thích.';

  @override
  String get memoryAdd => 'Thêm';

  @override
  String get memoryAddHint => 'Ví dụ: tôi bị dị ứng các loại hạt';

  @override
  String get memoryForget => 'Quên điều này';

  @override
  String get memoriesForgetAll => 'Quên tất cả';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'Để $name quên mọi điều cô ấy nhớ? Không thể hoàn tác.';
  }

  @override
  String get memoryForgotten => 'Đã quên';

  @override
  String get actionUndo => 'Hoàn tác';

  @override
  String memoriesFull(String name) {
    return '$name nhớ tối đa 50 điều. Xóa một điều để thêm điều khác.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Xin chào, $you! Tôi là $name, hướng dẫn viên AI của bạn. Tôi sẽ giúp bạn tìm đường, trò chuyện với mọi người và đi lại an toàn.';
  }

  @override
  String guideRecovered(String name) {
    return 'Một phần những gì $name nhớ không đọc được và đã được để riêng trên điện thoại này. Hãy kiểm tra danh sách và thêm những gì còn thiếu.';
  }

  @override
  String get undoChangedSince => 'Đã thay đổi kể từ đó nên không thể hoàn tác.';

  @override
  String helpEmergencyIn(String country) {
    return 'Khẩn cấp tại $country';
  }

  @override
  String get helpNoTrip =>
      'Hãy thêm chuyến đi có điểm đến để xem số khẩn cấp của nước đó ở đây. Số của mọi quốc gia chỉ cách một lần chạm ở bên dưới.';

  @override
  String get helpAllCountries => 'Số khẩn cấp của mọi quốc gia';

  @override
  String get helpDialerNote =>
      'Nút sẽ mở trình quay số của điện thoại với số đã điền sẵn; bạn tự bấm gọi. Dùng được khi không có mạng.';

  @override
  String helpCannotCall(String number) {
    return 'Thiết bị này không thể mở cuộc gọi. Hãy gọi $number từ điện thoại.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Ngoài ra: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'Thử khuôn mặt video của $name (thử nghiệm)';
  }

  @override
  String get faceTestTitle => 'Khuôn mặt video (thử nghiệm)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'Thử nghiệm một khuôn mặt chân thực nói bằng giọng trực tiếp của $name. Cần internet, mỗi phiên dài tối đa $minutes phút.';
  }

  @override
  String get faceTestStart => 'Bắt đầu';

  @override
  String faceTestSayHello(String name) {
    return 'Nhờ $name chào bạn';
  }

  @override
  String get faceTestHelloPrompt =>
      'Hãy chào tôi thật ấm áp trong một hoặc hai câu ngắn và cho tôi biết bạn có thể giúp gì trong chuyến đi của tôi.';

  @override
  String get faceTestConnecting => 'Đang kết nối…';

  @override
  String get faceTestEnded => 'Phiên đã kết thúc.';

  @override
  String get faceTestUnavailable =>
      'Khuôn mặt video hiện không dùng được. Vui lòng thử lại sau.';

  @override
  String get faceTestLimit =>
      'Đã dùng hết phiên khuôn mặt video hôm nay. Vui lòng thử lại vào ngày mai.';

  @override
  String get faceTestOffline =>
      'Không có kết nối. Hãy kiểm tra internet rồi thử lại.';

  @override
  String guideVoiceNote(String name) {
    return 'Khi có mạng, $name nói bằng giọng AI tự nhiên; khi không có, bằng giọng của điện thoại.';
  }

  @override
  String convTalk(String name) {
    return 'Trò chuyện với $name';
  }

  @override
  String get convStart => 'Bắt đầu nói';

  @override
  String get convEnd => 'Kết thúc trò chuyện';

  @override
  String get convConnecting => 'Đang kết nối…';

  @override
  String get convListening => 'Đang lắng nghe… bạn cứ nói bất cứ lúc nào.';

  @override
  String convSpeaking(String name) {
    return '$name đang nói…';
  }

  @override
  String get convInterrupt => 'Ngắt lời';

  @override
  String get convEnded => 'Cuộc trò chuyện đã kết thúc.';

  @override
  String convUnavailable(String name) {
    return 'Hiện không thể trò chuyện với $name. Vui lòng thử lại sau.';
  }

  @override
  String get convLimit =>
      'Đã dùng hết lượt trò chuyện hôm nay. Vui lòng thử lại vào ngày mai.';

  @override
  String convMicDenied(String name) {
    return 'Micrô đang tắt cho TravelBuddy. Bạn có thể nhắn cho $name, hoặc cho phép micrô trong cài đặt điện thoại.';
  }

  @override
  String convTypeHint(String name) {
    return 'Nhắn cho $name';
  }

  @override
  String get convSend => 'Gửi';

  @override
  String get convYou => 'Bạn';

  @override
  String convPrivacy(String name) {
    return '$name là AI. Lời bạn nói được gửi đến Gemini của Google để trả lời; máy chủ của TravelBuddy không nhận được.';
  }

  @override
  String get walletIntro =>
      'Vé, thẻ và đặt chỗ, lưu trên điện thoại này. Mở được khi không có internet.';

  @override
  String get walletAdd => 'Thêm vé hoặc thẻ';

  @override
  String get walletEmpty =>
      'Chưa có gì. Thêm ảnh vé, thẻ hoặc đặt chỗ để luôn mang theo.';

  @override
  String get walletSectionReady => 'Sẵn sàng dùng';

  @override
  String get walletSectionUpcoming => 'Sắp tới';

  @override
  String get walletSectionPast => 'Đã dùng hoặc hết hạn';

  @override
  String get walletKindTicket => 'Vé';

  @override
  String get walletKindPass => 'Thẻ';

  @override
  String get walletKindBooking => 'Đặt chỗ';

  @override
  String get walletKindDocument => 'Giấy tờ';

  @override
  String get walletStatusValid => 'Còn hiệu lực';

  @override
  String get walletStatusUpcoming => 'Chưa có hiệu lực';

  @override
  String get walletStatusExpired => 'Hết hạn';

  @override
  String get walletStatusUsed => 'Đã dùng';

  @override
  String walletExpiredBanner(String date) {
    return 'Hết hạn ngày $date. Không còn hiệu lực.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Có hiệu lực từ $date.';
  }

  @override
  String get walletUsedBanner => 'Bạn đã đánh dấu là đã dùng.';

  @override
  String get walletMarkUsed => 'Đánh dấu đã dùng';

  @override
  String get walletMarkNotUsed => 'Đánh dấu chưa dùng';

  @override
  String get walletEdit => 'Sửa';

  @override
  String get walletEditTitle => 'Vé hoặc thẻ';

  @override
  String get walletFieldKind => 'Loại';

  @override
  String get walletFieldTitle => 'Tên';

  @override
  String get walletFieldTitleHint => 'Ví dụ: Tàu Tokyo đi Kyoto';

  @override
  String get walletFieldHolder => 'Dành cho ai';

  @override
  String get walletFieldHolderHint => 'Để trống nếu là của bạn';

  @override
  String get walletFieldNotes => 'Mã đặt chỗ, ghế, ghi chú';

  @override
  String get walletDates => 'Ngày sử dụng';

  @override
  String get walletDatesNone => 'Chưa đặt ngày';

  @override
  String get walletDatesChoose => 'Chọn ngày';

  @override
  String get walletDatesClear => 'Xóa ngày';

  @override
  String get walletNeedTitle => 'Hãy đặt tên.';

  @override
  String get walletPrivacy =>
      'Chỉ lưu trên điện thoại này. Ảnh được giữ nguyên như lúc chụp.';

  @override
  String walletDeleteConfirm(String title) {
    return 'Xóa $title và ảnh của nó?';
  }

  @override
  String get walletRecovered =>
      'Một số mục trong ví đã lưu không đọc được và được để riêng trên điện thoại này. Hãy xem danh sách và thêm những mục còn thiếu.';

  @override
  String get walletNoPhoto => 'Không có ảnh';

  @override
  String get walletPhotoHint =>
      'Dùng hai ngón tay để phóng to. Nếu máy quét không đọc được, hãy tăng độ sáng màn hình.';

  @override
  String get walletDeleteWaiting =>
      'Ảnh vẫn đang được lưu nên mục chưa bị xóa. Hãy thử xóa lại sau giây lát.';

  @override
  String walletForHolder(String name) {
    return 'Dành cho $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'Từ $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'Đến $date';
  }

  @override
  String interpIntro(String name) {
    return 'Nói lần lượt, mỗi lần một câu. $name nói từng câu bằng ngôn ngữ kia, thành tiếng và trên màn hình.';
  }

  @override
  String get interpYouSpeak => 'Bạn nói';

  @override
  String get interpTheySpeak => 'Người kia nói';

  @override
  String get interpChoose => 'Chọn ngôn ngữ';

  @override
  String get interpSwap => 'Đổi ngôn ngữ';

  @override
  String get interpSame => 'Hãy chọn hai ngôn ngữ khác nhau.';

  @override
  String get interpStart => 'Bắt đầu phiên dịch';

  @override
  String get interpHeard => 'Đã nghe';

  @override
  String get interpTranslation => 'Bản dịch';

  @override
  String get interpTypeHint => 'Nhập để dịch';

  @override
  String interpPrivacy(String name) {
    return '$name là AI và có thể nhầm lẫn: với vấn đề y tế, pháp lý hoặc an toàn, hãy xác nhận với chuyên gia. Những gì được nói sẽ gửi đến Gemini của Google để dịch; máy chủ của TravelBuddy không nhận được.';
  }

  @override
  String get tripFindFlights => 'Tìm chuyến bay';

  @override
  String get tripFindStays => 'Tìm chỗ ở';

  @override
  String get tripHandoffNote =>
      'Mở trang của chính nhà cung cấp. Giá, đặt chỗ và thanh toán là của họ; TravelBuddy không tham gia vào việc đặt chỗ.';

  @override
  String get tripHandoffFailed => 'Không mở được trang. Vui lòng thử lại.';

  @override
  String get budgetTitle => 'Ngân sách chuyến đi';

  @override
  String get budgetOpen => 'Ngân sách';

  @override
  String budgetCardTotal(String amount) {
    return 'Ngân sách: $amount';
  }

  @override
  String get budgetCardNoDates => 'Đã đặt ngân sách: thêm ngày để xem tổng';

  @override
  String get budgetIntro =>
      'Ước tính của riêng bạn, bằng một loại tiền. TravelBuddy cộng chính xác; giá trên trang đặt chỗ có thể khác.';

  @override
  String get budgetCurrency => 'Loại tiền';

  @override
  String get budgetFlights => 'Vé máy bay, mỗi người';

  @override
  String get budgetStay => 'Chỗ ở, mỗi đêm';

  @override
  String get budgetTransport => 'Đi lại tại chỗ, mỗi người mỗi ngày';

  @override
  String get budgetFood => 'Ăn uống, mỗi người mỗi ngày';

  @override
  String get budgetActivities => 'Hoạt động và vé tham quan, tổng cộng';

  @override
  String budgetMargin(int percent) {
    return 'Dự phòng chi phí phát sinh: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Tạm tính';

  @override
  String budgetMarginLine(int percent) {
    return 'Dự phòng $percent%';
  }

  @override
  String get budgetTotal => 'Tổng cộng';

  @override
  String get budgetNeedDates =>
      'Thêm ngày của chuyến đi để đếm số đêm và số ngày.';

  @override
  String get budgetRemove => 'Xóa ngân sách';

  @override
  String get budgetBadAmount => 'Dùng số nguyên tối đa 100.000.000.';

  @override
  String get convTapToTalk => 'Chạm để nói';

  @override
  String get convTapToTalkHint =>
      'Cho nơi ồn ào: micrô chỉ ghi âm giữa «Nói» và «Xong».';

  @override
  String get convSpeak => 'Nói';

  @override
  String get convDone => 'Xong';

  @override
  String get convTapToSpeakStatus => 'Chạm «Nói» khi bạn sẵn sàng.';

  @override
  String get interpShowCard => 'Hiện toàn màn hình';

  @override
  String get privacyTitle => 'Dữ liệu và quyền riêng tư của bạn';

  @override
  String get privacySubtitle =>
      'Những gì ở lại trên điện thoại này, những gì rời khỏi nó, và cách xóa';

  @override
  String get privacyOnPhone => 'Chỉ lưu trên điện thoại này';

  @override
  String privacyMemories(String name) {
    return 'Những gì $name ghi nhớ';
  }

  @override
  String get privacyLeaves => 'Những gì rời khỏi điện thoại, chỉ khi bạn dùng';

  @override
  String privacyLina(String name) {
    return 'Trò chuyện với $name và Phiên dịch: điều bạn nói được gửi đến Gemini của Google để trả lời hoặc dịch, cùng với những gì $name đọc từ ứng dụng để trả lời bạn, như chuyến đi, vé, thuốc hay điều cô ấy ghi nhớ. Máy chủ TravelBuddy không nhận được.';
  }

  @override
  String privacyFace(String name) {
    return 'Khuôn mặt video của $name: chỉ giọng của chính $name được gửi đến Simli để cử động khuôn mặt. Giọng của bạn thì không.';
  }

  @override
  String get privacyServer =>
      'Máy chủ của TravelBuddy: một mã cài đặt ngẫu nhiên để đếm lượt dùng hằng ngày. Không có tên, chuyến đi hay lời nói.';

  @override
  String get privacyBooking =>
      'Tìm chuyến bay và Tìm chỗ ở: điều bạn tìm (địa điểm, ngày, số người đi) đi qua máy chủ TravelBuddy đến nhà cung cấp du lịch Duffel; liên kết đặt chỗ gửi thẳng đến trang đó khi bạn chạm vào. Khi bạn đặt trong ứng dụng, tên, ngày sinh, email và số điện thoại của người đi được gửi theo cùng đường đến Duffel và hãng bay hoặc khách sạn. Máy chủ của chúng tôi không giữ lại gì.';

  @override
  String get privacyNoTracking =>
      'Không quảng cáo, không theo dõi, không phân tích.';

  @override
  String get privacyPermissions => 'Quyền';

  @override
  String get privacyPermissionsText =>
      'Micrô, máy ảnh, ảnh và thông báo được xin khi cần lần đầu. Bạn có thể thay đổi bất cứ lúc nào.';

  @override
  String get privacyOpenSettings => 'Mở cài đặt điện thoại';

  @override
  String get privacyDelete => 'Xóa tất cả';

  @override
  String get privacyDeleteText =>
      'Xóa mọi thứ được liệt kê dưới «Chỉ lưu trên điện thoại này», cùng ảnh, lời nhắc và bản sao lưu. Cài đặt vẫn giữ nguyên.';

  @override
  String get privacyDeleteConfirm =>
      'Xóa mọi thứ trên điện thoại này? Không thể hoàn tác.';

  @override
  String get privacyDeleted => 'Đã xóa tất cả.';

  @override
  String get rideTitle => 'Ghi lại chuyến xe';

  @override
  String get rideSubtitle =>
      'Trước khi lên taxi hoặc xe công nghệ: ảnh xe và biển số, sẵn sàng để chia sẻ.';

  @override
  String get rideAdd => 'Ghi lại chuyến xe';

  @override
  String get rideEmpty =>
      'Chưa có chuyến nào. Trước khi lên xe, hãy chụp ảnh xe và ghi lại biển số.';

  @override
  String get ridePlate => 'Biển số';

  @override
  String get rideCar => 'Xe: màu, hãng, công ty';

  @override
  String get rideDriver => 'Tên tài xế, nếu có hiện';

  @override
  String get rideNeedPlate => 'Hãy nhập biển số.';

  @override
  String get rideShare => 'Chia sẻ với ai đó';

  @override
  String rideShareText(String time, String plate) {
    return 'Chuyến xe lúc $time: biển số $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Xe: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Tài xế: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Lưu trên điện thoại này $days ngày rồi xóa. Chỉ chia sẻ khi bạn chạm Chia sẻ.';
  }

  @override
  String get rideDeleteConfirm => 'Xóa ghi chép chuyến xe này và ảnh của nó?';

  @override
  String get meetTitle => 'Điểm hẹn';

  @override
  String get meetHint =>
      'Ở nơi đông người, hãy chọn chỗ gặp nhau nếu bị lạc. Mọi thẻ trẻ em đều hiện điểm hẹn cho đến khi hết hạn.';

  @override
  String get meetSet => 'Đặt điểm hẹn';

  @override
  String get meetChange => 'Đổi';

  @override
  String get meetRemove => 'Bỏ';

  @override
  String get meetPlace => 'Gặp nhau ở đâu';

  @override
  String get meetPlaceHint => 'Ví dụ: dưới chiếc đồng hồ lớn ở sảnh chính';

  @override
  String get meetNote => 'Cách tìm (không bắt buộc)';

  @override
  String get meetUntil => 'Hiển thị đến';

  @override
  String get meetUntil2h => '2 giờ nữa';

  @override
  String get meetUntil4h => '4 giờ nữa';

  @override
  String get meetUntilToday => 'Hết hôm nay';

  @override
  String get meetUntilTomorrow => 'Hết ngày mai';

  @override
  String get meetNeedPlace => 'Hãy nói nơi gặp nhau.';

  @override
  String meetActive(String time) {
    return 'Đến $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Điểm hẹn: $place';
  }

  @override
  String get costTitle => 'Chi phí chung';

  @override
  String get costOpen => 'Chi phí';

  @override
  String costCardTotal(String amount) {
    return 'Đã chi: $amount';
  }

  @override
  String get costIntro =>
      'Khoản nhóm chi tiêu, chia đều cho những người bạn chọn. TravelBuddy cộng chính xác và cho thấy ai nợ ai.';

  @override
  String get costAdd => 'Thêm khoản chi';

  @override
  String get costEmpty => 'Chưa có khoản chi nào.';

  @override
  String get costTotal => 'Tổng đã chi';

  @override
  String costOfBudget(String amount) {
    return 'trong ngân sách $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'Thanh toán bằng $currency';
  }

  @override
  String get costPeople => 'Ai đã trả, ai còn nợ';

  @override
  String costGetsBack(String amount) {
    return 'Nhận lại $amount';
  }

  @override
  String costOwes(String amount) {
    return 'Nợ $amount';
  }

  @override
  String get costEven => 'Đã cân bằng';

  @override
  String get costSettle => 'Để thanh toán';

  @override
  String costPays(String from, String to, String amount) {
    return '$from trả $to $amount';
  }

  @override
  String get costAllSettled => 'Mọi người đã cân bằng.';

  @override
  String get costEditTitle => 'Khoản chi';

  @override
  String get costWhat => 'Chi cho gì';

  @override
  String get costAmount => 'Số tiền';

  @override
  String costRate(String from, String to) {
    return '1 $from bằng bao nhiêu $to';
  }

  @override
  String costRateNote(String date) {
    return 'Tỷ giá bạn nhập ngày $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Nhập tỷ giá cho $currency.';
  }

  @override
  String get costPaidBy => 'Người trả';

  @override
  String get costSplit => 'Chia cho';

  @override
  String get costKind => 'Loại';

  @override
  String get costKindFlights => 'Vé máy bay';

  @override
  String get costKindStay => 'Chỗ ở';

  @override
  String get costKindTransport => 'Đi lại';

  @override
  String get costKindFood => 'Ăn uống';

  @override
  String get costKindActivities => 'Hoạt động';

  @override
  String get costKindOther => 'Khác';

  @override
  String get costNeedTitle => 'Hãy nói chi cho gì.';

  @override
  String get costBadAmount => 'Nhập số tiền như 12.50.';

  @override
  String get costNeedSplit => 'Chọn những người cùng chia.';

  @override
  String get costDeleteConfirm => 'Xóa khoản chi này?';

  @override
  String get costGetsBackShort => 'Nhận lại';

  @override
  String get costOwesShort => 'Còn nợ';

  @override
  String get helpMoreDetails => 'Số khác';

  @override
  String linaDidChange(String name) {
    return '$name đã thực hiện thay đổi này.';
  }

  @override
  String get tripPlan => 'Lịch trình';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Cách đến';

  @override
  String planDay(int n) {
    return 'Ngày $n';
  }

  @override
  String planNote(String name, String date) {
    return '$name đã tìm hiểu vào $date. Địa điểm, giờ và giá có thể thay đổi: hãy kiểm tra trước khi đặt hoặc đi.';
  }

  @override
  String get planSources => 'Nguồn';

  @override
  String get convSearchSuggestions => 'Gợi ý tìm kiếm từ Google';

  @override
  String get planRemove => 'Xóa lịch trình';

  @override
  String get hereTitle => 'Bạn đang ở đâu';

  @override
  String get hereSubtitle =>
      'Vị trí của bạn và liên kết bản đồ, để đưa tài xế xem hoặc chia sẻ';

  @override
  String hereWithin(int meters) {
    return 'Sai số khoảng $meters m';
  }

  @override
  String hereAt(String time) {
    return 'Tìm thấy lúc $time';
  }

  @override
  String get hereOpenMaps => 'Mở trong Bản đồ';

  @override
  String get hereShare => 'Chia sẻ';

  @override
  String get hereUpdate => 'Tìm lại';

  @override
  String get hereOff =>
      'Định vị trên điện thoại này đang tắt. Hãy bật để xem bạn đang ở đâu.';

  @override
  String get hereDenied =>
      'TravelBuddy không được dùng vị trí của bạn. Bạn có thể cho phép trong cài đặt điện thoại.';

  @override
  String get hereFailed =>
      'Không tìm thấy vị trí của bạn. Hãy thử lại, tốt nhất ở nơi thoáng.';

  @override
  String get hereOpenSettings => 'Mở cài đặt';

  @override
  String get hereFinding => 'Đang tìm vị trí của bạn…';

  @override
  String privacyLocation(String name) {
    return 'Vị trí của bạn: chỉ khi bạn hoặc $name hỏi, được gửi cùng câu hỏi tới Gemini của Google; không bao giờ lưu trên máy chủ.';
  }

  @override
  String convShowLina(String name) {
    return 'Cho $name xem';
  }

  @override
  String get convPhotoTake => 'Chụp ảnh';

  @override
  String get convPhotoChoose => 'Chọn ảnh';

  @override
  String get convPhotoPrompt =>
      'Hãy xem ảnh này và cho tôi biết nó có nghĩa gì và tôi nên làm gì.';

  @override
  String convPhotoShown(String name) {
    return '$name đang xem ảnh này';
  }

  @override
  String privacyCamera(String name) {
    return 'Ảnh bạn cho $name xem: chỉ gửi tới Gemini của Google khi bạn chạm Cho xem, không bao giờ lưu.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Khuôn mặt video của $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Tắt: giọng cô ấy bắt đầu sớm hơn và vẫn mượt khi mạng yếu.';

  @override
  String get dirTitle => 'Chỉ đường';

  @override
  String get dirFrom => 'Từ';

  @override
  String get dirTo => 'Đến';

  @override
  String get dirFromHere => 'Vị trí hiện tại của bạn';

  @override
  String get dirModeDriving => 'Ô tô hoặc taxi';

  @override
  String get dirModeWalking => 'Đi bộ';

  @override
  String get dirModeTransit => 'Giao thông công cộng';

  @override
  String get dirModeBicycling => 'Xe đạp';

  @override
  String get dirShare => 'Chia sẻ lộ trình';

  @override
  String dirNote(String name) {
    return 'Ghi chú của $name';
  }

  @override
  String get dirMapsNote =>
      'Bản đồ, giao thông và thời gian mở trong ứng dụng bản đồ của bạn.';

  @override
  String walletShareTip(String name) {
    return 'Vé trong thư hoặc Tệp: chia sẻ sang TravelBuddy, hoặc cho $name xem bằng camera.';
  }

  @override
  String get dirMapByGoogle => 'Lộ trình: Google';

  @override
  String dirMinutes(int n) {
    return '$n phút';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h giờ $m phút';
  }

  @override
  String get placeDirections => 'Chỉ đường';

  @override
  String placePhotoBy(String author) {
    return 'Ảnh: $author';
  }

  @override
  String get placePhotosGoogle => 'Ảnh và thông tin địa điểm từ Google Maps';

  @override
  String privacyMaps(String name) {
    return 'Địa điểm và lộ trình $name hiển thị: tên địa điểm hoặc hai đầu của lộ trình đi qua máy chủ của chúng tôi tới Google Maps, ảnh và bản đồ của Google được tải từ Google; không lưu lại gì.';
  }

  @override
  String get extraTraffic => 'Cảnh sát giao thông';

  @override
  String get extraTourist => 'Hỗ trợ du khách';

  @override
  String get extraNonEmergency => 'Cảnh sát, không khẩn cấp';

  @override
  String get extraMunicipal => 'Cảnh sát địa phương';

  @override
  String get extraCoastGuard => 'Cảnh sát biển';

  @override
  String get extraSea => 'Cứu hộ trên biển';

  @override
  String get extraMountain => 'Cứu hộ trên núi';

  @override
  String get extraSearchRescue => 'Tìm kiếm cứu nạn';

  @override
  String get extraCivil => 'Phòng vệ dân sự';

  @override
  String get extraGas => 'Rò rỉ khí gas';

  @override
  String get extraElectricity => 'Mất điện';

  @override
  String get extraWater => 'Sự cố nước';

  @override
  String get extraPoison => 'Trung tâm chống độc';

  @override
  String get extraRoad => 'Cứu hộ trên đường';

  @override
  String get extraChildren => 'Đường dây trẻ em';

  @override
  String get extraCrisis => 'Đường dây khủng hoảng';

  @override
  String get extraViolence => 'Bạo lực gia đình';

  @override
  String get extraDoctor => 'Bác sĩ, không khẩn cấp';

  @override
  String get extraForest => 'Cháy rừng';

  @override
  String get extraDeaf => 'Tin nhắn hoặc SMS cho người khiếm thính';

  @override
  String get extraMobile => 'Từ điện thoại di động';

  @override
  String get extraSourceEnglish => 'Thêm từ nguồn, bằng tiếng Anh';

  @override
  String talkLimitNext(String time) {
    return 'Đã hết lượt trò chuyện hôm nay. Lượt mới bắt đầu lúc $time.';
  }

  @override
  String get talkLimitStill =>
      'Các mục này dùng được không cần trò chuyện, kể cả khi ngoại tuyến:';

  @override
  String get talkLimitHelp => 'Số khẩn cấp';

  @override
  String get talkLimitWallet => 'Vé và giấy tờ của bạn';

  @override
  String get talkLimitToday => 'Kế hoạch hôm nay';

  @override
  String convLeft(int count) {
    return 'Lượt trò chuyện còn lại hôm nay: $count';
  }

  @override
  String get extraAdvice => 'Đường dây tư vấn khẩn cấp';

  @override
  String helpDialKeypad(String number) {
    return 'Đã sao chép $number. iPhone chỉ gọi số có # hoặc * từ bàn phím: mở Điện thoại, dán rồi gọi.';
  }

  @override
  String get extraFreeCall => 'Cuộc gọi miễn phí';

  @override
  String get extraPaidCall => 'Cuộc gọi tính phí';

  @override
  String get photoCameraOff =>
      'Máy ảnh đang tắt cho TravelBuddy. Hãy chọn ảnh thay thế, hoặc cho phép máy ảnh trong cài đặt điện thoại.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy không thể xem ảnh của bạn. Hãy chụp ảnh thay thế, hoặc cho phép truy cập ảnh trong cài đặt điện thoại.';

  @override
  String get walletPhotoAdd => 'Thêm ảnh';

  @override
  String get walletSectionDetails => 'Chi tiết';

  @override
  String get medYourPlans => 'Thuốc của bạn';

  @override
  String get flightsTitle => 'Chuyến bay';

  @override
  String get flightsFrom => 'Từ';

  @override
  String get flightsTo => 'Đến';

  @override
  String get flightsChoosePlace => 'Chọn sân bay hoặc thành phố';

  @override
  String get flightsPlaceHint => 'Thành phố hoặc sân bay';

  @override
  String get flightsPlaceNone =>
      'Không có sân bay hay thành phố nào tên như vậy.';

  @override
  String get flightsSwap => 'Đổi điểm đi và điểm đến';

  @override
  String get flightsDates => 'Ngày';

  @override
  String get flightsDepart => 'Khởi hành';

  @override
  String get flightsReturn => 'Chiều về';

  @override
  String get flightsOneWay => 'Chuyển thành một chiều';

  @override
  String get flightsAddReturn => 'Thêm chuyến bay về';

  @override
  String get flightsWho => 'Hành khách';

  @override
  String get flightsAdults => 'Người lớn';

  @override
  String flightsChildAge(int number) {
    return 'Tuổi của trẻ $number';
  }

  @override
  String get flightsAddChild => 'Thêm trẻ em';

  @override
  String get flightsRemoveChild => 'Xóa trẻ này';

  @override
  String get flightsCabin => 'Hạng ghế';

  @override
  String get flightsCabinEconomy => 'Phổ thông';

  @override
  String get flightsCabinPremium => 'Phổ thông đặc biệt';

  @override
  String get flightsCabinBusiness => 'Thương gia';

  @override
  String get flightsCabinFirst => 'Hạng nhất';

  @override
  String get flightsNonstop => 'Chỉ bay thẳng';

  @override
  String get flightsSearch => 'Tìm chuyến bay';

  @override
  String get flightsNeedPlaces => 'Hãy chọn nơi đi và nơi đến.';

  @override
  String get flightsPaidToProvider =>
      'Giá vé lấy trực tiếp từ hãng bay, đã gồm thuế và phí. Khoản thanh toán đến hãng bay qua đối tác đặt chỗ của chúng tôi.';

  @override
  String get flightsSearching => 'Đang hỏi giá vé từ các hãng bay…';

  @override
  String get flightsNone => 'Không có chuyến bay phù hợp.';

  @override
  String get flightsNoneHint =>
      'Thử ngày khác hoặc sân bay gần đó, hoặc cho phép quá cảnh.';

  @override
  String get flightsSortCheapest => 'Rẻ nhất';

  @override
  String get flightsSortFastest => 'Nhanh nhất';

  @override
  String get flightsSortEarliest => 'Sớm nhất';

  @override
  String get flightsNonstopLabel => 'Bay thẳng';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count điểm dừng',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hành khách',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kiện hành lý ký gửi',
      zero: 'Không có hành lý ký gửi',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kiện hành lý xách tay',
      zero: 'Không có hành lý xách tay',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Hoàn tiền được';

  @override
  String get flightsNotRefundable => 'Không hoàn tiền';

  @override
  String get flightsTotalIncluded => 'Tổng cho mọi người, đã gồm thuế và phí';

  @override
  String get flightsTestMode =>
      'Chế độ thử nghiệm: giá vé mẫu từ hãng bay thử nghiệm của nhà cung cấp. Không có gì được đặt hay tính tiền thật.';

  @override
  String get flightsOff =>
      'Tìm chuyến bay trong TravelBuddy hiện chưa dùng được. Google Flights đã sẵn sàng với những ngày này.';

  @override
  String get flightsLimit =>
      'Bạn đã dùng hết lượt tìm chuyến bay hôm nay. Hãy thử lại vào ngày mai.';

  @override
  String get flightsOffline =>
      'Các hãng bay không phản hồi. Kiểm tra kết nối rồi thử lại.';

  @override
  String get flightsRetry => 'Thử lại';

  @override
  String get flightsOpenGoogle => 'Mở Google Flights';

  @override
  String get flightsOfferGone =>
      'Giá vé này không còn nữa. Hãy tìm lại để xem giá hiện tại.';

  @override
  String get flightsRefused =>
      'Hãng bay không chấp nhận thông tin này. Hãy kiểm tra tên và ngày sinh.';

  @override
  String get flightsUnconfirmed =>
      'Chưa nhận được phản hồi của hãng bay. Hãy kiểm tra email xác nhận trước khi thử lại.';

  @override
  String get flightsBookingOff =>
      'Đặt vé ngay trong TravelBuddy sắp mở. Trong lúc chờ, hãy đặt giá vé này với hãng bay hoặc trên Google Flights.';

  @override
  String get flightsSearchAgain => 'Tìm lại';

  @override
  String get flightsReview => 'Xem lại và đặt';

  @override
  String get flightsTotalToPay => 'Tổng thanh toán';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Đã gồm $amount thuế và phí';
  }

  @override
  String get flightsCheckingPrice => 'Đang kiểm tra giá vé với hãng bay…';

  @override
  String flightsPriceChecked(String time) {
    return 'Đã kiểm tra giá vé với hãng bay lúc $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'Giá vé đã đổi từ $was thành $now. Hãy kiểm tra trước khi đặt.';
  }

  @override
  String get flightsOutbound => 'Chiều đi';

  @override
  String flightsLayover(String time, String place) {
    return '$time để đổi máy bay tại $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Do $airline khai thác';
  }

  @override
  String get flightsRules => 'Hành lý và điều kiện';

  @override
  String get flightsChanges => 'Đổi vé';

  @override
  String get flightsRefunds => 'Hoàn vé';

  @override
  String get flightsRuleYes => 'Được phép';

  @override
  String flightsRuleFee(String amount) {
    return 'Được phép, phí $amount';
  }

  @override
  String get flightsRuleNo => 'Không được phép';

  @override
  String get flightsRuleAsk => 'Hỏi hãng bay';

  @override
  String flightsTraveler(int number) {
    return 'Hành khách $number';
  }

  @override
  String get flightsAdult => 'Người lớn';

  @override
  String get flightsChild => 'Trẻ em';

  @override
  String get flightsNamesAsPassport => 'Tên đúng như trên hộ chiếu.';

  @override
  String get flightsTitleField => 'Danh xưng';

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
  String get flightsGivenNames => 'Tên';

  @override
  String get flightsFamilyName => 'Họ';

  @override
  String get flightsBornOn => 'Ngày sinh';

  @override
  String get flightsSex => 'Giới tính, như trên hộ chiếu';

  @override
  String get flightsFemale => 'Nữ';

  @override
  String get flightsMale => 'Nam';

  @override
  String get flightsContact => 'Liên hệ cho hãng bay';

  @override
  String get flightsContactHint =>
      'Hãng bay sẽ gửi thay đổi lịch bay và chậm chuyến đến đây.';

  @override
  String get flightsEmail => 'Email';

  @override
  String get flightsPhone => 'Số di động kèm mã quốc gia';

  @override
  String get flightsAccept =>
      'Tôi đã kiểm tra tên và chấp nhận điều kiện vận chuyển của hãng bay.';

  @override
  String get flightsConditions => 'Điều kiện vận chuyển của hãng bay';

  @override
  String get flightsMissing => 'Điền thông tin của mọi hành khách để đặt vé.';

  @override
  String get flightsBadEmail => 'Nhập địa chỉ email hợp lệ.';

  @override
  String get flightsBadPhone =>
      'Nhập số di động bắt đầu bằng + và mã quốc gia.';

  @override
  String get flightsAcceptFirst =>
      'Đánh dấu ô để chấp nhận điều kiện của hãng bay.';

  @override
  String flightsBook(String amount) {
    return 'Đặt với giá $amount';
  }

  @override
  String get flightsBooking => 'Đang đặt vé với hãng bay…';

  @override
  String get flightsBooked => 'Bạn đã đặt xong';

  @override
  String get flightsReference => 'Mã đặt chỗ';

  @override
  String flightsReferenceHint(String airline) {
    return 'Dùng để làm thủ tục và quản lý đặt chỗ với $airline.';
  }

  @override
  String get flightsCopy => 'Sao chép mã đặt chỗ';

  @override
  String get flightsCopied => 'Đã sao chép mã đặt chỗ';

  @override
  String get flightsTotalPaid => 'Tổng đã trả';

  @override
  String get flightsSavedWallet => 'Đã lưu vào Ví cùng mã đặt chỗ.';

  @override
  String get flightsDone => 'Xong';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Chuyến bay $from đến $to';
  }

  @override
  String get flightsTestBooking => 'Đặt chỗ thử nghiệm: không phải vé thật.';

  @override
  String flightsHours(int h) {
    return '$h giờ';
  }

  @override
  String get travelerChild => 'Trẻ em dưới 18 tuổi';

  @override
  String get travelerChildAge => 'Tuổi hiện tại';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age tuổi',
      zero: 'Dưới 1 tuổi',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age tuổi';
  }

  @override
  String get staysTitle => 'Khách sạn';

  @override
  String get staysWhere => 'Nơi lưu trú';

  @override
  String get staysChoosePlace => 'Chọn thành phố hoặc khu vực';

  @override
  String get staysSearch => 'Tìm khách sạn';

  @override
  String get staysNeedPlace => 'Chọn nơi bạn muốn ở.';

  @override
  String get staysTooLong => 'Mỗi lần lưu trú tối đa 30 đêm.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phòng',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Số phòng';

  @override
  String get staysPaidToProvider =>
      'Giá lấy trực tiếp từ khách sạn, cho cả kỳ lưu trú. Tiền được chuyển cho khách sạn qua đối tác đặt phòng của chúng tôi.';

  @override
  String get staysSearching => 'Đang hỏi giá các khách sạn…';

  @override
  String get staysTestMode =>
      'Chế độ thử: khách sạn mẫu từ hệ thống thử của nhà cung cấp. Không có gì được đặt hay tính tiền thật.';

  @override
  String get staysSortRating => 'Đánh giá cao nhất';

  @override
  String get staysNone =>
      'Không tìm thấy khách sạn ở đây cho những ngày này. Hãy thử ngày khác hoặc khu vực gần đó.';

  @override
  String get staysOpenBookingCom => 'Mở Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Tổng cho $nights đêm, đã gồm thuế',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount tại khách sạn';
  }

  @override
  String staysStars(int count) {
    return 'Khách sạn $count sao';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đánh giá',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Chọn phòng';

  @override
  String staysCheckInAfter(String time) {
    return 'Nhận phòng từ $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Trả phòng trước $time';
  }

  @override
  String get staysNoRooms =>
      'Không còn phòng cho những ngày này. Hãy thử ngày khác hoặc khách sạn khác.';

  @override
  String get staysRoom => 'Phòng';

  @override
  String get staysLocalTimes => 'Giờ theo múi giờ của điện thoại bạn.';

  @override
  String get staysRoomOnly => 'Chỉ phòng';

  @override
  String get staysBreakfast => 'Gồm bữa sáng';

  @override
  String get staysHalfBoard => 'Gồm bữa sáng và bữa tối';

  @override
  String get staysFullBoard => 'Gồm tất cả bữa ăn';

  @override
  String get staysAllInclusive => 'Trọn gói';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Hủy miễn phí đến $when';
  }

  @override
  String get staysPartRefund => 'Hoàn tiền một phần';

  @override
  String get staysNoRefund => 'Không hoàn tiền';

  @override
  String get staysPayAtHotel => 'Thanh toán tại khách sạn';

  @override
  String get staysChoose => 'Chọn phòng này';

  @override
  String get staysYourStay => 'Kỳ lưu trú của bạn';

  @override
  String get staysCancellation => 'Hủy phòng';

  @override
  String staysRefundBefore(String amount, String when) {
    return 'Hoàn $amount nếu hủy trước $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Thêm $amount trả tại khách sạn (ví dụ thuế thành phố)';
  }

  @override
  String get staysChecking => 'Đang kiểm tra giá với khách sạn…';

  @override
  String staysChecked(String time) {
    return 'Đã kiểm tra giá với khách sạn lúc $time';
  }

  @override
  String get staysBookingSoon =>
      'Đặt phòng ngay trong TravelBuddy sắp mở. Trong lúc chờ, hãy đặt phòng này trên Booking.com; ngày và số khách đã được điền sẵn.';

  @override
  String get staysPayAtHotelNote =>
      'Giá này trả tại khách sạn nên được đặt với khách sạn: Booking.com đã điền sẵn ngày và số khách.';

  @override
  String get staysLeadGuest => 'Khách';

  @override
  String get staysLeadGuestHint =>
      'Phòng được đặt theo tên này. Mang giấy tờ cùng tên khi nhận phòng.';

  @override
  String get staysRequests => 'Yêu cầu gửi khách sạn (không bắt buộc)';

  @override
  String get staysRequestsHint =>
      'Ví dụ phòng yên tĩnh hoặc đến muộn. Không ghi thông tin sức khỏe.';

  @override
  String get staysAccept =>
      'Tôi đã kiểm tra tên và ngày và chấp nhận điều kiện hủy của khách sạn.';

  @override
  String get staysAcceptFirst =>
      'Đánh dấu ô để xác nhận tên, ngày và điều kiện hủy.';

  @override
  String get staysOtherRooms => 'Phòng khác';

  @override
  String get staysBooking => 'Đang đặt với khách sạn…';

  @override
  String get staysReferenceHint =>
      'Xuất trình khi nhận phòng và dùng để quản lý đặt phòng với khách sạn.';

  @override
  String get staysTestBooking => 'Đặt phòng thử: không phải đặt phòng thật.';

  @override
  String get planNone => 'Chuyến đi này chưa có kế hoạch';

  @override
  String planNoneBody(String name) {
    return 'Hãy nhờ $name lên kế hoạch: kế hoạch của cô ấy, kèm nguồn, sẽ hiện ở đây.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Bạn trả $to $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from trả bạn $amount';
  }

  @override
  String get hereTypeLabel => 'Hoặc nhập nơi bạn đang ở';

  @override
  String get hereTypeHint => 'Một con phố, nhà ga hoặc địa danh, kèm thành phố';

  @override
  String get hereTypeUse => 'Dùng nơi này';

  @override
  String hereTypedNote(String name) {
    return 'Bạn đã nhập nơi này. $name dùng nơi này cho đến khi vị trí của điện thoại được cho phép.';
  }

  @override
  String get hereTypeAgain => 'Nhập nơi khác';

  @override
  String get tripDraftRestored =>
      'Bạn đang thêm chuyến đi này khi TravelBuddy bị đóng. Mọi thứ bạn đã nhập vẫn còn đây.';

  @override
  String get tripDraftStartOver => 'Bắt đầu lại';

  @override
  String get rideIdPhoto => 'Thẻ tài xế (không bắt buộc)';

  @override
  String get rideIdPhotoNote =>
      'Ở nơi tài xế trưng thẻ, ảnh chụp thẻ sẽ giúp bạn nếu cần tìm lại xe.';

  @override
  String get ridePlace => 'Nơi bạn lên xe (không bắt buộc)';

  @override
  String rideSharePlace(String place) {
    return 'Đón tại: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name cần bạn đồng ý';
  }

  @override
  String get tapConfirm => 'Xác nhận';

  @override
  String get tapNotNow => 'Để sau';

  @override
  String get tapRemember => 'Ghi nhớ điều này';

  @override
  String get tapForgetAll => 'Quên mọi điều đã ghi nhớ';

  @override
  String get tapAddTraveler => 'Thêm người đi cùng vào chuyến đi';

  @override
  String get tapDeleteTrip => 'Xóa chuyến đi này';

  @override
  String get tapSaveWallet => 'Lưu vào Ví';

  @override
  String get tapMarkUsed => 'Đánh dấu đã dùng';

  @override
  String get tapMarkNotUsed => 'Đánh dấu chưa dùng';

  @override
  String get tapDeleteWallet => 'Xóa khỏi Ví';

  @override
  String get tapSaveChildCard => 'Lưu thẻ trẻ em';

  @override
  String get tapDeleteChildCard => 'Xóa thẻ trẻ em';

  @override
  String get tapConfirmMedicine => 'Xác nhận thuốc và bật lời nhắc';

  @override
  String get tapDeleteMedicine => 'Xóa thuốc và lịch sử';

  @override
  String get tapRecordDose => 'Ghi lại liều dùng';

  @override
  String get tapMedicineNames => 'Đổi cách lời nhắc hiển thị tên thuốc';

  @override
  String get tapSetting => 'Đổi một cài đặt';

  @override
  String get tapDeleteAll => 'Xóa mọi thứ trên điện thoại này';

  @override
  String get tapDiscardSetAside => 'Xóa bản sao giữ lại sau khi khôi phục';

  @override
  String get tapGoAhead => 'Tiếp tục';

  @override
  String get lostTitle => 'Mất ví hoặc thẻ';

  @override
  String get lostSubtitle => 'Từng bước bình tĩnh, theo thứ tự';

  @override
  String get lostIntro => 'Mỗi lần một bước. Chạm vào bước khi đã làm xong.';

  @override
  String get lostDanger =>
      'Đang gặp nguy hiểm hoặc bị thương? Hãy gọi số khẩn cấp trước.';

  @override
  String get lostEmergencyNumbers => 'Số khẩn cấp';

  @override
  String get lostFindPolice => 'Đồn cảnh sát gần nhất';

  @override
  String get lostStepSearch =>
      'Kiểm tra túi xách và túi áo quần, rồi nhớ lại nơi bạn trả tiền lần cuối. Nếu là cửa hàng hoặc taxi, hãy gọi cho họ.';

  @override
  String get lostStepBlock =>
      'Khóa thẻ ngay bây giờ, kể cả khi ví có thể tìm lại được: trong ứng dụng ngân hàng, hoặc qua số điện thoại trên trang web của ngân hàng.';

  @override
  String get lostStepPolice =>
      'Trình báo ở đồn cảnh sát gần nhất và xin số biên bản: ngân hàng và công ty bảo hiểm sẽ hỏi.';

  @override
  String get lostStepPassport =>
      'Nếu hộ chiếu hoặc giấy tờ tùy thân ở trong đó, hãy liên hệ đại sứ quán hoặc lãnh sự quán của nước bạn để làm lại.';

  @override
  String get lostStepWallet =>
      'Vé, thẻ đi lại và đặt chỗ trong mục Ví của TravelBuddy vẫn còn trên điện thoại này.';

  @override
  String get tapKeepsPhoto => 'Ảnh bạn đã cho xem được giữ làm bản gốc.';

  @override
  String get staysWho => 'Khách';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count khách',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'Điền tên của khách để đặt phòng.';

  @override
  String get privacyExport => 'Xuất dữ liệu của tôi';

  @override
  String privacyExportText(String name) {
    return 'Một tệp gồm chuyến đi, người đi cùng, ví, thẻ trẻ em, chuyến xe, thuốc và những điều $name ghi nhớ, kèm ảnh. Bạn chọn nơi lưu hoặc gửi; TravelBuddy không gửi tệp đi đâu cả.';
  }

  @override
  String get privacyExportSubject => 'Dữ liệu TravelBuddy của tôi';

  @override
  String get privacyExportFailed => 'Không tạo được tệp. Hãy thử lại.';

  @override
  String get familyTitle => 'Nhu cầu gia đình';

  @override
  String get familySubtitle =>
      'Nhà vệ sinh, phòng thay tã, phòng cho con bú gần bạn';

  @override
  String get familyIntro =>
      'Mỗi nút mở ứng dụng bản đồ tại những nơi gần bạn. Giờ mở cửa, lối đi và đánh giá theo ứng dụng bản đồ hiển thị; hãy kiểm tra ở đó.';

  @override
  String get familyOpensMaps => 'Mở ứng dụng bản đồ gần bạn';

  @override
  String get familyToilets => 'Nhà vệ sinh';

  @override
  String get familyChanging => 'Phòng thay tã';

  @override
  String get familyNursing => 'Phòng cho con bú';

  @override
  String get familyPharmacy => 'Nhà thuốc';

  @override
  String get familyPlayground => 'Sân chơi';

  @override
  String get familyFood => 'Quán ăn phù hợp gia đình';

  @override
  String familyStroller(String name) {
    return 'Đi cùng xe đẩy: hãy nhờ $name tìm đường. Cô ấy báo ga hoặc lối đi chỉ có cầu thang và nói \"không rõ\" khi nguồn không cho biết có thang máy hay không.';
  }

  @override
  String familyFares(String name) {
    return 'Giá vé trẻ em và độ tuổi miễn phí khác nhau theo nhà khai thác. $name ghi giá vé trẻ em là ước tính trừ khi cô ấy đưa ra nguồn.';
  }

  @override
  String get walletCancelBooking => 'Hủy đặt chỗ';

  @override
  String get walletCancelTitle => 'Hủy đặt chỗ này?';

  @override
  String walletCancelRefund(String amount) {
    return 'Hãng bay hoàn $amount.';
  }

  @override
  String get walletCancelNoRefund => 'Giá vé này không được hoàn tiền.';

  @override
  String get walletCancelRefundUnknown =>
      'Hãng bay chưa cho biết hoàn bao nhiêu.';

  @override
  String get walletCancelToPayment =>
      'Tiền sẽ trả về phương thức đã dùng để thanh toán.';

  @override
  String get walletCancelToVoucher =>
      'Hoàn dưới dạng phiếu của hãng bay, không phải tiền.';

  @override
  String get walletCancelCredits =>
      'Hãng bay cũng cấp tín dụng cho chuyến bay sau.';

  @override
  String walletCancelUntil(String time) {
    return 'Các điều kiện này có hiệu lực đến $time.';
  }

  @override
  String get walletCancelTest =>
      'Đặt chỗ thử nghiệm: không ai trả tiền nên không có tiền di chuyển.';

  @override
  String get walletCancelKeep => 'Giữ đặt chỗ';

  @override
  String get walletCancelled => 'Đã hủy đặt chỗ.';

  @override
  String walletCancelledNote(String amount) {
    return 'Đã hủy với hãng bay. Hoàn tiền: $amount';
  }

  @override
  String get walletStatusCancelled => 'Đã hủy';

  @override
  String walletCancelledBanner(String date) {
    return 'Đã hủy với hãng bay ngày $date.';
  }

  @override
  String get walletCancelNotYours =>
      'Đặt chỗ này được thực hiện trên điện thoại khác. Hãy hủy với hãng bay bằng mã đặt chỗ.';

  @override
  String get walletCancelRefused =>
      'Hãng bay không thể hủy tại đây. Hãy liên hệ hãng bay với mã đặt chỗ.';

  @override
  String get walletCancelExpired =>
      'Các điều kiện đó đã hết hạn. Hãy hỏi lại điều kiện hiện tại.';

  @override
  String get walletCancelOffline =>
      'Hãng bay không phản hồi. Chưa có gì bị hủy; hãy thử lại.';

  @override
  String get walletCancelUnconfirmed =>
      'Câu trả lời bị mất trên đường. Hãy kiểm tra email trước khi thử lại: đặt chỗ có thể đã bị hủy.';

  @override
  String get walletCancelLimit =>
      'Điện thoại này đã hỏi quá nhiều lần hôm nay. Hãy thử lại vào ngày mai.';

  @override
  String get walletCancelOff =>
      'Hiện chưa thể hủy trong TravelBuddy. Hãy liên hệ hãng bay với mã đặt chỗ.';

  @override
  String get checkInTitle => 'Báo an toàn';

  @override
  String get checkInSubtitle =>
      'Nếu bạn không báo đúng giờ, người bạn tin sẽ nhận email';

  @override
  String get checkInIntro =>
      'Đi một mình? Hãy đặt giờ. Nếu ngay sau giờ đó bạn chưa báo, liên hệ của bạn sẽ nhận một email kèm kế hoạch của bạn và, nếu bạn muốn, nơi bạn đã ở. Máy chủ TravelBuddy gửi email này, nên vẫn hoạt động kể cả khi điện thoại tắt hoặc bị mất.';

  @override
  String get checkInOff =>
      'Cảnh báo báo an toàn chưa được bật. Khi bật, bạn có thể đặt tại đây.';

  @override
  String get checkInWho => 'Báo cho ai';

  @override
  String get checkInYourName => 'Tên bạn, theo cách họ biết bạn';

  @override
  String get checkInContactName => 'Tên của họ';

  @override
  String get checkInContactEmail => 'Email của họ';

  @override
  String get checkInNameInvalid => 'Chỉ dùng chữ cái.';

  @override
  String get checkInEmailInvalid => 'Nhập địa chỉ email.';

  @override
  String get checkInAsk => 'Nhờ họ xác nhận';

  @override
  String checkInAsked(String contact) {
    return 'Chúng tôi đã gửi liên kết cho $contact. Bạn có thể bắt đầu khi họ bấm Xác nhận trong đó.';
  }

  @override
  String get checkInRecheck => 'Kiểm tra lại';

  @override
  String checkInConfirmed(String contact) {
    return '$contact đã xác nhận địa chỉ.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact đã chặn email từ TravelBuddy. Hãy chọn người khác.';
  }

  @override
  String get checkInWhen => 'Khi nào bạn sẽ báo?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours giờ';
  }

  @override
  String get checkInPickTime => 'Chọn giờ';

  @override
  String checkInDueText(String time) {
    return 'Báo trước $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Chọn thời điểm từ 5 phút đến 24 giờ kể từ bây giờ.';

  @override
  String get checkInGrace => 'Gửi email sau';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'Nếu $minutes phút sau giờ đó bạn chưa báo, $contact sẽ nhận một email.';
  }

  @override
  String get checkInPlan => 'Kế hoạch của bạn (không bắt buộc)';

  @override
  String get checkInPlanHint => 'Bạn đi đâu và sẽ về bằng cách nào';

  @override
  String get checkInShare => 'Kèm vị trí của tôi';

  @override
  String get checkInShareText =>
      'Chỉ gửi nếu bạn không báo: vị trí cuối cùng đã biết, kèm thời gian và độ chính xác.';

  @override
  String get checkInStart => 'Bắt đầu báo an toàn';

  @override
  String get checkInChannels => 'Cách báo cho họ';

  @override
  String checkInChannelEmail(String contact) {
    return 'Email cho $contact';
  }

  @override
  String get checkInChannelEmailAny => 'Email';

  @override
  String get checkInChannelSms => 'Tin nhắn (SMS)';

  @override
  String get checkInChannelApp => 'Thông báo trong ứng dụng TravelBuddy của họ';

  @override
  String get checkInReady => 'Sẵn sàng';

  @override
  String get checkInNotAvailable => 'Chưa có';

  @override
  String checkInSentAt(String time) {
    return 'Đã gửi lúc $time';
  }

  @override
  String get checkInNotSent => 'Không gửi được';

  @override
  String get checkInBy => 'Báo trước';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'Còn $hours giờ $minutes phút';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'Còn $minutes phút';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Nếu bạn không báo, $contact sẽ nhận email lúc $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'Đã quá giờ báo. Báo ngay, nếu không $contact sẽ nhận email lúc $time.';
  }

  @override
  String get checkInSafe => 'Tôi an toàn: kết thúc';

  @override
  String get checkInExtend => 'Thêm 30 phút';

  @override
  String get checkInEnded => 'Đã kết thúc. Không có gì được gửi.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Đã kết thúc. Hãy báo $contact rằng bạn an toàn.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'Bạn đã không báo. $contact đã nhận email lúc $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'Bạn đã không báo, nhưng không gửi được email cho $contact. Nếu cần giúp đỡ, hãy gọi số khẩn cấp địa phương.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'Máy chủ nhận tín hiệu từ điện thoại này lần cuối lúc $time.';
  }

  @override
  String get checkInReminders => 'Điện thoại này sẽ nhắc bạn trước giờ báo.';

  @override
  String get checkInRemindersOff =>
      'Thông báo đang tắt nên điện thoại này sẽ không nhắc bạn. Hãy để ý giờ.';

  @override
  String get checkInNoLocation =>
      'Không đọc được vị trí của bạn nên không kèm theo.';

  @override
  String get checkInReminderTitle => 'Đến giờ báo an toàn';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Báo trước $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Mở TravelBuddy và chạm Tôi an toàn, nếu không $contact sẽ nhận email lúc $time.';
  }

  @override
  String get checkInChannelName => 'Nhắc báo an toàn';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact chưa xác nhận. Nhờ họ mở email và bấm Xác nhận.';
  }

  @override
  String get checkInTroubleGone =>
      'Máy chủ không còn lần báo này. Nó đã kết thúc.';

  @override
  String get checkInTroubleLimit =>
      'Điện thoại này đã đạt giới hạn hôm nay. Hãy thử lại ngày mai.';

  @override
  String get checkInTroubleOffline =>
      'Không có kết nối. Không có gì thay đổi: hãy thử lại khi trực tuyến.';

  @override
  String get checkInTroubleBusy =>
      'Máy chủ đang bận. Không có gì thay đổi: hãy thử lại sau ít phút.';

  @override
  String get checkInTroubleRejected =>
      'Không thành công. Không có gì thay đổi.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Lần báo an toàn sẽ được kết thúc trước: $contact sẽ không nhận email.';
  }

  @override
  String get privacyCheckIn =>
      'Báo an toàn: trong khi đang chạy, tên bạn, tên và email của liên hệ, kế hoạch của bạn và, nếu bạn muốn, vị trí của bạn được gửi tới máy chủ TravelBuddy. Nếu bạn không báo, liên hệ sẽ nhận những thông tin đó trong một email. Máy chủ xóa lần báo khi kết thúc (lần bị lỡ thì sau một ngày) và quên địa chỉ liên hệ sau một năm không dùng, hoặc ngay lập tức nếu họ chặn email.';

  @override
  String get convContinueTitle => 'Tiếp tục từ chỗ đã dừng';

  @override
  String convContinueLast(String said) {
    return 'Lời cuối: “$said”';
  }

  @override
  String get convContinue => 'Tiếp tục cuộc trò chuyện';

  @override
  String get convStartNew => 'Bắt đầu cuộc trò chuyện mới';

  @override
  String get convContinueNote =>
      'Có thể tiếp tục một cuộc trò chuyện trong vòng 2 giờ sau khi kết thúc. Tiếp tục được tính là một trong các cuộc trò chuyện hôm nay.';

  @override
  String get convNotContinued =>
      'Không thể tiếp tục cuộc trò chuyện trước. Hãy bắt đầu cuộc mới.';

  @override
  String get stepperLess => 'bớt một';

  @override
  String get stepperMore => 'thêm một';

  @override
  String get tripShareRow => 'Chia sẻ với bạn đồng hành';

  @override
  String get tripShareRowNote =>
      'Họ thấy chuyến đi trên điện thoại của mình và cũng có thể thay đổi';

  @override
  String tripSharedWith(String names) {
    return 'Đã chia sẻ với $names';
  }

  @override
  String get tripJoin => 'Tham gia chuyến đi được chia sẻ';

  @override
  String get groupTitle => 'Chia sẻ chuyến đi này';

  @override
  String get groupIntro =>
      'Những người bạn mời sẽ thấy chuyến đi này trên điện thoại của họ và cũng có thể thay đổi. Thay đổi đến với mọi người khi điện thoại của họ có mạng.';

  @override
  String get groupWhatShared => 'Những gì được chia sẻ';

  @override
  String get groupShared =>
      'Tiêu đề, địa điểm và ngày của chuyến đi, kế hoạch và ngân sách, tên những người đi và chi phí chung.';

  @override
  String get groupNotShared =>
      'Không bao giờ chia sẻ: ví của bạn, thuốc, thẻ của trẻ, báo an toàn và các cuộc trò chuyện với Lina.';

  @override
  String get groupKeptBefore =>
      'Bản sao chia sẻ được giữ trên máy chủ TravelBuddy đến 30 ngày sau khi chuyến đi kết thúc (một năm với chuyến đi không có ngày), hoặc đến khi mọi người đều ngừng chia sẻ.';

  @override
  String groupKept(String date) {
    return 'Bản sao chia sẻ sẽ bị xóa khỏi máy chủ TravelBuddy vào $date, hoặc ngay khi mọi người đều ngừng chia sẻ.';
  }

  @override
  String get groupYourName => 'Tên của bạn, như người khác sẽ thấy';

  @override
  String get groupNameInvalid =>
      'Dùng từ 1 đến 40 chữ cái, chữ số, khoảng trắng, dấu chấm hoặc gạch nối.';

  @override
  String get groupShareButton => 'Chia sẻ chuyến đi này';

  @override
  String get groupInvite => 'Lời mời';

  @override
  String groupInviteNote(String date) {
    return 'Chỉ gửi cho những người bạn mời: bất kỳ ai có lời mời đều có thể tham gia đến $date.';
  }

  @override
  String get groupInviteSend => 'Gửi lời mời';

  @override
  String get groupInviteCopy => 'Sao chép';

  @override
  String get groupInviteCopied => 'Đã sao chép lời mời';

  @override
  String get groupInviteNew => 'Tạo lời mời mới';

  @override
  String get groupInviteNewNote => 'Lời mời trước sẽ không dùng được nữa.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Tham gia chuyến đi “$trip” của mình trên TravelBuddy: ở thẻ Chuyến đi chọn “Tham gia chuyến đi được chia sẻ” rồi dán lời mời này: $code';
  }

  @override
  String get groupMembers => 'Những người chia sẻ chuyến đi này';

  @override
  String groupMe(String name) {
    return '$name (bạn)';
  }

  @override
  String groupLeft(String names) {
    return 'Đã ngừng chia sẻ: $names';
  }

  @override
  String get groupSyncNow => 'Đồng bộ ngay';

  @override
  String groupUpToDate(String time) {
    return 'Đã cập nhật · đồng bộ lúc $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thay đổi đang chờ gửi',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Không có kết nối. Thay đổi của bạn được giữ trên điện thoại này và sẽ gửi khi có mạng trở lại.';

  @override
  String groupLastChange(String who, String time) {
    return 'Thay đổi gần nhất: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Đã thay đổi trên hai điện thoại';

  @override
  String groupConflictBody(String who) {
    return 'Cũng được thay đổi bởi: $who. Hãy chọn phiên bản mọi người sẽ giữ.';
  }

  @override
  String get groupPartTrip => 'Tiêu đề, địa điểm và ngày';

  @override
  String get groupPartPlan => 'Kế hoạch';

  @override
  String get groupPartBudget => 'Ngân sách';

  @override
  String get groupPartCosts => 'Tiền tệ của chi phí';

  @override
  String get groupPartTraveler => 'Người đi';

  @override
  String get groupPartExpense => 'Khoản chi';

  @override
  String groupMine(String value) {
    return 'Của tôi: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'Của họ: $value';
  }

  @override
  String get groupDeleted => 'đã xóa';

  @override
  String get groupKeepMine => 'Giữ của tôi';

  @override
  String get groupUseTheirs => 'Dùng của họ';

  @override
  String get groupLeave => 'Ngừng chia sẻ trên điện thoại này';

  @override
  String get groupLeaveTitle => 'Ngừng chia sẻ chuyến đi này?';

  @override
  String get groupLeaveBody =>
      'Bạn sẽ không còn nhận thay đổi của người khác và họ cũng không nhận thay đổi của bạn. Chuyến đi vẫn ở trên điện thoại này như hiện tại.';

  @override
  String get groupLeaveYes => 'Ngừng chia sẻ';

  @override
  String get groupGone =>
      'Chuyến đi này không còn được chia sẻ: mọi người khác đã ngừng chia sẻ, hoặc bản sao chia sẻ đã bị xóa sau chuyến đi. Bản của bạn vẫn ở trên điện thoại này.';

  @override
  String get groupOff =>
      'Hiện chưa thể chia sẻ chuyến đi. Các chuyến đi đã chia sẻ vẫn tiếp tục đồng bộ.';

  @override
  String get groupBusy =>
      'Máy chủ TravelBuddy đang bận. Hãy thử lại sau một phút.';

  @override
  String get groupLimit =>
      'Điện thoại này đã chia sẻ hoặc tham gia số chuyến đi tối đa trong hôm nay. Hãy thử lại vào ngày mai.';

  @override
  String get groupInviteInvalid =>
      'Lời mời này không dùng được. Có thể bị gõ sai, đã được thay bằng lời mời mới hơn hoặc đã quá 7 ngày. Hãy xin lời mời mới.';

  @override
  String get groupFull =>
      'Chuyến đi này đã có 12 người chia sẻ, mức tối đa của một chuyến đi được chia sẻ.';

  @override
  String get groupTooLarge =>
      'Chuyến đi này quá lớn để chia sẻ: kế hoạch hoặc danh sách chi phí rất dài.';

  @override
  String get groupFailed => 'Không thành công. Hãy thử lại.';

  @override
  String get groupJoinIntro =>
      'Dán lời mời mà bạn đồng hành gửi cho bạn. Chuyến đi sẽ xuất hiện trên điện thoại của bạn và thay đổi sẽ đến với mọi người.';

  @override
  String get groupJoinCode => 'Lời mời';

  @override
  String get groupJoinButton => 'Tham gia chuyến đi';

  @override
  String get groupJoinBadCode =>
      'Đó không phải là lời mời của TravelBuddy. Lời mời bắt đầu bằng TB1-.';

  @override
  String groupJoined(String trip) {
    return 'Bạn đã tham gia “$trip”.';
  }

  @override
  String get privacySharedTrips =>
      'Chuyến đi được chia sẻ: tiêu đề, địa điểm, ngày, kế hoạch, ngân sách, tên người đi và chi phí của chuyến đi được chia sẻ, cùng tên những người chia sẻ, được giữ trên máy chủ TravelBuddy đến 30 ngày sau khi chuyến đi kết thúc (một năm với chuyến đi không có ngày), hoặc đến khi mọi người đều ngừng chia sẻ.';

  @override
  String get groupWhereTitle => 'Mọi người đang ở đâu';

  @override
  String get groupWhereRowNote =>
      'Cho nhau thấy mình đang ở đâu, và thống nhất điểm hẹn';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người đang cho thấy vị trí',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Điểm hẹn';

  @override
  String get groupPointNone =>
      'Chưa có điểm hẹn. Hãy đặt một điểm ngay chỗ bạn đứng để mọi người tìm thấy.';

  @override
  String get groupPointSetHere => 'Đặt điểm hẹn ở đây';

  @override
  String get groupPointMoveHere => 'Dời về đây';

  @override
  String get groupPointClear => 'Xóa điểm hẹn';

  @override
  String groupPointAt(String time) {
    return 'Gặp lúc $time';
  }

  @override
  String get groupPointNoTime => 'Chưa hẹn giờ';

  @override
  String groupPointBy(String name, String time) {
    return 'Do $name đặt lúc $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Bạn đặt lúc $time';
  }

  @override
  String get groupPointWalk => 'Đi bộ tới đó';

  @override
  String get groupPointDialogTitle => 'Điểm hẹn ngay chỗ bạn';

  @override
  String get groupPointHereNote =>
      'Điểm hẹn là chỗ bạn đang đứng. Mọi người cùng chia sẻ chuyến đi này sẽ thấy.';

  @override
  String get groupPointLabel => 'Gọi nó là gì';

  @override
  String get groupPointLabelHint => 'Ví dụ: cổng đông của chợ';

  @override
  String get groupPointLabelInvalid => 'Đặt tên tối đa 80 ký tự.';

  @override
  String get groupPointTime => 'Giờ gặp (không bắt buộc)';

  @override
  String get groupPointPickTime => 'Chọn giờ';

  @override
  String get groupPointRemoveTime => 'Bỏ giờ';

  @override
  String get groupPointSave => 'Đặt điểm hẹn';

  @override
  String get groupEveryone => 'Mọi người';

  @override
  String groupWalkToPoint(int minutes) {
    return 'Khoảng $minutes phút đi bộ tới điểm hẹn';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return 'Khoảng $minutes phút đi bộ từ chỗ bạn';
  }

  @override
  String groupAway(String distance) {
    return 'Cách $distance';
  }

  @override
  String get groupUpdatedNow => 'Vừa cập nhật';

  @override
  String groupUpdatedAgo(int minutes) {
    return 'Cập nhật $minutes phút trước';
  }

  @override
  String groupLastSeen(String time) {
    return 'Thấy lần cuối lúc $time';
  }

  @override
  String get groupNotShowing => 'Không cho thấy vị trí';

  @override
  String get groupYouNotShowing => 'Bạn không cho thấy vị trí của mình';

  @override
  String groupOnMap(String name) {
    return 'Xem $name trên bản đồ';
  }

  @override
  String get groupWalkNote =>
      'Thời gian đi bộ là ước tính theo đường chim bay. Ứng dụng bản đồ cho thấy đường đi thật.';

  @override
  String get groupYourLocation => 'Vị trí của bạn';

  @override
  String get groupShowIntro =>
      'Cho người khác thấy bạn đang ở đâu, trong khoảng thời gian bạn chọn. Chỉ gửi khi TravelBuddy đang mở trên điện thoại của bạn, và tự dừng.';

  @override
  String groupShowHours(int hours) {
    return '$hours giờ';
  }

  @override
  String get groupShowButton => 'Cho thấy tôi đang ở đâu';

  @override
  String groupShowingUntil(String time) {
    return 'Người khác thấy bạn đang ở đâu đến $time.';
  }

  @override
  String get groupShowingNote =>
      'Gửi khi TravelBuddy đang mở. Khi đóng, người khác thấy lần cuối bạn được thấy là lúc nào.';

  @override
  String get groupStopShowing => 'Ngừng cho thấy tôi đang ở đâu';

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
    return '$n dặm';
  }

  @override
  String get privacyGroupLocation =>
      'Vị trí của bạn, chỉ khi bạn cho một chuyến đi chung thấy: vị trí của bạn được gửi đến máy chủ của TravelBuddy cho những người cùng chia sẻ chuyến đi đó, và bị xóa khi hết thời gian bạn chọn, khi bạn ngừng hoặc khi bạn rời chuyến đi. Điểm hẹn bị xóa 3 giờ sau giờ hẹn (một ngày nếu không có giờ hẹn).';

  @override
  String get voteTitle => 'Quyết định của nhóm';

  @override
  String get voteRowNote =>
      'Hỏi cả nhóm, mỗi người bình chọn từ điện thoại của mình';

  @override
  String get voteNone =>
      'Chưa có câu hỏi nào cho nhóm. Hãy hỏi một câu, mỗi người sẽ bình chọn từ điện thoại của mình.';

  @override
  String get voteAsk => 'Hỏi cả nhóm';

  @override
  String get voteAskNew => 'Hỏi điều khác';

  @override
  String voteAskedBy(String name) {
    return '$name hỏi';
  }

  @override
  String get voteAskedByYou => 'Bạn hỏi';

  @override
  String voteClosesAt(String time) {
    return 'Bình chọn kết thúc lúc $time';
  }

  @override
  String get voteOpenUntilCounted => 'Mở cho đến khi có người đếm phiếu';

  @override
  String voteCountedBy(String name, String time) {
    return '$name đếm lúc $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Kết thúc lúc $time';
  }

  @override
  String voteDecided(String option) {
    return 'Đã quyết: $option';
  }

  @override
  String voteTie(String options) {
    return 'Hòa: $options';
  }

  @override
  String get voteNoVotes => 'Không ai bình chọn';

  @override
  String voteProgress(int voted, int total) {
    return 'Đã bình chọn: $voted/$total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Chưa bình chọn: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phiếu',
      zero: 'Chưa có phiếu',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Không tính · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Phiếu của bạn';

  @override
  String get voteWithdraw => 'Rút phiếu của tôi';

  @override
  String get voteCount => 'Đếm phiếu ngay';

  @override
  String get voteNeedsTitle => 'Nhu cầu khi nhóm lựa chọn';

  @override
  String get voteNeedsNote =>
      'Những người cùng chia sẻ chuyến đi này với bạn sẽ thấy. Lựa chọn được đánh dấu là không phù hợp sẽ không được tính.';

  @override
  String get needStepFree => 'Lối đi không bậc thang';

  @override
  String get needVegetarian => 'Ăn chay';

  @override
  String get needVegan => 'Thuần chay';

  @override
  String get needHalal => 'Halal';

  @override
  String get needGlutenFree => 'Không gluten';

  @override
  String get voteChanged =>
      'Cuộc bình chọn đã thay đổi trong lúc bạn xem. Đây là bản mới nhất.';

  @override
  String get voteStillOpen =>
      'Câu hỏi của người khác vẫn đang mở. Hãy đếm phiếu trước, hoặc chờ đến khi kết thúc.';

  @override
  String get voteNewTitle => 'Hỏi cả nhóm';

  @override
  String get voteNewQuestion => 'Câu hỏi';

  @override
  String get voteNewQuestionHint => 'Ví dụ: tối nay ăn ở đâu?';

  @override
  String get voteNewOptions => 'Lựa chọn';

  @override
  String voteNewOption(int n) {
    return 'Lựa chọn $n';
  }

  @override
  String get voteNewRemove => 'Bỏ lựa chọn này';

  @override
  String get voteNewDoesNotSuit => 'Không phù hợp:';

  @override
  String get voteNewNeedQuestion => 'Viết câu hỏi, tối đa 120 ký tự.';

  @override
  String get voteNewNeedOptions =>
      'Viết ít nhất hai lựa chọn khác nhau, mỗi lựa chọn tối đa 80 ký tự.';

  @override
  String get voteNewAdd => 'Thêm lựa chọn';

  @override
  String get voteNewOpenFor => 'Bình chọn kết thúc';

  @override
  String get voteForCounted => 'Khi đếm phiếu';

  @override
  String voteForMinutes(int minutes) {
    return 'Sau $minutes phút';
  }

  @override
  String voteForHours(int hours) {
    return 'Sau $hours giờ';
  }

  @override
  String get voteNewSend => 'Gửi cho nhóm';

  @override
  String get privacyGroupVote =>
      'Phiếu của bạn và nhu cầu của bạn khi nhóm lựa chọn, chỉ trong chuyến đi chia sẻ: được gửi đến máy chủ của TravelBuddy cho những người cùng chia sẻ chuyến đi đó. Cuộc bình chọn bị xóa một ngày sau khi đếm; nhu cầu của bạn bị xóa khi bạn đổi, khi bạn rời chuyến đi hoặc cùng với chuyến đi.';

  @override
  String get tapAskGroup => 'Đề nghị nhóm bình chọn';

  @override
  String get arrivalTitle => 'Khi đến nơi';

  @override
  String get arrivalRowNote =>
      'Đêm đầu tiên, số khẩn cấp, tiền. Dùng được khi không có mạng.';

  @override
  String arrivalIn(String country) {
    return 'Đến $country';
  }

  @override
  String get arrivalSaved =>
      'Mọi thứ ở đây đã lưu trên điện thoại và dùng được khi không có kết nối.';

  @override
  String get arrivalStayTitle => 'Đêm đầu tiên của bạn';

  @override
  String get arrivalStayNone =>
      'Ví chưa có đặt chỗ nào cho đêm đầu tiên. Hãy thêm trước khi bay, khi hạ cánh bạn sẽ thấy ở đây.';

  @override
  String get arrivalStayAdd => 'Thêm đặt chỗ vào Ví';

  @override
  String get arrivalDirections => 'Chỉ đường trong ứng dụng bản đồ';

  @override
  String arrivalFaresNone(String country) {
    return 'Giá taxi và phương tiện công cộng thông thường ở $country chưa được kiểm tra nên không hiển thị.';
  }

  @override
  String get arrivalEmergencyTitle => 'Số khẩn cấp';

  @override
  String get arrivalMoneyTitle => 'Tiền và điện thoại';

  @override
  String get arrivalCurrency => 'Tiền tệ địa phương';

  @override
  String get arrivalCallingCode => 'Mã gọi quốc gia';

  @override
  String arrivalFacts(String date) {
    return 'Tiền tệ và mã gọi từ nguồn công khai, tính đến $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Nơi lấy tiền mặt và SIM hoặc eSIM ở $country chưa được kiểm tra.';
  }

  @override
  String get arrivalScamsTitle => 'Lừa đảo và phong tục';

  @override
  String arrivalScamsNone(String country) {
    return 'Các trò lừa đảo phổ biến và phong tục địa phương ở $country chưa được xem xét nên không hiển thị thay vì đoán.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy chưa biết quốc gia của chuyến đi này nên chưa có thông tin khi đến nơi.';

  @override
  String get sosTitle => 'Trợ giúp nhanh';

  @override
  String get sosSetupTitle => 'SOS kín đáo';

  @override
  String get sosHelpNote =>
      'Cách bí mật để chia sẻ vị trí, cuộc gọi giả, số khẩn cấp';

  @override
  String get sosIntro =>
      'Dành cho lúc bạn không thể gọi công khai. Trợ giúp nhanh chia sẻ vị trí của bạn với người liên hệ an toàn trong thời gian giới hạn, có thể hiện một cuộc gọi đến giả để giúp bạn rời đi, và đặt số khẩn cấp chỉ cách một lần chạm. Không phát âm thanh và không bao giờ tự gọi ai.';

  @override
  String get sosHowTitle => 'Cách mở Trợ giúp nhanh';

  @override
  String get sosHowIcon =>
      'Nhấn giữ biểu tượng TravelBuddy trên màn hình chính, rồi chọn Trợ giúp nhanh';

  @override
  String get sosHowHelp => 'Hoặc nhấn giữ Trợ giúp ở cuối ứng dụng';

  @override
  String get sosWhoTitle => 'Ai được báo';

  @override
  String get sosNoContactSetup =>
      'Chưa có người liên hệ an toàn. Hãy thêm một người: họ xác nhận e-mail một lần, rồi nhận liên kết đến vị trí của bạn nếu bạn dùng Trợ giúp nhanh.';

  @override
  String get sosSetUp => 'Thêm người liên hệ an toàn';

  @override
  String get sosShareOffSetup =>
      'Chia sẻ qua e-mail chưa được bật. Trong lúc chờ, Trợ giúp nhanh đề nghị gửi vị trí của bạn bằng tin nhắn.';

  @override
  String get sosShareFor => 'Chia sẻ vị trí trong';

  @override
  String sosMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String get sosCallerTitle => 'Cuộc gọi giả từ';

  @override
  String get sosCallerDefault => 'Nhà';

  @override
  String get sosCallerHint => 'Tên hiện trên cuộc gọi giả';

  @override
  String get sosTryCall => 'Thử cuộc gọi giả';

  @override
  String get sosTry => 'Thử Trợ giúp nhanh (không gửi gì)';

  @override
  String get sosFakeCall => 'Cuộc gọi đến giả';

  @override
  String get sosNeverDials =>
      'Không gì ở đây tự gọi ai, và trang không phát âm thanh.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Chia sẻ vị trí với $name sau $seconds giây';
  }

  @override
  String get sosCancel => 'Hủy';

  @override
  String get sosCancelled => 'Đã hủy. Không có gì được gửi.';

  @override
  String get sosStarting => 'Đang chia sẻ vị trí…';

  @override
  String sosSharing(String name, String time) {
    return 'Đang chia sẻ vị trí với $name đến $time';
  }

  @override
  String sosSent(String name, String time) {
    return '$name đã nhận liên kết qua e-mail lúc $time.';
  }

  @override
  String sosNotSent(String name) {
    return 'Không gửi được e-mail cho $name. Hãy gửi cả vị trí bằng tin nhắn.';
  }

  @override
  String get sosStop => 'Dừng chia sẻ';

  @override
  String get sosEnded => 'Đã dừng chia sẻ. Không gửi thêm gì nữa.';

  @override
  String get sosQueued =>
      'Không có kết nối. Vị trí sẽ được chia sẻ ngay khi có, miễn là TravelBuddy đang mở.';

  @override
  String get sosNoContact =>
      'Chưa có người liên hệ an toàn nên không thể chia sẻ vị trí qua e-mail.';

  @override
  String sosNotConfirmed(String name) {
    return '$name chưa xác nhận e-mail nên không thể gửi gì cho họ.';
  }

  @override
  String get sosShareOff => 'Chia sẻ qua e-mail chưa được bật.';

  @override
  String get sosShareFailed => 'Lần này chia sẻ không thành công.';

  @override
  String get sosMessageNote =>
      'Bạn có thể tự gửi vị trí qua ứng dụng nhắn tin.';

  @override
  String get sosSendMessage => 'Gửi vị trí bằng tin nhắn';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'Tôi cần giúp đỡ. Tôi đang ở đây: $link (lúc $time, chính xác khoảng $meters m).';
  }

  @override
  String get sosMessageNoPlace =>
      'Tôi cần giúp đỡ. Điện thoại không tìm được vị trí của tôi.';

  @override
  String get sosTrialNote =>
      'Diễn tập: không gửi gì cho ai. Trợ giúp nhanh trông như thế này.';

  @override
  String get fakeIncoming => 'Cuộc gọi đến';

  @override
  String get fakeAccept => 'Nghe';

  @override
  String get fakeDecline => 'Từ chối';

  @override
  String get fakeEnd => 'Kết thúc';

  @override
  String get privacySos =>
      'Trợ giúp nhanh, chỉ khi bạn dùng: vị trí của bạn đến máy chủ TravelBuddy và người liên hệ an toàn nhận một e-mail có liên kết đến vị trí đó, cập nhật khi ứng dụng đang mở, đến thời điểm bạn chọn. Sau đó bị xóa.';
}
