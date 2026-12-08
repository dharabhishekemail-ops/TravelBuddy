import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

Future<TripBook> freshBook([Map<String, Object> prefs = const {}]) {
  SharedPreferences.setMockInitialValues(prefs);
  return TripBook.load();
}

void main() {
  group('CalendarDate', () {
    test('round-trips and rejects impossible days', () {
      expect(CalendarDate.parse('2027-01-10').toString(), '2027-01-10');
      expect(() => CalendarDate.parse('2027-02-30'), throwsFormatException);
      expect(() => CalendarDate.parse('10/01/2027'), throwsFormatException);
      expect(CalendarDate.parse('2028-02-29').day, 29);
    });

    test('a picked day keeps its calendar date whatever the zone (MED-02)', () {
      final late = DateTime(2027, 1, 10, 23, 59);
      expect(CalendarDate.fromDateTime(late).toString(), '2027-01-10');
    });
  });

  group('TripBook', () {
    test(
      'UC-01: a usable trip needs only a destination; no location used',
      () async {
        final book = await freshBook();
        expect(book.trips, isEmpty);
        final trip = await book.createTrip(
          title: 'Japan',
          destination: 'JP',
          place: ' Asakusa ',
        );
        expect(trip.place, 'Asakusa');
        expect(trip.hasDates, isFalse);
        expect(book.active?.id, trip.id);
        expect(book.self, isNotNull);
        expect(trip.travelerIds, [book.self!.id]);
      },
    );

    test(
      'ACC-04: trips, travelers and the active trip survive a restart',
      () async {
        final book = await freshBook();
        final mum = await book.addTraveler(
          name: 'Asha',
          label: 'Mum',
          stepFree: true,
        );
        final t = await book.createTrip(
          title: 'Kyoto',
          destination: 'JP',
          start: CalendarDate.parse('2027-04-01'),
          end: CalendarDate.parse('2027-04-10'),
          travelerIds: [mum.id],
          replyLanguage: 'bn',
          localLanguage: 'ja',
        );
        final reloaded = await TripBook.load();
        final r = reloaded.trip(t.id)!;
        expect(reloaded.active?.id, t.id);
        expect(r.start.toString(), '2027-04-01');
        expect(r.replyLanguage, 'bn');
        expect(r.localLanguage, 'ja');
        expect(reloaded.traveler(mum.id)!.label, 'Mum');
        expect(reloaded.traveler(mum.id)!.stepFree, isTrue);
      },
    );

    test('ACC-05: same-name travelers must differ by label', () async {
      final book = await freshBook();
      await book.addTraveler(name: 'Maya');
      expect(
        () => book.addTraveler(name: ' maya '),
        throwsA(isA<DuplicateTravelerException>()),
      );
      final second = await book.addTraveler(name: 'Maya', label: 'cousin');
      expect(second.label, 'cousin');
      expect(() => book.addTraveler(name: '  '), throwsArgumentError);
    });

    test(
      'ACC-05: similar trips get distinct titles and overlaps are reported',
      () async {
        final book = await freshBook();
        final a = await book.createTrip(
          title: 'Japan',
          destination: 'JP',
          start: CalendarDate.parse('2027-04-01'),
          end: CalendarDate.parse('2027-04-10'),
        );
        final b = await book.createTrip(
          title: 'japan',
          destination: 'JP',
          start: CalendarDate.parse('2027-04-10'),
          end: CalendarDate.parse('2027-04-12'),
        );
        expect(b.title, 'japan (2)');
        expect(book.overlapping(b).map((t) => t.id), [a.id]);
        final c = await book.createTrip(
          title: 'Japan',
          destination: 'JP',
          start: CalendarDate.parse('2027-05-01'),
          end: CalendarDate.parse('2027-05-02'),
        );
        expect(c.title, 'Japan (3)');
        expect(book.overlapping(c), isEmpty);
      },
    );

    test(
      'the active trip is chosen explicitly and cleared on delete',
      () async {
        final book = await freshBook();
        final a = await book.createTrip(title: 'A', destination: 'JP');
        final b = await book.createTrip(title: 'B', destination: 'IS');
        expect(book.active?.id, b.id);
        await book.setActive(a.id);
        expect(book.active?.id, a.id);
        await book.deleteTrip(a.id);
        expect(book.active, isNull);
        expect(book.trips.single.id, b.id);
        expect(() => book.setActive('nope'), throwsArgumentError);
      },
    );

    test('invalid trips are refused', () async {
      final book = await freshBook();
      expect(
        () => book.createTrip(
          title: 'X',
          destination: 'JP',
          start: CalendarDate.parse('2027-04-10'),
          end: CalendarDate.parse('2027-04-01'),
        ),
        throwsArgumentError,
      );
      expect(
        () => book.createTrip(
          title: 'X',
          destination: 'JP',
          start: CalendarDate.parse('2027-04-10'),
        ),
        throwsArgumentError,
      );
      expect(
        () => book.createTrip(title: 'X', destination: 'Japan'),
        throwsArgumentError,
      );
    });

    test(
      'updates keep the id, bump the revision and keep titles unique',
      () async {
        final book = await freshBook();
        final a = await book.createTrip(title: 'A', destination: 'JP');
        await book.createTrip(title: 'B', destination: 'JP');
        final renamed = await book.updateTrip(
          a.copyWith(title: 'B', place: () => 'Asakusa'),
        );
        expect(renamed.id, a.id);
        expect(renamed.title, 'B (2)');
        expect(renamed.revision, a.revision + 1);
        expect(renamed.place, 'Asakusa');
      },
    );

    test('unreadable stored data is set aside, not lost (ACC-04)', () async {
      final book = await freshBook({TripBook.storeKey: '{not json'});
      expect(book.trips, isEmpty);
      expect(book.recoveredFromCorruption, isTrue);
      final prefs = await SharedPreferences.getInstance();
      final backups = prefs.getKeys().where(
        (k) => k.startsWith('${TripBook.corruptKey}.'),
      );
      expect(backups, hasLength(1));
      expect(prefs.getString(backups.single), '{not json');
    });
  });
}
