/// One live conversation with Lina (WP-11, HUM-03): the phone talks to
/// Gemini Live directly with a pass from the server (worker_client.dart).
/// Every action Lina calls runs through the app's ActionRegistry with origin
/// `model`, so the gate decides as for any request and the presenter opens
/// what the action names; her answer is told the action's facts and nothing
/// else.  Her words and the traveler's arrive as text too: the captions.
///
/// Message format: Live API WebSocket reference and guides (aistudio.google.com
/// docs, read 23-Dec-2026).  Audio capture and playback are separate
/// (`onAudio`, `sendAudio`); this class moves the messages.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../core/action_registry.dart';
import '../core/actions.dart';
import 'worker_client.dart';

/// A message channel to the Live API; a WebSocket in the app, a fake in tests.
abstract class LiveTransport {
  Stream<String> get incoming;
  void send(String message);
  Future<void> close([int code = 1000]);

  /// The close code once the channel has closed, if known.
  int? get closeCode;
}

class WebSocketTransport implements LiveTransport {
  WebSocketTransport._(this._socket);
  final WebSocket _socket;

  static const endpoint =
      'wss://generativelanguage.googleapis.com/ws/google.ai.generativelanguage.v1beta.GenerativeService.BidiGenerateContentConstrained';

  static Future<WebSocketTransport> connect(String token) async {
    final uri = Uri.parse(endpoint)
        .replace(queryParameters: {'access_token': token});
    final socket = await WebSocket.connect(uri.toString())
        .timeout(const Duration(seconds: 15));
    return WebSocketTransport._(socket);
  }

  @override
  Stream<String> get incoming =>
      _socket.map((m) => m is String ? m : utf8.decode(m as List<int>));

  @override
  void send(String message) => _socket.add(message);

  @override
  Future<void> close([int code = 1000]) => _socket.close(code);

  @override
  int? get closeCode => _socket.closeCode;
}

enum LiveStatus { idle, connecting, ready, ended }

/// Why a conversation ended, for the screen and for Lina's next words.
enum LiveEnd {
  /// The traveler or the app closed it.
  closed,

  /// The server refused a pass (see [LiveSession.refusal]).
  refused,

  /// The connection broke or the pass was not accepted.
  lost,

  /// Idle too long (the Live API closes a quiet session after 120 s).
  idle,

  /// Asked to continue an earlier conversation, and the Live API did not
  /// take it up (its handle had expired or was refused).  Nothing was said.
  notContinued,
}

/// A conversation with Lina that ended and can be continued (WP-28, HUM-01:
/// she remembers the conversation within the trip).  The Live API keeps a
/// session for two hours after it ends and resumes it from its last handle,
/// so she picks up with everything said and done in it; the app keeps only
/// the handle and her last words, in memory, never on the phone's storage.
class LivePause {
  const LivePause({
    required this.handle,
    required this.endedAt,
    required this.linaSaid,
    this.tripId,
  });

  /// Google's limit is two hours; ten minutes are kept in hand.
  static const keep = Duration(minutes: 110);

  final String handle;
  final DateTime endedAt;

  /// Her last words, to remind the traveler what they were talking about.
  final String linaSaid;

  /// The trip it was about: a conversation is continued only in its trip.
  final String? tripId;

  bool canContinue(DateTime now, String? trip) =>
      trip == tripId && now.difference(endedAt) < keep;
}

/// Replaces the connection to the Live API in end-to-end tests of the whole
/// app, whose pages make their own sessions.  Null in the app.
@visibleForTesting
Future<LiveTransport> Function(String token)? liveConnectForTests;

/// The last conversation with Lina that can be continued, in memory only.
/// Delete everything clears it.
LivePause? pausedTalk;

class LiveSession extends ChangeNotifier {
  LiveSession({
    required this.actions,
    required this.worker,
    Future<LiveTransport> Function(String token)? connect,
    this.language,
    this.voice,
    this.interpret,
    this.onAudio,
    this.onInterrupted,
    this.onTurnComplete,
    this.continueFrom,
  }) : _connect = connect ?? liveConnectForTests ?? WebSocketTransport.connect,
       _resumeHandle = continueFrom;

  final ActionRegistry actions;
  final WorkerClient worker;
  final Future<LiveTransport> Function(String token) _connect;
  final String? language;
  final String? voice;

  /// Interprets between these two languages (the traveler's first) instead
  /// of being Lina: the server's interpreter instructions, no actions.
  final (String, String)? interpret;

  /// Lina's speech, 16-bit PCM as the Live API sends it.
  final void Function(Uint8List pcm, String mimeType)? onAudio;

