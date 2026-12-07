// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'TravelBuddy';

  @override
  String get aiDisclosure =>
      'Pemandu Anda adalah pendamping AI, bukan manusia.';

  @override
  String get translationNotice =>
      'Bahasa ini diterjemahkan oleh AI dan belum ditinjau oleh penutur asli.';

  @override
  String get navCompanion => 'Pemandu';

  @override
  String get navTrip => 'Perjalanan';

  @override
  String get navWallet => 'Dompet';

  @override
  String get navHelp => 'Bantuan';

  @override
  String get navMore => 'Lainnya';

  @override
  String get screenWelcome => 'Selamat datang';

  @override
  String get screenCompanion => 'Pemandu';

  @override
  String get screenTripAndMap => 'Perjalanan dan peta';

  @override
  String get screenInterpreter => 'Juru bahasa';

  @override
  String get screenWalletAndScan => 'Dompet dan pindai';

  @override
  String get screenHelpAndReminders => 'Bantuan dan pengingat';

  @override
  String get screenPassAndOffers => 'Pas dan penawaran';

  @override
  String get screenSettings => 'Pengaturan';

  @override
  String get purposeCompanion =>
      'Bicara, minta terjemahan lisan, pindai, atau minta bantuan. Perjalanan aktif Anda selalu terlihat.';

  @override
  String get purposeTrip => 'Rencana perjalanan, rute, dan langkah berikutnya.';

  @override
  String get purposeInterpreter =>
      'Bicara dengan seseorang dalam bahasanya, kedua pihak tampil di layar.';

  @override
  String get purposeWallet =>
      'Tiket dan pas disimpan dalam bentuk aslinya dan siap dipakai tanpa internet.';

  @override
  String get purposeHelp =>
      'Nomor darurat dan bantuan yang berfungsi tanpa koneksi dan tanpa pas.';

  @override
  String get purposePass =>
      'Pas perjalanan Anda, pemakaian, dan penawaran jika Anda ingin melihatnya.';

  @override
  String get comingLater => 'Bagian ini hadir di versi uji berikutnya.';

  @override
  String get helpFindNumbers => 'Nomor darurat untuk negara mana pun';

  @override
  String get coverageTitle => 'Di mana TravelBuddy dapat membantu';

  @override
  String get coverageSubtitle =>
      'Setiap negara dan wilayah, beserta status cakupannya';

  @override
  String get coverageSearchHint => 'Cari negara atau wilayah';

  @override
  String coverageSummary(int countries, int languages, String date) {
    final intl.NumberFormat countriesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countriesString = countriesNumberFormat.format(countries);
    final intl.NumberFormat languagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String languagesString = languagesNumberFormat.format(languages);

    return '$countriesString negara dan wilayah, $languagesString bahasa. Data per $date.';
  }

  @override
  String get coverageLoadError => 'Data cakupan tidak dapat dibaca.';

  @override
  String get layerAvailable => 'Tersedia, belum ditinjau';

  @override
  String get layerReviewed => 'Ditinjau penutur lokal';

  @override
  String get layerVerified => 'Terbukti di perjalanan nyata';

  @override
  String get chipAvailable => 'Tersedia';

  @override
  String get chipReviewed => 'Ditinjau';

  @override
  String get chipVerified => 'Terbukti';

  @override
  String get layerAvailableExplain =>
      'Di sini aplikasi bekerja dengan data publik dan AI. Belum ada yang memeriksanya untuk tempat ini.';

  @override
  String get layerReviewedExplain =>
      'Penutur bahasa setempat telah memeriksa informasi darurat, pembelian, dan keselamatan.';

  @override
  String get layerVerifiedExplain =>
      'Seorang pelancong sungguhan telah memakai TravelBuddy di sini dan alur utamanya berjalan baik.';

  @override
  String get fieldRegion => 'Kawasan';

  @override
  String get fieldCapital => 'Ibu kota';

  @override
  String get fieldCallingCode => 'Kode telepon';

  @override
  String get fieldCurrency => 'Mata uang';

  @override
  String get fieldLanguages => 'Bahasa resmi';

  @override
  String get fieldTimeZones => 'Zona waktu';

  @override
  String get emergencyTitle => 'Nomor darurat';

  @override
  String get emergencyAllServices => 'Semua layanan';

  @override
  String get emergencyPolice => 'Polisi';

  @override
  String get emergencyAmbulance => 'Ambulans';

  @override
  String get emergencyFire => 'Pemadam kebakaran';

  @override
  String get emergencyNotes => 'Catatan';

  @override
  String get emergencyUnknown =>
      'Tidak diketahui untuk wilayah ini. Tanyakan setempat atau ke operator sebelum Anda membutuhkannya.';

  @override
  String get emergencyReviewed => 'Sudah dicocokkan dengan sumber resmi.';

  @override
  String emergencyUnreviewed(String date) {
    return 'Diambil dari sumber publik pada $date; belum diperiksa penutur lokal.';
  }

  @override
  String emergencyCall(String number) {
    return 'Telepon $number';
  }

  @override
  String get availabilityTitle => 'Ketersediaan';

  @override
  String get storeApple => 'Apple App Store';

  @override
  String get storeGoogle => 'Google Play';

  @override
  String get transitRouting => 'Rute transportasi umum';

  @override
  String get valueUnknown => 'tidak diketahui';

  @override
  String get valueYes => 'ya';

  @override
  String get valueNo => 'tidak';

  @override
  String get valueNone => 'tidak ada';

  @override
  String get valuePartial => 'sebagian';

  @override
  String get valueLimited => 'terbatas';

  @override
  String get settingsLanguage => 'Bahasa aplikasi';

  @override
  String get settingsLanguageSystem => 'Sama dengan ponsel';

  @override
  String get settingsTheme => 'Tampilan';

  @override
  String get themeSystem => 'Sama dengan ponsel';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get settingsTextSize => 'Ukuran teks';

  @override
  String textSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsReduceMotion => 'Kurangi gerakan';

  @override
  String get settingsReduceMotionHint =>
      'Animasi lebih sedikit. Wajah pemandu tetap diam.';

  @override
  String get settingsAbout => 'Tentang dan sumber data';

  @override
  String aboutVersion(String version) {
    return 'Versi $version';
  }

  @override
  String get aboutData =>
      'Data negara diadaptasi dari mledoze/countries (Open Database License). Nomor darurat diadaptasi dari Wikipedia (CC BY-SA 4.0). Zona waktu dari IANA Time Zone Database.';

  @override
  String get aboutLicences => 'Lisensi sumber terbuka';
}
