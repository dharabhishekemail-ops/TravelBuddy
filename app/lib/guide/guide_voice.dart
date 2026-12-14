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

/// The one voice the app uses: the speech engine is one per phone, so screens
/// share it rather than each making their own.
final GuideVoice sharedGuideVoice = TtsGuideVoice();

class TtsGuideVoice implements GuideVoice {
  TtsGuideVoice() : _tts = FlutterTts();

  final FlutterTts _tts;
  VoidCallback? _done;

  /// Raised by every speak and stop: a speak still setting up when it was
  /// stopped never starts talking.
  int _generation = 0;

  /// The engine reported that the current words started.  Until then a
  /// completion or cancel is a late one from earlier words and is ignored.
  bool _started = false;
  bool _audioSet = false;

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
    _started = false;
    _done = onDone;
    void ended() {
      if (generation == _generation && _started) _finish();
    }

    _tts
      ..setStartHandler(() {
        if (generation == _generation) _started = true;
      })
      ..setProgressHandler((_, start, end, _) {
        if (generation == _generation) onWord(start, end);
      })
      ..setCompletionHandler(ended)
      ..setCancelHandler(ended)
      ..setErrorHandler((_) {
        if (generation == _generation) _finish();
      });
    try {
      if (!_audioSet) {
        // iOS: play through the ring/silent switch like a spoken answer, and
        // lower other audio meanwhile.  Does nothing on Android.
        await _tts.setIosAudioCategory(IosTextToSpeechAudioCategory.playback, [
          IosTextToSpeechAudioCategoryOptions.duckOthers,
        ], IosTextToSpeechAudioMode.spokenAudio);
        _audioSet = true;
      }
      await _tts.setLanguage(languageTag);
      if (generation != _generation) return;
      await _tts.setSpeechRate(0.5);
      if (generation != _generation) return;
      // The engine answers 1 when it accepted the words; anything else means
      // nothing will be said and no handler will fire.
      final accepted = await _tts.speak(text);
      if (accepted != 1 && generation == _generation) _finish();
    } catch (_) {
      // Only these words end: newer ones started meanwhile keep going.
      if (generation == _generation) _finish();
    }
  }

  /// Never throws: an engine that fails to stop has nothing left to say.
  @override
  Future<void> stop() async {
    _generation++;
    // The words being stopped are the ones done now; a speak started while
    // the engine is stopping has its own ending.
    final done = _done;
    _done = null;
    try {
      await _tts.stop();
    } catch (_) {
      // Already silent, or the engine is gone.
    } finally {
      done?.call();
    }
  }
}