  /// The traveler started talking over Lina: stop playing her at once.
  final VoidCallback? onInterrupted;

  /// Lina finished a turn: all of its audio has arrived.
  final VoidCallback? onTurnComplete;

  /// The handle of an earlier conversation to continue ([LivePause]).
  final String? continueFrom;

  /// The handle that resumes this conversation later, once the Live API has
  /// given one; null before that.
  String? get handle => _becameReady ? _resumeHandle : null;
  bool _becameReady = false;

  LiveTransport? _transport;
  StreamSubscription<String>? _sub;
  LiveTicket? _ticket;

  /// Conversations this phone may still start today, once this one has its
  /// pass; null before that.
  int? get left => _ticket?.left;
  String? _resumeHandle;
  Completer<void>? _ready;

  LiveStatus status = LiveStatus.idle;
  LiveEnd? ended;
  LiveRefusal? refusal;

  /// What Lina is saying in this turn, and what the traveler said.
  String linaCaption = '';

  /// Her latest words in this conversation, kept when a new turn clears
  /// [linaCaption] (what a continued conversation is reminded of).
  String lastLinaWords = '';
  String travelerCaption = '';

  /// When Lina searched Google for this turn: the pages her answer used and
  /// the searches she ran.  Google's terms ask that answers from a search are
  /// shown with its search suggestions (at most five), unchanged.
  List<({String title, Uri uri})> sources = const [];
  List<String> searchQueries = const [];

  /// Action calls Lina made in this conversation, latest last.
  final List<ActionOutcome> outcomes = [];

  /// What Lina prepared that waits for the traveler's tap (DAT-04), oldest
  /// first.  The conversation page shows each with Confirm and Not now.
  final List<ActionNeedsTap> waiting = [];

  /// Starts a conversation: a pass from the server, then the connection.
  Future<void> start() async {
    if (status == LiveStatus.connecting || status == LiveStatus.ready) return;
    status = LiveStatus.connecting;
    ended = null;
    refusal = null;
    // A new conversation: nothing of the previous one carries over.
    _closing = false;
    _turnDone = false;
    linaCaption = '';
    travelerCaption = '';
    notifyListeners();
    try {
      _ticket = await worker.liveTicket(
        actions: interpret == null
            ? [for (final s in actions.specs) s.name]
            : const [],
        language: language,
        voice: voice,
        interpret: interpret,
      );
    } on WorkerRefused catch (e) {
      refusal = e.reason;
      return _end(LiveEnd.refused);
    }
    await _open();
  }

  Future<void> _open() async {
    final ticket = _ticket!;
    try {
      _transport = await _connect(ticket.token);
    } on Object {
      return _end(_failed);
    }
    _ready = Completer<void>();
    _sub = _transport!.incoming.listen(
      _onMessage,
      onDone: _onClosed,
      onError: (Object _) => _onClosed(),
    );
    // The first message is the setup; the pass already fixes everything in
    // it (model, Lina's instructions, actions, voice), so only the model and
    // the resumption handle are sent.
    _send({
      'setup': {
        'model': 'models/${ticket.model}',
        'sessionResumption': {'handle': ?_resumeHandle},
      },
    });
    try {
      await _ready!.future.timeout(const Duration(seconds: 15));
    } on TimeoutException {
      await _transport?.close();
      return _end(_failed);
    }
  }

  /// Why a connection that never became ready ended: an earlier
  /// conversation that could not be continued, or a lost connection.
  LiveEnd get _failed => continueFrom != null && !_becameReady
      ? LiveEnd.notContinued
      : LiveEnd.lost;

  void _send(Map<String, Object?> message) =>
      _transport?.send(jsonEncode(message));

  /// Text from the traveler, typed instead of spoken (works with the
  /// microphone denied: WP-11 acceptance).
  void sendText(String text) {
    if (status != LiveStatus.ready || text.trim().isEmpty) return;
    // A new turn: the traveler's words, and Lina's answer to come.
    travelerCaption = text.trim();
    linaCaption = '';
    _turnDone = false;
    notifyListeners();
    _send({
      'realtimeInput': {'text': text.trim()},
    });
  }

  /// Shows Lina a photo (camera help, HUM-02): a JPEG as a video frame
  /// (Live API realtimeInput.video; at most one a second), then the
  /// traveler's question, which starts her turn - an image alone does not.
  /// The photo is not kept anywhere by the app.
  void sendImage(Uint8List jpeg, {required String prompt}) {
    if (status != LiveStatus.ready || jpeg.isEmpty) return;
    _send({
      'realtimeInput': {
        'video': {'data': base64Encode(jpeg), 'mimeType': 'image/jpeg'},
      },
    });
    sendText(prompt);
  }

