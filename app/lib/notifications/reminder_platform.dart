import 'dart:math' as math;

import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../medication/medication.dart' show ensureTimeZones;

/// What the phone allows (MED-05: shown to the traveler, never assumed).
enum ReminderDelivery {
  /// Notifications allowed and delivered at the exact time.
  onTime,

  /// Allowed, but the phone may deliver them a few minutes late.
  mayBeLate,

  /// The traveler or the phone has turned notifications off.
  off,

  /// Not asked yet.
  notAsked,
}

/// A notification to schedule; the text is already in the traveler's language.
class ScheduledReminder {
  const ScheduledReminder({
    required this.id,
    required this.key,
    required this.atUtc,
    required this.title,
    required this.body,
    this.named = false,
  });
  final int id;

  /// What the reminder is for: the dose occurrence id, with `#snooze` for a
  /// snooze follow-up.  Carried in the payload, so a delivered notification
  /// is found by its dose whatever notification id it was given.
  final String key;

  /// True when the title names the medicine; carried in the payload, so a
  /// delivered named notification can be cleared when names are turned off.
  final bool named;
  final DateTime atUtc;
  final String title;
  final String body;
}

/// The phone's notification system.  Tests use a fake; the app uses
/// [LocalNotificationsPlatform].
abstract class ReminderPlatform {
  /// Reads, and when [ask] is true requests, permission (ACC-03: asked just
  /// in time, when the traveler confirms a reminder).
  /// [askExact] asks Android for exact alarms; the book asks only once, so a
  /// traveler who declined is not sent to the settings page again.
  Future<ReminderDelivery> delivery({bool ask = false, bool askExact = false});

  /// Makes the phone's medicine reminders match [reminders] (MED-03).
  /// [reminders] includes doses still in their due window.  Every future one
  /// (at most [maxPendingReminders]) is registered again by id, which replaces
  /// an existing alarm in place: alarms lost to a force-stop or a permission
  /// change come back, and a change of alarm mode applies.  A pending reminder
  /// is cancelled only when no wanted reminder has its id and key, so one that
  /// is about to fire, or an inexact one running late, is never cancelled.
  /// Every other pending medicine reminder is cancelled, so at most
  /// [maxPendingReminders] stay pending and none keeps an old title.
  /// Delivered medicine notifications for which [clearDelivered] answers
  /// true, given their key and whether they name the medicine, are removed
  /// (doses marked taken or dismissed, deleted plans, names turned off).
  /// Returns the reminders set afterwards.
  Future<List<ScheduledReminder>> replaceMedicineReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
    bool Function(String key, bool named)? clearDelivered,
  });

  /// SOL-01: the check-in reminders (shortly before and at the due time)
  /// replace any earlier ones; an empty list cancels them.  Medicine
  /// reminders are never touched.  Returns the reminders set: none when
  /// notifications are off (the check-in page then says so).
  Future<List<ScheduledReminder>> replaceCheckInReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
  });
}

/// Android notification channel of check-in reminders.
const checkInChannelId = 'checkin';

/// Check-in reminders carry this payload prefix.
const checkInPayloadPrefix = 'checkin:';

/// Android notification channel of medicine reminders.
const medicineChannelId = 'medicine';

/// Medicine reminders carry this payload prefix so other alerts are untouched.
const medicinePayloadPrefix = 'med:';

/// iOS keeps at most 64 pending notifications per app; stay below it.
const maxPendingReminders = 60;

class LocalNotificationsPlatform implements ReminderPlatform {
  LocalNotificationsPlatform();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialised = false;
  ReminderDelivery _lastKnown = ReminderDelivery.notAsked;

  Future<void> _init() async {
    if (_initialised) return;
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _initialised = true;
  }

