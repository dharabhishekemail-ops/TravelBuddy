/// The app's actions (HUM-03): what the screens do, declared once so Lina can
/// do the same.  Screens call these through [ActionRegistry.perform]; Lina
/// will call them through [ActionRegistry.invoke].
library;

import 'dart:convert';
import 'dart:math' show Random;
import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../conversation/live_session.dart' show pausedTalk;
import '../conversation/shown_photo.dart';
import '../conversation/worker_client.dart';
import '../guide/guide_profile.dart';
import '../kids/child_card_book.dart';
import '../kids/meeting_point_book.dart';
import '../l10n/ui_locales.g.dart';
import '../medication/medication.dart';
import '../medication/medication_book.dart';
import '../registry/coverage_screen.dart' show emergencyLines;
import '../trips/arrival_screen.dart' show arrivalBookings;
import '../registry/registry.dart';
import '../safety/ride_book.dart';
import '../settings/app_settings.dart';
import '../trips/booking_links.dart';
import '../travel/flight_actions.dart';
import '../travel/stay_actions.dart';
import '../trips/costs.dart';
import '../trips/group_vote.dart';
import '../trips/group_where.dart';
import '../trips/models.dart';
import '../trips/shared_trip.dart';
import '../trips/trip_book.dart';
import '../wallet/wallet_book.dart';
import 'action_registry.dart';
import '../screens/family_screen.dart';
import '../screens/lost_screen.dart';
import '../safety/checkin.dart';
import '../safety/checkin_screen.dart' show checkInOpen;
import '../safety/sos.dart';
import '../l10n/app_localizations.dart';
import 'stored_changes.dart';
import '../location/directions.dart';
import '../location/place_card.dart';
import '../location/here.dart';

/// For ids made on this phone that must not meet another phone's.
final _rand = Random();

ActionRegistry buildAppActions({
  required TripBook trips,
  required MedicationBook medication,
  required AppSettings settings,
  ChildCardBook? childCards,
  WalletBook? wallet,
  RideBook? rides,
  MeetingPointBook? meetingPoints,
  GuideProfile? guide,
  DateTime Function()? clock,
  Locale Function()? locale,
}) {
  final registry = ActionRegistry(clock: clock)
    ..registerAll(appActions())
    ..registerAll(locationActions(locale ?? () => const Locale('en')))
    ..registerAll(directionsActions())
    ..registerAll(placeActions(locale ?? () => const Locale('en')))
    ..registerAll(flightActions())
    ..registerAll(stayActions())
    ..registerAll(helpActions(trips))
    ..register(lostAction(locale ?? () => const Locale('en')))
    ..register(familyAction(locale ?? () => const Locale('en')))
    ..register(checkInAction())
    ..register(
      arrivalAction(
        trips,
        wallet,
        () => CalendarDate.fromDateTime((clock ?? DateTime.now)()),
      ),
    )
    ..registerAll(tripActions(trips, locale))
    ..registerAll(medicationActions(medication))
    ..registerAll(settingsActions(settings));
  if (childCards != null) registry.registerAll(childCardActions(childCards));
  if (wallet != null) {
    registry.registerAll(
      walletActions(
        wallet,
        today: () => CalendarDate.fromDateTime((clock ?? DateTime.now)()),
      ),
    );
  }
  if (guide != null) registry.registerAll(guideActions(guide));
  if (rides != null) registry.registerAll(rideActions(rides));
  if (meetingPoints != null) {
    registry.registerAll(meetingPointActions(meetingPoints));
  }
  registry.registerAll(
    privacyActions(
      trips: trips,
      medication: medication,
      childCards: childCards,
      wallet: wallet,
      rides: rides,
      meetingPoints: meetingPoints,
      guide: guide,
    ),
  );
  return registry;
}

// ---------------------------------------------------------------- the app

List<AppAction> appActions() => [
  AppAction(
    ActionSpec(
      name: 'app.open',
      description: 'Opens a screen of the app, optionally on one item.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'screen',
          ParamKind.choice,
          'The screen to open.',
          required: true,
          choices: [for (final s in AppScreen.values) s.name],
        ),
        const ParamSpec('id', ParamKind.text, 'The item to show, if any.'),
      ],
    ),
    (a) async {
      final screen = AppScreen.values.byName(a.need<String>('screen'));
      final id = a.get<String>('id');
      // A country is opened only if the registry knows it, so the screen
      // never shows an empty page that Lina describes as a country.
      if (screen == AppScreen.country) {
        final reg = await Registry.load();
        if (id == null || reg.country(id.toUpperCase()) == null) {
          throw ArgumentError('Unknown country code $id');
        }
        return ActionResult(
          show: Presentation(AppScreen.country, id: id.toUpperCase()),
        );
      }
      return ActionResult(show: Presentation(screen, id: id));
    },
  ),
];

// ---------------------------------------------------------------- help

/// Emergency numbers for Lina (SAF-01, HUM-03): the same registry entry and
/// the same grouping as the Help card, so her answer and the screen agree.
/// The active trip's country opens Help; another country opens its card.
/// A lost wallet, cards or passport (SAF-02): the same steps as the page,
/// in the app's language, for Lina to give one at a time.
AppAction lostAction(Locale Function() locale) => AppAction(
  const ActionSpec(
    name: 'help.lost',
    description:
        'When the traveler has lost a wallet, bank cards or a passport: '
        'opens the steps on the screen and returns them in order.  Give '
        'them one at a time, in this order; the screen shows the same '
        'list.  The nearest police station: the page\'s button opens the '
        'phone\'s maps app; do not name one from memory.',
    risk: ActionRisk.look,
  ),
  (a) async {
    final l = lookupAppLocalizations(locale());
    return ActionResult(
      facts: {
        'steps': [
          for (final (id, text) in lostSteps(l)) {'id': id, 'text': text},
        ],
        'police': 'the page has a button for the nearest police station',
      },
      show: const Presentation(AppScreen.lost),
    );
  },
);

/// Family needs nearby (KID-03): the same list as the page, in the app's
/// language; the maps app finds and sources the places.
AppAction familyAction(Locale Function() locale) => AppAction(
  const ActionSpec(
    name: 'help.family',
    description:
        'When the traveler needs toilets, a baby-changing or nursing room, '
        'a pharmacy, a playground or family-friendly food nearby: opens '
        'the family page, where each button opens the phone\'s maps app at '
        'that category near them.  Do not name a place from memory; say '
        'which button to tap.  With a stroller: flag a route or station '
        'with stairs only, and say "not known" when the source does not '
        'say whether there is a lift or step-free access.  Child fares and '
        'free ages: call them estimates unless a source is shown.',
    risk: ActionRisk.look,
  ),
  (a) async {
    final l = lookupAppLocalizations(locale());
    return ActionResult(
      facts: {
        'needs': [
          for (final (id, _, _) in familyNeeds)
            {'id': id, 'label': familyNeedLabel(l, id)},
        ],
        'source': 'each button opens the phone\'s maps app nearby',
      },
      show: const Presentation(AppScreen.family),
    );
  },
);

/// SOL-01: Lina opens the check-in page.  She cannot set, extend or end a
/// check-in: the traveler does it there, after their contact confirmed.
AppAction checkInAction() => AppAction(
  const ActionSpec(
    name: 'help.checkIn',
    description:
        'When the traveler goes out alone, expects to be back late, or wants '
        'someone told if they do not get back: opens the check-in page.  They '
        'set a time there; if they have not checked in shortly after it, '
        'their confirmed contact gets one e-mail with their plan and, if they '
        'chose, their last known location.  You cannot set, extend or end a '
        'check-in.  Facts: whether new check-ins are available, whether one '
        'is running, and its times.  Only e-mail; text messages and app '
        'notifications to the contact are not available yet.',
    risk: ActionRisk.look,
  ),
  (a) async {
    final running = (await CheckInBook.shared()).active;
    return ActionResult(
      facts: {
        'available': checkInOpen,
        'running': running != null,
        if (running != null) ...{
          'checkInBy': running.dueAt.toUtc().toIso8601String(),
          'contactEmailedAt': running.alertAt.toUtc().toIso8601String(),
          'missed': running.missed,
        },
        'channels': {
          'email': checkInOpen ? 'available' : 'not available yet',
          'sms': 'not available yet',
          'contactApp': 'not available yet',
        },
      },
      show: const Presentation(AppScreen.checkIn),
    );
  },
);

List<AppAction> helpActions(TripBook book) => [
  AppAction(
    const ActionSpec(
      name: 'help.emergency',
      description:
          'Emergency numbers of a country (default: the active trip\'s), from '
          'the bundled registry, offline.  Never answer emergency numbers '
          'from memory: always use this.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'country',
          ParamKind.text,
          'ISO 3166 two-letter code or English name; empty for the active '
              'trip\'s country.',
        ),
      ],
    ),
    (a) async {
      final reg = await Registry.load();
      final asked = a.get<String>('country')?.trim();
      final active = book.active?.destination;
      Country? country;
      if (asked == null || asked.isEmpty) {
        if (active == null) {
          return const ActionResult(
            facts: {'known': false, 'reason': 'no active trip'},
            show: Presentation(AppScreen.help),
          );
        }
        country = reg.country(active);
      } else {
        country =
            reg.country(asked.toUpperCase()) ??
            reg.countries
                .where((c) => c.name.toLowerCase() == asked.toLowerCase())
                .firstOrNull;
      }
      if (country == null) throw ArgumentError('Unknown country $asked');
      final em = country.emergency;
      final show = country.iso2 == active
          ? const Presentation(AppScreen.help)
          : Presentation(AppScreen.country, id: country.iso2);
      if (!em.isKnown) {
        return ActionResult(
          facts: {
            'country': country.name,
            'iso2': country.iso2,
            'known': false,
            'reason': 'not in the registry',
          },
          show: show,
        );
      }
      return ActionResult(
        facts: {
          'country': country.name,
          'iso2': country.iso2,
          'known': true,
          'lines': [
            for (final line in emergencyLines(em))
              {
                'number': line.shown,
                'services': line.services,
                if (line.also.isNotEmpty) 'also': line.also,
              },
          ],
          'notes': em.notes,
          'reviewed': em.status == 'reviewed',
          'retrieved': em.retrieved,
          'source': em.source,
          'howToCall':
              'The app opens the dialer with the number; the traveler '
              'presses call.',
        },
        show: show,
      );
    },
  ),
];

