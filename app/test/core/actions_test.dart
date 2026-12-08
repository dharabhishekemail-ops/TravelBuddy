import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/core/actions.dart';

final now = DateTime.utc(2027, 4, 1, 10);

ActionGate gate() => ActionGate(
  approvedSellers: {
    'smart-ex': {'smart-ex.jp'},
  },
);

void main() {
  test('UC-15: instructions inside a scanned ticket cause zero actions', () {
    final g = gate();
    for (final action in <ProposedAction>[
      const ShareLocation('stranger', Duration(hours: 1)),
      const ChangeSetting('offers', 'on'),
      OpenCheckout(Uri.parse('https://smart-ex.jp/buy'), 'smart-ex'),
      const ShowCard('ticket'),
    ]) {
      final d = g.evaluate(
        ActionRequest(action, ActionOrigin.untrustedContent),
        now: now,
      );
      expect(d, isA<Refused>(), reason: action.fingerprint);
    }
  });

  test('model proposals of consequential actions need a confirmation for that exact action', () {
    final g = gate();
    const share = ShareLocation('mum', Duration(hours: 2));
    final ask = g.evaluate(
      const ActionRequest(share, ActionOrigin.model),
      now: now,
    );
    expect(ask, isA<NeedsConfirmation>());
    final c = (ask as NeedsConfirmation).confirmation;

    // A confirmation for a different action is refused.
    const other = ShareLocation('stranger', Duration(hours: 2));
    expect(
      g.evaluate(
        const ActionRequest(other, ActionOrigin.model),
        now: now,
        confirmationId: c.id,
      ),
      isA<Refused>(),
    );
  });

  test('a confirmation works once and expires', () {
    final g = gate();
    const dial = OpenDialer('110');
    final c = (g.evaluate(
      const ActionRequest(dial, ActionOrigin.model),
      now: now,
    ) as NeedsConfirmation).confirmation;
    expect(
      g.evaluate(
        const ActionRequest(dial, ActionOrigin.model),
        now: now,
        confirmationId: c.id,
      ),
      isA<Allowed>(),
    );
    // Replayed: refused (no duplicate action).
    expect(
      g.evaluate(
        const ActionRequest(dial, ActionOrigin.model),
        now: now,
        confirmationId: c.id,
      ),
      isA<Refused>(),
    );
    // Expired: asks again.
    final c2 = (g.evaluate(
      const ActionRequest(dial, ActionOrigin.model),
      now: now,
    ) as NeedsConfirmation).confirmation;
    final late = now.add(const Duration(minutes: 3));
    expect(
      g.evaluate(
        const ActionRequest(dial, ActionOrigin.model),
        now: late,
        confirmationId: c2.id,
      ),
      isA<NeedsConfirmation>(),
    );
  });

  test('a traveler tap is its own confirmation; cards need none', () {
    final g = gate();
    expect(
      g.evaluate(
        const ActionRequest(OpenDialer('119'), ActionOrigin.traveler),
        now: now,
      ),
      isA<Allowed>(),
    );
    expect(
      g.evaluate(
        const ActionRequest(ShowCard('map'), ActionOrigin.model),
        now: now,
      ),
      isA<Allowed>(),
    );
  });

  test('UC-31: checkout opens only approved sellers over https', () {
    final g = gate();
    for (final url in [
      'http://smart-ex.jp/buy',
      'https://smart-ex.jp.evil.example/buy',
      'https://other.example/buy',
    ]) {
      expect(
        g.evaluate(
          ActionRequest(
            OpenCheckout(Uri.parse(url), 'smart-ex'),
            ActionOrigin.traveler,
          ),
          now: now,
        ),
        isA<Refused>(),
        reason: url,
      );
    }
    expect(
      g.evaluate(
        ActionRequest(
          OpenCheckout(Uri.parse('https://smart-ex.jp/buy'), 'smart-ex'),
          ActionOrigin.traveler,
        ),
        now: now,
      ),
      isA<Allowed>(),
    );
  });
}
