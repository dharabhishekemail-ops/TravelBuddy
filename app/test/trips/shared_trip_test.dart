// GRP-01: a trip shared across phones.  Two phones, each with its own
// storage, against a stand-in server with the real server's rules.
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/shared_trip.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import 'fake_group_server.dart';

/// One phone: its own stored preferences, loaded when it is in use.
class Phone {
  Phone(this.server);
  final FakeGroupServer server;
  Map<String, Object> prefs = {TripBook.welcomeKey: true};

  Future<T> use<T>(
    Future<T> Function(TripBook book, GroupBook groups, GroupSync sync) body,
  ) async {
    SharedPreferences.setMockInitialValues(prefs);
    final book = await TripBook.load();
    final groups = await GroupBook.load();
    final sync = GroupSync(book: book, groups: groups, worker: server.client());
    try {
      return await body(book, groups, sync);
    } finally {
      final p = await SharedPreferences.getInstance();
      prefs = {for (final k in p.getKeys()) k: p.get(k)!};
    }
  }
}

Future<String> kyoto(TripBook book) async {
  final t = await book.createTrip(
    title: 'Kyoto',
    destination: 'JP',
    start: const CalendarDate(2027, 4, 12),
    end: const CalendarDate(2027, 4, 18),
  );
  await book.updateTrip(
    book
        .trip(t.id)!
        .copyWith(
          costs: () => TripCosts(
            currency: 'JPY',
            expenses: [
              TripExpense(
                id: 'exp-taxi',
                title: 'Taxi',
                kind: ExpenseKind.transport,
                amount: 3000,
                currency: 'JPY',
                baseAmount: 3000,
                paidBy: book.self!.id,
                splitAmong: [book.self!.id],
                date: const CalendarDate(2027, 4, 12),
              ),
            ],
          ),
        ),
  );
  return t.id;
}

