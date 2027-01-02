import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/photo_record_book.dart';

export '../core/photo_record_book.dart'
    show FilePhotoStore, PhotoStore, photoName;

/// A card for a lost child (KID-01): shown on the phone, shared or printed,
/// in the destination's language and in English.  Works offline and without
/// a pass.  The child's details stay on this phone, apart from trips and
/// anything a partner or analytics could see (PRV-02, SAF-05).
class ChildCard {
  const ChildCard({
    required this.id,
    required this.name,
    this.age,
    this.notes = '',
    required this.parentPhone,
    this.stay = '',
    this.photo,
  });

  final String id;
  final String name;
  final int? age;

  /// Allergies and medical notes.
  final String notes;
  final String parentPhone;

  /// Where the family is staying.
  final String stay;

  /// File name of the photo kept in the app's own files, if any.
  final String? photo;

  ChildCard copyWith({
    String? name,
    int? Function()? age,
    String? notes,
    String? parentPhone,
    String? stay,
    String? Function()? photo,
  }) => ChildCard(
    id: id,
    name: name ?? this.name,
    age: age == null ? this.age : age(),
    notes: notes ?? this.notes,
    parentPhone: parentPhone ?? this.parentPhone,
    stay: stay ?? this.stay,
    photo: photo == null ? this.photo : photo(),
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'age': age,
    'notes': notes,
    'parentPhone': parentPhone,
    'stay': stay,
    'photo': photo,
  };

  /// Every field is checked here, so a bad entry is set aside at start.
  factory ChildCard.fromJson(Map<String, Object?> j) {
    final name = j['name']! as String;
    final phone = j['parentPhone']! as String;
    if (name.trim().isEmpty || phone.trim().isEmpty) {
      throw const FormatException('name and phone are required');
    }
    final age = j['age'] as int?;
    if (age != null && (age < 0 || age > 17)) {
      throw const FormatException('age out of range');
    }
    return ChildCard(
      id: j['id']! as String,
      name: name,
      age: age,
      notes: (j['notes'] as String?) ?? '',
      parentPhone: phone,
      stay: (j['stay'] as String?) ?? '',
      // Cards saved before 14-Dec-2026 held a full path: keep the name.
      photo: switch (j['photo']) {
        final String p => photoName(p),
        _ => null,
      },
    );
  }
}

/// The child cards on this phone.
class ChildCardBook extends PhotoRecordBook<ChildCard> {
  ChildCardBook._(super.prefs, super.photos)
    : super(storeKey: storeKey, listKey: 'cards', idPrefix: 'child');

  static Future<ChildCardBook> load({PhotoStore? photos}) async {
    final book = ChildCardBook._(
      await SharedPreferences.getInstance(),
      photos ?? FilePhotoStore(),
    );
    await book.start();
    return book;
  }

  static const storeKey = 'kids.v1';
  static const corruptKey = 'kids.v1.corrupt';

  List<ChildCard> get cards => records;
  ChildCard? card(String id) => record(id);

  @override
  ChildCard decode(Map<String, Object?> json) => ChildCard.fromJson(json);

  @override
  Map<String, Object?> encode(ChildCard record) => record.toJson();

  @override
  String idOf(ChildCard record) => record.id;

  @override
  List<String> photosOf(ChildCard record) => [?record.photo];

  @override
  void check(ChildCard record) {
    if (record.name.trim().isEmpty || record.parentPhone.trim().isEmpty) {
      throw ArgumentError('name and phone are required');
    }
  }
}

/// Makes the [ChildCardBook] available below the app root.
class ChildCardScope extends InheritedNotifier<ChildCardBook> {
  const ChildCardScope({
    super.key,
    required ChildCardBook book,
    required super.child,
  }) : super(notifier: book);

  /// Null when the app was built without child cards (some tests).
  static ChildCardBook? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ChildCardScope>()?.notifier;

  static ChildCardBook of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ChildCardScope>();
    assert(scope != null, 'ChildCardScope not found above this widget');
    return scope!.notifier!;
  }
}
