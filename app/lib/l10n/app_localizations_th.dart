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

  @override
  String get welcomeHeadline => 'เพื่อนท้องถิ่นของคุณ ไม่ว่าจะเดินทางไปที่ไหน';

  @override
  String get welcomeStart => 'เริ่มทริป';

  @override
  String get welcomeLater => 'ดูรอบ ๆ ก่อน';

  @override
  String get tripEmptyTitle => 'ยังไม่มีทริป';

  @override
  String get tripEmptyBody =>
      'บอก TravelBuddy ว่าคุณจะไปที่ไหน ไม่จำเป็นต้องใช้ตำแหน่งของคุณ';

  @override
  String get tripNew => 'ทริปใหม่';

  @override
  String get tripEdit => 'แก้ไขทริป';

  @override
  String get tripDestination => 'จุดหมาย';

  @override
  String get tripDestinationPick => 'เลือกประเทศหรือดินแดน';

  @override
  String get tripPlace => 'สถานที่แรกที่คุณจะไป';

  @override
  String get tripPlaceHint => 'เมือง ย่าน หรือที่อยู่ เช่น อาซากุสะ';

  @override
  String get tripDates => 'วันเดินทาง';

  @override
  String get tripDatesNotSet => 'ยังไม่ได้กำหนดวัน';

  @override
  String tripDatesRange(String start, String end) {
    return '$start ถึง $end';
  }

  @override
  String get tripChooseDates => 'เลือกวัน';

  @override
  String get tripClearDates => 'ล้างวัน';

  @override
  String get tripTravelers => 'ใครเดินทางบ้าง';

  @override
  String get tripReplyLanguage => 'ไกด์พูดกับคุณเป็นภาษา';

  @override
  String get tripLocalLanguage => 'แปลกับคนท้องถิ่นเป็นภาษา';

  @override
  String get languageSameAsApp => 'เหมือนแอป';

  @override
  String get tripSave => 'บันทึกทริป';

  @override
  String get tripDelete => 'ลบทริป';

  @override
  String tripDeleteConfirm(String title) {
    return 'ลบ $title ใช่ไหม ข้อมูลผู้เดินทางยังคงอยู่';
  }

  @override
  String get actionCancel => 'ยกเลิก';

  @override
  String get actionDelete => 'ลบ';

  @override
  String get actionSave => 'บันทึก';

  @override
  String get tripActive => 'ทริปปัจจุบัน';

  @override
  String get tripMakeActive => 'ตั้งเป็นทริปปัจจุบัน';

  @override
  String get tripOtherTrips => 'ทริปอื่น';

  @override
  String get tripNeedsDestination => 'เลือกจุดหมายก่อน';

  @override
  String tripOverlapWarning(String title) {
    return 'วันเหล่านี้ซ้อนกับ $title โปรดตรวจว่าเปิดทริปถูกต้อง';
  }

  @override
  String get tripDataRecovered =>
      'ไม่สามารถอ่านทริปที่บันทึกไว้บางรายการได้ และได้แยกเก็บไว้ในโทรศัพท์เครื่องนี้ ตรวจสอบทริปของคุณและเพิ่มทริปที่ขาดหายไป';

  @override
  String get travelerAdd => 'เพิ่มผู้เดินทาง';

  @override
  String get travelerName => 'ชื่อ';

  @override
  String get travelerLabel => 'ป้ายกำกับ (ไม่บังคับ)';

  @override
  String get travelerLabelHint => 'เช่น แม่ หรือนามสกุล';

  @override
  String travelerDuplicate(String name) {
    return 'มีคนชื่อ $name บันทึกไว้แล้ว เพิ่มป้ายกำกับเพื่อไม่ให้ตั๋วสับสนกัน';
  }

  @override
  String get travelerStepFree => 'ต้องการเส้นทางที่ไม่มีบันได';

  @override
  String get travelerYou => 'คุณ';

  @override
  String companionActiveTrip(String title) {
    return 'ทริปปัจจุบัน: $title';
  }

  @override
  String get companionNoTrip =>
      'ไม่มีทริปปัจจุบัน เลือกหรือเริ่มทริปในแท็บทริป';

  @override
  String get factLive => 'เรียลไทม์';

  @override
  String get factScheduled => 'ตามตาราง';

  @override
  String get factCached => 'ค่าล่าสุดที่ทราบ';

  @override
  String get factEstimated => 'ประมาณการ';

  @override
  String get factUnknown => 'ไม่ทราบ';

  @override
  String factCheckedAt(String time) {
    return 'ตรวจเมื่อ $time';
  }

  @override
  String factSource(String name) {
    return 'แหล่งที่มา: $name';
  }

  @override
  String get factLiveUnavailable => 'ไม่มีสถานะเรียลไทม์';

  @override
  String get medTitle => 'การเตือนกินยา';

  @override
  String get medSubtitle => 'ตามตารางของคุณเอง เตือนตรงเวลา แม้ออฟไลน์';

  @override
  String get medNotAdvice =>
      'การเตือนเป็นไปตามตารางที่คุณป้อน TravelBuddy ไม่ให้คำแนะนำทางการแพทย์ โปรดปรึกษาแพทย์หรือเภสัชกรก่อนเปลี่ยนตาราง';

  @override
  String get medAdd => 'เพิ่มการเตือนกินยา';

  @override
  String get medEmpty => 'ยังไม่มีการเตือนกินยา';

  @override
  String get medLabel => 'ชื่อยา ตรงตามที่เขียนบนกล่อง';

  @override
  String get medInstructions => 'คำแนะนำจากแพทย์หรือเภสัชกร';

  @override
  String get medInstructionsHint =>
      'บันทึกตรงตามที่คุณพิมพ์ แอปไม่เปลี่ยนแปลงเลย';

  @override
  String get medTimes => 'เวลา';

  @override
  String get medAddTime => 'เพิ่มเวลา';

  @override
  String get medZone => 'เขตเวลาของเวลาเหล่านี้';

  @override
  String get medZoneInvalid => 'เลือกเขตเวลาจากรายการ';

  @override
  String get medUsePhoneZone => 'ใช้เขตเวลาของโทรศัพท์นี้';

  @override
  String get medNeedTime => 'เพิ่มอย่างน้อยหนึ่งเวลา';

  @override
  String get medNeedLabel => 'ป้อนชื่อยา';

  @override
  String medSimilar(String label) {
    return 'ชื่อนี้คล้ายกับ $label ที่บันทึกไว้แล้ว โปรดตรวจทั้งสองก่อนยืนยัน';
  }

  @override
  String get medReplacement => 'ใช้ตารางอื่นระหว่างการเดินทาง';

  @override
  String get medReplacementHint =>
      'เฉพาะเมื่อแพทย์หรือเภสัชกรให้ตารางสำหรับการเดินทางครั้งนี้';

  @override
  String get medReview => 'ตรวจและยืนยัน';

  @override
  String get medReviewIntro =>
      'อ่านทวนอย่างละเอียด การเตือนจะเริ่มหลังจากคุณยืนยันเท่านั้น';

  @override
  String get medConfirm => 'ยืนยันและเปิดการเตือน';

  @override
  String get medChange => 'แก้ไข';

  @override
  String get medDraft => 'ยังไม่ยืนยัน: ไม่มีการเตือน';

  @override
  String get medOn => 'เปิดการเตือนแล้ว';

  @override
  String get medTripScheduleActive => 'กำลังใช้ตารางการเดินทาง';

  @override
  String get medToday => '24 ชั่วโมงที่ผ่านมาและข้างหน้า';

  @override
  String medPreview(String time, String place) {
    return 'คือเวลา $time ที่ $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'คือเวลา $time ของวันถัดไปที่ $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'คือเวลา $time ของวันก่อนหน้าที่ $place';
  }

  @override
  String get medStatusUpcoming => 'กำลังจะถึง';

  @override
  String get medStatusDue => 'ถึงเวลาแล้ว';

  @override
  String get medStatusSnoozed => 'เลื่อนเตือน';

  @override
  String get medStatusTaken => 'กินแล้ว';

  @override
  String get medStatusDismissed => 'ปิดแล้ว ไม่ได้บันทึกว่ากินแล้ว';

  @override
  String get medStatusMissed =>
      'พลาดไป โปรดตรวจแผนของคุณหรือปรึกษาผู้เชี่ยวชาญก่อนกินยาที่ล่าช้า';

  @override
  String get medTaken => 'กินแล้ว';

  @override
  String get medSnooze => 'เตือนอีกใน 10 นาที';

  @override
  String get medDismiss => 'ปิด';

  @override
  String get medShowNames => 'แสดงชื่อยาในการแจ้งเตือน';

  @override
  String get medShowNamesHint =>
      'เมื่อปิด หน้าจอล็อกจะแสดงเพียงว่าถึงเวลากิจวัตรของคุณ';

  @override
  String get medClockChange => 'เลื่อนเพราะการปรับเวลา';

  @override
  String get medDelete => 'ลบการเตือน';

  @override
  String medDeleteConfirm(String label) {
    return 'ลบ $label และประวัติใช่ไหม';
  }

  @override
  String get notifGenericTitle => 'การเตือนกิจวัตร';

  @override
  String get notifGenericBody => 'ถึงเวลากิจวัตรของคุณแล้ว';

  @override
  String notifNamedTitle(String label) {
    return 'ถึงเวลา $label';
  }

  @override
  String get medDeliveryOff =>
      'การแจ้งเตือนของ TravelBuddy ปิดอยู่ การเตือนจึงแสดงเฉพาะในแอปนี้ คุณอนุญาตได้ในการตั้งค่าโทรศัพท์';

  @override
  String get medDeliveryLate =>
      'โทรศัพท์เครื่องนี้อาจส่งการเตือนช้าไปไม่กี่นาที โปรดอนุญาตการปลุกและการเตือนให้ TravelBuddy ในการตั้งค่าโทรศัพท์เพื่อให้ตรงเวลา';

  @override
  String get medDeliveryNotAsked =>
      'เมื่อคุณยืนยันแผน แอปจะขออนุญาตส่งการแจ้งเตือน';

  @override
  String get medRecovered =>
      'อ่านการเตือนกินยาที่บันทึกไว้บางรายการไม่ได้ จึงแยกเก็บไว้ในโทรศัพท์เครื่องนี้ โปรดตรวจรายการและเพิ่มรายการที่ขาด';

  @override
  String get medNextDoses => 'มื้อยาถัดไปหลังยืนยัน';

  @override
  String medLastTaken(String when) {
    return 'บันทึกว่ากินแล้วครั้งล่าสุด: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'คุณบันทึกว่ากินยาแล้วเมื่อ $when โปรดตรวจแผนของแพทย์หรือเภสัชกรก่อนกินยามื้อแรกของตารางนี้';
  }

  @override
  String medScheduledUntil(String date) {
    return 'ตั้งการเตือนในโทรศัพท์ไว้ถึง $date เปิด TravelBuddy ก่อนวันนั้นเพื่อตั้งการเตือนชุดถัดไป';
  }

  @override
  String get medConfirmedInAppOnly => 'ยืนยันแล้ว: การเตือนจะแสดงในแอปเท่านั้น';

  @override
  String get setAsideDelete => 'ลบสำเนาที่แยกเก็บไว้';

  @override
  String get saveFailed => 'บันทึกไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get childCardLost => 'หนูหลงทาง ช่วยหนูด้วย';

  @override
  String childCardName(String name) {
    return 'หนูชื่อ $name';
  }

  @override
  String childCardAge(String age) {
    return 'อายุ: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'อาการแพ้และข้อมูลทางการแพทย์: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'กรุณาโทรหาพ่อแม่ของหนู: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'เราพักที่: $stay';
  }

  @override
  String get childCardsTitle => 'บัตรเด็ก';

  @override
  String get childCardsSubtitle =>
      'บัตรภาษาท้องถิ่นสำหรับเด็กหลงทาง ใช้ได้แบบออฟไลน์';

  @override
  String get childCardAdd => 'เพิ่มเด็ก';

  @override
  String get childCardEditTitle => 'บัตรเด็ก';

  @override
  String get childCardFieldName => 'ชื่อเด็ก';

  @override
  String get childCardFieldAge => 'อายุ (ไม่บังคับ)';

  @override
  String get childCardFieldNotes => 'อาการแพ้และข้อมูลทางการแพทย์ (ไม่บังคับ)';

  @override
  String get childCardFieldPhone => 'เบอร์โทรศัพท์ผู้ปกครอง';

  @override
  String get childCardFieldStay => 'ที่พักของคุณ (ไม่บังคับ)';

  @override
  String get childCardPhotoTake => 'ถ่ายรูป';

  @override
  String get childCardPhotoChoose => 'เลือกรูป';

  @override
  String get childCardPhotoRemove => 'ลบรูป';

  @override
  String get childCardShare => 'แชร์หรือพิมพ์';

  @override
  String get childCardNoTrip =>
      'เลือกทริปที่ใช้งานอยู่เพื่อแสดงบัตรนี้เป็นภาษาท้องถิ่นด้วย';

  @override
  String childCardNoLocal(String language) {
    return 'บัตรนี้ยังไม่มีภาษา$language จึงแสดงเป็นภาษาอังกฤษ';
  }

  @override
  String get childCardNeedName => 'ใส่ชื่อเด็ก';

  @override
  String get childCardNeedPhone => 'ใส่เบอร์โทรศัพท์ที่โทรหาได้';

  @override
  String get childCardAgeInvalid => 'ใส่อายุตั้งแต่ 0 ถึง 17 ปี';

  @override
  String childCardDeleteConfirm(String name) {
    return 'ลบบัตรของ $name ใช่ไหม รูปจะถูกลบด้วย';
  }

  @override
  String get childCardPrivacy =>
      'เก็บไว้ในโทรศัพท์เครื่องนี้ TravelBuddy จะไม่ส่งไปที่ใดเว้นแต่คุณจะแชร์ แต่การสำรองข้อมูลของโทรศัพท์อาจรวมไว้ด้วย';

  @override
  String get childCardEmpty => 'ยังไม่มีบัตรเด็ก';

  @override
  String get childCardEdit => 'แก้ไขบัตร';

  @override
  String get childCardRecovered =>
      'ไม่สามารถอ่านบัตรเด็กที่บันทึกไว้บางใบได้ และได้แยกเก็บไว้ในโทรศัพท์เครื่องนี้ ตรวจสอบรายการและเพิ่มบัตรที่ขาดหายไป';

  @override
  String get childCardShareFailed => 'แชร์บัตรไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get childCardNoLocalKnown =>
      'ไม่ทราบภาษาท้องถิ่นของจุดหมายนี้ จึงแสดงบัตรเป็นภาษาอังกฤษ';

  @override
  String get navToday => 'วันนี้';

  @override
  String get navTrips => 'ทริป';

  @override
  String navTalk(String name) {
    return 'พบกับ$name';
  }

  @override
  String get aiGuideLabel => 'ไกด์ AI';

  @override
  String get todayNoTrip => 'เราจะไปไหนกันดี';

  @override
  String get todayStartTrip => 'เริ่มทริป';

  @override
  String get todaySeeTrip => 'ดูทริปของฉัน';

  @override
  String guideGreeting(String name) {
    return 'สวัสดีค่ะ! ฉันชื่อ$name ไกด์ AI ของคุณ ฉันจะช่วยคุณหาทาง คุยกับผู้คน และเดินทางอย่างปลอดภัยค่ะ';
  }

  @override
  String get guideHear => 'ฟังเสียงไกด์';

  @override
  String get guideStop => 'หยุด';

  @override
  String get guidePreviewNote =>
      'ตัวอย่าง: ใบหน้าไกด์ AI ของคุณกับเสียงของโทรศัพท์คุณเอง การสนทนาจะมาในภายหลัง';

  @override
  String get guideVoiceFallback =>
      'โทรศัพท์ของคุณยังไม่มีเสียงสำหรับภาษานี้ ไกด์จึงพูดภาษาอังกฤษ';

  @override
  String get todayPickTrip => 'เรากำลังอยู่ในทริปไหน';

  @override
  String get todayChooseTrip => 'เลือกทริป';

  @override
  String get guideNoVoice =>
      'โทรศัพท์เครื่องนี้ไม่มีเสียงพูดติดตั้งไว้ ไกด์จึงแสดงคำพูดเป็นคำบรรยายเท่านั้น';

  @override
  String get childCardDeleteWaiting =>
      'ยังบันทึกรูปภาพอยู่ จึงยังไม่ได้ลบบัตร ลองกดลบอีกครั้งในอีกสักครู่';

  @override
  String linaAndYou(String name) {
    return '$name กับคุณ';
  }

  @override
  String get linaAndYouHint =>
      'ชื่อของเธอ ชื่อที่เธอเรียกคุณ และสิ่งที่เธอจำได้';

  @override
  String get guideNotPerson => 'ไกด์ AI ของคุณ ไม่ใช่คนจริง';

  @override
  String get guideNameLabel => 'ชื่อของเธอ';

  @override
  String guideNameHint(String name) {
    return 'เว้นว่างไว้เพื่อใช้ชื่อ $name';
  }

  @override
  String get callMeLabel => 'ชื่อที่เธอเรียกคุณ';

  @override
  String get callMeNotSet => 'ยังไม่ได้ตั้ง';

  @override
  String get callMeHint =>
      'เก็บไว้ในโทรศัพท์เครื่องนี้ การสำรองข้อมูลของโทรศัพท์อาจรวมข้อมูลนี้ด้วย';

  @override
  String get toneLabel => 'วิธีพูดของเธอ';

  @override
  String get toneFriendly => 'เป็นกันเอง';

  @override
  String get toneProfessional => 'เป็นทางการ';

  @override
  String get tonePlayful => 'สนุกสนาน';

  @override
  String toneNote(String name) {
    return '$name จะใช้สิ่งนี้เมื่อเธอคุยกับคุณได้';
  }

  @override
  String memoriesTitle(String name) {
    return 'สิ่งที่ $name จำได้';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'เก็บไว้ในโทรศัพท์เครื่องนี้ การสำรองข้อมูลของโทรศัพท์เองอาจรวมไว้ด้วย ระหว่างที่คุณคุยกับ$name เธอจะอ่านเมื่อช่วยได้ และข้อมูลจะส่งไปยัง Gemini ของ Google พร้อมบทสนทนา ลบได้ทุกเมื่อ';
  }

  @override
  String get memoriesEmpty =>
      'ยังไม่มี เพิ่มสิ่งที่อยากให้เธอจำไว้ เช่น อาการแพ้หรืออาหารที่ชอบ';

  @override
  String get memoryAdd => 'เพิ่ม';

  @override
  String get memoryAddHint => 'ตัวอย่าง: ฉันแพ้ถั่ว';

  @override
  String get memoryForget => 'ลืมสิ่งนี้';

  @override
  String get memoriesForgetAll => 'ลืมทั้งหมด';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'ให้ $name ลืมทุกอย่างที่จำไว้ใช่ไหม ย้อนกลับไม่ได้';
  }

  @override
  String get memoryForgotten => 'ลืมแล้ว';

  @override
  String get actionUndo => 'เลิกทำ';

  @override
  String memoriesFull(String name) {
    return '$name จำได้สูงสุด 50 อย่าง ลบหนึ่งอย่างเพื่อเพิ่มอย่างใหม่';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'สวัสดีค่ะ คุณ$you! ฉันชื่อ$name ไกด์ AI ของคุณ ฉันจะช่วยคุณหาทาง คุยกับผู้คน และเดินทางอย่างปลอดภัยค่ะ';
  }

  @override
  String guideRecovered(String name) {
    return 'บางส่วนที่ $name จำไว้อ่านไม่ได้ จึงแยกเก็บไว้ในโทรศัพท์เครื่องนี้ ตรวจรายการและเพิ่มสิ่งที่ขาดไป';
  }

  @override
  String get undoChangedSince => 'มีการเปลี่ยนแปลงไปแล้ว จึงเลิกทำไม่ได้';

  @override
  String helpEmergencyIn(String country) {
    return 'เหตุฉุกเฉินใน$country';
  }

  @override
  String get helpNoTrip =>
      'เพิ่มทริปพร้อมจุดหมายปลายทาง แล้วเบอร์ฉุกเฉินของประเทศนั้นจะแสดงที่นี่ เบอร์ของทุกประเทศกดเพียงครั้งเดียวด้านล่าง';

  @override
  String get helpAllCountries => 'เบอร์ฉุกเฉินของทุกประเทศ';

  @override
  String get helpDialerNote =>
      'ปุ่มจะเปิดแอปโทรศัพท์พร้อมใส่เบอร์ไว้ให้ คุณกดโทรเอง ใช้งานได้แม้ออฟไลน์';

  @override
  String helpCannotCall(String number) {
    return 'อุปกรณ์นี้โทรออกไม่ได้ โทร $number จากโทรศัพท์';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'หรือ: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'ลองใบหน้าวิดีโอของ $name (ทดสอบ)';
  }

  @override
  String get faceTestTitle => 'ใบหน้าวิดีโอ (ทดสอบ)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'การทดสอบใบหน้าที่สมจริงซึ่งพูดด้วยเสียงสดของ $name ใช้อินเทอร์เน็ต และแต่ละครั้งนานไม่เกิน $minutes นาที';
  }

  @override
  String get faceTestStart => 'เริ่ม';

  @override
  String faceTestSayHello(String name) {
    return 'ขอให้ $name ทักทาย';
  }

  @override
  String get faceTestHelloPrompt =>
      'ช่วยทักทายฉันอย่างอบอุ่นในหนึ่งหรือสองประโยคสั้นๆ และบอกว่าคุณช่วยอะไรฉันได้บ้างในการเดินทาง';

  @override
  String get faceTestConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get faceTestEnded => 'สิ้นสุดแล้ว';

  @override
  String get faceTestUnavailable =>
      'ใบหน้าวิดีโอยังใช้ไม่ได้ในตอนนี้ โปรดลองอีกครั้งภายหลัง';

  @override
  String get faceTestLimit =>
      'ใช้ใบหน้าวิดีโอของวันนี้ครบแล้ว โปรดลองอีกครั้งพรุ่งนี้';

  @override
  String get faceTestOffline =>
      'ไม่มีการเชื่อมต่อ ตรวจสอบอินเทอร์เน็ตแล้วลองอีกครั้ง';

  @override
  String guideVoiceNote(String name) {
    return 'เมื่อออนไลน์ $name จะพูดด้วยเสียง AI ที่เป็นธรรมชาติ ถ้าไม่ออนไลน์จะใช้เสียงของโทรศัพท์';
  }

  @override
  String convTalk(String name) {
    return 'คุยกับ $name';
  }

  @override
  String get convStart => 'เริ่มพูด';

  @override
  String get convEnd => 'จบการสนทนา';

  @override
  String get convConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get convListening => 'กำลังฟัง… พูดได้ทุกเมื่อ';

  @override
  String convSpeaking(String name) {
    return '$name กำลังพูด…';
  }

  @override
  String get convInterrupt => 'ขัดจังหวะ';

  @override
  String get convEnded => 'การสนทนาสิ้นสุดแล้ว';

  @override
  String convUnavailable(String name) {
    return 'ตอนนี้ยังคุยกับ $name ไม่ได้ โปรดลองอีกครั้งภายหลัง';
  }

  @override
  String get convLimit => 'ใช้การสนทนาของวันนี้ครบแล้ว โปรดลองอีกครั้งพรุ่งนี้';

  @override
  String convMicDenied(String name) {
    return 'ไมโครโฟนของ TravelBuddy ปิดอยู่ คุณพิมพ์ถึง $name แทนได้ หรืออนุญาตไมโครโฟนในการตั้งค่าโทรศัพท์';
  }

  @override
  String convTypeHint(String name) {
    return 'พิมพ์ถึง $name';
  }

  @override
  String get convSend => 'ส่ง';

  @override
  String get convYou => 'คุณ';

  @override
  String convPrivacy(String name) {
    return '$name เป็น AI สิ่งที่คุณพูดจะส่งไปยัง Gemini ของ Google เพื่อหาคำตอบ เซิร์ฟเวอร์ของ TravelBuddy ไม่ได้รับข้อมูลนั้น';
  }

  @override
  String get walletIntro =>
      'ตั๋ว บัตรผ่าน และการจอง เก็บไว้ในโทรศัพท์เครื่องนี้ เปิดได้โดยไม่ต้องใช้อินเทอร์เน็ต';

  @override
  String get walletAdd => 'เพิ่มตั๋วหรือบัตรผ่าน';

  @override
  String get walletEmpty =>
      'ยังไม่มีอะไร เพิ่มรูปตั๋ว บัตรผ่าน หรือการจองเพื่อพกติดตัว';

  @override
  String get walletSectionReady => 'พร้อมใช้';

  @override
  String get walletSectionUpcoming => 'กำลังจะถึง';

  @override
  String get walletSectionPast => 'ใช้แล้วหรือหมดอายุ';

  @override
  String get walletKindTicket => 'ตั๋ว';

  @override
  String get walletKindPass => 'บัตรผ่าน';

  @override
  String get walletKindBooking => 'การจอง';

  @override
  String get walletKindDocument => 'เอกสาร';

  @override
  String get walletStatusValid => 'ใช้ได้';

  @override
  String get walletStatusUpcoming => 'ยังใช้ไม่ได้';

  @override
  String get walletStatusExpired => 'หมดอายุ';

  @override
  String get walletStatusUsed => 'ใช้แล้ว';

  @override
  String walletExpiredBanner(String date) {
    return 'หมดอายุเมื่อ $date ใช้ไม่ได้แล้ว';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'ใช้ได้ตั้งแต่ $date';
  }

  @override
  String get walletUsedBanner => 'คุณทำเครื่องหมายว่าใช้แล้ว';

  @override
  String get walletMarkUsed => 'ทำเครื่องหมายว่าใช้แล้ว';

  @override
  String get walletMarkNotUsed => 'ทำเครื่องหมายว่ายังไม่ใช้';

  @override
  String get walletEdit => 'แก้ไข';

  @override
  String get walletEditTitle => 'ตั๋วหรือบัตรผ่าน';

  @override
  String get walletFieldKind => 'ประเภท';

  @override
  String get walletFieldTitle => 'ชื่อ';

  @override
  String get walletFieldTitleHint => 'เช่น รถไฟโตเกียวไปเกียวโต';

  @override
  String get walletFieldHolder => 'สำหรับใคร';

  @override
  String get walletFieldHolderHint => 'เว้นว่างไว้ถ้าเป็นของคุณ';

  @override
  String get walletFieldNotes => 'รหัสการจอง ที่นั่ง หมายเหตุ';

  @override
  String get walletDates => 'วันที่ใช้ได้';

  @override
  String get walletDatesNone => 'ไม่ได้กำหนดวันที่';

  @override
  String get walletDatesChoose => 'เลือกวันที่';

  @override
  String get walletDatesClear => 'ล้างวันที่';

  @override
  String get walletNeedTitle => 'ตั้งชื่อ';

  @override
  String get walletPrivacy =>
      'เก็บไว้ในโทรศัพท์เครื่องนี้เท่านั้น รูปจะถูกเก็บไว้ตามที่ถ่ายทุกประการ';

  @override
  String walletDeleteConfirm(String title) {
    return 'ลบ $title และรูปของมันไหม';
  }

  @override
  String get walletRecovered =>
      'อ่านรายการในกระเป๋าที่บันทึกไว้บางรายการไม่ได้ จึงแยกเก็บไว้ในโทรศัพท์เครื่องนี้ ตรวจรายการและเพิ่มรายการที่ขาดไป';

  @override
  String get walletNoPhoto => 'ไม่มีรูป';

  @override
  String get walletPhotoHint =>
      'ใช้สองนิ้วถ่างเพื่อขยาย ถ้าเครื่องสแกนอ่านไม่ได้ ให้เพิ่มความสว่างหน้าจอ';

  @override
  String get walletDeleteWaiting =>
      'ยังบันทึกรูปอยู่ จึงยังไม่ได้ลบรายการ ลองลบอีกครั้งในอีกสักครู่';

  @override
  String walletForHolder(String name) {
    return 'สำหรับ $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'ตั้งแต่ $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'ถึง $date';
  }

  @override
  String interpIntro(String name) {
    return 'พูดสลับกัน ทีละประโยค $name จะพูดแต่ละประโยคเป็นอีกภาษาหนึ่ง ทั้งออกเสียงและแสดงบนหน้าจอ';
  }

  @override
  String get interpYouSpeak => 'คุณพูด';

  @override
  String get interpTheySpeak => 'อีกฝ่ายพูด';

  @override
  String get interpChoose => 'เลือกภาษา';

  @override
  String get interpSwap => 'สลับภาษา';

  @override
  String get interpSame => 'เลือกสองภาษาที่ต่างกัน';

  @override
  String get interpStart => 'เริ่มแปล';

  @override
  String get interpHeard => 'ที่ได้ยิน';

  @override
  String get interpTranslation => 'คำแปล';

  @override
  String get interpTypeHint => 'พิมพ์เพื่อแปล';

  @override
  String interpPrivacy(String name) {
    return '$name เป็น AI และอาจผิดพลาดได้ ในเรื่องการแพทย์ กฎหมาย หรือความปลอดภัย โปรดยืนยันกับผู้เชี่ยวชาญ สิ่งที่พูดจะถูกส่งไปยัง Gemini ของ Google เพื่อแปล เซิร์ฟเวอร์ของ TravelBuddy ไม่ได้รับข้อมูลนั้น';
  }

  @override
  String get tripFindFlights => 'ค้นหาเที่ยวบิน';

  @override
  String get tripFindStays => 'ค้นหาที่พัก';

  @override
  String get tripHandoffNote =>
      'เปิดเว็บไซต์ของผู้ให้บริการเอง ราคา การจอง และการชำระเงินเป็นของผู้ให้บริการ TravelBuddy ไม่ได้เป็นส่วนหนึ่งของการจอง';

  @override
  String get tripHandoffFailed => 'เปิดเว็บไซต์ไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get budgetTitle => 'งบประมาณการเดินทาง';

  @override
  String get budgetOpen => 'งบประมาณ';

  @override
  String budgetCardTotal(String amount) {
    return 'งบประมาณ: $amount';
  }

  @override
  String get budgetCardNoDates => 'ตั้งงบแล้ว: เพิ่มวันที่เพื่อดูยอดรวม';

  @override
  String get budgetIntro =>
      'ประมาณการของคุณเองในสกุลเงินเดียว TravelBuddy รวมให้อย่างแม่นยำ ราคาบนเว็บไซต์จองอาจแตกต่างกัน';

  @override
  String get budgetCurrency => 'สกุลเงิน';

  @override
  String get budgetFlights => 'ตั๋วเครื่องบิน ต่อคน';

  @override
  String get budgetStay => 'ที่พัก ต่อคืน';

  @override
  String get budgetTransport => 'การเดินทางในพื้นที่ ต่อคนต่อวัน';

  @override
  String get budgetFood => 'อาหาร ต่อคนต่อวัน';

  @override
  String get budgetActivities => 'กิจกรรมและบัตรเข้าชม รวม';

  @override
  String budgetMargin(int percent) {
    return 'เผื่อเหตุไม่คาดคิด: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คน',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คืน',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'ยอดรวมย่อย';

  @override
  String budgetMarginLine(int percent) {
    return 'เผื่อ $percent%';
  }

  @override
  String get budgetTotal => 'ยอดรวม';

  @override
  String get budgetNeedDates => 'เพิ่มวันที่เดินทางเพื่อนับจำนวนคืนและวัน';

  @override
  String get budgetRemove => 'ลบงบประมาณ';

  @override
  String get budgetBadAmount => 'ใช้จำนวนเต็มไม่เกิน 100,000,000';

  @override
  String get convTapToTalk => 'แตะเพื่อพูด';

  @override
  String get convTapToTalkHint =>
      'สำหรับที่ที่มีเสียงดัง: ไมโครโฟนจะบันทึกเฉพาะระหว่าง «พูด» และ «เสร็จ»';

  @override
  String get convSpeak => 'พูด';

  @override
  String get convDone => 'เสร็จ';

  @override
  String get convTapToSpeakStatus => 'แตะ «พูด» เมื่อคุณพร้อม';

  @override
  String get interpShowCard => 'แสดงเต็มหน้าจอ';

  @override
  String get privacyTitle => 'ข้อมูลและความเป็นส่วนตัวของคุณ';

  @override
  String get privacySubtitle =>
      'สิ่งที่อยู่ในโทรศัพท์นี้ สิ่งที่ออกไปภายนอก และการลบ';

  @override
  String get privacyOnPhone => 'เก็บไว้ในโทรศัพท์นี้เท่านั้น';

  @override
  String privacyMemories(String name) {
    return 'สิ่งที่ $name จำไว้';
  }

  @override
  String get privacyLeaves => 'สิ่งที่ออกจากโทรศัพท์ของคุณ เฉพาะเมื่อคุณใช้งาน';

  @override
  String privacyLina(String name) {
    return 'คุยกับ$nameและล่าม: สิ่งที่คุณพูดจะส่งไปยัง Gemini ของ Google เพื่อตอบหรือแปล พร้อมกับสิ่งที่$nameอ่านจากแอปเพื่อตอบคุณ เช่น ทริป ตั๋ว ยา หรือสิ่งที่เธอจำไว้ เซิร์ฟเวอร์ของ TravelBuddy ไม่ได้รับข้อมูลนี้';
  }

  @override
  String privacyFace(String name) {
    return 'ใบหน้าวิดีโอของ $name: มีเพียงเสียงของ $name เองที่ส่งไปยัง Simli เพื่อขยับใบหน้า เสียงของคุณไม่ได้ส่งไป';
  }

  @override
  String get privacyServer =>
      'เซิร์ฟเวอร์ของ TravelBuddy: รหัสการติดตั้งแบบสุ่มเพื่อนับการใช้งานรายวัน ไม่มีชื่อ ทริป หรือคำพูด';

  @override
  String get privacyBooking =>
      'ค้นหาเที่ยวบินและที่พัก: สิ่งที่คุณค้นหา (สถานที่ วันที่ จำนวนผู้เดินทาง) ผ่านเซิร์ฟเวอร์ของ TravelBuddy ไปยังผู้ให้บริการท่องเที่ยว Duffel ส่วนลิงก์จองจะส่งตรงไปยังเว็บไซต์นั้นเมื่อคุณแตะ เมื่อจองในแอป ชื่อ วันเกิด อีเมล และโทรศัพท์ของผู้เดินทางจะส่งไปทางเดียวกันถึง Duffel และสายการบินหรือโรงแรม เซิร์ฟเวอร์ของเราไม่เก็บข้อมูลเหล่านี้';

  @override
  String get privacyNoTracking => 'ไม่มีโฆษณา ไม่มีการติดตาม ไม่มีการวิเคราะห์';

  @override
  String get privacyPermissions => 'สิทธิ์';

  @override
  String get privacyPermissionsText =>
      'ไมโครโฟน กล้อง รูปภาพ และการแจ้งเตือน จะขอเมื่อจำเป็นครั้งแรก คุณเปลี่ยนได้ทุกเมื่อ';

  @override
  String get privacyOpenSettings => 'เปิดการตั้งค่าโทรศัพท์';

  @override
  String get privacyDelete => 'ลบทั้งหมด';

  @override
  String get privacyDeleteText =>
      'ลบทุกอย่างที่อยู่ใต้ «เก็บไว้ในโทรศัพท์นี้เท่านั้น» พร้อมรูป การแจ้งเตือน และสำเนาสำรอง การตั้งค่ายังคงอยู่';

  @override
  String get privacyDeleteConfirm =>
      'ลบทุกอย่างในโทรศัพท์นี้หรือไม่ ไม่สามารถย้อนกลับได้';

  @override
  String get privacyDeleted => 'ลบทั้งหมดแล้ว';

  @override
  String get rideTitle => 'บันทึกการเดินทาง';

  @override
  String get rideSubtitle =>
      'ก่อนขึ้นแท็กซี่หรือรถเรียกผ่านแอป: รูปรถและป้ายทะเบียน พร้อมแชร์';

  @override
  String get rideAdd => 'บันทึกการเดินทาง';

  @override
  String get rideEmpty =>
      'ยังไม่มีบันทึก ก่อนขึ้นรถ ให้ถ่ายรูปรถและจดป้ายทะเบียนไว้';

  @override
  String get ridePlate => 'ป้ายทะเบียน';

  @override
  String get rideCar => 'รถ: สี รุ่น บริษัท';

  @override
  String get rideDriver => 'ชื่อคนขับ ถ้ามีแสดง';

  @override
  String get rideNeedPlate => 'ใส่ป้ายทะเบียน';

  @override
  String get rideShare => 'แชร์ให้ใครสักคน';

  @override
  String rideShareText(String time, String plate) {
    return 'ขึ้นรถเวลา $time: ป้ายทะเบียน $plate';
  }

  @override
  String rideShareCar(String car) {
    return 'รถ: $car';
  }

  @override
  String rideShareDriver(String driver) {
    return 'คนขับ: $driver';
  }

  @override
  String rideKept(int days) {
    return 'เก็บไว้ในโทรศัพท์นี้ $days วัน แล้วลบทิ้ง แชร์เฉพาะเมื่อคุณแตะแชร์';
  }

  @override
  String get rideDeleteConfirm => 'ลบบันทึกการเดินทางนี้และรูปไหม';

  @override
  String get meetTitle => 'จุดนัดพบ';

  @override
  String get meetHint =>
      'ในที่ที่คนพลุกพล่าน เลือกจุดนัดพบไว้เผื่อพลัดหลงกัน บัตรเด็กทุกใบจะแสดงจุดนี้จนกว่าจะหมดเวลา';

  @override
  String get meetSet => 'ตั้งจุดนัดพบ';

  @override
  String get meetChange => 'เปลี่ยน';

  @override
  String get meetRemove => 'ลบ';

  @override
  String get meetPlace => 'นัดพบที่ไหน';

  @override
  String get meetPlaceHint => 'เช่น ใต้นาฬิกาใหญ่ในห้องโถงหลัก';

  @override
  String get meetNote => 'วิธีหา (ไม่บังคับ)';

  @override
  String get meetUntil => 'แสดงจนถึง';

  @override
  String get meetUntil2h => 'อีก 2 ชั่วโมง';

  @override
  String get meetUntil4h => 'อีก 4 ชั่วโมง';

  @override
  String get meetUntilToday => 'สิ้นวันนี้';

  @override
  String get meetUntilTomorrow => 'สิ้นวันพรุ่งนี้';

  @override
  String get meetNeedPlace => 'ระบุว่านัดพบที่ไหน';

  @override
  String meetActive(String time) {
    return 'จนถึง $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'จุดนัดพบ: $place';
  }

  @override
  String get costTitle => 'ค่าใช้จ่ายร่วม';

  @override
  String get costOpen => 'ค่าใช้จ่าย';

  @override
  String costCardTotal(String amount) {
    return 'ใช้ไป: $amount';
  }

  @override
  String get costIntro =>
      'ค่าใช้จ่ายของกลุ่ม หารเท่ากันระหว่างคนที่คุณเลือก TravelBuddy รวมให้อย่างแม่นยำและแสดงว่าใครต้องจ่ายใคร';

  @override
  String get costAdd => 'เพิ่มค่าใช้จ่าย';

  @override
  String get costEmpty => 'ยังไม่มีค่าใช้จ่าย';

  @override
  String get costTotal => 'รวมที่ใช้ไป';

  @override
  String costOfBudget(String amount) {
    return 'จากงบ $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'ชำระเป็น $currency';
  }

  @override
  String get costPeople => 'ใครจ่าย ใครค้าง';

  @override
  String costGetsBack(String amount) {
    return 'ได้คืน $amount';
  }

  @override
  String costOwes(String amount) {
    return 'ค้างจ่าย $amount';
  }

  @override
  String get costEven => 'เท่ากันแล้ว';

  @override
  String get costSettle => 'เพื่อเคลียร์';

  @override
  String costPays(String from, String to, String amount) {
    return '$from จ่ายให้ $to $amount';
  }

  @override
  String get costAllSettled => 'ทุกคนเท่ากันแล้ว';

  @override
  String get costEditTitle => 'ค่าใช้จ่าย';

  @override
  String get costWhat => 'จ่ายค่าอะไร';

  @override
  String get costAmount => 'จำนวนเงิน';

  @override
  String costRate(String from, String to) {
    return '1 $from เป็น $to';
  }

  @override
  String costRateNote(String date) {
    return 'อัตราที่คุณใส่เมื่อ $date';
  }

  @override
  String costRateNeeded(String currency) {
    return 'ใส่อัตราแลกเปลี่ยนของ $currency';
  }

  @override
  String get costPaidBy => 'จ่ายโดย';

  @override
  String get costSplit => 'หารกันโดย';

  @override
  String get costKind => 'ประเภท';

  @override
  String get costKindFlights => 'ตั๋วเครื่องบิน';

  @override
  String get costKindStay => 'ที่พัก';

  @override
  String get costKindTransport => 'การเดินทาง';

  @override
  String get costKindFood => 'อาหาร';

  @override
  String get costKindActivities => 'กิจกรรม';

  @override
  String get costKindOther => 'อื่น ๆ';

  @override
  String get costNeedTitle => 'ระบุว่าจ่ายค่าอะไร';

  @override
  String get costBadAmount => 'ใส่จำนวนเงิน เช่น 12.50';

  @override
  String get costNeedSplit => 'เลือกว่าใครหารด้วย';

  @override
  String get costDeleteConfirm => 'ลบค่าใช้จ่ายนี้ไหม';

  @override
  String get costGetsBackShort => 'ได้คืน';

  @override
  String get costOwesShort => 'ค้างจ่าย';

  @override
  String get helpMoreDetails => 'หมายเลขอื่น';

  @override
  String linaDidChange(String name) {
    return '$name เปลี่ยนสิ่งนี้แล้ว';
  }

  @override
  String get tripPlan => 'แผนการเดินทาง';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'วิธีเดินทาง';

  @override
  String planDay(int n) {
    return 'วันที่ $n';
  }

  @override
  String planNote(String name, String date) {
    return '$name ค้นหาเมื่อ $date สถานที่ เวลา และราคาอาจเปลี่ยนแปลง โปรดตรวจสอบก่อนจองหรือออกเดินทาง';
  }

  @override
  String get planSources => 'แหล่งที่มา';

  @override
  String get convSearchSuggestions => 'คำแนะนำการค้นหาจาก Google';

  @override
  String get planRemove => 'ลบแผน';

  @override
  String get hereTitle => 'ตำแหน่งของคุณ';

  @override
  String get hereSubtitle =>
      'สถานที่ของคุณและลิงก์แผนที่ ไว้ให้คนขับดูหรือแชร์';

  @override
  String hereWithin(int meters) {
    return 'คลาดเคลื่อนประมาณ $meters ม.';
  }

  @override
  String hereAt(String time) {
    return 'พบเมื่อ $time';
  }

  @override
  String get hereOpenMaps => 'เปิดในแผนที่';

  @override
  String get hereShare => 'แชร์';

  @override
  String get hereUpdate => 'ค้นหาอีกครั้ง';

  @override
  String get hereOff =>
      'บริการตำแหน่งในโทรศัพท์นี้ปิดอยู่ เปิดเพื่อดูว่าคุณอยู่ที่ไหน';

  @override
  String get hereDenied =>
      'TravelBuddy ใช้ตำแหน่งของคุณไม่ได้ คุณอนุญาตได้ในการตั้งค่าโทรศัพท์';

  @override
  String get hereFailed =>
      'หาตำแหน่งของคุณไม่พบ ลองอีกครั้ง ถ้าได้ให้อยู่ในที่โล่ง';

  @override
  String get hereOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get hereFinding => 'กำลังหาตำแหน่งของคุณ…';

  @override
  String privacyLocation(String name) {
    return 'ตำแหน่งของคุณ: เฉพาะเมื่อคุณหรือ$nameถาม จะส่งไปพร้อมคำถามให้ Gemini ของ Google และไม่เก็บไว้บนเซิร์ฟเวอร์';
  }

  @override
  String convShowLina(String name) {
    return 'ให้$nameดู';
  }

  @override
  String get convPhotoTake => 'ถ่ายรูป';

  @override
  String get convPhotoChoose => 'เลือกรูป';

  @override
  String get convPhotoPrompt =>
      'ดูรูปนี้แล้วบอกว่ามันหมายความว่าอะไรและฉันควรทำอย่างไร';

  @override
  String convPhotoShown(String name) {
    return '$nameกำลังดูรูปนี้';
  }

  @override
  String privacyCamera(String name) {
    return 'รูปที่ให้$nameดู: ส่งไปยัง Gemini ของ Google เฉพาะเมื่อคุณแตะให้ดู และไม่เก็บไว้';
  }

  @override
  String guideVideoFace(String name) {
    return 'ใบหน้าวิดีโอของ$name';
  }

  @override
  String get guideVideoFaceHint =>
      'ปิด: เสียงจะเริ่มเร็วขึ้นและลื่นไหลแม้สัญญาณอ่อน';

  @override
  String get dirTitle => 'เส้นทาง';

  @override
  String get dirFrom => 'จาก';

  @override
  String get dirTo => 'ไป';

  @override
  String get dirFromHere => 'ตำแหน่งของคุณตอนนี้';

  @override
  String get dirModeDriving => 'รถยนต์หรือแท็กซี่';

  @override
  String get dirModeWalking => 'เดิน';

  @override
  String get dirModeTransit => 'ขนส่งสาธารณะ';

  @override
  String get dirModeBicycling => 'จักรยาน';

  @override
  String get dirShare => 'แชร์เส้นทาง';

  @override
  String dirNote(String name) {
    return 'บันทึกของ$name';
  }

  @override
  String get dirMapsNote => 'แผนที่ การจราจร และเวลาจะเปิดในแอปแผนที่ของคุณ';

  @override
  String walletShareTip(String name) {
    return 'ตั๋วในอีเมลหรือไฟล์: แชร์ไปที่ TravelBuddy หรือให้$nameดูผ่านกล้อง';
  }

  @override
  String get dirMapByGoogle => 'เส้นทาง: Google';

  @override
  String dirMinutes(int n) {
    return '$n นาที';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h ชม. $m นาที';
  }

  @override
  String get placeDirections => 'เส้นทาง';

  @override
  String placePhotoBy(String author) {
    return 'ภาพ: $author';
  }

  @override
  String get placePhotosGoogle => 'ภาพและข้อมูลสถานที่จาก Google Maps';

  @override
  String privacyMaps(String name) {
    return 'สถานที่และเส้นทางที่ $name แสดง: ชื่อสถานที่หรือจุดต้นและปลายของเส้นทางส่งผ่านเซิร์ฟเวอร์ของเราไปยัง Google Maps และภาพกับแผนที่ของ Google โหลดจาก Google ไม่มีการเก็บข้อมูลใด ๆ';
  }

  @override
  String get extraTraffic => 'ตำรวจจราจร';

  @override
  String get extraTourist => 'ความช่วยเหลือนักท่องเที่ยว';

  @override
  String get extraNonEmergency => 'ตำรวจ ไม่ฉุกเฉิน';

  @override
  String get extraMunicipal => 'ตำรวจท้องที่';

  @override
  String get extraCoastGuard => 'หน่วยยามฝั่ง';

  @override
  String get extraSea => 'กู้ภัยทางทะเล';

  @override
  String get extraMountain => 'กู้ภัยบนภูเขา';

  @override
  String get extraSearchRescue => 'ค้นหาและกู้ภัย';

  @override
  String get extraCivil => 'ป้องกันภัยฝ่ายพลเรือน';

  @override
  String get extraGas => 'แก๊สรั่ว';

  @override
  String get extraElectricity => 'ไฟดับ';

  @override
  String get extraWater => 'เหตุฉุกเฉินน้ำประปา';

  @override
  String get extraPoison => 'ศูนย์พิษวิทยา';

  @override
  String get extraRoad => 'ช่วยเหลือบนถนน';

  @override
  String get extraChildren => 'สายด่วนเด็ก';

  @override
  String get extraCrisis => 'สายด่วนวิกฤต';

  @override
  String get extraViolence => 'ความรุนแรงในครอบครัว';

  @override
  String get extraDoctor => 'แพทย์ ไม่ฉุกเฉิน';

  @override
  String get extraForest => 'ไฟป่า';

  @override
  String get extraDeaf => 'ข้อความหรือ SMS สำหรับผู้พิการทางการได้ยิน';

  @override
  String get extraMobile => 'จากโทรศัพท์มือถือ';

  @override
  String get extraSourceEnglish => 'เพิ่มเติมจากแหล่งข้อมูล เป็นภาษาอังกฤษ';

  @override
  String talkLimitNext(String time) {
    return 'การสนทนาของวันนี้หมดแล้ว การสนทนาใหม่เริ่มเวลา $time';
  }

  @override
  String get talkLimitStill => 'ใช้ได้โดยไม่ต้องสนทนา แม้ออฟไลน์:';

  @override
  String get talkLimitHelp => 'หมายเลขฉุกเฉิน';

  @override
  String get talkLimitWallet => 'ตั๋วและเอกสารของคุณ';

  @override
  String get talkLimitToday => 'แผนของวันนี้';

  @override
  String convLeft(int count) {
    return 'การสนทนาที่เหลือวันนี้: $count';
  }

  @override
  String get extraAdvice => 'สายให้คำปรึกษาฉุกเฉิน';

  @override
  String helpDialKeypad(String number) {
    return 'คัดลอก $number แล้ว iPhone โทรเบอร์ที่มี # หรือ * ได้จากแป้นกดเท่านั้น: เปิดแอปโทรศัพท์ วาง แล้วโทร';
  }

  @override
  String get extraFreeCall => 'โทรฟรี';

  @override
  String get extraPaidCall => 'มีค่าโทร';

  @override
  String get photoCameraOff =>
      'กล้องถูกปิดสำหรับ TravelBuddy เลือกรูปแทน หรืออนุญาตกล้องในการตั้งค่าโทรศัพท์';

  @override
  String get photoLibraryOff =>
      'TravelBuddy ดูรูปของคุณไม่ได้ ถ่ายรูปแทน หรืออนุญาตการเข้าถึงรูปในการตั้งค่าโทรศัพท์';

  @override
  String get walletPhotoAdd => 'เพิ่มรูปภาพ';

  @override
  String get walletSectionDetails => 'รายละเอียด';

  @override
  String get medYourPlans => 'ยาของคุณ';

  @override
  String get flightsTitle => 'เที่ยวบิน';

  @override
  String get flightsFrom => 'จาก';

  @override
  String get flightsTo => 'ไป';

  @override
  String get flightsChoosePlace => 'เลือกสนามบินหรือเมือง';

  @override
  String get flightsPlaceHint => 'เมืองหรือสนามบิน';

  @override
  String get flightsPlaceNone => 'ไม่มีสนามบินหรือเมืองชื่อนี้';

  @override
  String get flightsSwap => 'สลับต้นทางและปลายทาง';

  @override
  String get flightsDates => 'วันที่';

  @override
  String get flightsDepart => 'ขาไป';

  @override
  String get flightsReturn => 'ขากลับ';

  @override
  String get flightsOneWay => 'เปลี่ยนเป็นเที่ยวเดียว';

  @override
  String get flightsAddReturn => 'เพิ่มเที่ยวบินขากลับ';

  @override
  String get flightsWho => 'ผู้เดินทาง';

  @override
  String get flightsAdults => 'ผู้ใหญ่';

  @override
  String flightsChildAge(int number) {
    return 'อายุของเด็กคนที่ $number';
  }

  @override
  String get flightsAddChild => 'เพิ่มเด็ก';

  @override
  String get flightsRemoveChild => 'ลบเด็กคนนี้';

  @override
  String get flightsCabin => 'ชั้นโดยสาร';

  @override
  String get flightsCabinEconomy => 'ชั้นประหยัด';

  @override
  String get flightsCabinPremium => 'ชั้นประหยัดพรีเมียม';

  @override
  String get flightsCabinBusiness => 'ชั้นธุรกิจ';

  @override
  String get flightsCabinFirst => 'ชั้นหนึ่ง';

  @override
  String get flightsNonstop => 'เฉพาะบินตรง';

  @override
  String get flightsSearch => 'ค้นหาเที่ยวบิน';

  @override
  String get flightsNeedPlaces => 'เลือกต้นทางและปลายทาง';

  @override
  String get flightsPaidToProvider =>
      'ค่าโดยสารมาจากสายการบินโดยตรง รวมภาษีและค่าธรรมเนียมแล้ว การชำระเงินส่งถึงสายการบินผ่านพันธมิตรการจองของเรา';

  @override
  String get flightsSearching => 'กำลังสอบถามค่าโดยสารจากสายการบิน…';

  @override
  String get flightsNone => 'ไม่มีเที่ยวบินที่ตรงกัน';

  @override
  String get flightsNoneHint =>
      'ลองวันอื่นหรือสนามบินใกล้เคียง หรืออนุญาตให้แวะพัก';

  @override
  String get flightsSortCheapest => 'ถูกที่สุด';

  @override
  String get flightsSortFastest => 'เร็วที่สุด';

  @override
  String get flightsSortEarliest => 'เร็วสุด';

  @override
  String get flightsNonstopLabel => 'บินตรง';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แวะพัก $count ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้เดินทาง $count คน',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กระเป๋าโหลด $count ใบ',
      zero: 'ไม่มีกระเป๋าโหลด',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กระเป๋าถือขึ้นเครื่อง $count ใบ',
      zero: 'ไม่มีกระเป๋าถือขึ้นเครื่อง',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'ขอคืนเงินได้';

  @override
  String get flightsNotRefundable => 'ขอคืนเงินไม่ได้';

  @override
  String get flightsTotalIncluded =>
      'รวมสำหรับทุกคน รวมภาษีและค่าธรรมเนียมแล้ว';

  @override
  String get flightsTestMode =>
      'โหมดทดสอบ: ค่าโดยสารตัวอย่างจากสายการบินทดสอบของผู้ให้บริการ ไม่มีการจองหรือเรียกเก็บเงินจริง';

  @override
  String get flightsOff =>
      'การค้นหาเที่ยวบินใน TravelBuddy ยังใช้ไม่ได้ในตอนนี้ Google Flights มีวันที่เหล่านี้พร้อมแล้ว';

  @override
  String get flightsLimit =>
      'คุณใช้การค้นหาเที่ยวบินของวันนี้ครบแล้ว ลองอีกครั้งพรุ่งนี้';

  @override
  String get flightsOffline =>
      'สายการบินไม่ตอบสนอง ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get flightsRetry => 'ลองอีกครั้ง';

  @override
  String get flightsOpenGoogle => 'เปิด Google Flights';

  @override
  String get flightsOfferGone =>
      'ค่าโดยสารนี้ไม่มีแล้ว ค้นหาอีกครั้งเพื่อดูราคาปัจจุบัน';

  @override
  String get flightsRefused => 'สายการบินไม่รับข้อมูลนี้ ตรวจสอบชื่อและวันเกิด';

  @override
  String get flightsUnconfirmed =>
      'ไม่ได้รับคำตอบจากสายการบิน ตรวจสอบอีเมลยืนยันก่อนลองอีกครั้ง';

  @override
  String get flightsBookingOff =>
      'การจองใน TravelBuddy จะเปิดเร็ว ๆ นี้ ระหว่างนี้จองค่าโดยสารนี้กับสายการบินหรือบน Google Flights';

  @override
  String get flightsSearchAgain => 'ค้นหาอีกครั้ง';

  @override
  String get flightsReview => 'ตรวจสอบและจอง';

  @override
  String get flightsTotalToPay => 'ยอดที่ต้องชำระ';

  @override
  String flightsTaxIncluded(String amount) {
    return 'รวมภาษีและค่าธรรมเนียม $amount';
  }

  @override
  String get flightsCheckingPrice => 'กำลังตรวจสอบค่าโดยสารกับสายการบิน…';

  @override
  String flightsPriceChecked(String time) {
    return 'ตรวจสอบค่าโดยสารกับสายการบินเมื่อ $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'ค่าโดยสารเปลี่ยนจาก $was เป็น $now ตรวจสอบก่อนจอง';
  }

  @override
  String get flightsOutbound => 'ขาไป';

  @override
  String flightsLayover(String time, String place) {
    return 'ต่อเครื่องที่$place $time';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'ให้บริการโดย $airline';
  }

  @override
  String get flightsRules => 'กระเป๋าและเงื่อนไข';

  @override
  String get flightsChanges => 'การเปลี่ยนแปลง';

  @override
  String get flightsRefunds => 'การคืนเงิน';

  @override
  String get flightsRuleYes => 'ทำได้';

  @override
  String flightsRuleFee(String amount) {
    return 'ทำได้ ค่าธรรมเนียม $amount';
  }

  @override
  String get flightsRuleNo => 'ทำไม่ได้';

  @override
  String get flightsRuleAsk => 'สอบถามสายการบิน';

  @override
  String flightsTraveler(int number) {
    return 'ผู้เดินทางคนที่ $number';
  }

  @override
  String get flightsAdult => 'ผู้ใหญ่';

  @override
  String get flightsChild => 'เด็ก';

  @override
  String get flightsNamesAsPassport => 'ชื่อตรงตามหนังสือเดินทางทุกตัวอักษร';

  @override
  String get flightsTitleField => 'คำนำหน้า';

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
  String get flightsGivenNames => 'ชื่อ';

  @override
  String get flightsFamilyName => 'นามสกุล';

  @override
  String get flightsBornOn => 'วันเกิด';

  @override
  String get flightsSex => 'เพศตามหนังสือเดินทาง';

  @override
  String get flightsFemale => 'หญิง';

  @override
  String get flightsMale => 'ชาย';

  @override
  String get flightsContact => 'ข้อมูลติดต่อสำหรับสายการบิน';

  @override
  String get flightsContactHint =>
      'สายการบินจะส่งการเปลี่ยนแปลงตารางบินและความล่าช้ามาที่นี่';

  @override
  String get flightsEmail => 'อีเมล';

  @override
  String get flightsPhone => 'หมายเลขมือถือพร้อมรหัสประเทศ';

  @override
  String get flightsAccept =>
      'ฉันตรวจสอบชื่อแล้ว และยอมรับเงื่อนไขการขนส่งของสายการบิน';

  @override
  String get flightsConditions => 'เงื่อนไขการขนส่งของสายการบิน';

  @override
  String get flightsMissing => 'กรอกข้อมูลผู้เดินทางทุกคนเพื่อจอง';

  @override
  String get flightsBadEmail => 'ใส่อีเมลที่ถูกต้อง';

  @override
  String get flightsBadPhone =>
      'ใส่หมายเลขมือถือโดยขึ้นต้นด้วย + และรหัสประเทศ';

  @override
  String get flightsAcceptFirst =>
      'ทำเครื่องหมายในช่องเพื่อยอมรับเงื่อนไขของสายการบิน';

  @override
  String flightsBook(String amount) {
    return 'จองในราคา $amount';
  }

  @override
  String get flightsBooking => 'กำลังจองกับสายการบิน…';

  @override
  String get flightsBooked => 'จองเรียบร้อยแล้ว';

  @override
  String get flightsReference => 'รหัสการจอง';

  @override
  String flightsReferenceHint(String airline) {
    return 'ใช้เช็กอินและจัดการการจองกับ $airline';
  }

  @override
  String get flightsCopy => 'คัดลอกรหัสการจอง';

  @override
  String get flightsCopied => 'คัดลอกรหัสการจองแล้ว';

  @override
  String get flightsTotalPaid => 'ยอดที่ชำระ';

  @override
  String get flightsSavedWallet => 'บันทึกไว้ใน Wallet พร้อมรหัสการจองแล้ว';

  @override
  String get flightsDone => 'เสร็จสิ้น';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'เที่ยวบิน $from ไป $to';
  }

  @override
  String get flightsTestBooking => 'การจองทดสอบ: ไม่ใช่ตั๋วจริง';

  @override
  String flightsHours(int h) {
    return '$h ชม.';
  }

  @override
  String get travelerChild => 'เด็กอายุต่ำกว่า 18 ปี';

  @override
  String get travelerChildAge => 'อายุวันนี้';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age ปี',
      zero: 'ไม่ถึง 1 ปี',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age ปี';
  }

  @override
  String get staysTitle => 'โรงแรม';

  @override
  String get staysWhere => 'ที่พัก';

  @override
  String get staysChoosePlace => 'เลือกเมืองหรือย่าน';

  @override
  String get staysSearch => 'ค้นหาโรงแรม';

  @override
  String get staysNeedPlace => 'เลือกที่ที่คุณอยากพัก';

  @override
  String get staysTooLong => 'เข้าพักได้สูงสุด 30 คืน';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คืน',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ห้อง',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'จำนวนห้อง';

  @override
  String get staysPaidToProvider =>
      'ราคามาจากโรงแรมโดยตรง สำหรับการเข้าพักทั้งหมด การชำระเงินส่งถึงโรงแรมผ่านพาร์ตเนอร์การจองของเรา';

  @override
  String get staysSearching => 'กำลังสอบถามราคาจากโรงแรม…';

  @override
  String get staysTestMode =>
      'โหมดทดสอบ: โรงแรมตัวอย่างจากระบบทดสอบของผู้ให้บริการ ไม่มีการจองหรือเรียกเก็บเงินจริง';

  @override
  String get staysSortRating => 'คะแนนดีที่สุด';

  @override
  String get staysNone =>
      'ไม่พบโรงแรมที่นี่ในวันที่นี้ ลองวันอื่นหรือย่านใกล้เคียง';

  @override
  String get staysOpenBookingCom => 'เปิด Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'รวม $nights คืน รวมภาษีแล้ว',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount ที่โรงแรม';
  }

  @override
  String staysStars(int count) {
    return 'โรงแรม $count ดาว';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รีวิว',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'เลือกห้อง';

  @override
  String staysCheckInAfter(String time) {
    return 'เช็กอินตั้งแต่ $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'เช็กเอาต์ภายใน $time';
  }

  @override
  String get staysNoRooms =>
      'ไม่มีห้องว่างในวันที่นี้ ลองวันอื่นหรือโรงแรมอื่น';

  @override
  String get staysRoom => 'ห้องพัก';

  @override
  String get staysLocalTimes => 'เวลาแสดงตามเขตเวลาของโทรศัพท์คุณ';

  @override
  String get staysRoomOnly => 'เฉพาะห้องพัก';

  @override
  String get staysBreakfast => 'รวมอาหารเช้า';

  @override
  String get staysHalfBoard => 'รวมอาหารเช้าและเย็น';

  @override
  String get staysFullBoard => 'รวมอาหารทุกมื้อ';

  @override
  String get staysAllInclusive => 'ออลอินคลูซีฟ';

  @override
  String staysFreeCancelUntil(String when) {
    return 'ยกเลิกฟรีถึง $when';
  }

  @override
  String get staysPartRefund => 'คืนเงินได้บางส่วน';

  @override
  String get staysNoRefund => 'คืนเงินไม่ได้';

  @override
  String get staysPayAtHotel => 'ชำระที่โรงแรม';

  @override
  String get staysChoose => 'เลือกห้องนี้';

  @override
  String get staysYourStay => 'การเข้าพักของคุณ';

  @override
  String get staysCancellation => 'การยกเลิก';

  @override
  String staysRefundBefore(String amount, String when) {
    return 'คืน $amount หากยกเลิกก่อน $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'บวก $amount ชำระที่โรงแรม (เช่น ภาษีเมือง)';
  }

  @override
  String get staysChecking => 'กำลังตรวจสอบราคากับโรงแรม…';

  @override
  String staysChecked(String time) {
    return 'ตรวจสอบราคากับโรงแรมเมื่อ $time';
  }

  @override
  String get staysBookingSoon =>
      'การจองใน TravelBuddy จะเปิดเร็ว ๆ นี้ ระหว่างนี้จองห้องนี้ใน Booking.com ได้ วันที่และผู้เข้าพักกรอกไว้ให้แล้ว';

  @override
  String get staysPayAtHotelNote =>
      'ราคานี้ชำระที่โรงแรม จึงต้องจองกับโรงแรม: Booking.com กรอกวันที่และผู้เข้าพักไว้ให้แล้ว';

  @override
  String get staysLeadGuest => 'ผู้เข้าพัก';

  @override
  String get staysLeadGuestHint =>
      'ห้องจะจองในชื่อนี้ โปรดนำบัตรที่ชื่อตรงกันมาเช็กอิน';

  @override
  String get staysRequests => 'คำขอถึงโรงแรม (ไม่บังคับ)';

  @override
  String get staysRequestsHint =>
      'เช่น ห้องเงียบ หรือมาถึงดึก ไม่ต้องใส่ข้อมูลสุขภาพ';

  @override
  String get staysAccept =>
      'ฉันตรวจสอบชื่อและวันที่แล้ว และยอมรับเงื่อนไขการยกเลิกของโรงแรม';

  @override
  String get staysAcceptFirst =>
      'ติ๊กช่องเพื่อยืนยันชื่อ วันที่ และเงื่อนไขการยกเลิก';

  @override
  String get staysOtherRooms => 'ห้องอื่น';

  @override
  String get staysBooking => 'กำลังจองกับโรงแรม…';

  @override
  String get staysReferenceHint => 'แสดงตอนเช็กอินและใช้จัดการการจองกับโรงแรม';

  @override
  String get staysTestBooking => 'การจองทดสอบ: ไม่ใช่การจองจริง';

  @override
  String get planNone => 'ทริปนี้ยังไม่มีแผน';

  @override
  String planNoneBody(String name) {
    return 'ขอให้ $name วางแผนให้ แผนของเธอพร้อมแหล่งที่มาจะแสดงที่นี่';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'คุณจ่ายให้ $to $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from จ่ายให้คุณ $amount';
  }

  @override
  String get hereTypeLabel => 'หรือพิมพ์ว่าคุณอยู่ที่ไหน';

  @override
  String get hereTypeHint => 'ถนน สถานี หรือจุดสังเกต พร้อมชื่อเมือง';

  @override
  String get hereTypeUse => 'ใช้สถานที่นี้';

  @override
  String hereTypedNote(String name) {
    return 'คุณพิมพ์สถานที่นี้เอง $name จะใช้จนกว่าจะอนุญาตตำแหน่งของโทรศัพท์';
  }

  @override
  String get hereTypeAgain => 'พิมพ์สถานที่อื่น';

  @override
  String get tripDraftRestored =>
      'คุณกำลังเพิ่มทริปนี้อยู่ตอนที่ TravelBuddy ปิดไป ข้อมูลที่กรอกไว้ยังอยู่ครบ';

  @override
  String get tripDraftStartOver => 'เริ่มใหม่';

  @override
  String get rideIdPhoto => 'บัตรประจำตัวคนขับ (ไม่บังคับ)';

  @override
  String get rideIdPhotoNote =>
      'ที่ที่คนขับแสดงบัตรประจำตัว การถ่ายรูปไว้ช่วยได้หากต้องตามหารถคันนี้';

  @override
  String get ridePlace => 'จุดที่ขึ้นรถ (ไม่บังคับ)';

  @override
  String rideSharePlace(String place) {
    return 'ขึ้นรถที่: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name รอให้คุณยืนยัน';
  }

  @override
  String get tapConfirm => 'ยืนยัน';

  @override
  String get tapNotNow => 'ไว้ทีหลัง';

  @override
  String get tapRemember => 'จำสิ่งนี้ไว้';

  @override
  String get tapForgetAll => 'ลืมทุกอย่างที่จำไว้';

  @override
  String get tapAddTraveler => 'เพิ่มผู้เดินทางในทริป';

  @override
  String get tapDeleteTrip => 'ลบทริปนี้';

  @override
  String get tapSaveWallet => 'บันทึกลงกระเป๋า';

  @override
  String get tapMarkUsed => 'ทำเครื่องหมายว่าใช้แล้ว';

  @override
  String get tapMarkNotUsed => 'ทำเครื่องหมายว่ายังไม่ใช้';

  @override
  String get tapDeleteWallet => 'ลบออกจากกระเป๋า';

  @override
  String get tapSaveChildCard => 'บันทึกบัตรเด็ก';

  @override
  String get tapDeleteChildCard => 'ลบบัตรเด็ก';

  @override
  String get tapConfirmMedicine => 'ยืนยันยาและเปิดการเตือน';

  @override
  String get tapDeleteMedicine => 'ลบยาและประวัติ';

  @override
  String get tapRecordDose => 'บันทึกการกินยา';

  @override
  String get tapMedicineNames => 'เปลี่ยนวิธีแสดงชื่อยาในการเตือน';

  @override
  String get tapSetting => 'เปลี่ยนการตั้งค่า';

  @override
  String get tapDeleteAll => 'ลบทุกอย่างในโทรศัพท์เครื่องนี้';

  @override
  String get tapDiscardSetAside => 'ลบสำเนาที่เก็บไว้หลังการกู้คืน';

  @override
  String get tapGoAhead => 'ดำเนินการต่อ';

  @override
  String get lostTitle => 'กระเป๋าสตางค์หรือบัตรหาย';

  @override
  String get lostSubtitle => 'ค่อย ๆ ทำทีละขั้น ตามลำดับ';

  @override
  String get lostIntro => 'ทำทีละขั้น แตะขั้นที่ทำเสร็จแล้ว';

  @override
  String get lostDanger => 'ตกอยู่ในอันตรายหรือบาดเจ็บ? โทรเบอร์ฉุกเฉินก่อน';

  @override
  String get lostEmergencyNumbers => 'เบอร์ฉุกเฉิน';

  @override
  String get lostFindPolice => 'สถานีตำรวจที่ใกล้ที่สุด';

  @override
  String get lostStepSearch =>
      'ตรวจกระเป๋าและกระเป๋ากางเกง แล้วนึกถึงที่ที่จ่ายเงินครั้งล่าสุด ถ้าเป็นร้านค้าหรือแท็กซี่ ให้โทรหาพวกเขา';

  @override
  String get lostStepBlock =>
      'อายัดบัตรตอนนี้เลย แม้กระเป๋าสตางค์อาจหาเจอ: ในแอปของธนาคาร หรือโทรตามเบอร์บนเว็บไซต์ของธนาคาร';

  @override
  String get lostStepPolice =>
      'แจ้งความที่สถานีตำรวจที่ใกล้ที่สุด และขอเลขที่ใบแจ้งความ: ธนาคารและบริษัทประกันจะถามหา';

  @override
  String get lostStepPassport =>
      'ถ้ามีหนังสือเดินทางหรือบัตรประจำตัวอยู่ด้วย ให้ติดต่อสถานทูตหรือสถานกงสุลของประเทศคุณเพื่อขอทำใหม่';

  @override
  String get lostStepWallet =>
      'ตั๋ว บัตรผ่าน และการจองในแท็บกระเป๋าของ TravelBuddy ยังอยู่ในโทรศัพท์เครื่องนี้';

  @override
  String get tapKeepsPhoto => 'รูปที่คุณแสดงจะถูกเก็บไว้เป็นต้นฉบับ';

  @override
  String get staysWho => 'ผู้เข้าพัก';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้เข้าพัก $count คน',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'กรอกชื่อผู้เข้าพักเพื่อจอง';

  @override
  String get privacyExport => 'ส่งออกข้อมูลของฉัน';

  @override
  String privacyExportText(String name) {
    return 'ไฟล์ที่มีทริป ผู้ร่วมเดินทาง กระเป๋า บัตรเด็ก การโดยสาร ยา และสิ่งที่$nameจำไว้ พร้อมรูปภาพ คุณเลือกเองว่าจะบันทึกหรือส่งไปที่ใด TravelBuddy ไม่ส่งไปที่ใดเลย';
  }

  @override
  String get privacyExportSubject => 'ข้อมูล TravelBuddy ของฉัน';

  @override
  String get privacyExportFailed => 'สร้างไฟล์ไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get familyTitle => 'สำหรับครอบครัว';

  @override
  String get familySubtitle => 'ห้องน้ำ ห้องเปลี่ยนผ้าอ้อม ห้องให้นมใกล้คุณ';

  @override
  String get familyIntro =>
      'แต่ละปุ่มจะเปิดแอปแผนที่ไปยังสถานที่ใกล้คุณ เวลาเปิด การเข้าถึง และรีวิวเป็นไปตามที่แอปแผนที่แสดง โปรดตรวจสอบที่นั่น';

  @override
  String get familyOpensMaps => 'เปิดแอปแผนที่ใกล้คุณ';

  @override
  String get familyToilets => 'ห้องน้ำ';

  @override
  String get familyChanging => 'ห้องเปลี่ยนผ้าอ้อม';

  @override
  String get familyNursing => 'ห้องให้นม';

  @override
  String get familyPharmacy => 'ร้านขายยา';

  @override
  String get familyPlayground => 'สนามเด็กเล่น';

  @override
  String get familyFood => 'ร้านอาหารที่เหมาะกับครอบครัว';

  @override
  String familyStroller(String name) {
    return 'ถ้ามีรถเข็นเด็ก: ขอเส้นทางจาก$name เธอจะบอกสถานีหรือเส้นทางที่มีแต่บันได และบอกว่า \"ไม่ทราบ\" เมื่อแหล่งข้อมูลไม่ระบุว่ามีลิฟต์หรือไม่';
  }

  @override
  String familyFares(String name) {
    return 'ค่าโดยสารเด็กและอายุที่ไม่ต้องเสียค่าโดยสารแตกต่างกันตามผู้ให้บริการ $nameจะระบุค่าโดยสารเด็กว่าเป็นค่าประมาณ เว้นแต่จะแสดงแหล่งที่มา';
  }

  @override
  String get walletCancelBooking => 'ยกเลิกการจอง';

  @override
  String get walletCancelTitle => 'ยกเลิกการจองนี้ไหม';

  @override
  String walletCancelRefund(String amount) {
    return 'สายการบินคืนเงิน $amount';
  }

  @override
  String get walletCancelNoRefund => 'ค่าโดยสารนี้ไม่มีการคืนเงิน';

  @override
  String get walletCancelRefundUnknown =>
      'สายการบินยังไม่ได้บอกว่าจะคืนเงินเท่าไร';

  @override
  String get walletCancelToPayment => 'เงินจะคืนไปยังช่องทางที่ใช้ชำระการจอง';

  @override
  String get walletCancelToVoucher => 'คืนเป็นบัตรกำนัลของสายการบิน ไม่ใช่เงิน';

  @override
  String get walletCancelCredits =>
      'สายการบินยังออกเครดิตสำหรับเที่ยวบินภายหลังด้วย';

  @override
  String walletCancelUntil(String time) {
    return 'เงื่อนไขนี้ใช้ได้ถึง $time';
  }

  @override
  String get walletCancelTest =>
      'การจองทดสอบ: ไม่มีใครจ่ายเงิน จึงไม่มีเงินเคลื่อนไหว';

  @override
  String get walletCancelKeep => 'เก็บการจองไว้';

  @override
  String get walletCancelled => 'ยกเลิกการจองแล้ว';

  @override
  String walletCancelledNote(String amount) {
    return 'ยกเลิกกับสายการบินแล้ว คืนเงิน: $amount';
  }

  @override
  String get walletStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String walletCancelledBanner(String date) {
    return 'ยกเลิกกับสายการบินเมื่อ $date';
  }

  @override
  String get walletCancelNotYours =>
      'การจองนี้ทำบนโทรศัพท์เครื่องอื่น โปรดยกเลิกกับสายการบินโดยใช้รหัสการจอง';

  @override
  String get walletCancelRefused =>
      'สายการบินยกเลิกที่นี่ไม่ได้ โปรดติดต่อสายการบินพร้อมรหัสการจอง';

  @override
  String get walletCancelExpired =>
      'เงื่อนไขนั้นหมดอายุแล้ว ขอเงื่อนไขปัจจุบันอีกครั้ง';

  @override
  String get walletCancelOffline =>
      'สายการบินไม่ตอบ ไม่มีอะไรถูกยกเลิก ลองอีกครั้ง';

  @override
  String get walletCancelUnconfirmed =>
      'คำตอบหายระหว่างทาง โปรดตรวจอีเมลก่อนลองใหม่ การจองอาจถูกยกเลิกแล้ว';

  @override
  String get walletCancelLimit =>
      'โทรศัพท์เครื่องนี้ขอบ่อยเกินไปวันนี้ ลองใหม่พรุ่งนี้';

  @override
  String get walletCancelOff =>
      'ตอนนี้ยังยกเลิกใน TravelBuddy ไม่ได้ โปรดติดต่อสายการบินพร้อมรหัสการจอง';

  @override
  String get checkInTitle => 'เช็กอินความปลอดภัย';

  @override
  String get checkInSubtitle =>
      'หากคุณไม่เช็กอินตามเวลา คนที่คุณไว้ใจจะได้รับอีเมล';

  @override
  String get checkInIntro =>
      'ออกไปคนเดียว? ตั้งเวลาไว้ หากเลยเวลาไปสักพักแล้วคุณยังไม่เช็กอิน ผู้ติดต่อของคุณจะได้รับอีเมลหนึ่งฉบับพร้อมแผนของคุณ และตำแหน่งที่คุณอยู่หากคุณเลือก เซิร์ฟเวอร์ TravelBuddy เป็นผู้ส่ง จึงใช้ได้แม้โทรศัพท์จะปิดหรือหาย';

  @override
  String get checkInOff =>
      'การแจ้งเตือนเช็กอินยังไม่เปิด เมื่อเปิดแล้ว คุณจะตั้งได้ที่นี่';

  @override
  String get checkInWho => 'แจ้งใคร';

  @override
  String get checkInYourName => 'ชื่อของคุณตามที่เขารู้จัก';

  @override
  String get checkInContactName => 'ชื่อของเขา';

  @override
  String get checkInContactEmail => 'อีเมลของเขา';

  @override
  String get checkInNameInvalid => 'ใช้ตัวอักษรเท่านั้น';

  @override
  String get checkInEmailInvalid => 'กรอกที่อยู่อีเมล';

  @override
  String get checkInAsk => 'ขอให้ยืนยัน';

  @override
  String checkInAsked(String contact) {
    return 'เราส่งลิงก์ไปให้ $contact แล้ว เริ่มได้เมื่อเขากดยืนยันในอีเมล';
  }

  @override
  String get checkInRecheck => 'ตรวจอีกครั้ง';

  @override
  String checkInConfirmed(String contact) {
    return '$contact ยืนยันที่อยู่อีเมลแล้ว';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact หยุดรับอีเมลจาก TravelBuddy แล้ว โปรดเลือกคนอื่น';
  }

  @override
  String get checkInWhen => 'คุณจะเช็กอินเมื่อไร?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours ชม.';
  }

  @override
  String get checkInPickTime => 'เลือกเวลา';

  @override
  String checkInDueText(String time) {
    return 'เช็กอินภายใน $time';
  }

  @override
  String get checkInTimeInvalid =>
      'เลือกเวลาตั้งแต่ 5 นาทีถึง 24 ชั่วโมงนับจากนี้';

  @override
  String get checkInGrace => 'ส่งอีเมลหลังจาก';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'หากเลยเวลานั้นไป $minutes นาทีแล้วคุณยังไม่เช็กอิน $contact จะได้รับอีเมลหนึ่งฉบับ';
  }

  @override
  String get checkInPlan => 'แผนของคุณ (ไม่บังคับ)';

  @override
  String get checkInPlanHint => 'คุณจะไปไหนและจะกลับอย่างไร';

  @override
  String get checkInShare => 'แนบตำแหน่งของฉัน';

  @override
  String get checkInShareText =>
      'ส่งเฉพาะเมื่อคุณพลาดการเช็กอิน: ตำแหน่งล่าสุดที่ทราบ พร้อมเวลาและความแม่นยำ';

  @override
  String get checkInStart => 'เริ่มเช็กอิน';

  @override
  String get checkInChannels => 'วิธีแจ้ง';

  @override
  String checkInChannelEmail(String contact) {
    return 'อีเมลถึง $contact';
  }

  @override
  String get checkInChannelEmailAny => 'อีเมล';

  @override
  String get checkInChannelSms => 'ข้อความ (SMS)';

  @override
  String get checkInChannelApp => 'การแจ้งเตือนในแอป TravelBuddy ของเขา';

  @override
  String get checkInReady => 'พร้อม';

  @override
  String get checkInNotAvailable => 'ยังไม่พร้อมใช้งาน';

  @override
  String checkInSentAt(String time) {
    return 'ส่งเมื่อ $time';
  }

  @override
  String get checkInNotSent => 'ส่งไม่ได้';

  @override
  String get checkInBy => 'เช็กอินภายใน';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'เหลือ $hours ชม. $minutes นาที';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'เหลือ $minutes นาที';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'หากคุณไม่เช็กอิน $contact จะได้รับอีเมลเวลา $time';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'เลยเวลาเช็กอินแล้ว เช็กอินตอนนี้ ไม่เช่นนั้น $contact จะได้รับอีเมลเวลา $time';
  }

  @override
  String get checkInSafe => 'ฉันปลอดภัย: จบ';

  @override
  String get checkInExtend => 'เพิ่ม 30 นาที';

  @override
  String get checkInEnded => 'จบการเช็กอินแล้ว ไม่มีการส่งอะไร';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'จบการเช็กอินแล้ว บอก $contact ว่าคุณปลอดภัย';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'คุณพลาดการเช็กอิน $contact ได้รับอีเมลเมื่อ $time';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'คุณพลาดการเช็กอิน แต่ส่งอีเมลถึง $contact ไม่ได้ หากต้องการความช่วยเหลือ โทรหาหมายเลขฉุกเฉินในพื้นที่';
  }

  @override
  String checkInLastHeard(String time) {
    return 'เซิร์ฟเวอร์ได้รับสัญญาณจากโทรศัพท์นี้ครั้งล่าสุดเมื่อ $time';
  }

  @override
  String get checkInReminders => 'โทรศัพท์นี้จะเตือนคุณก่อนถึงเวลาเช็กอิน';

  @override
  String get checkInRemindersOff =>
      'การแจ้งเตือนปิดอยู่ โทรศัพท์นี้จึงเตือนไม่ได้ โปรดดูเวลาไว้';

  @override
  String get checkInNoLocation => 'อ่านตำแหน่งของคุณไม่ได้ จึงไม่ได้แนบไป';

  @override
  String get checkInReminderTitle => 'ถึงเวลาเช็กอิน';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'เช็กอินภายใน $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'เปิด TravelBuddy แล้วแตะ ฉันปลอดภัย ไม่เช่นนั้น $contact จะได้รับอีเมลเวลา $time';
  }

  @override
  String get checkInChannelName => 'การเตือนเช็กอิน';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact ยังไม่ได้ยืนยัน ขอให้เขาเปิดอีเมลแล้วกดยืนยัน';
  }

  @override
  String get checkInTroubleGone =>
      'เซิร์ฟเวอร์ไม่มีการเช็กอินนี้แล้ว มันจบไปแล้ว';

  @override
  String get checkInTroubleLimit =>
      'โทรศัพท์นี้ใช้ครบขีดจำกัดวันนี้แล้ว ลองใหม่พรุ่งนี้';

  @override
  String get checkInTroubleOffline =>
      'ไม่มีการเชื่อมต่อ ไม่มีอะไรเปลี่ยน: ลองใหม่เมื่อออนไลน์';

  @override
  String get checkInTroubleBusy =>
      'เซิร์ฟเวอร์ไม่ว่าง ไม่มีอะไรเปลี่ยน: ลองใหม่อีกสักครู่';

  @override
  String get checkInTroubleRejected => 'ทำไม่สำเร็จ ไม่มีอะไรเปลี่ยน';

  @override
  String checkInDeleteNote(String contact) {
    return 'การเช็กอินของคุณจะจบก่อน: $contact จะไม่ได้รับอีเมล';
  }

  @override
  String get privacyCheckIn =>
      'เช็กอินความปลอดภัย: ระหว่างที่ทำงานอยู่ ชื่อของคุณ ชื่อและอีเมลของผู้ติดต่อ แผนของคุณ และตำแหน่งหากคุณเลือก จะถูกส่งไปยังเซิร์ฟเวอร์ TravelBuddy หากคุณพลาดการเช็กอิน ผู้ติดต่อจะได้รับข้อมูลเหล่านี้ในอีเมลหนึ่งฉบับ เซิร์ฟเวอร์จะลบการเช็กอินเมื่อจบ (ที่พลาดจะลบหลังจากหนึ่งวัน) และลืมที่อยู่ของผู้ติดต่อเมื่อไม่ได้ใช้หนึ่งปี หรือทันทีหากเขาหยุดรับอีเมล';

  @override
  String get convContinueTitle => 'คุยต่อจากที่ค้างไว้';

  @override
  String convContinueLast(String said) {
    return 'คำสุดท้าย: “$said”';
  }

  @override
  String get convContinue => 'คุยต่อ';

  @override
  String get convStartNew => 'เริ่มบทสนทนาใหม่';

  @override
  String get convContinueNote =>
      'คุยต่อได้ภายใน 2 ชั่วโมงหลังบทสนทนาจบ การคุยต่อนับเป็นหนึ่งในบทสนทนาของวันนี้';

  @override
  String get convNotContinued =>
      'ไม่สามารถคุยต่อจากบทสนทนาก่อนหน้าได้ โปรดเริ่มบทสนทนาใหม่';

  @override
  String get stepperLess => 'ลดหนึ่ง';

  @override
  String get stepperMore => 'เพิ่มหนึ่ง';

  @override
  String get tripShareRow => 'แชร์กับเพื่อนร่วมทาง';

  @override
  String get tripShareRowNote =>
      'เพื่อนจะเห็นทริปในโทรศัพท์ของตนและแก้ไขได้ด้วย';

  @override
  String tripSharedWith(String names) {
    return 'แชร์กับ $names';
  }

  @override
  String get tripJoin => 'เข้าร่วมทริปที่แชร์';

  @override
  String get groupTitle => 'แชร์ทริปนี้';

  @override
  String get groupIntro =>
      'คนที่คุณเชิญจะเห็นทริปนี้ในโทรศัพท์ของตนและแก้ไขได้ด้วย การเปลี่ยนแปลงจะไปถึงทุกคนเมื่อโทรศัพท์ออนไลน์';

  @override
  String get groupWhatShared => 'สิ่งที่แชร์';

  @override
  String get groupShared =>
      'ชื่อทริป สถานที่และวันที่ แผนและงบประมาณ ชื่อผู้เดินทาง และค่าใช้จ่ายร่วม';

  @override
  String get groupNotShared =>
      'ไม่แชร์เด็ดขาด: กระเป๋าสตางค์ ยา บัตรของเด็ก การเช็กอินความปลอดภัย และบทสนทนากับ Lina';

  @override
  String get groupKeptBefore =>
      'สำเนาที่แชร์จะเก็บไว้บนเซิร์ฟเวอร์ของ TravelBuddy จนถึง 30 วันหลังจบทริป (หนึ่งปีสำหรับทริปที่ไม่มีวันที่) หรือจนกว่าทุกคนจะเลิกแชร์';

  @override
  String groupKept(String date) {
    return 'สำเนาที่แชร์จะถูกลบจากเซิร์ฟเวอร์ของ TravelBuddy ในวันที่ $date หรือทันทีที่ทุกคนเลิกแชร์';
  }

  @override
  String get groupYourName => 'ชื่อของคุณที่คนอื่นจะเห็น';

  @override
  String get groupNameInvalid =>
      'ใช้ตัวอักษร ตัวเลข ช่องว่าง จุด หรือขีด 1 ถึง 40 ตัว';

  @override
  String get groupShareButton => 'แชร์ทริปนี้';

  @override
  String get groupInvite => 'คำเชิญ';

  @override
  String groupInviteNote(String date) {
    return 'ส่งให้เฉพาะคนที่คุณเชิญเท่านั้น ใครที่มีคำเชิญนี้เข้าร่วมได้จนถึง $date';
  }

  @override
  String get groupInviteSend => 'ส่งคำเชิญ';

  @override
  String get groupInviteCopy => 'คัดลอก';

  @override
  String get groupInviteCopied => 'คัดลอกคำเชิญแล้ว';

  @override
  String get groupInviteNew => 'สร้างคำเชิญใหม่';

  @override
  String get groupInviteNewNote => 'คำเชิญเดิมจะใช้ไม่ได้อีก';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'มาร่วมทริป “$trip” ของฉันใน TravelBuddy: ในแท็บทริป เลือก “เข้าร่วมทริปที่แชร์” แล้ววางคำเชิญนี้: $code';
  }

  @override
  String get groupMembers => 'คนที่แชร์ทริปนี้';

  @override
  String groupMe(String name) {
    return '$name (คุณ)';
  }

  @override
  String groupLeft(String names) {
    return 'เลิกแชร์แล้ว: $names';
  }

  @override
  String get groupSyncNow => 'ซิงก์ตอนนี้';

  @override
  String groupUpToDate(String time) {
    return 'เป็นปัจจุบัน · ซิงก์เมื่อ $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีการเปลี่ยนแปลง $count รายการรอส่ง',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'ไม่มีการเชื่อมต่อ การเปลี่ยนแปลงของคุณจะเก็บไว้ในโทรศัพท์เครื่องนี้และส่งเมื่อกลับมาออนไลน์';

  @override
  String groupLastChange(String who, String time) {
    return 'แก้ไขล่าสุด: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'ถูกแก้ไขบนโทรศัพท์สองเครื่อง';

  @override
  String groupConflictBody(String who) {
    return 'ผู้ที่แก้ไขด้วย: $who เลือกเวอร์ชันที่ทุกคนจะใช้';
  }

  @override
  String get groupPartTrip => 'ชื่อ สถานที่ และวันที่';

  @override
  String get groupPartPlan => 'แผน';

  @override
  String get groupPartBudget => 'งบประมาณ';

  @override
  String get groupPartCosts => 'สกุลเงินของค่าใช้จ่าย';

  @override
  String get groupPartTraveler => 'ผู้เดินทาง';

  @override
  String get groupPartExpense => 'ค่าใช้จ่าย';

  @override
  String groupMine(String value) {
    return 'ของฉัน: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'ของอีกฝ่าย: $value';
  }

  @override
  String get groupDeleted => 'ถูกลบ';

  @override
  String get groupKeepMine => 'ใช้ของฉัน';

  @override
  String get groupUseTheirs => 'ใช้ของอีกฝ่าย';

  @override
  String get groupLeave => 'เลิกแชร์บนโทรศัพท์เครื่องนี้';

  @override
  String get groupLeaveTitle => 'เลิกแชร์ทริปนี้ไหม';

  @override
  String get groupLeaveBody =>
      'คุณจะไม่ได้รับการเปลี่ยนแปลงของคนอื่นอีก และพวกเขาจะไม่ได้รับของคุณ ทริปจะยังอยู่ในโทรศัพท์เครื่องนี้ตามที่เป็นอยู่ตอนนี้';

  @override
  String get groupLeaveYes => 'เลิกแชร์';

  @override
  String get groupGone =>
      'ทริปนี้ไม่ได้แชร์แล้ว: คนอื่นทุกคนเลิกแชร์ หรือสำเนาที่แชร์ถูกลบหลังจบทริป สำเนาของคุณยังอยู่ในโทรศัพท์เครื่องนี้';

  @override
  String get groupOff =>
      'ขณะนี้ยังแชร์ทริปไม่ได้ ทริปที่แชร์อยู่แล้วจะยังซิงก์ต่อไป';

  @override
  String get groupBusy =>
      'เซิร์ฟเวอร์ของ TravelBuddy ไม่ว่าง โปรดลองอีกครั้งในอีกหนึ่งนาที';

  @override
  String get groupLimit =>
      'โทรศัพท์เครื่องนี้แชร์หรือเข้าร่วมทริปครบจำนวนที่ทำได้ในวันนี้แล้ว โปรดลองอีกครั้งพรุ่งนี้';

  @override
  String get groupInviteInvalid =>
      'คำเชิญนี้ใช้ไม่ได้ อาจพิมพ์ผิด ถูกแทนที่ด้วยคำเชิญใหม่ หรือเกิน 7 วันแล้ว โปรดขอคำเชิญใหม่';

  @override
  String get groupFull =>
      'ทริปนี้มีคนแชร์ครบ 12 คนแล้ว ซึ่งเป็นจำนวนสูงสุดของทริปที่แชร์';

  @override
  String get groupTooLarge =>
      'ทริปนี้ใหญ่เกินกว่าจะแชร์ได้ เพราะแผนหรือรายการค่าใช้จ่ายยาวมาก';

  @override
  String get groupFailed => 'ไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get groupJoinIntro =>
      'วางคำเชิญที่เพื่อนร่วมทางส่งมา จากนั้นทริปจะปรากฏในโทรศัพท์ของคุณ และการเปลี่ยนแปลงจะไปถึงทุกคน';

  @override
  String get groupJoinCode => 'คำเชิญ';

  @override
  String get groupJoinButton => 'เข้าร่วมทริป';

  @override
  String get groupJoinBadCode =>
      'นี่ไม่ใช่คำเชิญของ TravelBuddy คำเชิญขึ้นต้นด้วย TB1-';

  @override
  String groupJoined(String trip) {
    return 'คุณเข้าร่วม “$trip” แล้ว';
  }

  @override
  String get privacySharedTrips =>
      'ทริปที่แชร์: ชื่อ สถานที่ วันที่ แผน งบประมาณ ชื่อผู้เดินทาง และค่าใช้จ่ายของทริปที่แชร์ รวมถึงชื่อของผู้ที่แชร์ จะเก็บไว้บนเซิร์ฟเวอร์ของ TravelBuddy จนถึง 30 วันหลังจบทริป (หนึ่งปีสำหรับทริปที่ไม่มีวันที่) หรือจนกว่าทุกคนจะเลิกแชร์';

  @override
  String get groupWhereTitle => 'ทุกคนอยู่ที่ไหน';

  @override
  String get groupWhereRowNote =>
      'แสดงให้กันและกันเห็นว่าอยู่ที่ไหน และตกลงจุดนัดพบ';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คนกำลังแสดงตำแหน่งของตน',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'จุดนัดพบ';

  @override
  String get groupPointNone =>
      'ยังไม่มีจุดนัดพบ ตั้งจุดตรงที่คุณยืนอยู่ เพื่อให้ทุกคนหาเจอ';

  @override
  String get groupPointSetHere => 'ตั้งจุดนัดพบที่นี่';

  @override
  String get groupPointMoveHere => 'ย้ายมาที่นี่';

  @override
  String get groupPointClear => 'ลบจุดนัดพบ';

  @override
  String groupPointAt(String time) {
    return 'นัดพบเวลา $time';
  }

  @override
  String get groupPointNoTime => 'ยังไม่ได้นัดเวลา';

  @override
  String groupPointBy(String name, String time) {
    return 'ตั้งโดย $name เวลา $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'คุณตั้งไว้เวลา $time';
  }

  @override
  String get groupPointWalk => 'เดินไปที่นั่น';

  @override
  String get groupPointDialogTitle => 'จุดนัดพบตรงที่คุณอยู่';

  @override
  String get groupPointHereNote =>
      'จุดนี้คือที่ที่คุณยืนอยู่ตอนนี้ ทุกคนที่แชร์ทริปนี้จะเห็น';

  @override
  String get groupPointLabel => 'ตั้งชื่อว่าอะไร';

  @override
  String get groupPointLabelHint => 'เช่น ประตูฝั่งตะวันออกของตลาด';

  @override
  String get groupPointLabelInvalid => 'ตั้งชื่อยาวไม่เกิน 80 ตัวอักษร';

  @override
  String get groupPointTime => 'เวลานัดพบ (ไม่บังคับ)';

  @override
  String get groupPointPickTime => 'เลือกเวลา';

  @override
  String get groupPointRemoveTime => 'ลบเวลา';

  @override
  String get groupPointSave => 'ตั้งจุดนัดพบ';

  @override
  String get groupEveryone => 'ทุกคน';

  @override
  String groupWalkToPoint(int minutes) {
    return 'เดินไปจุดนัดพบประมาณ $minutes นาที';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return 'เดินจากคุณประมาณ $minutes นาที';
  }

  @override
  String groupAway(String distance) {
    return 'ห่างออกไป $distance';
  }

  @override
  String get groupUpdatedNow => 'อัปเดตเมื่อสักครู่';

  @override
  String groupUpdatedAgo(int minutes) {
    return 'อัปเดตเมื่อ $minutes นาทีที่แล้ว';
  }

  @override
  String groupLastSeen(String time) {
    return 'เห็นล่าสุดเวลา $time';
  }

  @override
  String get groupNotShowing => 'ไม่ได้แสดงตำแหน่ง';

  @override
  String get groupYouNotShowing => 'คุณไม่ได้แสดงตำแหน่งของคุณ';

  @override
  String groupOnMap(String name) {
    return 'ดู $name บนแผนที่';
  }

  @override
  String get groupWalkNote =>
      'เวลาเดินเป็นการประมาณจากระยะทางเส้นตรง แอปแผนที่จะแสดงเส้นทางจริง';

  @override
  String get groupYourLocation => 'ตำแหน่งของคุณ';

  @override
  String get groupShowIntro =>
      'แสดงให้คนอื่นเห็นว่าคุณอยู่ที่ไหน นานเท่าที่คุณเลือก ส่งเฉพาะตอนที่ TravelBuddy เปิดอยู่บนโทรศัพท์ของคุณ และหยุดเอง';

  @override
  String groupShowHours(int hours) {
    return '$hours ชั่วโมง';
  }

  @override
  String get groupShowButton => 'แสดงว่าฉันอยู่ที่ไหน';

  @override
  String groupShowingUntil(String time) {
    return 'คนอื่นเห็นว่าคุณอยู่ที่ไหนได้จนถึง $time';
  }

  @override
  String get groupShowingNote =>
      'ส่งขณะที่ TravelBuddy เปิดอยู่ เมื่อปิด คนอื่นจะเห็นว่าเห็นคุณล่าสุดเมื่อไร';

  @override
  String get groupStopShowing => 'หยุดแสดงว่าฉันอยู่ที่ไหน';

  @override
  String distMeters(String n) {
    return '$n ม.';
  }

  @override
  String distKm(String n) {
    return '$n กม.';
  }

  @override
  String distMiles(String n) {
    return '$n ไมล์';
  }

  @override
  String get privacyGroupLocation =>
      'ตำแหน่งของคุณ เฉพาะตอนที่คุณแสดงให้ทริปที่แชร์เห็น: ตำแหน่งจะไปยังเซิร์ฟเวอร์ของ TravelBuddy สำหรับคนที่แชร์ทริปนั้น และถูกลบเมื่อหมดเวลาที่คุณเลือก เมื่อคุณหยุด หรือเมื่อคุณออกจากทริป จุดนัดพบจะถูกลบ 3 ชั่วโมงหลังเวลานัด (หนึ่งวันถ้าไม่มีเวลานัด)';

  @override
  String get voteTitle => 'การตัดสินใจของกลุ่ม';

  @override
  String get voteRowNote => 'ถามกลุ่ม แล้วทุกคนโหวตจากโทรศัพท์ของตัวเอง';

  @override
  String get voteNone =>
      'ยังไม่มีคำถามสำหรับกลุ่ม ถามสักข้อ แล้วทุกคนจะโหวตจากโทรศัพท์ของตัวเอง';

  @override
  String get voteAsk => 'ถามกลุ่ม';

  @override
  String get voteAskNew => 'ถามเรื่องใหม่';

  @override
  String voteAskedBy(String name) {
    return 'ถามโดย $name';
  }

  @override
  String get voteAskedByYou => 'ถามโดยคุณ';

  @override
  String voteClosesAt(String time) {
    return 'ปิดโหวตเวลา $time';
  }

  @override
  String get voteOpenUntilCounted => 'เปิดจนกว่าจะมีคนนับคะแนน';

  @override
  String voteCountedBy(String name, String time) {
    return 'นับโดย $name เวลา $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'ปิดเวลา $time';
  }

  @override
  String voteDecided(String option) {
    return 'ได้ข้อสรุป: $option';
  }

  @override
  String voteTie(String options) {
    return 'คะแนนเท่ากัน: $options';
  }

  @override
  String get voteNoVotes => 'ไม่มีใครโหวต';

  @override
  String voteProgress(int voted, int total) {
    return 'โหวตแล้ว: $voted จาก $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'ยังไม่ได้โหวต: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count โหวต',
      zero: 'ยังไม่มีโหวต',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'ไม่นับคะแนน · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'โหวตของคุณ';

  @override
  String get voteWithdraw => 'ถอนโหวตของฉัน';

  @override
  String get voteCount => 'นับคะแนนตอนนี้';

  @override
  String get voteNeedsTitle => 'ความต้องการสำหรับการเลือกของกลุ่ม';

  @override
  String get voteNeedsNote =>
      'คนที่คุณแชร์ทริปนี้ด้วยจะเห็นข้อมูลนี้ ตัวเลือกที่ระบุว่าไม่เหมาะจะไม่ถูกนับ';

  @override
  String get needStepFree => 'ไม่มีขั้นบันได';

  @override
  String get needVegetarian => 'มังสวิรัติ';

  @override
  String get needVegan => 'วีแกน';

  @override
  String get needHalal => 'ฮาลาล';

  @override
  String get needGlutenFree => 'ปลอดกลูเตน';

  @override
  String get voteChanged =>
      'การโหวตเปลี่ยนไประหว่างที่คุณดูอยู่ นี่คือข้อมูลล่าสุด';

  @override
  String get voteStillOpen =>
      'คำถามของคนอื่นยังเปิดอยู่ นับคะแนนก่อน หรือรอจนกว่าจะปิด';

  @override
  String get voteNewTitle => 'ถามกลุ่ม';

  @override
  String get voteNewQuestion => 'คำถาม';

  @override
  String get voteNewQuestionHint => 'เช่น คืนนี้กินข้าวที่ไหนดี';

  @override
  String get voteNewOptions => 'ตัวเลือก';

  @override
  String voteNewOption(int n) {
    return 'ตัวเลือกที่ $n';
  }

  @override
  String get voteNewRemove => 'ลบตัวเลือกนี้';

  @override
  String get voteNewDoesNotSuit => 'ไม่เหมาะสำหรับ:';

  @override
  String get voteNewNeedQuestion => 'เขียนคำถาม ไม่เกิน 120 ตัวอักษร';

  @override
  String get voteNewNeedOptions =>
      'เขียนตัวเลือกที่ต่างกันอย่างน้อยสองข้อ ข้อละไม่เกิน 80 ตัวอักษร';

  @override
  String get voteNewAdd => 'เพิ่มตัวเลือก';

  @override
  String get voteNewOpenFor => 'ปิดโหวต';

  @override
  String get voteForCounted => 'เมื่อนับคะแนน';

  @override
  String voteForMinutes(int minutes) {
    return 'ใน $minutes นาที';
  }

  @override
  String voteForHours(int hours) {
    return 'ใน $hours ชั่วโมง';
  }

  @override
  String get voteNewSend => 'ส่งให้กลุ่ม';

  @override
  String get privacyGroupVote =>
      'โหวตของคุณและความต้องการของคุณสำหรับการเลือกของกลุ่ม เฉพาะในทริปที่แชร์: จะส่งไปยังเซิร์ฟเวอร์ของ TravelBuddy สำหรับคนที่แชร์ทริปนั้น การโหวตจะถูกลบหนึ่งวันหลังนับคะแนน ส่วนความต้องการของคุณจะถูกลบเมื่อคุณเปลี่ยน ออกจากทริป หรือพร้อมกับทริป';

  @override
  String get tapAskGroup => 'ขอให้กลุ่มโหวต';

  @override
  String get arrivalTitle => 'เมื่อเดินทางถึง';

  @override
  String get arrivalRowNote => 'คืนแรก เบอร์ฉุกเฉิน เงิน ใช้ได้แม้ไม่มีเน็ต';

  @override
  String arrivalIn(String country) {
    return 'เดินทางถึง$country';
  }

  @override
  String get arrivalSaved =>
      'ทุกอย่างในหน้านี้บันทึกไว้ในโทรศัพท์และใช้ได้แม้ไม่มีการเชื่อมต่อ';

  @override
  String get arrivalStayTitle => 'คืนแรกของคุณ';

  @override
  String get arrivalStayNone =>
      'ยังไม่มีการจองสำหรับคืนแรกในกระเป๋า เพิ่มก่อนบิน แล้วจะอยู่ที่นี่เมื่อเครื่องลง';

  @override
  String get arrivalStayAdd => 'เพิ่มการจองลงในกระเป๋า';

  @override
  String get arrivalDirections => 'เส้นทางในแอปแผนที่ของคุณ';

  @override
  String arrivalFaresNone(String country) {
    return 'ค่าแท็กซี่และขนส่งสาธารณะตามปกติใน$countryยังไม่ได้ตรวจสอบ จึงไม่แสดง';
  }

  @override
  String get arrivalEmergencyTitle => 'เบอร์ฉุกเฉิน';

  @override
  String get arrivalMoneyTitle => 'เงินและโทรศัพท์';

  @override
  String get arrivalCurrency => 'สกุลเงินท้องถิ่น';

  @override
  String get arrivalCallingCode => 'รหัสโทรศัพท์ของประเทศ';

  @override
  String arrivalFacts(String date) {
    return 'สกุลเงินและรหัสโทรศัพท์จากแหล่งข้อมูลสาธารณะ ณ $date';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'ที่แลกเงินสดและซื้อซิมหรือ eSIM ใน$countryยังไม่ได้ตรวจสอบ';
  }

  @override
  String get arrivalScamsTitle => 'มิจฉาชีพและธรรมเนียม';

  @override
  String arrivalScamsNone(String country) {
    return 'กลโกงที่พบบ่อยและธรรมเนียมท้องถิ่นใน$countryยังไม่ได้ตรวจสอบ จึงไม่แสดงแทนการเดา';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy ยังไม่รู้จักประเทศของทริปนี้ จึงไม่มีข้อมูลเมื่อเดินทางถึง';

  @override
  String get sosTitle => 'ความช่วยเหลือด่วน';

  @override
  String get sosSetupTitle => 'SOS แบบลับ';

  @override
  String get sosHelpNote => 'วิธีแชร์ตำแหน่งแบบลับ สายโทรปลอม เบอร์ฉุกเฉิน';

  @override
  String get sosIntro =>
      'สำหรับตอนที่โทรออกอย่างเปิดเผยไม่ได้ ความช่วยเหลือด่วนจะแชร์ตำแหน่งของคุณกับผู้ติดต่อเพื่อความปลอดภัยในเวลาจำกัด แสดงสายเรียกเข้าปลอมเพื่อช่วยให้คุณปลีกตัวได้ และวางเบอร์ฉุกเฉินไว้ในแตะเดียว ไม่มีเสียงและไม่โทรหาใครเองเด็ดขาด';

  @override
  String get sosHowTitle => 'วิธีเปิดความช่วยเหลือด่วน';

  @override
  String get sosHowIcon =>
      'แตะค้างที่ไอคอน TravelBuddy บนหน้าจอหลัก แล้วเลือกความช่วยเหลือด่วน';

  @override
  String get sosHowHelp => 'หรือแตะค้างที่ช่วยเหลือด้านล่างของแอป';

  @override
  String get sosWhoTitle => 'ใครจะได้รับแจ้ง';

  @override
  String get sosNoContactSetup =>
      'ยังไม่มีผู้ติดต่อเพื่อความปลอดภัย เพิ่มสักคน: เขายืนยันอีเมลครั้งเดียว แล้วจะได้รับลิงก์ตำแหน่งของคุณเมื่อคุณใช้ความช่วยเหลือด่วน';

  @override
  String get sosSetUp => 'เพิ่มผู้ติดต่อเพื่อความปลอดภัย';

  @override
  String get sosShareOffSetup =>
      'ยังไม่ได้เปิดการแชร์ทางอีเมล ระหว่างนี้ความช่วยเหลือด่วนจะเสนอให้ส่งตำแหน่งทางข้อความ';

  @override
  String get sosShareFor => 'แชร์ตำแหน่งของฉันเป็นเวลา';

  @override
  String sosMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get sosCallerTitle => 'สายปลอมจาก';

  @override
  String get sosCallerDefault => 'บ้าน';

  @override
  String get sosCallerHint => 'ชื่อที่สายปลอมจะแสดง';

  @override
  String get sosTryCall => 'ลองสายปลอม';

  @override
  String get sosTry => 'ลองความช่วยเหลือด่วน (ไม่มีการส่งอะไร)';

  @override
  String get sosFakeCall => 'สายเรียกเข้าปลอม';

  @override
  String get sosNeverDials =>
      'ไม่มีอะไรในหน้านี้โทรหาใครเอง และหน้านี้ไม่มีเสียง';

  @override
  String sosCounting(String name, int seconds) {
    return 'จะแชร์ตำแหน่งของคุณกับ $name ใน $seconds วินาที';
  }

  @override
  String get sosCancel => 'ยกเลิก';

  @override
  String get sosCancelled => 'ยกเลิกแล้ว ไม่มีการส่งอะไร';

  @override
  String get sosStarting => 'กำลังแชร์ตำแหน่งของคุณ…';

  @override
  String sosSharing(String name, String time) {
    return 'กำลังแชร์ตำแหน่งของคุณกับ $name ถึง $time';
  }

  @override
  String sosSent(String name, String time) {
    return 'ส่งลิงก์ทางอีเมลถึง $name แล้วเมื่อ $time';
  }

  @override
  String sosNotSent(String name) {
    return 'ส่งอีเมลถึง $name ไม่ได้ ส่งตำแหน่งทางข้อความด้วย';
  }

  @override
  String get sosStop => 'หยุดแชร์';

  @override
  String get sosEnded => 'หยุดแชร์แล้ว จะไม่มีการส่งอะไรอีก';

  @override
  String get sosQueued =>
      'ไม่มีการเชื่อมต่อ ตำแหน่งของคุณจะถูกแชร์ทันทีที่เชื่อมต่อได้ ขณะที่ TravelBuddy เปิดอยู่';

  @override
  String get sosNoContact =>
      'ยังไม่ได้ตั้งผู้ติดต่อเพื่อความปลอดภัย จึงแชร์ตำแหน่งทางอีเมลไม่ได้';

  @override
  String sosNotConfirmed(String name) {
    return '$name ยังไม่ได้ยืนยันอีเมล จึงส่งอะไรไปไม่ได้';
  }

  @override
  String get sosShareOff => 'ยังไม่ได้เปิดการแชร์ทางอีเมล';

  @override
  String get sosShareFailed => 'ครั้งนี้แชร์ไม่สำเร็จ';

  @override
  String get sosMessageNote => 'คุณส่งตำแหน่งเองได้ผ่านแอปส่งข้อความ';

  @override
  String get sosSendMessage => 'ส่งตำแหน่งของฉันทางข้อความ';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'ฉันต้องการความช่วยเหลือ ฉันอยู่ที่นี่: $link (เวลา $time แม่นยำประมาณ $meters ม.)';
  }

  @override
  String get sosMessageNoPlace =>
      'ฉันต้องการความช่วยเหลือ โทรศัพท์หาตำแหน่งของฉันไม่ได้';

  @override
  String get sosTrialNote =>
      'การซ้อม: ไม่มีการส่งอะไรถึงใคร ความช่วยเหลือด่วนมีหน้าตาแบบนี้';

  @override
  String get fakeIncoming => 'สายเรียกเข้า';

  @override
  String get fakeAccept => 'รับสาย';

  @override
  String get fakeDecline => 'ปฏิเสธ';

  @override
  String get fakeEnd => 'วางสาย';

  @override
  String get privacySos =>
      'ความช่วยเหลือด่วน เฉพาะเมื่อคุณใช้: ตำแหน่งของคุณไปยังเซิร์ฟเวอร์ของ TravelBuddy และผู้ติดต่อเพื่อความปลอดภัยจะได้รับอีเมลหนึ่งฉบับพร้อมลิงก์ ซึ่งอัปเดตขณะที่แอปเปิดอยู่ จนถึงเวลาที่คุณเลือก จากนั้นจะถูกลบ';
}
