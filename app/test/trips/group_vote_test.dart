// GRP-04: group decisions: two phones through the stand-in server, the page
// as a traveller uses it, and Lina, who reads the count and never makes it.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/group_vote.dart';
import 'package:travelbuddy/trips/group_vote_screen.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/shared_trip.dart';

import '../helpers.dart';
import 'fake_group_server.dart';

const dinner = [
  VoteOption(
    label: 'Izakaya Torikizoku',
    note: 'Open till 23:00 · 6 min walk',
    fails: [GroupNeed.stepFree],
  ),
  VoteOption(
    label: 'Ippudo Nishiki',
    note: 'Open till 22:00 · 4 min walk',
    fails: [GroupNeed.vegetarian],
  ),
  VoteOption(label: 'Shigetsu', note: 'Open till 21:00 · 12 min walk'),
];

void main() {
  setUp(useDiskRegistry);

  group('two phones', () {
    late FakeGroupServer server;
    late GroupVoteService mine;
    late String tripId;
    late Map<String, Object?> rita;
    late Map<String, Object?> arjun;

    DateTime now() =>
        DateTime.fromMillisecondsSinceEpoch(server.now, isUtc: true);

    setUp(() async {
      await freshSettings();
      final book = await currentBook();
      tripId = (await book.createTrip(
        title: 'Kyoto',
        destination: 'JP',
        start: const CalendarDate(2027, 4, 12),
        end: const CalendarDate(2027, 4, 18),
      )).id;
      server = FakeGroupServer();
      groupsOpen = true;
      groupSync = GroupSync(
        book: book,
        groups: await GroupBook.shared(),
        worker: server.client(),
      );
      mine = GroupVoteService(sync: groupSync!, now: now);
      final link = await groupSync!.share(tripId, 'Nusrat');
      Map<String, Object?> access(Map<String, Object?> j) => {
        'groupId': j['groupId'],
        'memberId': j['memberId'],
        'secret': j['secret'],
      };
      rita = access(
        await server.call('join', {'invite': link.invite, 'name': 'Rita'}),
      );
      arjun = access(
        await server.call('join', {'invite': link.invite, 'name': 'Arjun'}),
      );
      await groupSync!.sync(tripId);
    });

    test('votes are counted exactly; a declared need rules an option out, '
        'with whose need; a tie is a tie', () async {
      await server.call('vote', {
        ...rita,
        'op': 'needs',
        'needs': ['stepFree'],
      });
      var v = await mine.ask(
        tripId,
        'Dinner tonight?',
        dinner,
        open: const Duration(hours: 1),
      );
      final p = v.poll!;
      expect(p.question, 'Dinner tonight?');
      expect(p.closesAt, now().add(const Duration(hours: 1)));
      expect(p.options[0].isRuledOut, isTrue);
      expect(p.options[0].ruledOut.single.name, 'Rita');
      expect(p.options[0].ruledOut.single.need, GroupNeed.stepFree);
      expect(p.options[1].isRuledOut, isFalse);
      // A vote for an option ruled out is refused, and nothing changes.
      await expectLater(
        mine.cast(tripId, p.id, 0),
        throwsA(
          isA<GroupRefused>().having(
            (e) => e.trouble,
            'trouble',
            GroupTrouble.voteChanged,
          ),
        ),
      );
      await mine.cast(tripId, p.id, 1);
      await server.call('vote', {
        ...rita,
        'op': 'cast',
        'pollId': p.id,
        'option': 2,
      });
      await server.call('vote', {
        ...arjun,
        'op': 'cast',
        'pollId': p.id,
        'option': 1,
      });
      v = await mine.refresh(tripId);
      expect(v.poll!.winner, 1);
      expect(v.poll!.counted, 3);
      expect(v.poll!.waiting, isEmpty);
      expect(
        [for (final x in v.poll!.options[1].votes) x.name],
        ['Nusrat', 'Arjun'],
      );
      expect(v.poll!.choiceOf(mine.me(tripId)!), 1);
      // I take my vote back: level, and I am waiting again.
      v = await mine.cast(tripId, p.id, null);
      expect(v.poll!.winner, isNull);
      expect(v.poll!.tied, [1, 2]);
      expect([for (final w in v.poll!.waiting) w.name], ['Nusrat']);
      // A need declared after votes were cast: those votes stop counting.
      v = await mine.setNeeds(tripId, [GroupNeed.vegetarian]);
      expect(v.needsOf(mine.me(tripId)!), [GroupNeed.vegetarian]);
      expect(v.poll!.options[1].isRuledOut, isTrue);
      expect(v.poll!.winner, 2);
      expect(v.poll!.counted, 1);
      // Counted: the same result on every phone, and no more votes.
      v = await mine.count(tripId, p.id);
      expect(v.poll!.closed, isTrue);
      expect(v.poll!.closedByName, 'Nusrat');
      final seen = await server.call('vote', rita);
      expect(((seen['poll']! as Map)['result']! as Map)['winner'], 2);
      await expectLater(
        mine.cast(tripId, p.id, 2),
        throwsA(isA<GroupRefused>()),
      );
    });

    test(
      'an open vote closes on its time and is gone a day later; someone '
      "else's open vote cannot be replaced; leaving takes needs away",
      () async {
        final p =
            (await server.call('vote', {
                  ...rita,
                  'op': 'open',
                  'poll': {
                    'question': 'Museum or garden?',
                    'options': [
                      {'label': 'Museum'},
                      {'label': 'Garden', 'fails': []},
                    ],
                  },
                }))['poll']!
                as Map;
        await expectLater(
          mine.ask(tripId, 'Dinner?', dinner),
          throwsA(
            isA<GroupRefused>().having(
              (e) => e.trouble,
              'trouble',
              GroupTrouble.voteChanged,
            ),
          ),
        );
        await server.call('vote', {...rita, 'op': 'close', 'pollId': p['id']});
        var v = await mine.ask(
          tripId,
          'Dinner?',
          dinner,
          open: const Duration(minutes: 30),
        );
        server.now += const Duration(minutes: 30).inMilliseconds;
        v = await mine.refresh(tripId);
        expect(v.poll!.closed, isTrue);
        expect(v.poll!.closedByName, isNull, reason: 'closed on its time');
        server.now += const Duration(days: 1).inMilliseconds + 1;
        v = await mine.refresh(tripId);
        expect(v.poll, isNull);
        await server.call('vote', {
          ...arjun,
          'op': 'needs',
          'needs': ['halal'],
        });
        await server.call('leave', arjun);
        v = await mine.refresh(tripId);
        expect(v.needs, isEmpty);
      },
    );

    test('switched off, nobody asks a new question, but voting and counting '
        'still work', () async {
      final v = await mine.ask(tripId, 'Dinner?', dinner);
      server.enabled = false;
      await expectLater(
        mine.ask(tripId, 'Lunch?', dinner),
        throwsA(
          isA<GroupRefused>().having(
            (e) => e.trouble,
            'trouble',
            GroupTrouble.off,
          ),
        ),
      );
      await mine.cast(tripId, v.poll!.id, 2);
      final counted = await mine.count(tripId, v.poll!.id);
      expect(counted.poll!.winner, 2);
    });
  });

  group('the page', () {
    late FakeGroupServer server;
    late Map<String, Object?> rita;

    DateTime now() =>
        DateTime.fromMillisecondsSinceEpoch(server.now, isUtc: true);

    Future<(String, ActionRegistry)> show(WidgetTester tester) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      final book = await currentBook();
      final tripId = (await book.createTrip(
        title: 'Kyoto',
        destination: 'JP',
        start: const CalendarDate(2027, 4, 12),
        end: const CalendarDate(2027, 4, 18),
      )).id;
      server = FakeGroupServer();
      groupsOpen = true;
      groupSync = GroupSync(
        book: book,
        groups: await GroupBook.shared(),
        worker: server.client(),
      );
      groupVote = GroupVoteService(sync: groupSync!, now: now);
      final link = await tester.runAsync(
        () => groupSync!.share(tripId, 'Nusrat'),
      );
      final joined = await tester.runAsync(
        () => server.call('join', {'invite': link!.invite, 'name': 'Rita'}),
      );
      rita = {
        'groupId': joined!['groupId'],
        'memberId': joined['memberId'],
        'secret': joined['secret'],
      };
      await tester.runAsync(() => groupSync!.sync(tripId));
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
        ),
      );
      await tester.pumpAndSettle();
      return (tripId, ActionScope.of(tester.element(find.byType(HomeShell))));
    }

    Future<void> reach(WidgetTester tester, Finder finder) async {
      final list = find
          .descendant(
            of: find.byType(ListView).last,
            matching: find.byType(Scrollable),
          )
          .first;
      tester.state<ScrollableState>(list).position.jumpTo(0);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(finder, 100, scrollable: list);
      await tester.pumpAndSettle();
    }

    Future<void> tapOn(WidgetTester tester, Key key) async {
      if (find.byKey(key).hitTestable().evaluate().isEmpty) {
        await reach(tester, find.byKey(key));
      }
      await tester.tap(find.byKey(key));
      await tester.pumpAndSettle();
    }

    Future<void> runs(WidgetTester tester, Future<void> Function() f) async {
      await tester.runAsync(f);
      await tester.pumpAndSettle();
    }

    Future<void> openVote(WidgetTester tester, String tripId) async {
      await tester.tap(find.byKey(const Key('tab-trip')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, Key('trip-share-$tripId'));
      await tester.pumpAndSettle();
      await tapOn(tester, const Key('group-vote'));
      expect(find.byType(GroupVoteScreen), findsOneWidget);
      // The first read runs after the first frame.
      await runs(tester, () => Future<void>.delayed(Duration.zero));
    }

    Future<void> pull(WidgetTester tester) async {
      await tester.runAsync(
        () => groupVote!.refresh(groupVote!.sync.groups.links.single.tripId),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('asking from the sharing page: a question and options are '
        'needed; Rita votes; I vote; the count names the winner and each '
        'vote', (tester) async {
      final (tripId, _) = await show(tester);
      await openVote(tester, tripId);
      expect(find.byKey(const Key('vote-none')), findsOneWidget);
      await tapOn(tester, const Key('vote-ask'));
      expect(find.byType(NewVoteScreen), findsOneWidget);
      // Nobody declared a need: no "does not suit" choices to clutter it.
      expect(find.byKey(const Key('vote-new-fails-0-stepFree')), findsNothing);
      await tapOn(tester, const Key('vote-new-send'));
      expect(
        find.text('Write the question, up to 120 characters.'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('vote-new-options-invalid')), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('vote-new-question')),
        'Dinner tonight?',
      );
      await tester.enterText(
        find.byKey(const Key('vote-new-option-0')),
        'Ippudo',
      );
      await tester.enterText(
        find.byKey(const Key('vote-new-option-1')),
        'ippudo',
      );
      await tester.pumpAndSettle();
      await tapOn(tester, const Key('vote-new-send'));
      expect(
        find.byKey(const Key('vote-new-options-invalid')),
        findsOneWidget,
        reason: 'two options that only differ in case are one option',
      );
      await tester.enterText(
        find.byKey(const Key('vote-new-option-1')),
        'Shigetsu',
      );
      await tapOn(tester, const Key('vote-new-add'));
      await tester.enterText(
        find.byKey(const Key('vote-new-option-2')),
        'Torikizoku',
      );
      await tapOn(tester, const Key('vote-new-remove-2'));
      expect(find.byKey(const Key('vote-new-option-2')), findsNothing);
      await tapOn(tester, const Key('vote-new-for-0'));
      await tester.tap(find.byKey(const Key('vote-new-send')));
      await runs(tester, () => Future<void>.delayed(Duration.zero));
      expect(find.byType(NewVoteScreen), findsNothing);
      expect(find.text('Dinner tonight?'), findsOneWidget);
      expect(find.text('Votes in: 0 of 2'), findsOneWidget);
      expect(find.text('Still to vote: Nusrat (you), Rita'), findsOneWidget);
      final pollId = groupVote!.last(tripId)!.poll!.id;
      expect(
        server.groups.values.single.poll!['closesAt'],
        server.now + const Duration(minutes: 30).inMilliseconds,
      );
      // Rita votes on her phone; the page follows.
      await runs(
        tester,
        () => server.call('vote', {
          ...rita,
          'op': 'cast',
          'pollId': pollId,
          'option': 1,
        }),
      );
      await pull(tester);
      expect(find.text('Votes in: 1 of 2'), findsOneWidget);
      await tapOn(tester, const Key('vote-option-1'));
      await runs(tester, () => Future<void>.delayed(Duration.zero));
      expect(find.text('Votes in: 2 of 2'), findsOneWidget);
      expect(
        find.text('2 votes · Rita, Nusrat (you) · Your vote'),
        findsOneWidget,
      );
      await tapOn(tester, const Key('vote-count'));
      await runs(tester, () => Future<void>.delayed(Duration.zero));
      expect(find.text('Decided: Shigetsu'), findsOneWidget);
      expect(find.byKey(const Key('vote-count')), findsNothing);
      expect(find.textContaining('Counted by Nusrat (you) at'), findsOneWidget);
      expect(find.byKey(const Key('vote-withdraw')), findsNothing);
      // Back on the sharing page, the row says the outcome.
      await tester.pageBack();
      await tester.pumpAndSettle();
      await reach(tester, find.byKey(const Key('group-vote')));
      expect(find.text('Dinner tonight? · Decided: Shigetsu'), findsOneWidget);
    });

    testWidgets('my need rules out an option, says whose need it is, and '
        'the next question offers it as a choice', (tester) async {
      final (tripId, _) = await show(tester);
      await runs(
        tester,
        () => server.call('vote', {
          ...rita,
          'op': 'open',
          'poll': {
            'question': 'Lunch?',
            'options': [
              {
                'label': 'Ramen bar',
                'fails': ['vegetarian'],
              },
              {'label': 'Tofu house'},
            ],
          },
        }),
      );
      await openVote(tester, tripId);
      expect(
        find.text('Asked by Rita · Open until someone counts the votes'),
        findsOneWidget,
      );
      await tapOn(tester, const Key('vote-need-vegetarian'));
      await runs(tester, () => Future<void>.delayed(Duration.zero));
      await reach(tester, find.byKey(const Key('vote-option-0')));
      expect(
        find.text('Left out of the count · Nusrat (you): Vegetarian'),
        findsOneWidget,
      );
      // It cannot be chosen.
      await tester.tap(find.byKey(const Key('vote-option-0')));
      await tester.pumpAndSettle();
      expect(
        groupVote!.last(tripId)!.poll!.choiceOf(groupVote!.me(tripId)!),
        isNull,
      );
      // Only Rita may replace her own open question; I count it, then ask.
      expect(find.byKey(const Key('vote-ask')), findsNothing);
      await tapOn(tester, const Key('vote-count'));
      await runs(tester, () => Future<void>.delayed(Duration.zero));
      await reach(tester, find.byKey(const Key('vote-result')));
      expect(find.text('Nobody voted'), findsOneWidget);
      await tapOn(tester, const Key('vote-ask'));
      expect(
        find.byKey(const Key('vote-new-fails-0-vegetarian')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('vote-new-fails-0-stepFree')), findsNothing);
      await tester.enterText(
        find.byKey(const Key('vote-new-question')),
        'Dinner?',
      );
      await tester.enterText(
        find.byKey(const Key('vote-new-option-0')),
        'Yakitori',
      );
      await tester.enterText(
        find.byKey(const Key('vote-new-option-1')),
        'Shigetsu',
      );
      await tapOn(tester, const Key('vote-new-fails-0-vegetarian'));
      await reach(tester, find.byKey(const Key('vote-new-send')));
      await tester.tap(find.byKey(const Key('vote-new-send')));
      await runs(tester, () => Future<void>.delayed(Duration.zero));
      expect(groupVote!.last(tripId)!.poll!.options[0].isRuledOut, isTrue);
    });

    testWidgets('someone else counts first: the page says so and shows the '
        'latest', (tester) async {
      final (tripId, _) = await show(tester);
      final p = await tester.runAsync(
        () => groupVote!.ask(tripId, 'Dinner?', dinner),
      );
      await openVote(tester, tripId);
      await runs(
        tester,
        () => server.call('vote', {
          ...rita,
          'op': 'close',
          'pollId': p!.poll!.id,
        }),
      );
      await tapOn(tester, const Key('vote-option-2'));
      await runs(tester, () => Future<void>.delayed(Duration.zero));
      await reach(tester, find.byKey(const Key('vote-trouble')));
      expect(find.byKey(const Key('vote-trouble')), findsOneWidget);
      expect(
        find.text('The vote changed while you were on it. This is the latest.'),
        findsOneWidget,
      );
      await reach(tester, find.byKey(const Key('vote-when')));
      expect(find.textContaining('Counted by Rita'), findsOneWidget);
    });

    testWidgets("Lina reads the count from the server and announces only its "
        'result; her question waits for my tap', (tester) async {
      final (tripId, actions) = await show(tester);
      await runs(
        tester,
        () => server.call('vote', {
          ...rita,
          'op': 'needs',
          'needs': ['stepFree'],
        }),
      );
      final asked = await tester.runAsync(
        () => actions.invoke('group.askVote', {
          'question': 'Dinner tonight?',
          'options': ['Izakaya Torikizoku', 'Ippudo Nishiki', 'Shigetsu'],
          'notes': ['Open till 23:00 · 6 min walk', '', 'Open till 21:00'],
          'notSuitableFor': ['stepFree', '', ''],
          'closesInMinutes': 60,
        }, origin: ActionOrigin.model),
      );
      expect(asked, isA<ActionNeedsTap>());
      expect(
        server.groups.values.single.poll,
        isNull,
        reason: 'nothing is sent before the tap',
      );
      final ran = await tester.runAsync(
        () => actions.invoke(
          'group.askVote',
          (asked! as ActionNeedsTap).args,
          origin: ActionOrigin.model,
          confirmationId: (asked as ActionNeedsTap).confirmation.id,
        ),
      );
      await tester.pumpAndSettle();
      expect((ran! as ActionDone).facts['leftOut'], ['Izakaya Torikizoku']);
      expect(find.byType(GroupVoteScreen), findsOneWidget);
      final pollId = groupVote!.last(tripId)!.poll!.id;
      await runs(tester, () async {
        await server.call('vote', {
          ...rita,
          'op': 'cast',
          'pollId': pollId,
          'option': 2,
        });
        await server.call('vote', {...rita, 'op': 'close', 'pollId': pollId});
      });
      final read = await tester.runAsync(
        () =>
            actions.invoke('group.vote', const {}, origin: ActionOrigin.model),
      );
      await tester.pumpAndSettle();
      final facts = (read! as ActionDone).facts;
      final vote = facts['vote']! as Map;
      expect(vote['open'], isFalse);
      expect((vote['result']! as Map)['decided'], 'Shigetsu');
      final options = (vote['options']! as List).cast<Map<Object?, Object?>>();
      expect(options[0]['leftOutBecause'], [
        {'name': 'Rita', 'need': 'stepFree'},
      ]);
      expect(options[2]['votedBy'], ['Rita']);
      expect(options[1]['note'], isNull);
      expect(facts['needsDeclared'], [
        {
          'name': 'Rita',
          'needs': ['stepFree'],
        },
      ]);
      // A badly formed question never reaches the group.
      for (final bad in [
        {
          'question': 'Q',
          'options': ['Only one'],
        },
        {
          'question': 'Q',
          'options': ['A', 'a'],
        },
        {
          'question': 'Q',
          'options': ['A', 'B'],
          'notes': ['x'],
        },
        {
          'question': 'Q',
          'options': ['A', 'B'],
          'notSuitableFor': ['nuts', ''],
        },
        {
          'question': 'Q',
          'options': ['A', 'B'],
          'closesInMinutes': 1,
        },
      ]) {
        final r = await tester.runAsync(
          () => actions.invoke(
            'group.askVote',
            bad,
            origin: ActionOrigin.traveler,
          ),
        );
        expect(r, isNot(isA<ActionDone>()), reason: '$bad');
      }
      final spec = actions.specs.firstWhere((s) => s.name == 'group.askVote');
      expect(spec.risk, ActionRisk.commit);
    });
  });
}
