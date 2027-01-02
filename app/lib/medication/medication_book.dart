import 'dart:convert';

import '../core/future_fields.dart';

import 'dart:math';

import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/stored_changes.dart';
import '../notifications/reminder_platform.dart';
import 'medication.dart';

/// Notification wording in the traveler's language, set by the app root.
class ReminderTexts {
  const ReminderTexts({
    required this.genericTitle,
    required this.genericBody,
    required this.namedTitle,
    required this.channelName,
  });
  final String genericTitle;
  final String genericBody;
  final String Function(String label) namedTitle;
  final String channelName;
}

/// The traveler's medicine plans and dose log, stored on the phone apart from
/// trips, analytics and anything a partner could see (MED-04, PRV-02).
/// Works offline and without a pass (MED-05).  Every change re-schedules the
/// phone's reminders for the next [scheduleHorizon].  WP-23 moves the store
/// to encrypted storage.
class MedicationBook extends ChangeNotifier {
  MedicationBook._(this._prefs, this._platform) {
    _restore();
  }

  static Future<MedicationBook> load({ReminderPlatform? platform}) async {
    ensureTimeZones();
    final book = MedicationBook._(
      await SharedPreferences.getInstance(),
      platform ?? LocalNotificationsPlatform(),
    );
    await book._persistRecovery();
    return book;
  }

  static const storeKey = 'medication.v1';
  static const corruptKey = 'medication.v1.corrupt';
  static const exactAskedKey = 'medication.exactAsked';

  /// How far ahead phone reminders are set; the app re-sets them whenever it
  /// starts or comes back to the foreground.  iOS also caps the count.
  static const scheduleHorizon = Duration(days: 14);

  final SharedPreferences _prefs;
  final ReminderPlatform _platform;
  final Random _random = Random.secure();
  final List<MedicationPlan> _plans = [];
  DoseLog _log = DoseLog();
  bool _showNames = false;
  bool _recovered = false;
  ReminderTexts? _texts;
  ReminderDelivery _delivery = ReminderDelivery.notAsked;
  DateTime Function() _clock = DateTime.now;
  Future<void> _syncChain = Future<void>.value();
  DateTime? _scheduledUntil;
  Set<String> _scheduledPlans = const {};

  List<MedicationPlan> get plans => List.unmodifiable(_plans);
  DoseLog get log => _log;

  /// False by default: the lock screen says only that a routine is due.
  bool get showNamesInNotifications => _showNames;

  /// True when stored data, or part of it, could not be read.
  bool get recoveredFromCorruption => _recovered;

  /// True while a copy of unreadable data is kept on the phone.
  bool get hasSetAside =>
      _prefs.getKeys().any((k) => k.startsWith('$corruptKey.'));

  /// Erases every copy of unreadable data (PRV-02).
  /// Every copy is tried; if the phone refuses one, the rest still go and
  /// the error is passed on, and the notice stays.
  /// Deletes every plan with its history and reminders, and every copy of
  /// unreadable data (PRV-02: delete everything).
  Future<void> eraseAll() async {
    _future.clear();
    for (final id in [for (final p in _plans) p.id]) {
      await deletePlan(id);
    }
    await discardSetAside();
  }

  Future<void> discardSetAside() => _changes.run(() async {
    // One job in the change queue: a deletion's backup scrub can never
    // write a copy back after it was removed here.
    if (_pendingBackup != null) {
      // The unreadable original is still the store: replace it with the
      // readable part first, so no copy is left behind.
      await storeString(_prefs, storeKey, _encode());
      _pendingBackup = null;
    }
    Object? failure;
    for (final k in _prefs.getKeys().toList()) {
      if (!k.startsWith('$corruptKey.')) continue;
      try {
        await removeStored(_prefs, k);
      } catch (e) {
        failure = e;
      }
    }
    if (failure != null) {
      notifyListeners();
      throw failure;
    }
    _recovered = false;
    notifyListeners();
  });

  /// What the phone allows for reminders, as last checked (MED-05).
  ReminderDelivery get delivery => _delivery;

  /// The last phone reminder currently set; null when none is set.
  DateTime? get scheduledUntil => _scheduledUntil;

