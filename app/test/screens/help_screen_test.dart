/// SAF-01, direction B: Help leads with the active trip's emergency numbers.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';
import 'package:travelbuddy/registry/coverage_screen.dart';
import 'package:travelbuddy/registry/registry.dart';
import 'package:travelbuddy/screens/help_screen.dart';
import 'package:travelbuddy/theme/tb_theme.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

/// The bundled registry with one country's emergency entry replaced.
Registry withEmergency(String iso2, Map<String, Object?> emergency) {
  final json = jsonDecode(
    File('assets/registry/registry.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  for (final c in json['countries'] as List) {
    final m = c as Map<String, dynamic>;
    if (m['iso2'] == iso2) {
      m['emergency'] = {
        ...m['emergency'] as Map<String, dynamic>,
        ...emergency,
      };
    }
  }
  return Registry.fromJson(json);
}

Future<List<Uri>> showHelp(
  WidgetTester tester, {
  String? destination,
  Future<bool> Function(Uri uri)? openDialer,
  Future<Registry> Function()? registry,
  Locale locale = const Locale('en'),
  double width = 360,
}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  phoneSurface(tester, width: width);
  final book = await currentBook();
  if (destination != null) {
    await book.createTrip(title: 'Trip', destination: destination);
  }
  final dialled = <Uri>[];
  await tester.pumpWidget(
    TripScope(
      book: book,
      child: localized(
        Scaffold(
          body: HelpScreen(
            registryLoader: registry ?? () async => diskRegistry,
            openDialer: (uri) async {
              dialled.add(uri);
              return openDialer == null ? true : openDialer(uri);
            },
          ),
        ),
        locale: locale,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return dialled;
}

String buttonText(WidgetTester tester, String dial) => tester
    .widgetList<Text>(
      find.descendant(
        of: find.byKey(Key('help-call-$dial')),
        matching: find.byType(Text),
      ),
    )
    .map((t) => t.data)
    .join(' ')
    // The dot is glued to the word before it (keepDots); it reads the same.
    .replaceAll('\u00A0', ' ');

void main() {
  setUp(useDiskRegistry);

  testWidgets('a # number: Android dials it; an iPhone copies it for the '
      'keypad and says so, instead of a tap that does nothing', (tester) async {
    for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
      debugDefaultTargetPlatformOverride = platform;
      final copied = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        },
      );
      final dialled = await showHelp(tester, destination: 'JP');
      await tester.ensureVisible(find.byKey(const Key('help-more-details')));
      await tester.tap(find.byKey(const Key('help-more-details')));
      await tester.pumpAndSettle();
      final row = find.ancestor(
        of: find.text('#7119'),
        matching: find.byWidgetPredicate(
          (w) =>
              w.key is ValueKey<String> &&
              (w.key! as ValueKey<String>).value.startsWith('help-extra-'),
        ),
      );
      await tester.ensureVisible(row.first);
      await tester.tap(row.first);
      await tester.pumpAndSettle();
      if (platform == TargetPlatform.android) {
        expect(dialled, [Uri(scheme: 'tel', path: '#7119')]);
        expect(Uri(scheme: 'tel', path: '#7119').toString(), 'tel:%237119');
        expect(copied, isEmpty);
      } else {
        expect(dialled, isEmpty, reason: 'iOS would ignore the link');
        expect(copied, ['#7119']);
        expect(find.textContaining('Copied #7119.'), findsOne);
      }
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('the trip country\'s numbers, one button each, none hidden', (
    tester,
  ) async {
    final dialled = await showHelp(tester, destination: 'JP');
    expect(find.text('Emergency in Japan'), findsOne);
    expect(buttonText(tester, '110'), 'Police 110');
    // Ambulance and fire share 119 in Japan: one button names both.
    expect(buttonText(tester, '119'), 'Ambulance · Fire 119');
    // The source is always shown; the other numbers are one tap away.
    expect(find.byKey(const Key('emergency-status')), findsOne);
    expect(find.byKey(const Key('help-emergency-notes')), findsNothing);
    await tester.ensureVisible(find.byKey(const Key('help-more-details')));
    await tester.tap(find.byKey(const Key('help-more-details')));
    await tester.pumpAndSettle();
    // The other numbers are rows to tap, named in the app's language; what
    // cannot be read as one service and one number stays as the source's
    // English, and a note cut by the source ends visibly, never mid-number.
    expect(find.byKey(const Key('help-emergency-notes')), findsOne);
    expect(
      find.descendant(
        of: find.byKey(const Key('help-extra-0')),
        matching: find.text('Coast guard'),
      ),
      findsOne,
    );
    expect(find.text('118'), findsOne);
    // Japan's notes are all numbers now: nothing is left in English, and
    // the source's cut shows as "…" after the last row, never mid-number.
    expect(find.byKey(const Key('help-extra-rest')), findsNothing);
    expect(find.byKey(const Key('help-extra-more')), findsOne);
    expect(find.text('Emergency advice line'), findsNWidgets(2));
    expect(find.text('#7119'), findsOne);
    // The two advice lines differ in cost, as the source says.
    expect(find.text('Free call'), findsOne);
    expect(find.text('Call charges apply'), findsOne);
    await tester.ensureVisible(find.byKey(const Key('help-extra-0')));
    await tester.tap(find.byKey(const Key('help-extra-0')));
    expect(dialled, [Uri(scheme: 'tel', path: '118')]);
    dialled.clear();

    await tester.ensureVisible(find.byKey(const Key('help-call-119')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('help-call-119')));
    expect(dialled, [Uri(scheme: 'tel', path: '119')]);
    // Red belongs to emergencies: the call buttons use it.
    final button = tester.widget<FilledButton>(
      find.descendant(
        of: find.byKey(const Key('help-call-110')),
        matching: find.byType(FilledButton),
      ),
    );
    expect(
      button.style!.backgroundColor!.resolve(const {}),
      TbColors.emergency,
    );
  });

  testWidgets('all services stands alone; other numbers keep their names', (
    tester,
  ) async {
    final reg = withEmergency('JP', {
      'general': '112',
      'police': '112',
      'ambulance': '119',
      'fire': '119',
      'notes': null,
    });
    await showHelp(tester, destination: 'JP', registry: () async => reg);
    expect(buttonText(tester, '112'), 'All services 112');
    expect(buttonText(tester, '119'), 'Ambulance · Fire 119');
    expect(find.byKey(const Key('help-call-110')), findsNothing);
    // No other numbers: no toggle for them.
    expect(find.byKey(const Key('help-more-details')), findsNothing);
    expect(find.byKey(const Key('emergency-status')), findsOne);
    expect(find.byKey(const Key('help-emergency-notes')), findsNothing);
  });

  testWidgets('alternatives offer the first number; prose is not dialled', (
    tester,
  ) async {
    final reg = withEmergency('JP', {
      'general': null,
      'police': '112/911',
      'ambulance': null,
      'fire': 'ask locally',
    });
    final dialled = await showHelp(
      tester,
      destination: 'JP',
      registry: () async => reg,
    );
    expect(buttonText(tester, '112'), 'Police 112');
    // The other numbers of the cell stay visible under the button.
    expect(find.text('Also: 911'), findsOne);
    expect(find.byKey(const Key('help-call-')), findsNothing);
    await tester.tap(find.byKey(const Key('help-call-112')));
    expect(dialled.single.path, '112');
  });

  testWidgets('a device that cannot call says so, with the number', (
    tester,
  ) async {
    for (final opener in <Future<bool> Function(Uri)>[
      (_) async => false,
      (_) async => throw StateError('no dialer'),
    ]) {
      await showHelp(tester, destination: 'JP', openDialer: opener);
      await tester.tap(find.byKey(const Key('help-call-110')));
      await tester.pump();
      expect(
        find.text(
          'This device cannot open a phone call. Dial 110 from a phone.',
        ),
        findsOne,
      );
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('without a trip it says how to get numbers here', (tester) async {
    await showHelp(tester);
    expect(find.text('Emergency numbers'), findsOne);
    expect(find.byKey(const Key('help-no-trip')), findsOne);
    expect(find.byType(FilledButton), findsNothing);
    await tester.tap(find.byKey(const Key('help-emergency-numbers')));
    await tester.pumpAndSettle();
    expect(find.byType(CoverageScreen), findsOne);
  });

  testWidgets('a country without known numbers says so', (tester) async {
    await showHelp(tester, destination: 'AQ');
    expect(find.byKey(const Key('emergency-unknown')), findsOne);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('a registry that cannot be read says so', (tester) async {
    await showHelp(
      tester,
      destination: 'JP',
      registry: () async => throw StateError('broken'),
    );
    expect(find.text('Coverage data could not be read.'), findsOne);
  });

  // GLB-02: every shipped language, narrow phone, large text.
  for (final ui in kUiLocales) {
    testWidgets('renders in ${ui.tag} at 320 pt and 1.5x', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await showHelp(tester, destination: 'JP', locale: ui.locale, width: 320);
      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('help-call-119')), findsOne);
    });
  }
}
