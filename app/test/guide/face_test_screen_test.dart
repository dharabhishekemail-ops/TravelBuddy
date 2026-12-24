/// WP-28: the video face test page, end to end against stand-ins for the
/// server, Simli and Gemini Live.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/guide/face_test_screen.dart';
import 'package:travelbuddy/guide/guide_screen.dart';

import '../conversation/fakes.dart';
import '../helpers.dart';

class Rig {
  Rig(this.worker, this.link, this.room, this.live);
  final FakeWorker worker;
  final FakeLink link;
  final FakeRoom room;
  final FakeTransport live;
}

Future<Rig> show(WidgetTester tester, {FakeWorker? worker}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  phoneSurface(tester, height: 1400);
  late ActionRegistry actions;
  await tester.runAsync(() async {
    actions = buildAppActions(
      trips: await currentBook(),
      medication: await currentMedication(),
      settings: await currentSettings(),
    );
  });
  final r = Rig(
    worker ?? FakeWorker(),
    FakeLink(),
    FakeRoom(),
    FakeTransport(),
  );
  await tester.pumpWidget(
    localized(
      ActionScope(
        registry: actions,
        child: FaceTestScreen(
          worker: r.worker.client(),
          room: r.room,
          openFace: (_) async => r.link,
          connectLive: (_) async => r.live,
        ),
      ),
    ),
  );
  return r;
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
}

String messageText(WidgetTester tester) =>
    tester.widget<Text>(find.byKey(const Key('face-test-message'))).data!;

void main() {
  tearDown(() {
    faceTestAvailable = null;
    faceTestWorker = null;
  });

  testWidgets('a session: the face, then Lina\'s voice into it, then stop', (
    tester,
  ) async {
    final r = await show(tester);
    expect(find.byKey(const Key('face-test-start')), findsOneWidget);
    expect(
      find.text(
        "A test of a realistic face that speaks with Lina's live voice. It uses the internet, and a session lasts at most 3 minutes.",
      ),
      findsOneWidget,
    );
    expect(find.byKey(const Key('face-test-still')), findsOneWidget);

    await tester.tap(find.byKey(const Key('face-test-start')));
    await settle(tester);
    expect(messageText(tester), 'Connecting…');
    r.link.server(connectionInfo);
    await settle(tester);
    // The face is shown; Lina's voice connects with the face's voice name.
    expect(r.live.sent.first['setup'], isNotNull);
    final ticket = r.worker.calls.firstWhere(
      (c) => c.$2.path == '/v1/live/token',
    );
    expect((jsonDecode(ticket.$4!) as Map)['voice'], faceTestVoice);
    r.live.server({'setupComplete': {}});
    await settle(tester);
    expect(find.byKey(const Key('face-test-message')), findsNothing);

    await tester.tap(find.byKey(const Key('face-test-hello')));
    await settle(tester);
    expect(
      (r.live.sent.last['realtimeInput'] as Map)['text'],
      startsWith('Please greet me warmly'),
    );

    // Her voice (24 kHz) reaches the face at 16 kHz; her words are captioned.
    final pcm24 = Uint8List.fromList([0, 0, 30, 0, 60, 0, 90, 0]);
    r.live.server({
      'serverContent': {
        'modelTurn': {
          'parts': [
            {
              'inlineData': {
                'mimeType': 'audio/pcm;rate=24000',
                'data': base64Encode(pcm24),
              },
            },
          ],
        },
        'outputTranscription': {'text': 'Hello! I am Lina.'},
      },
    });
    await settle(tester);
    expect(r.link.sent.single, Uint8List.fromList([0, 0, 45, 0]));
    expect(find.text('Hello! I am Lina.'), findsOneWidget);

    r.live.server({
      'serverContent': {'interrupted': true},
    });
    await settle(tester);
    expect(r.link.sent.last, 'SKIP');

    await tester.tap(find.byKey(const Key('face-test-stop')));
    await settle(tester);
    expect(r.link.sent.last, 'DONE');
    expect(r.room.leaves, 1);
    expect(messageText(tester), 'The session has ended.');
    expect(find.byKey(const Key('face-test-start')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the face service ending the session ends the voice too', (
    tester,
  ) async {
    final r = await show(tester);
    await tester.tap(find.byKey(const Key('face-test-start')));
    await settle(tester);
    r.link.server(connectionInfo);
    await settle(tester);
    r.live.server({'setupComplete': {}});
    await settle(tester);
    r.link.server('STOP');
    await settle(tester);
    expect(r.live.closeCode, isNotNull);
    expect(messageText(tester), 'The session has ended.');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('refusals in plain words', (tester) async {
    for (final (worker, text) in [
      (
        FakeWorker(faceStatus: 429, faceError: 'install-cap'),
        "Today's video face sessions are used up. Please try again tomorrow.",
      ),
      (
        FakeWorker(faceStatus: 503, faceError: 'face-off'),
        'The video face is not available right now. Please try again later.',
      ),
    ]) {
      final r = await show(tester, worker: worker);
      await tester.tap(find.byKey(const Key('face-test-start')));
      await settle(tester);
      expect(messageText(tester), text);
      expect(r.link.sent, isEmpty);
      expect(find.byKey(const Key('face-test-start')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('the voice refused after the face started: the face is stopped', (
    tester,
  ) async {
    final r = await show(
      tester,
      worker: FakeWorker(tokenStatus: 503, tokenError: 'live-off'),
    );
    await tester.tap(find.byKey(const Key('face-test-start')));
    await settle(tester);
    r.link.server(connectionInfo);
    await settle(tester);
    expect(r.link.sent.last, 'DONE');
    expect(
      messageText(tester),
      'The video face is not available right now. Please try again later.',
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the guide page offers the test only when the server says so', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    phoneSurface(tester, height: 1400);
    await tester.pumpWidget(localized(const GuideScreen()));
    await tester.pump();
    expect(find.byKey(const Key('guide-face-test')), findsNothing);
    await tester.pumpWidget(const SizedBox());

    faceTestWorker = FakeWorker().client();
    faceTestAvailable = () async => false;
    await tester.pumpWidget(localized(const GuideScreen()));
    await tester.pump();
    expect(find.byKey(const Key('guide-face-test')), findsNothing);
    await tester.pumpWidget(const SizedBox());

    faceTestAvailable = () async => throw StateError('offline');
    await tester.pumpWidget(localized(const GuideScreen()));
    await tester.pump();
    expect(find.byKey(const Key('guide-face-test')), findsNothing);
    await tester.pumpWidget(const SizedBox());

    faceTestAvailable = () async => true;
    late ActionRegistry actions;
    await tester.runAsync(() async {
      actions = buildAppActions(
        trips: await currentBook(),
        medication: await currentMedication(),
        settings: await currentSettings(),
      );
    });
    await tester.pumpWidget(
      localized(ActionScope(registry: actions, child: const GuideScreen())),
    );
    await tester.pump();
    expect(find.text("Try Lina's video face (test)"), findsOneWidget);
    await tester.tap(find.byKey(const Key('guide-face-test')));
    await tester.pumpAndSettle();
    expect(find.byType(FaceTestScreen), findsOneWidget);
    expect(find.text('Video face (test)'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
