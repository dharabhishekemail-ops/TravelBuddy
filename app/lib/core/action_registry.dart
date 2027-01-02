/// One set of actions for the screens and for Lina (HUM-03, DAT-04).
///
/// Everything the app can do is declared here once: a name, typed inputs, a
/// description the conversation model reads, a risk level and the code that
/// runs it.  A button and a request to Lina run the same [AppAction], with the
/// same checks, so what she says and what the screen shows cannot differ.
///
/// The [ActionGate] still decides: content never acts, and a *commit* action
/// (deleting, sharing, changing a setting) that the model asks for is only
/// prepared; the traveler's tap runs it.
library;

import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import 'actions.dart';

/// How much an action may do without the traveler's tap.
enum ActionRisk {
  /// Shows or reads something; runs at once.
  look,

  /// Changes the traveler's data in a way Undo reverses; runs at once and is
  /// marked as Lina's when she ran it.
  change,

  /// Deletes, shares, contacts someone or changes a setting; Lina prepares
  /// it and only the traveler's tap runs it.
  commit,
}

enum ParamKind { text, date, choice, flag, number, textList }

/// One input of an action.
class ParamSpec {
  const ParamSpec(
    this.name,
    this.kind,
    this.description, {
    this.required = false,
    this.nullable = false,
    this.choices = const [],
    this.sensitive = false,
  });

  final String name;
  final ParamKind kind;
  final String description;
  final bool required;

  /// An explicit null clears the value (for example a trip's dates).
  final bool nullable;
  final List<String> choices;

  /// Personal details (a child's name, a phone number): used to run the
  /// action, never kept in the action history.
  final bool sensitive;

  static final _date = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  /// Checks [raw]; throws [FormatException] with a message for the model.
  Object? check(Object? raw) {
    if (raw == null) {
      if (nullable) return null;
      throw FormatException('$name must not be empty');
    }
    switch (kind) {
      case ParamKind.text:
        if (raw is! String) throw FormatException('$name must be text');
        return raw;
      case ParamKind.date:
        if (raw is! String || !_date.hasMatch(raw)) {
          throw FormatException('$name must be a date like 2027-04-12');
        }
        final d = DateTime.tryParse(raw);
        // 2027-02-30 parses to March: refuse it.
        if (d == null || d.toIso8601String().substring(0, 10) != raw) {
          throw FormatException('$name is not a real date');
        }
        return raw;
      case ParamKind.choice:
        if (raw is! String || !choices.contains(raw)) {
          throw FormatException('$name must be one of ${choices.join(', ')}');
        }
        return raw;
      case ParamKind.flag:
        if (raw is! bool) throw FormatException('$name must be true or false');
        return raw;
      case ParamKind.number:
        if (raw is! num || !raw.isFinite) {
          throw FormatException('$name must be a number');
        }
        return raw.toDouble();
      case ParamKind.textList:
        if (raw is! List || raw.any((e) => e is! String)) {
          throw FormatException('$name must be a list of text');
        }
        return List<String>.unmodifiable(raw.cast<String>());
    }
  }

  Map<String, Object?> toSchema() => {
    'type': switch (kind) {
      ParamKind.flag => 'boolean',
      ParamKind.number => 'number',
      ParamKind.textList => 'array',
      _ => 'string',
    },
    if (kind == ParamKind.textList) 'items': {'type': 'string'},
    if (kind == ParamKind.date) 'format': 'date',
    if (kind == ParamKind.choice) 'enum': choices,
    if (nullable) 'nullable': true,
    'description': description,
  };
}

class ActionSpec {
  const ActionSpec({
    required this.name,
    required this.description,
    required this.risk,
    this.params = const [],
    this.mergeRepeats = false,
  });

  /// Repeats one after another are one history entry (a slider being
  /// dragged), so they never push an Undo out of the history.
  final bool mergeRepeats;

  /// `area.verb`, for example `trip.setActive`.
  final String name;

  /// What it does, for the conversation model.
  final String description;
  final ActionRisk risk;
  final List<ParamSpec> params;

  /// Checks [args]; unknown or missing inputs are errors.
  Map<String, Object?> check(Map<String, Object?> args) {
    final known = {for (final p in params) p.name: p};
    for (final k in args.keys) {
      if (!known.containsKey(k)) throw FormatException('unknown input $k');
    }
    final out = <String, Object?>{};
    for (final p in params) {
      if (!args.containsKey(p.name)) {
        if (p.required) throw FormatException('${p.name} is required');
        continue;
      }
      out[p.name] = p.check(args[p.name]);
    }
    return out;
  }

  /// The function declaration the conversation model receives.
  Map<String, Object?> toToolDeclaration() => {
    'name': name,
    'description':
        '$description${risk == ActionRisk.commit ? ' The traveler must tap to confirm; say it is prepared, not done.' : ''}',
    'parameters': {
      'type': 'object',
      'properties': {for (final p in params) p.name: p.toSchema()},
      'required': [
        for (final p in params)
          if (p.required) p.name,
      ],
    },
  };
}