/// The arrival briefing (SOL-02): the same facts as the page, all on the
/// phone.  What nobody has reviewed yet is named as such, so Lina says so
/// instead of filling the gap from memory.
AppAction arrivalAction(
  TripBook book,
  WalletBook? wallet,
  CalendarDate Function() today,
) => AppAction(
  const ActionSpec(
    name: 'trip.arrival',
    description:
        'The arrival briefing of a trip (default: the active one), offline: '
        'the Wallet bookings for the first night, emergency numbers, '
        'currency and calling code, with their dates; opens the page.  '
        'Fares, cash and SIM, scams and customs listed in notReviewed have '
        'no reviewed facts: say so; never quote fares or scams from memory.',
    risk: ActionRisk.look,
    params: [
      ParamSpec(
        'tripId',
        ParamKind.text,
        'The trip id, from trip.list; empty for the active trip.',
      ),
    ],
  ),
  (a) async {
    final asked = a.get<String>('tripId')?.trim();
    final trip = asked == null || asked.isEmpty
        ? book.active
        : book.trip(asked);
    if (trip == null) {
      if (asked == null || asked.isEmpty) {
        return const ActionResult(facts: {'reason': 'no active trip'});
      }
      throw ArgumentError('Unknown trip $asked');
    }
    final registry = await Registry.load();
    final country = registry.country(trip.destination);
    final show = Presentation(AppScreen.arrival, id: trip.id);
    if (country == null) {
      return ActionResult(
        facts: {'trip': trip.title, 'known': false},
        show: show,
      );
    }
    final em = country.emergency;
    return ActionResult(
      facts: {
        'trip': trip.title,
        'country': country.name,
        'savedOnPhone': true,
        'firstNight': [
          for (final b in arrivalBookings(
            trip,
            wallet?.items ?? const [],
            today(),
          ))
            {
              'title': b.title,
              if (b.notes.trim().isNotEmpty) 'notes': b.notes.trim(),
              'from': b.validFrom?.toString(),
              'until': b.validUntil?.toString(),
            },
        ],
        'directions': 'each booking opens directions in the maps app',
        'emergency': em.isKnown
            ? [
                for (final line in emergencyLines(em))
                  {'number': line.shown, 'services': line.services},
              ]
            : 'not in the registry',
        'currencies': [for (final c in country.currencies) c.code],
        'callingCode': country.callingCode,
        'factsAsOf': registry.generatedOn,
        'notReviewed': ['fares', 'cashAndSim', 'scamsAndCustoms'],
      },
      show: show,
    );
  },
);

// ---------------------------------------------------------------- trips

const _tripId = ParamSpec(
  'tripId',
  ParamKind.text,
  'The trip id, from trip.list.',
  required: true,
);

const _tripFields = [
  ParamSpec('title', ParamKind.text, 'The trip name.'),
  ParamSpec(
    'destination',
    ParamKind.text,
    'Destination country, ISO 3166-1 alpha-2 code such as JP.',
  ),
  ParamSpec('place', ParamKind.text, 'City or area, if known.', nullable: true),
  ParamSpec('start', ParamKind.date, 'First day.', nullable: true),
  ParamSpec('end', ParamKind.date, 'Last day.', nullable: true),
  ParamSpec(
    'travelerIds',
    ParamKind.textList,
    'Who travels, by traveler id; "self" is the traveler. The traveler '
        'alone if not given.',
  ),
  ParamSpec(
    'replyLanguage',
    ParamKind.text,
    'Language for replies, BCP 47; the app language if not given.',
    nullable: true,
  ),
  ParamSpec(
    'localLanguage',
    ParamKind.text,
    'Language spoken at the destination, BCP 47.',
    nullable: true,
  ),
];

CalendarDate? _date(String? s) => s == null ? null : CalendarDate.parse(s);

/// A trip's shared costs as facts for Lina: computed here, never by her.
Map<String, Object?> _costFacts(TripBook book, Trip t) {
  final costs = t.costs;
  if (costs == null) return {'found': true, 'tripId': t.id, 'expenses': 0};
  String name(String id) {
    final p = book.traveler(id);
    if (p == null) return 'someone removed';
    return p.isSelf ? 'the traveler' : (p.name ?? p.label ?? 'a companion');
  }

  final s = summarize(costs, t.travelerIds);
  return {
    'found': true,
    'tripId': t.id,
    'currency': costs.currency,
    'minorDigits': minorDigits(costs.currency),
    'expenses': costs.expenses.length,
    'totalMinor': s.total,
    'people': [
      for (final p in {...t.travelerIds, ...s.paid.keys, ...s.share.keys})
        {
          'name': name(p),
          'paidMinor': s.paid[p] ?? 0,
          'shareMinor': s.share[p] ?? 0,
        },
    ],
    'settle': [
      for (final x in s.transfers)
        {'from': name(x.from), 'to': name(x.to), 'amountMinor': x.amount},
    ],
  };
}

/// The trip is still exactly as an action left it.
bool _same(Trip? now, Trip then) =>
    now != null && jsonEncode(now.toJson()) == jsonEncode(then.toJson());

Map<String, Object?> _tripFacts(Trip t, Trip? active) => {
  'id': t.id,
  'title': t.title,
  'destination': t.destination,
  'place': t.place,
  'start': t.start?.toString(),
  'end': t.end?.toString(),
  'active': t.id == active?.id,
  if (t.budget case final b?) ...{
    'budgetCurrency': b.currency,
    // Computed by the app; null until the trip has dates.
    'budgetTotal': b
        .breakdown(days: tripDays(t), travelers: t.travelerIds.length)
        .total,
  },
};

