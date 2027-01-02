/// Simulated Lina for BDD tests.  Stands in for the conversation model of
/// WP-11, which is not connected yet.  It does what that model is allowed to
/// do and nothing more: turn a request into calls of the app's actions
/// (ActionRegistry.invoke with origin `model`, the same tool declarations the
/// model gets), then put the returned facts into words.  Her reply may quote
/// only values the actions returned; every quoted value is listed in
/// [Reply.quoted], and the scenarios check each one is on screen.
///
/// What is simulated is only the understanding of the request (a fixed
/// phrase table in a few languages).  The actions, facts, gate, presenter and
/// screens are the real app.
library;

import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/trips/expenses_screen.dart' show formatMinor;

class Reply {
  Reply(
    this.text, {
    this.quoted = const [],
    this.outcome,
    this.answered = true,
  });

  final String text;

  /// The fact values her words contain; each must be visible on screen.
  final List<String> quoted;

  /// The last action outcome, when an action was called.
  final ActionOutcome? outcome;

  /// False when she says honestly that she cannot answer yet.
  final bool answered;
}

class SimLina {
  SimLina(this.actions);
  final ActionRegistry actions;

  /// What she says when nothing in the app can answer: never a guess.
  static const cannotYet =
      "I can't answer that yet: I only know your trips, medicines, child "
      'cards, emergency numbers and settings until my conversation service '
      'is connected.';

  Future<Map<String, Object?>?> _call(
    String name,
    Map<String, Object?> args,
    void Function(ActionOutcome) keep,
  ) async {
    final o = await actions.invoke(name, args, origin: ActionOrigin.model);
    keep(o);
    return o is ActionDone ? o.facts : null;
  }

