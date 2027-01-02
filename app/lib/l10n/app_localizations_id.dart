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

  @override
  String get welcomeHeadline => 'Teman lokal Anda, ke mana pun Anda bepergian';

  @override
  String get welcomeStart => 'Mulai perjalanan';

  @override
  String get welcomeLater => 'Lihat-lihat dulu';

  @override
  String get tripEmptyTitle => 'Belum ada perjalanan';

  @override
  String get tripEmptyBody =>
      'Beri tahu TravelBuddy tujuan Anda. Lokasi Anda tidak diperlukan.';

  @override
  String get tripNew => 'Perjalanan baru';

  @override
  String get tripEdit => 'Ubah perjalanan';

  @override
  String get tripDestination => 'Tujuan';

  @override
  String get tripDestinationPick => 'Pilih negara atau wilayah';

  @override
  String get tripPlace => 'Tempat pertama yang Anda tuju';

  @override
  String get tripPlaceHint => 'Kota, kawasan, atau alamat, misalnya Asakusa';

  @override
  String get tripDates => 'Tanggal perjalanan';

  @override
  String get tripDatesNotSet => 'Tanggal belum diatur';

  @override
  String tripDatesRange(String start, String end) {
    return '$start sampai $end';
  }

  @override
  String get tripChooseDates => 'Pilih tanggal';

  @override
  String get tripClearDates => 'Hapus tanggal';

  @override
  String get tripTravelers => 'Siapa yang bepergian';

  @override
  String get tripReplyLanguage => 'Pemandu berbicara kepada Anda dalam';

  @override
  String get tripLocalLanguage => 'Menerjemahkan dengan warga setempat dalam';

  @override
  String get languageSameAsApp => 'Sama dengan aplikasi';

  @override
  String get tripSave => 'Simpan perjalanan';

  @override
  String get tripDelete => 'Hapus perjalanan';

  @override
  String tripDeleteConfirm(String title) {
    return 'Hapus $title? Data pelancong tetap tersimpan.';
  }

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionDelete => 'Hapus';

  @override
  String get actionSave => 'Simpan';

  @override
  String get tripActive => 'Perjalanan aktif';

  @override
  String get tripMakeActive => 'Jadikan perjalanan aktif';

  @override
  String get tripOtherTrips => 'Perjalanan lain';

  @override
  String get tripNeedsDestination => 'Pilih tujuan terlebih dahulu.';

  @override
  String tripOverlapWarning(String title) {
    return 'Tanggal ini bertumpang tindih dengan $title. Pastikan Anda membuka perjalanan yang benar.';
  }

  @override
  String get tripDataRecovered =>
      'Beberapa perjalanan tersimpan tidak dapat dibaca dan disisihkan di ponsel ini. Periksa perjalanan Anda dan tambahkan yang hilang.';

  @override
  String get travelerAdd => 'Tambah pelancong';

  @override
  String get travelerName => 'Nama';

  @override
  String get travelerLabel => 'Label (opsional)';

  @override
  String get travelerLabelHint => 'Misalnya Ibu, atau nama keluarga';

  @override
  String travelerDuplicate(String name) {
    return 'Sudah ada orang bernama $name. Tambahkan label agar tiket mereka tidak pernah tertukar.';
  }

  @override
  String get travelerStepFree => 'Perlu rute tanpa tangga';

  @override
  String get travelerYou => 'Anda';

  @override
  String companionActiveTrip(String title) {
    return 'Perjalanan aktif: $title';
  }

  @override
  String get companionNoTrip =>
      'Tidak ada perjalanan aktif. Pilih atau mulai di Perjalanan.';

  @override
  String get factLive => 'Langsung';

  @override
  String get factScheduled => 'Terjadwal';

  @override
  String get factCached => 'Terakhir diketahui';

  @override
  String get factEstimated => 'Perkiraan';

  @override
  String get factUnknown => 'Tidak diketahui';

  @override
  String factCheckedAt(String time) {
    return 'dicek $time';
  }

  @override
  String factSource(String name) {
    return 'Sumber: $name';
  }

  @override
  String get factLiveUnavailable => 'Status langsung tidak tersedia';

  @override
  String get medTitle => 'Pengingat obat';

  @override
  String get medSubtitle =>
      'Jadwal Anda sendiri, diingatkan tepat waktu, bahkan offline';

  @override
  String get medNotAdvice =>
      'Pengingat mengikuti jadwal yang Anda masukkan. TravelBuddy tidak memberi saran medis. Tanyakan dokter atau apoteker sebelum mengubah jadwal.';

  @override
  String get medAdd => 'Tambah pengingat obat';

  @override
  String get medEmpty => 'Belum ada pengingat obat.';

  @override
  String get medLabel => 'Nama obat, persis seperti di kemasan';

  @override
  String get medInstructions => 'Petunjuk dari dokter atau apoteker';

  @override
  String get medInstructionsHint =>
      'Disimpan persis seperti yang Anda ketik; aplikasi tidak pernah mengubahnya';

  @override
  String get medTimes => 'Waktu';

  @override
  String get medAddTime => 'Tambah waktu';

  @override
  String get medZone => 'Zona waktu untuk waktu-waktu ini';

  @override
  String get medZoneInvalid => 'Pilih zona waktu dari daftar.';

  @override
  String get medUsePhoneZone => 'Gunakan zona waktu ponsel ini';

  @override
  String get medNeedTime => 'Tambahkan setidaknya satu waktu.';

  @override
  String get medNeedLabel => 'Masukkan nama obat.';

  @override
  String medSimilar(String label) {
    return 'Ini mirip $label yang sudah tersimpan. Periksa keduanya sebelum mengonfirmasi.';
  }

  @override
  String get medReplacement => 'Gunakan jadwal lain selama perjalanan';

  @override
  String get medReplacementHint =>
      'Hanya jika dokter atau apoteker memberi Anda jadwal untuk perjalanan ini.';

  @override
  String get medReview => 'Periksa dan konfirmasi';

  @override
  String get medReviewIntro =>
      'Baca kembali dengan saksama. Pengingat baru dimulai setelah Anda mengonfirmasi.';

  @override
  String get medConfirm => 'Konfirmasi dan nyalakan pengingat';

  @override
  String get medChange => 'Ubah';

  @override
  String get medDraft => 'Belum dikonfirmasi: tidak ada pengingat';

  @override
  String get medOn => 'Pengingat aktif';

  @override
  String get medTripScheduleActive => 'Menggunakan jadwal perjalanan';

  @override
  String get medToday => '24 jam terakhir dan berikutnya';

  @override
  String medPreview(String time, String place) {
    return 'Itu pukul $time di $place';
  }

  @override
  String medPreviewNextDay(String time, String place) {
    return 'Itu pukul $time keesokan harinya di $place';
  }

  @override
  String medPreviewPrevDay(String time, String place) {
    return 'Itu pukul $time sehari sebelumnya di $place';
  }

  @override
  String get medStatusUpcoming => 'Akan datang';

  @override
  String get medStatusDue => 'Waktunya sekarang';

  @override
  String get medStatusSnoozed => 'Ditunda';

  @override
  String get medStatusTaken => 'Sudah diminum';

  @override
  String get medStatusDismissed => 'Ditutup, tidak ditandai sudah diminum';

  @override
  String get medStatusMissed =>
      'Terlewat. Periksa rencana Anda atau tanyakan tenaga profesional sebelum minum dosis yang terlambat.';

  @override
  String get medTaken => 'Sudah diminum';

  @override
  String get medSnooze => 'Tunda 10 menit';

  @override
  String get medDismiss => 'Tutup';

  @override
  String get medShowNames => 'Tampilkan nama obat di notifikasi';

  @override
  String get medShowNamesHint =>
      'Jika mati, layar kunci hanya menyebutkan bahwa sudah waktunya rutinitas Anda.';

  @override
  String get medClockChange => 'Bergeser karena perubahan jam';

  @override
  String get medDelete => 'Hapus pengingat';

  @override
  String medDeleteConfirm(String label) {
    return 'Hapus $label beserta riwayatnya?';
  }

  @override
  String get notifGenericTitle => 'Pengingat rutinitas';

  @override
  String get notifGenericBody => 'Sudah waktunya rutinitas Anda.';

  @override
  String notifNamedTitle(String label) {
    return 'Waktunya $label';
  }

  @override
  String get medDeliveryOff =>
      'Notifikasi TravelBuddy mati, jadi pengingat hanya muncul di dalam aplikasi ini. Anda dapat mengizinkannya di pengaturan ponsel.';

  @override
  String get medDeliveryLate =>
      'Ponsel ini mungkin mengirim pengingat beberapa menit terlambat. Izinkan alarm dan pengingat untuk TravelBuddy di pengaturan ponsel agar tepat waktu.';

  @override
  String get medDeliveryNotAsked =>
      'Pengingat akan meminta izin mengirim notifikasi saat Anda mengonfirmasi rencana.';

  @override
  String get medRecovered =>
      'Beberapa pengingat obat yang tersimpan tidak dapat dibaca dan disisihkan di ponsel ini. Periksa daftar Anda dan tambahkan yang hilang.';

  @override
  String get medNextDoses => 'Dosis berikutnya setelah dikonfirmasi';

  @override
  String medLastTaken(String when) {
    return 'Terakhir ditandai sudah diminum: $when';
  }

  @override
  String medSwitchWarning(String when) {
    return 'Anda menandai satu dosis sudah diminum pada $when. Periksa rencana dokter atau apoteker Anda sebelum minum dosis pertama jadwal ini.';
  }

  @override
  String medScheduledUntil(String date) {
    return 'Pengingat di ponsel diatur sampai $date. Membuka TravelBuddy sebelum itu akan mengatur pengingat berikutnya.';
  }

  @override
  String get medConfirmedInAppOnly =>
      'Dikonfirmasi: pengingat hanya muncul di dalam aplikasi';

  @override
  String get setAsideDelete => 'Hapus salinan yang disisihkan';

  @override
  String get saveFailed => 'Tidak dapat menyimpan. Silakan coba lagi.';

  @override
  String get childCardLost => 'Saya tersesat. Tolong bantu saya.';

  @override
  String childCardName(String name) {
    return 'Nama saya $name.';
  }

  @override
  String childCardAge(String age) {
    return 'Usia: $age';
  }

  @override
  String childCardNotes(String notes) {
    return 'Alergi dan catatan medis: $notes';
  }

  @override
  String childCardCall(String phone) {
    return 'Tolong telepon orang tua saya: $phone';
  }

  @override
  String childCardStay(String stay) {
    return 'Kami menginap di: $stay';
  }

  @override
  String get childCardsTitle => 'Kartu anak';

  @override
  String get childCardsSubtitle =>
      'Kartu dalam bahasa setempat untuk anak yang tersesat. Berfungsi offline.';

  @override
  String get childCardAdd => 'Tambah anak';

  @override
  String get childCardEditTitle => 'Kartu anak';

  @override
  String get childCardFieldName => 'Nama anak';

  @override
  String get childCardFieldAge => 'Usia (opsional)';

  @override
  String get childCardFieldNotes => 'Alergi dan catatan medis (opsional)';

  @override
  String get childCardFieldPhone => 'Nomor telepon orang tua';

  @override
  String get childCardFieldStay => 'Tempat Anda menginap (opsional)';

  @override
  String get childCardPhotoTake => 'Ambil foto';

  @override
  String get childCardPhotoChoose => 'Pilih foto';

  @override
  String get childCardPhotoRemove => 'Hapus foto';

  @override
  String get childCardShare => 'Bagikan atau cetak';

  @override
  String get childCardNoTrip =>
      'Pilih perjalanan aktif agar kartu ini juga tampil dalam bahasa setempat.';

  @override
  String childCardNoLocal(String language) {
    return 'Kartu belum tersedia dalam $language, jadi ditampilkan dalam bahasa Inggris.';
  }

  @override
  String get childCardNeedName => 'Masukkan nama anak.';

  @override
  String get childCardNeedPhone =>
      'Masukkan nomor telepon yang bisa dihubungi.';

  @override
  String get childCardAgeInvalid => 'Masukkan usia dari 0 sampai 17.';

  @override
  String childCardDeleteConfirm(String name) {
    return 'Hapus kartu untuk $name? Fotonya juga akan dihapus.';
  }

  @override
  String get childCardPrivacy =>
      'Disimpan di ponsel ini. TravelBuddy tidak mengirimnya ke mana pun kecuali Anda membagikannya, tetapi cadangan ponsel Anda mungkin menyertakannya.';

  @override
  String get childCardEmpty => 'Belum ada kartu anak.';

  @override
  String get childCardEdit => 'Edit kartu';

  @override
  String get childCardRecovered =>
      'Beberapa kartu anak tersimpan tidak dapat dibaca dan disisihkan di ponsel ini. Periksa daftar dan tambahkan yang hilang.';

  @override
  String get childCardShareFailed =>
      'Kartu tidak dapat dibagikan. Silakan coba lagi.';

  @override
  String get childCardNoLocalKnown =>
      'Tidak ada bahasa setempat yang diketahui untuk tujuan ini, jadi kartu ditampilkan dalam bahasa Inggris.';

  @override
  String get navToday => 'Hari ini';

  @override
  String get navTrips => 'Perjalanan';

  @override
  String navTalk(String name) {
    return 'Kenali $name';
  }

  @override
  String get aiGuideLabel => 'Pemandu AI';

  @override
  String get todayNoTrip => 'Kita mau ke mana?';

  @override
  String get todayStartTrip => 'Mulai perjalanan';

  @override
  String get todaySeeTrip => 'Lihat perjalanan saya';

  @override
  String guideGreeting(String name) {
    return 'Halo! Saya $name, pemandu AI Anda. Saya akan membantu Anda menemukan jalan, berbicara dengan orang, dan tetap aman selama perjalanan.';
  }

  @override
  String get guideHear => 'Dengarkan pemandu';

  @override
  String get guideStop => 'Berhenti';

  @override
  String get guidePreviewNote =>
      'Pratinjau: wajah pemandu AI Anda dengan suara ponsel Anda sendiri. Percakapan menyusul nanti.';

  @override
  String get guideVoiceFallback =>
      'Ponsel Anda belum punya suara untuk bahasa ini, jadi pemandu berbicara dalam bahasa Inggris.';

  @override
  String get todayPickTrip => 'Kita sedang dalam perjalanan yang mana?';

  @override
  String get todayChooseTrip => 'Pilih perjalanan';

  @override
  String get guideNoVoice =>
      'Ponsel ini tidak memiliki suara terpasang, jadi pemandu hanya menampilkan kata-katanya sebagai teks.';

  @override
  String get childCardDeleteWaiting =>
      'Foto masih disimpan, jadi kartu belum dihapus. Coba Hapus lagi sebentar lagi.';

  @override
  String linaAndYou(String name) {
    return '$name dan Anda';
  }

  @override
  String get linaAndYouHint =>
      'Namanya, panggilannya untuk Anda, dan apa yang ia ingat';

  @override
  String get guideNotPerson => 'Pemandu AI Anda, bukan manusia';

  @override
  String get guideNameLabel => 'Namanya';

  @override
  String guideNameHint(String name) {
    return 'Kosongkan untuk memakai $name.';
  }

  @override
  String get callMeLabel => 'Panggilannya untuk Anda';

  @override
  String get callMeNotSet => 'Belum diatur';

  @override
  String get callMeHint =>
      'Disimpan di ponsel ini. Cadangan ponsel Anda sendiri mungkin menyertakannya.';

  @override
  String get toneLabel => 'Cara ia berbicara';

  @override
  String get toneFriendly => 'Ramah';

  @override
  String get toneProfessional => 'Profesional';

  @override
  String get tonePlayful => 'Ceria';

  @override
  String toneNote(String name) {
    return '$name akan memakainya setelah ia bisa berbicara dengan Anda.';
  }

  @override
  String memoriesTitle(String name) {
    return 'Yang diingat $name';
  }

  @override
  String memoriesPrivacy(String name) {
    return 'Disimpan di ponsel ini; cadangan ponsel Anda sendiri bisa ikut menyimpannya. Saat Anda bicara dengan $name, ia membacanya bila membantu, dan itu dikirim ke Gemini milik Google bersama percakapan Anda. Hapus apa saja kapan saja.';
  }

  @override
  String get memoriesEmpty =>
      'Belum ada. Tambahkan hal yang perlu diingat, seperti alergi atau makanan favorit.';

  @override
  String get memoryAdd => 'Tambahkan sesuatu';

  @override
  String get memoryAddHint => 'Contoh: saya alergi kacang';

  @override
  String get memoryForget => 'Lupakan ini';

  @override
  String get memoriesForgetAll => 'Lupakan semuanya';

  @override
  String memoriesForgetAllConfirm(String name) {
    return 'Lupakan semua yang diingat $name? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get memoryForgotten => 'Dilupakan';

  @override
  String get actionUndo => 'Urungkan';

  @override
  String memoriesFull(String name) {
    return '$name mengingat hingga 50 hal. Hapus satu untuk menambah yang lain.';
  }

  @override
  String guideGreetingNamed(String name, String you) {
    return 'Halo, $you! Saya $name, pemandu AI Anda. Saya akan membantu Anda menemukan jalan, berbicara dengan orang, dan tetap aman selama perjalanan.';
  }

  @override
  String guideRecovered(String name) {
    return 'Sebagian yang diingat $name tidak dapat dibaca dan disisihkan di ponsel ini. Periksa daftarnya dan tambahkan yang hilang.';
  }

  @override
  String get undoChangedSince =>
      'Sudah berubah sejak itu, jadi tidak dapat diurungkan.';

  @override
  String helpEmergencyIn(String country) {
    return 'Darurat di $country';
  }

  @override
  String get helpNoTrip =>
      'Tambahkan perjalanan beserta tujuannya untuk melihat nomor darurat negara itu di sini. Nomor negara mana pun ada satu ketukan di bawah.';

  @override
  String get helpAllCountries => 'Nomor darurat untuk negara mana pun';

  @override
  String get helpDialerNote =>
      'Tombol membuka aplikasi telepon dengan nomor sudah terisi; Anda yang menekan panggil. Berfungsi tanpa internet.';

  @override
  String helpCannotCall(String number) {
    return 'Perangkat ini tidak dapat membuka panggilan telepon. Hubungi $number dari ponsel.';
  }

  @override
  String helpAlsoNumbers(String number) {
    return 'Juga: $number';
  }

  @override
  String faceTestOpen(String name) {
    return 'Coba wajah video $name (uji)';
  }

  @override
  String get faceTestTitle => 'Wajah video (uji)';

  @override
  String faceTestNote(String name, int minutes) {
    return 'Uji coba wajah realistis yang berbicara dengan suara langsung $name. Menggunakan internet, dan satu sesi paling lama $minutes menit.';
  }

  @override
  String get faceTestStart => 'Mulai';

  @override
  String faceTestSayHello(String name) {
    return 'Minta $name menyapa';
  }

  @override
  String get faceTestHelloPrompt =>
      'Tolong sapa saya dengan hangat dalam satu atau dua kalimat pendek dan beri tahu apa saja yang bisa kamu bantu dalam perjalanan saya.';

  @override
  String get faceTestConnecting => 'Menghubungkan…';

  @override
  String get faceTestEnded => 'Sesi telah berakhir.';

  @override
  String get faceTestUnavailable =>
      'Wajah video sedang tidak tersedia. Coba lagi nanti.';

  @override
  String get faceTestLimit =>
      'Sesi wajah video hari ini sudah habis. Coba lagi besok.';

  @override
  String get faceTestOffline =>
      'Tidak ada koneksi. Periksa internet lalu coba lagi.';

  @override
  String guideVoiceNote(String name) {
    return 'Saat online, $name berbicara dengan suara AI yang alami; jika tidak, dengan suara ponsel Anda.';
  }

  @override
  String convTalk(String name) {
    return 'Bicara dengan $name';
  }

  @override
  String get convStart => 'Mulai bicara';

  @override
  String get convEnd => 'Akhiri percakapan';

  @override
  String get convConnecting => 'Menghubungkan…';

  @override
  String get convListening => 'Saya mendengarkan… bicaralah kapan saja.';

  @override
  String convSpeaking(String name) {
    return '$name sedang berbicara…';
  }

  @override
  String get convInterrupt => 'Sela';

  @override
  String get convEnded => 'Percakapan telah berakhir.';

  @override
  String convUnavailable(String name) {
    return 'Saat ini belum bisa bicara dengan $name. Coba lagi nanti.';
  }

  @override
  String get convLimit => 'Percakapan hari ini sudah habis. Coba lagi besok.';

  @override
  String convMicDenied(String name) {
    return 'Mikrofon dimatikan untuk TravelBuddy. Anda bisa mengetik ke $name, atau izinkan mikrofon di pengaturan ponsel.';
  }

  @override
  String convTypeHint(String name) {
    return 'Ketik ke $name';
  }

  @override
  String get convSend => 'Kirim';

  @override
  String get convYou => 'Anda';

  @override
  String convPrivacy(String name) {
    return '$name adalah AI. Ucapan Anda dikirim ke Gemini dari Google untuk dijawab; server TravelBuddy tidak menerimanya.';
  }

  @override
  String get walletIntro =>
      'Tiket, pass, dan pemesanan, tersimpan di ponsel ini. Terbuka tanpa internet.';

  @override
  String get walletAdd => 'Tambah tiket atau pass';

  @override
  String get walletEmpty =>
      'Belum ada apa-apa. Tambahkan foto tiket, pass, atau pemesanan agar selalu bersama Anda.';

  @override
  String get walletSectionReady => 'Siap digunakan';

  @override
  String get walletSectionUpcoming => 'Akan datang';

  @override
  String get walletSectionPast => 'Sudah dipakai atau kedaluwarsa';

  @override
  String get walletKindTicket => 'Tiket';

  @override
  String get walletKindPass => 'Pass';

  @override
  String get walletKindBooking => 'Pemesanan';

  @override
  String get walletKindDocument => 'Dokumen';

  @override
  String get walletStatusValid => 'Berlaku';

  @override
  String get walletStatusUpcoming => 'Belum berlaku';

  @override
  String get walletStatusExpired => 'Kedaluwarsa';

  @override
  String get walletStatusUsed => 'Sudah dipakai';

  @override
  String walletExpiredBanner(String date) {
    return 'Kedaluwarsa pada $date. Tidak berlaku lagi.';
  }

  @override
  String walletUpcomingBanner(String date) {
    return 'Berlaku mulai $date.';
  }

  @override
  String get walletUsedBanner => 'Anda menandai ini sudah dipakai.';

  @override
  String get walletMarkUsed => 'Tandai sudah dipakai';

  @override
  String get walletMarkNotUsed => 'Tandai belum dipakai';

  @override
  String get walletEdit => 'Ubah';

  @override
  String get walletEditTitle => 'Tiket atau pass';

  @override
  String get walletFieldKind => 'Jenisnya';

  @override
  String get walletFieldTitle => 'Nama';

  @override
  String get walletFieldTitleHint => 'Contoh: Kereta Tokyo ke Kyoto';

  @override
  String get walletFieldHolder => 'Untuk siapa';

  @override
  String get walletFieldHolderHint => 'Kosongkan jika milik Anda';

  @override
  String get walletFieldNotes => 'Kode pemesanan, kursi, catatan';

  @override
  String get walletDates => 'Tanggal berlaku';

  @override
  String get walletDatesNone => 'Belum ada tanggal';

  @override
  String get walletDatesChoose => 'Pilih tanggal';

  @override
  String get walletDatesClear => 'Hapus tanggal';

  @override
  String get walletNeedTitle => 'Beri nama.';

  @override
  String get walletPrivacy =>
      'Hanya tersimpan di ponsel ini. Foto disimpan persis seperti saat diambil.';

  @override
  String walletDeleteConfirm(String title) {
    return 'Hapus $title beserta fotonya?';
  }

  @override
  String get walletRecovered =>
      'Beberapa item dompet yang tersimpan tidak dapat dibaca dan disisihkan di ponsel ini. Periksa daftar dan tambahkan yang hilang.';

  @override
  String get walletNoPhoto => 'Tidak ada foto';

  @override
  String get walletPhotoHint =>
      'Cubit untuk memperbesar. Jika pemindai tidak bisa membacanya, naikkan kecerahan layar.';

  @override
  String get walletDeleteWaiting =>
      'Foto masih disimpan, jadi item tidak dihapus. Coba Hapus lagi sebentar lagi.';

  @override
  String walletForHolder(String name) {
    return 'Untuk $name';
  }

  @override
  String walletDatesFrom(String date) {
    return 'Mulai $date';
  }

  @override
  String walletDatesUntil(String date) {
    return 'Sampai $date';
  }

  @override
  String interpIntro(String name) {
    return 'Bicaralah bergantian, satu kalimat setiap kali. $name mengucapkan setiap kalimat dalam bahasa lain, dengan suara dan di layar.';
  }

  @override
  String get interpYouSpeak => 'Anda berbicara';

  @override
  String get interpTheySpeak => 'Mereka berbicara';

  @override
  String get interpChoose => 'Pilih bahasa';

  @override
  String get interpSwap => 'Tukar bahasa';

  @override
  String get interpSame => 'Pilih dua bahasa yang berbeda.';

  @override
  String get interpStart => 'Mulai menerjemahkan';

  @override
  String get interpHeard => 'Terdengar';

  @override
  String get interpTranslation => 'Terjemahan';

  @override
  String get interpTypeHint => 'Ketik untuk menerjemahkan';

  @override
  String interpPrivacy(String name) {
    return '$name adalah AI dan bisa keliru: untuk urusan medis, hukum, atau keselamatan, pastikan dengan tenaga profesional. Yang diucapkan dikirim ke Gemini dari Google untuk diterjemahkan; server TravelBuddy tidak menerimanya.';
  }

  @override
  String get tripFindFlights => 'Cari penerbangan';

  @override
  String get tripFindStays => 'Cari penginapan';

  @override
  String get tripHandoffNote =>
      'Membuka situs penyedia itu sendiri. Harga, pemesanan, dan pembayaran ada di sana; TravelBuddy bukan bagian dari pemesanan.';

  @override
  String get tripHandoffFailed =>
      'Situs tidak dapat dibuka. Silakan coba lagi.';

  @override
  String get budgetTitle => 'Anggaran perjalanan';

  @override
  String get budgetOpen => 'Anggaran';

  @override
  String budgetCardTotal(String amount) {
    return 'Anggaran: $amount';
  }

  @override
  String get budgetCardNoDates =>
      'Anggaran diatur: tambahkan tanggal untuk totalnya';

  @override
  String get budgetIntro =>
      'Perkiraan Anda sendiri, dalam satu mata uang. TravelBuddy menjumlahkannya dengan tepat; harga di situs pemesanan bisa berbeda.';

  @override
  String get budgetCurrency => 'Mata uang';

  @override
  String get budgetFlights => 'Penerbangan, per orang';

  @override
  String get budgetStay => 'Penginapan, per malam';

  @override
  String get budgetTransport => 'Transportasi lokal, per orang per hari';

  @override
  String get budgetFood => 'Makan, per orang per hari';

  @override
  String get budgetActivities => 'Aktivitas dan tiket, total';

  @override
  String budgetMargin(int percent) {
    return 'Cadangan untuk hal tak terduga: $percent%';
  }

  @override
  String budgetPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orang',
    );
    return '$_temp0';
  }

  @override
  String budgetNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    return '$_temp0';
  }

  @override
  String budgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String get budgetSubtotal => 'Subtotal';

  @override
  String budgetMarginLine(int percent) {
    return 'Cadangan $percent%';
  }

  @override
  String get budgetTotal => 'Total';

  @override
  String get budgetNeedDates =>
      'Tambahkan tanggal perjalanan untuk menghitung malam dan hari.';

  @override
  String get budgetRemove => 'Hapus anggaran';

  @override
  String get budgetBadAmount => 'Gunakan bilangan bulat hingga 100.000.000.';

  @override
  String get convTapToTalk => 'Ketuk untuk bicara';

  @override
  String get convTapToTalkHint =>
      'Untuk tempat yang bising: mikrofon hanya merekam di antara «Bicara» dan «Selesai».';

  @override
  String get convSpeak => 'Bicara';

  @override
  String get convDone => 'Selesai';

  @override
  String get convTapToSpeakStatus => 'Ketuk «Bicara» saat Anda siap.';

  @override
  String get interpShowCard => 'Tampilkan layar penuh';

  @override
  String get privacyTitle => 'Data dan privasi Anda';

  @override
  String get privacySubtitle =>
      'Apa yang tetap di ponsel ini, apa yang keluar, dan cara menghapusnya';

  @override
  String get privacyOnPhone => 'Hanya disimpan di ponsel ini';

  @override
  String privacyMemories(String name) {
    return 'Yang diingat $name';
  }

  @override
  String get privacyLeaves =>
      'Yang keluar dari ponsel Anda, hanya saat Anda menggunakannya';

  @override
  String privacyLina(String name) {
    return 'Bicara dengan $name dan Penerjemah: yang Anda ucapkan dikirim ke Gemini milik Google untuk dijawab atau diterjemahkan, bersama apa yang dibaca $name dari aplikasi untuk menjawab Anda, seperti perjalanan, tiket, obat, atau hal yang ia ingat. Server TravelBuddy tidak menerimanya.';
  }

  @override
  String privacyFace(String name) {
    return 'Wajah video $name: hanya suara $name sendiri yang dikirim ke Simli, yang menggerakkan wajahnya. Suara Anda tidak.';
  }

  @override
  String get privacyServer =>
      'Server TravelBuddy: kode instalasi acak untuk menghitung penggunaan harian. Tanpa nama, perjalanan, atau kata-kata.';

  @override
  String get privacyBooking =>
      'Cari penerbangan dan Cari penginapan: yang Anda cari (tempat, tanggal, jumlah pelancong) melewati server TravelBuddy ke penyedia perjalanan, Duffel; tautan pemesanan mengirimnya langsung ke situs itu saat Anda mengetuknya. Saat Anda memesan di aplikasi, nama, tanggal lahir, email, dan telepon pelancong dikirim dengan cara yang sama ke Duffel dan maskapai atau hotel. Server kami tidak menyimpan apa pun.';

  @override
  String get privacyNoTracking =>
      'Tanpa iklan, tanpa pelacakan, tanpa analitik.';

  @override
  String get privacyPermissions => 'Izin';

  @override
  String get privacyPermissionsText =>
      'Mikrofon, kamera, foto, dan notifikasi diminta saat pertama kali diperlukan. Anda bisa mengubahnya kapan saja.';

  @override
  String get privacyOpenSettings => 'Buka pengaturan ponsel';

  @override
  String get privacyDelete => 'Hapus semuanya';

  @override
  String get privacyDeleteText =>
      'Menghapus semua yang tercantum di bawah «Hanya disimpan di ponsel ini», beserta foto, pengingat, dan salinan cadangannya. Pengaturan tetap.';

  @override
  String get privacyDeleteConfirm =>
      'Hapus semua yang ada di ponsel ini? Ini tidak dapat dibatalkan.';

  @override
  String get privacyDeleted => 'Semuanya telah dihapus.';

  @override
  String get rideTitle => 'Catatan perjalanan';

  @override
  String get rideSubtitle =>
      'Sebelum naik taksi atau ojek/taksi online: foto dan pelat nomornya, siap dibagikan.';

  @override
  String get rideAdd => 'Catat perjalanan';

  @override
  String get rideEmpty =>
      'Belum ada perjalanan tercatat. Sebelum naik, foto mobilnya dan catat pelat nomornya.';

  @override
  String get ridePlate => 'Pelat nomor';

  @override
  String get rideCar => 'Mobil: warna, merek, perusahaan';

  @override
  String get rideDriver => 'Nama pengemudi, jika terlihat';

  @override
  String get rideNeedPlate => 'Masukkan pelat nomor.';

  @override
  String get rideShare => 'Bagikan ke seseorang';

  @override
  String rideShareText(String time, String plate) {
    return 'Perjalanan pukul $time: pelat nomor $plate.';
  }

  @override
  String rideShareCar(String car) {
    return 'Mobil: $car.';
  }

  @override
  String rideShareDriver(String driver) {
    return 'Pengemudi: $driver.';
  }

  @override
  String rideKept(int days) {
    return 'Disimpan di ponsel ini selama $days hari, lalu dihapus. Dibagikan hanya saat Anda mengetuk Bagikan.';
  }

  @override
  String get rideDeleteConfirm =>
      'Hapus catatan perjalanan ini beserta fotonya?';

  @override
  String get meetTitle => 'Titik temu';

  @override
  String get meetHint =>
      'Di tempat ramai, pilih tempat bertemu jika kalian terpisah. Setiap kartu anak menampilkannya sampai berakhir.';

  @override
  String get meetSet => 'Tetapkan titik temu';

  @override
  String get meetChange => 'Ubah';

  @override
  String get meetRemove => 'Hapus';

  @override
  String get meetPlace => 'Tempat bertemu';

  @override
  String get meetPlaceHint => 'Contoh: di bawah jam besar di aula utama';

  @override
  String get meetNote => 'Cara menemukannya (opsional)';

  @override
  String get meetUntil => 'Ditampilkan sampai';

  @override
  String get meetUntil2h => '2 jam dari sekarang';

  @override
  String get meetUntil4h => '4 jam dari sekarang';

  @override
  String get meetUntilToday => 'Akhir hari ini';

  @override
  String get meetUntilTomorrow => 'Akhir hari esok';

  @override
  String get meetNeedPlace => 'Sebutkan tempat bertemu.';

  @override
  String meetActive(String time) {
    return 'Sampai $time';
  }

  @override
  String childCardMeetingPoint(String place) {
    return 'Titik temu: $place';
  }

  @override
  String get costTitle => 'Biaya bersama';

  @override
  String get costOpen => 'Pengeluaran';

  @override
  String costCardTotal(String amount) {
    return 'Terpakai: $amount';
  }

  @override
  String get costIntro =>
      'Pengeluaran kelompok, dibagi rata di antara orang yang Anda pilih. TravelBuddy menjumlahkannya dengan tepat dan menunjukkan siapa berutang kepada siapa.';

  @override
  String get costAdd => 'Tambah pengeluaran';

  @override
  String get costEmpty => 'Belum ada pengeluaran.';

  @override
  String get costTotal => 'Total terpakai';

  @override
  String costOfBudget(String amount) {
    return 'dari anggaran $amount';
  }

  @override
  String costSettleIn(String currency) {
    return 'Diselesaikan dalam $currency';
  }

  @override
  String get costPeople => 'Siapa membayar, siapa berutang';

  @override
  String costGetsBack(String amount) {
    return 'Mendapat kembali $amount';
  }

  @override
  String costOwes(String amount) {
    return 'Berutang $amount';
  }

  @override
  String get costEven => 'Impas';

  @override
  String get costSettle => 'Untuk melunasi';

  @override
  String costPays(String from, String to, String amount) {
    return '$from membayar $to $amount';
  }

  @override
  String get costAllSettled => 'Semua sudah impas.';

  @override
  String get costEditTitle => 'Pengeluaran';

  @override
  String get costWhat => 'Untuk apa';

  @override
  String get costAmount => 'Jumlah';

  @override
  String costRate(String from, String to) {
    return '1 $from dalam $to';
  }

  @override
  String costRateNote(String date) {
    return 'Kurs dimasukkan oleh Anda pada $date.';
  }

  @override
  String costRateNeeded(String currency) {
    return 'Masukkan kurs untuk $currency.';
  }

  @override
  String get costPaidBy => 'Dibayar oleh';

  @override
  String get costSplit => 'Dibagi oleh';

  @override
  String get costKind => 'Jenis';

  @override
  String get costKindFlights => 'Penerbangan';

  @override
  String get costKindStay => 'Penginapan';

  @override
  String get costKindTransport => 'Transportasi';

  @override
  String get costKindFood => 'Makan';

  @override
  String get costKindActivities => 'Aktivitas';

  @override
  String get costKindOther => 'Lainnya';

  @override
  String get costNeedTitle => 'Sebutkan untuk apa.';

  @override
  String get costBadAmount => 'Masukkan jumlah seperti 12.50.';

  @override
  String get costNeedSplit => 'Pilih siapa yang ikut membagi.';

  @override
  String get costDeleteConfirm => 'Hapus pengeluaran ini?';

  @override
  String get costGetsBackShort => 'Mendapat kembali';

  @override
  String get costOwesShort => 'Berutang';

  @override
  String get helpMoreDetails => 'Nomor lain';

  @override
  String linaDidChange(String name) {
    return '$name membuat perubahan ini.';
  }

  @override
  String get tripPlan => 'Rencana';

  @override
  String tripPlanDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String get planGettingThere => 'Cara ke sana';

  @override
  String planDay(int n) {
    return 'Hari $n';
  }

  @override
  String planNote(String name, String date) {
    return 'Dicari oleh $name pada $date. Tempat, jam, dan harga bisa berubah: periksa sebelum memesan atau pergi.';
  }

  @override
  String get planSources => 'Sumber';

  @override
  String get convSearchSuggestions => 'Saran penelusuran dari Google';

  @override
  String get planRemove => 'Hapus rencana';

  @override
  String get hereTitle => 'Lokasi Anda';

  @override
  String get hereSubtitle =>
      'Tempat Anda dan tautan peta, untuk ditunjukkan ke sopir atau dibagikan';

  @override
  String hereWithin(int meters) {
    return 'Akurat sekitar $meters m';
  }

  @override
  String hereAt(String time) {
    return 'Ditemukan pukul $time';
  }

  @override
  String get hereOpenMaps => 'Buka di Peta';

  @override
  String get hereShare => 'Bagikan';

  @override
  String get hereUpdate => 'Cari lagi';

  @override
  String get hereOff =>
      'Lokasi di ponsel ini mati. Nyalakan untuk melihat posisi Anda.';

  @override
  String get hereDenied =>
      'TravelBuddy tidak boleh memakai lokasi Anda. Anda bisa mengizinkannya di pengaturan ponsel.';

  @override
  String get hereFailed =>
      'Lokasi Anda tidak ditemukan. Coba lagi, sebaiknya di tempat terbuka.';

  @override
  String get hereOpenSettings => 'Buka pengaturan';

  @override
  String get hereFinding => 'Mencari lokasi Anda…';

  @override
  String privacyLocation(String name) {
    return 'Lokasi Anda: hanya saat Anda atau $name bertanya, dikirim bersama pertanyaan ke Gemini dari Google; tidak pernah disimpan di server.';
  }

  @override
  String convShowLina(String name) {
    return 'Tunjukkan ke $name';
  }

  @override
  String get convPhotoTake => 'Ambil foto';

  @override
  String get convPhotoChoose => 'Pilih foto';

  @override
  String get convPhotoPrompt =>
      'Lihat foto ini dan beri tahu artinya dan apa yang harus saya lakukan.';

  @override
  String convPhotoShown(String name) {
    return '$name sedang melihat ini';
  }

  @override
  String privacyCamera(String name) {
    return 'Foto yang Anda tunjukkan ke $name: dikirim ke Gemini dari Google hanya saat Anda mengetuk Tunjukkan, tidak pernah disimpan.';
  }

  @override
  String guideVideoFace(String name) {
    return 'Wajah video $name';
  }

  @override
  String get guideVideoFaceHint =>
      'Mati: suaranya mulai lebih cepat dan tetap lancar saat sinyal lemah.';

  @override
  String get dirTitle => 'Rute';

  @override
  String get dirFrom => 'Dari';

  @override
  String get dirTo => 'Ke';

  @override
  String get dirFromHere => 'Lokasi Anda sekarang';

  @override
  String get dirModeDriving => 'Mobil atau taksi';

  @override
  String get dirModeWalking => 'Jalan kaki';

  @override
  String get dirModeTransit => 'Transportasi umum';

  @override
  String get dirModeBicycling => 'Sepeda';

  @override
  String get dirShare => 'Bagikan rute';

  @override
  String dirNote(String name) {
    return 'Catatan $name';
  }

  @override
  String get dirMapsNote =>
      'Peta, lalu lintas, dan waktu terbuka di aplikasi peta Anda.';

  @override
  String walletShareTip(String name) {
    return 'Tiket di email atau File: bagikan ke TravelBuddy, atau tunjukkan ke $name dengan kamera.';
  }

  @override
  String get dirMapByGoogle => 'Rute: Google';

  @override
  String dirMinutes(int n) {
    return '$n mnt';
  }

  @override
  String dirHoursMinutes(int h, int m) {
    return '$h j $m mnt';
  }

  @override
  String get placeDirections => 'Rute';

  @override
  String placePhotoBy(String author) {
    return 'Foto: $author';
  }

  @override
  String get placePhotosGoogle => 'Foto dan info tempat dari Google Maps';

  @override
  String privacyMaps(String name) {
    return 'Tempat dan rute yang ditampilkan $name: nama tempat atau kedua ujung rute dikirim lewat server kami ke Google Maps, dan foto serta peta Google dimuat dari Google; tidak ada yang disimpan.';
  }

  @override
  String get extraTraffic => 'Polisi lalu lintas';

  @override
  String get extraTourist => 'Bantuan wisatawan';

  @override
  String get extraNonEmergency => 'Polisi, tidak darurat';

  @override
  String get extraMunicipal => 'Polisi setempat';

  @override
  String get extraCoastGuard => 'Penjaga pantai';

  @override
  String get extraSea => 'Penyelamatan di laut';

  @override
  String get extraMountain => 'Penyelamatan gunung';

  @override
  String get extraSearchRescue => 'Pencarian dan pertolongan';

  @override
  String get extraCivil => 'Perlindungan sipil';

  @override
  String get extraGas => 'Kebocoran gas';

  @override
  String get extraElectricity => 'Listrik padam';

  @override
  String get extraWater => 'Darurat air';

  @override
  String get extraPoison => 'Pusat informasi keracunan';

  @override
  String get extraRoad => 'Bantuan di jalan';

  @override
  String get extraChildren => 'Layanan bantuan anak';

  @override
  String get extraCrisis => 'Layanan krisis';

  @override
  String get extraViolence => 'Kekerasan dalam rumah tangga';

  @override
  String get extraDoctor => 'Dokter, tidak darurat';

  @override
  String get extraForest => 'Kebakaran hutan';

  @override
  String get extraDeaf => 'Teks atau SMS untuk penelepon tunarungu';

  @override
  String get extraMobile => 'Dari ponsel';

  @override
  String get extraSourceEnglish =>
      'Selengkapnya dari sumber, dalam bahasa Inggris';

  @override
  String talkLimitNext(String time) {
    return 'Percakapan hari ini sudah habis. Percakapan baru mulai pukul $time.';
  }

  @override
  String get talkLimitStill =>
      'Ini tetap berfungsi tanpa percakapan, bahkan offline:';

  @override
  String get talkLimitHelp => 'Nomor darurat';

  @override
  String get talkLimitWallet => 'Tiket dan dokumen Anda';

  @override
  String get talkLimitToday => 'Rencana hari ini';

  @override
  String convLeft(int count) {
    return 'Sisa percakapan hari ini: $count';
  }

  @override
  String get extraAdvice => 'Saluran saran darurat';

  @override
  String helpDialKeypad(String number) {
    return '$number disalin. iPhone hanya memanggil nomor dengan # atau * dari papan tombol: buka Telepon, tempel, lalu panggil.';
  }

  @override
  String get extraFreeCall => 'Panggilan gratis';

  @override
  String get extraPaidCall => 'Panggilan berbayar';

  @override
  String get photoCameraOff =>
      'Kamera dimatikan untuk TravelBuddy. Pilih foto saja, atau izinkan kamera di pengaturan ponsel.';

  @override
  String get photoLibraryOff =>
      'TravelBuddy tidak dapat melihat foto Anda. Ambil foto saja, atau izinkan akses foto di pengaturan ponsel.';

  @override
  String get walletPhotoAdd => 'Tambahkan fotonya';

  @override
  String get walletSectionDetails => 'Detail';

  @override
  String get medYourPlans => 'Obat Anda';

  @override
  String get flightsTitle => 'Penerbangan';

  @override
  String get flightsFrom => 'Dari';

  @override
  String get flightsTo => 'Ke';

  @override
  String get flightsChoosePlace => 'Pilih bandara atau kota';

  @override
  String get flightsPlaceHint => 'Kota atau bandara';

  @override
  String get flightsPlaceNone => 'Tidak ada bandara atau kota dengan nama itu.';

  @override
  String get flightsSwap => 'Tukar asal dan tujuan';

  @override
  String get flightsDates => 'Tanggal';

  @override
  String get flightsDepart => 'Berangkat';

  @override
  String get flightsReturn => 'Pulang';

  @override
  String get flightsOneWay => 'Jadikan sekali jalan';

  @override
  String get flightsAddReturn => 'Tambah penerbangan pulang';

  @override
  String get flightsWho => 'Wisatawan';

  @override
  String get flightsAdults => 'Dewasa';

  @override
  String flightsChildAge(int number) {
    return 'Usia anak $number';
  }

  @override
  String get flightsAddChild => 'Tambah anak';

  @override
  String get flightsRemoveChild => 'Hapus anak ini';

  @override
  String get flightsCabin => 'Kabin';

  @override
  String get flightsCabinEconomy => 'Ekonomi';

  @override
  String get flightsCabinPremium => 'Ekonomi premium';

  @override
  String get flightsCabinBusiness => 'Bisnis';

  @override
  String get flightsCabinFirst => 'Utama';

  @override
  String get flightsNonstop => 'Hanya langsung';

  @override
  String get flightsSearch => 'Cari penerbangan';

  @override
  String get flightsNeedPlaces => 'Pilih kota asal dan tujuan.';

  @override
  String get flightsPaidToProvider =>
      'Tarif langsung dari maskapai, sudah termasuk pajak dan biaya. Pembayaran diteruskan ke maskapai melalui mitra pemesanan kami.';

  @override
  String get flightsSearching => 'Menanyakan tarif ke maskapai…';

  @override
  String get flightsNone => 'Tidak ada penerbangan yang cocok.';

  @override
  String get flightsNoneHint =>
      'Coba tanggal lain atau bandara terdekat, atau izinkan transit.';

  @override
  String get flightsSortCheapest => 'Termurah';

  @override
  String get flightsSortFastest => 'Tercepat';

  @override
  String get flightsSortEarliest => 'Paling awal';

  @override
  String get flightsNonstopLabel => 'Langsung';

  @override
  String flightsStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transit',
    );
    return '$_temp0';
  }

  @override
  String flightsTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wisatawan',
    );
    return '$_temp0';
  }

  @override
  String flightsCheckedBags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagasi terdaftar',
      zero: 'Tanpa bagasi terdaftar',
    );
    return '$_temp0';
  }

  @override
  String flightsCarryOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagasi kabin',
      zero: 'Tanpa bagasi kabin',
    );
    return '$_temp0';
  }

  @override
  String get flightsRefundable => 'Dapat dikembalikan';

  @override
  String get flightsNotRefundable => 'Tidak dapat dikembalikan';

  @override
  String get flightsTotalIncluded =>
      'Total untuk semua, termasuk pajak dan biaya';

  @override
  String get flightsTestMode =>
      'Mode uji: tarif contoh dari maskapai uji penyedia. Tidak ada yang dipesan atau ditagih sungguhan.';

  @override
  String get flightsOff =>
      'Pencarian penerbangan di TravelBuddy sedang tidak tersedia. Google Flights sudah menyiapkan tanggal ini.';

  @override
  String get flightsLimit =>
      'Pencarian penerbangan hari ini sudah habis. Coba lagi besok.';

  @override
  String get flightsOffline =>
      'Maskapai tidak merespons. Periksa koneksi Anda lalu coba lagi.';

  @override
  String get flightsRetry => 'Coba lagi';

  @override
  String get flightsOpenGoogle => 'Buka Google Flights';

  @override
  String get flightsOfferGone =>
      'Tarif ini sudah tidak tersedia. Cari lagi tarif terbaru.';

  @override
  String get flightsRefused =>
      'Maskapai tidak menerima data ini. Periksa nama dan tanggal lahir.';

  @override
  String get flightsUnconfirmed =>
      'Jawaban maskapai tidak sampai. Periksa email Anda untuk konfirmasi sebelum mencoba lagi.';

  @override
  String get flightsBookingOff =>
      'Pemesanan di dalam TravelBuddy segera dibuka. Sampai saat itu, pesan tarif ini di maskapai atau di Google Flights.';

  @override
  String get flightsSearchAgain => 'Cari lagi';

  @override
  String get flightsReview => 'Tinjau dan pesan';

  @override
  String get flightsTotalToPay => 'Total yang dibayar';

  @override
  String flightsTaxIncluded(String amount) {
    return 'Termasuk pajak dan biaya $amount';
  }

  @override
  String get flightsCheckingPrice => 'Memeriksa tarif ke maskapai…';

  @override
  String flightsPriceChecked(String time) {
    return 'Tarif diperiksa ke maskapai pukul $time';
  }

  @override
  String flightsPriceChanged(String was, String now) {
    return 'Tarif berubah dari $was menjadi $now. Periksa sebelum memesan.';
  }

  @override
  String get flightsOutbound => 'Pergi';

  @override
  String flightsLayover(String time, String place) {
    return '$time untuk ganti pesawat di $place';
  }

  @override
  String flightsOperatedBy(String airline) {
    return 'Dioperasikan oleh $airline';
  }

  @override
  String get flightsRules => 'Bagasi dan ketentuan';

  @override
  String get flightsChanges => 'Perubahan';

  @override
  String get flightsRefunds => 'Pengembalian dana';

  @override
  String get flightsRuleYes => 'Boleh';

  @override
  String flightsRuleFee(String amount) {
    return 'Boleh, biaya $amount';
  }

  @override
  String get flightsRuleNo => 'Tidak boleh';

  @override
  String get flightsRuleAsk => 'Tanyakan ke maskapai';

  @override
  String flightsTraveler(int number) {
    return 'Wisatawan $number';
  }

  @override
  String get flightsAdult => 'Dewasa';

  @override
  String get flightsChild => 'Anak';

  @override
  String get flightsNamesAsPassport => 'Nama persis seperti di paspor.';

  @override
  String get flightsTitleField => 'Sapaan';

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
  String get flightsGivenNames => 'Nama depan';

  @override
  String get flightsFamilyName => 'Nama keluarga';

  @override
  String get flightsBornOn => 'Tanggal lahir';

  @override
  String get flightsSex => 'Jenis kelamin, sesuai paspor';

  @override
  String get flightsFemale => 'Perempuan';

  @override
  String get flightsMale => 'Laki-laki';

  @override
  String get flightsContact => 'Kontak untuk maskapai';

  @override
  String get flightsContactHint =>
      'Maskapai mengirim perubahan jadwal dan keterlambatan ke sini.';

  @override
  String get flightsEmail => 'Email';

  @override
  String get flightsPhone => 'Nomor ponsel dengan kode negara';

  @override
  String get flightsAccept =>
      'Saya sudah memeriksa nama dan menyetujui ketentuan pengangkutan maskapai.';

  @override
  String get flightsConditions => 'Ketentuan pengangkutan maskapai';

  @override
  String get flightsMissing => 'Isi data setiap wisatawan untuk memesan.';

  @override
  String get flightsBadEmail => 'Masukkan alamat email yang valid.';

  @override
  String get flightsBadPhone =>
      'Masukkan nomor ponsel dengan + dan kode negara.';

  @override
  String get flightsAcceptFirst =>
      'Centang kotak untuk menyetujui ketentuan maskapai.';

  @override
  String flightsBook(String amount) {
    return 'Pesan seharga $amount';
  }

  @override
  String get flightsBooking => 'Memesan ke maskapai…';

  @override
  String get flightsBooked => 'Pesanan Anda berhasil';

  @override
  String get flightsReference => 'Kode pemesanan';

  @override
  String flightsReferenceHint(String airline) {
    return 'Gunakan untuk check-in dan mengelola pesanan di $airline.';
  }

  @override
  String get flightsCopy => 'Salin kode pemesanan';

  @override
  String get flightsCopied => 'Kode pemesanan disalin';

  @override
  String get flightsTotalPaid => 'Total dibayar';

  @override
  String get flightsSavedWallet =>
      'Disimpan di Dompet Anda bersama kode pemesanan.';

  @override
  String get flightsDone => 'Selesai';

  @override
  String flightsWalletTitle(String from, String to) {
    return 'Penerbangan $from ke $to';
  }

  @override
  String get flightsTestBooking => 'Pemesanan uji: bukan tiket sungguhan.';

  @override
  String flightsHours(int h) {
    return '$h j';
  }

  @override
  String get travelerChild => 'Anak di bawah 18 tahun';

  @override
  String get travelerChildAge => 'Usia hari ini';

  @override
  String travelerAgeYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age tahun',
      zero: 'Di bawah 1 tahun',
    );
    return '$_temp0';
  }

  @override
  String travelerChildAgeShort(int age) {
    return '$age tahun';
  }

  @override
  String get staysTitle => 'Hotel';

  @override
  String get staysWhere => 'Tempat menginap';

  @override
  String get staysChoosePlace => 'Pilih kota atau area';

  @override
  String get staysSearch => 'Cari hotel';

  @override
  String get staysNeedPlace => 'Pilih tempat Anda ingin menginap.';

  @override
  String get staysTooLong => 'Menginap paling lama 30 malam.';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    return '$_temp0';
  }

  @override
  String staysRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kamar',
    );
    return '$_temp0';
  }

  @override
  String get staysRoomsLabel => 'Kamar';

  @override
  String get staysPaidToProvider =>
      'Harga datang langsung dari hotel, untuk seluruh masa menginap. Pembayaran diteruskan ke hotel melalui mitra pemesanan kami.';

  @override
  String get staysSearching => 'Menanyakan harga ke hotel…';

  @override
  String get staysTestMode =>
      'Mode uji: hotel contoh dari sistem uji penyedia. Tidak ada yang benar-benar dipesan atau ditagih.';

  @override
  String get staysSortRating => 'Nilai terbaik';

  @override
  String get staysNone =>
      'Tidak ada hotel di sini untuk tanggal ini. Coba tanggal lain atau area terdekat.';

  @override
  String get staysOpenBookingCom => 'Buka Booking.com';

  @override
  String staysTotalFor(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'Total untuk $nights malam, termasuk pajak',
    );
    return '$_temp0';
  }

  @override
  String staysPlusAtHotel(String amount) {
    return '+ $amount di hotel';
  }

  @override
  String staysStars(int count) {
    return 'Hotel bintang $count';
  }

  @override
  String staysReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ulasan',
    );
    return '$_temp0';
  }

  @override
  String get staysChooseRoom => 'Pilih kamar';

  @override
  String staysCheckInAfter(String time) {
    return 'Check-in mulai $time';
  }

  @override
  String staysCheckOutBefore(String time) {
    return 'Check-out paling lambat $time';
  }

  @override
  String get staysNoRooms =>
      'Tidak ada kamar tersisa untuk tanggal ini. Coba tanggal lain atau hotel lain.';

  @override
  String get staysRoom => 'Kamar';

  @override
  String get staysLocalTimes =>
      'Waktu ditampilkan dalam zona waktu ponsel Anda.';

  @override
  String get staysRoomOnly => 'Hanya kamar';

  @override
  String get staysBreakfast => 'Termasuk sarapan';

  @override
  String get staysHalfBoard => 'Termasuk sarapan dan makan malam';

  @override
  String get staysFullBoard => 'Termasuk semua makan';

  @override
  String get staysAllInclusive => 'Semua termasuk';

  @override
  String staysFreeCancelUntil(String when) {
    return 'Pembatalan gratis hingga $when';
  }

  @override
  String get staysPartRefund => 'Dapat dikembalikan sebagian';

  @override
  String get staysNoRefund => 'Tidak dapat dikembalikan';

  @override
  String get staysPayAtHotel => 'Bayar di hotel';

  @override
  String get staysChoose => 'Pilih kamar ini';

  @override
  String get staysYourStay => 'Masa menginap Anda';

  @override
  String get staysCancellation => 'Pembatalan';

  @override
  String staysRefundBefore(String amount, String when) {
    return '$amount kembali jika dibatalkan sebelum $when';
  }

  @override
  String staysDueAtHotel(String amount) {
    return 'Ditambah $amount dibayar di hotel (misalnya pajak kota)';
  }

  @override
  String get staysChecking => 'Memeriksa harga dengan hotel…';

  @override
  String staysChecked(String time) {
    return 'Harga diperiksa dengan hotel pukul $time';
  }

  @override
  String get staysBookingSoon =>
      'Pemesanan di dalam TravelBuddy segera dibuka. Sementara itu, pesan kamar ini di Booking.com; tanggal dan tamu Anda sudah terisi.';

  @override
  String get staysPayAtHotelNote =>
      'Tarif ini dibayar di hotel, jadi dipesan langsung dengan hotel: Booking.com sudah berisi tanggal dan tamu Anda.';

  @override
  String get staysLeadGuest => 'Tamu';

  @override
  String get staysLeadGuestHint =>
      'Kamar dipesan atas nama ini. Bawa identitas yang sesuai untuk check-in.';

  @override
  String get staysRequests => 'Permintaan untuk hotel (opsional)';

  @override
  String get staysRequestsHint =>
      'Misalnya kamar yang tenang atau tiba larut. Tanpa info kesehatan.';

  @override
  String get staysAccept =>
      'Saya sudah memeriksa nama dan tanggal dan menerima ketentuan pembatalan hotel.';

  @override
  String get staysAcceptFirst =>
      'Centang kotak untuk mengonfirmasi nama, tanggal, dan ketentuan pembatalan.';

  @override
  String get staysOtherRooms => 'Kamar lain';

  @override
  String get staysBooking => 'Memesan dengan hotel…';

  @override
  String get staysReferenceHint =>
      'Tunjukkan saat check-in dan gunakan untuk mengelola pemesanan dengan hotel.';

  @override
  String get staysTestBooking => 'Pemesanan uji: bukan reservasi sungguhan.';

  @override
  String get planNone => 'Perjalanan ini belum punya rencana';

  @override
  String planNoneBody(String name) {
    return 'Minta $name merencanakannya: rencananya, beserta sumbernya, muncul di sini.';
  }

  @override
  String costYouPay(String to, String amount) {
    return 'Anda membayar $to $amount';
  }

  @override
  String costPaysYou(String from, String amount) {
    return '$from membayar Anda $amount';
  }

  @override
  String get hereTypeLabel => 'Atau ketik lokasi Anda';

  @override
  String get hereTypeHint =>
      'Jalan, stasiun, atau tempat terkenal, dengan kotanya';

  @override
  String get hereTypeUse => 'Gunakan tempat ini';

  @override
  String hereTypedNote(String name) {
    return 'Anda mengetik tempat ini. $name memakainya sampai lokasi ponsel diizinkan.';
  }

  @override
  String get hereTypeAgain => 'Ketik tempat lain';

  @override
  String get tripDraftRestored =>
      'Anda sedang menambahkan perjalanan ini saat TravelBuddy tertutup. Semua yang Anda isi masih ada.';

  @override
  String get tripDraftStartOver => 'Mulai dari awal';

  @override
  String get rideIdPhoto => 'Kartu identitas pengemudi (opsional)';

  @override
  String get rideIdPhotoNote =>
      'Jika pengemudi memajang kartu identitas, fotonya membantu bila Anda perlu menemukan mobilnya lagi.';

  @override
  String get ridePlace => 'Tempat Anda naik (opsional)';

  @override
  String rideSharePlace(String place) {
    return 'Dijemput di: $place';
  }

  @override
  String tapTitle(String name) {
    return '$name perlu persetujuan Anda';
  }

  @override
  String get tapConfirm => 'Konfirmasi';

  @override
  String get tapNotNow => 'Nanti saja';

  @override
  String get tapRemember => 'Ingat ini';

  @override
  String get tapForgetAll => 'Lupakan semua yang diingat';

  @override
  String get tapAddTraveler => 'Tambahkan pelancong ke perjalanan';

  @override
  String get tapDeleteTrip => 'Hapus perjalanan ini';

  @override
  String get tapSaveWallet => 'Simpan ke Dompet';

  @override
  String get tapMarkUsed => 'Tandai sudah dipakai';

  @override
  String get tapMarkNotUsed => 'Tandai belum dipakai';

  @override
  String get tapDeleteWallet => 'Hapus dari Dompet';

  @override
  String get tapSaveChildCard => 'Simpan kartu anak';

  @override
  String get tapDeleteChildCard => 'Hapus kartu anak';

  @override
  String get tapConfirmMedicine => 'Konfirmasi obat dan nyalakan pengingatnya';

  @override
  String get tapDeleteMedicine => 'Hapus obat dan riwayatnya';

  @override
  String get tapRecordDose => 'Catat dosis';

  @override
  String get tapMedicineNames => 'Ubah cara pengingat menampilkan nama obat';

  @override
  String get tapSetting => 'Ubah setelan';

  @override
  String get tapDeleteAll => 'Hapus semua di ponsel ini';

  @override
  String get tapDiscardSetAside =>
      'Hapus salinan yang disimpan setelah pemulihan';

  @override
  String get tapGoAhead => 'Lanjutkan';

  @override
  String get lostTitle => 'Dompet atau kartu hilang';

  @override
  String get lostSubtitle => 'Langkah tenang, berurutan';

  @override
  String get lostIntro =>
      'Satu langkah setiap kali. Ketuk langkah yang sudah selesai.';

  @override
  String get lostDanger =>
      'Dalam bahaya atau terluka? Hubungi nomor darurat dulu.';

  @override
  String get lostEmergencyNumbers => 'Nomor darurat';

  @override
  String get lostFindPolice => 'Kantor polisi terdekat';

  @override
  String get lostStepSearch =>
      'Periksa tas dan saku Anda, lalu ingat di mana terakhir kali Anda membayar. Jika di toko atau taksi, telepon mereka.';

  @override
  String get lostStepBlock =>
      'Blokir kartu Anda sekarang, meski dompet mungkin ditemukan: di aplikasi bank Anda, atau lewat nomor telepon di situs webnya.';

  @override
  String get lostStepPolice =>
      'Laporkan ke kantor polisi terdekat dan minta nomor laporan: bank dan asuransi memintanya.';

  @override
  String get lostStepPassport =>
      'Jika paspor atau kartu identitas Anda ada di dalamnya, hubungi kedutaan atau konsulat negara Anda untuk penggantinya.';

  @override
  String get lostStepWallet =>
      'Tiket, pass, dan pemesanan Anda di Dompet TravelBuddy masih ada di ponsel ini.';

  @override
  String get tapKeepsPhoto =>
      'Foto yang Anda tunjukkan disimpan sebagai aslinya.';

  @override
  String get staysWho => 'Tamu';

  @override
  String staysGuestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tamu',
    );
    return '$_temp0';
  }

  @override
  String get staysMissing => 'Isi nama tamu untuk memesan.';

  @override
  String get privacyExport => 'Ekspor data saya';

  @override
  String privacyExportText(String name) {
    return 'Satu file berisi perjalanan, rekan perjalanan, dompet, kartu anak, perjalanan taksi, obat, dan hal yang diingat $name, beserta fotonya. Anda yang memilih tempat menyimpan atau mengirimnya; TravelBuddy tidak mengirimnya ke mana pun.';
  }

  @override
  String get privacyExportSubject => 'Data TravelBuddy saya';

  @override
  String get privacyExportFailed => 'File tidak dapat dibuat. Coba lagi.';

  @override
  String get familyTitle => 'Kebutuhan keluarga';

  @override
  String get familySubtitle =>
      'Toilet, ruang ganti popok, ruang menyusui di dekat Anda';

  @override
  String get familyIntro =>
      'Setiap tombol membuka aplikasi peta Anda di tempat terdekat. Jam buka, akses, dan ulasan sesuai yang ditampilkan aplikasi peta; periksa di sana.';

  @override
  String get familyOpensMaps => 'Membuka aplikasi peta di dekat Anda';

  @override
  String get familyToilets => 'Toilet';

  @override
  String get familyChanging => 'Ruang ganti popok';

  @override
  String get familyNursing => 'Ruang menyusui';

  @override
  String get familyPharmacy => 'Apotek';

  @override
  String get familyPlayground => 'Taman bermain';

  @override
  String get familyFood => 'Tempat makan ramah keluarga';

  @override
  String familyStroller(String name) {
    return 'Dengan kereta dorong bayi: minta rute kepada $name. Ia menandai stasiun atau rute yang hanya bertangga, dan bilang \"tidak diketahui\" bila sumber tidak menyebut ada lift.';
  }

  @override
  String familyFares(String name) {
    return 'Tarif anak dan usia gratis berbeda per operator. $name menandai tarif anak sebagai perkiraan kecuali ia menunjukkan sumbernya.';
  }

  @override
  String get walletCancelBooking => 'Batalkan pemesanan';

  @override
  String get walletCancelTitle => 'Batalkan pemesanan ini?';

  @override
  String walletCancelRefund(String amount) {
    return 'Maskapai mengembalikan $amount.';
  }

  @override
  String get walletCancelNoRefund => 'Tarif ini tidak dapat dikembalikan.';

  @override
  String get walletCancelRefundUnknown =>
      'Maskapai belum menyebut berapa yang dikembalikan.';

  @override
  String get walletCancelToPayment => 'Dana kembali ke cara pemesanan dibayar.';

  @override
  String get walletCancelToVoucher =>
      'Dana datang sebagai voucher maskapai, bukan uang.';

  @override
  String get walletCancelCredits =>
      'Maskapai juga memberi kredit untuk penerbangan berikutnya.';

  @override
  String walletCancelUntil(String time) {
    return 'Ketentuan ini berlaku sampai $time.';
  }

  @override
  String get walletCancelTest =>
      'Pemesanan uji: tidak ada yang membayar, jadi tidak ada uang yang berpindah.';

  @override
  String get walletCancelKeep => 'Pertahankan pemesanan';

  @override
  String get walletCancelled => 'Pemesanan dibatalkan.';

  @override
  String walletCancelledNote(String amount) {
    return 'Dibatalkan di maskapai. Pengembalian: $amount';
  }

  @override
  String get walletStatusCancelled => 'Dibatalkan';

  @override
  String walletCancelledBanner(String date) {
    return 'Dibatalkan di maskapai pada $date.';
  }

  @override
  String get walletCancelNotYours =>
      'Pemesanan ini dibuat di ponsel lain. Batalkan di maskapai dengan kode pemesanan.';

  @override
  String get walletCancelRefused =>
      'Maskapai tidak bisa membatalkannya di sini. Hubungi maskapai dengan kode pemesanan.';

  @override
  String get walletCancelExpired =>
      'Ketentuan itu sudah kedaluwarsa. Minta ketentuan terbaru lagi.';

  @override
  String get walletCancelOffline =>
      'Maskapai tidak menjawab. Tidak ada yang dibatalkan; coba lagi.';

  @override
  String get walletCancelUnconfirmed =>
      'Jawaban hilang di jalan. Periksa email sebelum mencoba lagi: pemesanan mungkin sudah dibatalkan.';

  @override
  String get walletCancelLimit =>
      'Ponsel ini sudah terlalu sering meminta hari ini. Coba lagi besok.';

  @override
  String get walletCancelOff =>
      'Pembatalan di TravelBuddy belum tersedia saat ini. Hubungi maskapai dengan kode pemesanan.';

  @override
  String get checkInTitle => 'Lapor aman';

  @override
  String get checkInSubtitle =>
      'Jika Anda tidak lapor tepat waktu, orang tepercaya dikirimi email';

  @override
  String get checkInIntro =>
      'Pergi sendirian? Tetapkan waktu. Jika sesaat setelahnya Anda belum lapor, kontak Anda menerima satu email berisi rencana Anda dan, jika Anda mau, lokasi Anda. Server TravelBuddy yang mengirimnya, jadi tetap berfungsi meski ponsel mati atau hilang.';

  @override
  String get checkInOff =>
      'Peringatan lapor aman belum diaktifkan. Setelah aktif, Anda bisa mengaturnya di sini.';

  @override
  String get checkInWho => 'Siapa yang diberi tahu';

  @override
  String get checkInYourName => 'Nama Anda, seperti ia mengenal Anda';

  @override
  String get checkInContactName => 'Namanya';

  @override
  String get checkInContactEmail => 'Emailnya';

  @override
  String get checkInNameInvalid => 'Gunakan huruf saja.';

  @override
  String get checkInEmailInvalid => 'Masukkan alamat email.';

  @override
  String get checkInAsk => 'Minta konfirmasi';

  @override
  String checkInAsked(String contact) {
    return 'Kami mengirim tautan ke $contact. Anda bisa mulai setelah ia menekan Konfirmasi di dalamnya.';
  }

  @override
  String get checkInRecheck => 'Periksa lagi';

  @override
  String checkInConfirmed(String contact) {
    return '$contact sudah mengonfirmasi alamatnya.';
  }

  @override
  String checkInStopped(String contact) {
    return '$contact telah menghentikan email dari TravelBuddy. Pilih orang lain.';
  }

  @override
  String get checkInWhen => 'Kapan Anda akan lapor?';

  @override
  String checkInChipMinutes(int minutes) {
    return '$minutes mnt';
  }

  @override
  String checkInChipHours(int hours) {
    return '$hours jam';
  }

  @override
  String get checkInPickTime => 'Pilih waktu';

  @override
  String checkInDueText(String time) {
    return 'Lapor sebelum $time';
  }

  @override
  String get checkInTimeInvalid =>
      'Pilih waktu antara 5 menit dan 24 jam dari sekarang.';

  @override
  String get checkInGrace => 'Kirim email setelah';

  @override
  String checkInGraceText(String contact, int minutes) {
    return 'Jika $minutes menit setelah waktu itu Anda belum lapor, $contact menerima satu email.';
  }

  @override
  String get checkInPlan => 'Rencana Anda (opsional)';

  @override
  String get checkInPlanHint => 'Ke mana Anda pergi dan bagaimana Anda kembali';

  @override
  String get checkInShare => 'Sertakan lokasi saya';

  @override
  String get checkInShareText =>
      'Hanya dikirim jika Anda tidak lapor: lokasi terakhir yang diketahui, dengan waktu dan akurasinya.';

  @override
  String get checkInStart => 'Mulai lapor aman';

  @override
  String get checkInChannels => 'Cara memberi tahu';

  @override
  String checkInChannelEmail(String contact) {
    return 'Email ke $contact';
  }

  @override
  String get checkInChannelEmailAny => 'Email';

  @override
  String get checkInChannelSms => 'Pesan teks (SMS)';

  @override
  String get checkInChannelApp => 'Notifikasi di aplikasi TravelBuddy-nya';

  @override
  String get checkInReady => 'Siap';

  @override
  String get checkInNotAvailable => 'Belum tersedia';

  @override
  String checkInSentAt(String time) {
    return 'Terkirim pukul $time';
  }

  @override
  String get checkInNotSent => 'Tidak dapat dikirim';

  @override
  String get checkInBy => 'Lapor sebelum';

  @override
  String checkInLeftHours(int hours, int minutes) {
    return 'Sisa $hours jam $minutes mnt';
  }

  @override
  String checkInLeftMinutes(int minutes) {
    return 'Sisa $minutes mnt';
  }

  @override
  String checkInAlertAt(String contact, String time) {
    return 'Jika Anda tidak lapor, $contact dikirimi email pukul $time.';
  }

  @override
  String checkInOverdue(String contact, String time) {
    return 'Waktu lapor Anda sudah lewat. Lapor sekarang, atau $contact dikirimi email pukul $time.';
  }

  @override
  String get checkInSafe => 'Saya aman: akhiri';

  @override
  String get checkInExtend => 'Tambah 30 menit';

  @override
  String get checkInEnded => 'Lapor aman berakhir. Tidak ada yang dikirim.';

  @override
  String checkInEndedAfterAlert(String contact) {
    return 'Lapor aman berakhir. Beri tahu $contact bahwa Anda aman.';
  }

  @override
  String checkInMissedSent(String contact, String time) {
    return 'Anda tidak lapor. $contact dikirimi email pukul $time.';
  }

  @override
  String checkInMissedFailed(String contact) {
    return 'Anda tidak lapor, tetapi email ke $contact tidak dapat dikirim. Jika butuh bantuan, hubungi nomor darurat setempat.';
  }

  @override
  String checkInLastHeard(String time) {
    return 'Server terakhir mendapat kabar dari ponsel ini pukul $time.';
  }

  @override
  String get checkInReminders =>
      'Ponsel ini akan mengingatkan Anda sebelum waktunya.';

  @override
  String get checkInRemindersOff =>
      'Notifikasi mati, jadi ponsel ini tidak akan mengingatkan Anda. Perhatikan waktunya.';

  @override
  String get checkInNoLocation =>
      'Lokasi Anda tidak dapat dibaca, jadi tidak disertakan.';

  @override
  String get checkInReminderTitle => 'Waktunya lapor';

  @override
  String checkInReminderSoonTitle(String time) {
    return 'Lapor sebelum $time';
  }

  @override
  String checkInReminderBody(String contact, String time) {
    return 'Buka TravelBuddy dan ketuk Saya aman, atau $contact dikirimi email pukul $time.';
  }

  @override
  String get checkInChannelName => 'Pengingat lapor aman';

  @override
  String checkInTroubleNotConfirmed(String contact) {
    return '$contact belum mengonfirmasi. Minta ia membuka email dan menekan Konfirmasi.';
  }

  @override
  String get checkInTroubleGone =>
      'Server tidak lagi menyimpan lapor aman ini. Sudah berakhir.';

  @override
  String get checkInTroubleLimit =>
      'Ponsel ini sudah mencapai batas hari ini. Coba lagi besok.';

  @override
  String get checkInTroubleOffline =>
      'Tidak ada koneksi. Tidak ada yang berubah: coba lagi saat online.';

  @override
  String get checkInTroubleBusy =>
      'Server sedang sibuk. Tidak ada yang berubah: coba lagi sebentar lagi.';

  @override
  String get checkInTroubleRejected =>
      'Tidak berhasil. Tidak ada yang berubah.';

  @override
  String checkInDeleteNote(String contact) {
    return 'Lapor aman Anda akan diakhiri dulu: $contact tidak akan dikirimi email.';
  }

  @override
  String get privacyCheckIn =>
      'Lapor aman: selama berjalan, nama Anda, nama dan email kontak Anda, rencana Anda, dan lokasi Anda jika Anda mau, dikirim ke server TravelBuddy. Jika Anda tidak lapor, kontak Anda menerimanya dalam satu email. Server menghapus lapor aman saat berakhir (yang terlewat sehari kemudian) dan melupakan alamat kontak setelah setahun tidak dipakai, atau langsung jika ia menghentikan email.';

  @override
  String get convContinueTitle => 'Lanjutkan dari yang terakhir';

  @override
  String convContinueLast(String said) {
    return 'Kata terakhir: “$said”';
  }

  @override
  String get convContinue => 'Lanjutkan percakapan';

  @override
  String get convStartNew => 'Mulai percakapan baru';

  @override
  String get convContinueNote =>
      'Percakapan bisa dilanjutkan hingga 2 jam setelah berakhir. Melanjutkan dihitung sebagai salah satu percakapan hari ini.';

  @override
  String get convNotContinued =>
      'Percakapan sebelumnya tidak bisa dilanjutkan. Mulai yang baru.';

  @override
  String get stepperLess => 'kurangi satu';

  @override
  String get stepperMore => 'tambah satu';

  @override
  String get tripShareRow => 'Bagikan dengan teman perjalanan';

  @override
  String get tripShareRowNote =>
      'Mereka melihat perjalanan di ponsel mereka dan juga bisa mengubahnya';

  @override
  String tripSharedWith(String names) {
    return 'Dibagikan dengan $names';
  }

  @override
  String get tripJoin => 'Gabung ke perjalanan bersama';

  @override
  String get groupTitle => 'Bagikan perjalanan ini';

  @override
  String get groupIntro =>
      'Orang yang kamu undang melihat perjalanan ini di ponsel mereka dan juga bisa mengubahnya. Perubahan sampai ke semua orang saat ponsel mereka online.';

  @override
  String get groupWhatShared => 'Yang dibagikan';

  @override
  String get groupShared =>
      'Judul, tempat, dan tanggal perjalanan, rencana dan anggarannya, nama para pelancong, dan biaya bersama.';

  @override
  String get groupNotShared =>
      'Tidak pernah dibagikan: dompetmu, obat-obatan, kartu anak, check-in, dan percakapan dengan Lina.';

  @override
  String get groupKeptBefore =>
      'Salinan bersama disimpan di server TravelBuddy sampai 30 hari setelah perjalanan berakhir (setahun untuk perjalanan tanpa tanggal), atau sampai semua orang berhenti berbagi.';

  @override
  String groupKept(String date) {
    return 'Salinan bersama dihapus dari server TravelBuddy pada $date, atau begitu semua orang berhenti berbagi.';
  }

  @override
  String get groupYourName => 'Namamu, seperti yang akan dilihat orang lain';

  @override
  String get groupNameInvalid =>
      'Gunakan 1 sampai 40 huruf, angka, spasi, titik, atau tanda hubung.';

  @override
  String get groupShareButton => 'Bagikan perjalanan ini';

  @override
  String get groupInvite => 'Undangan';

  @override
  String groupInviteNote(String date) {
    return 'Kirim hanya ke orang yang kamu undang: siapa pun yang memilikinya bisa bergabung sampai $date.';
  }

  @override
  String get groupInviteSend => 'Kirim undangan';

  @override
  String get groupInviteCopy => 'Salin';

  @override
  String get groupInviteCopied => 'Undangan disalin';

  @override
  String get groupInviteNew => 'Buat undangan baru';

  @override
  String get groupInviteNewNote => 'Undangan sebelumnya tidak berlaku lagi.';

  @override
  String groupInviteMessage(String trip, String code) {
    return 'Gabung ke perjalananku “$trip” di TravelBuddy: di tab Perjalanan pilih “Gabung ke perjalanan bersama” lalu tempel undangan ini: $code';
  }

  @override
  String get groupMembers => 'Yang berbagi perjalanan ini';

  @override
  String groupMe(String name) {
    return '$name (kamu)';
  }

  @override
  String groupLeft(String names) {
    return 'Berhenti berbagi: $names';
  }

  @override
  String get groupSyncNow => 'Sinkronkan sekarang';

  @override
  String groupUpToDate(String time) {
    return 'Terbaru · disinkronkan pukul $time';
  }

  @override
  String groupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perubahan menunggu dikirim',
    );
    return '$_temp0';
  }

  @override
  String get groupOffline =>
      'Tidak ada koneksi. Perubahanmu tetap di ponsel ini dan dikirim saat online lagi.';

  @override
  String groupLastChange(String who, String time) {
    return 'Perubahan terakhir: $who, $time';
  }

  @override
  String get groupConflictsTitle => 'Diubah di dua ponsel';

  @override
  String groupConflictBody(String who) {
    return 'Juga diubah oleh: $who. Pilih versi yang dipakai semua orang.';
  }

  @override
  String get groupPartTrip => 'Judul, tempat, dan tanggal';

  @override
  String get groupPartPlan => 'Rencana';

  @override
  String get groupPartBudget => 'Anggaran';

  @override
  String get groupPartCosts => 'Mata uang biaya';

  @override
  String get groupPartTraveler => 'Pelancong';

  @override
  String get groupPartExpense => 'Pengeluaran';

  @override
  String groupMine(String value) {
    return 'Milikku: $value';
  }

  @override
  String groupTheirs(String value) {
    return 'Milik mereka: $value';
  }

  @override
  String get groupDeleted => 'dihapus';

  @override
  String get groupKeepMine => 'Pakai milikku';

  @override
  String get groupUseTheirs => 'Pakai milik mereka';

  @override
  String get groupLeave => 'Berhenti berbagi di ponsel ini';

  @override
  String get groupLeaveTitle => 'Berhenti berbagi perjalanan ini?';

  @override
  String get groupLeaveBody =>
      'Kamu tidak akan lagi menerima perubahan orang lain, dan mereka tidak akan lagi menerima perubahanmu. Perjalanan tetap di ponsel ini seperti sekarang.';

  @override
  String get groupLeaveYes => 'Berhenti berbagi';

  @override
  String get groupGone =>
      'Perjalanan ini tidak lagi dibagikan: semua orang lain berhenti berbagi, atau salinan bersama dihapus setelah perjalanan. Salinanmu tetap di ponsel ini.';

  @override
  String get groupOff =>
      'Berbagi perjalanan sedang tidak tersedia. Perjalanan yang sudah dibagikan tetap disinkronkan.';

  @override
  String get groupBusy =>
      'Server TravelBuddy sedang sibuk. Coba lagi dalam satu menit.';

  @override
  String get groupLimit =>
      'Ponsel ini sudah mencapai batas berbagi atau bergabung ke perjalanan hari ini. Coba lagi besok.';

  @override
  String get groupInviteInvalid =>
      'Undangan ini tidak berlaku. Mungkin salah ketik, sudah diganti undangan yang lebih baru, atau lebih dari 7 hari. Minta undangan baru.';

  @override
  String get groupFull =>
      'Perjalanan ini sudah dibagikan oleh 12 orang, batas maksimum perjalanan bersama.';

  @override
  String get groupTooLarge =>
      'Perjalanan ini terlalu besar untuk dibagikan: rencana atau daftar biayanya sangat panjang.';

  @override
  String get groupFailed => 'Tidak berhasil. Coba lagi.';

  @override
  String get groupJoinIntro =>
      'Tempel undangan yang dikirim teman perjalananmu. Perjalanan lalu muncul di ponselmu, dan perubahan sampai ke semua orang.';

  @override
  String get groupJoinCode => 'Undangan';

  @override
  String get groupJoinButton => 'Gabung ke perjalanan';

  @override
  String get groupJoinBadCode =>
      'Itu bukan undangan TravelBuddy. Undangan diawali TB1-.';

  @override
  String groupJoined(String trip) {
    return 'Kamu sudah bergabung ke “$trip”.';
  }

  @override
  String get privacySharedTrips =>
      'Perjalanan bersama: judul, tempat, tanggal, rencana, anggaran, nama pelancong, dan biaya perjalanan bersama, serta nama orang yang berbagi, disimpan di server TravelBuddy sampai 30 hari setelah perjalanan berakhir (setahun untuk perjalanan tanpa tanggal), atau sampai semua orang berhenti berbagi.';

  @override
  String get groupWhereTitle => 'Di mana semua orang';

  @override
  String get groupWhereRowNote =>
      'Tunjukkan satu sama lain di mana kalian berada, dan sepakati titik kumpul';

  @override
  String groupWhereShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orang menunjukkan lokasinya',
    );
    return '$_temp0';
  }

  @override
  String get groupPointTitle => 'Titik kumpul';

  @override
  String get groupPointNone =>
      'Belum ada titik kumpul. Tetapkan satu di tempat Anda berdiri, agar semua bisa menemukannya.';

  @override
  String get groupPointSetHere => 'Tetapkan titik kumpul di sini';

  @override
  String get groupPointMoveHere => 'Pindahkan ke sini';

  @override
  String get groupPointClear => 'Hapus titik kumpul';

  @override
  String groupPointAt(String time) {
    return 'Bertemu pukul $time';
  }

  @override
  String get groupPointNoTime => 'Belum ada jam yang disepakati';

  @override
  String groupPointBy(String name, String time) {
    return 'Ditetapkan oleh $name pukul $time';
  }

  @override
  String groupPointByYou(String time) {
    return 'Ditetapkan oleh Anda pukul $time';
  }

  @override
  String get groupPointWalk => 'Jalan kaki ke sana';

  @override
  String get groupPointDialogTitle => 'Titik kumpul di tempat Anda';

  @override
  String get groupPointHereNote =>
      'Titiknya adalah tempat Anda berdiri sekarang. Semua yang berbagi perjalanan ini akan melihatnya.';

  @override
  String get groupPointLabel => 'Namanya';

  @override
  String get groupPointLabelHint => 'Misalnya: gerbang timur pasar';

  @override
  String get groupPointLabelInvalid => 'Beri nama paling banyak 80 karakter.';

  @override
  String get groupPointTime => 'Jam bertemu (opsional)';

  @override
  String get groupPointPickTime => 'Pilih jam';

  @override
  String get groupPointRemoveTime => 'Hapus jam';

  @override
  String get groupPointSave => 'Tetapkan titik kumpul';

  @override
  String get groupEveryone => 'Semua orang';

  @override
  String groupWalkToPoint(int minutes) {
    return 'Sekitar $minutes mnt jalan kaki ke titik kumpul';
  }

  @override
  String groupWalkFromYou(int minutes) {
    return 'Sekitar $minutes mnt jalan kaki dari Anda';
  }

  @override
  String groupAway(String distance) {
    return 'Berjarak $distance';
  }

  @override
  String get groupUpdatedNow => 'Baru saja diperbarui';

  @override
  String groupUpdatedAgo(int minutes) {
    return 'Diperbarui $minutes mnt lalu';
  }

  @override
  String groupLastSeen(String time) {
    return 'Terakhir terlihat pukul $time';
  }

  @override
  String get groupNotShowing => 'Tidak menunjukkan lokasinya';

  @override
  String get groupYouNotShowing => 'Anda tidak menunjukkan lokasi Anda';

  @override
  String groupOnMap(String name) {
    return 'Lihat $name di peta';
  }

  @override
  String get groupWalkNote =>
      'Waktu jalan kaki adalah perkiraan dari jarak garis lurus. Aplikasi peta menunjukkan rute sebenarnya.';

  @override
  String get groupYourLocation => 'Lokasi Anda';

  @override
  String get groupShowIntro =>
      'Tunjukkan kepada yang lain di mana Anda berada, selama yang Anda pilih. Lokasi hanya dikirim saat TravelBuddy terbuka di ponsel Anda, dan berhenti sendiri.';

  @override
  String groupShowHours(int hours) {
    return '$hours jam';
  }

  @override
  String get groupShowButton => 'Tunjukkan lokasi saya';

  @override
  String groupShowingUntil(String time) {
    return 'Yang lain dapat melihat lokasi Anda sampai pukul $time.';
  }

  @override
  String get groupShowingNote =>
      'Dikirim selama TravelBuddy terbuka. Saat ditutup, yang lain melihat kapan Anda terakhir terlihat.';

  @override
  String get groupStopShowing => 'Berhenti menunjukkan lokasi saya';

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
      'Lokasi Anda, hanya selama Anda menunjukkannya kepada perjalanan bersama: posisi Anda dikirim ke server TravelBuddy untuk orang-orang yang berbagi perjalanan itu, dan dihapus saat waktu yang Anda pilih berakhir, saat Anda berhenti, atau saat Anda keluar dari perjalanan. Titik kumpul dihapus 3 jam setelah jamnya (satu hari jika tidak ada jam).';

  @override
  String get voteTitle => 'Keputusan grup';

  @override
  String get voteRowNote =>
      'Tanya grup, dan semua memilih dari ponsel masing-masing';

  @override
  String get voteNone =>
      'Belum ada pertanyaan untuk grup. Ajukan satu, dan semua memilih dari ponsel masing-masing.';

  @override
  String get voteAsk => 'Tanya grup';

  @override
  String get voteAskNew => 'Tanya hal lain';

  @override
  String voteAskedBy(String name) {
    return 'Ditanyakan oleh $name';
  }

  @override
  String get voteAskedByYou => 'Ditanyakan oleh Anda';

  @override
  String voteClosesAt(String time) {
    return 'Pemungutan suara ditutup pukul $time';
  }

  @override
  String get voteOpenUntilCounted => 'Terbuka sampai ada yang menghitung suara';

  @override
  String voteCountedBy(String name, String time) {
    return 'Dihitung oleh $name pukul $time';
  }

  @override
  String voteClosedAt(String time) {
    return 'Ditutup pukul $time';
  }

  @override
  String voteDecided(String option) {
    return 'Diputuskan: $option';
  }

  @override
  String voteTie(String options) {
    return 'Seri: $options';
  }

  @override
  String get voteNoVotes => 'Tidak ada yang memilih';

  @override
  String voteProgress(int voted, int total) {
    return 'Suara masuk: $voted dari $total';
  }

  @override
  String voteWaitingFor(String names) {
    return 'Belum memilih: $names';
  }

  @override
  String voteVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suara',
      zero: 'Tidak ada suara',
    );
    return '$_temp0';
  }

  @override
  String voteRuledOut(String reasons) {
    return 'Tidak dihitung · $reasons';
  }

  @override
  String voteNeedReason(String name, String need) {
    return '$name: $need';
  }

  @override
  String get voteYourChoice => 'Pilihan Anda';

  @override
  String get voteWithdraw => 'Tarik pilihan saya';

  @override
  String get voteCount => 'Hitung suara sekarang';

  @override
  String get voteNeedsTitle => 'Kebutuhan untuk pilihan grup';

  @override
  String get voteNeedsNote =>
      'Orang-orang yang berbagi perjalanan ini dengan Anda melihatnya. Opsi yang ditandai tidak sesuai tidak ikut dihitung.';

  @override
  String get needStepFree => 'Akses tanpa tangga';

  @override
  String get needVegetarian => 'Vegetarian';

  @override
  String get needVegan => 'Vegan';

  @override
  String get needHalal => 'Halal';

  @override
  String get needGlutenFree => 'Bebas gluten';

  @override
  String get voteChanged =>
      'Pemungutan suara berubah saat Anda melihatnya. Ini yang terbaru.';

  @override
  String get voteStillOpen =>
      'Pertanyaan orang lain masih terbuka. Hitung dulu, atau tunggu sampai ditutup.';

  @override
  String get voteNewTitle => 'Tanya grup';

  @override
  String get voteNewQuestion => 'Pertanyaan';

  @override
  String get voteNewQuestionHint => 'Misalnya: makan malam di mana nanti?';

  @override
  String get voteNewOptions => 'Opsi';

  @override
  String voteNewOption(int n) {
    return 'Opsi $n';
  }

  @override
  String get voteNewRemove => 'Hapus opsi ini';

  @override
  String get voteNewDoesNotSuit => 'Tidak sesuai untuk:';

  @override
  String get voteNewNeedQuestion =>
      'Tulis pertanyaannya, maksimal 120 karakter.';

  @override
  String get voteNewNeedOptions =>
      'Tulis minimal dua opsi yang berbeda, masing-masing maksimal 80 karakter.';

  @override
  String get voteNewAdd => 'Tambah opsi';

  @override
  String get voteNewOpenFor => 'Pemungutan suara ditutup';

  @override
  String get voteForCounted => 'Saat dihitung';

  @override
  String voteForMinutes(int minutes) {
    return '$minutes menit lagi';
  }

  @override
  String voteForHours(int hours) {
    return '$hours jam lagi';
  }

  @override
  String get voteNewSend => 'Kirim ke grup';

  @override
  String get privacyGroupVote =>
      'Pilihan Anda dan kebutuhan Anda untuk pilihan grup, hanya dalam perjalanan bersama: dikirim ke server TravelBuddy untuk orang-orang yang berbagi perjalanan itu. Pemungutan suara dihapus sehari setelah dihitung; kebutuhan Anda saat Anda mengubahnya, keluar dari perjalanan, atau bersama perjalanannya.';

  @override
  String get tapAskGroup => 'Minta grup memilih';

  @override
  String get arrivalTitle => 'Kedatangan';

  @override
  String get arrivalRowNote =>
      'Malam pertama, nomor darurat, uang. Bisa tanpa koneksi.';

  @override
  String arrivalIn(String country) {
    return 'Tiba di $country';
  }

  @override
  String get arrivalSaved =>
      'Semua yang ada di sini tersimpan di ponsel Anda dan bisa dipakai tanpa koneksi.';

  @override
  String get arrivalStayTitle => 'Malam pertama Anda';

  @override
  String get arrivalStayNone =>
      'Belum ada pemesanan untuk malam pertama Anda di Dompet. Tambahkan sebelum terbang, dan pemesanan itu ada di sini saat Anda mendarat.';

  @override
  String get arrivalStayAdd => 'Tambahkan pemesanan ke Dompet';

  @override
  String get arrivalDirections => 'Petunjuk arah di aplikasi peta Anda';

  @override
  String arrivalFaresNone(String country) {
    return 'Tarif taksi dan transportasi umum yang biasa di $country belum diperiksa, jadi tidak ditampilkan.';
  }

  @override
  String get arrivalEmergencyTitle => 'Nomor darurat';

  @override
  String get arrivalMoneyTitle => 'Uang dan telepon';

  @override
  String get arrivalCurrency => 'Mata uang lokal';

  @override
  String get arrivalCallingCode => 'Kode telepon negara';

  @override
  String arrivalFacts(String date) {
    return 'Mata uang dan kode telepon dari sumber publik, per $date.';
  }

  @override
  String arrivalCashSimNone(String country) {
    return 'Tempat mendapatkan uang tunai dan SIM atau eSIM di $country belum diperiksa.';
  }

  @override
  String get arrivalScamsTitle => 'Penipuan dan adat';

  @override
  String arrivalScamsNone(String country) {
    return 'Penipuan umum dan adat setempat di $country belum ditinjau, jadi tidak ada yang ditampilkan daripada menebak.';
  }

  @override
  String get arrivalNoCountry =>
      'TravelBuddy belum mengenal negara perjalanan ini, jadi belum ada info kedatangan.';

  @override
  String get sosTitle => 'Bantuan cepat';

  @override
  String get sosSetupTitle => 'SOS diam-diam';

  @override
  String get sosHelpNote =>
      'Cara tersembunyi untuk berbagi lokasi, panggilan palsu, nomor darurat';

  @override
  String get sosIntro =>
      'Untuk saat Anda tidak bisa menelepon terang-terangan. Bantuan cepat membagikan lokasi Anda kepada kontak keamanan untuk waktu terbatas, bisa menampilkan panggilan masuk palsu agar Anda bisa pergi, dan menaruh nomor darurat satu ketukan saja. Tidak berbunyi dan tidak pernah menelepon siapa pun dengan sendirinya.';

  @override
  String get sosHowTitle => 'Cara membuka bantuan cepat';

  @override
  String get sosHowIcon =>
      'Tekan lama ikon TravelBuddy di layar utama, lalu pilih Bantuan cepat';

  @override
  String get sosHowHelp => 'Atau tekan lama Bantuan di bagian bawah aplikasi';

  @override
  String get sosWhoTitle => 'Siapa yang diberi tahu';

  @override
  String get sosNoContactSetup =>
      'Belum ada kontak keamanan. Tambahkan satu: mereka mengonfirmasi alamat e-mail sekali, lalu menerima tautan ke lokasi Anda jika Anda memakai bantuan cepat.';

  @override
  String get sosSetUp => 'Tambahkan kontak keamanan';

  @override
  String get sosShareOffSetup =>
      'Berbagi lewat e-mail belum diaktifkan. Sampai saat itu, bantuan cepat menawarkan untuk mengirim lokasi Anda lewat pesan.';

  @override
  String get sosShareFor => 'Bagikan lokasi saya selama';

  @override
  String sosMinutes(int minutes) {
    return '$minutes mnt';
  }

  @override
  String get sosCallerTitle => 'Panggilan palsu dari';

  @override
  String get sosCallerDefault => 'Rumah';

  @override
  String get sosCallerHint => 'Nama yang ditampilkan panggilan palsu';

  @override
  String get sosTryCall => 'Coba panggilan palsu';

  @override
  String get sosTry => 'Coba bantuan cepat (tidak ada yang dikirim)';

  @override
  String get sosFakeCall => 'Panggilan masuk palsu';

  @override
  String get sosNeverDials =>
      'Tidak ada yang di sini menelepon siapa pun dengan sendirinya, dan halaman ini tidak berbunyi.';

  @override
  String sosCounting(String name, int seconds) {
    return 'Membagikan lokasi Anda kepada $name dalam $seconds dtk';
  }

  @override
  String get sosCancel => 'Batal';

  @override
  String get sosCancelled => 'Dibatalkan. Tidak ada yang dikirim.';

  @override
  String get sosStarting => 'Membagikan lokasi Anda…';

  @override
  String sosSharing(String name, String time) {
    return 'Lokasi Anda dibagikan kepada $name hingga $time';
  }

  @override
  String sosSent(String name, String time) {
    return '$name dikirimi tautan lewat e-mail pukul $time.';
  }

  @override
  String sosNotSent(String name) {
    return 'E-mail ke $name tidak dapat dikirim. Kirim juga lokasi Anda lewat pesan.';
  }

  @override
  String get sosStop => 'Berhenti berbagi';

  @override
  String get sosEnded => 'Berbagi dihentikan. Tidak ada lagi yang dikirim.';

  @override
  String get sosQueued =>
      'Tidak ada koneksi. Lokasi Anda akan dibagikan begitu ada koneksi, selama TravelBuddy terbuka.';

  @override
  String get sosNoContact =>
      'Belum ada kontak keamanan, jadi lokasi Anda tidak dapat dibagikan lewat e-mail.';

  @override
  String sosNotConfirmed(String name) {
    return '$name belum mengonfirmasi alamat e-mail, jadi tidak ada yang bisa dikirim.';
  }

  @override
  String get sosShareOff => 'Berbagi lewat e-mail belum diaktifkan.';

  @override
  String get sosShareFailed => 'Berbagi tidak berhasil kali ini.';

  @override
  String get sosMessageNote =>
      'Anda dapat mengirim lokasi sendiri lewat aplikasi pesan.';

  @override
  String get sosSendMessage => 'Kirim lokasi saya lewat pesan';

  @override
  String sosMessage(String link, String time, int meters) {
    return 'Saya butuh bantuan. Saya di sini: $link (pukul $time, akurat sekitar $meters m).';
  }

  @override
  String get sosMessageNoPlace =>
      'Saya butuh bantuan. Ponsel saya tidak bisa menemukan lokasi saya.';

  @override
  String get sosTrialNote =>
      'Latihan: tidak ada yang dikirim ke siapa pun. Seperti inilah bantuan cepat.';

  @override
  String get fakeIncoming => 'Panggilan masuk';

  @override
  String get fakeAccept => 'Terima';

  @override
  String get fakeDecline => 'Tolak';

  @override
  String get fakeEnd => 'Akhiri';

  @override
  String get privacySos =>
      'Bantuan cepat, hanya saat Anda memakainya: posisi Anda dikirim ke server TravelBuddy dan kontak keamanan Anda menerima satu e-mail berisi tautannya, diperbarui selama aplikasi terbuka, hingga waktu yang Anda pilih. Setelah itu dihapus.';
}
