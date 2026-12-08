import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/core/fact_cache.dart';
import 'package:travelbuddy/core/provenance.dart';

const jr = Source(id: 'jr', name: 'JR', kind: SourceKind.operator);

void main() {
  test('retry delays are bounded and capped', () {
    const p = RetryPolicy(maxAttempts: 5);
    expect(p.delayBefore(1), Duration.zero);
    expect(p.delayBefore(2), const Duration(seconds: 1));
    expect(p.delayBefore(3), const Duration(seconds: 2));
    expect(p.delayBefore(5), const Duration(seconds: 8));
    expect(p.delayBefore(6), isNull);
  });

  test(
    'DAT-05: offline after boarding, the last known value is shown as cached',
    () async {
      final cache = FactCache();
      final t0 = DateTime.utc(2027, 4, 1, 1);
      final live = Sourced(
        value: '14',
        status: FactStatus.live,
        source: jr,
        retrievedAt: t0,
        expiresAt: t0.add(const Duration(minutes: 5)),
      );
      var calls = 0;
      final first = await cache.fetch<String>('platform', () async {
        calls++;
        return live;
      });
      expect(first.status, FactStatus.live);

      final waits = <Duration>[];
      final offline = await cache.fetch<String>('platform', () async {
        calls++;
        throw StateError('offline');
      }, wait: (d) async => waits.add(d));
      expect(offline.value, '14');
      expect(offline.status, FactStatus.cached);
      expect(offline.retrievedAt, t0);
      expect(calls, 1 + 3);
      expect(waits, [const Duration(seconds: 1), const Duration(seconds: 2)]);
    },
  );

  test('never fetched and offline: unknown with a reason', () async {
    final r = await FactCache().fetch<String>(
      'x',
      () async => throw StateError('offline'),
    );
    expect(r.isKnown, isFalse);
    expect(r.reason, isNotEmpty);
  });
}
