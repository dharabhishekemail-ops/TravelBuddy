import 'provenance.dart';

/// Bounded retries (DAT-05, NFR-04): attempt n waits base * 2^(n-1), capped.
class RetryPolicy {
  const RetryPolicy({
    this.maxAttempts = 3,
    this.baseDelay = const Duration(seconds: 1),
    this.maxDelay = const Duration(seconds: 8),
  });

  final int maxAttempts;
  final Duration baseDelay;
  final Duration maxDelay;

  /// Delay before attempt [attempt] (1-based); null when no attempt remains.
  Duration? delayBefore(int attempt) {
    if (attempt < 1 || attempt > maxAttempts) return null;
    if (attempt == 1) return Duration.zero;
    final ms = baseDelay.inMilliseconds * (1 << (attempt - 2));
    return Duration(milliseconds: ms.clamp(0, maxDelay.inMilliseconds));
  }
}

/// Last known values, so the traveler keeps the trip and ticket offline
/// (DAT-05).  Values keep their source and times; reading one after its
/// expiry presents it as cached, never live.
class FactCache {
  final Map<String, Sourced<Object?>> _values = {};

  void put(String key, Sourced<Object?> value) {
    if (value.isKnown) _values[key] = value;
  }

  Sourced<T>? get<T>(String key) {
    final v = _values[key];
    if (v == null) return null;
    return Sourced<T>(
      value: v.value as T,
      status: v.status,
      source: v.source!,
      providerTime: v.providerTime,
      retrievedAt: v.retrievedAt,
      expiresAt: v.expiresAt,
    );
  }

  /// Fetches with bounded retries.  On success the value is cached.  When
  /// every attempt fails, returns the last known value marked cached, or
  /// unknown with the reason (DAT-05 accept: live queries resume after
  /// reconnecting, stale results keep their status).
  Future<Sourced<T>> fetch<T>(
    String key,
    Future<Sourced<T>> Function() load, {
    RetryPolicy policy = const RetryPolicy(),
    Future<void> Function(Duration) wait = _noWait,
  }) async {
    for (var attempt = 1; ; attempt++) {
      final delay = policy.delayBefore(attempt);
      if (delay == null) break;
      if (delay > Duration.zero) await wait(delay);
      try {
        final v = await load();
        put(key, v);
        return v;
      } catch (_) {
        continue;
      }
    }
    final last = get<T>(key);
    return last?.asCached() ??
        const Sourced.unknown('Not available offline and never fetched.');
  }

  static Future<void> _noWait(Duration _) async {}
}
