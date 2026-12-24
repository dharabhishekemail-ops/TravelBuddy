/// Lina's video face (WP-28 test, docs/research/AVATAR_REALTIME_20261224.md):
/// a realistic face streamed by Simli, speaking Lina's own live voice.
///
/// The server hands out a single-use session token (worker_client.dart).  The
/// phone opens Simli's signalling WebSocket with it, sends Lina's voice there
/// as 16-bit PCM at 16 kHz, and joins the LiveKit room Simli names, where
/// Simli's video of the face and its audio (the same voice, in step with the
/// lips) arrive.  The traveler hears that audio, not the raw voice.
///
/// Protocol as Simli's own client implements it (npm simli-client 3.2.0, MIT:
/// transports/LivekitTransport.js, signaling/WebSocketSignaling.js,
/// transports/BaseTransport.js), read 24-Dec-2026.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import 'worker_client.dart';

/// Simli's signalling channel: binary audio and short text signals out, text
/// messages in.  A WebSocket in the app, a fake in tests.
abstract class FaceLink {
  Stream<Object> get incoming;
  void send(Object data);
  Future<void> close();
}

class FaceSocketLink implements FaceLink {
  FaceSocketLink._(this._socket);
  final WebSocket _socket;

  static Future<FaceLink> open(Uri uri) async {
    final socket = await WebSocket.connect(uri.toString())
        .timeout(const Duration(seconds: 15));
    return FaceSocketLink._(socket);
  }

  @override
  Stream<Object> get incoming => _socket.cast<Object>();

  @override
  void send(Object data) => _socket.add(data);

  @override
  Future<void> close() => _socket.close();
}

/// The media room where the face's video and audio arrive (LiveKit in the
/// app: livekit_face_room.dart).
abstract class FaceRoom {
  /// Joins; [onVideo] is called when the face's video arrives, [onLeft] if
  /// the room closes.
  Future<void> join(
    String url,
    String token, {
    required VoidCallback onVideo,
    required VoidCallback onLeft,
  });

  Future<void> leave();
}

enum FaceStatus { idle, connecting, ready, ended }

/// Why a face session ended.
enum FaceEnd {
  /// The traveler or the app closed it.
  closed,

  /// The server refused a pass (see [FaceSession.refusal]).
  refused,

  /// The face service ended it: its time or idle limit was reached.
  timeUp,

  /// The connection broke, or the face did not appear in time.
  lost,
}

class FaceSession extends ChangeNotifier {
  FaceSession({
    required this.tickets,
    required this.room,
    Future<FaceLink> Function(Uri uri)? open,
    this.startTimeout = const Duration(seconds: 25),
  }) : _open = open ?? FaceSocketLink.open;

  /// Asks the server for a pass (WorkerClient.faceTicket).
  final Future<FaceTicket> Function() tickets;
  final FaceRoom room;
  final Future<FaceLink> Function(Uri uri) _open;

  /// How long the face may take to appear.
  final Duration startTimeout;

  static const signalling = 'wss://api.simli.ai/compose/webrtc/livekit';

  FaceStatus status = FaceStatus.idle;
  FaceEnd? ended;
  LiveRefusal? refusal;

  /// The face is speaking (Simli's SPEAK / SILENT signals).
  bool speaking = false;

  /// The session's length limit, from the pass.
  int seconds = 0;

  FaceLink? _link;
  StreamSubscription<Object>? _sub;
  Completer<void>? _shown;

  Future<void> start() async {
    if (status == FaceStatus.connecting || status == FaceStatus.ready) return;
    status = FaceStatus.connecting;
    ended = null;
    refusal = null;
    speaking = false;
    notifyListeners();
    final FaceTicket ticket;
    try {
      ticket = await tickets();
    } on WorkerRefused catch (e) {
      refusal = e.reason;
      return _end(FaceEnd.refused);
    }
    if (status != FaceStatus.connecting) return;
    seconds = ticket.seconds;
    final shown = _shown = Completer<void>();
    try {
      final link = await _open(
        Uri.parse(signalling)
            .replace(queryParameters: {'session_token': ticket.sessionToken}),
      );
      if (status != FaceStatus.connecting) {
        await link.close();
        return;
      }
      _link = link;
      _sub = link.incoming.listen(
        _onMessage,
        onError: (Object _) => _end(FaceEnd.lost),
        onDone: () => _end(FaceEnd.lost),
      );
      await shown.future.timeout(startTimeout);
    } on Object {
      if (status == FaceStatus.connecting) await _end(FaceEnd.lost);
      return;
    }
    if (status != FaceStatus.connecting) return;
    status = FaceStatus.ready;
    notifyListeners();
  }

  Future<void> _onMessage(Object message) async {
    if (message is! String) return;
    final first = message.trim().split(' ').first.toUpperCase();
    switch (first) {
      case 'START' || 'ACK':
        return;
      case 'STOP' || 'ENDFRAME':
        return _end(FaceEnd.timeUp);
      case 'CLOSING' || 'RATE' || 'ERROR' || 'ERROR:':
        return _end(FaceEnd.lost);
      case 'SPEAK':
        speaking = true;
        notifyListeners();
        return;
      case 'SILENT':
        speaking = false;
        notifyListeners();
        return;
    }
    if (!first.contains('LIVEKIT') && !first.contains('SDP')) return;
    Map<String, Object?> info;
    try {
      info = (jsonDecode(message) as Map).cast<String, Object?>();
    } on Object {
      return _end(FaceEnd.lost);
    }
    final url = info['livekit_url'];
    final token = info['livekit_token'];
    if (url is! String || token is! String || url.isEmpty || token.isEmpty) {
      return _end(FaceEnd.lost);
    }
    try {
      await room.join(
        url,
        token,
        onVideo: () {
          final shown = _shown;
          if (shown != null && !shown.isCompleted) shown.complete();
        },
        onLeft: () => _end(FaceEnd.lost),
      );
    } on Object {
      await _end(FaceEnd.lost);
    }
  }

  /// Lina's voice: 16-bit PCM at 16 kHz.  Dropped unless the face is shown.
  void sendAudio(Uint8List pcm) {
    if (status != FaceStatus.ready || pcm.isEmpty) return;
    _trySend(pcm);
  }

  /// Lina was interrupted: the face drops what it has not spoken yet.
  void clear() {
    if (status == FaceStatus.ready) _trySend('SKIP');
  }

  void _trySend(Object data) {
    try {
      _link?.send(data);
    } on Object {
      // The socket is closing; its end is reported by the stream.
    }
  }

  Future<void> stop() => _end(FaceEnd.closed);

  Future<void> _end(FaceEnd why) async {
    if (status == FaceStatus.ended || status == FaceStatus.idle) return;
    final wasOurs = why == FaceEnd.closed;
    status = FaceStatus.ended;
    ended = why;
    speaking = false;
    final shown = _shown;
    _shown = null;
    if (shown != null && !shown.isCompleted) {
      shown.completeError(StateError('ended'));
      unawaited(shown.future.catchError((Object _) {}));
    }
    final link = _link;
    _link = null;
    final sub = _sub;
    _sub = null;
    notifyListeners();
    // Tells Simli the session is over, so it stops counting minutes at once.
    if (wasOurs) {
      try {
        link?.send('DONE');
      } on Object {
        // Already closed.
      }
    }
    // Not awaited: nothing more is read, and a cancel can wait on events.
    unawaited(sub?.cancel());
    await link?.close().catchError((Object _) {});
    await room.leave().catchError((Object _) {});
  }

  @override
  void dispose() {
    unawaited(_end(FaceEnd.closed));
    super.dispose();
  }
}
