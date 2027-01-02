/// A spoken conversation with Lina (WP-11, WP-28; HUM-01, HUM-03): the
/// traveler talks, Lina answers with her live voice, and her video face
/// speaks it when the server allows the face (her drawn face otherwise).
///
/// The same page is the Interpreter (WP-13, INT-01..05) with [interpreter]: two
/// people talk in turn and Lina says each sentence in the other's language,
/// with the server's interpreter instructions and no app actions, voice only.
///
/// Turn-taking: the microphone is paused while Lina speaks, so the phone's
/// loudspeaker never feeds her own voice back to her (the phones' echo
/// cancellers are not relied on yet; to be tried on real phones before voice
/// barge-in).  "Interrupt" stops her at once and drops the rest of that
/// answer.  With the microphone refused, the traveler can type to her
/// instead (WP-11 acceptance; the App Store expects the feature to work
/// without the permission).
library;

import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tb_dropdown.dart';
import '../conversation/face_session.dart';
import '../conversation/live_session.dart';
import '../conversation/livekit_face_room.dart';
import '../conversation/mic_input.dart';
import '../conversation/pcm_resampler.dart';
import '../conversation/shown_photo.dart';
import '../conversation/voice_buffer.dart';
import '../conversation/voice_output.dart';
import '../conversation/worker_client.dart';
import '../core/action_registry.dart';
import '../l10n/app_localizations.dart';
import '../registry/registry.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart' show weighted;
import '../settings/app_settings.dart';
import '../trips/trip_book.dart';
import 'guide_face.dart';
import 'talk_limit.dart';
import 'tap_request.dart';
import 'guide_name.dart';
import 'interpreter_languages.dart';
import 'live_guide_voice.dart';
import 'visemes.dart';
import '../trips/plan_screen.dart' show openPlanSource;

/// The server and its switches; set by main().  Unset (tests, and before it
/// is set) means the conversation is not offered.
WorkerClient? linaServer;
Future<LiveConfig> Function()? linaConfig;

/// Lina's voice from Gemini Live arrives at this rate.
const _voiceRate = 24000;

/// How long after her last sound the microphone opens again.
const _afterSpeech = Duration(milliseconds: 400);

class ConversationScreen extends StatefulWidget {
  const ConversationScreen({
    super.key,
    required this.worker,
    this.withFace = false,
    this.interpreter = false,
    this.mic,
    this.output,
    this.room,
    this.openFace,
    this.connectLive,
    this.clock,
    this.onTalkingChanged,
    this.onSpeakingChanged,
    this.onMinimize,
    this.onTapWaiting,
    this.photo,
  });

  /// Across screens (LinaCall): Lina prepared something that waits for the
  /// traveler's tap, so a small conversation opens again to show it.
  final VoidCallback? onTapWaiting;

  /// Camera help: a photo to show Lina, as JPEG bytes, or null when the
  /// traveler cancels.  Test seam; the app uses the phone's camera and photos.
  final Future<Uint8List?> Function(ImageSource source)? photo;

  final WorkerClient worker;

  /// Across screens (LinaCall): told when the live session starts and ends,
  /// and when Lina's voice starts and stops playing; [onMinimize] makes the
  /// conversation small while it goes on (the page's back arrow).
  final ValueChanged<bool>? onTalkingChanged;
  final ValueChanged<bool>? onSpeakingChanged;
  final VoidCallback? onMinimize;

  /// Lina's video face speaks her voice (the server's face switch is on).
  final bool withFace;

  /// The Interpreter: voice only, never with the face.
  final bool interpreter;

  /// Test seams; the app uses the phone's microphone and speaker, LiveKit,
  /// Simli's socket and the Live API.
  final MicInput? mic;
  final PcmOutput? output;
  final FaceRoom? room;
  final Future<FaceLink> Function(Uri uri)? openFace;
  final Future<LiveTransport> Function(String token)? connectLive;
  final DateTime Function()? clock;

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

enum _Phase { idle, connecting, talking, ended }

class _ConversationScreenState extends State<ConversationScreen> {
  late final MicInput _mic = widget.mic ?? PhoneMicInput();

  /// The photo the traveler last showed Lina, shown above her answer.
  Uint8List? _shown;

  /// Her face stays in sight: when the big face scrolls away, a small one
  /// floats in the corner (Abhishek, 31-Dec-2026).
  late final ScrollController _scroll = ScrollController()
    ..addListener(_scrolled);
  double _faceHeight = 300;
  bool _faceAway = false;

  void _scrolled() {
    final away = _scroll.hasClients && _scroll.offset > _faceHeight * 0.6;
    if (away != _faceAway && !_closed && mounted) {
      setState(() => _faceAway = away);
    }
  }