void main() {
  late FakeGroupServer server;
  late Phone nusrat;
  late Phone rita;

  setUp(() {
    server = FakeGroupServer();
    nusrat = Phone(server);
    rita = Phone(server);
  });

  /// Nusrat shares Kyoto; Rita joins.  Returns both trips' ids.
  Future<(String, String)> sharedKyoto() async {
    final invite = await nusrat.use((book, groups, sync) async {
      final id = await kyoto(book);
      final link = await sync.share(id, 'Nusrat');
      return (id, link.invite!);
    });
    final ritaTrip = await rita.use((book, groups, sync) async {
      final t = await sync.join(invite.$2, 'Rita');
      await sync.sync(t.id);
      return t.id;
    });
    return (invite.$1, ritaTrip);
  }

  test('shared by invitation: the joiner has the trip, its costs and its '
      'travellers, and is on it', () async {
    final (_, rt) = await sharedKyoto();
    await rita.use((book, groups, sync) async {
      final t = book.trip(rt)!;
      expect(t.title, 'Kyoto');
      expect(t.destination, 'JP');
      expect(t.start, const CalendarDate(2027, 4, 12));
      expect(t.costs!.expenses.single.title, 'Taxi');
      final names = [for (final id in t.travelerIds) book.traveler(id)!];
      expect(names.map((x) => x.isSelf ? 'me' : x.name), ['Nusrat', 'me']);
      // The expense's payer is Nusrat on this phone too: same ids.
      expect(book.traveler(t.costs!.expenses.single.paidBy)!.name, 'Nusrat');
      expect(book.active!.id, rt);
      expect(groups.link(rt)!.members.map((m) => m.name), ['Nusrat', 'Rita']);
      expect(sync.pending(rt), 0);
    });
    // Rita is on Nusrat's trip once Nusrat syncs.
    await nusrat.use((book, groups, sync) async {
      final id = book.trips.single.id;
      await sync.sync(id);
      final names = [
        for (final tid in book.trip(id)!.travelerIds)
          book.traveler(tid)!.isSelf ? 'me' : book.traveler(tid)!.name,
      ];
      expect(names, ['me', 'Rita']);
    });
  });

  test('a change on one phone reaches the other, with who made it', () async {
    final (nt, rt) = await sharedKyoto();
    await rita.use((book, groups, sync) async {
      final t = book.trip(rt)!;
      await book.updateTrip(t.copyWith(place: () => 'Gion'));
      expect(sync.pending(rt), 1);
      final r = await sync.sync(rt);
      expect(r.sent, 1);
      expect(sync.pending(rt), 0);
    });
    await nusrat.use((book, groups, sync) async {
      final r = await sync.sync(nt);
      // The place, and Rita herself (not synced here since she joined).
      expect(r.received, 2);
      expect(book.trip(nt)!.place, 'Gion');
      final l = groups.link(nt)!;
      expect(l.nameOf(l.synced['trip']!.by), 'Rita');
    });
  });

  test('both change the dates: the second phone gets a conflict, not an '
      'overwrite, and chooses', () async {
    final (nt, rt) = await sharedKyoto();
    await nusrat.use((book, groups, sync) async {
      await book.updateTrip(
        book
            .trip(nt)!
            .copyWith(
              start: () => const CalendarDate(2027, 4, 13),
              end: () => const CalendarDate(2027, 4, 19),
            ),
      );
      await sync.sync(nt);
    });
    await rita.use((book, groups, sync) async {
      await book.updateTrip(
        book.trip(rt)!.copyWith(start: () => const CalendarDate(2027, 4, 11)),
      );
      final r = await sync.sync(rt);
      expect(r.conflicts, 1);
      // Rita's own edit stays on her phone until she chooses.
      expect(book.trip(rt)!.start, const CalendarDate(2027, 4, 11));
      final c = groups.link(rt)!.conflicts['trip']!;
      expect(c.theirs!['start'], '2027-04-13');
      expect(c.mine!['start'], '2027-04-11');
      expect(groups.link(rt)!.nameOf(c.by), 'Nusrat');
      // Not sent again while it waits for her choice.
      expect(sync.pending(rt), 0);
      await sync.resolve(rt, 'trip', keepMine: false);
      expect(book.trip(rt)!.start, const CalendarDate(2027, 4, 13));
      expect(book.trip(rt)!.end, const CalendarDate(2027, 4, 19));
      expect(groups.link(rt)!.conflicts, isEmpty);
      expect(sync.pending(rt), 0);
    });
  });

  test(
    'keep mine: sent on their version, and it reaches the other phone',
    () async {
      final (nt, rt) = await sharedKyoto();
      await nusrat.use((book, groups, sync) async {
        await book.updateTrip(book.trip(nt)!.copyWith(title: 'Kyoto trip'));
        await sync.sync(nt);
      });
      await rita.use((book, groups, sync) async {
        await book.updateTrip(book.trip(rt)!.copyWith(title: 'Kyoto & Nara'));
        await sync.sync(rt);
        await sync.resolve(rt, 'trip', keepMine: true);
        expect(book.trip(rt)!.title, 'Kyoto & Nara');
        expect(sync.pending(rt), 0);
      });
      await nusrat.use((book, groups, sync) async {
        await sync.sync(nt);
        expect(book.trip(nt)!.title, 'Kyoto & Nara');
      });
    },
  );

  test('offline: edits wait on the phone and go when it is back', () async {
    final (nt, rt) = await sharedKyoto();
    server.offline = true;
    await rita.use((book, groups, sync) async {
      final t = book.trip(rt)!;
      await book.updateTrip(
        t.copyWith(
          costs: () => TripCosts(
            currency: 'JPY',
            expenses: [
              ...t.costs!.expenses,
              TripExpense(
                id: 'exp-dinner',
                title: 'Dinner',
                kind: ExpenseKind.food,
                amount: 9000,
                currency: 'JPY',
                baseAmount: 9000,
                paidBy: book.self!.id,
                splitAmong: t.travelerIds,
                date: const CalendarDate(2027, 4, 13),
              ),
            ],
          ),
        ),
      );
      await expectLater(
        sync.sync(rt),
        throwsA(
          isA<GroupRefused>().having(
            (e) => e.trouble,
            'trouble',
            GroupTrouble.offline,
          ),
        ),
      );
      expect(sync.pending(rt), 1);
    });
    server.offline = false;
    await rita.use((book, groups, sync) async {
      // Still waiting after the phone was closed and opened again.
      expect(sync.pending(rt), 1);
      await sync.sync(rt);
      expect(sync.pending(rt), 0);
    });
    await nusrat.use((book, groups, sync) async {
      await sync.sync(nt);
      final e = book.trip(nt)!.costs!.expenses;
      expect(e.map((x) => x.title), ['Taxi', 'Dinner']);
      expect(book.traveler(e.last.paidBy)!.name, 'Rita');
    });
  });

  test('an expense deleted on one phone is deleted on the other', () async {
    final (nt, rt) = await sharedKyoto();
    await nusrat.use((book, groups, sync) async {
      final t = book.trip(nt)!;
      await book.updateTrip(
        t.copyWith(
          costs: () => TripCosts(currency: 'JPY', expenses: const []),
        ),
      );
      await sync.sync(nt);
    });
    await rita.use((book, groups, sync) async {
      await sync.sync(rt);
      expect(book.trip(rt)!.costs!.expenses, isEmpty);
    });
  });

  test('leaving ends access: the trip stays on the phone, the others see '
      'who left', () async {
    final (nt, rt) = await sharedKyoto();
    await rita.use((book, groups, sync) async {
      await sync.leave(rt);
      expect(groups.link(rt), isNull);
      expect(book.trip(rt), isNotNull, reason: 'her copy stays');
    });
    await nusrat.use((book, groups, sync) async {
      await sync.sync(nt);
      final l = groups.link(nt)!;
      expect(l.members.map((m) => m.name), ['Nusrat']);
      expect(l.left.map((m) => m.name), ['Rita']);
    });
  });

  test('removed or expired on the server: the phone says so and keeps its '
      'copy', () async {
    final (nt, _) = await sharedKyoto();
    server.groups.clear();
    await nusrat.use((book, groups, sync) async {
      await expectLater(sync.sync(nt), throwsA(isA<GroupRefused>()));
      expect(groups.link(nt)!.gone, isTrue);
      expect(book.trip(nt), isNotNull);
      // Nothing more is tried for it.
      final before = server.calls.length;
      await sync.syncAll();
      expect(server.calls.length, before);
    });
  });

  test(
    'an invitation: wrong or old ones are refused; a new one replaces it',
    () async {
      final invite = await nusrat.use((book, groups, sync) async {
        final id = await kyoto(book);
        return (id, (await sync.share(id, 'Nusrat')).invite!);
      });
      await rita.use((book, groups, sync) async {
        await expectLater(
          sync.join('TB1-nope', 'Rita'),
          throwsA(
            isA<GroupRefused>().having(
              (e) => e.trouble,
              'trouble',
              GroupTrouble.invite,
            ),
          ),
        );
        expect(book.trips, isEmpty, reason: 'nothing half made');
      });
      final fresh = await nusrat.use(
        (book, groups, sync) async => (await sync.newInvite(invite.$1)).invite!,
      );
      expect(fresh, isNot(invite.$2));
      await rita.use((book, groups, sync) async {
        await expectLater(
          sync.join(invite.$2, 'Rita'),
          throwsA(isA<GroupRefused>()),
        );
        expect((await sync.join(fresh, 'Rita')).title, 'Kyoto');
      });
      server.now += 8 * 86400000;
      final third = Phone(server);
      await third.use((book, groups, sync) async {
        await expectLater(
          sync.join(fresh, 'Ana'),
          throwsA(isA<GroupRefused>()),
        );
      });
    },
  );

  test(
    'switched off on the server: no new share; members still sync',
    () async {
      final (nt, _) = await sharedKyoto();
      server.enabled = false;
      await nusrat.use((book, groups, sync) async {
        final other = await book.createTrip(title: 'Rome', destination: 'IT');
        await expectLater(
          sync.share(other.id, 'Nusrat'),
          throwsA(
            isA<GroupRefused>().having(
              (e) => e.trouble,
              'trouble',
              GroupTrouble.off,
            ),
          ),
        );
        await sync.sync(nt);
      });
    },
  );

  test('a shared trip deleted on the phone leaves the group', () async {
    final (nt, _) = await sharedKyoto();
    await nusrat.use((book, groups, sync) async {
      await book.deleteTrip(nt);
      await sync.sync(nt);
      expect(groups.link(nt), isNull);
    });
    expect(server.groups.values.single.members.length, 1);
  });

  test(
    'items: only the shared parts; unreadable data keeps the phone\'s',
    () async {
      await nusrat.use((book, groups, sync) async {
        final id = await kyoto(book);
        final items = tripItems(book.trip(id)!, book, selfName: 'Nusrat');
        expect(items.keys.toSet(), {
          'trip',
          'costs',
          'expense:exp-taxi',
          'traveler:${book.self!.id}',
        });
        expect(items['traveler:${book.self!.id}'], {'name': 'Nusrat'});
        final broken = {
          ...items,
          'expense:exp-taxi': <String, Object?>{'title': 'x'},
          'trip': {...items['trip']!, 'start': 'not a date'},
        };
        final t = tripFromItems(book.trip(id)!, broken, book);
        expect(t.costs!.expenses.single.amount, 3000);
        expect(t.start, isNull, reason: 'dates come as a pair or not at all');
        expect(sameItem({'a': 1, 'b': 2}, {'b': 2, 'a': 1}), isTrue);
      });
    },
  );
}
