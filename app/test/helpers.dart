import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/trips/group_vote.dart';
import 'package:travelbuddy/trips/group_where.dart';
import 'package:travelbuddy/trips/shared_trip.dart';
import 'package:travelbuddy/safety/checkin.dart';
import 'package:travelbuddy/safety/sos.dart';
import 'package:travelbuddy/l10n/app_localizations.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/notifications/reminder_platform.dart';
import 'package:travelbuddy/registry/registry.dart';
import 'package:travelbuddy/settings/app_settings.dart';
import 'package:travelbuddy/trips/trip_book.dart';

/// The bundled registry read straight from disk (the same file the app bundles).
final Registry diskRegistry = Registry.fromJson(
  jsonDecode(File('assets/registry/registry.json').readAsStringSync())
      as Map<String, dynamic>,
);

/// Points the app's registry loader at the disk copy; asset loading of a
/// large file uses an isolate, which widget tests do not pump.
void useDiskRegistry() {
  Registry.loader = () async => diskRegistry;
}

/// Fresh settings backed by in-memory preferences.  The welcome screen counts
/// as seen unless the test says otherwise.
Future<AppSettings> freshSettings([Map<String, Object> prefs = const {}]) {
  SharedPreferences.setMockInitialValues({TripBook.welcomeKey: true, ...prefs});
  // The check-in store is loaded once per app run; a fresh phone has none.
  CheckInBook.resetShared();
  SosBook.resetShared();
  sosService = null;
  GroupBook.resetShared();
  groupSync = null;
  groupWhere = null;
  groupVote = null;
  groupsOpen = false;
  return AppSettings.load();
}

/// Settings over the preferences already in place.
Future<AppSettings> currentSettings() => AppSettings.load();

/// The trip book over the same in-memory preferences as [freshSettings].
Future<TripBook> currentBook() => TripBook.load();

/// Stands in for the phone's notification system and records what the app
/// asked it to schedule.
class FakeReminderPlatform implements ReminderPlatform {
  FakeReminderPlatform({this.allowed = ReminderDelivery.onTime});

  /// What the phone allows once asked.
  ReminderDelivery allowed;
  bool asked = false;

  /// The askExact flag of every permission request, in order.
  final List<bool> exactRequests = [];
  List<ScheduledReminder> scheduled = const [];
  String? channelName;
  int replaceCalls = 0;

  /// What the last sync would clear from delivered notifications.
  bool Function(String key, bool named)? lastClearDelivered;

  /// Every reminder the last sync asked for, past-due ones included.
  List<ScheduledReminder> lastRequested = const [];

  /// Delays for successive replace calls, to test that syncs never overlap.
  final List<Duration> replaceDelays = [];

  @override
  Future<ReminderDelivery> delivery({
    bool ask = false,
    bool askExact = false,
  }) async {
    if (ask) {
      asked = true;
      exactRequests.add(askExact);
    }
    return asked ? allowed : ReminderDelivery.notAsked;
  }

  @override
  Future<List<ScheduledReminder>> replaceMedicineReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
    bool Function(String key, bool named)? clearDelivered,
  }) async {
    lastClearDelivered = clearDelivered;
    lastRequested = reminders;
    final call = replaceCalls++;
    if (call < replaceDelays.length) {
      await Future<void>.delayed(replaceDelays[call]);
    }
    this.channelName = channelName;
    final now = DateTime.now().toUtc();
    final ok = asked && allowed != ReminderDelivery.off;
    scheduled = ok
        ? ([
                for (final r in reminders)
                  if (r.atUtc.isAfter(now)) r,
              ]..sort((a, b) => a.atUtc.compareTo(b.atUtc)))
              .take(maxPendingReminders)
              .toList()
        : const [];
    return scheduled;
  }

  /// The check-in reminders the app last asked for (SOL-01).
  List<ScheduledReminder> checkIns = const [];
  String? checkInChannel;

  @override
  Future<List<ScheduledReminder>> replaceCheckInReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
  }) async {
    checkInChannel = channelName;
    final ok = asked && allowed != ReminderDelivery.off;
    checkIns = ok ? reminders : const [];
    return checkIns;
  }
}

/// The medication book over the same in-memory preferences, with a fake
/// notification system.
Future<MedicationBook> currentMedication([FakeReminderPlatform? platform]) =>
    MedicationBook.load(platform: platform ?? FakeReminderPlatform());

/// Wraps a single screen with the app's localizations.
Widget localized(Widget child, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    supportedLocales: [for (final l in kUiLocales) l.locale],
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: child,
  );
}

/// Sets a phone-sized test surface: [width] x [height] logical pixels.
void phoneSurface(
  WidgetTester tester, {
  double width = 360,
  double height = 760,
}) {
  tester.view.devicePixelRatio = 3.0;
  tester.view.physicalSize = Size(width * 3, height * 3);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Scrolls the widget with [key] into view inside whatever list holds it, then
/// taps it.  At large text sizes many targets start below the fold, and a
/// lazily built list may not have created the target yet: then the list on
/// screen is scrolled (offstage tabs are skipped by default).  A target the
/// list has built but scrolled out of view, above or below, is brought back
/// directly.
Future<void> scrollAndTap(WidgetTester tester, Key key) async {
  final target = find.byKey(key, skipOffstage: false);
  final built = target.evaluate().isNotEmpty;
  if (built && find.byKey(key).evaluate().isEmpty) {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
  }
  final scrollables = !built
      ? find.byType(Scrollable)
      : find.ancestor(of: target, matching: find.byType(Scrollable));
  if (scrollables.evaluate().isNotEmpty) {
    await tester.scrollUntilVisible(
      find.byKey(key),
      80,
      scrollable: scrollables.first,
    );
  }
  expect(find.byKey(key), findsOneWidget, reason: 'no widget with $key');
  await tester.ensureVisible(find.byKey(key));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(key));
}
