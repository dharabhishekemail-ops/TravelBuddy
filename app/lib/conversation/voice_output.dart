/// Plays Lina's live voice: 16-bit mono PCM as Gemini Live sends it (WP-11).
///
/// PhonePcmOutput runs only on a phone (flutter_pcm_sound, public domain, and
/// the app's own audio-focus channel in AppDelegate.swift / MainActivity.kt,
/// which lowers other audio while Lina speaks and gives it back afterwards);
/// listed in tools/check_coverage.py FILE_EXCEPTIONS.  What to play and when
/// is decided in LiveGuideVoice, tested with a fake output.
library;

import 'package:flutter/services.dart';
import 'package:flutter_pcm_sound/flutter_pcm_sound.dart';

abstract class PcmOutput {
  /// Prepares to play at [sampleRate]; other audio is lowered.
  Future<void> open(int sampleRate);

  /// Queues samples; playback starts with the first.
  Future<void> feed(Uint8List pcm);

  /// Stops at once, drops what is queued, and gives other audio back.
  Future<void> close();
}

class PhonePcmOutput implements PcmOutput {
  static const _focus = MethodChannel('travelbuddy/audio_focus');
  bool _open = false;

  @override
  Future<void> open(int sampleRate) async {
    if (_open) await close();
    await FlutterPcmSound.setLogLevel(LogLevel.none);
    await FlutterPcmSound.setup(sampleRate: sampleRate, channelCount: 1);
    // After setup, which sets a plain playback session: speech, other audio
    // lowered rather than stopped.
    try {
      await _focus.invokeMethod<void>('begin');
    } on Object {
      // Lowering other audio is a courtesy; Lina still speaks without it.
    }
    _open = true;
  }

  @override
  Future<void> feed(Uint8List pcm) async {
    if (!_open || pcm.isEmpty) return;
    await FlutterPcmSound.feed(PcmArrayInt16(bytes: ByteData.sublistView(pcm)));
  }

  @override
  Future<void> close() async {
    if (!_open) return;
    _open = false;
    await FlutterPcmSound.release();
    try {
      await _focus.invokeMethod<void>('end');
    } on Object {
      // Nothing was lowered.
    }
  }
}
