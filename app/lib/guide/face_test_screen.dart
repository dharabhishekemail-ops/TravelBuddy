/// A test of Lina's realistic video face (WP-28, 24-Dec-2026;
/// docs/research/AVATAR_REALTIME_20261224.md).  Shown only while the server
/// switches the face on (`/v1/config` face.enabled), so it can be withdrawn at
/// once; it must not reach an App Store release as a "test" (guideline 2.1).
///
/// The face (Simli) starts first, then Lina's live voice (Gemini Live).  Her
/// voice is not played directly: it goes to the face, and the traveler hears
/// the face's audio, which is in step with its lips.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
import '../conversation/face_session.dart';
import '../conversation/live_session.dart';
import '../conversation/livekit_face_room.dart';
import '../conversation/pcm_resampler.dart';
import '../conversation/worker_client.dart';
import '../core/action_registry.dart';
import '../l10n/app_localizations.dart';
import 'guide_face.dart';
import 'guide_name.dart';
import 'live_guide_voice.dart';
import 'visemes.dart';

/// Whether to offer the test on the guide page.  Set by main() to ask the
/// server; unset (tests, and before it is set) means not offered.
Future<bool> Function()? faceTestAvailable;

/// The server the test uses; set by main() with [faceTestAvailable].
WorkerClient? faceTestWorker;

/// Lina's voice for the preset face (a woman), one of Gemini's prebuilt voices.
const faceTestVoice = linaVoice;

class FaceTestScreen extends StatefulWidget {
  const FaceTestScreen({
    super.key,
    required this.worker,
    this.room,
    this.openFace,
    this.connectLive,
  });

  final WorkerClient worker;

  /// Test seams; the app uses LiveKit, Simli's socket and the Live API.
  final FaceRoom? room;
  final Future<FaceLink> Function(Uri uri)? openFace;
  final Future<LiveTransport> Function(String token)? connectLive;

  @override
  State<FaceTestScreen> createState() => _FaceTestScreenState();
}

class _FaceTestScreenState extends State<FaceTestScreen> {
  late final FaceRoom _room = widget.room ?? LiveKitFaceRoom();
  late final FaceSession _face = FaceSession(
    tickets: widget.worker.faceTicket,
    room: _room,
    open: widget.openFace,
  )..addListener(_changed);
  LiveSession? _live;
  PcmResampler? _resampler;
  bool _busy = false;

  void _changed() {
    if (mounted) setState(() {});
    // The face ended (its time limit, or the connection): end the voice too.
    if (_face.status == FaceStatus.ended) unawaited(_live?.close());
  }

  @override
  void dispose() {
    _face
      ..removeListener(_changed)
      ..dispose();
    _live
      ?..removeListener(_changed)
      ..dispose();
    super.dispose();
  }

  void _onAudio(Uint8List pcm, String mimeType) {
    final rate = PcmResampler.rateOf(mimeType) ?? 24000;
    final r = _resampler;
    final resampler = r != null && r.from == rate
        ? r
        : _resampler = PcmResampler(from: rate, to: 16000);
    _face.sendAudio(resampler.push(pcm));
  }

  void _onInterrupted() {
    _resampler?.reset();
    _face.clear();
  }

  Future<void> _start() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await _face.start();
      if (!mounted || _face.status != FaceStatus.ready) return;
      final old = _live;
      old?.removeListener(_changed);
      old?.dispose();
      final live = _live = LiveSession(
        actions: ActionScope.of(context),
        worker: widget.worker,
        connect: widget.connectLive,
        language: liveLanguageFor(
          Localizations.localeOf(context).toLanguageTag(),
        ),
        voice: faceTestVoice,
        onAudio: _onAudio,
        onInterrupted: _onInterrupted,
      )..addListener(_changed);
      await live.start();
      if (live.status != LiveStatus.ready) await _face.stop();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _sayHello() =>
      _live?.sendText(AppLocalizations.of(context).faceTestHelloPrompt);

  Future<void> _stop() async {
    await _live?.close();
    await _face.stop();
  }

  String? _message(AppLocalizations l) {
    final live = _live;
    final refusal = _face.refusal ?? live?.refusal;
    if (_face.status == FaceStatus.connecting ||
        live?.status == LiveStatus.connecting) {
      return l.faceTestConnecting;
    }
    if (refusal != null) {
      return switch (refusal) {
        LiveRefusal.dailyLimit ||
        LiveRefusal.phoneLimit ||
        LiveRefusal.networkLimit => l.faceTestLimit,
        LiveRefusal.offline => l.faceTestOffline,
        _ => l.faceTestUnavailable,
      };
    }
    if (_face.ended == FaceEnd.lost || live?.ended == LiveEnd.lost) {
      return l.faceTestUnavailable;
    }
    if (_face.status == FaceStatus.ended) return l.faceTestEnded;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = guideNameOf(context);
    final ready =
        _face.status == FaceStatus.ready && _live?.status == LiveStatus.ready;
    final running =
        _busy ||
        _face.status == FaceStatus.connecting ||
        _face.status == FaceStatus.ready;
    final message = _message(l);
    final caption = _live?.linaCaption ?? '';
    final room = _room;
    const still = GuideFace(key: Key('face-test-still'), mouth: Viseme.rest);
    return Scaffold(
      appBar: AppBar(title: Text(l.faceTestTitle)),
      body: PageColumn(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: AspectRatio(
                aspectRatio: 1,
                child: ColoredBox(
                  color: theme.colorScheme.surfaceContainer,
                  child: room is LiveKitFaceRoom
                      ? FaceVideo(room: room, placeholder: still)
                      : still,
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (caption.isNotEmpty)
              Text(
                caption,
                key: const Key('face-test-caption'),
                style: theme.textTheme.bodyLarge,
              ),
            if (message != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  message,
                  key: const Key('face-test-message'),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            const SizedBox(height: 20),
            if (ready)
              FilledButton.icon(
                key: const Key('face-test-hello'),
                icon: const Icon(Icons.waving_hand_outlined),
                label: Text(l.faceTestSayHello(name)),
                onPressed: _sayHello,
              ),
            const SizedBox(height: 12),
            running
                ? OutlinedButton.icon(
                    key: const Key('face-test-stop'),
                    icon: const Icon(Icons.stop),
                    label: Text(l.guideStop),
                    onPressed: _busy && !ready ? null : _stop,
                  )
                : FilledButton.tonalIcon(
                    key: const Key('face-test-start'),
                    icon: const Icon(Icons.videocam_outlined),
                    label: Text(l.faceTestStart),
                    onPressed: _start,
                  ),
            const SizedBox(height: 16),
            Text(
              l.faceTestNote(
                name,
                (_face.seconds == 0 ? 180 : _face.seconds) ~/ 60,
              ),
              key: const Key('face-test-note'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