/// The screens an action result can open (UX-01).
enum AppScreen {
  today,
  trips,
  trip,
  wallet,
  help,
  medicines,
  medicine,
  childCards,
  childCard,

  /// One wallet item: the original, its details and its standing.
  walletItem,

  /// A trip's shared costs (GRP-02).
  expenses,

  /// The plan Lina researched for a trip (AGT-01, AGT-02).
  tripPlan,

  /// Ride records (WSF-02), and one of them.
  rides,
  ride,
  interpreter,
  guide,
  guideProfile,
  settings,

  /// One country's coverage card: emergency numbers, languages, time zones.
  country,

  /// Where the traveler is now (location.here).
  here,

  /// A lost wallet, cards or passport: the steps, in order (SAF-02).
  lost,
  family,

  /// The check-in timer (SOL-01).
  checkIn,

  /// Sharing a trip with companions' phones (GRP-01).
  sharedTrip,
  groupWhere,
  groupVote,
  arrival,
  directions,
  place,

  /// Flight fares from the last search (WP-39), and one fare's review.
  flights,
  flightOffer,
  stays,
  stayRooms,
}

/// What the screen shows for a result: Lina's words describe this.
class Presentation {
  const Presentation(this.screen, {this.id});
  final AppScreen screen;
  final String? id;

  @override
  bool operator ==(Object other) =>
      other is Presentation && other.screen == screen && other.id == id;

  @override
  int get hashCode => Object.hash(screen, id);
}

class ActionResult {
  const ActionResult({
    this.facts = const {},
    this.show,
    this.undo,
    this.undoable,
  });

  /// Plain facts about the result, for Lina to put into words; never shown
  /// to the traveler as they are.
  final Map<String, Object?> facts;
  final Presentation? show;

  /// Reverses a *change*; null when there is nothing to reverse.  Answers
  /// false, changing nothing, when the item has changed since: Undo never
  /// overwrites a later edit.
  final Future<bool> Function()? undo;

  /// Whether [undo] still applies (the item is unchanged since).
  final bool Function()? undoable;
}

/// The inputs of one run, checked against the spec.
class ActionArgs {
  const ActionArgs(this.values, this.now);
  final Map<String, Object?> values;
  final DateTime now;

  bool has(String name) => values.containsKey(name);
  T? get<T>(String name) => values[name] as T?;
  T need<T>(String name) => values[name] as T;
}

typedef ActionRun = Future<ActionResult> Function(ActionArgs args);

class AppAction {
  const AppAction(this.spec, this.run);
  final ActionSpec spec;
  final ActionRun run;
}

/// One action that ran.
class ActionRecord {
  ActionRecord({
    required this.name,
    required this.args,
    required this.origin,
    required this.at,
    required this.result,
  });

  final String name;
  final Map<String, Object?> args;
  final ActionOrigin origin;
  final DateTime at;
  final ActionResult result;
  bool undone = false;

  /// Lina ran it: the screen marks it as hers.
  bool get byGuide => origin == ActionOrigin.model;

  /// Undo is offered only while it still applies.
  bool get canUndo =>
      result.undo != null && !undone && (result.undoable?.call() ?? true);
}

sealed class ActionOutcome {
  const ActionOutcome();
}

class ActionDone extends ActionOutcome {
  const ActionDone(this.record, this.facts);
  final ActionRecord record;

  /// The result's facts, for the caller only: the history keeps none.
  final Map<String, Object?> facts;
}

/// Prepared for the traveler's tap; nothing has happened yet.
class ActionNeedsTap extends ActionOutcome {
  const ActionNeedsTap(this.name, this.args, this.confirmation);
  final String name;
  final Map<String, Object?> args;
  final Confirmation confirmation;
}

/// No such action: Lina says she cannot do it yet.
class ActionUnknown extends ActionOutcome {
  const ActionUnknown(this.name);
  final String name;
}

class ActionInvalid extends ActionOutcome {
  const ActionInvalid(this.message);
  final String message;
}

class ActionRefused extends ActionOutcome {
  const ActionRefused(this.reason);
  final String reason;
}

class ActionFailed extends ActionOutcome {
  const ActionFailed(this.error);
  final Object error;
}

class ActionRegistry extends ChangeNotifier {
  ActionRegistry({ActionGate? gate, DateTime Function()? clock})
    : _gate = gate ?? ActionGate(approvedSellers: const {}),
      _clock = clock ?? DateTime.now;

  final ActionGate _gate;
  final DateTime Function() _clock;
  final Map<String, AppAction> _actions = {};
  final List<ActionRecord> _recent = [];

