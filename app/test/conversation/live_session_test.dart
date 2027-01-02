/// WP-11, HUM-03: Lina's live session against stand-ins for Gemini Live and
/// the server, in the documented message formats.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/conversation/live_session.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';
import 'fakes.dart';

class Rig {
  Rig(this.trips, this.actions, this.worker, this.session, this.transports);
  final TripBook trips;
  final ActionRegistry actions;
  final FakeWorker worker;
  final LiveSession session;
  final List<FakeTransport> transports;
  FakeTransport get t => transports.last;
}

Future<Rig> rig({
  FakeWorker? worker,
  void Function(Uint8List, String)? onAudio,
  void Function()? onInterrupted,
  String? continueFrom,
}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  final trips = await currentBook();
  final actions = buildAppActions(
    trips: trips,
    medication: await currentMedication(),
    settings: await currentSettings(),
  );
  final w = worker ?? FakeWorker();
  final transports = <FakeTransport>[];
  final session = LiveSession(
    actions: actions,
    worker: w.client(),
    language: 'en-GB',
    connect: (token) async => transports.last..connectedWith = token,
    onAudio: onAudio,
    onInterrupted: onInterrupted,
    continueFrom: continueFrom,
  );
  transports.add(FakeTransport());
  return Rig(trips, actions, w, session, transports);
}

extension on FakeTransport {
  set connectedWith(String token) => _tokens[this] = token;
  String? get connectedWith => _tokens[this];
}

final _tokens = Expando<String>();

/// Starts the session and completes the server's setup.
Future<void> started(Rig r) async {
  final f = r.session.start();
  await pumpUntil(() => r.t.sent.isNotEmpty);
  r.t.server({'setupComplete': {}});
  await f;
}

Future<void> pumpUntil(bool Function() done) async {
  for (var i = 0; i < 200 && !done(); i++) {
    await Future<void>.delayed(Duration.zero);
  }
  expect(done(), isTrue, reason: 'timed out waiting');
}

