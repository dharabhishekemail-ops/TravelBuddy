// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure =>
      'Rehberiniz bir yapay zekâ arkadaşıdır, gerçek bir kişi değildir.';

  @override
  String get translationNotice =>
      'Bu dil yapay zekâ tarafından çevrildi ve henüz anadili konuşan biri tarafından gözden geçirilmedi.';

  @override
  String get navCompanion => 'Rehber';

  @override
  String get navTrip => 'Seyahat';

  @override
  String get navWallet => 'Cüzdan';

  @override
  String get navHelp => 'Yardım';

  @override
  String get navMore => 'Diğer';

  @override
  String get screenWelcome => 'Hoş geldiniz';

  @override
  String get screenCompanion => 'Rehber';

  @override
  String get screenTripAndMap => 'Seyahat ve harita';

  @override
  String get screenInterpreter => 'Tercüman';

  @override
  String get screenWalletAndScan => 'Cüzdan ve tarama';

  @override
  String get screenHelpAndReminders => 'Yardım ve hatırlatıcılar';

  @override
  String get screenPassAndOffers => 'Geçiş ve fırsatlar';

  @override
  String get screenSettings => 'Ayarlar';

  @override
  String get purposeCompanion =>
      'Konuşun, tercüme ettirin, tarayın veya yardım isteyin. Etkin seyahatiniz her zaman görünür.';

  @override
  String get purposeTrip =>
      'Seyahat planınız, rotalarınız ve bir sonraki adım.';

  @override
  String get purposeInterpreter =>
      'Biriyle kendi dilinde konuşun, iki tarafın sözleri de ekranda görünür.';

  @override
  String get purposeWallet =>
      'Biletler ve geçişler orijinal hâliyle saklanır, çevrimdışı da hazırdır.';

  @override
  String get purposeHelp =>
      'Bağlantı ve geçiş olmadan da çalışan acil numaralar ve yardım.';

  @override
  String get purposePass =>
      'Seyahat geçişiniz, ne kadar kullandığınız ve isterseniz fırsatlar.';

  @override
  String get comingLater => 'Bu bölüm sonraki bir test sürümünde gelecek.';

  @override
  String get helpFindNumbers => 'Her ülkenin acil numaraları';

  @override
  String get coverageTitle => 'TravelBuddy nerede yardımcı olabilir';

  @override
  String get coverageSubtitle => 'Her ülke ve bölge, kapsam durumuyla birlikte';

  @override
  String get coverageSearchHint => 'Ülke veya bölge arayın';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString ülke ve bölge, $languagesString dil. $date tarihli veriler.';
  }

  @override
  String get coverageLoadError => 'Kapsam verileri okunamadı.';

  @override
  String get layerAvailable => 'Kullanılabilir, henüz incelenmedi';

  @override
  String get layerReviewed => 'Yerel bir konuşmacı inceledi';

  @override
  String get layerVerified => 'Gerçek bir seyahatte doğrulandı';

  @override
  String get chipAvailable => 'Kullanılabilir';

  @override
  String get chipReviewed => 'İncelendi';

  @override
  String get chipVerified => 'Doğrulandı';

  @override
  String get layerAvailableExplain =>
      'Uygulama burada açık veriler ve yapay zekâ ile çalışıyor. Bu yer için henüz kimse kontrol etmedi.';

  @override
  String get layerReviewedExplain =>
      'Yerel dili konuşan biri acil durum, satın alma ve güvenlik bilgilerini kontrol etti.';

  @override
  String get layerVerifiedExplain =>
      'Gerçek bir gezgin TravelBuddy\'yi burada kullandı ve temel akış sorunsuz çalıştı.';

  @override
  String get fieldRegion => 'Bölge';

  @override
  String get fieldCapital => 'Başkent';

  @override
  String get fieldCallingCode => 'Telefon kodu';

  @override
  String get fieldCurrency => 'Para birimi';

  @override
  String get fieldLanguages => 'Resmî diller';

  @override
  String get fieldTimeZones => 'Saat dilimleri';

  @override
  String get emergencyTitle => 'Acil numaralar';

  @override
  String get emergencyAllServices => 'Tüm hizmetler';

  @override
  String get emergencyPolice => 'Polis';

  @override
  String get emergencyAmbulance => 'Ambulans';

  @override
  String get emergencyFire => 'İtfaiye';

  @override
  String get emergencyNotes => 'Notlar';

  @override
  String get emergencyUnknown =>
      'Bu bölge için bilinmiyor. İhtiyaç duymadan önce yerel olarak sorun veya operatörünüze danışın.';

  @override
  String get emergencyReviewed => 'Resmî kaynakla karşılaştırıldı.';

  @override
  String emergencyUnreviewed(String date) {
    return '$date tarihinde açık bir kaynaktan alındı; henüz yerel bir konuşmacı kontrol etmedi.';
  }

  @override
  String emergencyCall(String number) {
    return '$number numarasını ara';
  }

  @override
  String get availabilityTitle => 'Kullanılabilirlik';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Toplu taşıma rotaları';

  @override
  String get valueUnknown => 'bilinmiyor';

  @override
  String get valueYes => 'evet';

  @override
  String get valueNo => 'hayır';

  @override
  String get valueNone => 'yok';

  @override
  String get valuePartial => 'kısmen';

  @override
  String get valueLimited => 'sınırlı';

  @override
  String get settingsLanguage => 'Uygulama dili';

  @override
  String get settingsLanguageSystem => 'Telefonla aynı';

  @override
  String get settingsTheme => 'Görünüm';

  @override
  String get themeSystem => 'Telefonla aynı';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get settingsTextSize => 'Yazı boyutu';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Hareketi azalt';

  @override
  String get settingsReduceMotionHint =>
      'Daha az animasyon. Rehberin yüzü hareketsiz kalır.';

  @override
  String get settingsAbout => 'Hakkında ve veri kaynakları';

  @override
  String aboutVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String get aboutData =>
      'Ülke verileri mledoze/countries (Open Database License) kaynağından uyarlanmıştır. Acil numaralar Wikipedia (CC BY-SA 4.0) kaynağından uyarlanmıştır. Saat dilimleri IANA Time Zone Database kaynaklıdır.';

  @override
  String get aboutLicences => 'Açık kaynak lisansları';

  @override
  String get welcomeHeadline => 'Nereye giderseniz gidin, yerel arkadaşınız';

  @override
  String get welcomeStart => 'Seyahat başlat';

  @override
  String get welcomeLater => 'Önce göz at';

  @override
  String get tripEmptyTitle => 'Henüz seyahat yok';

  @override
  String get tripEmptyBody =>
      'TravelBuddy\'ye nereye gittiğinizi söyleyin. Konumunuza gerek yok.';

  @override
  String get tripNew => 'Yeni seyahat';

  @override
  String get tripEdit => 'Seyahati düzenle';

  @override
  String get tripDestination => 'Varış yeri';

  @override
  String get tripDestinationPick => 'Ülke veya bölge seçin';

  @override
  String get tripPlace => 'İlk bulunacağınız yer';

  @override
  String get tripPlaceHint => 'Şehir, semt veya adres, örneğin Asakusa';

  @override
  String get tripDates => 'Seyahat tarihleri';

  @override
  String get tripDatesNotSet => 'Tarihler henüz belirlenmedi';

  @override
  String tripDatesRange(String start, String end) {
    return '$start - $end';
  }

  @override
  String get tripChooseDates => 'Tarih seçin';

  @override
  String get tripClearDates => 'Tarihleri temizle';

  @override
  String get tripTravelers => 'Kimler seyahat ediyor';

  @override
  String get tripReplyLanguage => 'Rehber sizinle şu dilde konuşur';

  @override
  String get tripLocalLanguage => 'Yerel halkla tercüme dili';

  @override
  String get languageSameAsApp => 'Uygulamayla aynı';

  @override
  String get tripSave => 'Seyahati kaydet';

  @override
  String get tripDelete => 'Seyahati sil';

  @override
  String tripDeleteConfirm(String title) {
    return '$title silinsin mi? Yolcular kayıtlı kalır.';
  }

  @override
  String get actionCancel => 'İptal';

  @override
  String get actionDelete => 'Sil';

  @override
  String get actionSave => 'Kaydet';

  @override
  String get tripActive => 'Etkin seyahat';

  @override
  String get tripMakeActive => 'Bunu etkin seyahat yap';

  @override
  String get tripOtherTrips => 'Diğer seyahatler';

  @override
  String get tripNeedsDestination => 'Önce bir varış yeri seçin.';

  @override
  String tripOverlapWarning(String title) {
    return 'Bu tarihler $title ile çakışıyor. Doğru seyahati açtığınızdan emin olun.';
  }

  @override
  String get tripDataRecovered =>
      'Kaydedilmiş bazı seyahatler okunamadı ve bu telefonda ayrı tutuldu. Seyahatlerinizi kontrol edin ve eksik olanları ekleyin.';

  @override
  String get travelerAdd => 'Yolcu ekle';

  @override
  String get travelerName => 'Ad';

  @override
  String get travelerLabel => 'Etiket (isteğe bağlı)';

  @override
  String get travelerLabelHint => 'Örneğin Annem veya bir soyadı';

  @override
  String travelerDuplicate(String name) {
    return '$name adında biri zaten kayıtlı. Biletleri asla karışmasın diye bir etiket ekleyin.';
  }

  @override
  String get travelerStepFree => 'Basamaksız rotalara ihtiyaç duyar';

  @override
  String get travelerYou => 'Siz';

  @override
  String companionActiveTrip(String title) {
    return 'Etkin seyahat: $title';
  }

  @override
  String get companionNoTrip =>
      'Etkin seyahat yok. Seyahat sekmesinden seçin veya başlatın.';

  @override
  String get factLive => 'Canlı';

  @override
  String get factScheduled => 'Tarifeye göre';

  @override
  String get factCached => 'Son bilinen';

  @override
  String get factEstimated => 'Tahmin';

  @override
  String get factUnknown => 'Bilinmiyor';

  @override
  String factCheckedAt(String time) {
    return '$time kontrol edildi';
  }

  @override
  String factSource(String name) {
    return 'Kaynak: $name';
  }

  @override
  String get factLiveUnavailable => 'Canlı durum kullanılamıyor';

  @override
  String get medTitle => 'İlaç hatırlatıcıları';

  @override
  String get medSubtitle =>
      'Kendi programınız, zamanında hatırlatılır, çevrimdışı da';

  @override
  String get medNotAdvice =>
      'Hatırlatıcılar girdiğiniz programı izler. TravelBuddy tıbbi tavsiye vermez. Bir programı değiştirmeden önce doktorunuza veya eczacınıza danışın.';

  @override
  String get medAdd => 'İlaç hatırlatıcısı ekle';

  @override
  String get medEmpty => 'Henüz ilaç hatırlatıcısı yok.';

  @override
  String get medLabel => 'İlacın adı, kutudaki gibi';

  @override
  String get medInstructions => 'Doktorunuzun veya eczacınızın talimatları';

  @override
  String get medInstructionsHint =>
      'Yazdığınız gibi saklanır; uygulama asla değiştirmez';

  @override
  String get medTimes => 'Saatler';

  @override
  String get medAddTime => 'Saat ekle';

  @override
  String get medZone => 'Bu saatlerin saat dilimi';

  @override
  String get medZoneInvalid => 'Listeden bir saat dilimi seçin.';

  @override
  String get medUsePhoneZone => 'Bu telefonun saat dilimini kullan';

  @override
  String get medNeedTime => 'En az bir saat ekleyin.';

  @override
  String get medNeedLabel => 'İlacın adını girin.';

  @override
  String medSimilar(String label) {
    return 'Bu, zaten kayıtlı olan $label ile benzer görünüyor. Onaylamadan önce ikisini de kontrol edin.';
  }

  @override
  String get medReplacement => 'Seyahat sırasında farklı bir program kullan';

  @override
  String get medReplacementHint =>
      'Yalnızca doktorunuz veya eczacınız bu seyahat için bir program verdiyse.';

  @override
  String get medReview => 'Kontrol et ve onayla';

  @override
  String get medReviewIntro =>
      'Dikkatle tekrar okuyun. Hatırlatıcılar yalnızca onayladıktan sonra başlar.';

  @override
  String get medConfirm => 'Onayla ve hatırlatıcıları aç';

  @override
  String get medChange => 'Değiştir';

  @override
  String get medDraft => 'Onaylanmadı: hatırlatıcı yok';

  @override
  String get medOn => 'Hatırlatıcılar açık';

  @override
  String get medTripScheduleActive => 'Seyahat programı kullanılıyor';

  @override
  String get medToday => 'Son ve sonraki 24 saat';

  @override
  String medPreview(String time, String place) {
    return '$place saatiyle $time';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return '$place saatiyle ertesi gün $time';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return '$place saatiyle önceki gün $time';
  }

  @override
  String get medStatusUpcoming => 'Yaklaşan';

  @override
  String get medStatusDue => 'Şimdi zamanı';

  @override
  String get medStatusSnoozed => 'Ertelendi';

  @override
  String get medStatusTaken => 'Alındı';

  @override
  String get medStatusDismissed => 'Kapatıldı, alındı olarak işaretlenmedi';

  @override
  String get medStatusMissed =>
      'Kaçırıldı. Geç bir doz almadan önce planınızı kontrol edin veya bir uzmana danışın.';

  @override
  String get medTaken => 'Aldım';

  @override
  String get medSnooze => '10 dk ertele';

  @override
  String get medDismiss => 'Kapat';

  @override
  String get medShowNames => 'Bildirimlerde ilaç adlarını göster';

  @override
  String get medShowNamesHint =>
      'Kapalıyken kilit ekranı yalnızca rutininizin zamanı geldiğini söyler.';

  @override
  String get medClockChange => 'Saat değişikliği nedeniyle kaydırıldı';

  @override
  String get medDelete => 'Hatırlatıcıyı sil';

  @override
  String medDeleteConfirm(String label) {
    return '$label ve geçmişi silinsin mi?';
  }

  @override
  String get notifGenericTitle => 'Rutin hatırlatıcısı';

  @override
  String get notifGenericBody => 'Rutininizin zamanı geldi.';

  @override
  String notifNamedTitle(String label) {
    return '$label zamanı';
  }

  @override
  String get medDeliveryOff =>
      'TravelBuddy bildirimleri kapalı, bu yüzden hatırlatıcılar yalnızca bu uygulamanın içinde görünür. Telefon ayarlarından izin verebilirsiniz.';

  @override
  String get medDeliveryLate =>
      'Bu telefon hatırlatıcıları birkaç dakika geç iletebilir. Zamanında almak için telefon ayarlarından TravelBuddy\'ye alarm ve hatırlatıcı izni verin.';

  @override
  String get medDeliveryNotAsked =>
      'Bir planı onayladığınızda hatırlatıcılar bildirim gönderme izni isteyecek.';

  @override
  String get medRecovered =>
      'Kayıtlı ilaç hatırlatıcılarının bazıları okunamadı ve bu telefonda ayrıca saklandı. Listenizi kontrol edip eksik olanları ekleyin.';

  @override
  String get medNextDoses => 'Onaydan sonraki dozlar';

  @override
  String medLastTaken(String when) {
    return 'En son alındı olarak işaretlendi: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return '$when tarihinde bir dozu alındı olarak işaretlediniz. Bu programın ilk dozunu almadan önce doktorunuzun veya eczacınızın planını kontrol edin.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Telefon hatırlatıcıları $date tarihine kadar ayarlı. Bundan önce TravelBuddy\'yi açmak sonrakileri ayarlar.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Onaylandı: hatırlatıcılar yalnızca uygulamanın içinde görünür';

  @override
  String get setAsideDelete => 'Ayrı tutulan kopyayı sil';

  @override
  String get saveFailed => 'Kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String get childCardLost => 'Kayboldum. Lütfen bana yardım edin.';

  @override
  String childCardName(String name) {
    return 'Benim adım $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Yaş: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Alerjiler ve tıbbi notlar: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Lütfen ailemi arayın: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Kaldığımız yer: $stay';
  }

  @override
  String get childCardsTitle => 'Çocuk kartları';

  @override
  String get childCardsSubtitle =>
      'Kaybolan bir çocuk için yerel dilde bir kart. Çevrimdışı çalışır.';

  @override
  String get childCardAdd => 'Çocuk ekle';

  @override
  String get childCardEditTitle => 'Çocuk kartı';

  @override
  String get childCardFieldName => 'Çocuğun adı';

  @override
  String get childCardFieldAge => 'Yaş (isteğe bağlı)';

  @override
  String get childCardFieldNotes => 'Alerjiler ve tıbbi notlar (isteğe bağlı)';

  @override
  String get childCardFieldPhone => 'Ebeveyn telefon numarası';

  @override
  String get childCardFieldStay => 'Kaldığınız yer (isteğe bağlı)';

  @override
  String get childCardPhotoTake => 'Fotoğraf çek';

  @override
  String get childCardPhotoChoose => 'Fotoğraf seç';

  @override
  String get childCardPhotoRemove => 'Fotoğrafı kaldır';

  @override
  String get childCardShare => 'Paylaş veya yazdır';

  @override
  String get childCardNoTrip =>
      'Bu kartı yerel dilde de göstermek için etkin bir seyahat seçin.';

  @override
  String childCardNoLocal(String language) {
    return 'Kart henüz $language dilinde yok, bu yüzden İngilizce gösteriliyor.';
  }

  @override
  String get childCardNeedName => 'Çocuğun adını girin.';

  @override
  String get childCardNeedPhone => 'Aranacak bir telefon numarası girin.';

  @override
  String get childCardAgeInvalid => '0 ile 17 arasında bir yaş girin.';

  @override
  String childCardDeleteConfirm(String name) {
    return '$name için kart silinsin mi? Fotoğrafı da silinir.';
  }

  @override
  String get childCardPrivacy =>
      'Bu telefonda saklanır. Siz paylaşmadıkça TravelBuddy onu hiçbir yere göndermez, ancak telefonunuzun kendi yedeği onu içerebilir.';

  @override
  String get childCardEmpty => 'Henüz çocuk kartı yok.';

  @override
  String get childCardEdit => 'Kartı düzenle';

  @override
  String get childCardRecovered =>
      'Kaydedilmiş bazı çocuk kartları okunamadı ve bu telefonda ayrı tutuldu. Listeyi kontrol edin ve eksik olanları ekleyin.';

  @override
  String get childCardShareFailed =>
      'Kart paylaşılamadı. Lütfen tekrar deneyin.';

  @override
  String get childCardNoLocalKnown =>
      'Bu yer için bilinen bir yerel dil yok, bu yüzden kart İngilizce gösteriliyor.';

  @override
  String get navToday => 'Bugün';

  @override
  String get navTrips => 'Seyahatler';

  @override
  String navTalk(String name) {
    return '$name ile tanış';
  }

  @override
  String get aiGuideLabel => 'Yapay zekâ rehberi';

  @override
  String get todayNoTrip => 'Nereye gidiyoruz?';

  @override
  String get todayStartTrip => 'Seyahat başlat';

  @override
  String get todaySeeTrip => 'Seyahatimi gör';

  @override
  String guideGreeting(String name) {
    return 'Merhaba! Ben $name, yapay zekâ rehberin. Yolunu bulmana, insanlarla konuşmana ve seyahatinde güvende kalmana yardım edeceğim.';
  }

  @override
  String get guideHear => 'Rehberini dinle';

  @override
  String get guideStop => 'Durdur';

  @override
  String get guidePreviewNote =>
      'Önizleme: yapay zekâ rehberinizin yüzü ve telefonunuzun kendi sesi. Sohbet daha sonra gelecek.';

  @override
  String get guideVoiceFallback =>
      'Telefonunda bu dil için henüz ses yok, bu yüzden rehber İngilizce konuşuyor.';

  @override
  String get todayPickTrip => 'Hangi seyahatteyiz?';

  @override
  String get todayChooseTrip => 'Seyahat seç';

  @override
  String get guideNoVoice =>
      'Bu telefonda konuşma için yüklü bir ses yok, bu yüzden rehber sözlerini yalnızca altyazı olarak gösteriyor.';

  @override
  String get childCardDeleteWaiting =>
      'Fotoğraf hâlâ kaydediliyor, bu yüzden kart silinmedi. Biraz sonra Sil\'e yeniden dokunun.';

  @override
  String linaAndYou(String name) {
    return '$name ve sen';
  }

  @override
  String get linaAndYouHint =>
      'Adı, sana nasıl hitap ettiği ve neleri hatırladığı';

  @override
  String get guideNotPerson => 'İnsan değil, yapay zekâ rehberin';

  @override
  String get guideNameLabel => 'Adı';

  @override
  String guideNameHint(String name) {
    return '$name kalması için boş bırak.';
  }

  @override
  String get callMeLabel => 'Sana nasıl hitap ediyor';

  @override
  String get callMeNotSet => 'Belirlenmedi';

  @override
  String get callMeHint =>
      'Bu telefonda saklanır. Telefonunun kendi yedeği bunu içerebilir.';

  @override
  String get toneLabel => 'Nasıl konuşuyor';

  @override
  String get toneFriendly => 'Samimi';

  @override
  String get toneProfessional => 'Resmî';

  @override
  String get tonePlayful => 'Neşeli';

  @override
  String toneNote(String name) {
    return '$name seninle konuşabildiğinde bunu kullanacak.';
  }

  @override
  String memoriesTitle(String name) {
    return '$name neleri hatırlıyor';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Bu telefonda saklanır; telefonun kendi yedeği bunları içerebilir. $name ile konuşurken işe yaradığında bunları okur ve konuşmanızla birlikte Google\'ın Gemini\'ına gider. İstediğinizi istediğiniz zaman silin.';
  }

  @override
  String get memoriesEmpty =>
      'Henüz bir şey yok. Bir alerji ya da en sevdiğin yemek gibi akılda tutulacak şeyler ekle.';

  @override
  String get memoryAdd => 'Bir şey ekle';

  @override
  String get memoryAddHint => 'Örneğin: fındık alerjim var';

  @override
  String get memoryForget => 'Bunu unut';

  @override
  String get memoriesForgetAll => 'Her şeyi unut';

  @override
  String memoriesForgetAllConfirm(String name) {
    return '$name hatırladığı her şeyi unutsun mu? Bu geri alınamaz.';
  }

  @override
  String get memoryForgotten => 'Unutuldu';

  @override
  String get actionUndo => 'Geri al';

  @override
  String memoriesFull(String name) {
    return '$name en fazla 50 şey hatırlar. Yenisini eklemek için birini sil.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Merhaba, $you! Ben $name, yapay zekâ rehberin. Yolunu bulmana, insanlarla konuşmana ve seyahatinde güvende kalmana yardım edeceğim.';
  }

  @override
  String guideRecovered(String name) {
    return '$name hatırladıklarının bir kısmı okunamadı ve bu telefonda ayrı tutuldu. Listeyi kontrol edip eksikleri ekle.';
  }

  @override
  String get undoChangedSince =>
      'O zamandan beri değişti, bu yüzden geri alınamaz.';

  @override
  String helpEmergencyIn(String country) {
    return '$country acil durum';
  }

  @override
  String get helpNoTrip =>
      'Varış yeriyle bir gezi eklersen o ülkenin acil numaraları burada görünür. Her ülkenin numaraları aşağıda tek dokunuşla.';

  @override
  String get helpAllCountries => 'Her ülkenin acil numaraları';

  @override
  String get helpDialerNote =>
      'Düğme, numara yazılı olarak telefonun arama ekranını açar; aramayı sen başlatırsın. İnternetsiz çalışır.';

  @override
  String helpCannotCall(String number) {
    return 'Bu cihaz arama açamıyor. $number numarasını bir telefondan ara.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Ayrıca: $number';
  }

  @override
  String faceTestOpen(String name) {
    return '$name için video yüzü dene (test)';
  }

  @override
  String get faceTestTitle => 'Video yüzü (test)';

  @override
  String faceTestNote(String name, int minutes) {
    return '$name adlı rehberin canlı sesiyle konuşan gerçekçi bir yüzün testi. İnternet kullanır ve bir oturum en fazla $minutes dakika sürer.';
  }

  @override
  String get faceTestStart => 'Başlat';

  @override
  String faceTestSayHello(String name) {
    return '$name adlı rehberden selam vermesini iste';
  }

  @override
  String get faceTestHelloPrompt =>
      'Lütfen beni bir iki kısa cümleyle sıcak bir şekilde karşıla ve yolculuğumda neler için yardım edebileceğini söyle.';

  @override
  String get faceTestConnecting => 'Bağlanıyor…';

  @override
  String get faceTestEnded => 'Oturum sona erdi.';

  @override
  String get faceTestUnavailable =>
      'Video yüzü şu anda kullanılamıyor. Lütfen daha sonra tekrar dene.';

  @override
  String get faceTestLimit =>
      'Bugünkü video yüzü oturumları bitti. Lütfen yarın tekrar dene.';

  @override
  String get faceTestOffline =>
      'Bağlantı yok. İnterneti kontrol edip tekrar dene.';

  @override
  String guideVoiceNote(String name) {
    return '$name çevrimiçiyken doğal bir yapay zekâ sesiyle, değilken telefonunun sesiyle konuşur.';
  }

  @override
  String convTalk(String name) {
    return '$name ile konuş';
  }

  @override
  String get convStart => 'Konuşmaya başla';

  @override
  String get convEnd => 'Sohbeti bitir';

  @override
  String get convConnecting => 'Bağlanıyor…';

  @override
  String get convListening => 'Dinliyorum… istediğin zaman konuş.';

  @override
  String convSpeaking(String name) {
    return '$name konuşuyor…';
  }

  @override
  String get convInterrupt => 'Araya gir';

  @override
  String get convEnded => 'Sohbet sona erdi.';

  @override
  String convUnavailable(String name) {
    return 'Şu anda $name ile konuşulamıyor. Lütfen daha sonra tekrar dene.';
  }

  @override
  String get convLimit => 'Bugünkü sohbetler bitti. Lütfen yarın tekrar dene.';

  @override
  String convMicDenied(String name) {
    return 'TravelBuddy için mikrofon kapalı. Bunun yerine $name adlı rehbere yazabilir veya telefon ayarlarından mikrofona izin verebilirsin.';
  }

  @override
  String convTypeHint(String name) {
    return '$name için yaz';
  }

  @override
  String get convSend => 'Gönder';

  @override
  String get convYou => 'Sen';

  @override
  String convPrivacy(String name) {
    return '$name bir yapay zekâdır. Söylediklerin yanıtlanmak üzere Google\'ın Gemini hizmetine gider; TravelBuddy sunucusu bunları almaz.';
  }

  @override
  String get walletIntro =>
      'Biletler, kartlar ve rezervasyonlar bu telefonda saklanır. İnternet olmadan açılır.';

  @override
  String get walletAdd => 'Bilet veya kart ekle';

  @override
  String get walletEmpty =>
      'Henüz bir şey yok. Yanınızda olsun diye bir bilet, kart veya rezervasyon fotoğrafı ekleyin.';

  @override
  String get walletSectionReady => 'Kullanıma hazır';

  @override
  String get walletSectionUpcoming => 'Yaklaşan';

  @override
  String get walletSectionPast => 'Kullanılmış veya süresi dolmuş';

  @override
  String get walletKindTicket => 'Bilet';

  @override
  String get walletKindPass => 'Kart';

  @override
  String get walletKindBooking => 'Rezervasyon';

  @override
  String get walletKindDocument => 'Belge';

  @override
  String get walletStatusValid => 'Geçerli';

  @override
  String get walletStatusUpcoming => 'Henüz geçerli değil';

  @override
  String get walletStatusExpired => 'Süresi doldu';

  @override
  String get walletStatusUsed => 'Kullanıldı';

  @override
  String walletExpiredBanner(String date) {
    return '$date tarihinde süresi doldu. Artık geçerli değil.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return '$date tarihinden itibaren geçerli.';
  }

  @override
  String get walletUsedBanner => 'Bunu kullanıldı olarak işaretlediniz.';

  @override
  String get walletMarkUsed => 'Kullanıldı olarak işaretle';

  @override
  String get walletMarkNotUsed => 'Kullanılmadı olarak işaretle';

  @override
  String get walletEdit => 'Düzenle';

  @override
  String get walletEditTitle => 'Bilet veya kart';

  @override
  String get walletFieldKind => 'Ne olduğu';

  @override
  String get walletFieldTitle => 'Ad';

  @override
  String get walletFieldTitleHint => 'Örneğin: Tokyo\'dan Kyoto\'ya tren';

  @override
  String get walletFieldHolder => 'Kimin için';

  @override
  String get walletFieldHolderHint => 'Sizinse boş bırakın';

  @override
  String get walletFieldNotes => 'Rezervasyon kodu, koltuk, notlar';

  @override
  String get walletDates => 'Kullanım tarihleri';

  @override
  String get walletDatesNone => 'Tarih yok';

  @override
  String get walletDatesChoose => 'Tarih seç';

  @override
  String get walletDatesClear => 'Tarihleri temizle';

  @override
  String get walletNeedTitle => 'Bir ad verin.';

  @override
  String get walletPrivacy =>
      'Yalnızca bu telefonda kalır. Fotoğraf çekildiği gibi saklanır.';

  @override
  String walletDeleteConfirm(String title) {
    return '$title ve fotoğrafı silinsin mi?';
  }

  @override
  String get walletRecovered =>
      'Kayıtlı bazı cüzdan öğeleri okunamadı ve bu telefonda ayrı tutuldu. Listeyi kontrol edip eksikleri ekleyin.';

  @override
  String get walletNoPhoto => 'Fotoğraf yok';

  @override
  String get walletPhotoHint =>
      'Yakınlaştırmak için iki parmakla açın. Okuyucu okuyamazsa ekran parlaklığını artırın.';

  @override
  String get walletDeleteWaiting =>
      'Fotoğraf hâlâ kaydediliyor, bu yüzden öğe silinmedi. Biraz sonra tekrar silmeyi deneyin.';

  @override
  String walletForHolder(String name) {
    return '$name için';
  }

  @override
  String walletDatesFrom(String date) {
    return '$date tarihinden itibaren';
  }

  @override
  String walletDatesUntil(String date) {
    return '$date tarihine kadar';
  }

  @override
  String interpIntro(String name) {
    return 'Sırayla, her seferinde bir cümle konuşun. $name her cümleyi diğer dilde sesli ve ekranda söyler.';
  }

  @override
  String get interpYouSpeak => 'Siz konuşuyorsunuz';

  @override
  String get interpTheySpeak => 'Karşı taraf konuşuyor';

  @override
  String get interpChoose => 'Dil seçin';

  @override
  String get interpSwap => 'Dilleri değiştir';

  @override
  String get interpSame => 'İki farklı dil seçin.';

  @override
  String get interpStart => 'Çeviriye başla';

  @override
  String get interpHeard => 'Duyulan';

  @override
  String get interpTranslation => 'Çeviri';

  @override
  String get interpTypeHint => 'Çevirmek için yazın';

  @override
  String interpPrivacy(String name) {
    return '$name bir yapay zekâdır ve hata yapabilir: tıbbi, hukuki veya güvenlikle ilgili konularda bir uzmana danışın. Söylenenler çevrilmek üzere Google\'ın Gemini\'sine gider; TravelBuddy\'nin sunucusu bunları almaz.';
  }

  @override
  String get tripFindFlights => 'Uçuş ara';

  @override
  String get tripFindStays => 'Konaklama ara';

  @override
  String get tripHandoffNote =>
      'Sağlayıcının kendi sitesini açar. Fiyatlar, rezervasyon ve ödeme onlara aittir; TravelBuddy rezervasyonun parçası değildir.';

  @override
  String get tripHandoffFailed => 'Site açılamadı. Lütfen tekrar deneyin.';

  @override
  String get budgetTitle => 'Gezi bütçesi';

  @override
  String get budgetOpen => 'Bütçe';

  @override
  String budgetCardTotal(String amount) {
    return 'Bütçe: $amount';
  }

  @override
  String get budgetCardNoDates => 'Bütçe belirlendi: toplam için tarih ekleyin';

  @override
  String get budgetIntro =>
      'Kendi tahminleriniz, tek para biriminde. TravelBuddy bunları tam olarak toplar; rezervasyon sitelerindeki fiyatlar farklı olabilir.';

  @override
  String get budgetCurrency => 'Para birimi';

  @override
  String get budgetFlights => 'Uçuşlar, kişi başı';

  @override
  String get budgetStay => 'Konaklama, gecelik';

  @override
  String get budgetTransport => 'Yerel ulaşım, kişi başı günlük';

  @override
  String get budgetFood => 'Yemek, kişi başı günlük';

  @override
  String get budgetActivities => 'Etkinlikler ve biletler, toplam';

  @override
  String budgetMargin(int percent) {
    return 'Beklenmedik giderler için pay: %$percent';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gece',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Ara toplam';

  @override
  String budgetMarginLine(int percent) {
    return 'Pay %$percent';
  }

  @override
  String get budgetTotal => 'Toplam';

  @override
  String get budgetNeedDates =>
      'Geceleri ve günleri saymak için gezi tarihlerini ekleyin.';

  @override
  String get budgetRemove => 'Bütçeyi kaldır';

  @override
  String get budgetBadAmount => '100.000.000\'a kadar tam sayılar kullanın.';

  @override
  String get convTapToTalk => 'Konuşmak için dokunun';

  @override
  String get convTapToTalkHint =>
      'Gürültülü yerler için: mikrofon yalnızca «Konuş» ile «Bitti» arasında kayıt yapar.';

  @override
  String get convSpeak => 'Konuş';

  @override
  String get convDone => 'Bitti';

  @override
  String get convTapToSpeakStatus => 'Hazır olduğunuzda «Konuş»a dokunun.';

  @override
  String get interpShowCard => 'Tam ekran göster';

  @override
  String get privacyTitle => 'Verileriniz ve gizliliğiniz';

  @override
  String get privacySubtitle =>
      'Bu telefonda ne kalır, ne dışarı çıkar ve nasıl silinir';

  @override
  String get privacyOnPhone => 'Yalnızca bu telefonda saklanır';

  @override
  String privacyMemories(String name) {
    return '$name neleri hatırlıyor';
  }

  @override
  String get privacyLeaves =>
      'Telefonunuzdan yalnızca kullandığınızda çıkanlar';

  @override
  String privacyLina(String name) {
    return '$name ile konuşma ve Tercüman: söyledikleriniz yanıtlanmak veya çevrilmek üzere Google\'ın Gemini\'ına gider; $name size yanıt vermek için uygulamadan okuduklarıyla birlikte (bir seyahat, bilet, ilaç veya hatırladıkları gibi). TravelBuddy\'nin sunucusu bunu almaz.';
  }

  @override
  String privacyFace(String name) {
    return '$name adlı rehberin video yüzü: yalnızca $name adlı rehberin kendi sesi, yüzünü hareket ettiren Simli\'ye gider. Sizin sesiniz gitmez.';
  }

  @override
  String get privacyServer =>
      'TravelBuddy\'nin sunucusu: günlük kullanımı saymak için rastgele bir kurulum kodu. Ad, gezi veya söz yok.';

  @override
  String get privacyBooking =>
      'Uçuş ve konaklama bulma: aradığınız şey (yerler, tarihler, yolcu sayısı) TravelBuddy\'nin sunucusu üzerinden seyahat sağlayıcısı Duffel\'a gider; bir rezervasyon bağlantısı dokunduğunuzda bunu doğrudan o siteye gönderir. Uygulamada rezervasyon yaptığınızda yolcuların adları, doğum tarihleri, e-postası ve telefonu aynı yoldan Duffel\'a ve havayolu ya da otele gider. Sunucumuz bunların hiçbirini saklamaz.';

  @override
  String get privacyNoTracking => 'Reklam yok, izleme yok, analiz yok.';

  @override
  String get privacyPermissions => 'İzinler';

  @override
  String get privacyPermissionsText =>
      'Mikrofon, kamera, fotoğraflar ve bildirimler ilk gerektiğinde istenir. İstediğiniz zaman değiştirebilirsiniz.';

  @override
  String get privacyOpenSettings => 'Telefon ayarlarını aç';

  @override
  String get privacyDelete => 'Her şeyi sil';

  @override
  String get privacyDeleteText =>
      '«Yalnızca bu telefonda saklanır» altında listelenen her şeyi fotoğrafları, hatırlatıcıları ve yedek kopyalarıyla siler. Ayarlar kalır.';

  @override
  String get privacyDeleteConfirm =>
      'Bu telefondaki her şey silinsin mi? Bu geri alınamaz.';

  @override
  String get privacyDeleted => 'Her şey silindi.';

  @override
  String get rideTitle => 'Yolculuk kayıtları';

  @override
  String get rideSubtitle =>
      'Taksiye veya araç çağırma aracına binmeden önce: fotoğrafı ve plakası, paylaşmaya hazır.';

  @override
  String get rideAdd => 'Yolculuk kaydet';

  @override
  String get rideEmpty =>
      'Kayıtlı yolculuk yok. Binmeden önce aracın fotoğrafını çekin ve plakasını not edin.';

  @override
  String get ridePlate => 'Plaka';

  @override
  String get rideCar => 'Araç: renk, marka, şirket';

  @override
  String get rideDriver => 'Sürücünün adı, görünüyorsa';

  @override
  String get rideNeedPlate => 'Plakayı girin.';

  @override
  String get rideShare => 'Biriyle paylaş';

  @override
  String rideShareText(String time, String plate) {
    return 'Saat $time yolculuğu: plaka $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Araç: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Sürücü: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Bu telefonda $days gün saklanır, sonra silinir. Yalnızca Paylaş\'a dokunduğunuzda paylaşılır.';
  }

  @override
  String get rideDeleteConfirm => 'Bu yolculuk kaydı ve fotoğrafı silinsin mi?';

  @override
  String get meetTitle => 'Buluşma noktası';

  @override
  String get meetHint =>
      'Kalabalık bir yerde, ayrılırsanız buluşacağınız yeri seçin. Bitene kadar her çocuk kartında gösterilir.';

  @override
  String get meetSet => 'Buluşma noktası belirle';

  @override
  String get meetChange => 'Değiştir';

  @override
  String get meetRemove => 'Kaldır';

  @override
  String get meetPlace => 'Nerede buluşulacak';

  @override
  String get meetPlaceHint => 'Örneğin: ana salondaki büyük saatin altında';

  @override
  String get meetNote => 'Nasıl bulunur (isteğe bağlı)';

  @override
  String get meetUntil => 'Gösterileceği süre';

  @override
  String get meetUntil2h => 'Şu andan 2 saat';

  @override
  String get meetUntil4h => 'Şu andan 4 saat';

  @override
  String get meetUntilToday => 'Bugünün sonu';

  @override
  String get meetUntilTomorrow => 'Yarının sonu';

  @override
  String get meetNeedPlace => 'Nerede buluşacağınızı yazın.';

  @override
  String meetActive(String time) {
    return '$time saatine kadar';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Buluşma noktası: $place';
  }

  @override
  String get costTitle => 'Ortak giderler';

  @override
  String get costOpen => 'Giderler';

  @override
  String costCardTotal(String amount) {
    return 'Harcanan: $amount';
  }

  @override
  String get costIntro =>
      'Grubun harcadığı, seçtiğiniz kişiler arasında eşit bölünür. TravelBuddy tam olarak toplar ve kimin kime borçlu olduğunu gösterir.';

  @override
  String get costAdd => 'Gider ekle';

  @override
  String get costEmpty => 'Henüz gider yok.';

  @override
  String get costTotal => 'Toplam harcanan';

  @override
  String costOfBudget(String amount) {
    return '$amount bütçenin';
  }

  @override
  String costSettleIn(String currency) {
    return '$currency ile hesaplaşılır';
  }

  @override
  String get costPeople => 'Kim ödedi, kim borçlu';

  @override
  String costGetsBack(String amount) {
    return '$amount geri alacak';
  }

  @override
  String costOwes(String amount) {
    return '$amount borçlu';
  }

  @override
  String get costEven => 'Ödeşik';

  @override
  String get costSettle => 'Hesaplaşmak için';

  @override
  String costPays(String from, String to, String amount) {
    return '$from, $to kişisine $amount öder';
  }

  @override
  String get costAllSettled => 'Herkes ödeşik.';

  @override
  String get costEditTitle => 'Gider';

  @override
  String get costWhat => 'Ne içindi';

  @override
  String get costAmount => 'Tutar';

  @override
  String costRate(String from, String to) {
    return '1 $from kaç $to';
  }

  @override
  String costRateNote(String date) {
    return 'Kuru $date tarihinde siz girdiniz.';
  }

  @override
  String costRateNeeded(String currency) {
    return '$currency için kuru girin.';
  }

  @override
  String get costPaidBy => 'Ödeyen';

  @override
  String get costSplit => 'Paylaşanlar';

  @override
  String get costKind => 'Tür';

  @override
  String get costKindFlights => 'Uçuşlar';

  @override
  String get costKindStay => 'Konaklama';

  @override
  String get costKindTransport => 'Ulaşım';

  @override
  String get costKindFood => 'Yemek';

  @override
  String get costKindActivities => 'Etkinlikler';

  @override
  String get costKindOther => 'Diğer';

  @override
  String get costNeedTitle => 'Ne için olduğunu yazın.';

  @override
  String get costBadAmount => '12,50 gibi bir tutar girin.';

  @override
  String get costNeedSplit => 'Kimlerin paylaşacağını seçin.';

  @override
  String get costDeleteConfirm => 'Bu gider kaldırılsın mı?';

  @override
  String get costGetsBackShort => 'Geri alacak';

  @override
  String get costOwesShort => 'Borçlu';

  @override
  String get helpMoreDetails => 'Diğer numaralar';

  @override
  String linaDidChange(String name) {
    return '$name bu değişikliği yaptı.';
  }

  @override
  String get tripPlan => 'Plan';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Nasıl gidilir';

  @override
  String planDay(int n) {
    return '$n. gün';
  }

  @override
  String planNote(String name, String date) {
    return '$name $date tarihinde araştırdı. Yerler, saatler ve fiyatlar değişebilir: rezervasyondan veya gitmeden önce kontrol edin.';
  }

  @override
  String get planSources => 'Kaynaklar';

  @override
  String get convSearchSuggestions => 'Google arama önerileri';

  @override
  String get planRemove => 'Planı kaldır';

  @override
  String get hereTitle => 'Neredesiniz';

  @override
  String get hereSubtitle =>
      'Yeriniz ve bir harita bağlantısı; şoföre göstermek veya paylaşmak için';

  @override
  String hereWithin(int meters) {
    return 'Yaklaşık $meters m hassasiyetle';
  }

  @override
  String hereAt(String time) {
    return '$time itibarıyla bulundu';
  }

  @override
  String get hereOpenMaps => 'Haritalar\'da aç';

  @override
  String get hereShare => 'Paylaş';

  @override
  String get hereUpdate => 'Tekrar bul';

  @override
  String get hereOff =>
      'Bu telefonda konum kapalı. Nerede olduğunuzu görmek için açın.';

  @override
  String get hereDenied =>
      'TravelBuddy konumunuzu kullanamıyor. Telefon ayarlarından izin verebilirsiniz.';

  @override
  String get hereFailed =>
      'Konumunuz bulunamadı. Tekrar deneyin, mümkünse açık alanda.';

  @override
  String get hereOpenSettings => 'Ayarları aç';

  @override
  String get hereFinding => 'Nerede olduğunuz bulunuyor…';

  @override
  String privacyLocation(String name) {
    return 'Neredesiniz: yalnızca siz veya $name sorduğunda, sorunuzla birlikte Google\'ın Gemini\'sine gönderilir; hiçbir sunucuda saklanmaz.';
  }

  @override
  String convShowLina(String name) {
    return '$name görsün';
  }

  @override
  String get convPhotoTake => 'Fotoğraf çek';

  @override
  String get convPhotoChoose => 'Fotoğraf seç';

  @override
  String get convPhotoPrompt =>
      'Bu fotoğrafa bak; ne anlama geldiğini ve ne yapmam gerektiğini söyle.';

  @override
  String convPhotoShown(String name) {
    return '$name buna bakıyor';
  }

  @override
  String privacyCamera(String name) {
    return '$name görsün diye gösterdiğiniz fotoğraflar: yalnızca Göster\'e dokunduğunuzda Google\'ın Gemini\'sine gönderilir, asla saklanmaz.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Video yüz: $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Kapalı: sesi daha erken başlar ve zayıf bağlantıda da akıcı kalır.';

  @override
  String get dirTitle => 'Yol tarifi';

  @override
  String get dirFrom => 'Nereden';

  @override
  String get dirTo => 'Nereye';

  @override
  String get dirFromHere => 'Şu an bulunduğunuz yer';

  @override
  String get dirModeDriving => 'Araba veya taksi';

  @override
  String get dirModeWalking => 'Yürüyerek';

  @override
  String get dirModeTransit => 'Toplu taşıma';

  @override
  String get dirModeBicycling => 'Bisiklet';

  @override
  String get dirShare => 'Rotayı paylaş';

  @override
  String dirNote(String name) {
    return '$name öneriyor';
  }

  @override
  String get dirMapsNote =>
      'Harita, trafik ve süreler harita uygulamanızda açılır.';

  @override
  String walletShareTip(String name) {
    return 'E-postadaki veya Dosyalar\'daki biletleri TravelBuddy\'ye paylaşın ya da kameraya tutun: $name görsün.';
  }

  @override
  String get dirMapByGoogle => 'Rota: Google';

  @override
  String dirMinutes(int n) {
    return '$n dk';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h sa $m dk';
  }

  @override
  String get placeDirections => 'Yol tarifi';

  @override
  String placePhotoBy(String author) {
    return 'Fotoğraf: $author';
  }

  @override
  String get placePhotosGoogle =>
      'Fotoğraflar ve yer bilgileri: Google Haritalar';

  @override
  String privacyMaps(String name) {
    return '$name adlı rehberin gösterdiği yerler ve rotalar: yer adı ya da rotanın iki ucu sunucumuz üzerinden Google Haritalar\'a gider, Google\'ın fotoğrafları ve haritası Google\'dan yüklenir; hiçbir şey saklanmaz.';
  }

  @override
  String get extraTraffic => 'Trafik polisi';

  @override
  String get extraTourist => 'Turist yardımı';

  @override
  String get extraNonEmergency => 'Polis, acil değil';

  @override
  String get extraMunicipal => 'Yerel polis';

  @override
  String get extraCoastGuard => 'Sahil güvenlik';

  @override
  String get extraSea => 'Denizde kurtarma';

  @override
  String get extraMountain => 'Dağda kurtarma';

  @override
  String get extraSearchRescue => 'Arama kurtarma';

  @override
  String get extraCivil => 'Sivil savunma';

  @override
  String get extraGas => 'Gaz kaçağı';

  @override
  String get extraElectricity => 'Elektrik kesintisi';

  @override
  String get extraWater => 'Su arızası';

  @override
  String get extraPoison => 'Zehir danışma';

  @override
  String get extraRoad => 'Yol yardımı';

  @override
  String get extraChildren => 'Çocuk yardım hattı';

  @override
  String get extraCrisis => 'Kriz hattı';

  @override
  String get extraViolence => 'Aile içi şiddet';

  @override
  String get extraDoctor => 'Doktor, acil değil';

  @override
  String get extraForest => 'Orman yangını';

  @override
  String get extraDeaf => 'İşitme engelliler için metin veya SMS';

  @override
  String get extraMobile => 'Cep telefonundan';

  @override
  String get extraSourceEnglish => 'Kaynaktan daha fazlası, İngilizce';

  @override
  String talkLimitNext(String time) {
    return 'Bugünkü sohbetler bitti. Yenileri $time itibarıyla başlıyor.';
  }

  @override
  String get talkLimitStill => 'Bunlar sohbet olmadan, çevrimdışı da çalışır:';

  @override
  String get talkLimitHelp => 'Acil durum numaraları';

  @override
  String get talkLimitWallet => 'Biletleriniz ve belgeleriniz';

  @override
  String get talkLimitToday => 'Bugünün planı';

  @override
  String convLeft(int count) {
    return 'Bugün kalan sohbet: $count';
  }

  @override
  String get extraAdvice => 'Acil durum danışma hattı';

  @override
  String helpDialKeypad(String number) {
    return '$number kopyalandı. iPhone, # veya * içeren numaraları yalnızca tuş takımından arar: Telefon\'u açın, yapıştırın ve arayın.';
  }

  @override
  String get extraFreeCall => 'Ücretsiz arama';

  @override
  String get extraPaidCall => 'Arama ücretli';

  @override
  String get photoCameraOff =>
      'TravelBuddy için kamera kapalı. Bunun yerine bir fotoğraf seçin ya da telefonun ayarlarında kameraya izin verin.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy fotoğraflarınızı göremiyor. Bunun yerine fotoğraf çekin ya da telefonun ayarlarında fotoğraflara izin verin.';

  @override
  String get walletPhotoAdd => 'Fotoğrafını ekleyin';

  @override
  String get walletSectionDetails => 'Ayrıntılar';

  @override
  String get medYourPlans => 'İlaçlarınız';

  @override
  String get flightsTitle => 'Uçuşlar';

  @override
  String get flightsFrom => 'Nereden';

  @override
  String get flightsTo => 'Nereye';

  @override
  String get flightsChoosePlace => 'Bir havalimanı veya şehir seçin';

  @override
  String get flightsPlaceHint => 'Şehir veya havalimanı';

  @override
  String get flightsPlaceNone => 'Bu adda havalimanı veya şehir yok.';

  @override
  String get flightsSwap => 'Nereden ve nereye\'yi değiştir';

  @override
  String get flightsDates => 'Tarihler';

  @override
  String get flightsDepart => 'Gidiş';

  @override
  String get flightsReturn => 'Dönüş';

  @override
  String get flightsOneWay => 'Tek yön yap';

  @override
  String get flightsAddReturn => 'Dönüş uçuşu ekle';

  @override
  String get flightsWho => 'Yolcular';

  @override
  String get flightsAdults => 'Yetişkin';

  @override
  String flightsChildAge(int number) {
    return '$number. çocuğun yaşı';
  }

  @override
  String get flightsAddChild => 'Çocuk ekle';

  @override
  String get flightsRemoveChild => 'Bu çocuğu kaldır';

  @override
  String get flightsCabin => 'Kabin';

  @override
  String get flightsCabinEconomy => 'Ekonomi';

  @override
  String get flightsCabinPremium => 'Premium ekonomi';

  @override
  String get flightsCabinBusiness => 'Business';

  @override
  String get flightsCabinFirst => 'First';

  @override
  String get flightsNonstop => 'Yalnızca aktarmasız';

  @override
  String get flightsSearch => 'Uçuş ara';

  @override
  String get flightsNeedPlaces => 'Nereden nereye uçacağınızı seçin.';

  @override
  String get flightsPaidToProvider =>
      'Fiyatlar doğrudan havayollarından gelir, vergi ve ücretler dahildir. Ödeme, rezervasyon ortağımız aracılığıyla havayoluna gider.';

  @override
  String get flightsSearching => 'Havayollarından fiyat soruluyor…';

  @override
  String get flightsNone => 'Eşleşen uçuş yok.';

  @override
  String get flightsNoneHint =>
      'Başka tarihler veya yakın bir havalimanı deneyin ya da aktarmaya izin verin.';

  @override
  String get flightsSortCheapest => 'En ucuz';

  @override
  String get flightsSortFastest => 'En hızlı';

  @override
  String get flightsSortEarliest => 'En erken';

  @override
  String get flightsNonstopLabel => 'Aktarmasız';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktarma',
      one: '1 aktarma',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yolcu',
      one: '1 yolcu',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıtlı bagaj',
      one: '1 kayıtlı bagaj',
      zero: 'Kayıtlı bagaj yok',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kabin bagajı',
      one: '1 kabin bagajı',
      zero: 'Kabin bagajı yok',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'İade edilebilir';

  @override
  String get flightsNotRefundable => 'İade edilemez';

  @override
  String get flightsTotalIncluded =>
      'Herkes için toplam, vergi ve ücretler dahil';

  @override
  String get flightsTestMode =>
      'Test modu: sağlayıcının test havayolundan örnek fiyatlar. Gerçekte hiçbir şey rezerve edilmez veya ücretlendirilmez.';

  @override
  String get flightsOff =>
      'TravelBuddy\'de uçuş arama şu anda kullanılamıyor. Google Flights bu tarihlerle hazır.';

  @override
  String get flightsLimit =>
      'Bugünkü uçuş aramalarınızı kullandınız. Yarın tekrar deneyin.';

  @override
  String get flightsOffline =>
      'Havayolları yanıt vermiyor. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get flightsRetry => 'Tekrar dene';

  @override
  String get flightsOpenGoogle => 'Google Flights\'ı aç';

  @override
  String get flightsOfferGone =>
      'Bu fiyat artık geçerli değil. Güncel fiyatlar için tekrar arayın.';

  @override
  String get flightsRefused =>
      'Havayolu bu bilgileri kabul etmedi. İsimleri ve doğum tarihini kontrol edin.';

  @override
  String get flightsUnconfirmed =>
      'Havayolunun yanıtı ulaşmadı. Tekrar denemeden önce e-postanızda bir onay olup olmadığına bakın.';

  @override
  String get flightsBookingOff =>
      'TravelBuddy içinde rezervasyon yakında açılıyor. O zamana kadar bu fiyatı havayolundan veya Google Flights\'tan rezerve edin.';

  @override
  String get flightsSearchAgain => 'Tekrar ara';

  @override
  String get flightsReview => 'Gözden geçir ve rezerve et';

  @override
  String get flightsTotalToPay => 'Ödenecek toplam';

  @override
  String flightsTaxIncluded(String amount) {
    return '$amount vergi ve ücret dahil';
  }

  @override
  String get flightsCheckingPrice => 'Fiyat havayolunda kontrol ediliyor…';

  @override
  String flightsPriceChecked(String time) {
    return 'Fiyat havayolunda $time itibarıyla kontrol edildi';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'Fiyat $was tutarından $now tutarına değişti. Rezervasyondan önce kontrol edin.';
  }

  @override
  String get flightsOutbound => 'Gidiş';

  @override
  String flightsLayover(String time, String place) {
    return '$place aktarması için $time';
  }

  @override
  String flightsOperatedBy(String airline) {
    return '$airline tarafından işletilir';
  }

  @override
  String get flightsRules => 'Bagaj ve kurallar';

  @override
  String get flightsChanges => 'Değişiklik';

  @override
  String get flightsRefunds => 'İade';

  @override
  String get flightsRuleYes => 'İzin var';

  @override
  String flightsRuleFee(String amount) {
    return 'İzin var, ücret $amount';
  }

  @override
  String get flightsRuleNo => 'İzin yok';

  @override
  String get flightsRuleAsk => 'Havayoluna sorun';

  @override
  String flightsTraveler(int number) {
    return '$number. yolcu';
  }

  @override
  String get flightsAdult => 'Yetişkin';

  @override
  String get flightsChild => 'Çocuk';

  @override
  String get flightsNamesAsPassport =>
      'İsimler pasaporttakiyle birebir aynı olmalı.';

  @override
  String get flightsTitleField => 'Unvan';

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
  String get flightsGivenNames => 'Adlar';

  @override
  String get flightsFamilyName => 'Soyadı';

  @override
  String get flightsBornOn => 'Doğum tarihi';

  @override
  String get flightsSex => 'Cinsiyet, pasaporttaki gibi';

  @override
  String get flightsFemale => 'Kadın';

  @override
  String get flightsMale => 'Erkek';

  @override
  String get flightsContact => 'Havayolu için iletişim';

  @override
  String get flightsContactHint =>
      'Havayolu tarife değişikliklerini ve gecikmeleri buraya gönderir.';

  @override
  String get flightsEmail => 'E-posta';

  @override
  String get flightsPhone => 'Ülke koduyla cep telefonu';

  @override
  String get flightsAccept =>
      'İsimleri kontrol ettim ve havayolunun taşıma koşullarını kabul ediyorum.';

  @override
  String get flightsConditions => 'Havayolunun taşıma koşulları';

  @override
  String get flightsMissing =>
      'Rezervasyon için her yolcunun bilgilerini doldurun.';

  @override
  String get flightsBadEmail => 'Geçerli bir e-posta adresi girin.';

  @override
  String get flightsBadPhone => 'Cep telefonunu + ve ülke koduyla girin.';

  @override
  String get flightsAcceptFirst =>
      'Havayolunun koşullarını kabul etmek için kutuyu işaretleyin.';

  @override
  String flightsBook(String amount) {
    return '$amount karşılığında rezerve et';
  }

  @override
  String get flightsBooking => 'Havayolunda rezervasyon yapılıyor…';

  @override
  String get flightsBooked => 'Rezervasyonunuz tamam';

  @override
  String get flightsReference => 'Rezervasyon kodu';

  @override
  String flightsReferenceHint(String airline) {
    return '$airline ile check-in yapmak ve rezervasyonu yönetmek için kullanın.';
  }

  @override
  String get flightsCopy => 'Rezervasyon kodunu kopyala';

  @override
  String get flightsCopied => 'Rezervasyon kodu kopyalandı';

  @override
  String get flightsTotalPaid => 'Ödenen toplam';

  @override
  String get flightsSavedWallet =>
      'Rezervasyon koduyla Cüzdanınıza kaydedildi.';

  @override
  String get flightsDone => 'Bitti';

  @override
  String flightsWalletTitle(String from, String to) {
    return '$from - $to uçuşu';
  }

  @override
  String get flightsTestBooking => 'Test rezervasyonu: gerçek bilet değildir.';

  @override
  String flightsHours(int h) {
    return '$h sa';
  }

  @override
  String get travelerChild => '18 yaşından küçük çocuk';

  @override
  String get travelerChildAge => 'Bugünkü yaşı';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age yaş',
      zero: '1 yaşından küçük',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age yaş';
  }

  @override
  String get staysTitle => 'Oteller';

  @override
  String get staysWhere => 'Nerede kalınacak';

  @override
  String get staysChoosePlace => 'Bir şehir veya bölge seçin';

  @override
  String get staysSearch => 'Otel ara';

  @override
  String get staysNeedPlace => 'Nerede kalmak istediğinizi seçin.';

  @override
  String get staysTooLong => 'Bir konaklama en fazla 30 gece olabilir.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gece',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oda',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Oda sayısı';

  @override
  String get staysPaidToProvider =>
      'Fiyatlar doğrudan otellerden, tüm konaklama için gelir. Ödeme, rezervasyon ortağımız aracılığıyla otele gider.';

  @override
  String get staysSearching => 'Otellere fiyat soruluyor…';

  @override
  String get staysTestMode =>
      'Test modu: sağlayıcının test sistemindeki örnek oteller. Gerçekte hiçbir şey rezerve edilmez veya ücretlendirilmez.';

  @override
  String get staysSortRating => 'En yüksek puanlı';

  @override
  String get staysNone =>
      'Bu tarihlerde burada otel bulunamadı. Başka tarihler veya yakın bir bölge deneyin.';

  @override
  String get staysOpenBookingCom => 'Booking.com\'u aç';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights gece için toplam, vergiler dahil',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount otelde';
  }

  @override
  String staysStars(int count) {
    return '$count yıldızlı otel';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yorum',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Oda seçin';

  @override
  String staysCheckInAfter(String time) {
    return 'Giriş $time itibarıyla';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Çıkış en geç $time';
  }

  @override
  String get staysNoRooms =>
      'Bu tarihlerde boş oda kalmadı. Başka tarihler veya başka bir otel deneyin.';

  @override
  String get staysRoom => 'Oda';

  @override
  String get staysLocalTimes => 'Saatler telefonunuzun saat diliminde.';

  @override
  String get staysRoomOnly => 'Sadece oda';

  @override
  String get staysBreakfast => 'Kahvaltı dahil';

  @override
  String get staysHalfBoard => 'Kahvaltı ve akşam yemeği dahil';

  @override
  String get staysFullBoard => 'Tüm öğünler dahil';

  @override
  String get staysAllInclusive => 'Her şey dahil';

  @override
  String staysFreeCancelUntil(String when) {
    return '$when tarihine kadar ücretsiz iptal';
  }

  @override
  String get staysPartRefund => 'Kısmen iade edilebilir';

  @override
  String get staysNoRefund => 'İade edilemez';

  @override
  String get staysPayAtHotel => 'Otelde ödeme';

  @override
  String get staysChoose => 'Bu odayı seç';

  @override
  String get staysYourStay => 'Konaklamanız';

  @override
  String get staysCancellation => 'İptal';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$when öncesi iptalde $amount iade';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Ayrıca otelde $amount ödenir (örneğin şehir vergisi)';
  }

  @override
  String get staysChecking => 'Fiyat otelle kontrol ediliyor…';

  @override
  String staysChecked(String time) {
    return 'Fiyat otelle $time saatinde kontrol edildi';
  }

  @override
  String get staysBookingSoon =>
      'TravelBuddy içinde rezervasyon yakında açılıyor. O zamana kadar bu odayı Booking.com\'da ayırtın; tarihleriniz ve misafirleriniz dolu.';

  @override
  String get staysPayAtHotelNote =>
      'Bu fiyat otelde ödenir, bu yüzden otelle ayırtılır: Booking.com\'da tarihleriniz ve misafirleriniz dolu.';

  @override
  String get staysLeadGuest => 'Misafir';

  @override
  String get staysLeadGuestHint =>
      'Oda bu isme ayırtılır. Giriş için aynı isimde bir kimlik getirin.';

  @override
  String get staysRequests => 'Otelden istekler (isteğe bağlı)';

  @override
  String get staysRequestsHint =>
      'Örneğin sessiz bir oda veya geç varış. Sağlık bilgisi yazmayın.';

  @override
  String get staysAccept =>
      'İsmi ve tarihleri kontrol ettim, otelin iptal koşullarını kabul ediyorum.';

  @override
  String get staysAcceptFirst =>
      'İsmi, tarihleri ve iptal koşullarını onaylamak için kutuyu işaretleyin.';

  @override
  String get staysOtherRooms => 'Diğer odalar';

  @override
  String get staysBooking => 'Otelle rezervasyon yapılıyor…';

  @override
  String get staysReferenceHint =>
      'Girişte gösterin ve otelle rezervasyonu yönetmek için kullanın.';

  @override
  String get staysTestBooking =>
      'Test rezervasyonu: gerçek bir rezervasyon değil.';

  @override
  String get planNone => 'Bu gezinin planı yok';

  @override
  String planNoneBody(String name) {
    return '$name adlı rehberden planlamasını isteyin: planı, kaynaklarıyla birlikte burada görünür.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Siz ödersiniz: $to, $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from size öder: $amount';
  }

  @override
  String get hereTypeLabel => 'Ya da nerede olduğunuzu yazın';

  @override
  String get hereTypeHint =>
      'Şehriyle birlikte bir cadde, istasyon veya simge yapı';

  @override
  String get hereTypeUse => 'Bu yeri kullan';

  @override
  String hereTypedNote(String name) {
    return 'Bu yeri siz yazdınız. Telefonun konumuna izin verilene kadar $name bunu kullanır.';
  }

  @override
  String get hereTypeAgain => 'Başka bir yer yazın';

  @override
  String get tripDraftRestored =>
      'TravelBuddy kapandığında bu geziyi ekliyordunuz. Girdiğiniz her şey hâlâ burada.';

  @override
  String get tripDraftStartOver => 'Baştan başla';

  @override
  String get rideIdPhoto => 'Sürücünün kimlik kartı (isteğe bağlı)';

  @override
  String get rideIdPhotoNote =>
      'Sürücülerin kimlik kartı gösterdiği yerlerde, fotoğrafı aracı yeniden bulmanız gerekirse işe yarar.';

  @override
  String get ridePlace => 'Bindiğiniz yer (isteğe bağlı)';

  @override
  String rideSharePlace(String place) {
    return 'Biniş yeri: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name onayınızı bekliyor';
  }

  @override
  String get tapConfirm => 'Onayla';

  @override
  String get tapNotNow => 'Şimdi değil';

  @override
  String get tapRemember => 'Bunu hatırla';

  @override
  String get tapForgetAll => 'Hatırlanan her şeyi unut';

  @override
  String get tapAddTraveler => 'Seyahate yolcu ekle';

  @override
  String get tapDeleteTrip => 'Bu seyahati sil';

  @override
  String get tapSaveWallet => 'Cüzdana kaydet';

  @override
  String get tapMarkUsed => 'Kullanıldı olarak işaretle';

  @override
  String get tapMarkNotUsed => 'Kullanılmadı olarak işaretle';

  @override
  String get tapDeleteWallet => 'Cüzdandan sil';

  @override
  String get tapSaveChildCard => 'Çocuk kartını kaydet';

  @override
  String get tapDeleteChildCard => 'Çocuk kartını sil';

  @override
  String get tapConfirmMedicine => 'İlacı onayla ve hatırlatıcılarını aç';

  @override
  String get tapDeleteMedicine => 'İlacı ve geçmişini sil';

  @override
  String get tapRecordDose => 'Dozu kaydet';

  @override
  String get tapMedicineNames =>
      'Hatırlatıcılarda ilaç adlarının gösterimini değiştir';

  @override
  String get tapSetting => 'Bir ayarı değiştir';

  @override
  String get tapDeleteAll => 'Bu telefondaki her şeyi sil';

  @override
  String get tapDiscardSetAside => 'Kurtarmadan sonra saklanan kopyayı sil';

  @override
  String get tapGoAhead => 'Devam et';

  @override
  String get lostTitle => 'Kaybolan cüzdan veya kartlar';

  @override
  String get lostSubtitle => 'Sakin adımlar, sırayla';

  @override
  String get lostIntro => 'Her seferinde bir adım. Biten adıma dokunun.';

  @override
  String get lostDanger =>
      'Tehlikede misiniz ya da yaralı mısınız? Önce acil durum numarasını arayın.';

  @override
  String get lostEmergencyNumbers => 'Acil durum numaraları';

  @override
  String get lostFindPolice => 'En yakın karakol';

  @override
  String get lostStepSearch =>
      'Çantalarınıza ve ceplerinize bakın, sonra en son nerede ödeme yaptığınızı düşünün. Bir mağaza ya da taksiyse onları arayın.';

  @override
  String get lostStepBlock =>
      'Cüzdan bulunabilecek olsa bile kartlarınızı şimdi bloke edin: bankanızın uygulamasından ya da web sitesindeki telefon numarasından.';

  @override
  String get lostStepPolice =>
      'En yakın karakola bildirin ve bir tutanak numarası isteyin: bankalar ve sigortacılar bunu sorar.';

  @override
  String get lostStepPassport =>
      'Pasaportunuz ya da kimliğiniz içindeyse, yenisi için ülkenizin büyükelçiliği ya da konsolosluğuyla iletişime geçin.';

  @override
  String get lostStepWallet =>
      'TravelBuddy Cüzdan\'ındaki biletleriniz, kartlarınız ve rezervasyonlarınız hâlâ bu telefonda.';

  @override
  String get tapKeepsPhoto => 'Gösterdiğiniz fotoğraf asıl olarak saklanır.';

  @override
  String get staysWho => 'Misafirler';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count misafir',
      one: '1 misafir',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing =>
      'Rezervasyon için misafirin adını ve soyadını yazın.';

  @override
  String get privacyExport => 'Verilerimi dışa aktar';

  @override
  String privacyExportText(String name) {
    return 'Gezilerinizi, yol arkadaşlarınızı, cüzdanınızı, çocuk kartlarını, yolculukları, ilaçları ve $name adlı rehberin hatırladıklarını fotoğraflarıyla birlikte içeren bir dosya. Nereye kaydedeceğinizi veya göndereceğinizi siz seçersiniz; TravelBuddy onu hiçbir yere göndermez.';
  }

  @override
  String get privacyExportSubject => 'TravelBuddy verilerim';

  @override
  String get privacyExportFailed => 'Dosya oluşturulamadı. Tekrar deneyin.';

  @override
  String get familyTitle => 'Aile ihtiyaçları';

  @override
  String get familySubtitle =>
      'Yakındaki tuvalet, bebek bakım ve emzirme odaları';

  @override
  String get familyIntro =>
      'Her düğme harita uygulamanızı yakınınızdakilerle açar. Çalışma saatleri, erişim ve yorumlar harita uygulamasının gösterdiği gibidir; orada kontrol edin.';

  @override
  String get familyOpensMaps => 'Harita uygulamanızı yakında açar';

  @override
  String get familyToilets => 'Tuvalet';

  @override
  String get familyChanging => 'Bebek bakım odası';

  @override
  String get familyNursing => 'Emzirme odası';

  @override
  String get familyPharmacy => 'Eczane';

  @override
  String get familyPlayground => 'Oyun parkı';

  @override
  String get familyFood => 'Aileye uygun yemek yerleri';

  @override
  String familyStroller(String name) {
    return 'Bebek arabasıyla: $name adlı rehberden rota isteyin. Yalnızca merdiveni olan istasyon veya rotaları belirtir, kaynak asansör olup olmadığını söylemiyorsa \"bilinmiyor\" der.';
  }

  @override
  String familyFares(String name) {
    return 'Çocuk ücretleri ve ücretsiz yaşlar işletmeciye göre değişir. $name kaynağını göstermediği sürece çocuk ücretini tahmin olarak belirtir.';
  }

  @override
  String get walletCancelBooking => 'Rezervasyonu iptal et';

  @override
  String get walletCancelTitle => 'Bu rezervasyon iptal edilsin mi?';

  @override
  String walletCancelRefund(String amount) {
    return 'Havayolu $amount iade ediyor.';
  }

  @override
  String get walletCancelNoRefund => 'Bu ücret iade edilmiyor.';

  @override
  String get walletCancelRefundUnknown =>
      'Havayolu ne kadar iade edeceğini söylemedi.';

  @override
  String get walletCancelToPayment =>
      'Rezervasyonun ödendiği yönteme geri döner.';

  @override
  String get walletCancelToVoucher =>
      'Para olarak değil, havayolu kuponu olarak gelir.';

  @override
  String get walletCancelCredits =>
      'Havayolu ayrıca sonraki bir uçuş için kredi verir.';

  @override
  String walletCancelUntil(String time) {
    return 'Bu koşullar $time tarihine kadar geçerli.';
  }

  @override
  String get walletCancelTest =>
      'Test rezervasyonu: kimse ödeme yapmadı, para hareket etmez.';

  @override
  String get walletCancelKeep => 'Rezervasyonu koru';

  @override
  String get walletCancelled => 'Rezervasyon iptal edildi.';

  @override
  String walletCancelledNote(String amount) {
    return 'Havayolunda iptal edildi. İade: $amount';
  }

  @override
  String get walletStatusCancelled => 'İptal edildi';

  @override
  String walletCancelledBanner(String date) {
    return '$date tarihinde havayolunda iptal edildi.';
  }

  @override
  String get walletCancelNotYours =>
      'Bu rezervasyon başka bir telefondan yapıldı. Rezervasyon koduyla havayolundan iptal edin.';

  @override
  String get walletCancelRefused =>
      'Havayolu burada iptal edemiyor. Rezervasyon koduyla havayoluna başvurun.';

  @override
  String get walletCancelExpired =>
      'Bu koşulların süresi doldu. Güncel koşulları yeniden isteyin.';

  @override
  String get walletCancelOffline =>
      'Havayolundan yanıt yok. Hiçbir şey iptal edilmedi; tekrar deneyin.';

  @override
  String get walletCancelUnconfirmed =>
      'Yanıt yolda kayboldu. Tekrar denemeden önce e-postanıza bakın: rezervasyon iptal edilmiş olabilir.';

  @override
  String get walletCancelLimit =>
      'Bu telefon bugün çok fazla istekte bulundu. Yarın tekrar deneyin.';

  @override
  String get walletCancelOff =>
      'TravelBuddy\'de iptal şu anda açık değil. Rezervasyon koduyla havayoluna başvurun.';

  @override
  String get checkInTitle => 'Güvenlik bildirimi';

  @override
  String get checkInSubtitle =>
      'Zamanında bildirim yapmazsan güvendiğin birine e-posta gider';

  @override
  String get checkInIntro =>
      'Tek başına mı çıkıyorsun? Bir saat belirle. O saatten kısa süre sonra hâlâ bildirim yapmadıysan, kişin planını ve istersen nerede olduğunu içeren tek bir e-posta alır. TravelBuddy sunucusu gönderir, bu yüzden telefonun kapalı ya da kayıp olsa da çalışır.';

  @override
  String get checkInOff =>
      'Güvenlik bildirimi uyarıları henüz açık değil. Açıldığında buradan ayarlayabilirsin.';

  @override
  String get checkInWho => 'Kime haber verilecek';

  @override
  String get checkInYourName => 'Seni tanıdığı adınla adın';

  @override
  String get checkInContactName => 'Kişinin adı';

  @override
  String get checkInContactEmail => 'Kişinin e-postası';

  @override
  String get checkInNameInvalid => 'Yalnızca harf kullan.';

  @override
  String get checkInEmailInvalid => 'Bir e-posta adresi gir.';

  @override
  String get checkInAsk => 'Onay iste';

  @override
  String checkInAsked(String contact) {
    return 'Bağlantıyı gönderdik. Kişi: $contact. E-postadaki Onayla\'ya basıldığında başlayabilirsin.';
  }

  @override
  String get checkInRecheck => 'Tekrar kontrol et';

  @override
  String checkInConfirmed(String contact) {
    return '$contact adresini onayladı.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact TravelBuddy e-postalarını durdurdu. Başka birini seç.';
  }

  @override
  String get checkInWhen => 'Ne zaman bildirim yapacaksın?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours sa';
  }

  @override
  String get checkInPickTime => 'Saat seç';

  @override
  String checkInDueText(String time) {
    return '$time saatine kadar bildirim yap';
  }

  @override
  String get checkInTimeInvalid =>
      'Şu andan itibaren 5 dakika ile 24 saat arasında bir saat seç.';

  @override
  String get checkInGrace => 'E-posta gönderme süresi';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'O saatten $minutes dakika sonra hâlâ bildirim yapmadıysan $contact tek bir e-posta alır.';
  }

  @override
  String get checkInPlan => 'Planın (isteğe bağlı)';

  @override
  String get checkInPlanHint => 'Nereye gidiyorsun ve nasıl döneceksin';

  @override
  String get checkInShare => 'Konumumu ekle';

  @override
  String get checkInShareText =>
      'Yalnızca bildirimi kaçırırsan gönderilir: bilinen son konumun, saati ve doğruluğuyla.';

  @override
  String get checkInStart => 'Bildirimi başlat';

  @override
  String get checkInChannels => 'Nasıl haber verilir';

  @override
  String checkInChannelEmail(String contact) {
    return 'E-posta (alıcı: $contact)';
  }

  @override
  String get checkInChannelEmailAny => 'E-posta';

  @override
  String get checkInChannelSms => 'Kısa mesaj (SMS)';

  @override
  String get checkInChannelApp => 'Kişinin TravelBuddy uygulamasında bildirim';

  @override
  String get checkInReady => 'Hazır';

  @override
  String get checkInNotAvailable => 'Henüz yok';

  @override
  String checkInSentAt(String time) {
    return '$time saatinde gönderildi';
  }

  @override
  String get checkInNotSent => 'Gönderilemedi';

  @override
  String get checkInBy => 'Son bildirim saati';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return '$hours sa $minutes dk kaldı';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return '$minutes dk kaldı';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Bildirim yapmazsan $contact saat $time olunca e-posta alır.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'Bildirim saatin geçti. Şimdi bildirim yap, yoksa $contact saat $time olunca e-posta alır.';
  }

  @override
  String get checkInSafe => 'İyiyim: bitir';

  @override
  String get checkInExtend => '30 dakika ekle';

  @override
  String get checkInEnded => 'Bildirim bitti. Hiçbir şey gönderilmedi.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Bildirim bitti. İyi olduğunu haber ver (kişi: $contact).';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'Bildirimi kaçırdın. $contact saat $time olunca e-posta aldı.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'Bildirimi kaçırdın ama e-posta gönderilemedi (kişi: $contact). Yardıma ihtiyacın varsa yerel acil durum numarasını ara.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'Sunucu bu telefondan en son $time saatinde haber aldı.';
  }

  @override
  String get checkInReminders =>
      'Bu telefon bildirim saatinden önce sana hatırlatacak.';

  @override
  String get checkInRemindersOff =>
      'Bildirimler kapalı, bu yüzden bu telefon hatırlatmayacak. Saati takip et.';

  @override
  String get checkInNoLocation => 'Konumun okunamadı, bu yüzden eklenmedi.';

  @override
  String get checkInReminderTitle => 'Bildirim zamanı';

  @override
  String checkInReminderSoonTitle(String time) {
    return '$time saatine kadar bildirim yap';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'TravelBuddy\'yi aç ve İyiyim\'e dokun, yoksa $contact saat $time olunca e-posta alır.';
  }

  @override
  String get checkInChannelName => 'Güvenlik bildirimi hatırlatmaları';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact henüz onaylamadı. E-postayı açıp Onayla\'ya basmasını iste.';
  }

  @override
  String get checkInTroubleGone => 'Sunucuda bu bildirim artık yok. Sona erdi.';

  @override
  String get checkInTroubleLimit =>
      'Bu telefon bugünkü sınıra ulaştı. Yarın tekrar dene.';

  @override
  String get checkInTroubleOffline =>
      'Bağlantı yok. Hiçbir şey değişmedi: çevrimiçi olunca tekrar dene.';

  @override
  String get checkInTroubleBusy =>
      'Sunucu meşgul. Hiçbir şey değişmedi: biraz sonra tekrar dene.';

  @override
  String get checkInTroubleRejected => 'Olmadı. Hiçbir şey değişmedi.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Önce bildirimin bitirilecek: $contact e-posta almayacak.';
  }

  @override
  String get privacyCheckIn =>
      'Güvenlik bildirimi: sürerken adın, kişinin adı ve e-postası, planın ve istersen konumun TravelBuddy sunucusuna gider. Bildirimi kaçırırsan kişi bunları tek bir e-postayla alır. Sunucu, bildirim bitince onu siler (kaçırılanı bir gün sonra) ve kişinin adresini bir yıl kullanılmazsa ya da e-postaları durdurursa hemen unutur.';

  @override
  String get convContinueTitle => 'Kaldığın yerden devam et';

  @override
  String convContinueLast(String said) {
    return 'Son sözler: “$said”';
  }

  @override
  String get convContinue => 'Sohbete devam et';

  @override
  String get convStartNew => 'Yeni sohbet başlat';

  @override
  String get convContinueNote =>
      'Bir sohbete, bittikten sonra 2 saate kadar devam edilebilir. Devam etmek bugünkü sohbetlerden biri sayılır.';

  @override
  String get convNotContinued =>
      'Önceki sohbete devam edilemedi. Yeni bir sohbet başlat.';

  @override
  String get stepperLess => 'bir azalt';

  @override
  String get stepperMore => 'bir ekle';

  @override
  String get tripShareRow => 'Yol arkadaşlarınla paylaş';

  @override
  String get tripShareRowNote =>
      'Geziyi kendi telefonlarında görür ve değiştirebilirler';

  @override
  String tripSharedWith(String names) {
    return 'Paylaşılanlar: $names';
  }

  @override
  String get tripJoin => 'Paylaşılan bir geziye katıl';

  @override
  String get groupTitle => 'Bu geziyi paylaş';

  @override
  String get groupIntro =>
      'Davet ettiğin kişiler bu geziyi kendi telefonlarında görür ve değiştirebilir. Değişiklikler, telefonları çevrimiçi olduğunda herkese ulaşır.';

  @override
  String get groupWhatShared => 'Neler paylaşılır';

  @override
  String get groupShared =>
      'Gezinin başlığı, yeri ve tarihleri, planı ve bütçesi, gezginlerin adları ve ortak masraflar.';

  @override
  String get groupNotShared =>
      'Asla paylaşılmaz: cüzdanın, ilaçların, çocuk kartları, güvenlik bildirimleri ve Lina ile sohbetler.';

  @override
  String get groupKeptBefore =>
      'Paylaşılan kopya, gezi bittikten 30 gün sonrasına kadar (tarihsiz bir gezi için bir yıl) ya da herkes paylaşmayı bırakana kadar TravelBuddy sunucusunda kalır.';

  @override
  String groupKept(String date) {
    return 'Paylaşılan kopya $date tarihinde ya da herkes paylaşmayı bırakır bırakmaz TravelBuddy sunucusundan silinir.';
  }

  @override
  String get groupYourName => 'Adın, diğerlerinin göreceği şekilde';

  @override
  String get groupNameInvalid =>
      '1 ile 40 arasında harf, rakam, boşluk, nokta veya kısa çizgi kullan.';

  @override
  String get groupShareButton => 'Bu geziyi paylaş';

  @override
  String get groupInvite => 'Davet';

  @override
  String groupInviteNote(String date) {
    return 'Yalnızca davet ettiğin kişilere gönder: elinde olan herkes $date tarihine kadar katılabilir.';
  }

  @override
  String get groupInviteSend => 'Daveti gönder';

  @override
  String get groupInviteCopy => 'Kopyala';

  @override
  String get groupInviteCopied => 'Davet kopyalandı';

  @override
  String get groupInviteNew => 'Yeni davet oluştur';

  @override
  String get groupInviteNewNote => 'Önceki davet artık çalışmaz.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'TravelBuddy\'de “$trip” gezime katıl: Gezi sekmesinde “Paylaşılan bir geziye katıl”ı seç ve bu daveti yapıştır: $code';
  }

  @override
  String get groupMembers => 'Bu geziyi paylaşanlar';

  @override
  String groupMe(String name) {
    return '$name (sen)';
  }

  @override
  String groupLeft(String names) {
    return 'Paylaşmayı bırakanlar: $names';
  }

  @override
  String get groupSyncNow => 'Şimdi eşitle';

  @override
  String groupUpToDate(String time) {
    return 'Güncel · eşitleme saati $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gönderilmeyi bekleyen $count değişiklik',
      one: 'Gönderilmeyi bekleyen 1 değişiklik',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Bağlantı yok. Değişikliklerin bu telefonda kalır ve yeniden çevrimiçi olunca gönderilir.';

  @override
  String groupLastChange(String who, String time) {
    return 'Son değişiklik: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'İki telefonda değiştirildi';

  @override
  String groupConflictBody(String who) {
    return 'Bunu değiştiren diğer kişi: $who. Herkesin hangi sürümü tutacağını seç.';
  }

  @override
  String get groupPartTrip => 'Başlık, yer ve tarihler';

  @override
  String get groupPartPlan => 'Plan';

  @override
  String get groupPartBudget => 'Bütçe';

  @override
  String get groupPartCosts => 'Masrafların para birimi';

  @override
  String get groupPartTraveler => 'Gezgin';

  @override
  String get groupPartExpense => 'Masraf';

  @override
  String groupMine(String value) {
    return 'Benimki: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'Diğeri: $value';
  }

  @override
  String get groupDeleted => 'silindi';

  @override
  String get groupKeepMine => 'Benimkini tut';

  @override
  String get groupUseTheirs => 'Diğerini kullan';

  @override
  String get groupLeave => 'Bu telefonda paylaşmayı bırak';

  @override
  String get groupLeaveTitle => 'Bu geziyi paylaşmayı bırakmak mı istiyorsun?';

  @override
  String get groupLeaveBody =>
      'Artık diğerlerinin değişikliklerini almayacaksın, onlar da seninkileri almayacak. Gezi bu telefonda şu anki hâliyle kalır.';

  @override
  String get groupLeaveYes => 'Paylaşmayı bırak';

  @override
  String get groupGone =>
      'Bu gezi artık paylaşılmıyor: diğer herkes paylaşmayı bıraktı ya da paylaşılan kopya geziden sonra silindi. Senin kopyan bu telefonda kalır.';

  @override
  String get groupOff =>
      'Gezi paylaşma şu anda kullanılamıyor. Zaten paylaşılan geziler eşitlenmeye devam eder.';

  @override
  String get groupBusy =>
      'TravelBuddy sunucusu meşgul. Bir dakika sonra yeniden dene.';

  @override
  String get groupLimit =>
      'Bu telefon bugün paylaşabileceği ya da katılabileceği gezi sınırına ulaştı. Yarın yeniden dene.';

  @override
  String get groupInviteInvalid =>
      'Bu davet çalışmıyor. Yanlış yazılmış, daha yeni bir davetle değiştirilmiş ya da 7 günden eski olabilir. Yeni bir davet iste.';

  @override
  String get groupFull =>
      'Bu geziyi zaten 12 kişi paylaşıyor; bu, paylaşılan bir gezi için üst sınır.';

  @override
  String get groupTooLarge =>
      'Bu gezi paylaşmak için fazla büyük: planı ya da masraf listesi çok uzun.';

  @override
  String get groupFailed => 'Olmadı. Yeniden dene.';

  @override
  String get groupJoinIntro =>
      'Bir yol arkadaşının gönderdiği daveti yapıştır. Gezi telefonunda görünür ve değişiklikler herkese ulaşır.';

  @override
  String get groupJoinCode => 'Davet';

  @override
  String get groupJoinButton => 'Geziye katıl';

  @override
  String get groupJoinBadCode =>
      'Bu bir TravelBuddy daveti değil. Davetler TB1- ile başlar.';

  @override
  String groupJoined(String trip) {
    return 'Şu geziye katıldın: “$trip”.';
  }

  @override
  String get privacySharedTrips =>
      'Paylaşılan geziler: paylaşılan bir gezinin başlığı, yeri, tarihleri, planı, bütçesi, gezginlerin adları ve masrafları ile onu paylaşan kişilerin adları, gezi bittikten 30 gün sonrasına kadar (tarihsiz bir gezi için bir yıl) ya da herkes paylaşmayı bırakana kadar TravelBuddy sunucusunda kalır.';

  @override
  String get groupWhereTitle => 'Herkes nerede';

  @override
  String get groupWhereRowNote =>
      'Birbirinize nerede olduğunuzu gösterin ve bir buluşma noktasında anlaşın';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi nerede olduğunu gösteriyor',
      one: '1 kişi nerede olduğunu gösteriyor',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Buluşma noktası';

  @override
  String get groupPointNone =>
      'Henüz buluşma noktası yok. Herkes bulabilsin diye durduğunuz yerde bir tane belirleyin.';

  @override
  String get groupPointSetHere => 'Buluşma noktasını burada belirle';

  @override
  String get groupPointMoveHere => 'Buraya taşı';

  @override
  String get groupPointClear => 'Buluşma noktasını kaldır';

  @override
  String groupPointAt(String time) {
    return 'Buluşma saati: $time';
  }

  @override
  String get groupPointNoTime => 'Saat kararlaştırılmadı';

  @override
  String groupPointBy(String name, String time) {
    return 'Belirleyen: $name, saat $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Sizin belirlediğiniz, saat $time';
  }

  @override
  String get groupPointWalk => 'Yürüyerek git';

  @override
  String get groupPointDialogTitle => 'Bulunduğunuz yerde bir buluşma noktası';

  @override
  String get groupPointHereNote =>
      'Nokta, şu anda durduğunuz yerdir. Bu geziyi paylaşan herkes görecek.';

  @override
  String get groupPointLabel => 'Adı ne olsun';

  @override
  String get groupPointLabelHint => 'Örneğin: çarşının doğu kapısı';

  @override
  String get groupPointLabelInvalid => 'En fazla 80 karakterlik bir ad verin.';

  @override
  String get groupPointTime => 'Buluşma saati (isteğe bağlı)';

  @override
  String get groupPointPickTime => 'Saat seç';

  @override
  String get groupPointRemoveTime => 'Saati kaldır';

  @override
  String get groupPointSave => 'Buluşma noktasını belirle';

  @override
  String get groupEveryone => 'Herkes';

  @override
  String groupWalkToPoint(int minutes) {
    return 'Buluşma noktasına yürüyerek yaklaşık $minutes dk';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return 'Size yürüyerek yaklaşık $minutes dk';
  }

  @override
  String groupAway(String distance) {
    return 'Uzaklık: $distance';
  }

  @override
  String get groupUpdatedNow => 'Az önce güncellendi';

  @override
  String groupUpdatedAgo(int minutes) {
    return '$minutes dk önce güncellendi';
  }

  @override
  String groupLastSeen(String time) {
    return 'Son görülme: $time';
  }

  @override
  String get groupNotShowing => 'Nerede olduğunu göstermiyor';

  @override
  String get groupYouNotShowing => 'Nerede olduğunuzu göstermiyorsunuz';

  @override
  String groupOnMap(String name) {
    return 'Haritada göster: $name';
  }

  @override
  String get groupWalkNote =>
      'Yürüme süreleri kuş uçuşu mesafeye göre tahmindir. Gerçek yolu harita uygulaması gösterir.';

  @override
  String get groupYourLocation => 'Konumunuz';

  @override
  String get groupShowIntro =>
      'Diğerlerine nerede olduğunuzu seçtiğiniz süre boyunca gösterin. Yalnızca TravelBuddy telefonunuzda açıkken gönderilir ve kendiliğinden durur.';

  @override
  String groupShowHours(int hours) {
    return '$hours saat';
  }

  @override
  String get groupShowButton => 'Nerede olduğumu göster';

  @override
  String groupShowingUntil(String time) {
    return 'Diğerleri nerede olduğunuzu saat $time olana dek görebilir.';
  }

  @override
  String get groupShowingNote =>
      'TravelBuddy açıkken gönderilir. Kapalıyken diğerleri sizi en son ne zaman gördüklerini görür.';

  @override
  String get groupStopShowing => 'Nerede olduğumu göstermeyi bırak';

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
    return '$n mil';
  }

  @override
  String get privacyGroupLocation =>
      'Nerede olduğunuz, yalnızca bunu paylaşılan bir geziye gösterdiğiniz sürece: konumunuz o geziyi paylaşan kişiler için TravelBuddy\'nin sunucusuna gider ve seçtiğiniz süre bitince, göstermeyi bırakınca ya da geziden ayrılınca silinir. Bir buluşma noktası, saatinden 3 saat sonra (saati yoksa bir gün sonra) silinir.';

  @override
  String get voteTitle => 'Grup kararları';

  @override
  String get voteRowNote => 'Gruba sorun, herkes kendi telefonundan oy versin';

  @override
  String get voteNone =>
      'Grup için henüz bir soru yok. Bir soru sorun, herkes kendi telefonundan oy versin.';

  @override
  String get voteAsk => 'Gruba sor';

  @override
  String get voteAskNew => 'Yeni bir şey sor';

  @override
  String voteAskedBy(String name) {
    return 'Soran: $name';
  }

  @override
  String get voteAskedByYou => 'Soran: siz';

  @override
  String voteClosesAt(String time) {
    return 'Oylamanın bitişi: $time';
  }

  @override
  String get voteOpenUntilCounted => 'Biri oyları sayana kadar açık';

  @override
  String voteCountedBy(String name, String time) {
    return 'Sayan: $name, saat $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Kapanış: $time';
  }

  @override
  String voteDecided(String option) {
    return 'Karar: $option';
  }

  @override
  String voteTie(String options) {
    return 'Eşitlik: $options';
  }

  @override
  String get voteNoVotes => 'Kimse oy vermedi';

  @override
  String voteProgress(int voted, int total) {
    return 'Verilen oy: $voted / $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Henüz oy vermeyenler: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oy',
      zero: 'Oy yok',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Sayıma katılmıyor · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Sizin oyunuz';

  @override
  String get voteWithdraw => 'Oyumu geri al';

  @override
  String get voteCount => 'Oyları şimdi say';

  @override
  String get voteNeedsTitle => 'Grup seçimleri için ihtiyaçlar';

  @override
  String get voteNeedsNote =>
      'Bu geziyi paylaştığınız kişiler bunları görür. Bunlara uygun olmadığı işaretlenen bir seçenek sayıma katılmaz.';

  @override
  String get needStepFree => 'Basamaksız erişim';

  @override
  String get needVegetarian => 'Vejetaryen';

  @override
  String get needVegan => 'Vegan';

  @override
  String get needHalal => 'Helal';

  @override
  String get needGlutenFree => 'Glütensiz';

  @override
  String get voteChanged => 'Siz bakarken oylama değişti. En son hali bu.';

  @override
  String get voteStillOpen =>
      'Başka birinin sorusu hâlâ açık. Önce onu sayın ya da kapanmasını bekleyin.';

  @override
  String get voteNewTitle => 'Gruba sor';

  @override
  String get voteNewQuestion => 'Soru';

  @override
  String get voteNewQuestionHint => 'Örneğin: bu akşam nerede yiyelim?';

  @override
  String get voteNewOptions => 'Seçenekler';

  @override
  String voteNewOption(int n) {
    return 'Seçenek $n';
  }

  @override
  String get voteNewRemove => 'Bu seçeneği kaldır';

  @override
  String get voteNewDoesNotSuit => 'Uygun değil:';

  @override
  String get voteNewNeedQuestion => 'Soruyu yazın, en fazla 120 karakter.';

  @override
  String get voteNewNeedOptions =>
      'En az iki farklı seçenek yazın, her biri en fazla 80 karakter.';

  @override
  String get voteNewAdd => 'Seçenek ekle';

  @override
  String get voteNewOpenFor => 'Oylamanın bitişi';

  @override
  String get voteForCounted => 'Sayılınca';

  @override
  String voteForMinutes(int minutes) {
    return '$minutes dakika sonra';
  }

  @override
  String voteForHours(int hours) {
    return '$hours saat sonra';
  }

  @override
  String get voteNewSend => 'Gruba gönder';

  @override
  String get privacyGroupVote =>
      'Oylarınız ve grup seçimleri için ihtiyaçlarınız, yalnızca paylaşılan bir gezide: o geziyi paylaşan kişiler için TravelBuddy sunucusuna gider. Bir oylama sayıldıktan bir gün sonra silinir; ihtiyaçlarınız, onları değiştirdiğinizde, geziden ayrıldığınızda ya da geziyle birlikte.';

  @override
  String get tapAskGroup => 'Gruptan oy iste';

  @override
  String get arrivalTitle => 'Varış';

  @override
  String get arrivalRowNote =>
      'İlk geceniz, acil numaralar, para. Çevrimdışı çalışır.';

  @override
  String arrivalIn(String country) {
    return 'Varış: $country';
  }

  @override
  String get arrivalSaved =>
      'Buradaki her şey telefonunuza kaydedildi ve bağlantı olmadan çalışır.';

  @override
  String get arrivalStayTitle => 'İlk geceniz';

  @override
  String get arrivalStayNone =>
      'Cüzdan\'da henüz ilk geceniz için bir rezervasyon yok. Uçmadan önce ekleyin, indiğinizde burada olsun.';

  @override
  String get arrivalStayAdd => 'Cüzdan\'a rezervasyon ekle';

  @override
  String get arrivalDirections => 'Harita uygulamanızda yol tarifi';

  @override
  String arrivalFaresNone(String country) {
    return 'Olağan taksi ve toplu taşıma ücretleri henüz kontrol edilmedi, bu yüzden gösterilmiyor. Ülke: $country.';
  }

  @override
  String get arrivalEmergencyTitle => 'Acil numaralar';

  @override
  String get arrivalMoneyTitle => 'Para ve telefon';

  @override
  String get arrivalCurrency => 'Yerel para birimi';

  @override
  String get arrivalCallingCode => 'Ülke telefon kodu';

  @override
  String arrivalFacts(String date) {
    return 'Para birimi ve telefon kodu herkese açık kaynaklardan, tarih: $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Nakit ve SIM ya da eSIM nereden alınır henüz kontrol edilmedi. Ülke: $country.';
  }

  @override
  String get arrivalScamsTitle => 'Dolandırıcılık ve gelenekler';

  @override
  String arrivalScamsNone(String country) {
    return 'Yaygın dolandırıcılıklar ve yerel gelenekler henüz incelenmedi, bu yüzden tahmin yerine hiçbir şey gösterilmiyor. Ülke: $country.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy bu seyahatin ülkesini henüz bilmiyor, bu yüzden varış özeti yok.';

  @override
  String get sosTitle => 'Hızlı yardım';

  @override
  String get sosSetupTitle => 'Gizli SOS';

  @override
  String get sosHelpNote =>
      'Konumunu gizlice paylaşmanın yolu, sahte arama, acil numaralar';

  @override
  String get sosIntro =>
      'Açıkça arayamadığın anlar için. Hızlı yardım, konumunu sınırlı bir süre güvenlik kişinle paylaşır, oradan ayrılmana yardım etmek için sahte bir gelen arama gösterebilir ve acil numaraları bir dokunuş uzağa koyar. Ses çıkarmaz ve kendiliğinden hiç kimseyi aramaz.';

  @override
  String get sosHowTitle => 'Hızlı yardım nasıl açılır';

  @override
  String get sosHowIcon =>
      'Ana ekrandaki TravelBuddy simgesine basılı tut, sonra Hızlı yardım\'ı seç';

  @override
  String get sosHowHelp => 'Ya da uygulamanın altındaki Yardım\'a basılı tut';

  @override
  String get sosWhoTitle => 'Kime haber verilir';

  @override
  String get sosNoContactSetup =>
      'Henüz güvenlik kişisi yok. Bir kişi ekle: e-posta adresini bir kez onaylar, sonra Hızlı yardım\'ı kullanırsan konumunun bağlantısını alır.';

  @override
  String get sosSetUp => 'Güvenlik kişisi ekle';

  @override
  String get sosShareOffSetup =>
      'E-postayla paylaşım henüz açık değil. O zamana kadar Hızlı yardım konumunu mesajla göndermeyi önerir.';

  @override
  String get sosShareFor => 'Konumumu şu süre paylaş';

  @override
  String sosMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String get sosCallerTitle => 'Sahte arayan';

  @override
  String get sosCallerDefault => 'Ev';

  @override
  String get sosCallerHint => 'Sahte aramada görünecek ad';

  @override
  String get sosTryCall => 'Sahte aramayı dene';

  @override
  String get sosTry => 'Hızlı yardımı dene (hiçbir şey gönderilmez)';

  @override
  String get sosFakeCall => 'Sahte gelen arama';

  @override
  String get sosNeverDials =>
      'Buradaki hiçbir şey kendiliğinden kimseyi aramaz ve sayfa ses çıkarmaz.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Konumun $seconds sn sonra paylaşılacak. Kime: $name';
  }

  @override
  String get sosCancel => 'İptal';

  @override
  String get sosCancelled => 'İptal edildi. Hiçbir şey gönderilmedi.';

  @override
  String get sosStarting => 'Konumun paylaşılıyor…';

  @override
  String sosSharing(String name, String time) {
    return 'Konumun şu saate kadar paylaşılıyor: $time. Kime: $name';
  }

  @override
  String sosSent(String name, String time) {
    return 'Bağlantı e-postayla gönderildi, saat: $time. Kime: $name.';
  }

  @override
  String sosNotSent(String name) {
    return 'E-posta gönderilemedi. Kime: $name. Konumunu mesajla da gönder.';
  }

  @override
  String get sosStop => 'Paylaşımı durdur';

  @override
  String get sosEnded => 'Paylaşım durdu. Başka bir şey gönderilmiyor.';

  @override
  String get sosQueued =>
      'Bağlantı yok. TravelBuddy açık olduğu sürece bağlantı gelir gelmez konumun paylaşılacak.';

  @override
  String get sosNoContact =>
      'Güvenlik kişisi ayarlanmadı, bu yüzden konumun e-postayla paylaşılamıyor.';

  @override
  String sosNotConfirmed(String name) {
    return 'E-posta adresi henüz onaylanmadı, bu yüzden hiçbir şey gönderilemiyor. Kişi: $name.';
  }

  @override
  String get sosShareOff => 'E-postayla paylaşım henüz açık değil.';

  @override
  String get sosShareFailed => 'Paylaşım bu kez olmadı.';

  @override
  String get sosMessageNote =>
      'Konumunu mesajlaşma uygulamanla kendin gönderebilirsin.';

  @override
  String get sosSendMessage => 'Konumumu mesajla gönder';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'Yardıma ihtiyacım var. Buradayım: $link (saat $time, yaklaşık $meters m doğrulukla).';
  }

  @override
  String get sosMessageNoPlace =>
      'Yardıma ihtiyacım var. Telefonum nerede olduğumu bulamadı.';

  @override
  String get sosTrialNote =>
      'Bir prova: kimseye hiçbir şey gönderilmez. Hızlı yardım böyle görünür.';

  @override
  String get fakeIncoming => 'Gelen arama';

  @override
  String get fakeAccept => 'Kabul et';

  @override
  String get fakeDecline => 'Reddet';

  @override
  String get fakeEnd => 'Bitir';

  @override
  String get privacySos =>
      'Hızlı yardım, yalnızca kullandığında: konumun TravelBuddy sunucusuna gider ve güvenlik kişin, uygulama açıkken güncellenen, seçtiğin saate kadar geçerli bir bağlantı içeren tek bir e-posta alır. Sonra silinir.';
}
