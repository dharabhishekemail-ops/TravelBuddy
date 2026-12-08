import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/core/provenance.dart';

const jr = Source(
  id: 'jr-central',
  name: 'JR Central',
  kind: SourceKind.operator,
);
const mlit = Source(
  id: 'mlit',
  name: 'Japan MLIT',
  kind: SourceKind.officialAuthority,
);
const blog = Source(
  id: 'blog',
  name: 'Travel blog',
  kind: SourceKind.thirdParty,
);
const model = Source(id: 'model', name: 'AI model', kind: SourceKind.model);
const timetable = Source(
  id: 'tt',
  name: 'Timetable feed',
  kind: SourceKind.operator,
);

final t0 = DateTime.utc(2027, 4, 1, 1, 0);

void main() {
  test(
    'DAT-02: an expired live update is presented as last known, never live',
    () {
      final platform = Sourced(
        value: '14',
        status: FactStatus.live,
        source: jr,
        providerTime: t0,
        expiresAt: t0.add(const Duration(minutes: 5)),
      );
      expect(
        platform.statusAt(t0.add(const Duration(minutes: 1))),
        FactStatus.live,
      );
      final later = t0.add(const Duration(minutes: 6));
      expect(platform.statusAt(later), FactStatus.cached);
      expect(platform.isStaleAt(later), isTrue);
      // A scheduled time stays scheduled.
      final departure = Sourced(
        value: '10:40',
        status: FactStatus.scheduled,
        source: timetable,
      );
      expect(departure.statusAt(later), FactStatus.scheduled);
    },
  );

  test('DAT-03: a current official update beats an old third-party result', () {
    final old = Sourced(
      value: 'running',
      status: FactStatus.cached,
      source: blog,
      providerTime: t0.subtract(const Duration(hours: 3)),
    );
    final official = Sourced(
      value: 'cancelled',
      status: FactStatus.live,
      source: jr,
      providerTime: t0,
      expiresAt: t0.add(const Duration(minutes: 10)),
    );
    final r = resolveReports([old, official], FactCategory.railOperations, t0);
    expect(r.chosen.value, 'cancelled');
    expect(r.chosen.source, jr);
    expect(r.hasConflict, isTrue);
  });

  test('DAT-03: authority outranks operator; newer wins between equals', () {
    final a = Sourced(
      value: 'A',
      status: FactStatus.live,
      source: jr,
      providerTime: t0,
    );
    final b = Sourced(
      value: 'B',
      status: FactStatus.live,
      source: mlit,
      providerTime: t0.subtract(const Duration(minutes: 1)),
    );
    expect(
      resolveReports([a, b], FactCategory.emergency, t0).chosen.value,
      'B',
    );
    const jr2 = Source(
      id: 'jr-east',
      name: 'JR East',
      kind: SourceKind.operator,
    );
    final c = Sourced(
      value: 'C',
      status: FactStatus.live,
      source: jr2,
      providerTime: t0.add(const Duration(minutes: 1)),
    );
    expect(
      resolveReports([a, c], FactCategory.railOperations, t0).chosen.value,
      'C',
    );
  });

  test(
    'NFR-02, UC-14: a model guess never answers rail or emergency facts',
    () {
      final guess = Sourced(
        value: '11',
        status: FactStatus.estimated,
        source: model,
      );
      final r = resolveReports([guess], FactCategory.railOperations, t0);
      expect(r.chosen.isKnown, isFalse);
      expect(r.chosen.reason, isNotEmpty);
      // A story may come from the model, labelled with its source.
      final story = resolveReports([guess], FactCategory.general, t0);
      expect(story.chosen.source, model);
    },
  );

  test(
    'a valid report beats an expired one even from a less trusted source',
    () {
      final expired = Sourced(
        value: '3',
        status: FactStatus.live,
        source: jr,
        expiresAt: t0.subtract(const Duration(minutes: 1)),
      );
      final valid = Sourced(value: '4', status: FactStatus.live, source: blog);
      expect(
        resolveReports(
          [expired, valid],
          FactCategory.railOperations,
          t0,
        ).chosen.value,
        '4',
      );
    },
  );

  test('X03 / DAT-06: a feed without platforms never yields a platform', () {
    const feed = ProviderCoverage(timetable, {'departure', 'status'});
    final dep = feed.field<String>(
      'departure',
      '10:40',
      status: FactStatus.scheduled,
    );
    final platform = feed.field<String>(
      'platform',
      '4',
      status: FactStatus.live,
    );
    expect(dep.value, '10:40');
    expect(platform.isKnown, isFalse);
    expect(platform.reason, contains('does not provide platform'));
    final omitted = feed.field<String>('status', null, status: FactStatus.live);
    expect(omitted.isKnown, isFalse);
  });
}
