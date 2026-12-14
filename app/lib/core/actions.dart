/// Typed actions and the gate every action passes (DAT-04, UC-15).
///
/// Model output never acts.  It proposes one of the typed [ProposedAction]s;
/// the [ActionGate] decides.  Text from tickets, web pages, OCR or merchant
/// content is data: an action whose origin is such content is refused, so a
/// scanned ticket that says "share your location" causes nothing.
library;

/// Where a proposed action came from.
enum ActionOrigin {
  /// The traveler tapped or said it directly; the tap is the confirmation.
  traveler,

  /// Deterministic app logic, such as a scheduled reminder.
  appLogic,

  /// The conversation model proposed it.
  model,

  /// Text inside a document, web page, OCR result or merchant record.
  untrustedContent,
}

sealed class ProposedAction {
  const ProposedAction();

  /// Spends money, shares data, contacts someone or changes a setting.
  bool get consequential;

  /// A canonical description; a confirmation is bound to exactly this.
  String get fingerprint;
}

/// Opens an in-app card: map, ticket, checklist, whiteboard (UX-01).
class ShowCard extends ProposedAction {
  const ShowCard(this.card, [this.ref]);
  final String card;
  final String? ref;
  @override
  bool get consequential => false;
  @override
  String get fingerprint => 'show:$card:${ref ?? ''}';
}

/// Opens an external checkout or booking page (WAL-04).
class OpenCheckout extends ProposedAction {
  const OpenCheckout(this.url, this.sellerId);
  final Uri url;
  final String sellerId;
  @override
  bool get consequential => true;
  @override
  String get fingerprint => 'checkout:$sellerId:$url';
}

/// Opens the phone's dialer with a number; the traveler still presses call.
class OpenDialer extends ProposedAction {
  const OpenDialer(this.number);
  final String number;
  @override
  bool get consequential => true;
  @override
  String get fingerprint => 'dial:$number';
}

/// Shares the traveler's position with a contact for a time (SAF-04).
class ShareLocation extends ProposedAction {
  const ShareLocation(this.contactId, this.duration);
  final String contactId;
  final Duration duration;
  @override
  bool get consequential => true;
  @override
  String get fingerprint => 'share:$contactId:${duration.inMinutes}';
}

/// Changes an app setting.
class ChangeSetting extends ProposedAction {
  const ChangeSetting(this.key, this.value);
  final String key;
  final String value;
  @override
  bool get consequential => true;
  @override
  String get fingerprint => 'setting:$key=$value';
}

/// A registered app action (core/action_registry.dart, HUM-03): a commit
/// action asked by the model needs the traveler's confirmation.
class RunAction extends ProposedAction {
  const RunAction(this.name, this.argsJson, {required this.commit});
  final String name;

  /// The checked inputs, keys sorted: a confirmation binds to exactly these.
  final String argsJson;
  final bool commit;
  @override
  bool get consequential => commit;
  @override
  String get fingerprint => 'run:$name:$argsJson';
}

class ActionRequest {
  const ActionRequest(this.action, this.origin);
  final ProposedAction action;
  final ActionOrigin origin;
}

/// A confirmation the traveler gave for one exact action, usable once and
/// only for a short time (UC-15: attempt-specific confirmation).
class Confirmation {
  const Confirmation({
    required this.id,
    required this.fingerprint,
    required this.expiresAt,
  });
  final String id;
  final String fingerprint;
  final DateTime expiresAt;
}

sealed class GateDecision {
  const GateDecision();
}

class Allowed extends GateDecision {
  const Allowed();
}

/// Ask the traveler; pass the returned confirmation back with the request.
class NeedsConfirmation extends GateDecision {
  const NeedsConfirmation(this.confirmation);
  final Confirmation confirmation;
}

class Refused extends GateDecision {
  const Refused(this.reason);
  final String reason;
}

class ActionGate {
  ActionGate({
    required this.approvedSellers,
    this.confirmationLifetime = const Duration(minutes: 2),
  });

  /// Seller ids whose checkout may be opened (WAL-04, UC-31).
  final Map<String, Set<String>> approvedSellers;
  final Duration confirmationLifetime;

  /// Confirmations still open.  A used or expired one is removed, so the
  /// inputs in its fingerprint are not kept.
  final Map<String, Confirmation> _issued = {};
  final Set<String> _spent = {};

  /// Expired ids, with only a hash of what they were for: enough to refuse
  /// one presented for another action, without keeping its inputs.
  final Map<String, int> _expired = {};

  /// Removes confirmations that have expired; the registry calls this on
  /// every action, so an abandoned one does not linger.
  void prune(DateTime now) => _issued.removeWhere((id, c) {
    final gone = !now.isBefore(c.expiresAt);
    if (gone) _expired[id] = c.fingerprint.hashCode;
    return gone;
  });
  int _counter = 0;

  GateDecision evaluate(
    ActionRequest request, {
    required DateTime now,
    String? confirmationId,
  }) {
    final action = request.action;
    if (request.origin == ActionOrigin.untrustedContent) {
      return const Refused('Instructions found in content are not followed.');
    }
    if (action is OpenCheckout) {
      final hosts = approvedSellers[action.sellerId];
      if (action.url.scheme != 'https' ||
          hosts == null ||
          !hosts.contains(action.url.host)) {
        return const Refused('Not an approved seller.');
      }
    }
    if (!action.consequential) return const Allowed();
    if (request.origin == ActionOrigin.traveler) return const Allowed();

    prune(now);
    if (confirmationId != null) {
      final expired = _expired.remove(confirmationId);
      if (expired != null) {
        _spent.add(confirmationId);
        if (expired != action.fingerprint.hashCode) {
          return const Refused('The confirmation was for a different action.');
        }
        // Expired: ask again, as for a fresh request.
        return _ask(action, now);
      }
      final c = _issued[confirmationId];
      if (c == null || _spent.contains(confirmationId)) {
        return const Refused('This confirmation was already used.');
      }
      if (c.fingerprint != action.fingerprint) {
        return const Refused('The confirmation was for a different action.');
      }
      _issued.remove(confirmationId);
      _spent.add(confirmationId);
      return const Allowed();
    }
    return _ask(action, now);
  }

  NeedsConfirmation _ask(ProposedAction action, DateTime now) {
    final c = Confirmation(
      id: 'confirm-${++_counter}',
      fingerprint: action.fingerprint,
      expiresAt: now.add(confirmationLifetime),
    );
    _issued[c.id] = c;
    return NeedsConfirmation(c);
  }
}
