/// The photo the traveler last showed Lina in this conversation (camera
/// help), held in memory only so she can keep a ticket or pass they show
/// her in the Wallet when they confirm (Abhishek, 31-Dec-2026).  Forgotten
/// when the conversation ends, and after [_fresh].
library;

import 'dart:typed_data';

class ShownPhoto {
  Uint8List? _bytes;
  DateTime? _at;

  static const _fresh = Duration(minutes: 30);

  void set(Uint8List jpeg, DateTime at) {
    _bytes = jpeg;
    _at = at;
  }

  /// The photo, if one was shown within the last half hour.
  Uint8List? take(DateTime now) {
    final at = _at;
    if (_bytes == null || at == null || now.difference(at) > _fresh) {
      return null;
    }
    return _bytes;
  }

  void clear() {
    _bytes = null;
    _at = null;
  }
}

final shownPhoto = ShownPhoto();
