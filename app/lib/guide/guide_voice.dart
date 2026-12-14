import 'package:flutter_tts/flutter_tts.dart';
import 'package:material_ui/material_ui.dart';

/// The guide's voice: the phone's own text-to-speech engine, on the phone,
/// offline where the phone has the voice installed, and free (WP-28).  Tests
/// use a fake.
abstract class GuideVoice {
  /// True when the phone can speak [languageTag] (BCP 47, e.g. `ja-JP`).
  Future<bool> canSpeak(String languageTag);

  /// Speaks [text] in [languageTag].  [onWord] is called with the character
  /// range of each word as it starts; [onDone] once, when speech ends, is
  /// stopped or fails.
  Future<void> speak(
    String text,
    String languageTag, {
    required void Function(int start, int end) onWord,
    required VoidCallback onDone,
  });

  Future<void> stop();
}

class TtsGuideVoice implements GuideVoice {
  TtsGuideVoice() : _tts = FlutterTts();

  final FlutterTts _tts;
  VoidCallback? _done;

  /// Raised by every speak and stop: a speak still setting up when it was
  /// stopped never starts talking.
  int _generation = 0;

  void _finish() {
    final done = _done;
    _done = null;
    done?.call();
  }

  @override
  Future<bool> canSpeak(String languageTag) async {
    try {
      final r = await _tts.isLanguageAvailable(languageTag);
      return r == true || r == 1;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> speak(
    String text,
    String languageTag, {
    required void Function(int start, int end) onWord,
    required VoidCallback onDone,
  }) async {
    _finish();
    final generation = ++_generation;
    _done = onDone;
    _tts
      ..setProgressHandler((_, start, end, _) => onWord(start, end))
      ..setCompletionHandler(_finish)
      ..setCancelHandler(_finish)
      ..setErrorHandler((_) => _finish());
    try {
      await _tts.setLanguage(languageTag);
      if (generation != _generation) return;
      await _tts.setSpeechRate(0.5);
      if (generation != _generation) return;
      // The engine answers 1 when it accepted the words; anything else means
      // nothing will be said and no handler will fire.
      final accepted = await _tts.speak(text);
      if (accepted != 1) _finish();
    } catch (_) {
      _finish();
    }
  }

  @override
  Future<void> stop() async {
    _generation++;
    try {
      await _tts.stop();
    } finally {
      _finish();
    }
  }
}
