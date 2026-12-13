import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/notifications/reminder_platform.dart';

/// Answers the plugin's Android channel the way the phone would and records
/// every call, so the adapter is tested over the real plugin code.
class FakeAndroid {
  bool enabled = false;
  bool grantNotifications = true;
  bool exact = false;
  bool grantExact = true;
  List<Map<String, Object?>> pending = [];
  List<Map<String, Object?>>? channels;
  List<Map<String, Object?>> active = [];

  /// Every cancel fails, as a misbehaving plugin would.
  bool failCancel = false;

  /// (id, scheduleMode name) pairs that fail as the phone would refuse them.
  final Set<String> failing = {};
  final List<MethodCall> calls = [];

  Future<Object?> handle(MethodCall call) async {
    calls.add(call);
    switch (call.method) {
      case 'initialize':
        return true;
      case 'areNotificationsEnabled':
        return enabled;
      case 'requestNotificationsPermission':
        enabled = grantNotifications;
        return enabled;
      case 'canScheduleExactNotifications':
        return exact;
      case 'requestExactAlarmsPermission':
        exact = grantExact;
        return exact;
      case 'pendingNotificationRequests':
        return pending;
      case 'getNotificationChannels':
        return channels;
      case 'getActiveNotifications':
        return active;
      case 'cancel':
        if (failCancel) throw PlatformException(code: 'refused');
        return null;
      case 'zonedSchedule':
        final args = call.arguments as Map;
        final mode = '${(args['platformSpecifics'] as Map)['scheduleMode']}';
        if (failing.contains('${args['id']}:$mode') ||
            failing.contains('${args['id']}:*')) {
          throw PlatformException(code: 'refused');
        }
        return null;
      default:
        return null;
    }
  }

  List<MethodCall> named(String m) =>
      calls.where((c) => c.method == m).toList();
}

