/// WP-28: Lina's video face session (Simli's signalling, LiveKit room).
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/conversation/face_session.dart';
import 'package:travelbuddy/conversation/worker_client.dart';

import 'fakes.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  ({FaceSession face, FakeRoom room, List<Uri> opened, FakeLink link}) make({
    FakeWorker? worker,
    Duration timeout = const Duration(seconds: 5),
  }) {
    final room = FakeRoom();
    final link = FakeLink();
    final opened = <Uri>[];
    final face = FaceSession(
      tickets: (worker ?? FakeWorker()).client().faceTicket,
      room: room,
      open: (uri) async {
        opened.add(uri);
        return link;
      },
      startTimeout: timeout,
    );
    return (face: face, room: room, opened: opened, link: link);
  }

  test('a session: pass, Simli socket, room, then the face is shown', () async {
    final s = make();
    final states = <FaceStatus>[];
    s.face.addListener(() => states.add(s.face.status));
    final started = s.face.start();
    await pumpEventQueue();
    expect(s.face.status, FaceStatus.connecting);
    expect(
      s.opened.single.toString(),
      'wss://api.simli.ai/compose/webrtc/livekit?session_token=sess-2',
    );
    s.link.server('START');
    s.link.server('{"destination":"x","session_id":"y"}');
    s.link.server(connectionInfo);
    await started;
    expect(s.face.status, FaceStatus.ready);
    expect(s.face.seconds, 180);
    expect(s.room.joins.single, ('wss://room.example', 'lk-token'));
    expect(states.first, FaceStatus.connecting);
    expect(states.last, FaceStatus.ready);

    // Lina's voice goes to Simli as bytes; an interruption clears its buffer.
    s.face.sendAudio(Uint8List.fromList([1, 2, 3, 4]));
    s.face.sendAudio(Uint8List(0));
    s.face.clear();
    expect(s.link.sent, [
      Uint8List.fromList([1, 2, 3, 4]),
      'SKIP',
    ]);
    s.link.server('SPEAK');
    await pumpEventQueue();
    expect(s.face.speaking, isTrue);
    s.link.server('SILENT');
    await pumpEventQueue();
    expect(s.face.speaking, isFalse);

    await s.face.stop();
    expect(s.face.status, FaceStatus.ended);
    expect(s.face.ended, FaceEnd.closed);
    expect(s.link.sent.last, 'DONE', reason: 'Simli stops counting at once');
    expect(s.link.closed, isTrue);
    expect(s.room.leaves, 1);
    // After the end nothing is sent, and stopping again does nothing.
    s.face.sendAudio(Uint8List.fromList([5, 6]));
    s.face.clear();
    await s.face.stop();
    expect(s.link.sent.last, 'DONE');
    expect(s.room.leaves, 1);
  });

  test(
    'audio before the face is shown is dropped; a second start waits',
    () async {
      final s = make();
      final started = s.face.start();
      await pumpEventQueue();
      s.face.sendAudio(Uint8List.fromList([1, 2]));
      s.face.clear();
      await s.face.start(); // already connecting: nothing new
      expect(s.opened.length, 1);
      s.link.server(connectionInfo);
      await started;
      expect(s.link.sent, isEmpty);
    },
  );

  test('Simli ending the session: time limit or error', () async {
    for (final (message, why) in [
      ('STOP', FaceEnd.timeUp),
      ('ENDFRAME', FaceEnd.timeUp),
      ('ERROR: Invalid session', FaceEnd.lost),
      ('RATE limited', FaceEnd.lost),
    ]) {
      final s = make();
      final started = s.face.start();
      await pumpEventQueue();
      s.link.server(connectionInfo);
      await started;
      s.link.server(message);
      await pumpEventQueue();
      expect(s.face.status, FaceStatus.ended, reason: message);
      expect(s.face.ended, why, reason: message);
      expect(s.link.sent, isNot(contains('DONE')), reason: message);
      expect(s.room.leaves, 1, reason: message);
    }
  });

  test(
    'the connection or the room breaking ends the session as lost',
    () async {
      final a = make();
      final startedA = a.face.start();
      await pumpEventQueue();
      a.link.server(connectionInfo);
      await startedA;
      await a.link.drop();
      await pumpEventQueue();
      expect(a.face.ended, FaceEnd.lost);

      final b = make();
      final startedB = b.face.start();
      await pumpEventQueue();
      b.link.server(connectionInfo);
      await startedB;
      b.room.left!();
      await pumpEventQueue();
      expect(b.face.ended, FaceEnd.lost);
    },
  );

  test(
    'broken connection details, a failed join, or no video in time',
    () async {
      for (final info in [
        'LIVEKIT not json',
        '{"livekit_url":"","livekit_token":"t"}',
        '{"livekit_url":"wss://x"}',
      ]) {
        final s = make();
        final started = s.face.start();
        await pumpEventQueue();
        s.link.server(info);
        await started;
        expect(s.face.ended, FaceEnd.lost, reason: info);
      }
      final failing = make();
      failing.room.failJoin = true;
      final f = failing.face.start();
      await pumpEventQueue();
      failing.link.server(connectionInfo);
      await f;
      expect(failing.face.ended, FaceEnd.lost);

      final slow = make(timeout: const Duration(milliseconds: 50));
      slow.room.showVideo = false;
      final started = slow.face.start();
      await pumpEventQueue();
      slow.link.server(connectionInfo);
      await started;
      expect(slow.face.ended, FaceEnd.lost);
      expect(slow.room.leaves, 1);
      // Unknown text and binary messages are ignored.
      final s = make();
      final st = s.face.start();
      await pumpEventQueue();
      s.link.server('WARNING: something');
      s.link.server(Uint8List(3));
      s.link.server('ACK');
      s.link.server(connectionInfo);
      await st;
      expect(s.face.status, FaceStatus.ready);
      // A socket that is closing does not crash a send.
      s.link.failSend = true;
      s.face.sendAudio(Uint8List.fromList([1, 2]));
      await s.face.stop();
      expect(s.face.status, FaceStatus.ended);
    },
  );

  test('the server refusing a pass, and the socket failing to open', () async {
    final refused = make(
      worker: FakeWorker(faceStatus: 429, faceError: 'install-cap'),
    );
    await refused.face.start();
    expect(refused.face.ended, FaceEnd.refused);
    expect(refused.face.refusal, LiveRefusal.phoneLimit);
    expect(refused.opened, isEmpty);
    expect(refused.room.leaves, 1);

    final off = make(
      worker: FakeWorker(faceStatus: 503, faceError: 'face-off'),
    );
    await off.face.start();
    expect(off.face.refusal, LiveRefusal.off);

    final busy = make(
      worker: FakeWorker(faceStatus: 502, faceError: 'face-unavailable'),
    );
    await busy.face.start();
    expect(busy.face.refusal, LiveRefusal.busy);

    final room = FakeRoom();
    final noSocket = FaceSession(
      tickets: FakeWorker().client().faceTicket,
      room: room,
      open: (_) async => throw const SocketException('down'),
    );
    await noSocket.start();
    expect(noSocket.ended, FaceEnd.lost);
    // A new start after an end works.
    final s = make();
    await s.face.start().timeout(
      const Duration(milliseconds: 10),
      onTimeout: () {},
    );
    await s.face.stop();
    expect(s.face.ended, FaceEnd.closed);
  });

  test('stopping while the socket opens closes it at once', () async {
    final link = FakeLink();
    final opening = Completer<FaceLink>();
    final face = FaceSession(
      tickets: FakeWorker().client().faceTicket,
      room: FakeRoom(),
      open: (_) => opening.future,
    );
    final started = face.start();
    await pumpEventQueue();
    await face.stop();
    opening.complete(link);
    await started;
    expect(link.closed, isTrue);
    expect(face.status, FaceStatus.ended);
    face.dispose();
  });

  test('the real socket link talks to a WebSocket server', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final received = <Object>[];
    server.listen((req) async {
      expect(req.uri.queryParameters['session_token'], 'abc');
      final ws = await WebSocketTransformer.upgrade(req);
      ws.listen((m) {
        received.add(m);
        if (m == 'DONE') ws.close();
      });
      ws.add(connectionInfo);
    });
    final link = await FaceSocketLink.open(
      Uri.parse(
        'ws://127.0.0.1:${server.port}/compose/webrtc/livekit?session_token=abc',
      ),
    );
    final first = await link.incoming.first;
    expect(jsonDecode(first as String)['livekit_token'], 'lk-token');
    link.send(Uint8List.fromList([9, 8]));
    link.send('DONE');
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await link.close();
    await server.close(force: true);
    expect(received.first, [9, 8]);
    expect(received.last, 'DONE');
  });
}
