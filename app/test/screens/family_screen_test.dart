/// KID-03: family needs nearby.  Each need opens the phone's maps app at
/// that category, whose listing is the source; a stroller and child fares
/// are explained plainly; Lina is given the same list.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/l10n/app_localizations.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/screens/family_screen.dart';

import '../helpers.dart';
import 'lost_screen_test.dart' show reach;

void main() {
  setUp(useDiskRegistry);
  final opened = <Uri>[];
  final original = openHereLink;
  setUp(() {
    opened.clear();
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
  });
  tearDown(() => openHereLink = original);

  testWidgets('from Help: each need opens the maps app nearby', (tester) async {
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await freshSettings({'welcome.seen': true}),
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-help')));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('help-family'));
    await tester.pumpAndSettle();
    expect(find.byType(FamilyScreen), findsOneWidget);
    expect(find.text('Family needs'), findsWidgets);
    for (final (id, query, _) in familyNeeds) {
      await reach(tester, Key('family-$id'));
      await tester.tap(find.byKey(Key('family-$id')));
      await tester.pumpAndSettle();
      expect(opened.last.queryParameters['query'], query);
      expect(opened.last.host, 'www.google.com');
    }
    expect(opened, hasLength(familyNeeds.length));
    await reach(tester, const Key('family-fares'));
    expect(find.textContaining('stairs only'), findsOneWidget);
    expect(find.textContaining('as an estimate unless'), findsOneWidget);
  });

  test('Lina is given the same list in the app language, look only', () async {
    final actions = buildAppActions(
      trips: await currentBook(),
      medication: await currentMedication(),
      settings: await freshSettings(),
      locale: () => const Locale('ja'),
    );
    final done = await actions.invoke(
      'help.family',
      const {},
      origin: ActionOrigin.model,
    ) as ActionDone;
    final ja = lookupAppLocalizations(const Locale('ja'));
    expect(done.facts['needs'], [
      for (final (id, _, _) in familyNeeds)
        {'id': id, 'label': familyNeedLabel(ja, id)},
    ]);
    expect(done.record.result.show, const Presentation(AppScreen.family));
    final spec = actions.specs.firstWhere((s) => s.name == 'help.family');
    expect(spec.risk, ActionRisk.look);
    expect(spec.description, contains('estimates unless a source'));
  });

  for (final loc in ['de', 'ar', 'bn', 'ru', 'th']) {
    testWidgets('fits 320 points at 200 % text ($loc)', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      phoneSurface(tester, width: 320);
      await tester.pumpWidget(
        localized(locale: Locale(loc), const FamilyScreen()),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await reach(tester, const Key('family-fares'));
      expect(tester.takeException(), isNull);
    });
  }
}