const channel = MethodChannel('dexterous.com/flutter/local_notifications');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeAndroid phone;

  setUp(() {
    ensureTimeZones();
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    phone = FakeAndroid();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, phone.handle);
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  ScheduledReminder at(int id, Duration fromNow) => ScheduledReminder(
    id: id,
    key: 'p@$id',
    atUtc: DateTime.now().toUtc().add(fromNow),
    title: 'Routine reminder',
    body: 'It is time for your routine.',
  );

  test(
    'before asking, a phone without permission reports off and asks nothing',
    () async {
      final d = await LocalNotificationsPlatform().delivery();
      expect(d, ReminderDelivery.off);
      expect(phone.named('requestNotificationsPermission'), isEmpty);
    },
  );

  test(
    'asking grants notifications, then exact alarms once requested',
    () async {
      final p = LocalNotificationsPlatform();
      expect(
        await p.delivery(ask: true, askExact: true),
        ReminderDelivery.onTime,
      );
      expect(phone.named('requestNotificationsPermission'), hasLength(1));
      expect(phone.named('requestExactAlarmsPermission'), hasLength(1));
    },
  );

  test('without askExact, exact alarms are not requested and reminders may be late', () async {
    final p = LocalNotificationsPlatform();
    expect(await p.delivery(ask: true), ReminderDelivery.mayBeLate);
    expect(phone.named('requestExactAlarmsPermission'), isEmpty);
  });

  test('a declined notification prompt reports off', () async {
    phone.grantNotifications = false;
    expect(
      await LocalNotificationsPlatform().delivery(ask: true, askExact: true),
      ReminderDelivery.off,
    );
    expect(phone.named('requestExactAlarmsPermission'), isEmpty);
  });

  test('replacing cancels only medicine reminders and schedules future ones exactly', () async {
    phone
      ..enabled = true
      ..exact = true
      ..pending = [
        {
          'id': 1,
          'title': 't',
          'body': 'b',
          'payload': '${medicinePayloadPrefix}1',
        },
        {'id': 2, 'title': 't', 'body': 'b', 'payload': 'trip:2'},
      ];
    final p = LocalNotificationsPlatform();
    final done = await p.replaceMedicineReminders([
      at(10, const Duration(hours: 1)),
      at(11, const Duration(seconds: 1)), // inside the margin: not added
      at(12, const Duration(minutes: -5)), // past: skipped
    ], channelName: 'Medicine reminders');
    final cancelled = phone
        .named('cancel')
        .map((c) => (c.arguments as Map)['id'])
        .toList();
    expect(cancelled, [1]);
    final scheduled = phone.named('zonedSchedule');
    expect(scheduled, hasLength(1));
    final args = scheduled.single.arguments as Map;
    expect(args['id'], 10);
    expect(args['payload'], '${medicinePayloadPrefix}p@10');
    expect(args['title'], 'Routine reminder');
    expect(args['timeZoneName'], 'UTC');
    expect('${args['platformSpecifics']}', contains('exactAllowWhileIdle'));
    expect(done.map((r) => r.id), [10]);
    expect(phone.named('show'), isEmpty, reason: 'nothing is shown twice');
  });

  test(
    'when exact alarms are not allowed, reminders use the inexact mode',
    () async {
      phone
        ..enabled = true
        ..exact = false;
      await LocalNotificationsPlatform().replaceMedicineReminders([
        at(20, const Duration(hours: 2)),
      ], channelName: 'Medicine reminders');
      final args = phone.named('zonedSchedule').single.arguments as Map;
      expect('${args['platformSpecifics']}', contains('inexactAllowWhileIdle'));
    },
  );

  test('at most 60 reminders are scheduled, the earliest first', () async {
    phone
      ..enabled = true
      ..exact = true;
    final done = await LocalNotificationsPlatform().replaceMedicineReminders([
      for (var i = 0; i < 80; i++) at(100 + i, Duration(hours: 80 - i)),
    ], channelName: 'Medicine reminders');
    expect(phone.named('zonedSchedule'), hasLength(maxPendingReminders));
    expect(done, hasLength(maxPendingReminders));
    expect(done.first.atUtc.isBefore(done.last.atUtc), isTrue);
  });

  test(
    'with notifications off, old reminders are cancelled and none scheduled',
    () async {
      phone.pending = [
        {
          'id': 1,
          'title': 't',
          'body': 'b',
          'payload': '${medicinePayloadPrefix}1',
        },
      ];
      final done = await LocalNotificationsPlatform().replaceMedicineReminders([
        at(30, const Duration(hours: 1)),
      ], channelName: 'Medicine reminders');
      expect(phone.named('cancel'), hasLength(1));
      expect(phone.named('zonedSchedule'), isEmpty);
      expect(done, isEmpty);
    },
  );

  test('U5 a silenced medicine channel counts as off', () async {
    phone
      ..enabled = true
      ..exact = true
      ..channels = [
        {
          'id': medicineChannelId,
          'name': 'Medicine reminders',
          'description': null,
          'groupId': null,
          'showBadge': true,
          'importance': 0,
          'bypassDnd': false,
          'playSound': true,
          'enableLights': false,
          'enableVibration': true,
          'vibrationPattern': null,
          'ledColor': 0,
          'audioAttributesUsage': 5,
        },
      ];
    expect(await LocalNotificationsPlatform().delivery(), ReminderDelivery.off);
  });

  test('U6 one refused reminder is retried inexact or skipped; the rest are set', () async {
    phone
      ..enabled = true
      ..exact = true
      ..failing.addAll({'1:exactAllowWhileIdle', '2:*'});
    final done = await LocalNotificationsPlatform().replaceMedicineReminders([
      at(1, const Duration(hours: 1)),
      at(2, const Duration(hours: 2)),
      at(3, const Duration(hours: 3)),
    ], channelName: 'Medicine reminders');
    expect(done.map((r) => r.id), [1, 3]);
    final modes = [
      for (final c in phone.named('zonedSchedule'))
        '${(c.arguments as Map)['id']}:${((c.arguments as Map)['platformSpecifics'] as Map)['scheduleMode']}',
    ];
    expect(
      modes,
      containsAllInOrder([
        '1:exactAllowWhileIdle',
        '1:inexactAllowWhileIdle',
        '3:exactAllowWhileIdle',
      ]),
    );
  });

  test('V8 the medicine channel is (re)created with the name in the current language', () async {
    phone
      ..enabled = true
      ..exact = true;
    await LocalNotificationsPlatform().replaceMedicineReminders([
      at(40, const Duration(hours: 1)),
    ], channelName: 'ওষুধের রিমাইন্ডার');
    final created = phone.named('createNotificationChannel');
    expect(created, isNotEmpty);
    final args = created.last.arguments as Map;
    expect(args['id'], medicineChannelId);
    expect(args['name'], 'ওষুধের রিমাইন্ডার');
  });

  Map<String, Object?> pendingOf(ScheduledReminder r) => {
    'id': r.id,
    'title': r.title,
    'body': r.body,
    'payload': payloadFor(r),
  };

  test(
    'W1 a pending reminder that is still wanted is kept, never cancelled',
    () async {
      phone
        ..enabled = true
        ..exact = true;
      final r = at(50, const Duration(hours: 1));
      phone.pending = [pendingOf(r)];
      final p = LocalNotificationsPlatform();
      final done = await p.replaceMedicineReminders([
        r,
      ], channelName: 'Medicine reminders');
      expect(phone.named('cancel'), isEmpty);
      // Registered again under the same id, which replaces it in place.
      expect(phone.named('zonedSchedule'), hasLength(1));
      expect(done.map((x) => x.id), [50]);
      // A changed title is set by the same re-registration, not a cancel.
      phone.calls.clear();
      await p.replaceMedicineReminders([
        ScheduledReminder(
          id: 50,
          key: r.key,
          atUtc: r.atUtc,
          title: 'Time for Metformin',
          body: r.body,
        ),
      ], channelName: 'Medicine reminders');
      expect(phone.named('cancel'), isEmpty);
      final args = phone.named('zonedSchedule').single.arguments as Map;
      expect(args['title'], 'Time for Metformin');
    },
  );

  test(
    'X1 a pending reminder due within seconds is kept and counted',
    () async {
      phone
        ..enabled = true
        ..exact = true;
      final r = at(60, const Duration(seconds: 2));
      phone.pending = [pendingOf(r)];
      final done = await LocalNotificationsPlatform().replaceMedicineReminders([
        r,
      ], channelName: 'Medicine reminders');
      expect(phone.named('cancel'), isEmpty);
      expect(phone.named('zonedSchedule'), isEmpty);
      expect(done.map((x) => x.id), [60]);
    },
  );

  test('X2 a late inexact reminder still pending is not cancelled', () async {
    phone
      ..enabled = true
      ..exact = false;
    final r = at(61, const Duration(minutes: -10));
    phone.pending = [pendingOf(r)];
    final done = await LocalNotificationsPlatform().replaceMedicineReminders([
      r,
    ], channelName: 'Medicine reminders');
    expect(phone.named('cancel'), isEmpty);
    expect(done.map((x) => x.id), [61]);
  });

  test(
    'X1 a pending reminder under a reused id for another dose is cancelled',
    () async {
      phone
        ..enabled = true
        ..exact = true;
      final r = at(62, const Duration(seconds: 2));
      phone.pending = [
        {...pendingOf(r), 'payload': '${medicinePayloadPrefix}other@62'},
      ];
      final done = await LocalNotificationsPlatform().replaceMedicineReminders([
        r,
      ], channelName: 'Medicine reminders');
      expect(phone.named('cancel').map((c) => (c.arguments as Map)['id']), [
        62,
      ]);
      expect(done, isEmpty);
    },
  );

  test('X3 a future reminder the plugin lists as pending is set again (alarms lost to a force-stop come back)', () async {
    phone
      ..enabled = true
      ..exact = true;
    final r = at(63, const Duration(hours: 3));
    phone.pending = [pendingOf(r)];
    await LocalNotificationsPlatform().replaceMedicineReminders([
      r,
    ], channelName: 'Medicine reminders');
    final args = phone.named('zonedSchedule').single.arguments as Map;
    expect(args['id'], 63);
  });

  test(
    'X4 when exact alarms become allowed, pending reminders switch to exact',
    () async {
      phone
        ..enabled = true
        ..exact = false;
      final r = at(64, const Duration(hours: 3));
      final p = LocalNotificationsPlatform();
      await p.replaceMedicineReminders([r], channelName: 'Medicine reminders');
      phone
        ..pending = [pendingOf(r)]
        ..exact = true;
      phone.calls.clear();
      await p.replaceMedicineReminders([r], channelName: 'Medicine reminders');
      final args = phone.named('zonedSchedule').single.arguments as Map;
      expect('${args['platformSpecifics']}', contains('exactAllowWhileIdle'));
      expect('${args['platformSpecifics']}', isNot(contains('inexact')));
    },
  );

  test('Y1 a reminder pushed past the cap is cancelled, never left with an old title', () async {
    phone
      ..enabled = true
      ..exact = true;
    final all = [
      for (var i = 0; i < 80; i++) at(200 + i, Duration(hours: 1 + i)),
    ];
    // The last twenty were pending from an earlier sync.
    phone.pending = [for (final r in all.skip(60)) pendingOf(r)];
    final done = await LocalNotificationsPlatform().replaceMedicineReminders(
      all,
      channelName: 'Medicine reminders',
    );
    final cancelled = phone
        .named('cancel')
        .map((c) => (c.arguments as Map)['id'])
        .toSet();
    expect(cancelled, {for (final r in all.skip(60)) r.id});
    expect(done, hasLength(maxPendingReminders));
    expect(phone.named('zonedSchedule'), hasLength(maxPendingReminders));
  });

  test('Y1 due reminders kept pending count toward the cap', () async {
    phone
      ..enabled = true
      ..exact = true;
    final due = [
      for (var i = 0; i < 3; i++) at(300 + i, const Duration(minutes: -5)),
    ];
    phone.pending = [for (final r in due) pendingOf(r)];
    final done = await LocalNotificationsPlatform().replaceMedicineReminders([
      ...due,
      for (var i = 0; i < 70; i++) at(400 + i, Duration(hours: 1 + i)),
    ], channelName: 'Medicine reminders');
    expect(done, hasLength(maxPendingReminders));
    expect(phone.named('zonedSchedule'), hasLength(maxPendingReminders - 3));
    expect(phone.named('cancel'), isEmpty);
  });

  test('Y2 a due reminder still naming the medicine is cancelled when names are off', () async {
    phone
      ..enabled = true
      ..exact = true;
    final plain = at(70, const Duration(seconds: 2));
    final named = ScheduledReminder(
      id: plain.id,
      key: plain.key,
      atUtc: plain.atUtc,
      title: 'Time for Warfarin',
      body: plain.body,
      named: true,
    );
    expect(payloadFor(named), isNot(payloadFor(plain)));
    expect(keyOfPayload(payloadFor(named)), plain.key);
    expect(isNamedPayload(payloadFor(named)), isTrue);
    expect(isNamedPayload(payloadFor(plain)), isFalse);
    expect(isNamedPayload('trip:1;named'), isFalse);
    phone.pending = [pendingOf(named)];
    final done = await LocalNotificationsPlatform().replaceMedicineReminders([
      plain,
    ], channelName: 'Medicine reminders');
    expect(phone.named('cancel'), hasLength(1));
    expect(done, isEmpty);
  });

  test(
    'Y2 delivered notifications are cleared by what the book decides',
    () async {
      phone
        ..enabled = true
        ..exact = true
        ..active = [
          {
            'id': 8,
            'channelId': medicineChannelId,
            'title': 'Time for Warfarin',
            'body': 'b',
            'payload': '${medicinePayloadPrefix}w@1;named',
          },
          {
            'id': 9,
            'channelId': medicineChannelId,
            'title': 'Routine reminder',
            'body': 'b',
            'payload': '${medicinePayloadPrefix}w@2',
          },
        ];
      final seen = <String>[];
      await LocalNotificationsPlatform().replaceMedicineReminders(
        const [],
        channelName: 'Medicine reminders',
        clearDelivered: (key, named) {
          seen.add('$key:$named');
          return named;
        },
      );
      expect(seen, ['w@1:true', 'w@2:false']);
      expect(phone.named('cancel').map((c) => (c.arguments as Map)['id']), [8]);
    },
  );

  test('Z5 a reminder that cannot be set again: an older alarm is cancelled, the same one is kept', () async {
    phone
      ..enabled = true
      ..exact = true
      ..failing.addAll({'90:*', '91:*'});
    final changed = at(90, const Duration(hours: 2));
    final same = at(91, const Duration(hours: 3));
    phone.pending = [
      {...pendingOf(changed), 'payload': '${medicinePayloadPrefix}p@old'},
      pendingOf(same),
    ];
    final done = await LocalNotificationsPlatform().replaceMedicineReminders([
      changed,
      same,
    ], channelName: 'Medicine reminders');
    expect(done.map((r) => r.id), [91]);
    expect(phone.named('cancel').map((c) => (c.arguments as Map)['id']), [
      90,
      90,
    ]);
  });

  test('Z8 one refused cancel does not stop the sync', () async {
    phone
      ..enabled = true
      ..exact = true
      ..failCancel = true
      ..pending = [
        {
          'id': 1,
          'title': 't',
          'body': 'b',
          'payload': '${medicinePayloadPrefix}gone',
        },
      ];
    final done = await LocalNotificationsPlatform().replaceMedicineReminders([
      at(92, const Duration(hours: 1)),
    ], channelName: 'Medicine reminders');
    expect(done.map((r) => r.id), [92]);
  });

  test(
    'B8 one refused cancel does not stop clearing the other delivered ones',
    () async {
      phone
        ..enabled = true
        ..exact = true
        ..failCancel = true
        ..active = [
          for (final id in [11, 12])
            {
              'id': id,
              'channelId': medicineChannelId,
              'title': 't',
              'body': 'b',
              'payload': '${medicinePayloadPrefix}gone@$id',
            },
        ];
      await LocalNotificationsPlatform().replaceMedicineReminders(
        const [],
        channelName: 'Medicine reminders',
        clearDelivered: (key, named) => true,
      );
      expect(phone.named('cancel').map((c) => (c.arguments as Map)['id']), [
        11,
        12,
      ]);
    },
  );

  test('B9 an old alarm with other wording is not counted as set', () async {
    phone
      ..enabled = true
      ..exact = true
      ..failing.add('93:*');
    final r = at(93, const Duration(hours: 2));
    phone.pending = [
      {...pendingOf(r), 'title': 'Erinnerung'},
    ];
    final done = await LocalNotificationsPlatform().replaceMedicineReminders([
      r,
    ], channelName: 'Medicine reminders');
    expect(done, isEmpty);
    expect(phone.named('cancel').map((c) => (c.arguments as Map)['id']), [93]);
  });

  test(
    'C6 a due reminder pending with other wording is not counted as set',
    () async {
      phone
        ..enabled = true
        ..exact = true;
      final r = at(94, const Duration(seconds: 2));
      phone.pending = [
        {...pendingOf(r), 'title': 'Erinnerung'},
      ];
      final done = await LocalNotificationsPlatform().replaceMedicineReminders([
        r,
      ], channelName: 'Medicine reminders');
      expect(done, isEmpty);
      expect(phone.named('cancel').map((c) => (c.arguments as Map)['id']), [
        94,
      ]);
    },
  );

  test(
    'W8 delivered reminders of doses marked taken are cleared; others stay',
    () async {
      phone
        ..enabled = true
        ..exact = true;
      phone.active = [
        {
          'id': 5,
          'channelId': medicineChannelId,
          'title': 't',
          'body': 'b',
          'payload': '${medicinePayloadPrefix}a@1',
        },
        {
          'id': 6,
          'channelId': medicineChannelId,
          'title': 't',
          'body': 'b',
          'payload': '${medicinePayloadPrefix}a@2',
        },
        {
          'id': 7,
          'channelId': 'other',
          'title': 't',
          'body': 'b',
          'payload': 'trip:7',
        },
      ];

      await LocalNotificationsPlatform().replaceMedicineReminders(
        const [],
        channelName: 'Medicine reminders',
        // X5: matched by the dose, whatever id the notification was given.
        clearDelivered: (key, named) => key == 'a@1' || key == 'trip:7',
      );
      final cancelled = phone
          .named('cancel')
          .map((c) => (c.arguments as Map)['id'])
          .toList();
      expect(cancelled, [5]);
    },
  );
}
