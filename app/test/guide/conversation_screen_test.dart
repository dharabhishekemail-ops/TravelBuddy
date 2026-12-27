/// WP-11, WP-28: talking with Lina - turn-taking, interrupting, typing when
/// the microphone is refused, her video face, and refusals.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/conversation/mic_input.dart';
import 'package:travelbuddy/conversation/voice_output.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/guide/conversation_screen.dart';
import 'package:travelbuddy/guide/guide_screen.dart';
import 'package:travelbuddy/guide/visemes.dart';
import 'package:travelbuddy/guide/guide_face.dart';

import '../conversation/fakes.dart';
import '../helpers.dart';

class FakeMic implements MicInput {
  FakeMic({this.allowed = true});
  bool allowed;
  int asks = 0;
  int stops = 0;
  StreamController<Uint8List>? _c;

  @override
  Future<bool> requestPermission() async {
    asks++;
    return allowed;
  }

  @override
  Future<Stream<Uint8List>> start() async =>
      (_c = StreamController<Uint8List>()).stream;

  @override
  Future<void> stop() async {
    stops++;
    unawaited(_c?.close());
  }

  bool get started => _c != null;
  void speak(int bytes) => _c!.add(Uint8List(bytes));
}

class FakeOutput implements PcmOutput {
  final List<int> opens = [];
  final List<Uint8List> fed = [];
  int closes = 0;

  @override
  Future<void> open(int sampleRate) async => opens.add(sampleRate);

  @override
  Future<void> feed(Uint8List pcm) async => fed.add(pcm);

  @override
  Future<void> close() async => closes++;
}

class Clock {
  DateTime now = DateTime.utc(2027, 1, 1, 9);
  DateTime call() => now;
}

class Rig {
  Rig(
    this.worker,
    this.mic,
    this.output,
    this.live,
    this.link,
    this.room,
    this.clock,
  );
  final FakeWorker worker;
  final FakeMic mic;
  final FakeOutput output;
  final FakeTransport live;
  final FakeLink link;
  final FakeRoom room;
  final Clock clock;

  int get audioSent => live.sent
      .where((m) => (m['realtimeInput'] as Map?)?['audio'] != null)
      .length;
}

Future<ActionRegistry> actions(WidgetTester tester) async {
  late ActionRegistry a;
  await tester.runAsync(() async {
    a = buildAppActions(
      trips: await currentBook(),
      medication: await currentMedication(),
      settings: await currentSettings(),
    );
  });
  return a;
}

Future<Rig> show(
  WidgetTester tester, {
  FakeWorker? worker,
  FakeMic? mic,
  bool withFace = false,
}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  phoneSurface(tester, height: 1600);
  final a = await actions(tester);
  final r = Rig(
    worker ?? FakeWorker(),
    mic ?? FakeMic(),
    FakeOutput(),
    FakeTransport(),
    FakeLink(),
    FakeRoom(),
    Clock(),
  );
  await tester.pumpWidget(
    localized(
      ActionScope(
        registry: a,
        child: ConversationScreen(
          worker: r.worker.client(),
          withFace: withFace,
          mic: r.mic,
          output: r.output,
          room: r.room,
          openFace: (_) async => r.link,
          connectLive: (_) async => r.live,
          clock: r.clock.call,
        ),
      ),
    ),
  );
  return r;
}

Future<void> settle(WidgetTester tester, [Clock? clock, int steps = 10]) async {
  for (var i = 0; i < steps; i++) {
    clock?.now = clock.now.add(const Duration(milliseconds: 20));
    await tester.pump(const Duration(milliseconds: 20));
  }
}

/// [ms] of Lina's 24 kHz voice.
Map<String, Object?> voice(int ms, {String? said}) => {
  'serverContent': {
    'modelTurn': {
      'parts': [
        {
          'inlineData': {
            'mimeType': 'audio/pcm;rate=24000',
            'data': base64Encode(Uint8List(ms * 48)),
          },
        },
      ],
    },
    'outputTranscription': ?(said == null ? null : {'text': said}),
  },
};

const turnDone = {
  'serverContent': {'turnComplete': true},
};

String status(WidgetTester tester) =>
    tester.widget<Text>(find.byKey(const Key('conv-status'))).data!;

Future<void> startTalking(WidgetTester tester, Rig r) async {
  await tester.tap(find.byKey(const Key('conv-start')));
  await settle(tester);
  r.live.server({'setupComplete': {}});
  await settle(tester);
}

