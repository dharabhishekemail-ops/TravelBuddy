/// Where the traveler is, for Lina and on screen (Abhishek, 30-Dec-2026:
/// "point me to the nearest kiosk, I am standing in Dum Dum metro station").
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:geocoding/geocoding.dart' as geo;
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/theme/tb_layout.dart';

import '../helpers.dart';

class FakeLocator implements Locator {
  FakeLocator(this.answer);
  Object answer;
  int asked = 0;
  final opened = <HereProblem>[];
  @override
  Future<Here> locate(Locale locale) async {
    asked++;
    if (answer case final HereUnavailable e) throw e;
    return answer as Here;
  }

  @override
  Future<void> openSettings(HereProblem problem) async => opened.add(problem);
}

final dumDum = Here(
  latitude: 22.62094,
  longitude: 88.39321,
  accuracyMeters: 18.4,
  at: DateTime.utc(2027, 2, 12, 9, 30),
  place: 'Dum Dum, Kolkata, West Bengal, India',
);

void main() {
  setUp(useDiskRegistry);
  tearDown(() {
    hereState
      ..here = null
      ..problem = null
      ..typed = null
      ..finding = false;
    locator = PhoneLocator();
    openHereLink = (uri) async => true;
  });

  Future<ActionRegistry> show(WidgetTester tester) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    return ActionScope.of(tester.element(find.byType(HomeShell)));
  }

  testWidgets('Lina asks where the traveler is: the place, ~100 m, on screen', (
    tester,
  ) async {
    locator = FakeLocator(dumDum);
    final actions = await show(tester);
    final o = await actions.invoke(
      'location.here',
      const {},
      origin: ActionOrigin.model,
    );
    await tester.pumpAndSettle();
    final facts = (o as ActionDone).facts;
    expect(facts['known'], isTrue);
    expect(facts['place'], 'Dum Dum, Kolkata, West Bengal, India');
    expect(facts['latitude'], 22.621);
    expect(facts['longitude'], 88.393);
    expect(facts['accuracyMeters'], 18);
    expect(find.byType(HereScreen).hitTestable(), findsOne);
    expect(
      tester.widget<FitWordsText>(find.byKey(const Key('here-place'))).text,
      'Dum Dum, Kolkata, West Bengal, India',
    );
    expect(find.textContaining('Within about 18 m'), findsOne);
    final opened = <Uri>[];
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
    final shared = <String>[];
    shareHere = (t) async => shared.add(t);
    await tester.tap(find.byKey(const Key('here-maps')));
    expect(opened.single.queryParameters['query'], '22.621,88.393');
    await tester.tap(find.byKey(const Key('here-share')));
    expect(shared.single, startsWith('Dum Dum, Kolkata'));
    expect(shared.single, contains('google.com/maps'));
  });

  testWidgets('location off or refused: Lina is told to ask; the screen says '
      'why and opens the right settings', (tester) async {
    final fake = FakeLocator(const HereUnavailable(HereProblem.denied));
    locator = fake;
    final actions = await show(tester);
    final o = await actions.invoke(
      'location.here',
      const {},
      origin: ActionOrigin.model,
    );
    await tester.pumpAndSettle();
    final facts = (o as ActionDone).facts;
    expect(facts['known'], isFalse);
    expect('${facts['reason']}', contains('ask where they are'));
    expect(find.byKey(const Key('here-problem')), findsOne);
    expect(find.textContaining('may not use your location'), findsOne);
    await tester.tap(find.byKey(const Key('here-settings')));
    expect(fake.opened, [HereProblem.denied]);

    // Turned off: a different message; then found on "Find me again".
    fake.answer = const HereUnavailable(HereProblem.off);
    await tester.tap(find.byKey(const Key('here-update')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Location is off'), findsOne);
    fake.answer = const HereUnavailable(HereProblem.failed);
    await tester.tap(find.byKey(const Key('here-update')));
    await tester.pumpAndSettle();
    expect(find.textContaining('could not be found'), findsOne);
    expect(find.byKey(const Key('here-settings')), findsNothing);
    fake.answer = dumDum;
    await tester.tap(find.byKey(const Key('here-update')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('here-place')), findsOne);
  });

  testWidgets('refused: asked once, then the traveler types the place; Lina '
      'uses it, the map searches it, Find me again asks the phone', (
    tester,
  ) async {
    final fake = FakeLocator(const HereUnavailable(HereProblem.denied));
    locator = fake;
    final opened = <Uri>[];
    openHereLink = (uri) async {
      opened.add(uri);
      return true;
    };
    final actions = await show(tester);
    expect(fake.asked, 0, reason: 'nothing asked when the app opens');
    await actions.invoke('location.here', const {}, origin: ActionOrigin.model);
    await tester.pumpAndSettle();
    expect(fake.asked, 1, reason: 'the screen does not ask a second time');

    await tester.enterText(find.byKey(const Key('here-type')), '  ');
    await tester.tap(find.byKey(const Key('here-type-use')));
    await tester.pumpAndSettle();
    expect(hereState.typed, isNull, reason: 'blank is not a place');
    await tester.enterText(
      find.byKey(const Key('here-type')),
      'Dum Dum metro station, Kolkata',
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('here-typed-note')), findsOne);

    final o = await actions.invoke(
      'location.here',
      const {},
      origin: ActionOrigin.model,
    );
    await tester.pumpAndSettle();
    final facts = (o as ActionDone).facts;
    expect(facts['known'], isTrue);
    expect(facts['place'], 'Dum Dum metro station, Kolkata');
    expect(facts.containsKey('latitude'), isFalse, reason: 'no position');
    expect(fake.asked, 1, reason: 'a typed place is not asked over');

    await tester.tap(find.byKey(const Key('here-maps')));
    expect(
      opened.single.queryParameters['query'],
      'Dum Dum metro station, Kolkata',
    );

    // Change it: back to the field, with the place to edit.
    await tester.tap(find.byKey(const Key('here-type-again')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('here-type')))
          .controller!
          .text,
      'Dum Dum metro station, Kolkata',
    );
    await tester.tap(find.byKey(const Key('here-type-use')));
    await tester.pumpAndSettle();

    // Allowed in Settings since: Find me again asks the phone.
    fake.answer = dumDum;
    await tester.tap(find.byKey(const Key('here-update')));
    await tester.pumpAndSettle();
    expect(fake.asked, 2);
    expect(hereState.typed, isNull);
    expect(find.text('Dum Dum, Kolkata, West Bengal, India'), findsOne);
  });

  testWidgets('Help: "Where you are" finds the place when opened', (
    tester,
  ) async {
    final fake = FakeLocator(dumDum);
    locator = fake;
    await show(tester);
    await tester.tap(find.byKey(const Key('tab-help')));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('help-here'));
    await tester.pumpAndSettle();
    expect(fake.asked, 1);
    expect(find.byKey(const Key('here-place')), findsOne);
  });

  test('a place name: most specific first, no repeats, no bare numbers', () {
    expect(placeName(null), isNull);
    expect(
      placeName(
        geo.Placemark(
          name: '12',
          subLocality: 'Dum Dum',
          locality: 'Kolkata',
          administrativeArea: 'West Bengal',
          country: 'India',
        ),
      ),
      'Dum Dum, Kolkata, West Bengal, India',
    );
    expect(
      placeName(
        geo.Placemark(name: 'Tokyo', locality: 'Tokyo', country: 'Japan'),
      ),
      'Tokyo, Japan',
    );
    expect(placeName(geo.Placemark()), isNull);
    expect(dumDum.mapsLink.host, 'www.google.com');
  });
}