  /// True when at least one phone reminder of [planId] is currently set and
  /// the phone allows notifications; the screen says "reminders on" only then.
  bool hasPhoneReminders(String planId) =>
      _scheduledPlans.contains(planId) &&
      (_delivery == ReminderDelivery.onTime ||
          _delivery == ReminderDelivery.mayBeLate);

  MedicationPlan? plan(String id) =>
      _plans.where((p) => p.id == id).firstOrNull;

  String newId() =>
      'med-${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
      '-${_random.nextInt(1 << 32).toRadixString(36)}';

  void _restore() {
    final raw = _prefs.getString(storeKey);
    if (raw == null) return;
    Map<String, Object?> j;
    try {
      j = jsonDecode(raw) as Map<String, Object?>;
    } catch (_) {
      _recovered = true;
      // Emptied, so the next start does not report it again; the copy stays
      // until the traveler deletes it.
      _pendingBackup = raw;
      _pendingStore = null;
      return;
    }
    // Entries are read one by one: an unreadable plan or record is set aside
    // and reported, never allowed to take the others with it.  A container of
    // the wrong type counts as unreadable; start-up never fails (MED-05).
    List<Object?> listOf(String key) {
      final v = j[key];
      if (v == null) return const [];
      if (v is List) return v;
      _recovered = true;
      return const [];
    }

    _future.keepTop(j, const {'version', 'plans', 'log', 'showNames'});
    for (final p in listOf('plans')) {
      try {
        final m = (p as Map).cast<String, Object?>();
        final plan = MedicationPlan.fromJson(m);
        _plans.add(plan);
        _future.keep(plan.id, m, plan.toJson());
      } catch (_) {
        _recovered = true;
      }
    }
    final records = <DoseRecord>[];
    for (final r in listOf('log')) {
      try {
        records.add(DoseRecord.fromJson((r as Map).cast()));
      } catch (_) {
        _recovered = true;
      }
    }
    // Records of a plan that could not be read stay only in the backup, so
    // they can be erased with it (PRV-02).
    final planIds = {for (final p in _plans) p.id};
    final kept = [
      for (final r in records)
        if (planIds.contains(r.occurrenceId.split('@').first)) r,
    ];
    if (kept.length != records.length) _recovered = true;
    _log = DoseLog(kept);
    final names = j['showNames'];
    _showNames = names is bool && names;
    if (names != null && names is! bool) _recovered = true;
    if (_recovered) {
      // The readable part, with the traveler's settings, becomes the store,
      // so the same backup is not taken again on the next start.
      _pendingBackup = raw;
      _pendingStore = _encode();
    }
  }

  /// Recovery writes found at start-up, done by [_persistRecovery].
  String? _pendingBackup;
  String? _pendingStore;

  /// Writes the copy of unreadable data first, and changes the store only once
  /// the copy exists.  If the phone refuses a write, the store is left as it
  /// was and the next start tries again; nothing is lost.
  Future<void> _persistRecovery() async {
    if (_pendingBackup == null) return;
    try {
      await _ensureBackup();
      final store = _pendingStore;
      if (store == null) {
        await removeStored(_prefs, storeKey);
      } else {
        await storeString(_prefs, storeKey, store);
      }
    } catch (_) {
      // Start-up never fails on storage (MED-05, ACC-04).  Until the copy
      // exists, every change first tries again to write it (_ensureBackup).
    }
  }

  /// Writes the pending copy of unreadable data; throws if the phone refuses,
  /// so nothing overwrites the store before the copy exists.
  Future<void> _ensureBackup() async {
    final raw = _pendingBackup;
    if (raw == null) return;
    await _keepBackup(raw);
    _pendingBackup = null;
  }

  /// Keeps unreadable data under its own timestamped key; an earlier backup
  /// is never overwritten.
  Future<void> _keepBackup(String raw) async {
    final exists = _prefs.getKeys().any(
      (k) => k.startsWith('$corruptKey.') && _prefs.getString(k) == raw,
    );
    if (!exists) {
      await storeString(
        _prefs,
        '$corruptKey.${DateTime.now().toUtc().toIso8601String()}',
        raw,
      );
    }
  }

  String _encode() => jsonEncode(
    _future.top({
      'version': 1,
      'plans': [for (final p in _plans) _future.onto(p.id, p.toJson())],
      'log': [for (final r in _log.records) r.toJson()],
      'showNames': _showNames,
    }),
  );

  /// What a newer release stored that this one does not know (NFR-05).
  final FutureFields _future = FutureFields();

