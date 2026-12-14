import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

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
  void Function(int start, int end)? _onWord;
  bool _listening = false;
  bool _audioSet = false;

  /// Raised by every speak and stop: a speak still setting up when it was
  /// stopped never starts talking.
  int _generation = 0;

  /// The current words were handed to the engine and have not ended.
  bool _sent = false;

  /// Endings (complete, cancel or error) still to come from words that were
  /// stopped or replaced after they reached the engine.  The engine's events
  /// carry no utterance, so they are matched by count: the next endings
  /// belong to those words, not to the current ones.  A start of the current
  /// words clears the count, since the engine finishes one before it starts
  /// the next.
  int _owed = 0;

  void _finish() {
    final done = _done;
    _done = null;
    _onWord = null;
    done?.call();
  }

  /// The current words are over on our side; if the engine has them, their
  /// ending is still to come.
  void _retire() {
    if (_sent) _owed++;
    _sent = false;
  }

  void _ended({required bool cancelled}) {
    if (_owed > 0) {
      _owed--;
    } else if (_sent) {
      _sent = false;
      _finish();
    }
    // iOS: a finished utterance hands the sound back to other apps by
    // itself; a cancelled one does not, so music lowered for the guide would
    // stay low.  Give it back once nothing of ours is speaking.
    if (cancelled && !_sent && _owed == 0) _releaseAudio();
  }

  void _releaseAudio() {
    if (defaultTargetPlatform != TargetPlatform.iOS) return;
    unawaited(_tts.setSharedInstance(false).then((_) {}, onError: (_) {}));
  }

  void _listen() {
    if (_listening) return;
    _listening = true;
    _tts
      ..setStartHandler(() {
        // A start before the current words were sent is a late one from
        // earlier words.
        if (_sent) _owed = 0;
      })
      ..setProgressHandler((_, start, end, _) {
        if (_sent && _owed == 0) _onWord?.call(start, end);
      })
      ..setCompletionHandler(() => _ended(cancelled: false))
      ..setCancelHandler(() => _ended(cancelled: true))
      ..setErrorHandler((_) => _ended(cancelled: true));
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
    _retire();
    _finish();
    final generation = ++_generation;
    _done = onDone;
    _onWord = onWord;
    _listen();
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
      _sent = true;
      // The engine answers 1 when it accepted the words; anything else means
      // nothing will be said and no handler will fire.
      final accepted = await _tts.speak(text);
      if (accepted != 1 && generation == _generation) {
        _sent = false;
        _finish();
      }
    } catch (_) {
      // Only these words end: newer ones started meanwhile keep going.
      if (generation == _generation) {
        _sent = false;
        _finish();
      }
    }
  }

  /// Never throws: an engine that fails to stop has nothing left to say.
  @override
  Future<void> stop() async {
    _generation++;
    _retire();
    // The words being stopped are the ones done now; a speak started while
    // the engine is stopping has its own ending.
    final done = _done;
    _done = null;
    _onWord = null;
    try {
      await _tts.stop();
    } catch (_) {
      // Already silent, or the engine is gone.
    } finally {
      done?.call();
    }
  }
}
