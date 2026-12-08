import 'dart:convert';
import 'dart:math';

import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'medication.dart';

/// The traveler's medicine plans and dose log, stored on the phone apart from
/// trips, analytics and anything a partner could see (MED-04, PRV-02).
/// Works offline and without a pass (MED-05).  WP-23 moves it to encrypted
/// storage.
class MedicationBook extends ChangeNotifier {
  MedicationBook._(this._prefs) {
    _restore();
  }

  static Future<MedicationBook> load() async {
    ensureTimeZones();
    return MedicationBook._(await SharedPreferences.getInstance());
  }

  static const storeKey = 'medication.v1';
  static const corruptKey = 'medication.v1.corrupt';

  final SharedPreferences _prefs;
  final Random _random = Random.secure();
  final List<MedicationPlan> _plans = [];
  DoseLog _log = DoseLog();
  bool _showNames = false;
  bool _recovered = false;

  List<MedicationPlan> get plans => List.unmodifiable(_plans);
  DoseLog get log => _log;

  /// False by default: the lock screen says only that a routine is due.
  bool get showNamesInNotifications => _showNames;
  bool get recoveredFromCorruption => _recovered;

  MedicationPlan? plan(String id) =>
      _plans.where((p) => p.id == id).firstOrNull;

  String newId() =>
      'med-${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
      '-${_random.nextInt(1 << 32).toRadixString(36)}';

  void _restore() {
    final raw = _prefs.getString(storeKey);
    if (raw == null) return;
    try {
      final j = jsonDecode(raw) as Map<String, Object?>;
      _plans.addAll([
        for (final p in (j['plans'] as List? ?? const []))
          MedicationPlan.fromJson((p as Map).cast()),
      ]);
      _log = DoseLog([
        for (final r in (j['log'] as List? ?? const []))
          DoseRecord.fromJson((r as Map).cast()),
      ]);
      _showNames = (j['showNames'] as bool?) ?? false;
    } catch (_) {
      _plans.clear();
      _log = DoseLog();
      _recovered = true;
      _prefs.setString(corruptKey, raw);
    }
  }

  Future<void> _save() async {
    await _prefs.setString(
      storeKey,
      jsonEncode({
        'version': 1,
        'plans': [for (final p in _plans) p.toJson()],
        'log': [for (final r in _log.records) r.toJson()],
        'showNames': _showNames,
      }),
    );
    notifyListeners();
  }

  /// Adds or replaces a plan.  Saving never confirms it.
  Future<void> savePlan(MedicationPlan plan) async {
    final i = _plans.indexWhere((p) => p.id == plan.id);
    if (i < 0) {
      _plans.add(plan);
    } else {
      _plans[i] = plan;
    }
    await _save();
  }

  /// The traveler confirmed the read-back (MED-01).
  Future<void> confirm(String id, DateTime nowUtc) async {
    final p = plan(id);
    if (p == null) throw ArgumentError.value(id, 'id', 'unknown plan');
    await savePlan(p.confirmed(nowUtc));
  }

  /// Deletes a plan and its history (PRV-02: erase saved information).
  Future<void> deletePlan(String id) async {
    _plans.removeWhere((p) => p.id == id);
    _log = DoseLog([
      for (final r in _log.records)
        if (!r.occurrenceId.startsWith('$id@')) r,
    ]);
    await _save();
  }

  Future<bool> record(DoseRecord r) async {
    final changed = _log.record(r);
    if (changed) await _save();
    return changed;
  }

  Future<void> setShowNames(bool value) async {
    _showNames = value;
    await _save();
  }

  /// Confirmed doses due in the next [window], earliest first.
  List<DoseOccurrence> upcoming(
    DateTime nowUtc, {
    Duration window = const Duration(hours: 24),
  }) {
    final from = nowUtc.subtract(DoseLog.grace);
    final to = nowUtc.add(window);
    return [for (final p in _plans) ...occurrences(p, from, to)]
      ..sort((a, b) => a.instant.compareTo(b.instant));
  }
}

/// The phone's IANA zone, or UTC when the platform cannot say.
Future<String> phoneTimeZone() async {
  try {
    final info = await FlutterTimezone.getLocalTimezone();
    return isKnownZone(info.identifier) ? info.identifier : 'UTC';
  } catch (_) {
    return 'UTC';
  }
}

class MedicationScope extends InheritedNotifier<MedicationBook> {
  const MedicationScope({
    super.key,
    required MedicationBook book,
    required super.child,
  }) : super(notifier: book);

  static MedicationBook of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<MedicationScope>();
    assert(scope != null, 'MedicationScope not found above this widget');
    return scope!.notifier!;
  }
}