  final ChangeQueue _changes = ChangeQueue();

  /// Applies [apply] to the state in memory and stores the result, one change
  /// at a time.  If the phone refuses the write, the state before the change
  /// comes back and the error is passed on, so nothing is shown, reminded or
  /// erased that was not stored.  [stored] runs once the store holds the
  /// change; reminders are re-set afterwards.
  Future<T> _change<T>(
    T Function() apply, {
    bool Function(T result)? changed,
    Future<void> Function()? stored,
  }) async {
    final result = await _changes.run(() async {
      await _ensureBackup();
      final plans = List.of(_plans);
      final log = _log.records;
      final names = _showNames;
      final T result;
      try {
        result = apply();
        if (changed != null && !changed(result)) return result;
        await storeString(_prefs, storeKey, _encode());
      } catch (_) {
        _plans
          ..clear()
          ..addAll(plans);
        _log = DoseLog(log);
        _showNames = names;
        notifyListeners();
        rethrow;
      }
      notifyListeners();
      if (stored != null) await stored();
      return result;
    });
    await syncReminders();
    return result;
  }

  /// Called by the app root with wording in the current language; schedules
  /// the reminders again in that language.
  Future<void> setTexts(
    ReminderTexts texts, {
    DateTime Function()? clock,
  }) async {
    _texts = texts;
    if (clock != null) _clock = clock;
    await syncReminders();
  }

  /// Re-schedules the phone's reminders from the confirmed plans (MED-03).
  /// Safe to call any number of times: the set is replaced, not added to.
  /// Calls run one after another, each from the state at the moment it runs,
  /// so an older sync can never overwrite a newer one.
  Future<void> syncReminders() {
    _syncChain = _syncChain.then((_) => _syncNow(), onError: (_) => _syncNow());
    return _syncChain;
  }

  Future<void> _syncNow() async {
    try {
      await _syncUnguarded();
    } catch (_) {
      // Nothing in a sync may break saving or the in-app list (MED-05).
      _scheduledUntil = null;
      _scheduledPlans = const {};
      _setDelivery(ReminderDelivery.off);
    }
  }

  Future<void> _syncUnguarded() async {
    final texts = _texts;
    if (texts == null) return;
    final now = _clock().toUtc();
    String titleFor(String occurrenceId) => _showNames
        ? texts.namedTitle(plan(occurrenceId.split('@').first)?.label ?? '')
        : texts.genericTitle;

    final reminders = <ScheduledReminder>[];
    final used = <int>{};
    final idToPlan = <int, String>{};
    // From an hour back: a dose still in its due window keeps its pending
    // reminder (an inexact one may be running late); the phone adds none for
    // a time already past.
    final from = now.subtract(DoseLog.grace);
    for (final r in reminderRequests(
      _plans,
      from,
      now.add(scheduleHorizon),
      showNames: _showNames,
    )) {
      // A dose already marked taken or dismissed is not announced again.
      final recorded = _log.records.where(
        (x) => x.occurrenceId == r.occurrenceId,
      );
      if (recorded.any(
        (x) => x.action == DoseAction.taken || x.action == DoseAction.dismissed,
      )) {
        continue;
      }
      used.add(r.notificationId);
      idToPlan[r.notificationId] = r.occurrenceId.split('@').first;
      reminders.add(
        ScheduledReminder(
          id: r.notificationId,
          key: r.occurrenceId,
          atUtc: r.at,
          title: titleFor(r.occurrenceId),
          body: texts.genericBody,
          named: _showNames,
        ),
      );
    }
    // A snoozed dose that is still open is announced again when the snooze
    // ends.
    final latestSnooze = <String, DoseRecord>{};
    for (final r in _log.records) {
      if (r.action == DoseAction.snoozed && r.snoozeUntil != null) {
        latestSnooze[r.occurrenceId] = r;
      }
    }
    for (final e in latestSnooze.entries) {
      // Only for a confirmed plan whose active schedule produced this dose:
      // a draft or a schedule switched away from reminds nothing (MED-01).
      final p = plan(e.key.split('@').first);
      if (p == null || !canRemindAgain(e.key)) continue;
      final recorded = _log.records.where((x) => x.occurrenceId == e.key);
      final closed = recorded.any(
        (x) =>
            x.action == DoseAction.taken ||
            (x.action == DoseAction.dismissed && x.at.isAfter(e.value.at)),
      );
      final at = e.value.snoozeUntil!.toUtc();
      if (closed || !at.isAfter(from)) continue;
      var id = stableNotificationId('${e.key}#snooze');
      while (!used.add(id)) {
        id = (id + 1) & 0x7fffffff;
      }
      idToPlan[id] = p.id;
      reminders.add(
        ScheduledReminder(
          id: id,
          key: '${e.key}#snooze',
          atUtc: at,
          title: titleFor(e.key),
          body: texts.genericBody,
          named: _showNames,
        ),
      );
    }
    try {
      // Delivered notifications are cleared from the phone when their dose
      // was marked taken or dismissed, their plan was deleted (PRV-02), or
      // they name the medicine and names are now off (MED-04).  A still-due
      // one stays.
      final closed = {
        for (final r in _log.records)
          if (r.action == DoseAction.taken || r.action == DoseAction.dismissed)
            r.occurrenceId,
      };
      final planIds = {for (final p in _plans) p.id};
      final showNames = _showNames;
      bool clear(String key, bool named) {
        final occ = key.endsWith('#snooze')
            ? key.substring(0, key.length - '#snooze'.length)
            : key;
        return !planIds.contains(occ.split('@').first) ||
            (named && !showNames) ||
            closed.contains(occ);
      }

      final scheduled = await _platform.replaceMedicineReminders(
        reminders,
        channelName: texts.channelName,
        clearDelivered: clear,
      );
      _scheduledUntil = scheduled.isEmpty
          ? null
          : scheduled
                .map((r) => r.atUtc)
                .reduce((a, b) => a.isAfter(b) ? a : b);
      _scheduledPlans = {for (final r in scheduled) ?idToPlan[r.id]};
      _setDelivery(await _platform.delivery());
      notifyListeners();
    } catch (_) {
      // The plugin failing must never break the in-app list (MED-05).
      _scheduledUntil = null;
      _scheduledPlans = const {};
      _setDelivery(ReminderDelivery.off);
    }
  }