  late final PcmOutput _output = widget.output ?? PhonePcmOutput();
  late final FaceRoom? _room = widget.withFace && !widget.interpreter
      ? (widget.room ?? LiveKitFaceRoom())
      : null;
  late final DateTime Function() _clock = widget.clock ?? DateTime.now;
  final _text = TextEditingController();

  _Phase _phase = _Phase.idle;
  FaceSession? _face;
  LiveSession? _live;
  StreamSubscription<Uint8List>? _micSub;
  bool _micOn = false;

  // Tap to talk (INT-01 press-to-speak; noisy places): the microphone records
  // only between Speak and Done, so the phone's microphone light is true.
  bool _tapToTalk = false;
  bool _speakingNow = false;
  bool _micAllowed = false;
  bool _micDenied = false;
  bool _outputOpen = false;
  Timer? _ticker;
  bool _closed = false;

  // Lina's speech: when the audio sent so far will have finished playing,
  // whether her current answer is still arriving, and whether the rest of it
  // is being dropped (interrupted).
  DateTime _playEnd = DateTime.fromMillisecondsSinceEpoch(0);
  bool _answerArriving = false;
  bool _dropAnswer = false;
  PcmResampler? _toFace;
  PcmResampler? _toSpeaker;

  /// Smooths the start of each answer on the phone's speaker (a quarter of
  /// a second held, then played without gaps).
  late final VoiceBuffer _speakerBuffer = VoiceBuffer(
    out: (pcm) => unawaited(_output.feed(pcm).catchError((Object _) {})),
    sampleRate: _voiceRate,
  );

  // The drawn face's mouth follows the loudness of the voice being played
  // (voice-only mode): one level per 40 ms of audio, at the time it plays.
  final List<({DateTime at, double level})> _levels = [];

  bool get _faceShown => _face?.status == FaceStatus.ready;

  // The Interpreter's two languages (codes of [interpreterLanguages]): the
  // traveler's, from the app's language, and the other person's, from the
  // active trip.
  String? _mine;
  String? _theirs;
  bool _languagesSet = false;

  bool get _languagesReady =>
      _mine != null && _theirs != null && _mine != _theirs;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.interpreter || _languagesSet) return;
    _languagesSet = true;
    _mine =
        interpreterLanguageOf(
          Localizations.localeOf(context).toLanguageTag(),
        ) ??
        'en';
    final trip = TripScope.maybeOf(context)?.active;
    String? theirs(String? tag) {
      final code = interpreterLanguageOf(tag);
      return code == _mine ? null : code;
    }

