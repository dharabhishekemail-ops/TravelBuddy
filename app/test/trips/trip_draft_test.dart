/// ACC-04: a new trip half typed when the phone closes the app is kept, and
/// only then: saved or left on purpose, nothing stays behind.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/trips/trip_editor.dart';

import '../helpers.dart';

void main() {
  setUp(useDiskRegistry);

  Future<TripBook> start(
    WidgetTester tester, [
    Map<String, Object> prefs = const {},
  ]) async {
    phoneSurface(tester);
    final settings = await freshSettings(prefs);
    final book = await currentBook();
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: book,
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    return book;
  }

  Future<void> openNew(WidgetTester tester) async {
    await tester.tap(find.byKey(const Key('tab-trip')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('trip-new')).first);
    await tester.pumpAndSettle();
  }

  testWidgets('typing keeps a draft; back on purpose drops it', (tester) async {
    final book = await start(tester);
    await openNew(tester);
    expect(book.draft, isNull, reason: 'nothing entered, nothing kept');
    await tester.enterText(find.byKey(const Key('trip-place')), 'Kyoto');
    await tester.pumpAndSettle();
    expect(book.draft?['place'], 'Kyoto');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(book.draft, isNull);
  });

  testWidgets('a draft reopens the editor at start; Start over empties it', (
    tester,
  ) async {
    final book = await start(tester, {
      TripBook.draftKey:
          '{"destination":"JP","place":"Kyoto","start":"2027-04-12",'
          '"end":"2027-04-18","travelerIds":["gone"],"replyLanguage":null,'
          '"localLanguage":"ja"}',
    });
    expect(find.byType(TripEditorScreen), findsOneWidget);
    expect(find.byKey(const Key('trip-draft-notice')), findsOneWidget);
    expect(find.text('Kyoto'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('trip-draft-start-over')));
    await tester.tap(find.byKey(const Key('trip-draft-start-over')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('trip-draft-notice')), findsNothing);
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('trip-place')))
          .controller!
          .text,
      isEmpty,
    );
    expect(book.draft, isNull);
  });

  testWidgets('an unreadable draft is not offered', (tester) async {
    final book = await start(tester, {TripBook.draftKey: '{not json'});
    expect(find.byType(TripEditorScreen), findsNothing);
    expect(book.draft, isNull);
  });

  testWidgets('editing a saved trip keeps no draft; saving a new one clears '
      'it; delete everything clears it', (tester) async {
    final book = await start(tester);
    final trip = await book.createTrip(title: 'Rome', destination: 'IT');
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await currentSettings(),
        book: book,
        medication: await currentMedication(),
        home: TripEditorScreen(tripId: trip.id),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('trip-place')), 'Trastevere');
    await tester.pumpAndSettle();
    expect(book.draft, isNull);

    await book.saveDraft({'place': 'x'});
    await book.eraseAll();
    expect(book.draft, isNull);
  });
}
