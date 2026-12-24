/// WP-03, WP-11: the app's client of the TravelBuddy server.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/conversation/worker_client.dart';

import 'fakes.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('config', () async {
    final c = await FakeWorker().client().config();
    expect(c.enabled, isTrue);
    expect(c.model, 'gemini-4-live');
    expect(c.faceEnabled, isTrue);
    expect(
      (await FakeWorker(faceEnabled: false).client().config()).faceEnabled,
      isFalse,
    );
  });

  test('a face pass: as this install, refusals in the same words', () async {
    final w = FakeWorker();
    final t = await w.client().faceTicket();
    expect(t.sessionToken, startsWith('sess-'));
    expect(t.seconds, 180);
    expect(t.left, 3);
    final call = w.calls.firstWhere((c) => c.$2.path == '/v1/face/token');
    expect(call.$3['authorization'], 'Bearer install-1');
    for (final (status, error, reason) in [
      (503, 'face-off', LiveRefusal.off),
      (502, 'face-unavailable', LiveRefusal.busy),
      (429, 'daily-cap', LiveRefusal.dailyLimit),
    ]) {
      await expectLater(
        FakeWorker(faceStatus: status, faceError: error).client().faceTicket(),
        throwsA(isA<WorkerRefused>().having((e) => e.reason, 'reason', reason)),
      );
    }
    final empty = WorkerClient(
      Uri.parse('https://travelbuddy.test'),
      send: (m, u, h, b) async => u.path == '/v1/install'
          ? (200, '{"token":"i"}')
          : (200, '{"seconds":180}'),
    );
    await expectLater(
      empty.faceTicket(),
      throwsA(
        isA<WorkerRefused>().having((e) => e.reason, 'r', LiveRefusal.busy),
      ),
    );
  });

  test(
    'a pass: registers once, keeps the install token, reads the answer',
    () async {
      final w = FakeWorker();
      final client = w.client();
      final t = await client.liveTicket(
        actions: ['trip.list'],
        language: 'bn-IN',
        voice: 'Kore',
      );
      expect(t.token, startsWith('auth_tokens/'));
      expect(t.model, 'gemini-4-live');
      expect(t.left, 19);
      expect(t.expires.isAfter(t.startBy), isTrue);
      await client.liveTicket(actions: ['trip.list']);
      expect(w.installs, 1, reason: 'the install token is kept');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(WorkerClient.installKey), 'install-1');
      final body = jsonDecode(
        w.calls.firstWhere((c) => c.$2.path == '/v1/live/token').$4!,
      ) as Map;
      expect(body, {
        'actions': ['trip.list'],
        'language': 'bn-IN',
        'voice': 'Kore',
      });
    },
  );

  test(
    'an install token the server no longer accepts is replaced once',
    () async {
      SharedPreferences.setMockInitialValues({WorkerClient.installKey: 'old'});
      var first = true;
      final w = FakeWorker();
      final client = WorkerClient(
        Uri.parse('https://travelbuddy.test'),
        send: (m, u, h, b) async {
          if (u.path == '/v1/live/token' && first) {
            first = false;
            expect(h['authorization'], 'Bearer old');
            return (401, jsonEncode({'error': 'no-install'}));
          }
          return w.send(m, u, h, b);
        },
      );
      final t = await client.liveTicket(actions: ['trip.list']);
      expect(t.token, isNotEmpty);
      expect(w.installs, 1);
      expect(
        (await SharedPreferences.getInstance()).getString(
          WorkerClient.installKey,
        ),
        'install-1',
      );
    },
  );

  test('every refusal has a plain reason', () async {
    final cases = {
      'live-off': LiveRefusal.off,
      'not-configured': LiveRefusal.notConfigured,
      'daily-cap': LiveRefusal.dailyLimit,
      'install-cap': LiveRefusal.phoneLimit,
      'address-cap': LiveRefusal.networkLimit,
      'counter-unavailable': LiveRefusal.busy,
      'model-unavailable': LiveRefusal.busy,
      'bad-actions': LiveRefusal.rejected,
    };
    for (final MapEntry(key: error, value: reason) in cases.entries) {
      final client = FakeWorker(tokenStatus: 429, tokenError: error).client();
      await expectLater(
        client.liveTicket(actions: ['trip.list']),
        throwsA(isA<WorkerRefused>().having((e) => e.reason, error, reason)),
      );
    }
    final odd = WorkerClient(
      Uri.parse('https://x.test'),
      send: (m, u, h, b) async => (502, 'not json'),
    );
    await expectLater(
      odd.config(),
      throwsA(
        isA<WorkerRefused>().having((e) => e.reason, 'r', LiveRefusal.busy),
      ),
    );
  });

  test('no connection is "offline", not a crash', () async {
    for (final error in <Exception>[
      const SocketException('no route'),
      const HttpException('reset'),
      const FormatException('odd'),
    ]) {
      final client = WorkerClient(
        Uri.parse('https://x.test'),
        send: (m, u, h, b) async => throw error,
      );
      await expectLater(
        client.config(),
        throwsA(
          isA<WorkerRefused>().having(
            (e) => e.reason,
            'r',
            LiveRefusal.offline,
          ),
        ),
      );
    }
  });

  test('a 200 without a token is not a pass', () async {
    final client = WorkerClient(
      Uri.parse('https://x.test'),
      send: (m, u, h, b) async => (
        200,
        jsonEncode(u.path == '/v1/install' ? {'token': 'i'} : {'token': ''}),
      ),
    );
    await expectLater(
      client.liveTicket(actions: ['trip.list']),
      throwsA(isA<WorkerRefused>()),
    );
  });
}
