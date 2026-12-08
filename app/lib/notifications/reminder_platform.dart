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

  /// Replaces every medicine reminder with [reminders]: scheduling the same
  /// set twice leaves exactly one of each (MED-03).  Returns the reminders
  /// actually scheduled (future ones, at most [maxPendingReminders]).
  Future<List<ScheduledReminder>> replaceMedicineReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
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
  }) async {
    await _init();
    ensureTimeZones();
    for (final p in await _plugin.pendingNotificationRequests()) {
      if ((p.payload ?? '').startsWith(medicinePayloadPrefix)) {
        await _plugin.cancel(id: p.id);
      }
    }
    final allowed = await delivery();
    if (allowed == ReminderDelivery.off ||
        allowed == ReminderDelivery.notAsked) {
      return const [];
    }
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
    final mode = allowed == ReminderDelivery.onTime
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
    // The plugin refuses a time that is not in the future.  A reminder due
    // within the next few seconds (or the last minute) is shown at once, so
    // a sync at the moment a dose falls due never swallows its reminder.
    final now = DateTime.now().toUtc();
    final earliest = now.add(const Duration(seconds: 5));
    final shownNow = <ScheduledReminder>[];
    for (final r in reminders) {
      if (r.atUtc.isAfter(earliest) ||
          r.atUtc.isBefore(now.subtract(const Duration(minutes: 1)))) {
        continue;
      }
      try {
        await _plugin.show(
          id: r.id,
          title: r.title,
          body: r.body,
          notificationDetails: details,
          payload: '$medicinePayloadPrefix${r.id}',
        );
        shownNow.add(r);
      } catch (_) {
        continue;
      }
    }
    final upcoming = [
      for (final r in reminders)
        if (r.atUtc.isAfter(earliest)) r,
    ]..sort((a, b) => a.atUtc.compareTo(b.atUtc));
    final candidates = upcoming.take(maxPendingReminders).toList();
    final chosen = <ScheduledReminder>[];
    for (final r in candidates) {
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
            payload: '$medicinePayloadPrefix${r.id}',
          );
          chosen.add(r);
          break;
        } catch (_) {
          continue;
        }
      }
    }
    return [...shownNow, ...chosen];
  }
}
