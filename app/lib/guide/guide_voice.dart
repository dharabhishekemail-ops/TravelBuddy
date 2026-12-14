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
  TtsGuideVoice({this.settleTimeout = const Duration(milliseconds: 800)})
    : _tts = FlutterTts();

  /// How long new words wait for the end of stopped ones before going ahead.
  final Duration settleTimeout;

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

  /// Set while words that were stopped after reaching the engine have not
  /// reported their end.  The engine's events carry no utterance, so new
  /// words are not handed over until then (or [settleTimeout]): every ending
  /// that arrives while they are spoken is theirs.
  Completer<void>? _settling;

  /// Cancels still owed by stopped words that did not report their end in
  /// time.  For a short while ([settleTimeout] twice) a cancel is taken as
  /// theirs, not the current words', and word progress is not shown.  Only
  /// a cancel: a completion or an error always ends the current words, so
  /// the screen can end early on a misbehaving engine but never stays
  /// "speaking" for good.
  int _late = 0;
  Timer? _lateExpiry;

  void _owe() {
    _late++;
    _lateExpiry?.cancel();
    _lateExpiry = Timer(settleTimeout * 2, () => _late = 0);
  }

  /// A stop timed out: the sound goes back to other apps only once the
  /// engine reports the stopped words' end.
  bool _stopUnconfirmed = false;

  void _finish() {
    final done = _done;
    _done = null;
    _onWord = null;
    done?.call();
  }

  /// The current words are over on our side; if the engine has them, their
  /// ending is still to come.
  void _retire() {
    if (_sent) _settling ??= Completer<void>();
    _sent = false;
  }

  void _settled() {
    final settling = _settling;
    _settling = null;
    if (settling != null && !settling.isCompleted) settling.complete();
  }

  void _ended({required bool cancelled}) {
    if (_settling != null) {
      _settled();
    } else if (cancelled && _late > 0) {
      _late--;
    } else if (_sent) {
      _sent = false;
      _finish();
    }
    // iOS: a finished utterance hands the sound back to other apps by
    // itself; a cancelled one does not, so music lowered for the guide would
    // stay low.  Give it back once nothing of ours is speaking or about to
    // (new words replacing old ones keep it).
    // Any end means the engine is past the stopped words.
    _stopUnconfirmed = false;
    if (cancelled) _releaseIfIdle();
  }

  void _releaseIfIdle() {
    if (!_sent && _done == null && !_stopUnconfirmed) _releaseAudio();
  }

  void _releaseAudio() {
    if (defaultTargetPlatform != TargetPlatform.iOS) return;
    unawaited(_tts.setSharedInstance(false).then((_) {}, onError: (_) {}));
  }

  void _listen() {
    if (_listening) return;
    _listening = true;
    _tts
      ..setProgressHandler((_, start, end, _) {
        if (_sent && _late == 0) _onWord?.call(start, end);
      })
      ..setCompletionHandler(() => _ended(cancelled: false))
      ..setCancelHandler(() => _ended(cancelled: true))
      ..setErrorHandler((_) {
        // An error is never a late cancel of stopped words.
        final late = _late;
        _late = 0;
        _ended(cancelled: true);
        _late = late;
      });
  }

  /// The engine did not take words handed to it: no event will come.
  void _refused(int generation) {
    if (generation == _generation) {
      _sent = false;
      _finish();
      _releaseIfIdle();
    } else {
      // Stopped meanwhile: their end will never be reported.
      _settled();
    }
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
    // Words still playing are stopped first, so the engine reports their
    // end before these go to it.
    final replacing = _sent;
    _retire();
    _finish();
    final generation = ++_generation;
    _done = onDone;
    _onWord = onWord;
    _listen();
    // Old words stop at once, while these are set up.
    final stopping = replacing
        ? _tts.stop().then<void>((_) {}, onError: (Object _) {})
        : null;
    var handedOver = false;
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
      // The stop and the old words' end share one time limit from here,
      // counted on a clock that a change of the phone's time does not move.
      final clock = Stopwatch()..start();
      Duration left() {
        final d = settleTimeout - clock.elapsed;
        return d.isNegative ? Duration.zero : d;
      }

      if (stopping != null) {
        await stopping.timeout(left(), onTimeout: () {});
        if (generation != _generation) return;
      }
      final settling = _settling;
      if (settling != null) {
        await settling.future.timeout(left(), onTimeout: () {});
        // No end came in time: stop waiting for it, but do not take it for
        // these words' end if it comes later.
        if (identical(_settling, settling)) {
          _settled();
          _owe();
        }
        if (generation != _generation) return;
      }
      _sent = true;
      handedOver = true;
      // The engine answers 1 when it accepted the words; anything else means
      // nothing will be said and no handler will fire.
      if (await _tts.speak(text) != 1) _refused(generation);
    } catch (_) {
      if (handedOver) {
        _refused(generation);
      } else if (generation == _generation) {
        // Only these words end: newer ones started meanwhile keep going.
        _finish();
        _releaseIfIdle();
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
    _stopUnconfirmed = false;
    try {
      await _tts.stop().timeout(
        settleTimeout,
        onTimeout: () => _stopUnconfirmed = true,
      );
    } catch (_) {
      // Already silent, or the engine is gone.
    } finally {
      done?.call();
      // Nothing may have been playing (no cancel will come), for example
      // when new words were still being set up.
      _releaseIfIdle();
    }
  }
}
