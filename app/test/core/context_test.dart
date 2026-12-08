import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/core/context.dart';

Duration m(int minutes) => Duration(minutes: minutes);

const haneda = PlaceCandidate(
  id: 'hnd',
  name: 'Tokyo Haneda',
  code: 'HND',
  countryIso2: 'JP',
);
const narita = PlaceCandidate(
  id: 'nrt',
  name: 'Tokyo Narita',
  code: 'NRT',
  countryIso2: 'JP',
);

void main() {
  test(
    'DAT-01: two airports for one city resolve by the ticket or one question',
    () {
      final byTicket = resolvePlace([haneda, narita], ticketCode: 'nrt');
      expect((byTicket as Single).value, narita);
      final ask = resolvePlace([haneda, narita], tripCountry: 'JP');
      expect(ask, isA<Clarify<PlaceCandidate>>());
      expect((ask as Clarify).options, hasLength(2));
      expect(resolvePlace(const []), isA<NoMatch<PlaceCandidate>>());
    },
  );

  test('X01: 20 minutes to board, the 38-minute sushi stop stays hidden', () {
    const sushi = Suggestion(
      'sushi',
      SuggestionKind.promotion,
      detour: DetourPlan(
        walkThere: Duration(minutes: 4),
        queue: Duration(minutes: 8),
        activity: Duration(minutes: 12),
        walkBack: Duration(minutes: 4),
        buffer: Duration(minutes: 10),
      ),
    );
    expect(sushi.detour!.total, m(38));
    const directions = Suggestion('platform', SuggestionKind.itinerary);
    final out = arrange([
      sushi,
      directions,
    ], Moment(timeToNextCommitment: m(20), offersOptedIn: true));
    expect(out.map((s) => s.id), ['platform']);
  });

  test(
    'X23: an offer that fit (29 in 40) is dropped when 42 are needed in 37',
    () {
      Suggestion offer(int walkBack) => Suggestion(
        'offer',
        SuggestionKind.promotion,
        detour: DetourPlan(
          walkThere: m(4),
          queue: m(5),
          activity: m(8),
          walkBack: Duration(minutes: walkBack),
          buffer: m(8),
        ),
      );
      final before = arrange([
        offer(4),
      ], Moment(timeToNextCommitment: m(40), offersOptedIn: true));
      expect(before.single.id, 'offer');
      final after = arrange([
        offer(17),
      ], Moment(timeToNextCommitment: m(37), offersOptedIn: true));
      expect(after, isEmpty);
    },
  );

  test('ADV-02: unknown queue, no opt-in, a minor or a safety event keep the offer silent', () {
    final unknownQueue = Suggestion(
      'o',
      SuggestionKind.promotion,
      detour: DetourPlan(
        walkThere: m(2),
        queue: null,
        activity: m(5),
        walkBack: m(2),
        buffer: m(5),
      ),
    );
    expect(
      arrange([
        unknownQueue,
      ], Moment(timeToNextCommitment: m(25), offersOptedIn: true)),
      isEmpty,
    );
    const fine = Suggestion('o', SuggestionKind.promotion);
    expect(arrange([fine], const Moment(offersOptedIn: false)), isEmpty);
    expect(
      arrange([fine], const Moment(offersOptedIn: true, isMinor: true)),
      isEmpty,
    );
    expect(
      arrange([
        fine,
      ], const Moment(offersOptedIn: true, safetyEventActive: true)),
      isEmpty,
    );
    expect(arrange([fine], const Moment(offersOptedIn: true)), hasLength(1));
  });

  test('DAT-07: safety first, itinerary before stories; a story yields to a tight departure (X22)', () {
    final story = Suggestion(
      'story',
      SuggestionKind.discovery,
      detour: DetourPlan(
        walkThere: m(0),
        queue: m(0),
        activity: m(6),
        walkBack: m(0),
        buffer: m(5),
      ),
    );
    const alert = Suggestion('get-off', SuggestionKind.itinerary);
    const sos = Suggestion('closure', SuggestionKind.safety);
    final leisure = arrange([story, alert, sos], const Moment());
    expect(leisure.map((s) => s.id), ['closure', 'get-off', 'story']);
    final tight = arrange([story, alert], Moment(timeToNextCommitment: m(8)));
    expect(tight.map((s) => s.id), ['get-off']);
  });
}