  /// Microphone audio: raw 16-bit PCM, 16 kHz, little-endian.
  void sendAudio(Uint8List pcm) {
    if (status != LiveStatus.ready) return;
    _send({
      'realtimeInput': {
        'audio': {
          'data': base64Encode(pcm),
          'mimeType': 'audio/pcm;rate=16000',
        },
      },
    });
  }

  /// The traveler finished speaking (tap to talk): the microphone is off, so
  /// the Live API answers without waiting for silence.
  void endAudio() {
    if (status != LiveStatus.ready) return;
    _send({
      'realtimeInput': {'audioStreamEnd': true},
    });
  }

  Future<void> close() async {
    if (status == LiveStatus.ended) return;
    _closing = true;
    await _transport?.close();
    _end(LiveEnd.closed);
  }

  bool _closing = false;

  void _onMessage(String raw) {
    final Map<String, Object?> m;
    try {
      m = (jsonDecode(raw) as Map).cast<String, Object?>();
    } on Object {
      return;
    }
    if (m.containsKey('setupComplete')) {
      status = LiveStatus.ready;
      _becameReady = true;
      if (!(_ready?.isCompleted ?? true)) _ready!.complete();
      notifyListeners();
    }
    final content = (m['serverContent'] as Map?)?.cast<String, Object?>();
    if (content != null) _onContent(content);
    final call = (m['toolCall'] as Map?)?.cast<String, Object?>();
    if (call != null) unawaited(_onToolCall(call));
    final update = (m['sessionResumptionUpdate'] as Map?)
        ?.cast<String, Object?>();
    if (update != null && update['resumable'] == true) {
      final handle = update['newHandle'];
      if (handle is String && handle.isNotEmpty) _resumeHandle = handle;
    }
    if (m.containsKey('goAway')) unawaited(_resume());
  }

  void _onContent(Map<String, Object?> c) {
    String? text(Object? t) => (t as Map?)?['text'] as String?;
    final heard = text(c['inputTranscription']);
    final said = text(c['outputTranscription']);
    // The first words after a finished turn start fresh captions.
    if (_turnDone && ((heard ?? '').isNotEmpty || (said ?? '').isNotEmpty)) {
      _turnDone = false;
      linaCaption = '';
      travelerCaption = '';
      sources = const [];
      searchQueries = const [];
    }
    final grounding = (c['groundingMetadata'] as Map?)?.cast<String, Object?>();
    if (grounding != null) _onGrounding(grounding);
    if (heard != null && heard.isNotEmpty) {
      travelerCaption += heard;
      notifyListeners();
    }
    if (said != null && said.isNotEmpty) {
      linaCaption += said;
      lastLinaWords = linaCaption;
      notifyListeners();
    }
    final parts = ((c['modelTurn'] as Map?)?['parts'] as List?) ?? const [];
    for (final p in parts) {
      final data = (p as Map?)?['inlineData'] as Map?;
      final b64 = data?['data'];
      if (b64 is String && onAudio != null) {
        onAudio!(base64Decode(b64), '${data!['mimeType'] ?? ''}');
      }
    }
    if (c['interrupted'] == true) {
      onInterrupted?.call();
    }
    if (c['turnComplete'] == true) {
      _turnDone = true;
      onTurnComplete?.call();
    }
  }

  bool _turnDone = false;

  /// Reads where an answer came from: Google's grounding metadata (field
  /// names as in the Gemini API: groundingChunks[].web.uri/title,
  /// webSearchQueries).  Only https pages are kept.
  void _onGrounding(Map<String, Object?> g) {
    final found = [...sources];
    for (final chunk in (g['groundingChunks'] as List?) ?? const []) {
      final web = ((chunk as Map?)?['web'] as Map?)?.cast<String, Object?>();
      final uri = Uri.tryParse('${web?['uri'] ?? ''}');
      if (uri == null || uri.scheme != 'https') continue;
      if (found.any((s) => s.uri == uri)) continue;
      final title = '${web?['title'] ?? ''}'.trim();
      found.add((title: title.isEmpty ? uri.host : title, uri: uri));
    }
    final queries = [
      ...searchQueries,
      for (final q in (g['webSearchQueries'] as List?) ?? const [])
        if (q is String && q.trim().isNotEmpty && !searchQueries.contains(q))
          q.trim(),
    ];
    sources = found.take(8).toList();
    searchQueries = queries.take(5).toList();
    notifyListeners();
  }

