import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/photo_record_book.dart';

export '../core/photo_record_book.dart'
    show FilePhotoStore, PhotoStore, photoName;

/// A ride record (WSF-02): before getting into a taxi or ride-hail car, the
/// traveler photographs it and types its number plate.  Kept on this phone
/// for [RideBook.keepDays] days, shared only by the traveler, through their
/// own messaging app.
class RideRecord {
  const RideRecord({
    required this.id,
    required this.plate,
    required this.at,
    this.car = '',
    this.driver = '',
    this.photo,
    this.idPhoto,
    this.place = '',
  });

  final String id;

  /// The number plate, as the traveler confirmed it.
  final String plate;

  /// When it was recorded (UTC).
  final DateTime at;

  /// Colour, make, ride-hail company.
  final String car;
  final String driver;

  /// File name of the car's photo, if any.
  final String? photo;

  /// File name of the photo of the driver's ID card, if any.
  final String? idPhoto;

  /// Where the traveler got in, as they confirmed it (may be empty).
  final String place;

  Map<String, Object?> toJson() => {
    'id': id,
    'plate': plate,
    'at': at.toUtc().toIso8601String(),
    'car': car,
    'driver': driver,
    'photo': photo,
    'idPhoto': idPhoto,
    'place': place,
  };

  factory RideRecord.fromJson(Map<String, Object?> j) {
    final plate = j['plate']! as String;
    if (plate.trim().isEmpty) throw const FormatException('plate');
    return RideRecord(
      id: j['id']! as String,
      plate: plate,
      at: DateTime.parse(j['at']! as String).toUtc(),
      car: (j['car'] as String?) ?? '',
      driver: (j['driver'] as String?) ?? '',
      photo: switch (j['photo']) {
        final String p => photoName(p),
        _ => null,
      },
      idPhoto: switch (j['idPhoto']) {
        final String p => photoName(p),
        _ => null,
      },
      place: (j['place'] as String?) ?? '',
    );
  }
}

/// The ride records on this phone, newest first.
class RideBook extends PhotoRecordBook<RideRecord> {
  RideBook._(super.prefs, super.photos, this._now)
    : super(storeKey: storeKey, listKey: 'rides', idPrefix: 'ride');

  /// Rides older than this are deleted (PRV-02 retention): a record is for
  /// the journey, not a history of where the traveler went.
  static const keepDays = 30;
  static const storeKey = 'rides.v1';

  final DateTime Function() _now;

  static Future<RideBook> load({
    PhotoStore? photos,
    DateTime Function()? now,
  }) async {
    final book = RideBook._(
      await SharedPreferences.getInstance(),
      photos ?? FilePhotoStore(folder: 'rides'),
      now ?? DateTime.now,
    );
    await book.start();
    await book.dropOld();
    return book;
  }

  /// Deletes rides older than [keepDays], photos and backup copies too.
  Future<void> dropOld() async {
    final cutoff = _now().toUtc().subtract(const Duration(days: keepDays));
    for (final r in records.where((r) => r.at.isBefore(cutoff)).toList()) {
      try {
        await delete(r.id);
      } on Object {
        // Tried again at the next start.
      }
    }
  }

  List<RideRecord> get rides =>
      [...records]..sort((a, b) => b.at.compareTo(a.at));
  RideRecord? ride(String id) => record(id);

  @override
  RideRecord decode(Map<String, Object?> json) => RideRecord.fromJson(json);

  @override
  Map<String, Object?> encode(RideRecord record) => record.toJson();

  @override
  String idOf(RideRecord record) => record.id;

  @override
  List<String> photosOf(RideRecord record) => [?record.photo, ?record.idPhoto];

  @override
  void check(RideRecord record) {
    if (record.plate.trim().isEmpty) {
      throw ArgumentError.value(record.plate, 'plate', 'required');
    }
  }
}

/// Makes the [RideBook] available below the app root.
class RideScope extends InheritedNotifier<RideBook> {
  const RideScope({super.key, required RideBook book, required super.child})
    : super(notifier: book);

  /// Null when the app was built without ride records (some tests).
  static RideBook? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<RideScope>()?.notifier;

  static RideBook of(BuildContext context) {
    final book = maybeOf(context);
    assert(book != null, 'RideScope not found above this widget');
    return book!;
  }
}