    _theirs = theirs(trip?.localLanguage);
    if (_theirs == null && trip != null && trip.localLanguage == null) {
      // A trip saved without a local language: its country's first one.
      unawaited(
        Registry.load().then((r) {
          final first = r.country(trip.destination)?.languages.firstOrNull;
          if (!_closed && mounted && _theirs == null && _phase == _Phase.idle) {
            setState(() => _theirs = theirs(first));
          }
        }, onError: (Object _) {}),
      );
    }
  }

  bool get _linaSpeaking =>
      _answerArriving && !_dropAnswer ||
      _clock().isBefore(_playEnd.add(_afterSpeech));

  void _changed() {
    if (!_closed && mounted) setState(() {});
    final live = _live;
    if (_phase == _Phase.talking && live != null) {
      if (live.status == LiveStatus.ended) unawaited(_end());
    }
  }

  /// The trip this conversation is about: it is continued only in it.
  String? _tripId;

  /// Continue was tapped after the earlier conversation had expired.
  bool _tooLate = false;

  /// Starts a conversation, or continues the earlier one ([pausedTalk]).
  Future<void> _start({bool continuing = false}) async {
    if (_phase == _Phase.connecting || _phase == _Phase.talking) return;
    if (widget.interpreter && !_languagesReady) return;
    _tripId = TripScope.maybeOf(context)?.active?.id;
    _tooLate = false;
    if (continuing && _continuable(context) == null) {
      // The page stayed open past the time the Live API keeps it: say so,
      // without using a pass.
      pausedTalk = null;
      setState(() => _tooLate = true);
      return;
    }
    final from = continuing && !widget.interpreter ? pausedTalk?.handle : null;
    // Either way the earlier one is used up: continued, or left for a new one.
    if (!widget.interpreter) pausedTalk = null;
    setState(() {
      _phase = _Phase.connecting;
      _micDenied = false;
      _playEnd = DateTime.fromMillisecondsSinceEpoch(0);
      _answerArriving = false;
      _dropAnswer = false;
    });
    final language = liveLanguageFor(
      guideSpeechTag(
        reply: TripScope.maybeOf(context)?.active?.replyLanguage,
        app: Localizations.localeOf(context).toLanguageTag(),
        chosen: SettingsScope.maybeOf(context)?.localeTag,
        phone: View.of(context).platformDispatcher.locale.toLanguageTag(),
      ),
    );
    final actions = ActionScope.of(context);
    bool allowed;
    try {
      allowed = await _mic.requestPermission();
    } on Object {
      allowed = false;
    }
    if (_closed) return;
    _micDenied = !allowed;

    // The face first, so it is on screen before Lina says anything.  If it
    // does not come, she speaks through the phone instead.
    final room = _room;
    if (room != null) {
      final face = _face = FaceSession(
        tickets: widget.worker.faceTicket,
        room: room,
        open: widget.openFace,
      )..addListener(_changed);
      await face.start();
      if (_closed) return;
      if (face.status != FaceStatus.ready) {
        face.removeListener(_changed);
        face.dispose();
        _face = null;
      }
    }
    if (!_faceShown) await _openOutput();

    final live = _live = LiveSession(
      actions: actions,
      worker: widget.worker,
      connect: widget.connectLive,
      language: widget.interpreter ? null : language,
      voice: linaVoice,
      interpret: widget.interpreter ? (_mine!, _theirs!) : null,
      onAudio: _onAudio,
      onInterrupted: _stopPlayback,
      onTurnComplete: _onTurnComplete,
      continueFrom: from,
    )..addListener(_changed);
    await live.start();
    if (_closed) return;
    if (live.status != LiveStatus.ready) {
      await _end();
      return;
    }
    _micAllowed = allowed;
    _speakingNow = false;
    if (allowed && !_tapToTalk) await _startMic();
    if (_closed) return;
    // 25 frames a second: the mouth moves in 40 ms steps.
    _ticker = Timer.periodic(const Duration(milliseconds: 40), (_) {
      if (!_closed && mounted) setState(() {});
    });
    setState(() => _phase = _Phase.talking);
  }

  Future<void> _openOutput() async {
    if (_outputOpen) return;
    try {
      await _output.open(_voiceRate);
      _outputOpen = true;
    } on Object {
      // No speaker: the captions still show her words.
    }
  }

  void _onAudio(Uint8List pcm, String mimeType) {
    if (_dropAnswer || pcm.isEmpty) return;
    final wasSpeaking = _linaSpeaking;
    _answerArriving = true;
    // Show "speaking" and Interrupt at once, not at the next timer tick.
    if (!wasSpeaking && !_closed && mounted) setState(() {});
    final rate = PcmResampler.rateOf(mimeType) ?? _voiceRate;
    final seconds = pcm.length ~/ 2 / rate;
    final now = _clock();
    final face = _face;
    if (face != null && face.status == FaceStatus.ready) {
      final from = _playEnd.isAfter(now) ? _playEnd : now;
      _playEnd = from.add(Duration(microseconds: (seconds * 1e6).round()));
      final r = _toFace;
      final resampler = r != null && r.from == rate
          ? r
          : _toFace = PcmResampler(from: rate, to: 16000);
      face.sendAudio(resampler.push(pcm));
    } else if (_outputOpen) {
      final r = _toSpeaker;
      final resampler = r != null && r.from == rate
          ? r
          : _toSpeaker = PcmResampler(from: rate, to: _voiceRate);
      _speakerBuffer.push(resampler.push(pcm));
      // Still held (the start of an answer): it plays when the buffer fills.
      final start = now.add(_speakerBuffer.startDelay);
      final from = _playEnd.isAfter(start) ? _playEnd : start;
      _playEnd = from.add(Duration(microseconds: (seconds * 1e6).round()));
      _addLevels(pcm, rate, from);
    } else {
      final from = _playEnd.isAfter(now) ? _playEnd : now;
      _playEnd = from.add(Duration(microseconds: (seconds * 1e6).round()));
    }
  }

  void _addLevels(Uint8List pcm, int rate, DateTime from) {
    final data = ByteData.sublistView(pcm);
    final step = (rate * 0.04).round() * 2; // bytes per 40 ms
    for (var i = 0, n = 0; i + 1 < pcm.length; i += step, n++) {
      final end = i + step < pcm.length ? i + step : pcm.length - 1;
      var sum = 0.0;
      var count = 0;
      for (var j = i; j + 1 <= end; j += 2) {
        final v = data.getInt16(j, Endian.little) / 32768;
        sum += v * v;
        count++;
      }
      final rms = count == 0 ? 0.0 : math.sqrt(sum / count);
      _levels.add((at: from.add(Duration(milliseconds: 40 * n)), level: rms));
    }
    final old = _clock().subtract(const Duration(seconds: 2));
    _levels.removeWhere((l) => l.at.isBefore(old));
  }

  /// The drawn mouth now: closed in pauses, more open the louder she is.
  Viseme _mouthNow() {
    if (MediaQuery.disableAnimationsOf(context)) return Viseme.rest;
    final now = _clock();
    double? level;
    for (final l in _levels) {
      if (!l.at.isAfter(now) &&
          now.isBefore(l.at.add(const Duration(milliseconds: 40)))) {
        level = l.level;
      }
    }
    final v = level ?? 0;
    if (v < 0.02) return Viseme.rest;
    if (v < 0.06) return Viseme.closed;
    if (v < 0.12) return Viseme.round;
    if (v < 0.2) return Viseme.wide;
    return Viseme.open;
  }

  void _onTurnComplete() {
    _answerArriving = false;
    _dropAnswer = false;
    // A short answer plays now; the next answer buffers again.
    _speakerBuffer
      ..flush()
      ..reset();
  }

  /// Stops what Lina is saying now (the server heard the traveler, or the
  /// traveler tapped Interrupt).
  void _stopPlayback() {
    _levels.clear();
    // Stopped, not fading out: the microphone may open at once.
    _playEnd = _clock().subtract(_afterSpeech);
    _toFace?.reset();
    _toSpeaker?.reset();
    _speakerBuffer.reset();
    final face = _face;
    if (face != null && face.status == FaceStatus.ready) {
      face.clear();
    } else if (_outputOpen) {
      _outputOpen = false;
      unawaited(
        _output
            .close()
            .then((_) => _phase == _Phase.talking ? _openOutput() : null)
            .catchError((Object _) {}),
      );
    }
  }

  void _interrupt() {
    _dropAnswer = _answerArriving;
    _stopPlayback();
    setState(() {});
  }

  Future<bool> _startMic() async {
    if (_micOn) return true;
    try {
      final stream = await _mic.start();
      _micSub = stream.listen(_onMic, onError: (Object _) {});
      _micOn = true;
      return true;
    } on Object {
      _micDenied = true;
      return false;
    }
  }

  Future<void> _stopMic() async {
    final sub = _micSub;
    _micSub = null;
    unawaited(sub?.cancel());
    if (_micOn) {
      _micOn = false;
      await _mic.stop().catchError((Object _) {});
    }
  }

  /// Speak, then Done: the microphone records only in between.
  Future<void> _toggleSpeak() async {
    if (_phase != _Phase.talking || !_micAllowed) return;
    if (!_speakingNow) {
      if (_linaSpeaking) _interrupt();
      if (!await _startMic()) {
        if (!_closed && mounted) setState(() {});
        return;
      }
      if (!_closed && mounted) setState(() => _speakingNow = true);
    } else {
      setState(() => _speakingNow = false);
      await _stopMic();
      // The turn is over: Lina answers without waiting for silence.
      _live?.endAudio();
    }
  }

  Future<void> _setTapToTalk(bool on) async {
    setState(() {
      _tapToTalk = on;
      _speakingNow = false;
    });
    if (_phase != _Phase.talking || !_micAllowed) return;
    if (on) {
      await _stopMic();
      _live?.endAudio();
    } else {
      await _startMic();
    }
    if (!_closed && mounted) setState(() {});
  }

  void _onMic(Uint8List pcm) {
    final live = _live;
    if (live == null || live.status != LiveStatus.ready || _linaSpeaking) {
      return;
    }
    live.sendAudio(pcm);
  }

  void _send() {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    _live?.sendText(text);
    _text.clear();
  }

  Future<void> _end() async {
    if (_phase == _Phase.ended || _phase == _Phase.idle) return;
    _phase = _Phase.ended;
    _ticker?.cancel();
    _ticker = null;
    _speakingNow = false;
    await _stopMic();
    final live = _live;
    await live?.close();
    if (live != null) _keepForLater(live);
    await _face?.stop();
    if (_outputOpen) {
      _outputOpen = false;
      await _output.close().catchError((Object _) {});
    }
    if (!_closed && mounted) setState(() {});
  }

  @override
  void dispose() {
    _scroll.dispose();
    shownPhoto.clear();
    // Everything is stopped here, without waiting: each session is closed
    // first and disposed only once its close has finished (closing still
    // reports to listeners).
    _closed = true;
    _ticker?.cancel();
    _speakerBuffer.reset();
    unawaited(_micSub?.cancel());
    if (_micOn) unawaited(_mic.stop().catchError((Object _) {}));
    final live = _live;
    _live = null;
    if (live != null) {
      _keepForLater(live);
      live.removeListener(_changed);
      unawaited(live.close().whenComplete(live.dispose));
    }
    final face = _face;
    _face = null;
    if (face != null) {
      face.removeListener(_changed);
      unawaited(face.stop().whenComplete(face.dispose));
    }
    if (_outputOpen) unawaited(_output.close().catchError((Object _) {}));
    _text.dispose();
    super.dispose();
  }

  /// A conversation with Lina that the Live API can resume is kept, in
  /// memory, so the traveler can continue it (WP-28).  Not the Interpreter.
  void _keepForLater(LiveSession live) {
    if (widget.interpreter) return;
    final handle = live.handle;
    if (handle == null) return;
    pausedTalk = LivePause(
      handle: handle,
      endedAt: _clock(),
      linaSaid: live.lastLinaWords.trim(),
      tripId: _tripId,
    );
  }

  /// The earlier conversation, if it can be continued here and now.
  LivePause? _continuable(BuildContext context) {
    if (widget.interpreter) return null;
    if (_phase == _Phase.connecting || _phase == _Phase.talking) return null;
    final p = pausedTalk;
    final trip = TripScope.maybeOf(context)?.active?.id;
    return p != null && p.canContinue(_clock(), trip) ? p : null;
  }

  /// Today's conversations are used up: say when new ones start and open
  /// what works without one.
  bool get _outOfTalk {
    final live = _live;
    return _phase == _Phase.ended &&
        live?.ended == LiveEnd.refused &&
        switch (live?.refusal) {
          LiveRefusal.dailyLimit ||
          LiveRefusal.phoneLimit ||
          LiveRefusal.networkLimit => true,
          _ => false,
        };
  }

  /// Offers to continue the earlier conversation: her last words, how long
  /// it can be continued and that it counts as a conversation.
  Widget _continueCard(AppLocalizations l, ThemeData theme, LivePause p) {
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Card(
      key: const Key('conv-continue-card'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.convContinueTitle,
              style: weighted(theme.textTheme.titleMedium, FontWeight.w600),
            ),
            if (p.linaSaid.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                l.convContinueLast(p.linaSaid),
                key: const Key('conv-continue-last'),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge,
              ),
            ],
            const SizedBox(height: 6),
            Text(l.convContinueNote, style: muted),
            const SizedBox(height: TbSpace.gap),
            FilledButton.icon(
              key: const Key('conv-continue'),
              icon: const Icon(Icons.replay),
              label: Text(l.convContinue),
              onPressed: () => _start(continuing: true),
            ),
          ],
        ),
      ),
    );
  }

  String? _status(AppLocalizations l, String name) {
    final live = _live;
    if (_tooLate && _phase != _Phase.connecting && _phase != _Phase.talking) {
      return l.convNotContinued;
    }
    switch (_phase) {
      case _Phase.idle:
        return null;
      case _Phase.connecting:
        return l.convConnecting;
      case _Phase.talking:
        if (_linaSpeaking) return l.convSpeaking(name);
        return _tapToTalk && !_speakingNow && _micAllowed
            ? l.convTapToSpeakStatus
            : l.convListening;
      case _Phase.ended:
        // The card below says it, with when new ones start.
        if (_outOfTalk) return null;
        final refusal = live?.refusal ?? _face?.refusal;
        if (live?.ended == LiveEnd.refused && refusal != null) {
          return switch (refusal) {
            LiveRefusal.dailyLimit ||
            LiveRefusal.phoneLimit ||
            LiveRefusal.networkLimit => l.convLimit,
            LiveRefusal.offline => l.faceTestOffline,
            _ => l.convUnavailable(name),
          };
        }
        if (live?.ended == LiveEnd.lost) return l.convUnavailable(name);
        if (live?.ended == LiveEnd.notContinued) return l.convNotContinued;
        return l.convEnded;
    }
  }

  /// The Interpreter's two languages, fixed while it runs.
  Widget _languages(AppLocalizations l, ThemeData theme, String name) {
    final busy = _phase == _Phase.connecting || _phase == _Phase.talking;
    Widget picker(
      String key,
      String label,
      String? value,
      void Function(String?) set,
    ) => KeyedSubtree(
      key: Key(key),
      child: DropdownButtonFormField<String>(
        // Rebuilt when the value changes from outside (swap).
        key: ValueKey(value),
        initialValue: value,
        isExpanded: true,
        isDense: false,
        itemHeight: null,
        hint: TbChoice(l.interpChoose),
        decoration: tbDropDecoration(
          context,
          InputDecoration(labelText: label, border: const OutlineInputBorder()),
        ),
        items: [
          for (final e in interpreterLanguages.entries)
            DropdownMenuItem(value: e.key, child: TbChoice(e.value)),
        ],
        onChanged: busy ? null : (v) => setState(() => set(v)),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.interpIntro(name), style: theme.textTheme.bodyLarge),
        const SizedBox(height: TbSpace.card),
        picker('interp-mine', l.interpYouSpeak, _mine, (v) => _mine = v),
        Center(
          child: IconButton(
            key: const Key('interp-swap'),
            tooltip: l.interpSwap,
            icon: const Icon(Icons.swap_vert),
            onPressed: busy
                ? null
                : () => setState(() {
                    final m = _mine;
                    _mine = _theirs;
                    _theirs = m;
                  }),
          ),
        ),
        picker('interp-theirs', l.interpTheySpeak, _theirs, (v) => _theirs = v),
        if (_mine != null && _mine == _theirs)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l.interpSame,
              key: const Key('interp-same'),
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
      ],
    );
  }

  /// Shows Lina a photo: taken now or chosen, then sent with the question.
  Future<void> _showPhoto() async {
    final l = AppLocalizations.of(context);
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              key: const Key('conv-photo-take'),
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l.convPhotoTake),
              onTap: () => Navigator.of(context).pop(ImageSource.camera),
            ),
            ListTile(
              key: const Key('conv-photo-choose'),
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l.convPhotoChoose),
              onTap: () => Navigator.of(context).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;
    final Uint8List? jpeg;
    try {
      jpeg = await (widget.photo ?? _phonePhoto)(source);
    } on Object {
      return; // The camera or photos could not be opened.
    }
    if (jpeg == null || !mounted || _closed) return;
    setState(() => _shown = jpeg);
    shownPhoto.set(jpeg, _clock());
    _live?.sendImage(jpeg, prompt: l.convPhotoPrompt);
  }

  /// The phone's camera or photos, scaled down (the Live API reads a frame
  /// at modest size); the temporary file is removed at once.
  static Future<Uint8List?> _phonePhoto(ImageSource source) async {
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 80,
    );
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    try {
      await File(file.path).delete();
    } on Object {
      // A temporary file the system clears anyway.
    }
    return bytes;
  }

  bool? _toldTalking;
  bool? _toldSpeaking;

  /// Tells LinaCall, after this frame, what changed.
  void _publish(bool talking, bool speaking) {
    if (talking == _toldTalking && speaking == _toldSpeaking) return;
    final t = talking != _toldTalking;
    final sp = speaking != _toldSpeaking;
    _toldTalking = talking;
    _toldSpeaking = speaking;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (t) widget.onTalkingChanged?.call(talking);
      if (sp) widget.onSpeakingChanged?.call(speaking);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = guideNameOf(context);
    final interpreter = widget.interpreter;
    final talking = _phase == _Phase.talking;
    final room = _room;
    _publish(talking, talking && _linaSpeaking);
    final still = GuideFace(
      key: const Key('conv-still'),
      mouth: talking && !_faceShown ? _mouthNow() : Viseme.rest,
      talking: talking,
    );
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Scaffold(
      appBar: AppBar(
        // Across screens the arrow makes the conversation small; it goes on.
        leading: widget.onMinimize == null
            ? null
            : IconButton(
                key: const Key('conv-minimize'),
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                icon: const BackButtonIcon(),
                onPressed: widget.onMinimize,
              ),
        title: PageTitle(interpreter ? l.screenInterpreter : l.convTalk(name)),
      ),
      body: PageColumn(
        child: LayoutBuilder(
          builder: (context, box) {
            _faceHeight = box.maxWidth - kPagePadding.horizontal;
            return Stack(
              children: [
                _page(context, l, theme, name, still, muted),
                if (!interpreter)
                  Positioned(
                    top: 12,
                    right: TbSpace.page,
                    child: _bubble(
                      context,
                      name,
                      talking && _faceAway,
                      _faceShown && room is LiveKitFaceRoom ? room : null,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  final _tapKey = GlobalKey();
  bool _tapBusy = false;
  int _tapsSeen = 0;

  /// Brings a newly prepared request into view, once.
  void _showNewTap(LiveSession live) {
    final n = live.waiting.length;
    if (n > _tapsSeen) {
      final open = widget.onTapWaiting;
      if (open != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) => open());
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final c = _tapKey.currentContext;
        if (c != null && c.mounted) {
          Scrollable.ensureVisible(
            c,
            duration: const Duration(milliseconds: 250),
            alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
          );
        }
      });
    }
    _tapsSeen = n;
  }

  Future<void> _confirmTap(LiveSession live, ActionNeedsTap r) async {
    if (_tapBusy) return;
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).saveFailed;
    setState(() => _tapBusy = true);
    try {
      final o = await live.confirm(r);
      if (o is! ActionDone) {
        messenger.showSnackBar(SnackBar(content: Text(failed)));
      }
    } finally {
      if (mounted) setState(() => _tapBusy = false);
    }
  }

  /// The small floating face: same picture and mouth, or the same video.
  Widget _bubble(
    BuildContext context,
    String name,
    bool visible,
    LiveKitFaceRoom? room,
  ) {
    final theme = Theme.of(context);
    final talking = _phase == _Phase.talking;
    final face = GuideFace(
      key: const Key('conv-bubble-face'),
      mouth: talking && !_faceShown ? _mouthNow() : Viseme.rest,
      talking: talking,
    );
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedScale(
        scale: visible ? 1 : 0.6,
        duration: const Duration(milliseconds: 180),
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: const Duration(milliseconds: 180),
          child: Semantics(
            button: true,
            label: name,
            child: GestureDetector(
              key: const Key('conv-bubble'),
              onTap: () => _scroll.animateTo(
                0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
              ),
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.colorScheme.surfaceContainer,
                  border: Border.all(
                    color: _linaSpeaking
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outlineVariant,
                    width: 3,
                  ),
                  boxShadow: const [
                    BoxShadow(blurRadius: 16, color: Color(0x55000000)),
                  ],
                ),
                child: ClipOval(
                  child: visible && room != null
                      ? FaceVideo(room: room, placeholder: face)
                      : face,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _page(
    BuildContext context,
    AppLocalizations l,
    ThemeData theme,
    String name,
    Widget still,
    TextStyle? muted,
  ) {
    final interpreter = widget.interpreter;
    final live = _live;
    final talking = _phase == _Phase.talking;
    if (live != null) _showNewTap(live);
    final status = _status(l, name);
    final room = _room;
    return ListView(
      controller: _scroll,
      padding: kPagePadding,
      children: [
        if (interpreter)
          _languages(l, theme, name)
        else
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: AspectRatio(
              aspectRatio: 1,
              child: ColoredBox(
                color: theme.colorScheme.surfaceContainer,
                child: _faceShown && room is LiveKitFaceRoom
                    ? FaceVideo(room: room, placeholder: still)
                    : still,
              ),
            ),
          ),
        const SizedBox(height: TbSpace.gap),
        if (status != null)
          Text(
            status,
            key: const Key('conv-status'),
            style: theme.textTheme.titleSmall,
          ),
        if (talking && live?.left != null) ...[
          const SizedBox(height: 4),
          Text(
            l.convLeft(live!.left!),
            key: const Key('conv-left'),
            style: muted,
          ),
        ],
        if (_outOfTalk) ...[
          const SizedBox(height: TbSpace.gap),
          TalkLimitCard(now: widget.clock),
        ],
        if (!interpreter && _shown != null) ...[
          const SizedBox(height: TbSpace.gap),
          Text(l.convPhotoShown(name), style: muted),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.memory(
              _shown!,
              key: const Key('conv-photo'),
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
          ),
        ],
        if (live != null && live.travelerCaption.isNotEmpty) ...[
          const SizedBox(height: TbSpace.gap),
          Text(interpreter ? l.interpHeard : l.convYou, style: muted),
          Text(
            live.travelerCaption,
            key: const Key('conv-you'),
            style: theme.textTheme.bodyLarge,
          ),
        ],
        if (live != null && live.linaCaption.isNotEmpty) ...[
          const SizedBox(height: TbSpace.gap),
          Text(interpreter ? l.interpTranslation : name, style: muted),
          Text(
            live.linaCaption,
            key: const Key('conv-lina'),
            // Large in the Interpreter, for the other person to read.
            style: interpreter
                ? theme.textTheme.headlineSmall
                : theme.textTheme.titleMedium,
            textScaler: headingScaler(context),
          ),
        ],
        // What she prepared that waits for the traveler's tap (DAT-04).
        if (!interpreter && live != null && live.waiting.isNotEmpty) ...[
          for (final r in live.waiting) ...[
            const SizedBox(height: TbSpace.gap),
            TapRequestCard(
              key: r == live.waiting.first ? _tapKey : null,
              request: r,
              guideName: name,
              busy: _tapBusy,
              onConfirm: () => _confirmTap(live, r),
              onDecline: () => live.decline(r),
            ),
          ],
        ],
        // Where her answer came from when she searched: Google's search
        // suggestions (its terms: shown with the answer, unchanged, at
        // most five; a tap opens Google Search, nothing in between) and
        // the pages used.
        if (!interpreter && live != null && live.searchQueries.isNotEmpty) ...[
          const SizedBox(height: TbSpace.gap),
          Text(l.convSearchSuggestions, style: muted),
          const SizedBox(height: 6),
          Wrap(
            key: const Key('conv-search-suggestions'),
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final q in live.searchQueries.take(5))
                ActionChip(
                  avatar: const Icon(Icons.search, size: 18),
                  label: Text(q),
                  onPressed: () => openPlanSource(
                    Uri.https('www.google.com', '/search', {'q': q}),
                  ),
                ),
            ],
          ),
        ],
        if (!interpreter && live != null && live.sources.isNotEmpty) ...[
          const SizedBox(height: TbSpace.gap),
          Text(l.planSources, style: muted),
          Wrap(
            key: const Key('conv-sources'),
            spacing: 4,
            children: [
              for (final src in live.sources)
                TextButton(
                  onPressed: () => openPlanSource(src.uri),
                  child: Text(
                    src.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
        ],
        // The bilingual card (INT-05): the last translation, large, to
        // show to the other person; nothing is kept.
        if (interpreter && live != null && live.linaCaption.isNotEmpty)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const Key('interp-card'),
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              icon: const Icon(Icons.fullscreen),
              label: Text(l.interpShowCard),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  fullscreenDialog: true,
                  builder: (_) => PhraseCard(
                    translation: live.linaCaption,
                    original: live.travelerCaption,
                  ),
                ),
              ),
            ),
          ),
        if (_micDenied && _phase != _Phase.idle) ...[
          const SizedBox(height: TbSpace.gap),
          Text(
            l.convMicDenied(name),
            key: const Key('conv-mic-denied'),
            style: muted,
          ),
        ],
        const SizedBox(height: TbSpace.section),
        if (!(talking && !_micAllowed))
          SwitchListTile(
            key: const Key('conv-tap-mode'),
            contentPadding: EdgeInsets.zero,
            title: Text(l.convTapToTalk),
            subtitle: Text(l.convTapToTalkHint),
            value: _tapToTalk,
            onChanged: _setTapToTalk,
          ),
        if (talking && _tapToTalk && _micAllowed)
          Padding(
            padding: const EdgeInsets.only(bottom: TbSpace.gap),
            child: FilledButton.icon(
              key: const Key('conv-speak'),
              icon: Icon(_speakingNow ? Icons.stop : Icons.mic),
              label: Text(_speakingNow ? l.convDone : l.convSpeak),
              onPressed: _toggleSpeak,
            ),
          ),
        if (talking && _linaSpeaking)
          Padding(
            padding: const EdgeInsets.only(bottom: TbSpace.gap),
            child: OutlinedButton.icon(
              key: const Key('conv-interrupt'),
              icon: const Icon(Icons.pan_tool_outlined),
              label: Text(l.convInterrupt),
              onPressed: _interrupt,
            ),
          ),
        // Camera help (HUM-02): show Lina a sign, menu, machine or place.
        if (talking && !interpreter)
          Padding(
            padding: const EdgeInsets.only(bottom: TbSpace.gap),
            child: OutlinedButton.icon(
              key: const Key('conv-camera'),
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(l.convShowLina(name)),
              onPressed: _showPhoto,
            ),
          ),
        if (talking)
          FilledButton.tonalIcon(
            key: const Key('conv-end'),
            icon: const Icon(Icons.call_end),
            label: Text(l.convEnd),
            onPressed: _end,
          )
        else if (_continuable(context) case final paused?) ...[
          _continueCard(l, theme, paused),
          const SizedBox(height: TbSpace.gap),
          OutlinedButton.icon(
            key: const Key('conv-start'),
            icon: const Icon(Icons.add_comment_outlined),
            label: Text(l.convStartNew),
            onPressed: _start,
          ),
        ] else
          FilledButton.icon(
            key: const Key('conv-start'),
            icon: const Icon(Icons.mic_none),
            label: Text(interpreter ? l.interpStart : l.convStart),
            onPressed:
                _phase == _Phase.connecting || interpreter && !_languagesReady
                ? null
                : _start,
          ),
        if (talking) ...[
          const SizedBox(height: TbSpace.gap),
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('conv-text'),
                  controller: _text,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _send(),
                  decoration: InputDecoration(
                    hintText: interpreter
                        ? l.interpTypeHint
                        : l.convTypeHint(name),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                key: const Key('conv-send'),
                tooltip: l.convSend,
                icon: const Icon(Icons.send),
                onPressed: _send,
              ),
            ],
          ),
        ],
        const SizedBox(height: TbSpace.section),
        Text(
          interpreter ? l.interpPrivacy(name) : l.convPrivacy(name),
          key: const Key('conv-privacy'),
          style: muted,
        ),
      ],
    );
  }
}

/// One translation, large, dark on white, for showing to the other person
/// (INT-05).  Nothing is stored.
class PhraseCard extends StatelessWidget {
  const PhraseCard({super.key, required this.translation, this.original = ''});
  final String translation;
  final String original;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: PageColumn(
          child: ListView(
            padding: kPagePadding,
            children: [
              SelectableText(
                translation,
                key: const Key('phrase-translation'),
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: Colors.black,
                ),
              ),
              if (original.isNotEmpty) ...[
                const SizedBox(height: TbSpace.section),
                const Divider(color: Colors.black26),
                const SizedBox(height: TbSpace.gap),
                SelectableText(
                  original,
                  key: const Key('phrase-original'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.black54,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