  Future<Reply> ask(String request) async {
    final r = request.trim();
    ActionOutcome? last;
    void keep(ActionOutcome o) => last = o;

    RegExpMatch? m(String pattern) =>
        RegExp(pattern, caseSensitive: false, unicode: true).firstMatch(r);

    // Emergency numbers, in three languages (the model will handle all).
    final em =
        m(
          r"^what(?:'s| is| are) the (?:police|emergency|ambulance|fire) numbers?(?: in (.+?))?\??$",
        ) ??
        m(r'^(.+?)の緊急番号は？$') ??
        m(r'^(?:(.+?)-এ )?জরুরি নম্বর কত\?$');
    if (em != null) {
      final country = em.groupCount >= 1 ? em.group(1) : null;
      final facts = await _call('help.emergency', {
        if (country != null) 'country': _countryName(country),
      }, keep);
      if (facts == null) {
        return Reply("I don't have that country in my list.", outcome: last);
      }
      if (facts['known'] != true) {
        return Reply(
          facts['reason'] == 'no active trip'
              ? 'Tell me which country, or add a trip, and I will show its numbers.'
              : 'I have no checked emergency numbers for ${facts['country']}.',
          quoted: [if (facts['country'] != null) '${facts['country']}'],
          outcome: last,
        );
      }
      final lines = (facts['lines']! as List).cast<Map<String, Object?>>();
      final parts = [
        for (final l in lines)
          '${(l['services']! as List).join(' and ')} ${l['number']}',
      ];
      final date = '${facts['retrieved']}';
      return Reply(
        'In ${facts['country']}: ${parts.join(', ')}. '
        "${facts['reviewed'] == true ? 'Checked locally.' : 'From a public list of $date, not yet checked locally.'} "
        'Tap a number and your phone opens the dialer; you press call.',
        quoted: [
          '${facts['country']}',
          for (final l in lines) '${l['number']}',
          if (facts['reviewed'] != true) date,
        ],
        outcome: last,
      );
    }

    // Where am I (ACC-03): the phone's position, or the place the traveler
    // typed when location is not allowed; never a guess.
    if (m(r'^where am i\??$') != null) {
      final facts = await _call('location.here', {}, keep);
      if (facts?['known'] == true) {
        final place = '${facts!['place']}';
        return Reply('You are at $place.', quoted: [place], outcome: last);
      }
      return Reply(
        "I can't see where you are: TravelBuddy may not use your location. "
        'Tell me where you are, or type it on this screen.',
        outcome: last,
      );
    }

    // A child is missing (KID-01, KID-02, SAF-05): the card first, then the
    // meeting point, then the emergency number to call from Help.
    if (m(r"^i can'?t find my (?:son|daughter|child|kid)\b") != null) {
      final list = await _call('childCard.list', {}, keep);
      final cards = ((list?['cards'] as List?) ?? const [])
          .cast<Map<String, Object?>>();
      final em = await _call('help.emergency', {}, keep);
      final lines = ((em?['lines'] as List?) ?? const [])
          .cast<Map<String, Object?>>();
      final number = lines.isEmpty ? null : '${lines.first['number']}';
      final call = number == null
          ? ''
          : ' The emergency number here is $number: shall I open Help so '
                'you can tap it?';
      if (cards.isEmpty) {
        return Reply('There is no child card saved.$call', outcome: last);
      }
      final meet = await _call('meetingPoint.show', {}, keep);
      final card = cards.first;
      await _call('app.open', {'screen': 'childCard', 'id': card['id']}, keep);
      final place = meet?['set'] == true ? '${meet!['place']}' : null;
      return Reply(
        "Here is ${card['name']}'s card: show it to staff or police."
        '${place == null ? '' : ' You agreed to meet at $place.'}$call',
        quoted: ['${card['name']}', ?place],
        outcome: last,
      );
    }

    final active =
        m(r'^make (?:my )?(.+?) (?:trip )?(?:my )?active(?: trip)?$') ??
        m(r'^(.+?)の旅行に切り替えて$');
    if (active != null) {
      final trip = await _findTrip(active.group(1)!, keep);
      if (trip == null) {
        return Reply(
          "I couldn't find a trip called ${active.group(1)}.",
          outcome: last,
        );
      }
      await _call('trip.setActive', {'tripId': trip['id']}, keep);
      return Reply(
        '${trip['title']} is now your active trip.',
        quoted: ['${trip['title']}'],
        outcome: last,
      );
    }

    // Who owes what (GRP-02): the same split the costs screen shows.
    if (m(r'^who owes what\??$') != null) {
      final facts = await _call('expense.summary', {}, keep);
      if (facts == null ||
          facts['found'] != true ||
          facts['currency'] == null) {
        return Reply(
          'There are no shared costs on this trip yet.',
          outcome: last,
        );
      }
      final cur = facts['currency']! as String;
      String money(Object? minor) => formatMinor(minor! as int, cur, 'en');
      final settle = (facts['settle']! as List).cast<Map<String, Object?>>();
      return Reply(
        settle.isEmpty
            ? 'Everyone is even.'
            : settle
                  .map(
                    (x) =>
                        '${x['from']} pays ${x['to']} ${money(x['amountMinor'])}',
                  )
                  .join('; '),
        quoted: [for (final x in settle) money(x['amountMinor'])],
        outcome: last,
      );
    }

    if (m(r'^show me my trips$') != null) {
      final facts = await _call('trip.list', {}, keep);
      final trips = (facts!['trips']! as List).cast<Map<String, Object?>>();
      return Reply(
        trips.isEmpty
            ? 'You have no trips yet.'
            : 'Your trips: ${trips.map((t) => t['title']).join(', ')}.',
        quoted: [for (final t in trips) '${t['title']}'],
        outcome: last,
      );
    }

    final plan = m(r'^plan a trip to (.+)$');
    if (plan != null) {
      final facts = await _call('trip.create', {
        'title': plan.group(1),
        'destination': _iso2(plan.group(1)!),
      }, keep);
      if (facts == null) {
        return Reply("I couldn't make that trip.", outcome: last);
      }
      return Reply(
        'I made your trip ${facts['title']}.',
        quoted: ['${facts['title']}'],
        outcome: last,
      );
    }

    final del = m(r'^delete my (.+?) trip$');
    if (del != null) {
      final trip = await _findTrip(del.group(1)!, keep);
      if (trip == null) return Reply('No such trip.', outcome: last);
      await _call('trip.delete', {'tripId': trip['id']}, keep);
      return Reply(
        last is ActionNeedsTap
            ? 'Please tap Confirm to delete ${trip['title']}.'
            : 'Deleted ${trip['title']}.',
        outcome: last,
      );
    }

    // A wallet item, by what the traveler calls it (WAL-02, WAL-07).
    final show = m(r'^show (?:me )?(.+?)\??$');
    if (show != null) {
      final facts = await _call('wallet.find', {'query': show.group(1)}, keep);
      final found = facts?['found'] as int? ?? 0;
      if (found == 0) {
        return Reply("I can't find that in your wallet.", outcome: last);
      }
      if (found > 1) {
        final matches = (facts!['matches']! as List)
            .cast<Map<String, Object?>>();
        String who(Map<String, Object?> i) =>
            '${i['title']}${'${i['holder']}'.isEmpty ? '' : ' for ${i['holder']}'}';
        return Reply(
          'Which one: ${matches.map(who).join(', or ')}?',
          outcome: last,
        );
      }
      final item = facts!['item']! as Map<String, Object?>;
      final title = '${item['title']}';
      final holder = '${item['holder']}';
      return Reply(
        switch (item['status']) {
          'expired' => 'Your $title has expired; it is not valid any more.',
          'used' => 'You marked your $title as used.',
          'upcoming' => 'Your $title is not valid yet.',
          _ =>
            holder.isEmpty
                ? 'Here is your $title.'
                : 'Here is the $title for $holder.',
        },
        quoted: [title, if (holder.isNotEmpty) 'For $holder'],
        outcome: last,
      );
    }

    final open = m(r'^open (settings|wallet|help|my medicines|my trips)$');
    if (open != null) {
      const screens = {
        'settings': 'settings',
        'wallet': 'wallet',
        'help': 'help',
        'my medicines': 'medicines',
        'my trips': 'trips',
      };
      await _call('app.open', {
        'screen': screens[open.group(1)!.toLowerCase()],
      }, keep);
      return Reply('Here you are.', outcome: last);
    }

    return Reply(cannotYet, answered: false);
  }

  Future<Map<String, Object?>?> _findTrip(
    String name,
    void Function(ActionOutcome) keep,
  ) async {
    final facts = await _call('trip.list', {}, keep);
    final trips = (facts!['trips']! as List).cast<Map<String, Object?>>();
    final want = name.toLowerCase();
    return trips
        .where((t) => '${t['title']}'.toLowerCase().contains(want))
        .firstOrNull;
  }

  // The model knows country names in every language; the simulation knows
  // these few.
  static const _names = {
    'japan': 'JP',
    '日本': 'JP',
    'thailand': 'TH',
    'india': 'IN',
    'ভারত': 'IN',
    'italy': 'IT',
    'kyoto': 'JP',
    'rome': 'IT',
  };

  static String _iso2(String place) =>
      _names[place.toLowerCase()] ?? place.toUpperCase();

  static String _countryName(String said) => _names[said.toLowerCase()] ?? said;
}