  /// Told what a result of [invoke] names, so the screen follows what Lina
  /// did (UX-01).  A tap through [perform] is not: the traveler is already
  /// on the screen they tapped.
  void Function(Presentation show)? onShow;

  static const keep = 30;
  static final _name = RegExp(r'^[a-z][a-zA-Z]*\.[a-z][a-zA-Z]*$');

  void register(AppAction action) {
    final name = action.spec.name;
    if (!_name.hasMatch(name)) throw ArgumentError.value(name, 'name');
    if (_actions.containsKey(name)) throw StateError('$name registered twice');
    _actions[name] = action;
  }

  void registerAll(Iterable<AppAction> actions) => actions.forEach(register);

  List<ActionSpec> get specs => [for (final a in _actions.values) a.spec];
  ActionSpec? spec(String name) => _actions[name]?.spec;

  /// Latest first.
  List<ActionRecord> get recent => List.unmodifiable(_recent.reversed);

  /// What the conversation model may call.
  List<Map<String, Object?>> toolDeclarations() => [
    for (final a in _actions.values) a.spec.toToolDeclaration(),
  ];

  /// A request from Lina (or any origin): checked, gated, then run.  Never
  /// throws.
  Future<ActionOutcome> invoke(
    String name,
    Map<String, Object?> args, {
    required ActionOrigin origin,
    String? confirmationId,
    DateTime? now,
  }) async {
    _gate.prune(now ?? _clock());
    final action = _actions[name];
    if (action == null) return ActionUnknown(name);
    final Map<String, Object?> checked;
    try {
      checked = action.spec.check(args);
    } on FormatException catch (e) {
      return ActionInvalid(e.message);
    }
    final at = now ?? _clock();
    final decision = _gate.evaluate(
      ActionRequest(
        RunAction(name, _canonical(checked), commit: _isCommit(action)),
        origin,
      ),
      now: at,
      confirmationId: confirmationId,
    );
    switch (decision) {
      case Refused(:final reason):
        return ActionRefused(reason);
      case NeedsConfirmation(:final confirmation):
        return ActionNeedsTap(name, checked, confirmation);
      case Allowed():
        break;
    }
    try {
      final (record, result) = await _run(action, checked, origin, at);
      final show = result.show;
      if (show != null) onShow?.call(show);
      return ActionDone(record, result.facts);
    } on ArgumentError catch (e) {
      return ActionInvalid('${e.message}');
    } catch (e) {
      return ActionFailed(e);
    }
  }

  /// A tap on a screen: the tap is the confirmation.  Errors reach the
  /// screen as they are (for example StorageRefused), so it can say so.
  Future<ActionResult> perform(
    String name,
    Map<String, Object?> args, {
    DateTime? now,
  }) async {
    _gate.prune(now ?? _clock());
    final action = _actions[name];
    if (action == null) throw StateError('No action $name');
    final checked = action.spec.check(args);
    final (_, result) = await _run(
      action,
      checked,
      ActionOrigin.traveler,
      now ?? _clock(),
    );
    return result;
  }

  /// Reverses [record]; false when it cannot be.
  Future<bool> undo(ActionRecord record) async {
    final undo = record.result.undo;
    if (undo == null || !record.canUndo) return false;
    if (!await undo()) return false;
    record.undone = true;
    notifyListeners();
    return true;
  }

  bool _isCommit(AppAction a) => a.spec.risk == ActionRisk.commit;

  Future<(ActionRecord, ActionResult)> _run(
    AppAction action,
    Map<String, Object?> args,
    ActionOrigin origin,
    DateTime at,
  ) async {
    final result = await action.run(ActionArgs(args, at));
    final record = ActionRecord(
      name: action.spec.name,
      args: {
        for (final p in action.spec.params)
          if (args.containsKey(p.name))
            p.name: p.sensitive ? '…' : args[p.name],
      },
      origin: origin,
      at: at,
      // Facts can name people or medicines: the history keeps none.
      result: ActionResult(
        show: result.show,
        undo: result.undo,
        undoable: result.undoable,
      ),
    );
    final last = _recent.lastOrNull;
    if (action.spec.mergeRepeats &&
        last != null &&
        last.name == record.name &&
        last.origin == origin) {
      _recent.removeLast();
    }
    _recent.add(record);
    if (_recent.length > keep) _recent.removeAt(0);
    notifyListeners();
    return (record, result);
  }

  static String _canonical(Map<String, Object?> args) => jsonEncode(
    Map.fromEntries(
      args.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    ),
  );
}

/// The app's actions, for every screen below it.
class ActionScope extends InheritedWidget {
  const ActionScope({super.key, required this.registry, required super.child});

  final ActionRegistry registry;

  static ActionRegistry of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ActionScope>();
    assert(scope != null, 'ActionScope not found above this widget');
    return scope!.registry;
  }

  @override
  bool updateShouldNotify(ActionScope old) => old.registry != registry;
}