  Future<void> _onToolCall(Map<String, Object?> call) async {
    final calls = (call['functionCalls'] as List?) ?? const [];
    final responses = <Map<String, Object?>>[];
    for (final raw in calls) {
      final fc = (raw as Map).cast<String, Object?>();
      final name = '${fc['name']}';
      final args = ((fc['args'] as Map?) ?? const {}).cast<String, Object?>();
      final outcome = await actions.invoke(
        name,
        args,
        origin: ActionOrigin.model,
      );
      outcomes.add(outcome);
      if (outcome is ActionNeedsTap) {
        // The same request again replaces the one already waiting.
        waiting
          ..removeWhere(
            (w) => w.name == outcome.name && _same(w.args, outcome.args),
          )
          ..add(outcome);
      }
      responses.add({
        'id': fc['id'],
        'name': name,
        'response': responseFor(outcome),
      });
    }
    notifyListeners();
    _send({
      'toolResponse': {'functionResponses': responses},
    });
  }

  static bool _same(Map<String, Object?> a, Map<String, Object?> b) =>
      jsonEncode(a) == jsonEncode(b);

  /// The traveler tapped Confirm on something Lina prepared: it runs through
  /// the same gate with that confirmation, and Lina is told how it went.
  /// A confirmation that expired while the card was shown is renewed once:
  /// the tap was on this exact request.
  Future<ActionOutcome> confirm(ActionNeedsTap request) async {
    if (!waiting.remove(request)) return ActionRefused('not waiting');
    notifyListeners();
    var o = await actions.invoke(
      request.name,
      request.args,
      origin: ActionOrigin.model,
      confirmationId: request.confirmation.id,
    );
    if (o is ActionNeedsTap) {
      o = await actions.invoke(
        request.name,
        request.args,
        origin: ActionOrigin.model,
        confirmationId: o.confirmation.id,
      );
    }
    outcomes.add(o);
    _tellLina(
      'The traveler tapped Confirm for ${request.name}. '
      'Result: ${jsonEncode(responseFor(o))}',
    );
    notifyListeners();
    return o;
  }

  /// The traveler tapped Not now: nothing runs, and Lina is told.
  void decline(ActionNeedsTap request) {
    if (!waiting.remove(request)) return;
    _tellLina(
      'The traveler tapped Not now for ${request.name}; it was not done.',
    );
    notifyListeners();
  }

  /// A note from the app to Lina, not shown as the traveler's words.
  void _tellLina(String note) {
    if (status != LiveStatus.ready) return;
    _send({
      'realtimeInput': {'text': '(App note, not the traveler speaking: $note)'},
    });
  }

  /// What Lina is told about an action's outcome: its facts and what the
  /// screen now shows, or plainly why it did not happen.  She is told nothing
  /// she could present as a fact that is not on the screen.
  static Map<String, Object?> responseFor(ActionOutcome o) => switch (o) {
    ActionDone(:final record, :final facts) => {
      'status': 'done',
      'facts': facts,
      if (record.result.show != null)
        'onScreen': {
          'screen': record.result.show!.screen.name,
          'id': ?record.result.show!.id,
        },
    },
    ActionNeedsTap() => {
      'status': 'waiting-for-tap',
      'say': 'It is prepared and waits for the traveler to tap Confirm. It is not done yet.',
    },
    ActionUnknown(:final name) => {
      'status': 'unavailable',
      'say': 'This app cannot do "$name". Say so; do not guess.',
    },
    ActionInvalid(:final message) => {'status': 'invalid', 'reason': message},
    ActionRefused(:final reason) => {'status': 'refused', 'reason': reason},
    ActionFailed() => {
      'status': 'failed',
      'say': 'It did not work. Say so and suggest trying again.',
    },
  };

  /// GoAway: the connection will close soon; reconnect with the same pass
  /// and the last resumption handle while the pass is valid.
  Future<void> _resume() async {
    final ticket = _ticket;
    if (ticket == null ||
        _resumeHandle == null ||
        DateTime.now().toUtc().isAfter(ticket.expires)) {
      return;
    }
    _resuming = true;
    await _sub?.cancel();
    await _transport?.close();
    _resuming = false;
    status = LiveStatus.connecting;
    notifyListeners();
    await _open();
  }

  bool _resuming = false;

  void _onClosed() {
    if (_resuming || _closing || status == LiveStatus.ended) return;
    final code = _transport?.closeCode;
    if (!(_ready?.isCompleted ?? true)) _ready!.complete();
    _end(code == 1008 && status == LiveStatus.ready ? LiveEnd.idle : _failed);
  }

  void _end(LiveEnd why) {
    if (status == LiveStatus.ended) return;
    status = LiveStatus.ended;
    ended = why;
    unawaited(_sub?.cancel());
    _transport = null;
    notifyListeners();
  }

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    unawaited(_transport?.close());
    super.dispose();
  }
}
