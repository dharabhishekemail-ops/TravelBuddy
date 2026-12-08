import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../medication/medication.dart';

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
    required this.atUtc,
    required this.title,
    required this.body,
  });
  final int id;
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

  /// Makes the pending medicine reminders equal [reminders] (future ones, at
  /// most [maxPendingReminders]): a pending reminder that is still wanted is
  /// left untouched, so one about to fire is never cancelled; unwanted ones
  /// are cancelled; new or changed ones are scheduled.  Doing it twice
  /// changes nothing (MED-03).  Delivered notifications whose id is in
  /// [clearDelivered] (doses marked taken or dismissed) are removed from the
  /// phone.  Returns the reminders pending afterwards.
  Future<List<ScheduledReminder>> replaceMedicineReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
    Set<int> clearDelivered = const {},
  });
}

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
    Set<int> clearDelivered = const {},
  }) async {
    await _init();
    ensureTimeZones();
    final allowed = await delivery();
    final on =
        allowed == ReminderDelivery.onTime ||
        allowed == ReminderDelivery.mayBeLate;

    // The plugin refuses a time that is not in the future; a reminder due
    // within the margin stays pending if it already is, and is not added
    // anew (the dose shows as due in the app).
    final earliest = DateTime.now().toUtc().add(const Duration(seconds: 5));
    final wanted = on
        ? ([
                for (final r in reminders)
                  if (r.atUtc.isAfter(earliest)) r,
              ]..sort((a, b) => a.atUtc.compareTo(b.atUtc)))
              .take(maxPendingReminders)
              .toList()
        : const <ScheduledReminder>[];
    final wantedPayloads = {for (final r in wanted) payloadFor(r): r};

    final kept = <ScheduledReminder>[];
    for (final p in await _plugin.pendingNotificationRequests()) {
      final payload = p.payload ?? '';
      if (!payload.startsWith(medicinePayloadPrefix)) continue;
      final match = wantedPayloads.remove(payload);
      if (match != null) {
        kept.add(match);
      } else {
        await _plugin.cancel(id: p.id);
      }
    }

    // Delivered notifications of doses already marked taken or dismissed.
    if (clearDelivered.isNotEmpty) {
      try {
        for (final a in await _plugin.getActiveNotifications()) {
          final payload = a.payload ?? '';
          if (a.id != null &&
              payload.startsWith(medicinePayloadPrefix) &&
              clearDelivered.contains(a.id)) {
            await _plugin.cancel(id: a.id!);
          }
        }
      } catch (_) {
        // Not every phone reports delivered notifications; nothing to clear.
      }
    }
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
    final added = <ScheduledReminder>[];
    for (final e in wantedPayloads.entries) {
      final r = e.value;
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
            payload: e.key,
          );
          added.add(r);
          break;
        } catch (_) {
          continue;
        }
      }
    }
    return [...kept, ...added]..sort((a, b) => a.atUtc.compareTo(b.atUtc));
  }
}

/// The payload identifies a medicine reminder and fingerprints its time and
/// text, so an unchanged pending reminder is recognised and left alone.
String payloadFor(ScheduledReminder r) =>
    '$medicinePayloadPrefix${r.id}:'
    '${stableNotificationId('${r.atUtc.millisecondsSinceEpoch}|${r.title}|${r.body}').toRadixString(36)}';
