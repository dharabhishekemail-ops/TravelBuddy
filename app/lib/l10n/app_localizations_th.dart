// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure =>
      'ไกด์ของคุณเป็นเพื่อนร่วมทางที่เป็น AI ไม่ใช่คนจริง';

  @override
  String get translationNotice =>
      'ภาษานี้แปลโดย AI และยังไม่ได้รับการตรวจโดยเจ้าของภาษา';

  @override
  String get navCompanion => 'ไกด์';

  @override
  String get navTrip => 'ทริป';

  @override
  String get navWallet => 'กระเป๋า';

  @override
  String get navHelp => 'ช่วยเหลือ';

  @override
  String get navMore => 'เพิ่มเติม';

  @override
  String get screenWelcome => 'ยินดีต้อนรับ';

  @override
  String get screenCompanion => 'ไกด์';

  @override
  String get screenTripAndMap => 'ทริปและแผนที่';

  @override
  String get screenInterpreter => 'ล่าม';

  @override
  String get screenWalletAndScan => 'กระเป๋าและสแกน';

  @override
  String get screenHelpAndReminders => 'ความช่วยเหลือและการเตือน';

  @override
  String get screenPassAndOffers => 'พาสและข้อเสนอ';

  @override
  String get screenSettings => 'การตั้งค่า';

  @override
  String get purposeCompanion =>
      'พูดคุย ให้แปล สแกน หรือขอความช่วยเหลือ ทริปปัจจุบันของคุณจะแสดงอยู่เสมอ';

  @override
  String get purposeTrip => 'แผนการเดินทาง เส้นทาง และสิ่งที่ต้องทำต่อไป';

  @override
  String get purposeInterpreter =>
      'คุยกับผู้คนในภาษาของเขา โดยแสดงคำพูดของทั้งสองฝ่ายบนหน้าจอ';

  @override
  String get purposeWallet =>
      'ตั๋วและพาสเก็บไว้ในรูปแบบต้นฉบับ ใช้ได้แม้ออฟไลน์';

  @override
  String get purposeHelp =>
      'เบอร์ฉุกเฉินและความช่วยเหลือที่ใช้ได้โดยไม่ต้องมีอินเทอร์เน็ตหรือพาส';

  @override
  String get purposePass =>
      'พาสทริปของคุณ ปริมาณที่ใช้ไป และข้อเสนอหากคุณต้องการดู';

  @override
  String get comingLater => 'ส่วนนี้จะมาในเวอร์ชันทดสอบถัดไป';

  @override
  String get helpFindNumbers => 'เบอร์ฉุกเฉินของทุกประเทศ';

  @override
  String get coverageTitle => 'ที่ที่ TravelBuddy ช่วยคุณได้';

  @override
  String get coverageSubtitle => 'ทุกประเทศและดินแดน พร้อมสถานะการรองรับ';

  @override
  String get coverageSearchHint => 'ค้นหาประเทศหรือดินแดน';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString ประเทศและดินแดน $languagesString ภาษา ข้อมูล ณ $date';
  }

  @override
  String get coverageLoadError => 'อ่านข้อมูลการรองรับไม่ได้';

  @override
  String get layerAvailable => 'ใช้ได้ ยังไม่ได้ตรวจ';

  @override
  String get layerReviewed => 'ตรวจโดยผู้พูดภาษาท้องถิ่นแล้ว';

  @override
  String get layerVerified => 'ยืนยันแล้วจากการเดินทางจริง';

  @override
  String get chipAvailable => 'ใช้ได้';

  @override
  String get chipReviewed => 'ตรวจแล้ว';

  @override
  String get chipVerified => 'ยืนยันแล้ว';

  @override
  String get layerAvailableExplain =>
      'ที่นี่แอปทำงานด้วยข้อมูลสาธารณะและ AI ยังไม่มีใครตรวจสอบสำหรับสถานที่นี้';

  @override
  String get layerReviewedExplain =>
      'ผู้พูดภาษาท้องถิ่นได้ตรวจข้อมูลเหตุฉุกเฉิน การซื้อ และความปลอดภัยแล้ว';

  @override
  String get layerVerifiedExplain =>
      'นักเดินทางจริงได้ใช้ TravelBuddy ที่นี่ และขั้นตอนหลักทำงานได้ดี';

  @override
  String get fieldRegion => 'ภูมิภาค';

  @override
  String get fieldCapital => 'เมืองหลวง';

  @override
  String get fieldCallingCode => 'รหัสโทรศัพท์';

  @override
  String get fieldCurrency => 'สกุลเงิน';

  @override
  String get fieldLanguages => 'ภาษาราชการ';

  @override
  String get fieldTimeZones => 'เขตเวลา';

  @override
  String get emergencyTitle => 'เบอร์ฉุกเฉิน';

  @override
  String get emergencyAllServices => 'ทุกบริการ';

  @override
  String get emergencyPolice => 'ตำรวจ';

  @override
  String get emergencyAmbulance => 'รถพยาบาล';

  @override
  String get emergencyFire => 'ดับเพลิง';

  @override
  String get emergencyNotes => 'หมายเหตุ';

  @override
  String get emergencyUnknown =>
      'ไม่ทราบสำหรับดินแดนนี้ โปรดสอบถามในพื้นที่หรือกับผู้ให้บริการก่อนที่จะต้องใช้';

  @override
  String get emergencyReviewed => 'ตรวจสอบกับแหล่งข้อมูลทางการแล้ว';

  @override
  String emergencyUnreviewed(String date) {
    return 'นำมาจากแหล่งข้อมูลสาธารณะเมื่อ $date ยังไม่ได้ตรวจโดยผู้พูดภาษาท้องถิ่น';
  }

  @override
  String emergencyCall(String number) {
    return 'โทร $number';
  }

  @override
  String get availabilityTitle => 'การให้บริการ';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'เส้นทางขนส่งสาธารณะ';

  @override
  String get valueUnknown => 'ไม่ทราบ';

  @override
  String get valueYes => 'ใช่';

  @override
  String get valueNo => 'ไม่';

  @override
  String get valueNone => 'ไม่มี';

  @override
  String get valuePartial => 'บางส่วน';

  @override
  String get valueLimited => 'จำกัด';

  @override
  String get settingsLanguage => 'ภาษาของแอป';

  @override
  String get settingsLanguageSystem => 'เหมือนโทรศัพท์';

  @override
  String get settingsTheme => 'ลักษณะที่ปรากฏ';

  @override
  String get themeSystem => 'เหมือนโทรศัพท์';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeDark => 'มืด';

  @override
  String get settingsTextSize => 'ขนาดตัวอักษร';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'ลดการเคลื่อนไหว';

  @override
  String get settingsReduceMotionHint =>
      'ภาพเคลื่อนไหวน้อยลง ใบหน้าของไกด์จะนิ่ง';

  @override
  String get settingsAbout => 'เกี่ยวกับแอปและแหล่งข้อมูล';

  @override
  String aboutVersion(String version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String get aboutData =>
      'ข้อมูลประเทศดัดแปลงจาก mledoze/countries (Open Database License) เบอร์ฉุกเฉินดัดแปลงจาก Wikipedia (CC BY-SA 4.0) เขตเวลาจาก IANA Time Zone Database';

  @override
  String get aboutLicences => 'สัญญาอนุญาตโอเพนซอร์ส';
}