void main() {
  testWidgets(
    'a conversation: she listens, speaks with the mic paused, listens again',
    (tester) async {
      final r = await show(tester);
      expect(find.byKey(const Key('conv-privacy')), findsOneWidget);
      await startTalking(tester, r);
      expect(r.mic.asks, 1);
      expect(r.mic.started, isTrue);
      expect(r.output.opens, [24000], reason: 'no face: her voice plays here');
      expect(status(tester), 'Listening… speak whenever you like.');

      // The traveler speaks: the microphone's audio goes to Lina.
      r.mic.speak(640);
      await settle(tester, r.clock, 1);
      expect(r.audioSent, 1);
      r.live.server({
        'serverContent': {
          'inputTranscription': {'text': 'Where is my hotel?'},
        },
      });
      await settle(tester, r.clock, 1);
      expect(find.text('Where is my hotel?'), findsOneWidget);

      // She answers: 1 s of voice; the microphone is paused meanwhile.
      r.live.server(voice(1000, said: 'Your hotel is near Kyoto station.'));
      await settle(tester, r.clock, 1);
      expect(status(tester), 'Lina is speaking…');
      expect(find.text('Your hotel is near Kyoto station.'), findsOneWidget);
      expect(r.output.fed.length, 1);
      expect(find.byKey(const Key('conv-interrupt')), findsOneWidget);
      r.mic.speak(640);
      await settle(tester, r.clock, 1);
      expect(r.audioSent, 1, reason: 'her own voice is never sent back');
      r.live.server(turnDone);
      // When her voice has played (1 s and a short pause) the mic opens again.
      await settle(tester, r.clock, 75);
      expect(status(tester), 'Listening… speak whenever you like.');
      r.mic.speak(640);
      await settle(tester, r.clock, 1);
      expect(r.audioSent, 2);

      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester);
      expect(r.mic.stops, 1);
      expect(r.live.closeCode, isNotNull);
      expect(r.output.closes, greaterThanOrEqualTo(1));
      expect(status(tester), 'The conversation has ended.');
      expect(find.byKey(const Key('conv-start')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'voice only: the drawn mouth follows the loudness she is heard at',
    (tester) async {
      final r = await show(tester);
      await startTalking(tester, r);
      // 200 ms loud, 200 ms silent, 200 ms loud (24 kHz, 16-bit).
      Uint8List tone(int ms, int amplitude) {
        final b = ByteData(ms * 48);
        for (var i = 0; i < ms * 24; i++) {
          b.setInt16(i * 2, i.isEven ? amplitude : -amplitude, Endian.little);
        }
        return b.buffer.asUint8List();
      }

      final pcm = Uint8List.fromList([
        ...tone(200, 16000),
        ...tone(200, 0),
        ...tone(200, 16000),
      ]);
      Viseme mouth() =>
          tester.widget<GuideFace>(find.byKey(const Key('conv-still'))).mouth;
      final start = r.clock.now;
      r.live.server({
        'serverContent': {
          'modelTurn': {
            'parts': [
              {
                'inlineData': {
                  'mimeType': 'audio/pcm;rate=24000',
                  'data': base64Encode(pcm),
                },
              },
            ],
          },
        },
      });
      Future<Viseme> at(int ms) async {
        r.clock.now = start.add(Duration(milliseconds: ms));
        await tester.pump(const Duration(milliseconds: 40));
        return mouth();
      }

      expect(await at(100), Viseme.open, reason: 'loud: open');
      expect(await at(300), Viseme.rest, reason: 'a pause: closed');
      expect(await at(500), Viseme.open, reason: 'loud again');
      r.live.server(turnDone);
      expect(await at(1200), Viseme.rest, reason: 'finished');
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('Interrupt stops her at once and drops the rest of that answer', (
    tester,
  ) async {
    final r = await show(tester);
    await startTalking(tester, r);
    r.live.server(voice(3000));
    await settle(tester, r.clock, 1);
    final fed = r.output.fed.length;
    await tester.tap(find.byKey(const Key('conv-interrupt')));
    await settle(tester, r.clock, 2);
    expect(r.output.closes, 1, reason: 'what was queued stops');
    expect(r.output.opens.length, 2, reason: 'and the speaker is ready again');
    r.live.server(voice(500)); // the rest of the interrupted answer
    await settle(tester, r.clock, 1);
    expect(r.output.fed.length, fed);
    expect(status(tester), 'Listening… speak whenever you like.');
    r.mic.speak(640);
    await settle(tester, r.clock, 1);
    expect(r.audioSent, 1, reason: 'the traveler can speak at once');
    r.live.server(turnDone);
    r.live.server(voice(200)); // her next answer plays
    await settle(tester, r.clock, 1);
    expect(r.output.fed.length, fed + 1);
    // The server hearing the traveler stops her too.
    r.live.server({
      'serverContent': {'interrupted': true},
    });
    await settle(tester, r.clock, 2);
    expect(r.output.closes, 2);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('with the microphone refused she can be typed to', (
    tester,
  ) async {
    final r = await show(tester, mic: FakeMic(allowed: false));
    await startTalking(tester, r);
    expect(r.mic.started, isFalse);
    expect(find.byKey(const Key('conv-mic-denied')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('conv-text')), 'Show my trip');
    await tester.tap(find.byKey(const Key('conv-send')));
    await settle(tester);
    expect((r.live.sent.last['realtimeInput'] as Map)['text'], 'Show my trip');
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('conv-text')))
          .controller!
          .text,
      '',
    );
    await tester.tap(find.byKey(const Key('conv-send'))); // empty: nothing sent
    await settle(tester);
    expect((r.live.sent.last['realtimeInput'] as Map)['text'], 'Show my trip');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('her video face speaks her voice when the server allows it', (
    tester,
  ) async {
    final r = await show(tester, withFace: true);
    await tester.tap(find.byKey(const Key('conv-start')));
    await settle(tester);
    r.link.server(connectionInfo);
    await settle(tester);
    r.live.server({'setupComplete': {}});
    await settle(tester);
    expect(r.output.opens, isEmpty, reason: 'the face plays her voice');
    r.live.server(voice(1));
    await settle(tester, r.clock, 1);
    // 1 ms at 24 kHz (24 samples) becomes 16 samples at 16 kHz.
    expect((r.link.sent.single as Uint8List).length, 32);
    await tester.tap(find.byKey(const Key('conv-interrupt')));
    await settle(tester, r.clock, 1);
    expect(r.link.sent.last, 'SKIP');
    await tester.tap(find.byKey(const Key('conv-end')));
    await settle(tester);
    expect(r.link.sent.last, 'DONE');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('no face available: she speaks through the phone instead', (
    tester,
  ) async {
    final r = await show(
      tester,
      withFace: true,
      worker: FakeWorker(faceStatus: 503, faceError: 'face-off'),
    );
    await startTalking(tester, r);
    expect(r.output.opens, [24000]);
    expect(status(tester), 'Listening… speak whenever you like.');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('refused by the server: said plainly, nothing listens', (
    tester,
  ) async {
    for (final (worker, text) in [
      (
        FakeWorker(tokenStatus: 429, tokenError: 'install-cap'),
        "Today's conversations are used up. Please try again tomorrow.",
      ),
      (
        FakeWorker(tokenStatus: 503, tokenError: 'live-off'),
        'Talking with Lina is not available right now. Please try again later.',
      ),
    ]) {
      final r = await show(tester, worker: worker);
      await tester.tap(find.byKey(const Key('conv-start')));
      await settle(tester);
      expect(status(tester), text);
      expect(r.mic.started, isFalse);
      expect(find.byKey(const Key('conv-start')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('the connection lost while talking ends the conversation', (
    tester,
  ) async {
    final r = await show(tester);
    await startTalking(tester, r);
    await r.live.drop(1011);
    await settle(tester);
    expect(r.mic.stops, 1);
    expect(
      status(tester),
      'Talking with Lina is not available right now. Please try again later.',
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'Lina\'s page offers the conversation when the server has it on',
    (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      phoneSurface(tester, height: 1600);
      addTearDown(() {
        linaServer = null;
        linaConfig = null;
      });
      final a = await actions(tester);
      await tester.pumpWidget(
        localized(ActionScope(registry: a, child: const GuideScreen())),
      );
      await tester.pump();
      expect(find.byKey(const Key('guide-talk')), findsNothing);
      await tester.pumpWidget(const SizedBox());

      linaServer = FakeWorker().client();
      linaConfig = () async => const LiveConfig(enabled: false, model: 'm');
      await tester.pumpWidget(
        localized(ActionScope(registry: a, child: const GuideScreen())),
      );
      await tester.pump();
      expect(find.byKey(const Key('guide-talk')), findsNothing);
      await tester.pumpWidget(const SizedBox());

      linaConfig = () async =>
          const LiveConfig(enabled: true, model: 'm', faceEnabled: true);
      await tester.pumpWidget(
        localized(ActionScope(registry: a, child: const GuideScreen())),
      );
      await tester.pump();
      expect(find.text('Talk with Lina'), findsOneWidget);
      await tester.tap(find.byKey(const Key('guide-talk')));
      await tester.pumpAndSettle();
      expect(find.byType(ConversationScreen), findsOneWidget);
      expect(
        tester
            .widget<ConversationScreen>(find.byType(ConversationScreen))
            .withFace,
        isTrue,
      );
      await tester.pumpWidget(const SizedBox());
    },
  );
}
