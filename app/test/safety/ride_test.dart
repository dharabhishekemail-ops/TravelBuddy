/// WSF-02 ride records: kept on the phone for 30 days, shared only by the
/// traveler through their own messaging app, saved and deleted through the
/// shared actions (HUM-03).
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/safety/ride_book.dart';
import 'package:travelbuddy/safety/ride_screens.dart';

import '../helpers.dart';

class MemoryPhotos implements PhotoStore {
  final List<String> removed = [];
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => '/nowhere/$name';
  @override
  Future<String> keep(String sourcePath, String recordId) async =>
      sourcePath.contains('licence') ? '$recordId-id.jpg' : '$recordId.jpg';
  @override
  Future<void> remove(String name) async => removed.add(name);
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

final now = DateTime.utc(2027, 4, 15, 21, 30);

void main() {
  group('records', () {
    test('round trip; a record without a plate is refused', () {
      final r = RideRecord(
        id: 'ride-1',
        plate: 'KA01AB1234',
        at: now,
        car: 'White Toyota',
        photo: 'a.jpg',
      );
      final back = RideRecord.fromJson(
        (jsonDecode(jsonEncode(r.toJson())) as Map).cast<String, Object?>(),
      );
      expect(back.toJson(), r.toJson());
      expect(
        () => RideRecord.fromJson({...r.toJson(), 'plate': ' '}),
        throwsFormatException,
      );
    });

    test('rides older than 30 days are deleted at start, photos too', () async {
      RideRecord ride(String id, int daysAgo) => RideRecord(
        id: id,
        plate: 'P$id',
        at: now.subtract(Duration(days: daysAgo)),
        photo: '$id.jpg',
      );
      SharedPreferences.setMockInitialValues({
        RideBook.storeKey: jsonEncode({
          'version': 1,
          'rides': [ride('old', 31).toJson(), ride('new', 29).toJson()],
        }),
      });
      final photos = MemoryPhotos();
      final book = await RideBook.load(photos: photos, now: () => now);
      expect(book.rides.map((r) => r.id), ['new']);
      expect(photos.removed, contains('old.jpg'));
      final again = await RideBook.load(photos: MemoryPhotos(), now: () => now);
      expect(again.rides.map((r) => r.id), ['new'], reason: 'stored so');
    });
  });

  test('deleting a ride removes both its photos; replacing one removes only '
      'that one', () async {
    SharedPreferences.setMockInitialValues({});
    final photos = MemoryPhotos();
    final book = await RideBook.load(photos: photos, now: () => now);
    final r = RideRecord(
      id: 'r1',
      plate: 'X1',
      at: now,
      photo: 'r1-car.jpg',
      idPhoto: 'r1-id.jpg',
    );
    await book.save(r);
    await book.save(
      RideRecord(
        id: 'r1',
        plate: 'X1',
        at: now,
        photo: 'r1-car.jpg',
        idPhoto: 'r1-id2.jpg',
      ),
    );
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(photos.removed, ['r1-id.jpg']);
    await book.delete('r1');
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(photos.removed, ['r1-id.jpg', 'r1-car.jpg', 'r1-id2.jpg']);
  });

  group('actions', () {
    Future<(RideBook, ActionRegistry)> world() async {
      SharedPreferences.setMockInitialValues({});
      final book = await RideBook.load(photos: MemoryPhotos());
      return (book, ActionRegistry()..registerAll(rideActions(book)));
    }

    test('save tidies the plate; an empty plate is refused; delete', () async {
      final (book, r) = await world();
      final res = await r.perform('ride.save', {
        'rideId': 'ride-1',
        'plate': ' ka01ab1234 ',
        'car': ' White Toyota ',
      });
      expect(res.show, const Presentation(AppScreen.ride, id: 'ride-1'));
      expect(book.ride('ride-1')!.plate, 'KA01AB1234');
      expect(book.ride('ride-1')!.car, 'White Toyota');
      expect(
        () => r.perform('ride.save', {'rideId': 'ride-2', 'plate': '  '}),
        throwsArgumentError,
      );
      final list = await r.perform('ride.list', const {});
      expect(
        (list.facts['rides']! as List).single,
        containsPair('plate', 'KA01AB1234'),
      );
      await r.perform('ride.delete', {'rideId': 'ride-1'});
      expect(book.rides, isEmpty);
    });

    test('Lina can only prepare a save or a delete', () async {
      final (book, r) = await world();
      final o = await r.invoke('ride.save', {
        'rideId': 'ride-1',
        'plate': 'X1',
      }, origin: ActionOrigin.model);
      expect(o, isA<ActionNeedsTap>());
      expect(book.rides, isEmpty);
    });
  });

  group('screens', () {
    late List<(String, List<String>)> shared;

    var nextPick = '/tmp/car.jpg';

    Future<RideBook> show(WidgetTester tester, {double width = 400}) async {
      nextPick = '/tmp/car.jpg';
      phoneSurface(tester, width: width, height: 1000);
      shared = [];
      final settings = await freshSettings();
      final rides = await RideBook.load(photos: MemoryPhotos());
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: await currentBook(),
          medication: await currentMedication(),
          rides: rides,
          home: RideListScreen(
            picker: (_) async => nextPick,
            sharer: (text, photos) async => shared.add((text, photos)),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return rides;
    }

    testWidgets('record a ride: photo, plate, car; then share and delete', (
      tester,
    ) async {
      final rides = await show(tester);
      expect(find.byKey(const Key('ride-empty')), findsOneWidget);
      expect(find.textContaining('30 days'), findsOneWidget);
      await tester.tap(find.byKey(const Key('ride-add')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('ride-save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter the number plate.'), findsOneWidget);
      await tester.tap(find.byKey(const Key('ride-photo-choose')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('ride-plate-field')),
        'ka01ab1234',
      );
      await tester.enterText(find.byKey(const Key('ride-car')), 'White Toyota');
      await tester.enterText(
        find.byKey(const Key('ride-place-field')),
        'Osaka Station, north exit',
      );
      nextPick = '/tmp/licence.jpg';
      await scrollAndTap(tester, const Key('ride-id-choose'));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('ride-save'));
      await tester.pumpAndSettle();
      final saved = rides.rides.single;
      expect(
        (saved.plate, saved.car, saved.photo),
        ('KA01AB1234', 'White Toyota', '${saved.id}.jpg'),
      );
      expect(saved.idPhoto, '${saved.id}-id.jpg');
      expect(saved.place, 'Osaka Station, north exit');
      expect(rides.photosOf(saved), ['${saved.id}.jpg', '${saved.id}-id.jpg']);
      expect(find.byKey(const Key('ride-place')), findsOneWidget);
      expect(find.byType(RideView), findsOneWidget);
      expect(find.text('KA01AB1234'), findsOneWidget);

      await scrollAndTap(tester, const Key('ride-share'));
      // Whether the photo files exist is asked of the real file system.
      for (var i = 0; i < 20 && shared.isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump();
      }
      await tester.pumpAndSettle();
      final (text, photos) = shared.single;
      expect(text, contains('number plate KA01AB1234.'));
      expect(text, contains('Car: White Toyota.'));
      expect(text, contains('Picked up at: Osaka Station, north exit'));
      expect(photos, isEmpty, reason: 'the stand-in photos have no file');

      await tester.tap(find.byKey(const Key('ride-delete')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('ride-confirm-delete')));
      await tester.pumpAndSettle();
      expect(rides.rides, isEmpty);
      // Both photos go with the record (PRV-02).
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      expect(find.byKey(const Key('ride-empty')), findsOneWidget);
    });

    testWidgets('a narrow phone at 2x text: nothing overflows', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await show(tester, width: 320);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byKey(const Key('ride-add')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