  /// Asks for notification permission, when the traveler confirms a plan.
  Future<void> askForDelivery() async {
    try {
      final askExact = !(_prefs.getBool(exactAskedKey) ?? false);
      final d = await _platform.delivery(ask: true, askExact: askExact);
      _setDelivery(d);
      // Exact alarms can only be asked for once notifications are allowed;
      // remember the question only when it could really be put.
      if (askExact &&
          (d == ReminderDelivery.onTime || d == ReminderDelivery.mayBeLate)) {
        try {
          await storeBool(_prefs, exactAskedKey, true);
        } on StorageRefused {
          // Not remembered: the question may be put once more.  Delivery is
          // what the phone said, not "off".
        }
      }
    } catch (_) {
      _setDelivery(ReminderDelivery.off);
    }
  }

  void _setDelivery(ReminderDelivery d) {
    if (d == _delivery) return;
    _delivery = d;
    notifyListeners();
  }

  /// Adds or replaces a plan.  Saving never confirms it.
  /// If the phone cannot store it, nothing changes and the error is passed
  /// on: no plan is shown as saved, or reminded, that was not stored.
  Future<void> savePlan(MedicationPlan plan) => _change(() {
    final i = _plans.indexWhere((p) => p.id == plan.id);
    if (i < 0) {
      _plans.add(plan);
    } else {
      _plans[i] = plan;
    }
  });

  /// The traveler confirmed the read-back (MED-01).
  /// The plan is read inside the queued change, after the permission
  /// question, so an edit or a delete made meanwhile is never overwritten.
  Future<void> confirm(String id, DateTime nowUtc) async {
    if (plan(id) == null) throw ArgumentError.value(id, 'id', 'unknown plan');
    await askForDelivery();
    await _change(() {
      final i = _plans.indexWhere((p) => p.id == id);
      if (i < 0) throw ArgumentError.value(id, 'id', 'unknown plan');
      _plans[i] = _plans[i].confirmed(nowUtc);
    });
  }