  @override
  Future<ReminderDelivery> delivery({
    bool ask = false,
    bool askExact = false,
  }) async {
    await _init();
    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (android == null) return _lastKnown = ReminderDelivery.off;
      var enabled = await android.areNotificationsEnabled() ?? false;
      if (!enabled && ask) {
        enabled = await android.requestNotificationsPermission() ?? false;
      }
      if (!enabled) return _lastKnown = ReminderDelivery.off;
      // The traveler can silence just the medicine channel in Android's
      // settings; then nothing reaches them, whatever else is allowed.
      final channels = await android.getNotificationChannels() ?? const [];
      if (channels.any(
        (c) => c.id == medicineChannelId && c.importance == Importance.none,
      )) {
        return _lastKnown = ReminderDelivery.off;
      }
      var exact = await android.canScheduleExactNotifications() ?? false;
      if (!exact && ask && askExact) {
        exact = await android.requestExactAlarmsPermission() ?? false;
      }
      return _lastKnown = exact
          ? ReminderDelivery.onTime
          : ReminderDelivery.mayBeLate;
    }
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      if (ios == null) return _lastKnown = ReminderDelivery.off;
      if (ask) {
        final granted =
            await ios.requestPermissions(alert: true, sound: true) ?? false;
        return _lastKnown = granted
            ? ReminderDelivery.onTime
            : ReminderDelivery.off;
      }
      final status = await ios.checkPermissions();
      if (status == null) return _lastKnown;
      return _lastKnown = status.isEnabled
          ? ReminderDelivery.onTime
          : ReminderDelivery.off;
    }
    return ReminderDelivery.off;
  }

  @override
  Future<List<ScheduledReminder>> replaceMedicineReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
    bool Function(String key, bool named)? clearDelivered,
  }) async {
    await _init();
    ensureTimeZones();
    final allowed = await delivery();
    if (allowed == ReminderDelivery.notAsked) {
      // The phone did not answer (iOS can return no status on a cold start):
      // a reminder still wanted is never cancelled on a guess, nothing new is
      // added, but reminders no longer wanted (a deleted plan, names turned
      // off) are cancelled and delivered ones cleared as usual.
      final wanted = {for (final r in reminders) r.id: payloadFor(r)};
      final kept = <int>{};
      for (final p in await _plugin.pendingNotificationRequests()) {
        if (!(p.payload ?? '').startsWith(medicinePayloadPrefix)) continue;
        if (wanted[p.id] == p.payload) {
          kept.add(p.id);
          continue;
        }
        try {
          await _plugin.cancel(id: p.id);
        } catch (_) {}
      }
      await _clearDelivered(clearDelivered);
      return [
        for (final r in reminders)
          if (kept.contains(r.id)) r,
      ];
    }
    final on =
        allowed == ReminderDelivery.onTime ||
        allowed == ReminderDelivery.mayBeLate;
    // The plugin refuses a time that is not in the future.  A due or nearly
    // due reminder that is still pending stays as it is (counted as set, even
    // with older wording: it cannot be set again, and a dose needs an alarm);
    // one that is not pending is not added (the app shows the dose as due).
    final earliest = DateTime.now().toUtc().add(const Duration(seconds: 5));
    final pending = [
      for (final p in await _plugin.pendingNotificationRequests())
        if ((p.payload ?? '').startsWith(medicinePayloadPrefix)) p,
    ];
    final pendingPayload = {for (final p in pending) p.id: p.payload};
    final dueKept = on
        ? [
            for (final r in reminders)
              if (!r.atUtc.isAfter(earliest) &&
                  pendingPayload[r.id] == payloadFor(r))
                r,
          ]
        : <ScheduledReminder>[];
    final future = on
        ? ([
                for (final r in reminders)
                  if (r.atUtc.isAfter(earliest)) r,
              ]..sort((a, b) => a.atUtc.compareTo(b.atUtc)))
              .take(math.max(0, maxPendingReminders - dueKept.length))
              .toList()
        : <ScheduledReminder>[];
    // Everything else pending is cancelled: a reminder past the cap or with
    // an old title never stays behind.
    final wanted = {
      for (final r in [...dueKept, ...future]) r.id: payloadFor(r),
    };
    for (final p in pending) {
      if (wanted[p.id] == p.payload) continue;
      // One refused cancel must not stop the others or the scheduling.
      try {
        await _plugin.cancel(id: p.id);
      } catch (_) {}
    }

    await _clearDelivered(clearDelivered);
    if (!on) return const [];

    // Android keeps a channel's first name; re-creating it with the same id
    // renames it, so a change of app language reaches the system settings.
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.createNotificationChannel(
      AndroidNotificationChannel(
        medicineChannelId,
        channelName,
        importance: Importance.high,
      ),
    );
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        medicineChannelId,
        channelName,
        importance: Importance.high,
        priority: Priority.high,
        // MED-04: the text is generic unless the traveler chose names; the
        // private visibility also hides it on a secure lock screen.
        visibility: NotificationVisibility.private,
      ),
      iOS: const DarwinNotificationDetails(),
    );
    final mode = allowed == ReminderDelivery.onTime
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;

    final set = [...dueKept];
    for (final r in future) {
      // One reminder failing must not leave the others unset: retry an exact
      // reminder as inexact, then skip only that one.
      for (final m in {mode, AndroidScheduleMode.inexactAllowWhileIdle}) {
        try {
          await _plugin.zonedSchedule(
            id: r.id,
            // Scheduled in the zone named "UTC", which both Android and iOS
            // resolve; the package's tz.UTC is named "Etc/UTC".
            scheduledDate: tz.TZDateTime.from(r.atUtc, tz.getLocation('UTC')),
            notificationDetails: details,
            androidScheduleMode: m,
            title: r.title,
            body: r.body,
            payload: payloadFor(r),
          );
          set.add(r);
          break;
        } catch (_) {
          continue;
        }
      }
      if (set.contains(r)) continue;
      if (pendingPayload[r.id] == payloadFor(r)) {
        // The same reminder is already pending (for example one that became
        // due while this sync ran).  It is kept even if its wording is older
        // (a language change): for a medicine dose an alarm with old wording
        // is far better than none, and it counts as set.
        set.add(r);
      } else {
        // An older alarm under this id must not ring while the app reports
        // the reminder as off.
        try {
          await _plugin.cancel(id: r.id);
        } catch (_) {}
      }
    }
    return set..sort((a, b) => a.atUtc.compareTo(b.atUtc));
  }

  @override
  Future<List<ScheduledReminder>> replaceCheckInReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
  }) async {
    await _init();
    ensureTimeZones();
    for (final p in await _plugin.pendingNotificationRequests()) {
      if (!(p.payload ?? '').startsWith(checkInPayloadPrefix)) continue;
      try {
        await _plugin.cancel(id: p.id);
      } catch (_) {}
    }
    if (reminders.isEmpty) return const [];
    final allowed = await delivery();
    if (allowed != ReminderDelivery.onTime &&
        allowed != ReminderDelivery.mayBeLate) {
      return const [];
    }
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.createNotificationChannel(
      AndroidNotificationChannel(
        checkInChannelId,
        channelName,
        importance: Importance.high,
      ),
    );
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        checkInChannelId,
        channelName,
        importance: Importance.high,
        priority: Priority.high,
        // The contact's name stays off a secure lock screen.
        visibility: NotificationVisibility.private,
      ),
      iOS: const DarwinNotificationDetails(),
    );
    final mode = allowed == ReminderDelivery.onTime
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
    final earliest = DateTime.now().toUtc().add(const Duration(seconds: 5));
    final set = <ScheduledReminder>[];
    for (final r in reminders) {
      if (!r.atUtc.isAfter(earliest)) continue;
      for (final m in {mode, AndroidScheduleMode.inexactAllowWhileIdle}) {
        try {
          await _plugin.zonedSchedule(
            id: r.id,
            scheduledDate: tz.TZDateTime.from(r.atUtc, tz.getLocation('UTC')),
            notificationDetails: details,
            androidScheduleMode: m,
            title: r.title,
            body: r.body,
            payload: '$checkInPayloadPrefix${r.key}',
          );
          set.add(r);
          break;
        } catch (_) {
          continue;
        }
      }
    }
    return set;
  }

  /// Clears delivered medicine notifications [clearDelivered] answers true
  /// for; one refused cancel does not stop the others.
  Future<void> _clearDelivered(
    bool Function(String key, bool named)? clearDelivered,
  ) async {
    if (clearDelivered == null) return;
    final List<ActiveNotification> active;
    try {
      active = await _plugin.getActiveNotifications();
    } catch (_) {
      // Not every phone reports delivered notifications; nothing to clear.
      return;
    }
    for (final a in active) {
      final key = keyOfPayload(a.payload);
      if (a.id == null ||
          key == null ||
          !clearDelivered(key, isNamedPayload(a.payload))) {
        continue;
      }
      try {
        await _plugin.cancel(id: a.id!);
      } catch (_) {}
    }
  }
}

/// The payload marks a notification as a medicine reminder, so other alerts
/// of the app are never touched, and names the dose it is for.
String payloadFor(ScheduledReminder r) =>
    '$medicinePayloadPrefix${r.key}${r.named ? _namedSuffix : ''}';

const _namedSuffix = ';named';

/// The dose key of a medicine reminder's payload, or null for any other.
String? keyOfPayload(String? payload) {
  if (payload == null || !payload.startsWith(medicinePayloadPrefix)) {
    return null;
  }
  final rest = payload.substring(medicinePayloadPrefix.length);
  return rest.endsWith(_namedSuffix)
      ? rest.substring(0, rest.length - _namedSuffix.length)
      : rest;
}

/// True when a medicine reminder's payload says its title names the medicine.
bool isNamedPayload(String? payload) =>
    keyOfPayload(payload) != null && payload!.endsWith(_namedSuffix);
