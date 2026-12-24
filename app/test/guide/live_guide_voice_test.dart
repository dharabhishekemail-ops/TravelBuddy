/// WP-11, WP-28: Lina reads her page aloud with the live voice; timings,
/// stopping, and the phone voice standing in.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/conversation/live_session.dart';
import 'package:travelbuddy/conversation/voice_output.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/guide/guide_screen.dart';
import 'package:travelbuddy/guide/guide_voice.dart';
import 'package:travelbuddy/guide/live_guide_voice.dart';

import '../conversation/fakes.dart';
import '../helpers.dart';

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

/// The phone's voice, standing in.
class PhoneVoice implements GuideVoice {
  final List<String> spoken = [];
  bool speaks = true;
  int stops = 0;

  @override
  Future<bool> canSpeak(String languageTag) async => speaks;

  @override
  Future<void> speak(
    String text,
    String languageTag, {
    required void Function(int start, int end) onWord,
    required VoidCallback onDone,
  }) async {
    spoken.add(text);
    onDone();
  }

  @override
  Future<void> stop() async => stops++;
}

class Clock {
  DateTime now = DateTime.utc(2027, 1, 1, 9);
  DateTime call() => now;
}

class Rig {
  Rig(
    this.voice,
    this.worker,
    this.output,
    this.phone,
    this.transports,
    this.clock,
  );
  final LiveGuideVoice voice;
  final FakeWorker worker;
  final FakeOutput output;
  final PhoneVoice phone;
  final List<FakeTransport> transports;
  final Clock clock;
  FakeTransport get t => transports.last;
  int get passes =>
      worker.calls.where((c) => c.$2.path == '/v1/live/token').length;
}

Future<Rig> rig(WidgetTester tester, {FakeWorker? worker}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  late ActionRegistry actions;
  await tester.runAsync(() async {
    actions = buildAppActions(
      trips: await currentBook(),
      medication: await currentMedication(),
      settings: await currentSettings(),
    );
  });
  final w = worker ?? FakeWorker();
  final transports = <FakeTransport>[];
  final output = FakeOutput();
  final phone = PhoneVoice();
  final clock = Clock();
  final voice = LiveGuideVoice(
    open: ({required language, required onAudio, required onTurnComplete}) {
      transports.add(FakeTransport());
      return LiveSession(
        actions: actions,
        worker: w.client(),
        language: language,
        voice: linaVoice,
        connect: (_) async => transports.last,
        onAudio: onAudio,
        onTurnComplete: onTurnComplete,
      );
    },
    output: output,
    fallback: phone,
    clock: clock.call,
  );
  return Rig(voice, w, output, phone, transports, clock);
}

Future<void> pumpFor(WidgetTester tester, Clock clock, Duration d) async {
  final step = const Duration(milliseconds: 20);
  for (var t = Duration.zero; t < d; t += step) {
    clock.now = clock.now.add(step);
    await tester.pump(step);
  }
}

/// [ms] of 24 kHz audio.
Map<String, Object?> audio(int ms) => {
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
  },
};

const turnComplete = {
  'serverContent': {'turnComplete': true},
};

/// Starts speaking and completes the server's setup.
Future<void> speak(
  WidgetTester tester,
  Rig r,
  String text,
  List<String> words,
  List<String> done, {
  String language = 'en',
}) async {
  final before = r.transports.length;
  final f = r.voice.speak(
    text,
    language,
    onWord: (s, e) => words.add(text.substring(s, e)),
    onDone: () => done.add(text),
  );
  await tester.pump();
  await tester.pump();
  if (r.transports.length > before) {
    r.t.server({'setupComplete': {}});
  }
  await tester.pump();
  await f;
}

