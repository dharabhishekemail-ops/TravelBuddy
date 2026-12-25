/// The traveler's voice for a live conversation with Lina (WP-11): 16-bit
/// mono PCM at 16 kHz, as the Live API takes it.
///
/// PhoneMicInput runs only on a phone (the `record` package, BSD-3-Clause:
/// on iOS it sets a play-and-record session with the loudspeaker and
/// Bluetooth allowed, and turns on Apple's voice processing with
/// echo cancellation and noise suppression; on Android it asks for the
/// platform's echo canceller and noise suppressor).  Listed in
/// tools/check_coverage.py FILE_EXCEPTIONS; what is sent and when is decided
/// in ConversationScreen, tested with a fake.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:record/record.dart';

abstract class MicInput {
  /// Asks for the microphone (the system prompt the first time); true when
  /// it may be used.
  Future<bool> requestPermission();

  /// Starts capturing; the stream ends when [stop] is called.
  Future<Stream<Uint8List>> start();

  Future<void> stop();
}

class PhoneMicInput implements MicInput {
  final _recorder = AudioRecorder();

  @override
  Future<bool> requestPermission() => _recorder.hasPermission();

  @override
  Future<Stream<Uint8List>> start() => _recorder.startStream(
    const RecordConfig(
      encoder: AudioEncoder.pcm16bits,
      sampleRate: 16000,
      numChannels: 1,
      echoCancel: true,
      noiseSuppress: true,
      autoGain: true,
    ),
  );

  @override
  Future<void> stop() async {
    await _recorder.stop();
  }
}
