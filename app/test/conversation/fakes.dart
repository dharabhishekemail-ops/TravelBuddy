/// Stand-ins for Gemini Live and the TravelBuddy server, speaking the
/// documented message formats, so LiveSession runs without either.
library;

import 'dart:async';
import 'dart:convert';

import 'package:travelbuddy/conversation/live_session.dart';
import 'package:travelbuddy/conversation/worker_client.dart';

class FakeTransport implements LiveTransport {
  final _in = StreamController<String>();
  final List<Map<String, Object?>> sent = [];
  @override
  int? closeCode;

  @override
  Stream<String> get incoming => _in.stream;

  @override
  void send(String message) =>
      sent.add((jsonDecode(message) as Map).cast<String, Object?>());

  @override
  Future<void> close([int code = 1000]) async {
    closeCode ??= code;
    if (!_in.isClosed) await _in.close();
  }

  /// A message from the server.
  void server(Map<String, Object?> message) => _in.add(jsonEncode(message));

  /// The server closes the connection.
  Future<void> drop(int code) async {
    closeCode = code;
    await _in.close();
  }
}

/// The TravelBuddy server: answers by path, records requests.
class FakeWorker {
  FakeWorker({this.tokenStatus = 200, this.tokenError});
  int tokenStatus;
  String? tokenError;
  final List<(String, Uri, Map<String, String>, String?)> calls = [];
  int installs = 0;

  Future<(int, String)> send(
    String method,
    Uri uri,
    Map<String, String> headers,
    String? body,
  ) async {
    calls.add((method, uri, headers, body));
    switch ('$method ${uri.path}') {
      case 'POST /v1/install':
        installs++;
        return (200, jsonEncode({'token': 'install-$installs'}));
      case 'GET /v1/config':
        return (
          200,
          jsonEncode({
            'live': {'enabled': true, 'model': 'gemini-4-live'},
          }),
        );
      case 'POST /v1/live/token':
        if (tokenStatus != 200) {
          return (
            tokenStatus,
            jsonEncode({'error': tokenError, 'message': 'no'}),
          );
        }
        return (
          200,
          jsonEncode({
            'token': 'auth_tokens/t${calls.length}',
            'model': 'gemini-4-live',
            'expireTime': DateTime.now()
                .toUtc()
                .add(const Duration(minutes: 30))
                .toIso8601String(),
            'newSessionExpireTime': DateTime.now()
                .toUtc()
                .add(const Duration(minutes: 1))
                .toIso8601String(),
            'left': 19,
            'missing': <String>[],
          }),
        );
    }
    return (404, jsonEncode({'error': 'not-found'}));
  }

  WorkerClient client() =>
      WorkerClient(Uri.parse('https://travelbuddy.test'), send: send);
}