List<AppAction> tripActions(TripBook book, [Locale Function()? locale]) => [
  // GRP-01: Lina opens the sharing page; only the traveler shares, joins or
  // stops, there (a name and an invitation are theirs to give).
  AppAction(
    const ActionSpec(
      name: 'trip.share',
      description:
          'When the traveler wants travel companions to see or change a trip '
          'on their own phones, or asks who it is shared with or about '
          'changes made on two phones: opens the sharing page for the trip '
          '(the active one when no tripId).  The traveler shares it there and '
          'sends the invitation; a companion joins on the Trip tab with Join '
          'a shared trip.  You cannot share, join, stop sharing or choose '
          'between two versions.  Shared: title, place, dates, plan, budget, '
          'travelers\' names and shared costs; never wallet, medicines, child '
          'cards, check-ins or conversations.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'tripId',
          ParamKind.text,
          'The trip; the active one if not given.',
        ),
      ],
    ),
    (a) async {
      final id = a.get<String>('tripId');
      final trip = id == null ? book.active : book.trip(id);
      if (trip == null) {
        return const ActionResult(
          facts: {'found': false, 'reason': 'no such trip or no active trip'},
        );
      }
      final link = (await GroupBook.shared()).link(trip.id);
      final shared = link != null && !link.gone;
      return ActionResult(
        facts: {
          'found': true,
          'trip': trip.title,
          'sharingAvailable': groupsOpen,
          'shared': shared,
          if (shared) ...{
            'sharedWith': [
              for (final m in link.members)
                if (m.id != link.memberId) m.name,
            ],
            'changesWaitingToSend': groupSync?.pending(trip.id) ?? 0,
            'choicesWaiting': link.conflicts.length,
          },
          if (link?.gone ?? false) 'noLongerShared': true,
        },
        show: Presentation(AppScreen.sharedTrip, id: trip.id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'group.where',
      description:
          'Where the people sharing a trip (the active one when no tripId) '
          'are, and the group\'s meeting point with its time: opens the page '
          'Where everyone is.  Gives each member\'s estimated walk to the '
          'meeting point and how old their position is (someone whose phone '
          'is closed shows as last seen, never as there now), or that they do '
          'not show where they are.  Use it to tell each traveller, in their '
          'own language, where and when to meet.  You cannot show anyone\'s '
          'position, set or move the meeting point: the traveller does that '
          'on the page.  Walks are straight-line estimates; the maps app has '
          'the route.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'tripId',
          ParamKind.text,
          'The trip; the active one if not given.',
        ),
      ],
    ),
    (a) async {
      final id = a.get<String>('tripId');
      final trip = id == null ? book.active : book.trip(id);
      if (trip == null) {
        return const ActionResult(
          facts: {'found': false, 'reason': 'no such trip or no active trip'},
        );
      }
      final link = (await GroupBook.shared()).link(trip.id);
      final service = groupWhere;
      if (link == null || link.gone || service == null) {
        return ActionResult(
          facts: {'found': true, 'trip': trip.title, 'shared': false},
          show: Presentation(AppScreen.sharedTrip, id: trip.id),
        );
      }
      GroupWhere? w;
      String? trouble;
      try {
        w = await service.refresh(
          trip.id,
          (locale ?? () => const Locale('en'))(),
        );
      } on GroupRefused catch (e) {
        // Offline: the last answer, with its age.
        w = service.last(trip.id);
        trouble = e.trouble.name;
      }
      final now = service.clock().toUtc();
      final point = w?.point;
      return ActionResult(
        facts: {
          'found': true,
          'trip': trip.title,
          'shared': true,
          'meetingPoint': point == null
              ? null
              : {
                  'label': point.label,
                  'meetAtLocal': point.meetAt?.toLocal().toIso8601String(),
                  'setBy': point.by == link.memberId ? 'you' : point.byName,
                },
          'members': [
            for (final m in link.members)
              if (w?.of(m.id) case final p?)
                {
                  'name': m.id == link.memberId ? 'you' : m.name,
                  'showsWhereTheyAre': true,
                  'positionMinutesOld': now.difference(p.at).inMinutes,
                  'lastSeenNotCurrent': now.difference(p.at) >= whereFresh,
                  if (point != null)
                    'estimatedWalkMinutesToMeetingPoint': walkMinutes(
                      metersBetween(p.lat, p.lng, point.lat, point.lng),
                    ),
                }
              else
                {
                  'name': m.id == link.memberId ? 'you' : m.name,
                  'showsWhereTheyAre': false,
                },
          ],
          'youShowUntilLocal': service
              .sharingUntil(trip.id)
              ?.toLocal()
              .toIso8601String(),
          'trouble': ?trouble,
        },
        show: Presentation(AppScreen.groupWhere, id: trip.id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'group.vote',
      description:
          'The group\'s vote on a shared trip (the active one when no tripId): '
          'opens the page Group decisions.  Gives the question, each option '
          'with its votes and who cast them, options left out of the count '
          'because they do not meet a need a member declared (and whose), the '
          'result as counted by TravelBuddy\'s server (decided, a tie, or '
          'still open with who has not voted), and the needs members '
          'declared.  Announce only the result given here and explain it '
          'from these facts; never count or guess it.  Read it before '
          'proposing options, to mark the needs each does not meet.  You '
          'cannot vote for anyone.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'tripId',
          ParamKind.text,
          'The trip; the active one if not given.',
        ),
      ],
    ),
    (a) async {
      final id = a.get<String>('tripId');
      final trip = id == null ? book.active : book.trip(id);
      if (trip == null) {
        return const ActionResult(
          facts: {'found': false, 'reason': 'no such trip or no active trip'},
        );
      }
      final link = (await GroupBook.shared()).link(trip.id);
      final service = groupVote;
      if (link == null || link.gone || service == null) {
        return ActionResult(
          facts: {'found': true, 'trip': trip.title, 'shared': false},
          show: Presentation(AppScreen.sharedTrip, id: trip.id),
        );
      }
      GroupVote? v;
      String? trouble;
      try {
        v = await service.refresh(trip.id);
      } on GroupRefused catch (e) {
        v = service.last(trip.id);
        trouble = e.trouble.name;
      }
      String who(String memberId, String name) =>
          memberId == link.memberId ? 'you' : name;
      final p = v?.poll;
      return ActionResult(
        facts: {
          'found': true,
          'trip': trip.title,
          'shared': true,
          'needsDeclared': [
            for (final m in v?.needs ?? const <MemberNeeds>[])
              {
                'name': who(m.memberId, m.name),
                'needs': [for (final n in m.needs) n.name],
              },
          ],
          'vote': p == null
              ? null
              : {
                  'question': p.question,
                  'askedBy': who(p.by, p.byName),
                  'open': !p.closed,
                  'closesAtLocal': p.closesAt?.toLocal().toIso8601String(),
                  'options': [
                    for (final o in p.options)
                      {
                        'label': o.label,
                        'note': ?o.note,
                        'votes': o.isRuledOut ? 0 : o.votes.length,
                        'votedBy': [for (final x in o.votes) who(x.id, x.name)],
                        if (o.isRuledOut)
                          'leftOutBecause': [
                            for (final r in o.ruledOut)
                              {
                                'name': who(r.memberId, r.name),
                                'need': r.need.name,
                              },
                          ],
                      },
                  ],
                  'result': {
                    'countedVotes': p.counted,
                    'decided': p.closed && p.winner != null
                        ? p.options[p.winner!].label
                        : null,
                    'leading': !p.closed && p.winner != null
                        ? p.options[p.winner!].label
                        : null,
                    'tiedBetween': [for (final i in p.tied) p.options[i].label],
                    'stillToVote': [
                      for (final w in p.waiting) who(w.id, w.name),
                    ],
                  },
                },
          'trouble': ?trouble,
        },
        show: Presentation(AppScreen.groupVote, id: trip.id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'group.askVote',
      description:
          'Asks the people sharing a trip (the active one when no tripId) to '
          'vote: a question and two to six options, each with an optional '
          'note (opening hours, walking time, price) and the needs it does '
          'not meet, from what you found.  Read group.vote first for the '
          'needs members declared; an option marked as not meeting one is '
          'left out of the count.  Sent only when the traveller taps; it '
          'replaces a vote they asked and is refused while someone else\'s '
          'is open.',
      risk: ActionRisk.commit,
      params: [
        ParamSpec(
          'tripId',
          ParamKind.text,
          'The trip; the active one if not given.',
        ),
        ParamSpec(
          'question',
          ParamKind.text,
          'Up to 120 characters, in the traveller\'s language.',
          required: true,
        ),
        ParamSpec(
          'options',
          ParamKind.textList,
          'Two to six different option names, up to 80 characters each.',
          required: true,
        ),
        ParamSpec(
          'notes',
          ParamKind.textList,
          'One note per option, in the same order (empty for none), up to 120 '
              'characters each.',
        ),
        ParamSpec(
          'notSuitableFor',
          ParamKind.textList,
          'One entry per option, in the same order: the needs it does not '
              'meet, comma-separated, from stepFree, vegetarian, vegan, '
              'halal, glutenFree (empty for none).',
        ),
        ParamSpec(
          'closesInMinutes',
          ParamKind.number,
          'How long votes are taken (5 to 2880); until someone counts them '
              'if not given.',
        ),
      ],
    ),
    (a) async {
      final id = a.get<String>('tripId');
      final trip = id == null ? book.active : book.trip(id);
      final service = groupVote;
      if (trip == null) throw ArgumentError.value(id, 'tripId');
      if (service == null) throw StateError('sharing is not set up');
      final labels = [
        for (final o in a.need<List<String>>('options')) o.trim(),
      ];
      final notes = a.get<List<String>>('notes') ?? const [];
      final fails = a.get<List<String>>('notSuitableFor') ?? const [];
      if (labels.length < 2 ||
          labels.length > 6 ||
          labels.any((t) => !voteTextOk(t, 80)) ||
          labels.map((t) => t.toLowerCase()).toSet().length != labels.length) {
        throw ArgumentError.value(labels, 'options');
      }
      if ((notes.isNotEmpty && notes.length != labels.length) ||
          (fails.isNotEmpty && fails.length != labels.length)) {
        throw ArgumentError('notes and notSuitableFor need one per option');
      }
      final question = a.need<String>('question');
      if (!voteTextOk(question, 120)) {
        throw ArgumentError.value(question, 'question');
      }
      final minutes = a.get<num>('closesInMinutes')?.round();
      if (minutes != null && (minutes < 5 || minutes > 2880)) {
        throw ArgumentError.value(minutes, 'closesInMinutes');
      }
      final options = [
        for (final (i, label) in labels.indexed)
          VoteOption(
            label: label,
            note: notes.isEmpty || notes[i].trim().isEmpty
                ? null
                : notes[i].trim(),
            fails: fails.isEmpty
                ? const []
                : [
                    for (final n in fails[i].split(','))
                      if (n.trim().isNotEmpty)
                        GroupNeed.byWire(n.trim()) ??
                            (throw ArgumentError.value(n, 'notSuitableFor')),
                  ],
          ),
      ];
      final v = await service.ask(
        trip.id,
        question,
        options,
        open: minutes == null ? null : Duration(minutes: minutes),
      );
      return ActionResult(
        facts: {
          'asked': true,
          'question': v.poll?.question,
          'leftOut': [
            for (final o in v.poll?.options ?? const <VoteOption>[])
              if (o.isRuledOut) o.label,
          ],
        },
        show: Presentation(AppScreen.groupVote, id: trip.id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.bookingLinks',
      description:
          'Shows a trip (the active one when no tripId) with its Find flights '
          'and Find stays buttons, which open Google Flights and Booking.com '
          'with the trip filled in when the traveler taps them.  Prices, '
          'booking and payment are on those sites; never quote a price.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'tripId',
          ParamKind.text,
          'The trip; the active one if not given.',
        ),
      ],
    ),
    (a) async {
      final id = a.get<String>('tripId');
      final trip = id == null ? book.active : book.trip(id);
      if (trip == null) {
        return const ActionResult(
          facts: {'found': false, 'reason': 'no such trip or no active trip'},
          show: Presentation(AppScreen.trips),
        );
      }
      String? country;
      try {
        country = (await Registry.load()).country(trip.destination)?.name;
      } on Object {
        country = null;
      }
      return ActionResult(
        facts: {
          'found': true,
          'tripId': trip.id,
          'title': trip.title,
          'searchesFor': bookingPlace(trip, country),
          'start': trip.start?.toString(),
          'end': trip.end?.toString(),
          'travelers': trip.travelerIds.length,
          'childAges': tripParty(trip, book.traveler).childAges,
          'flightsSite': 'Google Flights',
          'staysSite': 'Booking.com',
          'opens': 'only when the traveler taps the button',
        },
        show: Presentation(AppScreen.trip, id: trip.id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.list',
      description: 'Lists the traveler\'s trips and which one is active.',
      risk: ActionRisk.look,
    ),
    (_) async => ActionResult(
      facts: {
        'trips': [for (final t in book.trips) _tripFacts(t, book.active)],
      },
      show: const Presentation(AppScreen.trips),
    ),
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.create',
      description: 'Creates a trip and makes it the active one.',
      risk: ActionRisk.change,
      params: _tripFields,
    ),
    (a) async {
      final before = book.active?.id;
      final title = a.get<String>('title');
      final destination = a.get<String>('destination');
      if (title == null || title.trim().isEmpty) {
        throw ArgumentError.value(title, 'title', 'a trip needs a name');
      }
      if (destination == null) {
        throw ArgumentError.value(null, 'destination', 'required');
      }
      final trip = await book.createTrip(
        title: title,
        destination: destination,
        place: a.get<String>('place'),
        start: _date(a.get<String>('start')),
        end: _date(a.get<String>('end')),
        travelerIds: book.resolveTravelers(a.get<List<String>>('travelerIds')),
        replyLanguage: a.get<String>('replyLanguage'),
        localLanguage: a.get<String>('localLanguage'),
      );
      // A trip exists: the welcome screen is done with (ACC-01).  The trip
      // already hides it, so a refused write here does not fail the action.
      try {
        await book.markWelcomeSeen();
      } on StorageRefused {
        // Not stored: the trip keeps the welcome screen away anyway.
      }
      return ActionResult(
        facts: _tripFacts(trip, book.active),
        show: Presentation(AppScreen.trip, id: trip.id),
        undoable: () => _same(book.trip(trip.id), trip),
        undo: () async {
          if (!_same(book.trip(trip.id), trip)) return false;
          await book.deleteTrip(trip.id);
          if (before != null && book.trip(before) != null) {
            await book.setActive(before);
          }
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.budget',
      description:
          'Sets a trip\'s budget from amounts the traveler gives, in whole '
          'units of one currency: flights per person, stay per night, local '
          'transport and food per person per day, activities in total, and a '
          'margin in percent.  Only the given fields change; clear removes '
          'the budget.  The app adds it up: quote its total, never your own '
          'sum, and never invent a price.',
      risk: ActionRisk.change,
      params: [
        _tripId,
        ParamSpec('currency', ParamKind.text, 'ISO 4217 code, e.g. INR.'),
        ParamSpec('flightsPerPerson', ParamKind.number, 'Flights per person.'),
        ParamSpec('stayPerNight', ParamKind.number, 'Stay per night.'),
        ParamSpec(
          'transportPerDay',
          ParamKind.number,
          'Local transport per person per day.',
        ),
        ParamSpec('foodPerDay', ParamKind.number, 'Food per person per day.'),
        ParamSpec('activities', ParamKind.number, 'Activities, in total.'),
        ParamSpec('marginPercent', ParamKind.number, 'Margin, 0-50 percent.'),
        ParamSpec('clear', ParamKind.flag, 'Remove the budget.'),
      ],
    ),
    (a) async {
      final old = book.trip(a.need<String>('tripId'));
      if (old == null) throw ArgumentError.value(a.get('tripId'), 'tripId');
      TripBudget? budget;
      if (a.get<bool>('clear') != true) {
        final was = old.budget;
        final currency = a.get<String>('currency') ?? was?.currency;
        if (currency == null) {
          throw ArgumentError.value(null, 'currency', 'required');
        }
        int whole(String k, int? before, int fallback) {
          final v = a.get<double>(k);
          if (v == null) return before ?? fallback;
          if (v != v.roundToDouble()) {
            throw ArgumentError.value(v, k, 'whole units');
          }
          return v.toInt();
        }

        budget = TripBudget(
          currency: currency.toUpperCase(),
          flightsPerPerson: whole('flightsPerPerson', was?.flightsPerPerson, 0),
          stayPerNight: whole('stayPerNight', was?.stayPerNight, 0),
          transportPerDay: whole('transportPerDay', was?.transportPerDay, 0),
          foodPerDay: whole('foodPerDay', was?.foodPerDay, 0),
          activities: whole('activities', was?.activities, 0),
          marginPercent: whole('marginPercent', was?.marginPercent, 10),
        );
        try {
          budget.check();
        } on FormatException catch (e) {
          throw ArgumentError.value(budget.toJson(), 'budget', e.message);
        }
      }
      final updated = await book.updateTrip(old.copyWith(budget: () => budget));
      return ActionResult(
        facts: _tripFacts(updated, book.active),
        show: Presentation(AppScreen.trip, id: updated.id),
        undoable: () => _same(book.trip(old.id), updated),
        undo: () async {
          if (!_same(book.trip(old.id), updated)) return false;
          await book.updateTrip(old);
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.setPlan',
      description:
          'Saves the day-by-day plan you researched with the traveler on a '
          'trip, so it is on the trip screen: a short summary, how to get '
          'there, one text per day in order, and the web pages the facts '
          'came from.  Replaces the trip\'s plan; clear removes it.  Write '
          'what you said, in the traveler\'s language.',
      risk: ActionRisk.change,
      params: [
        _tripId,
        ParamSpec('summary', ParamKind.text, 'One or two sentences.'),
        ParamSpec(
          'gettingThere',
          ParamKind.text,
          'How to get there: modes, rough times and costs.',
        ),
        ParamSpec(
          'days',
          ParamKind.textList,
          'One text per day, first day first: places, times, tips.',
        ),
        ParamSpec('sources', ParamKind.textList, 'https links used.'),
        ParamSpec('clear', ParamKind.flag, 'Remove the plan.'),
      ],
    ),
    (a) async {
      final old = book.trip(a.need<String>('tripId'));
      if (old == null) throw ArgumentError.value(a.get('tripId'), 'tripId');
      TripPlan? plan;
      if (a.get<bool>('clear') != true) {
        String clip(String? t) {
          final v = (t ?? '').trim();
          return v.length > TripPlan.maxText
              ? v.substring(0, TripPlan.maxText)
              : v;
        }

        final days = [
          for (final d in a.get<List<String>>('days') ?? const <String>[])
            if (d.trim().isNotEmpty) clip(d),
        ];
        final summary = clip(a.get<String>('summary'));
        if (days.isEmpty && summary.isEmpty) {
          throw ArgumentError.value(
            null,
            'days',
            'a plan needs a day or a summary',
          );
        }
        if (days.length > TripPlan.maxDays) {
          throw ArgumentError.value(days.length, 'days', 'at most 30');
        }
        plan = TripPlan(
          summary: summary,
          gettingThere: clip(a.get<String>('gettingThere')),
          days: days,
          // Only web links: nothing else is opened from the plan.
          sources: [
            for (final u in a.get<List<String>>('sources') ?? const <String>[])
              if (Uri.tryParse(u.trim())?.scheme == 'https') u.trim(),
          ].take(10).toList(),
          madeAt: a.now,
        );
      }
      final updated = await book.updateTrip(old.copyWith(plan: () => plan));
      return ActionResult(
        facts: {
          ..._tripFacts(updated, book.active),
          'planDays': plan?.days.length ?? 0,
        },
        // The plan opens, so the traveler sees what Lina just said.
        show: plan == null
            ? Presentation(AppScreen.trip, id: updated.id)
            : Presentation(AppScreen.tripPlan, id: updated.id),
        undoable: () => _same(book.trip(old.id), updated),
        undo: () async {
          if (!_same(book.trip(old.id), updated)) return false;
          await book.updateTrip(old);
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'expense.save',
      description:
          'Adds or changes a shared expense of a trip (GRP-02).  amount is '
          'text in the currency\'s units ("2400", "12.50").  An expense in a '
          'currency other than the trip\'s settle currency needs rate: one '
          'unit of it in the settle currency, as the traveler gives it; never '
          'invent a rate.  paidBy defaults to the traveler, splitAmong to '
          'everyone on the trip.  The app does all the arithmetic.',
      risk: ActionRisk.change,
      params: [
        _tripId,
        ParamSpec('expenseId', ParamKind.text, 'The expense to change.'),
        ParamSpec('title', ParamKind.text, 'What it was.', sensitive: true),
        ParamSpec(
          'kind',
          ParamKind.choice,
          'What kind.',
          choices: [
            'flights',
            'stay',
            'transport',
            'food',
            'activities',
            'other',
          ],
        ),
        ParamSpec('amount', ParamKind.text, 'Amount, e.g. "2400" or "12.50".'),
        ParamSpec('currency', ParamKind.text, 'ISO 4217 code of the amount.'),
        ParamSpec('rate', ParamKind.text, 'One unit in the settle currency.'),
        ParamSpec('paidBy', ParamKind.text, 'Traveler id of who paid.'),
        ParamSpec(
          'splitAmong',
          ParamKind.textList,
          'Traveler ids who share it equally.',
        ),
        ParamSpec('date', ParamKind.date, 'The day; today if not given.'),
      ],
    ),
    (a) async {
      final trip = book.trip(a.need<String>('tripId'));
      if (trip == null) throw ArgumentError.value(a.get('tripId'), 'tripId');
      final costs = trip.costs;
      final givenId = a.get<String>('expenseId');
      final old = givenId == null
          ? null
          : costs?.expenses.where((e) => e.id == givenId).firstOrNull;
      if (givenId != null && old == null) {
        throw ArgumentError.value(givenId, 'expenseId', 'no such expense');
      }
      final currency = (a.get<String>('currency') ?? old?.currency ?? '')
          .toUpperCase();
      if (!RegExp(r'^[A-Z]{3}$').hasMatch(currency)) {
        throw ArgumentError.value(currency, 'currency', 'ISO 4217 code');
      }
      // The settle currency: the trip's, else its budget's, else this one.
      final settle = costs?.currency ?? trip.budget?.currency ?? currency;
      final digits = minorDigits(currency);
      final amountText = a.get<String>('amount');
      final amount = amountText == null
          ? old?.amount
          : parseMinor(amountText, digits);
      if (amount == null || amount <= 0) {
        throw ArgumentError.value(amountText, 'amount', 'a positive amount');
      }
      String? rateText;
      CalendarDate? rateOn;
      int base;
      if (currency == settle) {
        base = amount;
      } else {
        rateText =
            a.get<String>('rate') ??
            (old?.currency == currency ? old?.rate : null);
        final rate = rateText == null ? null : parseRate(rateText);
        if (rate == null) {
          throw ArgumentError.value(rateText, 'rate', 'needed for $currency');
        }
        rateOn = a.has('rate') || old?.rateOn == null
            ? CalendarDate.fromDateTime(DateTime.now())
            : old!.rateOn;
        base = convertMinor(amount, digits, rate, minorDigits(settle));
      }
      final self = book.self?.id;
      final paidBy = a.get<String>('paidBy') ?? old?.paidBy ?? self;
      final split =
          a.get<List<String>>('splitAmong') ??
          old?.splitAmong ??
          (trip.travelerIds.isEmpty ? [?self] : trip.travelerIds);
      for (final id in [?paidBy, ...split]) {
        if (book.traveler(id) == null) {
          throw ArgumentError.value(id, 'traveler', 'unknown traveler');
        }
      }
      if (paidBy == null) throw ArgumentError.value(null, 'paidBy');
      final title = (a.get<String>('title') ?? old?.title ?? '').trim();
      final kindName = a.get<String>('kind') ?? old?.kind.name ?? 'other';
      final expense = TripExpense(
        id:
            old?.id ??
            // Random too: phones sharing a trip (GRP-01) make ids apart.
            'exp-${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
                '-${_rand.nextInt(1 << 30).toRadixString(36)}',
        title: title,
        kind: ExpenseKind.values.byName(kindName),
        amount: amount,
        currency: currency,
        baseAmount: base,
        rate: rateText,
        rateOn: rateOn,
        paidBy: paidBy,
        splitAmong: [
          ...{...split},
        ],
        date: a.has('date')
            ? _date(a.get<String>('date')) ??
                  CalendarDate.fromDateTime(DateTime.now())
            : old?.date ?? CalendarDate.fromDateTime(DateTime.now()),
      );
      try {
        expense.check();
      } on FormatException catch (e) {
        throw ArgumentError.value(expense.toJson(), 'expense', e.message);
      }
      final list = [
        for (final e in costs?.expenses ?? const <TripExpense>[])
          if (e.id != expense.id) e,
        expense,
      ];
      final updated = await book.updateTrip(
        trip.copyWith(
          costs: () => TripCosts(currency: settle, expenses: list),
        ),
      );
      return ActionResult(
        facts: _costFacts(book, updated),
        show: Presentation(AppScreen.expenses, id: updated.id),
        undoable: () => _same(book.trip(trip.id), updated),
        undo: () async {
          if (!_same(book.trip(trip.id), updated)) return false;
          await book.updateTrip(trip);
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'expense.delete',
      description: 'Removes a shared expense from a trip.',
      risk: ActionRisk.change,
      params: [
        _tripId,
        ParamSpec('expenseId', ParamKind.text, 'The expense.', required: true),
      ],
    ),
    (a) async {
      final trip = book.trip(a.need<String>('tripId'));
      final id = a.need<String>('expenseId');
      final costs = trip?.costs;
      if (trip == null ||
          costs == null ||
          costs.expenses.every((e) => e.id != id)) {
        throw ArgumentError.value(id, 'expenseId', 'no such expense');
      }
      final updated = await book.updateTrip(
        trip.copyWith(
          costs: () => TripCosts(
            currency: costs.currency,
            expenses: [
              for (final e in costs.expenses)
                if (e.id != id) e,
            ],
          ),
        ),
      );
      return ActionResult(
        facts: _costFacts(book, updated),
        show: Presentation(AppScreen.expenses, id: updated.id),
        undoable: () => _same(book.trip(trip.id), updated),
        undo: () async {
          if (!_same(book.trip(trip.id), updated)) return false;
          await book.updateTrip(trip);
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'expense.summary',
      description:
          'Shows a trip\'s shared costs: the total, what each person paid and '
          'owes, and the payments that settle everyone, all computed by the '
          'app in the settle currency\'s minor units (with its digits).  '
          'Quote these numbers; never compute your own.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'tripId',
          ParamKind.text,
          'The trip; the active one if not given.',
        ),
      ],
    ),
    (a) async {
      final id = a.get<String>('tripId');
      final trip = id == null ? book.active : book.trip(id);
      if (trip == null) {
        return const ActionResult(
          facts: {'found': false},
          show: Presentation(AppScreen.trips),
        );
      }
      return ActionResult(
        facts: _costFacts(book, trip),
        show: Presentation(AppScreen.expenses, id: trip.id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.update',
      description:
          'Changes a trip.  Only the given fields change; null clears one.',
      risk: ActionRisk.change,
      params: [_tripId, ..._tripFields],
    ),
    (a) async {
      final old = book.trip(a.need<String>('tripId'));
      if (old == null) throw ArgumentError.value(a.get('tripId'), 'tripId');
      final title = a.get<String>('title');
      if (title != null && title.trim().isEmpty) {
        throw ArgumentError.value(title, 'title', 'a trip needs a name');
      }
      String? Function()? keepOr(String k) =>
          a.has(k) ? () => a.get<String>(k) : null;
      final updated = await book.updateTrip(
        old.copyWith(
          title: a.get<String>('title'),
          destination: a.get<String>('destination'),
          place: keepOr('place'),
          start: a.has('start') ? () => _date(a.get<String>('start')) : null,
          end: a.has('end') ? () => _date(a.get<String>('end')) : null,
          travelerIds: book.resolveTravelers(
            a.get<List<String>>('travelerIds'),
          ),
          replyLanguage: keepOr('replyLanguage'),
          localLanguage: keepOr('localLanguage'),
        ),
      );
      return ActionResult(
        facts: _tripFacts(updated, book.active),
        show: Presentation(AppScreen.trip, id: updated.id),
        undoable: () => _same(book.trip(old.id), updated),
        undo: () async {
          if (!_same(book.trip(old.id), updated)) return false;
          await book.updateTrip(old);
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.setActive',
      description: 'Makes a trip the active one, the trip Today is about.',
      risk: ActionRisk.change,
      params: [_tripId],
    ),
    (a) async {
      final before = book.active?.id;
      final id = a.need<String>('tripId');
      await book.setActive(id);
      return ActionResult(
        facts: _tripFacts(book.trip(id)!, book.active),
        show: const Presentation(AppScreen.today),
        undoable: () => book.active?.id == id,
        undo: () async {
          if (book.active?.id != id) return false;
          await book.setActive(
            before != null && book.trip(before) != null ? before : null,
          );
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.addTraveler',
      description:
          'Adds a person who can travel on trips (name, optional label such '
          'as "Mum", and whether they need step-free routes).',
      risk: ActionRisk.commit,
      params: [
        ParamSpec(
          'name',
          ParamKind.text,
          'Their name.',
          required: true,
          sensitive: true,
        ),
        ParamSpec(
          'label',
          ParamKind.text,
          'A label to tell them apart.',
          sensitive: true,
        ),
        ParamSpec('stepFree', ParamKind.flag, 'Needs step-free routes.'),
        ParamSpec(
          'childAge',
          ParamKind.number,
          'For a child under 18: their age in years today.  Hotel and flight '
              'searches send it; leave out for an adult.',
        ),
      ],
    ),
    (a) async {
      final age = a.get<num>('childAge');
      final t = await book.addTraveler(
        name: a.need<String>('name'),
        label: a.get<String>('label'),
        stepFree: a.get<bool>('stepFree') ?? false,
        childAge: age?.round(),
      );
      return ActionResult(
        facts: {'id': t.id, 'name': t.name, 'childAge': ?t.childAge},
        show: const Presentation(AppScreen.trips),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.discardSetAside',
      description:
          'Deletes the copy of unreadable trip data kept on the phone after '
          'a recovery.',
      risk: ActionRisk.commit,
    ),
    (_) async {
      await book.discardSetAside();
      return const ActionResult(show: Presentation(AppScreen.trips));
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'trip.delete',
      description: 'Deletes a trip and its copies in backups.',
      risk: ActionRisk.commit,
      params: [_tripId],
    ),
    (a) async {
      final id = a.need<String>('tripId');
      if (book.trip(id) == null) throw ArgumentError.value(id, 'tripId');
      await book.deleteTrip(id);
      return const ActionResult(
        facts: {'deleted': true},
        show: Presentation(AppScreen.trips),
      );
    },
  ),
];

// ---------------------------------------------------------------- medicine

const _planId = ParamSpec(
  'planId',
  ParamKind.text,
  'The medicine plan id, from medicine.list.',
  required: true,
);

/// Medicines are entered by the traveler only: the label and instructions
/// are exactly what they typed and nothing is reminded until they confirm
/// (MED-01).  So Lina can show and prepare; confirming and deleting are
/// the traveler's taps.
List<AppAction> medicationActions(MedicationBook book) => [
  AppAction(
    const ActionSpec(
      name: 'medicine.list',
      description:
          'Lists the traveler\'s medicine reminders as they typed them.',
      risk: ActionRisk.look,
    ),
    (_) async => ActionResult(
      facts: {
        'medicines': [
          for (final p in book.plans)
            {'id': p.id, 'label': p.label, 'confirmed': p.confirmedAt != null},
        ],
      },
      show: const Presentation(AppScreen.medicines),
    ),
  ),
  AppAction(
    const ActionSpec(
      name: 'medicine.today',
      description:
          'Doses from the last 24 hours and the next 24, with their ids and '
          'whether each is upcoming, due, snoozed, taken, dismissed or '
          'missed.',
      risk: ActionRisk.look,
    ),
    (a) async {
      final now = a.now.toUtc();
      return ActionResult(
        facts: {
          'doses': [
            for (final o in book.upcoming(now))
              {
                'occurrenceId': o.id,
                'label': book.plan(o.planId)?.label,
                'at': o.instant.toIso8601String(),
                'status': book.log.status(o, now).name,
              },
          ],
        },
        show: const Presentation(AppScreen.medicines),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'medicine.confirm',
      description:
          'Confirms a medicine plan so its reminders start (the traveler '
          'must check the label, instructions and times first).',
      risk: ActionRisk.commit,
      params: [_planId],
    ),
    (a) async {
      final id = a.need<String>('planId');
      await book.confirm(id, a.now.toUtc());
      return ActionResult(
        facts: {'confirmed': true},
        show: Presentation(AppScreen.medicine, id: id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'medicine.dose',
      description:
          'Records a dose as taken, snoozed for 10 minutes, or dismissed '
          '(the traveler taps to confirm: a wrong "taken" would silence a '
          'real reminder).',
      risk: ActionRisk.commit,
      params: [
        ParamSpec(
          'occurrenceId',
          ParamKind.text,
          'The dose occurrence id.',
          required: true,
        ),
        ParamSpec(
          'action',
          ParamKind.choice,
          'What happened.',
          required: true,
          choices: ['taken', 'snoozed', 'dismissed'],
        ),
      ],
    ),
    (a) async {
      final at = a.now.toUtc();
      final action = DoseAction.values.byName(a.need<String>('action'));
      final recorded = await book.record(
        DoseRecord(
          a.need<String>('occurrenceId'),
          action,
          at,
          snoozeUntil: action == DoseAction.snoozed
              ? at.add(const Duration(minutes: 10))
              : null,
        ),
      );
      return ActionResult(
        facts: {'recorded': recorded},
        show: const Presentation(AppScreen.medicines),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'medicine.discardSetAside',
      description:
          'Deletes the copy of unreadable medicine data kept on the phone '
          'after a recovery.',
      risk: ActionRisk.commit,
    ),
    (_) async {
      await book.discardSetAside();
      return const ActionResult(show: Presentation(AppScreen.medicines));
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'medicine.delete',
      description: 'Deletes a medicine plan and its reminders.',
      risk: ActionRisk.commit,
      params: [_planId],
    ),
    (a) async {
      final id = a.need<String>('planId');
      if (book.plan(id) == null) throw ArgumentError.value(id, 'planId');
      await book.deletePlan(id);
      return const ActionResult(
        facts: {'deleted': true},
        show: Presentation(AppScreen.medicines),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'medicine.showNames',
      description:
          'Whether reminders on the lock screen show the medicine name.',
      risk: ActionRisk.commit,
      params: [
        ParamSpec('show', ParamKind.flag, 'Show names.', required: true),
      ],
    ),
    (a) async {
      await book.setShowNames(a.need<bool>('show'));
      return ActionResult(
        facts: {'show': a.need<bool>('show')},
        show: const Presentation(AppScreen.medicines),
      );
    },
  ),
];

// ---------------------------------------------------------------- settings

/// Settings change only on the traveler's tap (DAT-04).
List<AppAction> settingsActions(AppSettings settings) => [
  AppAction(
    ActionSpec(
      name: 'settings.language',
      description: 'Sets the app language, or the phone\'s language.',
      risk: ActionRisk.commit,
      params: [
        ParamSpec(
          'tag',
          ParamKind.choice,
          'A shipped language, or "system".',
          required: true,
          choices: ['system', for (final u in kUiLocales) u.tag],
        ),
      ],
    ),
    (a) async {
      final tag = a.need<String>('tag');
      await settings.setLocaleTag(tag == 'system' ? null : tag);
      return ActionResult(
        facts: {'language': tag},
        show: const Presentation(AppScreen.settings),
      );
    },
  ),
  AppAction(
    ActionSpec(
      name: 'settings.theme',
      description: 'Sets the app to dark, light or the phone\'s choice.',
      risk: ActionRisk.commit,
      params: [
        ParamSpec(
          'mode',
          ParamKind.choice,
          'The look.',
          required: true,
          choices: [for (final m in ThemeMode.values) m.name],
        ),
      ],
    ),
    (a) async {
      await settings.setThemeMode(ThemeMode.values.byName(a.need('mode')));
      return ActionResult(
        facts: {'mode': a.need<String>('mode')},
        show: const Presentation(AppScreen.settings),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'settings.textSize',
      description:
          'Sets the app\'s text size as a factor of the phone\'s '
          '(${AppSettings.minTextScale} to ${AppSettings.maxTextScale}).',
      risk: ActionRisk.commit,
      mergeRepeats: true,
      params: [
        ParamSpec('scale', ParamKind.number, 'The factor.', required: true),
      ],
    ),
    (a) async {
      final scale = a.need<double>('scale');
      if (scale < AppSettings.minTextScale ||
          scale > AppSettings.maxTextScale) {
        throw ArgumentError.value(scale, 'scale', 'out of range');
      }
      await settings.setTextScale(scale);
      return ActionResult(
        facts: {'scale': scale},
        show: const Presentation(AppScreen.settings),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'settings.reduceMotion',
      description: 'Turns reduced motion on or off for the app.',
      risk: ActionRisk.commit,
      params: [
        ParamSpec('on', ParamKind.flag, 'Reduce motion.', required: true),
      ],
    ),
    (a) async {
      await settings.setReduceMotion(a.need<bool>('on'));
      return ActionResult(
        facts: {'on': a.need<bool>('on')},
        show: const Presentation(AppScreen.settings),
      );
    },
  ),
];

// ---------------------------------------------------------------- child cards

const _cardId = ParamSpec(
  'cardId',
  ParamKind.text,
  'The child card id, from childCard.list.',
  required: true,
);

/// A child's details are saved or deleted only on the traveler's tap.
List<AppAction> childCardActions(ChildCardBook book) => [
  AppAction(
    const ActionSpec(
      name: 'childCard.list',
      description: 'Lists the child cards by name.',
      risk: ActionRisk.look,
    ),
    (_) async => ActionResult(
      facts: {
        'cards': [
          for (final c in book.cards) {'id': c.id, 'name': c.name},
        ],
      },
      show: const Presentation(AppScreen.childCards),
    ),
  ),
  AppAction(
    const ActionSpec(
      name: 'childCard.save',
      description:
          'Saves a child card.  Without cardId a new card is made and name '
          'and parentPhone are required; with cardId only the given fields '
          'change (null clears age).',
      risk: ActionRisk.commit,
      params: [
        ParamSpec('cardId', ParamKind.text, 'The card to change, if any.'),
        ParamSpec(
          'name',
          ParamKind.text,
          'The child\'s name.',
          sensitive: true,
        ),
        ParamSpec('age', ParamKind.number, 'Age, 0-17.', nullable: true),
        ParamSpec(
          'notes',
          ParamKind.text,
          'Allergies and medical notes.',
          sensitive: true,
        ),
        ParamSpec(
          'parentPhone',
          ParamKind.text,
          'A parent\'s phone number.',
          sensitive: true,
        ),
        ParamSpec(
          'stay',
          ParamKind.text,
          'Where the family is staying.',
          sensitive: true,
        ),
        ParamSpec(
          'photo',
          ParamKind.text,
          'A kept photo\'s name (screens only).',
          nullable: true,
          sensitive: true,
        ),
      ],
    ),
    (a) async {
      final given = a.get<String>('cardId');
      final old = given == null ? null : book.card(given);
      if (given != null && old == null && a.has('cardId')) {
        // The screens name the card they are making; a request to change a
        // card that is not there is a mistake.
        if (!a.has('name') || !a.has('parentPhone')) {
          throw ArgumentError.value(given, 'cardId', 'no such card');
        }
      }
      final id = given ?? book.newId();
      final age = a.get<double>('age');
      if (age != null && (age != age.roundToDouble() || age < 0 || age > 17)) {
        throw ArgumentError.value(age, 'age', '0-17');
      }
      String text(String k, String? was) =>
          a.has(k) ? (a.get<String>(k) ?? '') : (was ?? '');
      final name = text('name', old?.name);
      final phone = text('parentPhone', old?.parentPhone);
      if (name.trim().isEmpty || phone.trim().isEmpty) {
        throw ArgumentError.value(name, 'name', 'name and phone are required');
      }
      await book.save(
        ChildCard(
          id: id,
          name: name,
          age: a.has('age') ? age?.toInt() : old?.age,
          notes: text('notes', old?.notes),
          parentPhone: phone,
          stay: text('stay', old?.stay),
          photo: a.has('photo') ? a.get<String>('photo') : old?.photo,
        ),
      );
      return ActionResult(
        facts: {'id': id},
        show: Presentation(AppScreen.childCard, id: id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'childCard.discardSetAside',
      description:
          'Deletes the copy of unreadable child card data kept on the phone '
          'after a recovery.',
      risk: ActionRisk.commit,
    ),
    (_) async {
      await book.discardSetAside();
      return const ActionResult(show: Presentation(AppScreen.childCards));
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'childCard.delete',
      description: 'Deletes a child card, its photo and its backup copies.',
      risk: ActionRisk.commit,
      params: [_cardId],
    ),
    (a) async {
      final id = a.need<String>('cardId');
      if (book.card(id) == null) throw ArgumentError.value(id, 'cardId');
      await book.delete(id);
      return const ActionResult(
        facts: {'deleted': true},
        show: Presentation(AppScreen.childCards),
      );
    },
  ),
];

// ---------------------------------------------------------------- wallet

const _itemId = ParamSpec(
  'itemId',
  ParamKind.text,
  'The wallet item id, from wallet.list or wallet.find.',
  required: true,
);

Map<String, Object?> _itemFacts(WalletItem i, CalendarDate today) => {
  'id': i.id,
  'kind': i.kind.name,
  'title': i.title,
  'holder': i.holder,
  'validFrom': i.validFrom?.toString(),
  'validUntil': i.validUntil?.toString(),
  'status': i.statusOn(today).name,
};

/// Lowercase words of [s], for matching a spoken request.  Scripts written
/// without spaces (Chinese, Japanese, Thai; Korean attaches particles) also
/// give every pair of neighbouring characters, so 京都の切符 finds 東京から京都.
Set<String> _words(String s) {
  final out = <String>{};
  for (final w in s.toLowerCase().split(
    RegExp(r'[^\p{L}\p{M}\p{N}]+', unicode: true),
  )) {
    if (w.length > 1) out.add(w);
    if (_unspaced.hasMatch(w)) {
      final c = w.runes.toList();
      for (var i = 0; i + 1 < c.length; i++) {
        out.add(String.fromCharCodes([c[i], c[i + 1]]));
      }
    }
  }
  return out;
}

final _unspaced = RegExp(
  r'[\p{Script=Han}\p{Script=Hiragana}\p{Script=Katakana}'
  r'\p{Script=Thai}\p{Script=Hangul}]',
  unicode: true,
);

/// Wallet items are saved, marked or deleted only on the traveler's tap; Lina
/// lists them and opens the one asked for (WAL-02, WAL-07).
List<AppAction> walletActions(
  WalletBook book, {
  CalendarDate Function()? today,
}) {
  CalendarDate now() =>
      today?.call() ?? CalendarDate.fromDateTime(DateTime.now());
  return [
    AppAction(
      const ActionSpec(
        name: 'wallet.list',
        description:
            'Lists the tickets, passes, bookings and documents in the wallet, '
            'with whether each is valid, upcoming, used or expired.',
        risk: ActionRisk.look,
      ),
      (_) async {
        final d = now();
        return ActionResult(
          facts: {
            'items': [for (final i in book.items) _itemFacts(i, d)],
          },
          show: const Presentation(AppScreen.wallet),
        );
      },
    ),
    AppAction(
      const ActionSpec(
        name: 'wallet.find',
        description:
            'Finds the wallet item the traveler asks for ("my train ticket", '
            '"Ana\'s museum pass") and opens it when exactly one matches; '
            'matches dated today come before later ones.  '
            'With several matches it opens the wallet and returns them, to '
            'ask which; an expired item is opened only when asked for by '
            'name and is reported as expired.',
        risk: ActionRisk.look,
        params: [
          ParamSpec(
            'query',
            ParamKind.text,
            'Words from the request: kind, title, place, holder.',
            required: true,
          ),
        ],
      ),
      (a) async {
        final d = now();
        final asked = _words(a.need<String>('query'));
        int score(WalletItem i) {
          final have = _words(
            '${i.title} ${i.holder} ${i.notes} ${i.kind.name}',
          );
          return asked.where(have.contains).length;
        }

        final scored = [
          for (final i in book.items)
            if (score(i) > 0) (item: i, score: score(i)),
        ];
        if (scored.isEmpty) {
          return ActionResult(
            facts: {'found': 0},
            show: const Presentation(AppScreen.wallet),
          );
        }
        final best = scored.map((s) => s.score).reduce((a, b) => a > b ? a : b);
        var top = [
          for (final s in scored)
            if (s.score == best) s.item,
        ];
        // Among equally good matches, ones that can be used now come first.
        final usable = [
          for (final i in top)
            if (i.statusOn(d) == WalletStatus.valid ||
                i.statusOn(d) == WalletStatus.upcoming)
              i,
        ];
        if (usable.isNotEmpty) top = usable;
        // "Show my train ticket" at the station: matches dated today are the
        // ones wanted now; one is opened, several are asked about.
        final today = [
          for (final i in top)
            if (i.statusOn(d) == WalletStatus.valid &&
                (i.validFrom == d || i.validUntil == d))
              i,
        ];
        if (today.isNotEmpty) top = today;
        if (top.length == 1) {
          final i = top.single;
          return ActionResult(
            facts: {'found': 1, 'item': _itemFacts(i, d)},
            show: Presentation(AppScreen.walletItem, id: i.id),
          );
        }
        return ActionResult(
          facts: {
            'found': top.length,
            'matches': [for (final i in top) _itemFacts(i, d)],
          },
          show: const Presentation(AppScreen.wallet),
        );
      },
    ),
    AppAction(
      ActionSpec(
        name: 'wallet.save',
        description:
            'Saves a wallet item.  Without itemId a new item is made and '
            'title and kind are required; with itemId only the given fields '
            'change (null clears a date).  When the traveler showed you the '
            'ticket, pass or booking with the camera, set useShownPhoto so '
            'that photo is kept as the original to show at the gate.',
        risk: ActionRisk.commit,
        params: [
          const ParamSpec('itemId', ParamKind.text, 'The item to change.'),
          ParamSpec(
            'kind',
            ParamKind.choice,
            'What it is.',
            choices: [for (final k in WalletKind.values) k.name],
          ),
          const ParamSpec(
            'title',
            ParamKind.text,
            'What it is for: "Shinkansen Tokyo-Kyoto", "Louvre entry".',
            sensitive: true,
          ),
          const ParamSpec(
            'holder',
            ParamKind.text,
            'Who it is for; empty for the traveler.',
            sensitive: true,
          ),
          const ParamSpec(
            'validFrom',
            ParamKind.date,
            'First day it can be used.',
            nullable: true,
          ),
          const ParamSpec(
            'validUntil',
            ParamKind.date,
            'Last day it can be used.',
            nullable: true,
          ),
          const ParamSpec(
            'notes',
            ParamKind.text,
            'Booking reference, seat, entry rules.',
            sensitive: true,
          ),
          const ParamSpec(
            'photo',
            ParamKind.text,
            'A kept photo\'s name (screens only).',
            nullable: true,
            sensitive: true,
          ),
          const ParamSpec(
            'useShownPhoto',
            ParamKind.flag,
            'Keep the photo the traveler just showed you as the original.',
          ),
        ],
      ),
      (a) async {
        final given = a.get<String>('itemId');
        final old = given == null ? null : book.item(given);
        if (given != null && old == null) {
          // The screens name the item they are making; a request to change
          // an item that is not there is a mistake.
          if (!a.has('title') || !a.has('kind')) {
            throw ArgumentError.value(given, 'itemId', 'no such item');
          }
        }
        final id = given ?? book.newId();
        String text(String k, String? was) =>
            a.has(k) ? (a.get<String>(k) ?? '') : (was ?? '');
        CalendarDate? date(String k, CalendarDate? was) =>
            a.has(k) ? _date(a.get<String>(k)) : was;
        final kindName = a.get<String>('kind') ?? old?.kind.name;
        if (kindName == null) {
          throw ArgumentError.value(null, 'kind', 'required');
        }
        String? shown;
        if (a.get<bool>('useShownPhoto') ?? false) {
          final jpeg = shownPhoto.take(a.now);
          if (jpeg == null) {
            throw ArgumentError.value(
              true,
              'useShownPhoto',
              'no photo was shown in this conversation; ask the traveler to '
                  'show it with the camera',
            );
          }
          shown = await _keepShown(book, jpeg, id);
        }
        await book.save(
          WalletItem(
            id: id,
            kind: WalletKind.values.byName(kindName),
            title: text('title', old?.title),
            holder: text('holder', old?.holder),
            validFrom: date('validFrom', old?.validFrom),
            validUntil: date('validUntil', old?.validUntil),
            used: old?.used ?? false,
            notes: text('notes', old?.notes),
            photo:
                shown ?? (a.has('photo') ? a.get<String>('photo') : old?.photo),
            order: old?.order,
            cancelledOn: old?.cancelledOn,
          ),
        );
        return ActionResult(
          facts: {'id': id, 'photoKept': ?(shown == null ? null : true)},
          show: Presentation(AppScreen.walletItem, id: id),
        );
      },
    ),
    AppAction(
      const ActionSpec(
        name: 'wallet.markUsed',
        description: 'Marks a wallet item as used, or not used.',
        risk: ActionRisk.commit,
        params: [
          _itemId,
          ParamSpec('used', ParamKind.flag, 'Used or not.', required: true),
        ],
      ),
      (a) async {
        final id = a.need<String>('itemId');
        final old = book.item(id);
        if (old == null) throw ArgumentError.value(id, 'itemId');
        final used = a.need<bool>('used');
        await book.save(
          WalletItem(
            id: old.id,
            kind: old.kind,
            title: old.title,
            holder: old.holder,
            validFrom: old.validFrom,
            validUntil: old.validUntil,
            used: used,
            notes: old.notes,
            photo: old.photo,
            order: old.order,
            cancelledOn: old.cancelledOn,
          ),
        );
        return ActionResult(
          facts: {'id': id, 'used': used},
          show: Presentation(AppScreen.walletItem, id: id),
        );
      },
    ),
    AppAction(
      const ActionSpec(
        name: 'wallet.delete',
        description: 'Deletes a wallet item, its photo and its backup copies.',
        risk: ActionRisk.commit,
        params: [_itemId],
      ),
      (a) async {
        final id = a.need<String>('itemId');
        if (book.item(id) == null) throw ArgumentError.value(id, 'itemId');
        await book.delete(id);
        return const ActionResult(
          facts: {'deleted': true},
          show: Presentation(AppScreen.wallet),
        );
      },
    ),
    AppAction(
      const ActionSpec(
        name: 'wallet.discardSetAside',
        description:
            'Deletes the copy of unreadable wallet data kept on the phone '
            'after a recovery.',
        risk: ActionRisk.commit,
      ),
      (_) async {
        await book.discardSetAside();
        return const ActionResult(show: Presentation(AppScreen.wallet));
      },
    ),
  ];
}

// ---------------------------------------------------------------- rides

/// WSF-02: ride records are saved and deleted only on the traveler's tap;
/// Lina lists them and opens the page.
List<AppAction> rideActions(RideBook book) => [
  AppAction(
    const ActionSpec(
      name: 'ride.list',
      description:
          'Lists the ride records (taxi or ride-hail: number plate, car, '
          'time, where the traveler got in, whether the driver\'s ID card '
          'was photographed), newest first, and opens the page where the traveler '
          'records a ride before getting in.',
      risk: ActionRisk.look,
    ),
    (_) async => ActionResult(
      facts: {
        'rides': [
          for (final r in book.rides)
            {
              'id': r.id,
              'plate': r.plate,
              'car': r.car,
              'at': r.at.toIso8601String(),
              if (r.place.isNotEmpty) 'place': r.place,
              'driverIdPhoto': r.idPhoto != null,
            },
        ],
      },
      show: const Presentation(AppScreen.rides),
    ),
  ),
  AppAction(
    const ActionSpec(
      name: 'ride.save',
      description:
          'Saves a ride record (screens only: it needs the plate '
          'the traveler confirmed).',
      risk: ActionRisk.commit,
      params: [
        ParamSpec('rideId', ParamKind.text, 'The record.', required: true),
        ParamSpec(
          'plate',
          ParamKind.text,
          'Number plate.',
          required: true,
          sensitive: true,
        ),
        ParamSpec('car', ParamKind.text, 'Car.', sensitive: true),
        ParamSpec('driver', ParamKind.text, 'Driver.', sensitive: true),
        ParamSpec(
          'photo',
          ParamKind.text,
          'A kept photo\'s name.',
          nullable: true,
          sensitive: true,
        ),
        ParamSpec(
          'idPhoto',
          ParamKind.text,
          'A kept photo of the driver\'s ID card.',
          nullable: true,
          sensitive: true,
        ),
        ParamSpec(
          'place',
          ParamKind.text,
          'Where the traveler got in.',
          sensitive: true,
        ),
      ],
    ),
    (a) async {
      final id = a.need<String>('rideId');
      final plate = a.need<String>('plate').trim().toUpperCase();
      if (plate.isEmpty) throw ArgumentError.value(plate, 'plate', 'required');
      final old = book.ride(id);
      await book.save(
        RideRecord(
          id: id,
          plate: plate,
          at: old?.at ?? DateTime.now().toUtc(),
          car: (a.get<String>('car') ?? '').trim(),
          driver: (a.get<String>('driver') ?? '').trim(),
          photo: a.get<String>('photo'),
          idPhoto: a.get<String>('idPhoto'),
          place: (a.get<String>('place') ?? '').trim(),
        ),
      );
      return ActionResult(
        facts: {'id': id},
        show: Presentation(AppScreen.ride, id: id),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'ride.delete',
      description: 'Deletes a ride record and its photo.',
      risk: ActionRisk.commit,
      params: [
        ParamSpec('rideId', ParamKind.text, 'The record.', required: true),
      ],
    ),
    (a) async {
      final id = a.need<String>('rideId');
      if (book.ride(id) == null) throw ArgumentError.value(id, 'rideId');
      await book.delete(id);
      return const ActionResult(
        facts: {'deleted': true},
        show: Presentation(AppScreen.rides),
      );
    },
  ),
];

// ---------------------------------------------------------------- meeting point

/// KID-02: the parent sets or removes the meeting point with a tap; Lina can
/// say where it is and open the child cards.
List<AppAction> meetingPointActions(MeetingPointBook book) => [
  AppAction(
    const ActionSpec(
      name: 'meetingPoint.show',
      description:
          'Says the current meeting point (where the family meets if a child '
          'gets separated) and until when, and opens the child cards, which '
          'show it.  Use it to explain the meeting point simply to a child.',
      risk: ActionRisk.look,
    ),
    (_) async {
      final p = book.current;
      return ActionResult(
        facts: p == null
            ? const {'set': false}
            : {
                'set': true,
                'place': p.place,
                'note': p.note,
                'until': p.until.toIso8601String(),
              },
        show: const Presentation(AppScreen.childCards),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'meetingPoint.set',
      description:
          'Sets the meeting point (screens only: the parent picks '
          'the place and how long it lasts).',
      risk: ActionRisk.commit,
      params: [
        ParamSpec('pointId', ParamKind.text, 'The point.', required: true),
        ParamSpec(
          'place',
          ParamKind.text,
          'Where to meet.',
          required: true,
          sensitive: true,
        ),
        ParamSpec('note', ParamKind.text, 'How to find it.', sensitive: true),
        ParamSpec(
          'until',
          ParamKind.text,
          'When it ends, ISO 8601 with time zone.',
          required: true,
        ),
        ParamSpec(
          'photo',
          ParamKind.text,
          'A kept photo\'s name.',
          nullable: true,
          sensitive: true,
        ),
      ],
    ),
    (a) async {
      final place = a.need<String>('place').trim();
      if (place.isEmpty) throw ArgumentError.value(place, 'place', 'required');
      final until = DateTime.tryParse(a.need<String>('until'));
      if (until == null || !until.isAfter(DateTime.now())) {
        throw ArgumentError.value(a.get('until'), 'until', 'a future time');
      }
      await book.replaceWith(
        MeetingPoint(
          id: a.need<String>('pointId'),
          place: place,
          note: (a.get<String>('note') ?? '').trim(),
          until: until.toUtc(),
          photo: a.get<String>('photo'),
        ),
      );
      return const ActionResult(
        facts: {'set': true},
        show: Presentation(AppScreen.childCards),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'meetingPoint.clear',
      description: 'Removes the meeting point and its photo.',
      risk: ActionRisk.commit,
    ),
    (_) async {
      await book.eraseAll();
      return const ActionResult(
        facts: {'set': false},
        show: Presentation(AppScreen.childCards),
      );
    },
  ),
];

// ---------------------------------------------------------------- privacy

/// PRV-02: delete everything kept on this phone, on the traveler's tap.
/// Settings (language, text size, theme) stay: they say nothing about them.
List<AppAction> privacyActions({
  required TripBook trips,
  required MedicationBook medication,
  ChildCardBook? childCards,
  WalletBook? wallet,
  RideBook? rides,
  MeetingPointBook? meetingPoints,
  GuideProfile? guide,
}) => [
  AppAction(
    const ActionSpec(
      name: 'privacy.deleteAll',
      description:
          'Deletes everything kept on this phone: trips and travelers, wallet '
          'items, ride records and child cards with their photos, medicines '
          'and their '
          'reminders, what Lina remembers and the names chosen for her and '
          'the traveler, the check-in contact (a running check-in is ended '
          'first), the discreet SOS settings (a running share is ended '
          'first), shared trips (this phone stops sharing each one first), '
          'and the random install code the server counts use '
          'by.  Settings stay.  It cannot be undone.',
      risk: ActionRisk.commit,
    ),
    (_) async {
      // A running check-in is ended on the server first (SOL-01): otherwise
      // the contact would be e-mailed about a phone that deleted it.
      await (await CheckInBook.shared()).eraseAll(service: checkInService);
      // A discreet SOS share is ended on the server first too (WSF-01).
      await (await SosBook.shared()).eraseAll(service: sosService);
      // A conversation kept for continuing (WP-28) is forgotten too.
      pausedTalk = null;
      // Shared trips (GRP-01): this phone leaves each group first, so the
      // others see it gone; offline, the server deletes them when they end.
      if (groupSync case final g?) {
        await g.leaveAll();
      } else {
        final groups = await GroupBook.shared();
        for (final l in [...groups.links]) {
          await groups.remove(l.tripId);
        }
      }
      // Medicines first: their reminders are cancelled with them.
      await medication.eraseAll();
      await wallet?.eraseAll();
      await childCards?.eraseAll();
      await rides?.eraseAll();
      await meetingPoints?.eraseAll();
      await guide?.eraseAll();
      await trips.eraseAll();
      // The server sees only this random code; a new one is made when Lina
      // is next asked for.
      final prefs = await SharedPreferences.getInstance();
      await removeStored(prefs, WorkerClient.installKey);
      return const ActionResult(
        facts: {'deleted': true},
        show: Presentation(AppScreen.today),
      );
    },
  ),
];

// ---------------------------------------------------------------- Lina

const _nameParam = ParamSpec(
  'name',
  ParamKind.text,
  'The name; empty for none.',
  required: true,
  sensitive: true,
);

/// Lina's own settings (HUM-04).  Keeping something in mind is personal
/// data, so it waits for the traveler's tap; so does forgetting everything.
List<AppAction> guideActions(GuideProfile p) => [
  AppAction(
    const ActionSpec(
      name: 'guide.profile',
      description:
          'What Lina knows about herself and the traveler: her name, what '
          'she calls them, her tone and what she remembers.',
      risk: ActionRisk.look,
    ),
    (_) async => ActionResult(
      facts: {
        'name': p.name,
        'callMe': p.callMe,
        'tone': p.tone.name,
        'memories': [
          for (final m in p.memories) {'id': m.id, 'text': m.text},
        ],
      },
      show: const Presentation(AppScreen.guideProfile),
    ),
  ),
  AppAction(
    const ActionSpec(
      name: 'guide.keepInMind',
      description:
          'What the traveler asked Lina to keep in mind (an allergy, a diet, '
          'a need, a preference), without changing the screen.  Check it '
          'before suggesting food, places, activities or medicines.',
      risk: ActionRisk.look,
    ),
    (_) async => ActionResult(
      facts: {
        'keepInMind': [
          for (final m in p.memories) {'id': m.id, 'text': m.text},
        ],
      },
    ),
  ),
  AppAction(
    const ActionSpec(
      name: 'guide.setName',
      description: 'Renames Lina; an empty name gives her back her own.',
      risk: ActionRisk.change,
      params: [_nameParam],
    ),
    (a) async {
      final before = p.name;
      await p.setName(a.need<String>('name'));
      final after = p.name;
      return ActionResult(
        facts: {'name': after},
        show: const Presentation(AppScreen.guideProfile),
        undoable: () => p.name == after,
        undo: () async {
          if (p.name != after) return false;
          await p.setName(before);
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'guide.setCallMe',
      description: 'Sets the name Lina uses for the traveler; empty for none.',
      risk: ActionRisk.change,
      params: [_nameParam],
    ),
    (a) async {
      final before = p.callMe;
      await p.setCallMe(a.need<String>('name'));
      final after = p.callMe;
      return ActionResult(
        facts: {'callMe': after},
        show: const Presentation(AppScreen.guideProfile),
        undoable: () => p.callMe == after,
        undo: () async {
          if (p.callMe != after) return false;
          await p.setCallMe(before);
          return true;
        },
      );
    },
  ),
  AppAction(
    ActionSpec(
      name: 'guide.setTone',
      description: 'Sets how Lina talks.',
      risk: ActionRisk.change,
      params: [
        ParamSpec(
          'tone',
          ParamKind.choice,
          'The tone.',
          required: true,
          choices: [for (final t in GuideTone.values) t.name],
        ),
      ],
    ),
    (a) async {
      final before = p.tone;
      final after = GuideTone.values.byName(a.need<String>('tone'));
      await p.setTone(after);
      return ActionResult(
        facts: {'tone': after.name},
        show: const Presentation(AppScreen.guideProfile),
        undoable: () => p.tone == after,
        undo: () async {
          if (p.tone != after) return false;
          await p.setTone(before);
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'guide.remember',
      description:
          'Keeps something the traveler wants Lina to keep in mind, on this '
          'phone only (an allergy, a preference, a contact).',
      risk: ActionRisk.commit,
      params: [
        ParamSpec(
          'text',
          ParamKind.text,
          'What to remember, in the traveler\'s words.',
          required: true,
          sensitive: true,
        ),
      ],
    ),
    (a) async {
      final m = await p.remember(a.need<String>('text'), a.now);
      return ActionResult(
        facts: {'id': m.id},
        show: const Presentation(AppScreen.guideProfile),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'guide.forget',
      description: 'Forgets one thing Lina remembers.',
      risk: ActionRisk.change,
      params: [
        ParamSpec(
          'memoryId',
          ParamKind.text,
          'The id, from guide.profile.',
          required: true,
        ),
      ],
    ),
    (a) async {
      final id = a.need<String>('memoryId');
      final m = p.memory(id);
      if (m == null) throw ArgumentError.value(id, 'memoryId');
      final index = p.memories.indexOf(m);
      await p.forget(id);
      return ActionResult(
        facts: const {'forgotten': true},
        show: const Presentation(AppScreen.guideProfile),
        undoable: () => p.memory(id) == null,
        undo: () async {
          if (p.memory(id) != null) return false;
          await p.restore(m, index);
          return true;
        },
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'guide.discardSetAside',
      description:
          'Deletes the copy of unreadable profile data kept on the phone '
          'after a recovery.',
      risk: ActionRisk.commit,
    ),
    (_) async {
      await p.discardSetAside();
      return const ActionResult(show: Presentation(AppScreen.guideProfile));
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'guide.forgetAll',
      description: 'Forgets everything Lina remembers.',
      risk: ActionRisk.commit,
    ),
    (_) async {
      await p.forgetAll();
      return const ActionResult(
        facts: {'forgotten': true},
        show: Presentation(AppScreen.guideProfile),
      );
    },
  ),
];

/// Writes the shown photo to a temporary file for the Wallet to copy, then
/// removes the temporary file.
Future<String> _keepShown(WalletBook book, Uint8List jpeg, String id) async {
  final dir = await Directory.systemTemp.createTemp('shown');
  try {
    final file = File('${dir.path}/ticket.jpg');
    await file.writeAsBytes(jpeg, flush: true);
    return await book.keepPhoto(file.path, id);
  } finally {
    try {
      await dir.delete(recursive: true);
    } on Object {
      // The system clears its temporary folder anyway.
    }
  }
}