  /// Deletes a plan and its history (PRV-02: erase saved information).
  /// If the phone cannot store the change, nothing is deleted and the error
  /// is passed on.
  Future<void> deletePlan(String id) => _change(
    () {
      _plans.removeWhere((p) => p.id == id);
      _log = DoseLog([
        for (final r in _log.records)
          if (!r.occurrenceId.startsWith('$id@')) r,
      ]);
    },
    // Backups are scrubbed only once the store no longer holds the plan.  A
    // backup the phone fails to rewrite stays listed as set aside, where the
    // traveler can delete it.
    stored: () async {
      try {
        await _scrubBackups(id);
      } catch (_) {}
    },
  );

  /// Removes a deleted plan from every backup of unreadable data (PRV-02:
  /// erasing covers every stored copy) and keeps everything else in it.  A
  /// backup that cannot be read is removed only if it holds the plan's id or
  /// exact label as a stored value.
  Future<void> _scrubBackups(String id) async {
    // A plan's id is unique; its label may be shared with another plan, so
    // only the id and the dose ids built from it identify the plan's data.
    bool mentions(String text) =>
        text.contains('"id":"$id"') || text.contains('"occurrence":"$id@');
    for (final k in _prefs.getKeys().toList()) {
      if (!k.startsWith('$corruptKey.')) continue;
      final raw = _prefs.getString(k) ?? '';
      Map<String, Object?>? j;
      try {
        j = (jsonDecode(raw) as Map).cast<String, Object?>();
      } catch (_) {
        j = null;
      }
      if (j == null) {
        if (mentions(raw)) await removeStored(_prefs, k);
        continue;
      }
      final plans = j['plans'];
      if (plans is List) {
        j['plans'] = [
          for (final p in plans)
            if (!(p is Map && p['id'] == id)) p,
        ];
      }
      final log = j['log'];
      if (log is List) {
        j['log'] = [
          for (final r in log)
            if (!(r is Map && '${r['occurrence']}'.startsWith('$id@'))) r,
        ];
      }
      final kept = jsonEncode(j);
      // A backup whose shape was not understood and still holds the plan is
      // removed whole (MED-04).
      if (mentions(kept)) {
        await removeStored(_prefs, k);
      } else {
        await storeString(_prefs, k, kept);
      }
    }
  }

  Future<bool> record(DoseRecord r) =>
      _change(() => _log.record(r), changed: (c) => c);

  Future<void> setShowNames(bool value) => _change(() {
    _showNames = value;
  });

  /// True when a snooze of [occurrenceId] would ring on the phone: its plan
  /// is confirmed and its active schedule still produces this dose.  A draft
  /// or a schedule switched away from reminds nothing (MED-01).
  bool canRemindAgain(String occurrenceId) {
    final p = plan(occurrenceId.split('@').first);
    final occ = occurrenceFromId(occurrenceId);
    if (p == null || occ == null) return false;
    return occurrences(
      p,
      occ.instant.subtract(const Duration(minutes: 1)),
      occ.instant.add(const Duration(minutes: 1)),
    ).any((o) => o.id == occurrenceId);
  }

  /// Confirmed doses from the last 24 hours and the next [window], earliest
  /// first.  Past doses stay listed so a missed or snoozed dose is never
  /// hidden (MED-03).
  List<DoseOccurrence> upcoming(
    DateTime nowUtc, {
    Duration window = const Duration(hours: 24),
  }) {
    final from = nowUtc.subtract(const Duration(hours: 24));
    final to = nowUtc.add(window);
    final list = [for (final p in _plans) ...listedOccurrences(p, from, to)];
    // Doses logged under an earlier schedule stay visible after a switch.
    final known = {for (final o in list) o.id};
    final planIds = {for (final p in _plans) p.id};
    for (final r in _log.records) {
      if (known.contains(r.occurrenceId)) continue;
      final o = occurrenceFromId(r.occurrenceId);
      if (o == null || !planIds.contains(o.planId)) continue;
      if (o.instant.isBefore(from) || !o.instant.isBefore(to)) continue;
      known.add(o.id);
      list.add(o);
    }
    return list..sort((a, b) => a.instant.compareTo(b.instant));
  }

  /// The most recent Taken record of [planId], if any.
  DoseRecord? lastTaken(String planId) {
    DoseRecord? last;
    for (final r in _log.records) {
      if (r.action == DoseAction.taken &&
          r.occurrenceId.startsWith('$planId@') &&
          (last == null || r.at.isAfter(last.at))) {
        last = r;
      }
    }
    return last;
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
