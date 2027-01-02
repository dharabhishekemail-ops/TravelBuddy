import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/photo_record_book.dart';

export '../core/photo_record_book.dart'
    show FilePhotoStore, PhotoStore, photoName;

/// A meeting point (KID-02): at a busy place the parent picks a spot to meet
/// if a child gets separated.  While it lasts it is shown on every child
/// card, so whoever helps the child knows where to bring them.  Offline.
class MeetingPoint {
  const MeetingPoint({
    required this.id,
    required this.place,
    required this.until,
    this.note = '',
    this.photo,
  });

  final String id;

  /// Where to meet, as the parent wrote it.
  final String place;

  /// How to find it.
  final String note;

  /// When it stops being shown (UTC).
  final DateTime until;

  /// File name of its photo, if any.
  final String? photo;

  bool activeAt(DateTime now) => now.isBefore(until);

  Map<String, Object?> toJson() => {
    'id': id,
    'place': place,
    'note': note,
    'until': until.toUtc().toIso8601String(),
    'photo': photo,
  };

  factory MeetingPoint.fromJson(Map<String, Object?> j) {
    final place = j['place']! as String;
    if (place.trim().isEmpty) throw const FormatException('place');
    return MeetingPoint(
      id: j['id']! as String,
      place: place,
      note: (j['note'] as String?) ?? '',
      until: DateTime.parse(j['until']! as String).toUtc(),
      photo: switch (j['photo']) {
        final String p => photoName(p),
        _ => null,
      },
    );
  }
}

/// The meeting point on this phone: at most one is current.
class MeetingPointBook extends PhotoRecordBook<MeetingPoint> {
  MeetingPointBook._(super.prefs, super.photos, this._now)
    : super(storeKey: storeKey, listKey: 'points', idPrefix: 'meet');

  static const storeKey = 'meeting.v1';
  final DateTime Function() _now;

  static Future<MeetingPointBook> load({
    PhotoStore? photos,
    DateTime Function()? now,
  }) async {
    final book = MeetingPointBook._(
      await SharedPreferences.getInstance(),
      photos ?? FilePhotoStore(folder: 'meeting_points'),
      now ?? DateTime.now,
    );
    await book.start();
    await book.dropEnded();
    return book;
  }

  /// The meeting point shown now, or null.
  MeetingPoint? get current {
    final now = _now().toUtc();
    final active = records.where((p) => p.activeAt(now)).toList()
      ..sort((a, b) => b.until.compareTo(a.until));
    return active.firstOrNull;
  }

  /// Deletes meeting points that have ended, with their photos.
  Future<void> dropEnded() async {
    final now = _now().toUtc();
    for (final p in records.where((p) => !p.activeAt(now)).toList()) {
      try {
        await delete(p.id);
      } on Object {
        // Tried again at the next start; an ended point is never shown.
      }
    }
  }

  /// Replaces any meeting point with [point]: one at a time.
  Future<void> replaceWith(MeetingPoint point) async {
    for (final p in records.where((p) => p.id != point.id).toList()) {
      await delete(p.id);
    }
    await save(point);
  }

  @override
  MeetingPoint decode(Map<String, Object?> json) => MeetingPoint.fromJson(json);

  @override
  Map<String, Object?> encode(MeetingPoint record) => record.toJson();

  @override
  String idOf(MeetingPoint record) => record.id;

  @override
  List<String> photosOf(MeetingPoint record) => [?record.photo];

  @override
  void check(MeetingPoint record) {
    if (record.place.trim().isEmpty) {
      throw ArgumentError.value(record.place, 'place', 'required');
    }
  }
}

/// Makes the [MeetingPointBook] available below the app root.
class MeetingPointScope extends InheritedNotifier<MeetingPointBook> {
  const MeetingPointScope({
    super.key,
    required MeetingPointBook book,
    required super.child,
  }) : super(notifier: book);

  /// Null when the app was built without meeting points (some tests).
  static MeetingPointBook? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MeetingPointScope>()?.notifier;
}
