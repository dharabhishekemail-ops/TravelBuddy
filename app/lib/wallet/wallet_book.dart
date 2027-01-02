import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/photo_record_book.dart';
import '../trips/models.dart';

export '../core/photo_record_book.dart'
    show FilePhotoStore, PhotoStore, photoName;

/// What a wallet item is.
enum WalletKind { ticket, pass, booking, document }

/// Where an item stands on a given day (WAL-06).  Never "valid" once its last
/// day has passed (WAL-03).
enum WalletStatus { valid, upcoming, expired, used }

/// A ticket, pass, booking or document kept on this phone (WAL-01): the
/// original photo unchanged, and the details the traveler entered or
/// confirmed.  Nothing here leaves the phone except the facts an action
/// returns (title, kind, dates, holder).
class WalletItem {
  const WalletItem({
    required this.id,
    required this.kind,
    required this.title,
    this.holder = '',
    this.validFrom,
    this.validUntil,
    this.used = false,
    this.notes = '',
    this.photo,
  });

  final String id;
  final WalletKind kind;
  final String title;

  /// Who it is for, as the traveler wrote it; empty for themselves.
  final String holder;

  /// First and last day it can be used, as printed on it: a pass valid until
  /// 18 April is valid all of that day.
  final CalendarDate? validFrom;
  final CalendarDate? validUntil;

  /// Marked as used by the traveler (WAL-06).
  final bool used;
  final String notes;

  /// File name of the original photo, if any.
  final String? photo;

  /// Its standing on [today] (the phone's date).
  WalletStatus statusOn(CalendarDate today) {
    final until = validUntil;
    final from = validFrom;
    if (until != null && today > until) return WalletStatus.expired;
    if (used) return WalletStatus.used;
    if (from != null && today < from) return WalletStatus.upcoming;
    return WalletStatus.valid;
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'kind': kind.name,
    'title': title,
    'holder': holder,
    'validFrom': validFrom?.toString(),
    'validUntil': validUntil?.toString(),
    'used': used,
    'notes': notes,
    'photo': photo,
  };

  /// Every field is checked here, so a bad entry is set aside at start.
  factory WalletItem.fromJson(Map<String, Object?> j) {
    final title = j['title']! as String;
    if (title.trim().isEmpty) throw const FormatException('title is required');
    CalendarDate? date(String k) => switch (j[k]) {
      final String s => CalendarDate.parse(s),
      null => null,
      _ => throw FormatException('bad $k'),
    };
    final from = date('validFrom');
    final until = date('validUntil');
    if (from != null && until != null && until < from) {
      throw const FormatException('ends before it starts');
    }
    return WalletItem(
      id: j['id']! as String,
      kind: WalletKind.values.byName(j['kind']! as String),
      title: title,
      holder: (j['holder'] as String?) ?? '',
      validFrom: from,
      validUntil: until,
      used: (j['used'] as bool?) ?? false,
      notes: (j['notes'] as String?) ?? '',
      photo: switch (j['photo']) {
        final String p => photoName(p),
        _ => null,
      },
    );
  }
}

/// The wallet on this phone, on the storage proven by the child cards.
class WalletBook extends PhotoRecordBook<WalletItem> {
  WalletBook._(super.prefs, super.photos)
    : super(storeKey: storeKey, listKey: 'items', idPrefix: 'wallet');

  static Future<WalletBook> load({PhotoStore? photos}) async {
    final book = WalletBook._(
      await SharedPreferences.getInstance(),
      photos ?? FilePhotoStore(folder: 'wallet'),
    );
    await book.start();
    return book;
  }

  static const storeKey = 'wallet.v1';

  List<WalletItem> get items => records;
  WalletItem? item(String id) => record(id);

  @override
  WalletItem decode(Map<String, Object?> json) => WalletItem.fromJson(json);

  @override
  Map<String, Object?> encode(WalletItem record) => record.toJson();

  @override
  String idOf(WalletItem record) => record.id;

  @override
  List<String> photosOf(WalletItem record) => [?record.photo];

  @override
  void check(WalletItem record) {
    if (record.title.trim().isEmpty) {
      throw ArgumentError.value(record.title, 'title', 'required');
    }
    final from = record.validFrom;
    final until = record.validUntil;
    if (from != null && until != null && until < from) {
      throw ArgumentError.value(until, 'validUntil', 'before validFrom');
    }
  }
}

/// Makes the [WalletBook] available below the app root.
class WalletScope extends InheritedNotifier<WalletBook> {
  const WalletScope({super.key, required WalletBook book, required super.child})
    : super(notifier: book);

  /// Null when the app was built without a wallet (some tests).
  static WalletBook? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<WalletScope>()?.notifier;

  static WalletBook of(BuildContext context) {
    final book = maybeOf(context);
    assert(book != null, 'WalletScope not found above this widget');
    return book!;
  }
}