void main() {
  setUp(useDiskRegistry);

  test('start: a pass from the server, then setup, then ready', () async {
    final r = await rig();
    await started(r);
    expect(r.session.status, LiveStatus.ready);
    expect(r.t.connectedWith, startsWith('auth_tokens/'));
    expect(r.t.sent.first, {
      'setup': {
        'model': 'models/gemini-4-live',
        'sessionResumption': <String, Object?>{},
      },
    });
    final tokenCall = r.worker.calls.firstWhere(
      (c) => c.$2.path == '/v1/live/token',
    );
    final body = jsonDecode(tokenCall.$4!) as Map;
    expect(body['actions'], [for (final s in r.actions.specs) s.name]);
    expect(body['language'], 'en-GB');
    expect(tokenCall.$3['authorization'], 'Bearer install-1');
  });

  test(
    'an action Lina calls runs through the registry; she gets its facts',
    () async {
      final r = await rig();
      await r.trips.createTrip(title: 'Kyoto', destination: 'JP');
      await started(r);
      r.t.server({
        'toolCall': {
          'functionCalls': [
            {
              'id': 'call-1',
              'name': 'help.emergency',
              'args': <String, Object?>{},
            },
          ],
        },
      });
      await pumpUntil(() => r.t.sent.any((m) => m.containsKey('toolResponse')));
      final response =
          (r.t.sent.last['toolResponse']! as Map)['functionResponses'] as List;
      expect(response, hasLength(1));
      final one = response.single as Map;
      expect(one['id'], 'call-1');
      expect(one['name'], 'help.emergency');
      final body = one['response'] as Map;
      expect(body['status'], 'done');
      expect((body['facts'] as Map)['country'], 'Japan');
      expect(body['onScreen'], {'screen': 'help'});
      final record = r.actions.recent.first;
      expect(record.name, 'help.emergency');
      expect(record.byGuide, isTrue, reason: 'recorded as done by Lina');
    },
  );

  test('a consequential action waits for the traveler\'s tap', () async {
    final r = await rig();
    final trip = await r.trips.createTrip(title: 'Rome', destination: 'IT');
    await started(r);
    r.t.server({
      'toolCall': {
        'functionCalls': [
          {
            'id': 'd',
            'name': 'trip.delete',
            'args': {'tripId': trip.id},
          },
        ],
      },
    });
    await pumpUntil(() => r.t.sent.any((m) => m.containsKey('toolResponse')));
    final one =
        ((r.t.sent.last['toolResponse']! as Map)['functionResponses'] as List)
                .single
            as Map;
    expect((one['response'] as Map)['status'], 'waiting-for-tap');
    expect(
      r.trips.trip(trip.id),
      isNotNull,
      reason: 'nothing deleted on her word',
    );
  });

  test('unknown or invalid actions are answered plainly, never guessed', () {
    final unknown = LiveSession.responseFor(const ActionUnknown('wallet.pay'));
    expect(unknown['status'], 'unavailable');
    expect('${unknown['say']}', contains('do not guess'));
    expect(
      LiveSession.responseFor(const ActionInvalid('bad'))['status'],
      'invalid',
    );
    expect(
      LiveSession.responseFor(const ActionRefused('no'))['status'],
      'refused',
    );
    expect(
      LiveSession.responseFor(ActionFailed(StateError('x')))['status'],
      'failed',
    );
  });

  test(
    'captions: both sides, appended within a turn, fresh for the next',
    () async {
      final r = await rig();
      await started(r);
      void content(Map<String, Object?> c) => r.t.server({'serverContent': c});
      content({
        'inputTranscription': {'text': 'Where is '},
      });
      content({
        'inputTranscription': {'text': 'the kiosk?'},
      });
      content({
        'outputTranscription': {'text': 'Just behind '},
      });
      content({
        'outputTranscription': {'text': 'you, on the left.'},
      });
      await pumpUntil(() => r.session.linaCaption.endsWith('left.'));
      expect(r.session.travelerCaption, 'Where is the kiosk?');
      expect(r.session.linaCaption, 'Just behind you, on the left.');
      content({'turnComplete': true});
      content({
        'inputTranscription': {'text': 'Thanks'},
      });
      await pumpUntil(() => r.session.travelerCaption == 'Thanks');
      expect(
        r.session.linaCaption,
        '',
        reason: 'the old answer is not shown with a new question',
      );
    },
  );

  test('interrupting Lina stops her speech; her audio is handed on', () async {
    final audio = <(Uint8List, String)>[];
    var interrupted = 0;
    final r = await rig(
      onAudio: (b, m) => audio.add((b, m)),
      onInterrupted: () => interrupted++,
    );
    await started(r);
    r.t.server({
      'serverContent': {
        'modelTurn': {
          'parts': [
            {
              'inlineData': {
                'mimeType': 'audio/pcm;rate=24000',
                'data': base64Encode([1, 2, 3]),
              },
            },
          ],
        },
      },
    });
    r.t.server({
      'serverContent': {'interrupted': true},
    });
    await pumpUntil(() => interrupted == 1);
    expect(audio.single.$1, [1, 2, 3]);
    expect(audio.single.$2, 'audio/pcm;rate=24000');
  });

  test('typed text and microphone audio go out as realtime input', () async {
    final r = await rig();
    await started(r);
    r.session.sendText('  Show my trips  ');
    r.session.sendAudio(Uint8List.fromList([0, 1, 254, 255]));
    expect(r.t.sent[1], {
      'realtimeInput': {'text': 'Show my trips'},
    });
    expect(r.t.sent[2], {
      'realtimeInput': {
        'audio': {
          'data': base64Encode([0, 1, 254, 255]),
          'mimeType': 'audio/pcm;rate=16000',
        },
      },
    });
    expect(r.session.travelerCaption, 'Show my trips');
    r.session.sendText('   ');
    expect(r.t.sent, hasLength(3), reason: 'nothing empty is sent');
  });

  test('continuing (WP-28): the earlier handle in the setup; its handle is '
      'offered only once the session was ready', () async {
    final r = await rig(continueFrom: 'h-1');
    expect(r.session.handle, isNull);
    await started(r);
    expect(r.t.sent.first['setup'], {
      'model': 'models/gemini-4-live',
      'sessionResumption': {'handle': 'h-1'},
    });
    expect(r.session.handle, 'h-1');
    r.t.server({
      'sessionResumptionUpdate': {'newHandle': 'h-2', 'resumable': true},
    });
    // Not resumable at this point: the last good handle stays.
    r.t.server({
      'sessionResumptionUpdate': {'newHandle': 'h-3', 'resumable': false},
    });
    await pumpUntil(() => r.session.handle == 'h-2');
  });

  test(
    'continuing refused before setup ends as notContinued, not lost',
    () async {
      final r = await rig(continueFrom: 'old');
      final f = r.session.start();
      await pumpUntil(() => r.t.sent.isNotEmpty);
      await r.t.drop(1008);
      await f;
      expect(r.session.ended, LiveEnd.notContinued);
      expect(r.session.handle, isNull);
      // A new conversation that breaks before setup is simply lost.
      final n = await rig();
      final g = n.session.start();
      await pumpUntil(() => n.t.sent.isNotEmpty);
      await n.t.drop(1011);
      await g;
      expect(n.session.ended, LiveEnd.lost);
    },
  );

  test('a refused pass ends before connecting, with the reason', () async {
    final r = await rig(
      worker: FakeWorker(tokenStatus: 429, tokenError: 'daily-cap'),
    );
    await r.session.start();
    expect(r.session.status, LiveStatus.ended);
    expect(r.session.ended, LiveEnd.refused);
    expect(r.session.refusal, LiveRefusal.dailyLimit);
    expect(r.t.sent, isEmpty);
  });

  test('how a conversation ends: closed, idle, lost', () async {
    var r = await rig();
    await started(r);
    await r.session.close();
    expect(r.session.ended, LiveEnd.closed);

    r = await rig();
    await started(r);
    await r.t.drop(1008);
    await pumpUntil(() => r.session.status == LiveStatus.ended);
    expect(r.session.ended, LiveEnd.idle);

    r = await rig();
    final f = r.session.start();
    await pumpUntil(() => r.t.sent.isNotEmpty);
    await r.t.drop(1006);
    await f;
    expect(
      r.session.ended,
      LiveEnd.lost,
      reason: 'closed before setup completed',
    );
  });

  test(
    'GoAway: reconnects with the same pass and the last resumption handle',
    () async {
      final r = await rig();
      await started(r);
      final first = r.t;
      r.t.server({
        'sessionResumptionUpdate': {'newHandle': '', 'resumable': false},
      });
      r.t.server({
        'sessionResumptionUpdate': {'newHandle': 'h-1', 'resumable': true},
      });
      r.transports.add(FakeTransport());
      first.server({
        'goAway': {'timeLeft': '50s'},
      });
      await pumpUntil(() => r.t.sent.isNotEmpty);
      expect(
        r.t.connectedWith,
        first.connectedWith,
        reason: 'no new pass needed',
      );
      expect(r.t.sent.first, {
        'setup': {
          'model': 'models/gemini-4-live',
          'sessionResumption': {'handle': 'h-1'},
        },
      });
      r.t.server({'setupComplete': {}});
      await pumpUntil(() => r.session.status == LiveStatus.ready);
      expect(r.session.ended, isNull);
    },
  );

  test('after the traveler ends one conversation, a new one still notices a lost connection', () async {
    final r = await rig();
    await started(r);
    r.session.sendText('Hello');
    await r.session.close();
    expect(r.session.ended, LiveEnd.closed);
    r.transports.add(FakeTransport());
    await started(r);
    expect(r.session.status, LiveStatus.ready);
    expect(
      r.session.travelerCaption,
      '',
      reason: 'nothing of the last conversation carries over',
    );
    await r.t.drop(1006);
    await pumpUntil(() => r.session.status == LiveStatus.ended);
    expect(r.session.ended, LiveEnd.lost);
  });

  test('when Lina searched, the pages and Google\'s suggestions are kept for '
      'the turn, https only, at most five suggestions', () async {
    final r = await rig();
    await started(r);
    r.t.server({
      'serverContent': {
        'outputTranscription': {'text': 'Pondicherry has lovely beaches.'},
        'groundingMetadata': {
          'webSearchQueries': [
            'places to visit in Pondicherry',
            'Kolkata to Pondicherry train',
            'a',
            'b',
            'c',
            'd',
          ],
          'groundingChunks': [
            {
              'web': {
                'uri': 'https://www.incredibleindia.gov.in/x',
                'title': 'Incredible India',
              },
            },
            {
              'web': {'uri': 'http://insecure.example/', 'title': 'No'},
            },
            {
              'web': {'uri': 'https://tourism.py.gov.in/', 'title': ''},
            },
            {
              'web': {
                'uri': 'https://www.incredibleindia.gov.in/x',
                'title': 'Again',
              },
            },
          ],
        },
      },
    });
    await pumpUntil(() => r.session.sources.isNotEmpty);
    expect(r.session.searchQueries, hasLength(5));
    expect(r.session.searchQueries.first, 'places to visit in Pondicherry');
    expect(r.session.sources.map((x) => x.title), [
      'Incredible India',
      'tourism.py.gov.in',
    ]);
    // A new turn starts clean.
    r.t.server({
      'serverContent': {'turnComplete': true},
    });
    r.t.server({
      'serverContent': {
        'inputTranscription': {'text': 'Thanks!'},
      },
    });
    await pumpUntil(() => r.session.travelerCaption == 'Thanks!');
    expect(r.session.sources, isEmpty);
    expect(r.session.searchQueries, isEmpty);
  });
}