void main() {
  testWidgets('she reads the words aloud; underline and end follow her audio', (
    tester,
  ) async {
    final r = await rig(tester);
    final words = <String>[];
    final done = <String>[];
    const text = 'Hello! I am Lina, your guide.';
    await speak(tester, r, text, words, done);
    // She is asked to read exactly the words on the screen.
    final ask = (r.t.sent.last['realtimeInput'] as Map)['text'] as String;
    expect(ask, contains('exactly as written'));
    expect(ask, endsWith(text));
    // English in a British accent: the language code conditions it.
    expect(ask, contains('London accent'));
    final pass = r.worker.calls.firstWhere(
      (c) => c.$2.path == '/v1/live/token',
    );
    expect((jsonDecode(pass.$4!) as Map)['language'], 'en-GB');
    expect(r.passes, 1);

    // Her audio: 2 s, all of it at once, then the turn ends.
    r.t.server(audio(1000));
    r.t.server(audio(1000));
    await tester.pump();
    expect(r.output.opens, [24000]);
    expect(r.output.fed.length, 2);
    expect(words, ['Hello!'], reason: 'the first word at once');
    r.t.server(turnComplete);
    await pumpFor(tester, r.clock, const Duration(milliseconds: 1000));
    // Half way through her 2 s the estimate, stretched to 2 s, is mid-text.
    expect(words.length, inInclusiveRange(2, 5));
    expect(done, isEmpty);
    await pumpFor(tester, r.clock, const Duration(milliseconds: 1200));
    expect(words, ['Hello!', 'I', 'am', 'Lina,', 'your', 'guide.']);
    expect(done, [text]);
    expect(r.output.closes, greaterThanOrEqualTo(1));

    // A second time on the same page: the same session, no new pass.
    final words2 = <String>[];
    await speak(tester, r, text, words2, done);
    expect(r.passes, 1);
    expect(r.transports.length, 1);
    r.t.server(audio(300));
    r.t.server(turnComplete);
    await pumpFor(tester, r.clock, const Duration(milliseconds: 600));
    expect(done.length, 2);
    expect(r.phone.spoken, isEmpty);
    await r.voice.close();
    expect(r.t.closeCode, isNotNull);
  });

  testWidgets('stopping ends at once; the rest of that answer is not played', (
    tester,
  ) async {
    final r = await rig(tester);
    final done = <String>[];
    await speak(tester, r, 'First words here.', [], done);
    r.t.server(audio(500));
    await tester.pump();
    await r.voice.stop();
    expect(done, ['First words here.']);
    final closes = r.output.closes;
    expect(closes, greaterThanOrEqualTo(1));
    await r.voice.stop(); // nothing more to stop: the phone voice is told
    expect(done.length, 1);

    // The next words start while the first answer's audio still arrives.
    await speak(tester, r, 'Second words.', [], done);
    final fed = r.output.fed.length;
    r.t.server(audio(500)); // still the first answer
    r.t.server(turnComplete); // the first answer ends
    await tester.pump();
    expect(r.output.fed.length, fed, reason: 'old audio dropped');
    r.t.server(audio(200)); // the second answer
    await tester.pump();
    expect(r.output.fed.length, fed + 1);
    r.t.server(turnComplete);
    await pumpFor(tester, r.clock, const Duration(milliseconds: 500));
    expect(done, ['First words here.', 'Second words.']);
    await r.voice.close();
  });

  testWidgets('refused by the server: the phone voice speaks, no more passes', (
    tester,
  ) async {
    final r = await rig(
      tester,
      worker: FakeWorker(tokenStatus: 429, tokenError: 'install-cap'),
    );
    final done = <String>[];
    expect(await r.voice.canSpeak('en'), isTrue);
    await speak(tester, r, 'Hello there.', [], done);
    expect(r.phone.spoken, ['Hello there.']);
    expect(done, ['Hello there.']);
    await speak(tester, r, 'Again.', [], done);
    expect(r.phone.spoken, ['Hello there.', 'Again.']);
    expect(r.passes, 1);
    r.phone.speaks = false;
    expect(await r.voice.canSpeak('xx'), isFalse);
    // With nothing of hers playing, stop goes to the phone voice.
    final before = r.phone.stops;
    await r.voice.stop();
    expect(r.phone.stops, before + 1);
  });

  testWidgets('no audio in time, or a turn without audio: the phone voice', (
    tester,
  ) async {
    final r = await rig(tester);
    final done = <String>[];
    await speak(tester, r, 'Silent one.', [], done);
    await pumpFor(tester, r.clock, const Duration(seconds: 9));
    expect(r.phone.spoken, ['Silent one.']);
    expect(done, ['Silent one.']);

    await speak(tester, r, 'Empty turn.', [], done);
    r.t.server(turnComplete); // the late end of the first turn
    r.t.server(turnComplete); // this turn, with no audio
    await tester.pump();
    expect(r.phone.spoken, ['Silent one.', 'Empty turn.']);
    await r.voice.close();
  });

  testWidgets(
    'the connection lost while she speaks: ends after what was heard',
    (tester) async {
      final r = await rig(tester);
      final done = <String>[];
      await speak(tester, r, 'Cut short.', [], done);
      r.t.server(audio(400));
      await tester.pump();
      await r.t.drop(1011);
      await pumpFor(tester, r.clock, const Duration(milliseconds: 700));
      expect(done, ['Cut short.']);
      // The next words open a new session.
      await speak(tester, r, 'New one.', [], done);
      expect(r.transports.length, 2);
      await r.voice.close();
    },
  );

  testWidgets('another language opens a session in that language', (
    tester,
  ) async {
    final r = await rig(tester);
    await speak(tester, r, 'Hello.', [], []);
    await speak(tester, r, 'こんにちは。', [], [], language: 'ja');
    expect(r.transports.length, 2);
    final second = r.worker.calls
        .where((c) => c.$2.path == '/v1/live/token')
        .last;
    expect((jsonDecode(second.$4!) as Map)['language'], 'ja');
    expect((jsonDecode(second.$4!) as Map)['voice'], linaVoice);
    await r.voice.close();
  });

  test('each language with its own accent; English British', () {
    expect(liveLanguageFor('en'), 'en-GB');
    expect(liveLanguageFor('en-US'), 'en-GB');
    expect(liveLanguageFor('zh-CN'), 'zh-Hans');
    expect(liveLanguageFor('zh-Hans'), 'zh-Hans');
    expect(liveLanguageFor('zh-TW'), 'zh-Hant');
    expect(liveLanguageFor('zh_Hant'), 'zh-Hant');
    expect(liveLanguageFor('pt'), 'pt-BR');
    expect(liveLanguageFor('pt-PT'), 'pt-PT');
    expect(liveLanguageFor('pl'), 'pl');
    expect(liveLanguageFor('bn-IN'), 'bn');
    expect(accentFor('en-GB'), contains('London'));
    expect(accentFor('pl'), contains('native speaker'));
  });

  testWidgets('the guide page uses the live voice when the app set it up', (
    tester,
  ) async {
    final r = await rig(tester);
    liveGuideVoiceFor = (_) => r.voice;
    addTearDown(() => liveGuideVoiceFor = null);
    late ActionRegistry actions;
    await tester.runAsync(() async {
      actions = buildAppActions(
        trips: await currentBook(),
        medication: await currentMedication(),
        settings: await currentSettings(),
      );
    });
    phoneSurface(tester, height: 1400);
    await tester.pumpWidget(
      localized(ActionScope(registry: actions, child: const GuideScreen())),
    );
    await tester.tap(find.byKey(const Key('guide-hear')));
    await tester.pump();
    await tester.pump();
    r.t.server({'setupComplete': {}});
    await tester.pump();
    await tester.pump();
    final ask = (r.t.sent.last['realtimeInput'] as Map)['text'] as String;
    expect(ask, contains("I'm Lina, your AI guide."));
    // Leaving the page ends the session.
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(r.t.closeCode, isNotNull);
  });
}
