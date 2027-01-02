/// WP-11, WP-28: talking with Lina - turn-taking, interrupting, typing when
/// the microphone is refused, her video face, and refusals.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/conversation/live_session.dart'
    show LivePause, pausedTalk;
import 'package:travelbuddy/conversation/mic_input.dart';
import 'package:travelbuddy/conversation/voice_output.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/guide/conversation_screen.dart';
import 'package:travelbuddy/settings/app_settings.dart';
import 'package:travelbuddy/guide/guide_screen.dart';
import 'package:travelbuddy/guide/visemes.dart';
import 'package:travelbuddy/guide/guide_face.dart';
import 'package:travelbuddy/guide/talk_limit.dart';
import 'package:travelbuddy/guide/tap_request.dart';
import 'package:travelbuddy/trips/trip_book.dart';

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
  FakeTransport live;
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
  bool interpreter = false,
  TripBook? trips,
  Locale locale = const Locale('en'),
  Future<Uint8List?> Function(ImageSource source)? photo,
}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  pausedTalk = null;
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
  final screen = ConversationScreen(
    worker: r.worker.client(),
    withFace: withFace,
    interpreter: interpreter,
    mic: r.mic,
    output: r.output,
    room: r.room,
    openFace: (_) async => r.link,
    connectLive: (_) async => r.live,
    clock: r.clock.call,
    photo: photo,
  );
  final t = trips;
  await tester.pumpWidget(
    localized(
      locale: locale,
      ActionScope(
        registry: a,
        child: t == null ? screen : TripScope(book: t, child: screen),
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
  testWidgets('what Lina prepares waits on a card: Confirm runs it and she is '
      'told; Not now runs nothing', (tester) async {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    phoneSurface(tester, height: 1600);
    var reopened = 0;
    late TripBook book;
    late AppSettings settings;
    late ActionRegistry a;
    await tester.runAsync(() async {
      book = await currentBook();
      settings = await currentSettings();
      a = buildAppActions(
        trips: book,
        medication: await currentMedication(),
        settings: settings,
      );
    });
    final trip = (await tester.runAsync(
      () => book.createTrip(title: 'Rome', destination: 'IT'),
    ))!;
    final r = Rig(
      FakeWorker(),
      FakeMic(),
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
          child: TripScope(
            book: book,
            child: ConversationScreen(
              worker: r.worker.client(),
              mic: r.mic,
              output: r.output,
              room: r.room,
              openFace: (_) async => r.link,
              connectLive: (_) async => r.live,
              clock: r.clock.call,
              onTapWaiting: () => reopened++,
            ),
          ),
        ),
      ),
    );
    await startTalking(tester, r);
    r.live.server({
      'toolCall': {
        'functionCalls': [
          {
            'id': 'a',
            'name': 'settings.theme',
            'args': {'mode': 'light'},
          },
          {
            'id': 'b',
            'name': 'trip.delete',
            'args': {'tripId': trip.id},
          },
        ],
      },
    });
    await settle(tester, r.clock);
    expect(find.byType(TapRequestCard), findsNWidgets(2));
    expect(reopened, 1, reason: 'a small conversation opens to show them');
    expect(find.text('Lina needs your OK'), findsNWidgets(2));
    expect(find.text('Change a setting'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Delete this trip'), findsOneWidget);
    expect(find.text('Rome'), findsOneWidget, reason: 'named, not an id');
    final before = settings.themeMode;
    expect(before, isNot(ThemeMode.light));

    Finder inCard(String name, String key) => find.descendant(
      of: find.byKey(Key('tap-$name')),
      matching: find.byKey(Key(key)),
    );
    String lastNote() =>
        '${(r.live.sent.last['realtimeInput'] as Map?)?['text']}';

    await tester.tap(inCard('settings.theme', 'tap-confirm'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await settle(tester, r.clock);
    expect(settings.themeMode, ThemeMode.light);
    expect(lastNote(), contains('tapped Confirm for settings.theme'));
    expect(lastNote(), contains('"status":"done"'));
    expect(lastNote(), startsWith('(App note, not the traveler speaking'));
    expect(find.byType(TapRequestCard), findsOneWidget);

    await tester.tap(inCard('trip.delete', 'tap-decline'));
    await settle(tester, r.clock);
    expect(book.trip(trip.id), isNotNull);
    expect(lastNote(), contains('Not now for trip.delete'));
    expect(find.byType(TapRequestCard), findsNothing);
    expect(
      find.byKey(const Key('conv-you')),
      findsNothing,
      reason: 'a note to Lina is not shown as the traveler\'s words',
    );
  });

  testWidgets('a card confirmed after its two minutes still runs once; the '
      'same request twice is one card', (tester) async {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    phoneSurface(tester, height: 1600);
    final clock = Clock();
    late TripBook book;
    late ActionRegistry a;
    await tester.runAsync(() async {
      book = await currentBook();
      a = buildAppActions(
        trips: book,
        medication: await currentMedication(),
        settings: await currentSettings(),
        clock: clock.call,
      );
    });
    final trip = (await tester.runAsync(
      () => book.createTrip(title: 'Rome', destination: 'IT'),
    ))!;
    final r = Rig(
      FakeWorker(),
      FakeMic(),
      FakeOutput(),
      FakeTransport(),
      FakeLink(),
      FakeRoom(),
      clock,
    );
    await tester.pumpWidget(
      localized(
        ActionScope(
          registry: a,
          child: TripScope(
            book: book,
            child: ConversationScreen(
              worker: r.worker.client(),
              mic: r.mic,
              output: r.output,
              room: r.room,
              openFace: (_) async => r.link,
              connectLive: (_) async => r.live,
              clock: clock.call,
            ),
          ),
        ),
      ),
    );
    await startTalking(tester, r);
    for (final id in ['a', 'b']) {
      r.live.server({
        'toolCall': {
          'functionCalls': [
            {
              'id': id,
              'name': 'trip.delete',
              'args': {'tripId': trip.id},
            },
          ],
        },
      });
      await settle(tester, r.clock);
    }
    expect(find.byType(TapRequestCard), findsOneWidget);
    clock.now = clock.now.add(const Duration(minutes: 5));
    await tester.tap(find.byKey(const Key('tap-confirm')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await settle(tester);
    expect(book.trip(trip.id), isNull, reason: 'deleted on the tap');
    expect(find.byType(TapRequestCard), findsNothing);
  });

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
    expect(r.output.fed.length, fed, reason: 'a short start is held briefly');
    await settle(tester, r.clock, 13); // the quarter-second buffer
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

  testWidgets('while talking: how many conversations are left today', (
    tester,
  ) async {
    final r = await show(tester);
    await startTalking(tester, r);
    expect(
      tester.widget<Text>(find.byKey(const Key('conv-left'))).data,
      'Conversations left today: 19',
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets("today's conversations used up: she says when new ones start "
      'and opens what works without one', (tester) async {
    for (final error in ['install-cap', 'daily-cap', 'address-cap']) {
      final r = await show(
        tester,
        worker: FakeWorker(tokenStatus: 429, tokenError: error),
      );
      final shown = <Presentation>[];
      ActionScope.of(tester.element(find.byType(ConversationScreen))).onShow =
          shown.add;
      await tester.tap(find.byKey(const Key('conv-start')));
      await settle(tester);
      expect(r.mic.started, isFalse, reason: error);
      expect(find.byKey(const Key('talk-limit')), findsOneWidget);
      // Said once, in the card, not again as a status line.
      expect(find.byKey(const Key('conv-status')), findsNothing);
      final at = nextAllowance(r.clock.now);
      final time = MaterialLocalizations.of(
        tester.element(find.byKey(const Key('talk-limit'))),
      ).formatTimeOfDay(TimeOfDay.fromDateTime(at));
      expect(
        tester.widget<Text>(find.byKey(const Key('talk-limit-next'))).data,
        "Today's conversations are used up. New ones start at $time.",
      );
      for (final (key, screen) in [
        ('talk-limit-help', AppScreen.help),
        ('talk-limit-wallet', AppScreen.wallet),
        ('talk-limit-today', AppScreen.today),
      ]) {
        await tester.ensureVisible(find.byKey(Key(key)));
        await tester.tap(find.byKey(Key(key)));
        await settle(tester);
        expect(shown.last.screen, screen, reason: key);
      }
      // Trying again is still possible (another network, tomorrow).
      expect(find.byKey(const Key('conv-start')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    }
  });

  test('new conversations start at the next midnight UTC, in local time', () {
    expect(
      nextAllowance(DateTime.utc(2027, 1, 1, 9)),
      DateTime.utc(2027, 1, 2).toLocal(),
    );
    expect(
      nextAllowance(DateTime.utc(2027, 1, 31, 23, 59)),
      DateTime.utc(2027, 2, 1).toLocal(),
    );
    // A local time that is already the next UTC day still counts from UTC.
    expect(
      nextAllowance(DateTime.utc(2027, 12, 31, 0, 0)),
      DateTime.utc(2028, 1, 1).toLocal(),
    );
  });

  for (final (name, w, h, scale, locale) in [
    ('small phone, largest text, Arabic', 320.0, 568.0, 2.0, 'ar'),
    ('small phone, largest text, Bengali', 320.0, 568.0, 2.0, 'bn'),
    ('tablet, German', 820.0, 1180.0, 1.0, 'de'),
  ]) {
    testWidgets('the used-up card fits a $name', (tester) async {
      await show(
        tester,
        locale: Locale(locale),
        worker: FakeWorker(tokenStatus: 429, tokenError: 'install-cap'),
      );
      tester.view.physicalSize = Size(w, h);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pump();
      await scrollAndTap(tester, const Key('conv-start'));
      await settle(tester);
      for (final key in [
        'talk-limit-next',
        'talk-limit-help',
        'talk-limit-wallet',
        'talk-limit-today',
      ]) {
        await tester.scrollUntilVisible(
          find.byKey(Key(key)),
          100,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pump();
        expect(tester.takeException(), isNull, reason: key);
        final box = tester.getRect(find.byKey(Key(key)));
        expect(box.left, greaterThanOrEqualTo(0), reason: key);
        expect(box.right, lessThanOrEqualTo(w), reason: key);
        if (key != 'talk-limit-next') {
          expect(box.height, greaterThanOrEqualTo(48), reason: key);
        }
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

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

  testWidgets('the video face can be switched off: she then speaks from the '
      'phone, and the choice is remembered', (tester) async {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    phoneSurface(tester, height: 1600);
    addTearDown(() {
      linaServer = null;
      linaConfig = null;
    });
    final a = await actions(tester);
    late AppSettings settings;
    await tester.runAsync(() async => settings = await AppSettings.load());
    expect(settings.videoFace, isTrue, reason: 'on unless switched off');
    linaServer = FakeWorker().client();
    linaConfig = () async =>
        const LiveConfig(enabled: true, model: 'm', faceEnabled: true);
    await tester.pumpWidget(
      localized(
        SettingsScope(
          settings: settings,
          child: ActionScope(registry: a, child: const GuideScreen()),
        ),
      ),
    );
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('guide-video-face')));
    await tester.tap(find.byKey(const Key('guide-video-face')));
    await tester.pump();
    expect(settings.videoFace, isFalse);
    await tester.runAsync(() async {
      expect((await AppSettings.load()).videoFace, isFalse);
    });
    await tester.tap(find.byKey(const Key('guide-talk')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ConversationScreen>(find.byType(ConversationScreen))
          .withFace,
      isFalse,
    );
    await tester.pumpWidget(const SizedBox());
  });

  group('tap to talk (INT-01 press-to-speak)', () {
    bool streamEnded(Rig r) => r.live.sent.any(
      (m) => (m['realtimeInput'] as Map?)?['audioStreamEnd'] == true,
    );

    testWidgets('the microphone records only between Speak and Done', (
      tester,
    ) async {
      final r = await show(tester);
      await tester.tap(find.byKey(const Key('conv-tap-mode')));
      await tester.pump();
      await startTalking(tester, r);
      expect(r.mic.started, isFalse, reason: 'nothing recorded before Speak');
      expect(status(tester), 'Tap Speak when you are ready.');
      await tester.tap(find.byKey(const Key('conv-speak')));
      await settle(tester, r.clock, 2);
      expect(r.mic.started, isTrue);
      expect(find.text('Done'), findsOneWidget);
      expect(status(tester), 'Listening… speak whenever you like.');
      r.mic.speak(640);
      await settle(tester, r.clock, 1);
      expect(r.audioSent, 1);
      await tester.tap(find.byKey(const Key('conv-speak')));
      await settle(tester, r.clock, 2);
      expect(r.mic.stops, 1, reason: 'the microphone is off after Done');
      expect(streamEnded(r), isTrue, reason: 'Lina answers at once');
      expect(find.text('Speak'), findsOneWidget);
      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('switched on while talking, the microphone stops; off, it '
        'listens again', (tester) async {
      final r = await show(tester);
      await startTalking(tester, r);
      expect(r.mic.started, isTrue);
      await tester.ensureVisible(find.byKey(const Key('conv-tap-mode')));
      await tester.tap(find.byKey(const Key('conv-tap-mode')));
      await settle(tester, r.clock, 2);
      expect(r.mic.stops, 1);
      expect(streamEnded(r), isTrue);
      await tester.tap(find.byKey(const Key('conv-tap-mode')));
      await settle(tester, r.clock, 2);
      r.mic.speak(640);
      await settle(tester, r.clock, 1);
      expect(r.audioSent, 1, reason: 'open microphone again');
      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('Speak while she talks stops her first', (tester) async {
      final r = await show(tester);
      await tester.tap(find.byKey(const Key('conv-tap-mode')));
      await tester.pump();
      await startTalking(tester, r);
      r.live.server(voice(2000, said: 'A long answer.'));
      await settle(tester, r.clock, 1);
      expect(status(tester), 'Lina is speaking…');
      await tester.tap(find.byKey(const Key('conv-speak')));
      await settle(tester, r.clock, 2);
      expect(r.output.closes, greaterThanOrEqualTo(1), reason: 'stopped');
      r.mic.speak(640);
      await settle(tester, r.clock, 1);
      expect(r.audioSent, 1, reason: 'the traveler is heard at once');
      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester);
      await tester.pumpWidget(const SizedBox());
    });
  });

  group("Lina's speaking language (ACC-02)", () {
    Future<String?> spoken(WidgetTester tester, {String? reply}) async {
      late TripBook book;
      await tester.runAsync(() async {
        book = await currentBook();
        await book.createTrip(
          title: 'Almaty',
          destination: 'KZ',
          replyLanguage: reply,
        );
      });
      final r = await show(tester, trips: book);
      await startTalking(tester, r);
      final body = jsonDecode(
        r.worker.calls.lastWhere((c) => c.$2.path == '/v1/live/token').$4!,
      ) as Map<String, Object?>;
      await tester.pumpWidget(const SizedBox());
      return body['language'] as String?;
    }

    testWidgets("the trip's \"Guide replies in\" is the language she speaks", (
      tester,
    ) async {
      expect(await spoken(tester, reply: 'kk'), 'kk');
      expect(await spoken(tester, reply: 'bn'), 'bn');
    });

    testWidgets('without a choice she speaks the app language (British '
        'English for English)', (tester) async {
      expect(await spoken(tester), 'en-GB');
    });
  });

  group('the Interpreter (WP-13)', () {
    Map<String, Object?> tokenBody(Rig r) => jsonDecode(
      r.worker.calls.lastWhere((c) => c.$2.path == '/v1/live/token').$4!,
    ) as Map<String, Object?>;

    Future<TripBook> tripTo(
      WidgetTester tester,
      String destination, {
      String? local,
    }) async {
      late TripBook book;
      await tester.runAsync(() async {
        book = await currentBook();
        await book.createTrip(
          title: 'Trip',
          destination: destination,
          localLanguage: local,
        );
      });
      return book;
    }

    bool startEnabled(WidgetTester tester) =>
        tester
            .widget<ButtonStyleButton>(find.byKey(const Key('conv-start')))
            .onPressed !=
        null;

    testWidgets('the app\'s and the trip\'s languages; an interpreting '
        'session with no actions and no face', (tester) async {
      final trips = await tripTo(tester, 'JP', local: 'ja');
      final r = await show(
        tester,
        interpreter: true,
        withFace: true,
        trips: trips,
      );
      await tester.pump();
      expect(find.text('Interpreter'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);
      expect(find.text('日本語'), findsOneWidget);
      expect(startEnabled(tester), isTrue);
      await startTalking(tester, r);
      final body = tokenBody(r);
      expect(body['mode'], 'interpret');
      expect(body['languages'], ['en', 'ja']);
      expect(body.containsKey('actions'), isFalse);
      expect(body.containsKey('language'), isFalse);
      expect(
        r.worker.calls.where((c) => c.$2.path == '/v1/face/token'),
        isEmpty,
        reason: 'the Interpreter is voice only',
      );
      expect(r.output.opens, [24000]);
      r.live.server({
        'serverContent': {
          'inputTranscription': {'text': 'Where is the station?'},
        },
      });
      r.live.server(voice(800, said: '駅はどこですか？'));
      await settle(tester, r.clock, 1);
      expect(find.text('Heard'), findsOneWidget);
      expect(find.text('Translation'), findsOneWidget);
      expect(find.text('駅はどこですか？'), findsOneWidget);
      // The bilingual card: both texts, large, for showing (INT-05).
      await tester.tap(find.byKey(const Key('interp-card')));
      await settle(tester, r.clock, 20);
      expect(
        tester
            .widget<SelectableText>(find.byKey(const Key('phrase-translation')))
            .data,
        '駅はどこですか？',
      );
      expect(
        tester
            .widget<SelectableText>(find.byKey(const Key('phrase-original')))
            .data,
        'Where is the station?',
      );
      Navigator.of(tester.element(find.byType(PhraseCard))).pop();
      // The card's page slides away before the conversation can be tapped.
      await settle(tester, r.clock, 50);
      expect(find.byType(PhraseCard), findsNothing);
      // The languages stay as they are while it runs.
      expect(
        tester
            .widget<IconButton>(find.byKey(const Key('interp-swap')))
            .onPressed,
        isNull,
      );
      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a local who declines being recorded: tap to talk, typed '
        'words, the bilingual card, the microphone never opened (INT-05)', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      final trips = await tripTo(tester, 'JP', local: 'ja');
      final r = await show(tester, interpreter: true, trips: trips);
      await tester.pump();
      // The traveller turns on "tap to talk" before starting.
      await tester.tap(find.byKey(const Key('conv-tap-mode')));
      await tester.pump();
      await startTalking(tester, r);
      expect(r.mic.started, isFalse, reason: 'nobody is recorded');
      await tester.enterText(
        find.byKey(const Key('conv-text')),
        'Where is the station?',
      );
      await tester.tap(find.byKey(const Key('conv-send')));
      await settle(tester);
      expect(
        (r.live.sent.last['realtimeInput'] as Map)['text'],
        'Where is the station?',
      );
      r.live.server(voice(800, said: '駅はどこですか？'));
      await settle(tester, r.clock, 1);
      await tester.tap(find.byKey(const Key('interp-card')));
      await settle(tester, r.clock, 20);
      expect(
        tester
            .widget<SelectableText>(find.byKey(const Key('phrase-translation')))
            .data,
        '駅はどこですか？',
      );
      expect(
        tester
            .widget<SelectableText>(find.byKey(const Key('phrase-original')))
            .data,
        'Where is the station?',
      );
      expect(r.mic.started, isFalse);
      Navigator.of(tester.element(find.byType(PhraseCard))).pop();
      await settle(tester, r.clock, 50);
      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester);
      // Nothing of the exchange is kept on the phone.
      final prefs = await SharedPreferences.getInstance();
      for (final k in prefs.getKeys()) {
        expect('${prefs.get(k)}', isNot(contains('Where is the station')));
        expect('${prefs.get(k)}', isNot(contains('駅はどこですか')));
      }
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('without a trip the other language is chosen; the same '
        'language twice is refused; swap', (tester) async {
      final r = await show(tester, interpreter: true);
      await tester.pump();
      expect(find.text('Choose a language'), findsOneWidget);
      expect(startEnabled(tester), isFalse);
      await tester.tap(find.byKey(const Key('interp-theirs')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Español').last);
      await tester.pumpAndSettle();
      expect(startEnabled(tester), isTrue);
      await tester.tap(find.byKey(const Key('interp-swap')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('interp-theirs')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Español').last);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('interp-same')), findsOneWidget);
      expect(startEnabled(tester), isFalse);
      await tester.tap(find.byKey(const Key('interp-theirs')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('English').last);
      await tester.pumpAndSettle();
      await startTalking(tester, r);
      expect(tokenBody(r)['languages'], ['es', 'en'], reason: 'swapped');
      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a trip without a local language: its country\'s first', (
      tester,
    ) async {
      useDiskRegistry();
      final trips = await tripTo(tester, 'TH');
      await show(tester, interpreter: true, trips: trips);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 500)),
      );
      await tester.pump();
      expect(find.text('ไทย'), findsOneWidget);
      expect(startEnabled(tester), isTrue);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a narrow phone at 2x text: nothing overflows', (tester) async {
      final trips = await tripTo(tester, 'JP', local: 'ja');
      await show(tester, interpreter: true, trips: trips);
      tester.view.physicalSize = const Size(320, 900);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pump();
      expect(tester.takeException(), isNull);
      // Both language choices are drawn whole: each name as tall as its
      // lines need (the dense dropdown cut the second line away).
      for (final key in ['interp-mine', 'interp-theirs']) {
        final names = find.descendant(
          of: find.byKey(Key(key)),
          matching: find.byType(RichText),
        );
        expect(names, findsWidgets, reason: key);
        for (final e in names.evaluate()) {
          final p = e.renderObject! as RenderParagraph;
          if (p.size.width == 0) continue;
          expect(
            p.size.height + 0.5,
            greaterThanOrEqualTo(p.getMinIntrinsicHeight(p.size.width)),
            reason: '$key: ${p.text.toPlainText()}',
          );
        }
      }
      await tester.pumpWidget(const SizedBox());
    });
  });

  testWidgets('camera help: a photo goes to Lina as an image, then the '
      'question; it stays on screen above her answer', (tester) async {
    // A real JPEG, so the screen can draw it.
    final jpeg = File('assets/guide/guide1/rest.jpg').readAsBytesSync();
    final asked = <ImageSource>[];
    final r = await show(
      tester,
      photo: (source) async {
        asked.add(source);
        return jpeg;
      },
    );
    expect(
      find.byKey(const Key('conv-camera')),
      findsNothing,
      reason: 'offered while talking',
    );
    await startTalking(tester, r);
    await tester.tap(find.byKey(const Key('conv-camera')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('conv-photo-take')));
    await settle(tester);
    expect(asked, [ImageSource.camera]);
    final video = r.live.sent.lastWhere(
      (m) => (m['realtimeInput'] as Map?)?['video'] != null,
    );
    expect((video['realtimeInput']! as Map)['video'], {
      'data': base64Encode(jpeg),
      'mimeType': 'image/jpeg',
    });
    // Then the question, which starts her turn.
    final i = r.live.sent.indexOf(video);
    expect(
      (r.live.sent[i + 1]['realtimeInput']! as Map)['text'],
      'Look at this photo and tell me what it means and what I should do.',
    );
    expect(find.byKey(const Key('conv-photo')), findsOneWidget);
    expect(find.text('Lina is looking at this'), findsOneWidget);

    // Cancelled: nothing is sent.
    final before = r.live.sent.length;
    await tester.tap(find.byKey(const Key('conv-camera')));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(r.live.sent.length, before);
  });

  group('continue where you left off (WP-28)', () {
    const handle = {
      'sessionResumptionUpdate': {'newHandle': 'h-2', 'resumable': true},
    };

    /// A conversation in which she answered and the Live API gave a handle,
    /// then the traveler tapped End.
    Future<Rig> talkedAndEnded(WidgetTester tester, {TripBook? trips}) async {
      final r = await show(tester, trips: trips);
      await startTalking(tester, r);
      r.live.server(handle);
      r.live.server(voice(200, said: 'The Fushimi Inari gates open at dawn.'));
      r.live.server(turnDone);
      await settle(tester, r.clock, 30);
      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester, r.clock);
      return r;
    }

    Map<String, Object?> setupOf(FakeTransport t) =>
        (t.sent.first['setup']! as Map).cast<String, Object?>();

    testWidgets('after End: her last words, Continue resumes the same '
        'conversation with a new pass', (tester) async {
      final r = await talkedAndEnded(tester);
      expect(find.byKey(const Key('conv-continue-card')), findsOneWidget);
      expect(
        tester.widget<Text>(find.byKey(const Key('conv-continue-last'))).data,
        'Last words: “The Fushimi Inari gates open at dawn.”',
      );
      expect(find.textContaining('up to 2 hours'), findsOneWidget);
      expect(find.text('Start a new conversation'), findsOneWidget);

      final first = r.live;
      r.live = FakeTransport();
      await tester.tap(find.byKey(const Key('conv-continue')));
      await settle(tester);
      expect((setupOf(r.live)['sessionResumption']! as Map)['handle'], 'h-2');
      expect(setupOf(first)['sessionResumption'], isEmpty);
      // A pass of its own: continuing counts as a conversation.
      expect(
        r.worker.calls.where((c) => c.$2.path == '/v1/live/token'),
        hasLength(2),
      );
      r.live.server({'setupComplete': {}});
      await settle(tester);
      expect(find.byKey(const Key('conv-end')), findsOneWidget);
      expect(find.byKey(const Key('conv-continue-card')), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('Start a new conversation: no handle, and the earlier one is '
        'not offered again', (tester) async {
      final r = await talkedAndEnded(tester);
      r.live = FakeTransport();
      await tester.tap(find.byKey(const Key('conv-start')));
      await settle(tester);
      expect(setupOf(r.live)['sessionResumption'], isEmpty);
      r.live.server({'setupComplete': {}});
      await settle(tester);
      await tester.tap(find.byKey(const Key('conv-end')));
      await settle(tester);
      // This one gave no handle: nothing to continue.
      expect(find.byKey(const Key('conv-continue-card')), findsNothing);
      expect(pausedTalk, isNull);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('the Live API no longer has it: said plainly, then a new one', (
      tester,
    ) async {
      final r = await talkedAndEnded(tester);
      r.live = FakeTransport();
      await tester.tap(find.byKey(const Key('conv-continue')));
      await settle(tester);
      await r.live.drop(1008);
      await settle(tester);
      expect(
        status(tester),
        'The earlier conversation could not be continued. Start a new one.',
      );
      expect(find.byKey(const Key('conv-continue-card')), findsNothing);
      expect(find.text('Start talking'), findsOneWidget);
      expect(find.byKey(const Key('conv-end')), findsNothing);
      expect(pausedTalk, isNull, reason: 'not offered again');
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('offered for 110 minutes, in the same trip only', (
      tester,
    ) async {
      final trips = await (() async {
        late TripBook b;
        await tester.runAsync(() async {
          b = await currentBook();
          await b.createTrip(title: 'Kyoto', destination: 'JP');
        });
        return b;
      })();
      final r = await talkedAndEnded(tester, trips: trips);
      expect(pausedTalk!.tripId, trips.active!.id);
      r.clock.now = r.clock.now.add(const Duration(minutes: 109));
      await tester.pump();
      expect(find.byKey(const Key('conv-continue-card')), findsOneWidget);
      // The page stayed open past it: Continue says so, and uses no pass.
      r.clock.now = r.clock.now.add(const Duration(minutes: 2));
      await tester.tap(find.byKey(const Key('conv-continue')));
      await settle(tester);
      expect(
        status(tester),
        'The earlier conversation could not be continued. Start a new one.',
      );
      expect(
        r.worker.calls.where((c) => c.$2.path == '/v1/live/token'),
        hasLength(1),
      );
      expect(find.byKey(const Key('conv-continue-card')), findsNothing);
      expect(find.text('Start talking'), findsOneWidget);
      // Another trip: not this conversation's.
      expect(
        LivePause(
          handle: 'h',
          endedAt: r.clock.now,
          linaSaid: '',
          tripId: 'a',
        ).canContinue(r.clock.now, 'b'),
        isFalse,
      );
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('leaving the page while talking keeps it to continue', (
      tester,
    ) async {
      final r = await show(tester);
      await startTalking(tester, r);
      r.live.server(handle);
      await settle(tester);
      await tester.pumpWidget(const SizedBox());
      expect(pausedTalk?.handle, 'h-2');
    });

    testWidgets('never in the Interpreter', (tester) async {
      pausedTalk = LivePause(
        handle: 'h',
        endedAt: DateTime.utc(2027, 1, 1, 9),
        linaSaid: 'Hello',
      );
      late TripBook trips;
      await tester.runAsync(() async {
        trips = await currentBook();
        await trips.createTrip(
          title: 'Trip',
          destination: 'JP',
          localLanguage: 'ja',
        );
      });
      final r = await show(tester, interpreter: true, trips: trips);
      pausedTalk = LivePause(
        handle: 'h',
        endedAt: r.clock.now,
        linaSaid: 'Hello',
        tripId: trips.active!.id,
      );
      await tester.pump();
      expect(find.byKey(const Key('conv-continue-card')), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('the card fits a 320-wide phone at 2x text', (tester) async {
      await talkedAndEnded(tester);
      tester.view.physicalSize = const Size(320, 1400);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  });

  testWidgets('camera help is not in the Interpreter', (tester) async {
    final r = await show(tester, interpreter: true, photo: (_) async => null);
    await startTalking(tester, r);
    expect(find.byKey(const Key('conv-camera')), findsNothing);
  });

  testWidgets('her face stays in sight: a small face floats when the big one '
      'scrolls away, and a tap brings it back', (tester) async {
    final r = await show(tester);
    tester.view.physicalSize = const Size(360 * 3, 700 * 3);
    await startTalking(tester, r);
    // Words to scroll through.
    r.live.server(voice(400, said: 'Puducherry has a French Quarter. ' * 30));
    await settle(tester, r.clock, 3);
    Finder bubble() => find.byKey(const Key('conv-bubble')).hitTestable();
    expect(bubble(), findsNothing, reason: 'the big face is in view');
    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await settle(tester, r.clock, 12);
    expect(bubble(), findsOneWidget);
    expect(find.byKey(const Key('conv-bubble-face')), findsOneWidget);
    await tester.tap(bubble());
    await settle(tester, r.clock, 20);
    expect(bubble(), findsNothing);
    expect(find.byKey(const Key('conv-still')).hitTestable(), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('no floating face before talking or in the Interpreter', (
    tester,
  ) async {
    final r = await show(tester, interpreter: true);
    await startTalking(tester, r);
    expect(find.byKey(const Key('conv-bubble')), findsNothing);
  });
}
