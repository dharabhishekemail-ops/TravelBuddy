import 'dart:async';
import 'dart:typed_data';

/// A small jitter buffer for Lina's live voice (Abhishek on the phone,
/// 31-Dec-2026: "voice is lagging and delayed and choppy").  Her answer
/// arrives in pieces at uneven intervals; playing each piece the moment it
/// arrived turned every late piece into a gap.  The first piece of an answer
/// is held until [prebuffer] of voice has arrived (or [prebuffer] has
/// passed, or the answer is complete), then everything flows straight
/// through to [out] until [reset] for the next answer.
class VoiceBuffer {
  VoiceBuffer({
    required this.out,
    this.sampleRate = 24000,
    this.prebuffer = const Duration(milliseconds: 240),
  });

  final void Function(Uint8List pcm) out;
  final int sampleRate;
  final Duration prebuffer;

  final BytesBuilder _held = BytesBuilder(copy: false);
  Timer? _timer;
  bool _flowing = false;

  /// Bytes of 16-bit mono audio in [prebuffer].
  int get _threshold =>
      (sampleRate * prebuffer.inMicroseconds / 1e6).round() * 2;

  /// True once this answer is playing.
  bool get flowing => _flowing;

  /// How long the start of a new answer waits, for timing the microphone.
  Duration get startDelay => _flowing ? Duration.zero : prebuffer;

  void push(Uint8List pcm) {
    if (pcm.isEmpty) return;
    if (_flowing) {
      out(pcm);
      return;
    }
    _held.add(pcm);
    _timer ??= Timer(prebuffer, flush);
    if (_held.length >= _threshold) flush();
  }

  /// Plays what is held now (the answer is complete, or enough has come).
  void flush() {
    _timer?.cancel();
    _timer = null;
    if (_held.isNotEmpty) out(_held.takeBytes());
    _flowing = true;
  }

  /// Drops what is held; the next answer buffers again.
  void reset() {
    _timer?.cancel();
    _timer = null;
    _held.clear();
    _flowing = false;
  }
}
