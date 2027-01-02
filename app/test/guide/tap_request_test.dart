/// DAT-04: every action Lina may prepare is named in plain words on its
/// card, with what it acts on; the card fits a small phone at large text.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/guide/tap_request.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

ActionNeedsTap req(String name, [Map<String, Object?> args = const {}]) =>
    ActionNeedsTap(
      name,
      args,
      Confirmation(id: 'c', fingerprint: 'f', expiresAt: DateTime.utc(2030)),
    );

void main() {
  setUp(useDiskRegistry);

  testWidgets('each action Lina can ask for has its own words', (tester) async {
    await freshSettings();
    final book = await currentBook();
    final trip = await book.createTrip(title: 'Rome', destination: 'IT');
    final cases = {
      'guide.remember': (
        req('guide.remember', {'text': "I'm allergic to nuts"}),
        ['Remember this', "I'm allergic to nuts"],
      ),
      'guide.forgetAll': (
        req('guide.forgetAll'),
        ['Forget everything remembered'],
      ),
      'trip.addTraveler': (
        req('trip.addTraveler', {'name': 'Asha'}),
        ['Add a traveler to the trip', 'Asha'],
      ),
      'trip.delete': (
        req('trip.delete', {'tripId': trip.id}),
        ['Delete this trip', 'Rome'],
      ),
      'wallet.save': (
        req('wallet.save', {
          'title': 'Shinkansen Nozomi 21',
          'holder': 'Abhi',
          'validFrom': '2027-04-15',
          'validUntil': '2027-04-15',
        }),
        ['Save to the Wallet', 'Shinkansen Nozomi 21', 'Abhi', 'Apr 15, 2027'],
      ),
      'wallet.save span': (
        req('wallet.save', {
          'title': 'JR Pass',
          'validFrom': '2027-04-10',
          'validUntil': '2027-04-17',
        }),
        ['Save to the Wallet', 'JR Pass', 'Apr 10, 2027 – Apr 17, 2027'],
      ),
      'wallet.save from a photo': (
        req('wallet.save', {
          'kind': 'ticket',
          'title': 'Nozomi 21, Tokyo to Kyoto',
          'validFrom': '2027-04-15',
          'notes': 'Car 7, seat 12A',
          'useShownPhoto': true,
        }),
        [
          'Save to the Wallet',
          'Nozomi 21, Tokyo to Kyoto',
          'Car 7, seat 12A',
          'The photo you showed is kept as the original.',
        ],
      ),
      'wallet.markUsed': (
        req('wallet.markUsed', {'itemId': 'x', 'used': true}),
        ['Mark as used'],
      ),
      'wallet.markUsed off': (
        req('wallet.markUsed', {'itemId': 'x', 'used': false}),
        ['Mark as not used'],
      ),
      'wallet.delete': (
        req('wallet.delete', {'itemId': 'x'}),
        ['Delete from the Wallet'],
      ),
      'childCard.save': (
        req('childCard.save', {'name': 'Arjun'}),
        ['Save the child card', 'Arjun'],
      ),
      'childCard.delete': (
        req('childCard.delete', {'cardId': 'x'}),
        ['Delete the child card'],
      ),
      'medicine.confirm': (
        req('medicine.confirm', {'planId': 'x'}),
        ['Confirm the medicine and turn on its reminders'],
      ),
      'medicine.delete': (
        req('medicine.delete', {'planId': 'x'}),
        ['Delete the medicine and its history'],
      ),
      'medicine.dose': (req('medicine.dose'), ['Record the dose']),
      'medicine.showNames': (
        req('medicine.showNames'),
        ['Change how reminders show medicine names'],
      ),
      'settings.language': (
        req('settings.language', {'tag': 'ja'}),
        ['Change a setting', 'App language', '日本語'],
      ),
      'settings.language system': (
        req('settings.language', {'tag': 'system'}),
        ['Change a setting', 'Same as the phone'],
      ),
      'settings.theme': (
        req('settings.theme', {'mode': 'dark'}),
        ['Change a setting', 'Appearance', 'Dark'],
      ),
      'settings.theme system': (
        req('settings.theme', {'mode': 'system'}),
        ['Appearance', 'Same as the phone'],
      ),
      'settings.textSize': (
        req('settings.textSize', {'scale': 1.5}),
        ['Change a setting', 'Text size', '150 %'],
      ),
      'settings.reduceMotion': (
        req('settings.reduceMotion', {'on': true}),
        ['Change a setting', 'Reduce motion'],
      ),
      'privacy.deleteAll': (
        req('privacy.deleteAll'),
        ['Delete everything on this phone'],
      ),
      'wallet.discardSetAside': (
        req('wallet.discardSetAside'),
        ['Delete the copy kept after a recovery'],
      ),
      'something.else': (req('something.else'), ['Go ahead']),
    };
    for (final MapEntry(key: label, value: (r, expected)) in cases.entries) {
      await tester.pumpWidget(
        localized(
          TripScope(
            book: book,
            child: Scaffold(
              body: TapRequestCard(
                request: r,
                guideName: 'Lina',
                onConfirm: () {},
                onDecline: () {},
              ),
            ),
          ),
        ),
      );
      for (final e in expected) {
        expect(find.text(e), findsOneWidget, reason: '$label: "$e"');
      }
    }
  });

  testWidgets('a deleting request is marked as one; buttons answer', (
    tester,
  ) async {
    var confirmed = 0, declined = 0;
    await tester.pumpWidget(
      localized(
        Scaffold(
          body: TapRequestCard(
            request: req('privacy.deleteAll'),
            guideName: 'Lina',
            onConfirm: () => confirmed++,
            onDecline: () => declined++,
          ),
        ),
      ),
    );
    final button = tester.widget<FilledButton>(
      find.byKey(const Key('tap-confirm')),
    );
    final context = tester.element(find.byType(TapRequestCard));
    expect(
      button.style?.backgroundColor?.resolve({}),
      Theme.of(context).colorScheme.error,
    );
    await tester.tap(find.byKey(const Key('tap-confirm')));
    await tester.tap(find.byKey(const Key('tap-decline')));
    expect((confirmed, declined), (1, 1));
  });

  testWidgets('the ticket date is written in every app language', (
    tester,
  ) async {
    for (final u in kUiLocales) {
      await tester.pumpWidget(
        localized(
          locale: u.locale,
          Scaffold(
            body: TapRequestCard(
              request: req('wallet.save', {
                'title': 'T',
                'validFrom': '2027-04-15',
              }),
              guideName: 'Lina',
              onConfirm: () {},
              onDecline: () {},
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull, reason: u.tag);
      expect(find.text('2027-04-15'), findsNothing, reason: u.tag);
    }
  });

  for (final loc in ['de', 'ar', 'ru']) {
    testWidgets('fits 320 points at 200 % text ($loc)', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      phoneSurface(tester, width: 320);
      await tester.pumpWidget(
        localized(
          locale: Locale(loc),
          Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: TapRequestCard(
                request: req('medicine.showNames'),
                guideName: 'Lina',
                onConfirm: () {},
                onDecline: () {},
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
