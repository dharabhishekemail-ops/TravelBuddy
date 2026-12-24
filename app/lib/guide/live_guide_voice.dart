/// Lina's natural voice on her own page (WP-11, WP-28): she reads the words
/// on the screen aloud with her live Gemini voice instead of the phone's
/// text-to-speech.  The words, the caption and the mouth stay the screen's:
/// she is asked to say exactly what is shown, and nothing else.
///
/// The voice is a drop-in [GuideVoice]: word timings, which the phone voice
/// reports and the live voice does not, are estimated from the text
/// ([estimateWords]) and stretched to the real length of her audio once all
/// of it has arrived, so the underline and the lips follow what is heard.
///
/// When the live voice is not available (switched off, today's limit, no
/// connection, no audio in time) the phone's own voice speaks instead, so the
/// page never goes silent.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../conversation/live_session.dart';
import '../conversation/pcm_resampler.dart';
import '../conversation/voice_output.dart';
import '../core/action_registry.dart';
import 'guide_voice.dart';
import 'visemes.dart';

/// Lina's voice, one of Gemini's prebuilt voices (a woman's, like her face).
const linaVoice = 'Sulafat';

/// Set by main() so the guide page speaks with the live voice; unset (tests,
/// and before it is set) means the phone's voice.
LiveGuideVoice Function(ActionRegistry actions)? liveGuideVoiceFor;

/// The Live API language for a speech tag of the app (BCP 47).  Google: the
/// language code conditions the voice's language AND accent, and without one
/// prebuilt voices default to American English, overriding accent requests
/// (ai.google.dev/gemini-api/docs/live-guide, read 25-Dec-2026).
///
/// English is British (Abhishek, 25-Dec-2026: "slightly neutral posh London
/// accent instead of such strong American accent"); Chinese and Portuguese use
/// the codes Google lists (zh-Hans / zh-Hant, pt-BR: the app's Portuguese is
/// Brazilian); every other language its own code, for a native accent.
String liveLanguageFor(String tag) {
  final parts = tag.replaceAll('_', '-').split('-');
  final language = parts.first.toLowerCase();
  final rest = parts.skip(1).map((p) => p.toLowerCase()).toSet();
  return switch (language) {
    'en' => 'en-GB',
    'zh' =>
      rest.intersection({'hant', 'tw', 'hk', 'mo'}).isNotEmpty
          ? 'zh-Hant'
          : 'zh-Hans',
    'pt' => rest.contains('pt') ? 'pt-PT' : 'pt-BR',
    _ => language,
  };
}

/// How she should sound in [language] (a Live API code from
/// [liveLanguageFor]).
String accentFor(String language) => language == 'en-GB'
    ? 'with a neutral, well-spoken London accent (standard British English).'
    : 'with the natural, standard accent of a native speaker of that language.';

/// Opens a live session for [language] whose audio and turn ends are
/// reported to the given callbacks.
typedef LiveSessionOpener = LiveSession Function({
  required String language,
  required void Function(Uint8List pcm, String mimeType) onAudio,
  required VoidCallback onTurnComplete,
});

class LiveGuideVoice implements GuideVoice {
  LiveGuideVoice({
    required this.open,
    required this.output,
    required this.fallback,
    DateTime Function()? clock,
    this.firstAudioWithin = const Duration(seconds: 8),
    this.tick = const Duration(milliseconds: 40),
  }) : _clock = clock ?? DateTime.now;

  final LiveSessionOpener open;
  final PcmOutput output;

  /// The phone's own voice, used whenever the live voice is not available.
  final GuideVoice fallback;
  final DateTime Function() _clock;

  /// How long to wait for her first audio before the phone voice takes over.
  final Duration firstAudioWithin;
  final Duration tick;

  LiveSession? _session;
  String? _sessionLanguage;

  /// The live voice refused this page (off, limit, not set up): the phone
  /// voice speaks from now on, so one tap does not cost another pass.
  bool _liveRefused = false;

  // Turns sent to Lina and finished by her: audio belongs to the oldest
  // unfinished turn, so audio of a turn that was stopped can be dropped.
  int _turnsSent = 0;
  int _turnsDone = 0;

  _Utterance? _current;

  @override
  Future<bool> canSpeak(String languageTag) async =>
      // Gemini's voices speak 70+ languages; when it cannot be used, the
      // phone's voice decides.
      !_liveRefused || await fallback.canSpeak(languageTag);

  @override
  Future<void> speak(
    String text,
    String languageTag, {
    required void Function(int start, int end) onWord,
    required VoidCallback onDone,
  }) async {
    await stop();
    if (_liveRefused) {
      return fallback.speak(text, languageTag, onWord: onWord, onDone: onDone);
    }
    final u = _current = _Utterance(text, onWord, onDone);
    final language = liveLanguageFor(languageTag);
    final session = await _sessionFor(language);
    if (!identical(_current, u)) return; // stopped meanwhile
    if (session == null) return _fallBack(u, languageTag);
    u.turn = ++_turnsSent;
    session.sendText(
      'Read the following words aloud exactly as written, word for word, in a '
      'warm and natural voice, in the language they are written in, '
      '${accentFor(language)} Do not add, change or leave out anything, and '
      'say nothing else:\n\n$text',
    );
    u.noAudio = Timer(firstAudioWithin, () {
      if (identical(_current, u) && u.startedAt == null) {
        _fallBack(u, languageTag);
      }
    });
  }

  Future<LiveSession?> _sessionFor(String language) async {
    final old = _session;
    if (old != null &&
        old.status == LiveStatus.ready &&
        _sessionLanguage == language) {
      return old;
    }
    if (old != null) {
      _session = null;
      // Closed before it is disposed: closing still reports to listeners.
      await old.close();
      old.dispose();
    }
    _turnsSent = _turnsDone = 0;
    final session = open(
      language: language,
      onAudio: _onAudio,
      onTurnComplete: _onTurnComplete,
    );
    _session = session;
    _sessionLanguage = language;
    await session.start();
    if (session.status == LiveStatus.ready) return session;
    if (session.ended == LiveEnd.refused) _liveRefused = true;
    if (identical(_session, session)) _session = null;
    session.dispose();
    return null;
  }

  void _fallBack(_Utterance u, String languageTag) {
    if (!identical(_current, u)) return;
    _current = null;
    u.cancelTimers();
    unawaited(output.close());
    unawaited(
      fallback.speak(u.text, languageTag, onWord: u.onWord, onDone: u.onDone),
    );
  }

  void _onAudio(Uint8List pcm, String mimeType) {
    final u = _current;
    // Audio of a turn that was stopped, or of no turn on this page.
    if (u == null || u.turn != _turnsDone + 1) return;
    final rate = PcmResampler.rateOf(mimeType) ?? 24000;
    if (u.startedAt == null) {
      u.rate = rate;
      u.startedAt = _clock();
      u.noAudio?.cancel();
      unawaited(_play(u, pcm));
      u.ticker = Timer.periodic(tick, (_) => _follow(u));
      _follow(u);
    } else {
      unawaited(_play(u, pcm));
    }
    u.samples += pcm.length ~/ 2;
  }

  Future<void> _play(_Utterance u, Uint8List pcm) async {
    // The output opens once per utterance, before its first samples.
    final opened = u.opened ??= output.open(u.rate);
    try {
      await opened;
      if (identical(_current, u)) await output.feed(pcm);
    } on Object {
      // A failing speaker: the timings still end the utterance on time.
    }
  }

  void _onTurnComplete() {
    _turnsDone++;
    final u = _current;
    if (u != null && u.turn == _turnsDone) {
      u.complete = true;
      // No audio at all for this turn: let the phone voice say it.
      if (u.startedAt == null) _fallBack(u, _sessionLanguage ?? 'en');
    }
  }

  /// Moves the underline and the lips to the word being heard, and ends the
  /// utterance when all of its audio has played.
  void _follow(_Utterance u) {
    final start = u.startedAt;
    if (!identical(_current, u) || start == null) return;
    // A session that ended (connection lost) sends no more audio.
    if (_session?.status != LiveStatus.ready) u.complete = true;
    final elapsed = _clock().difference(start);
    final heard = Duration(microseconds: u.samples * 1000000 ~/ u.rate);
    if (u.complete && elapsed >= heard + const Duration(milliseconds: 150)) {
      unawaited(_finish(u));
      return;
    }
    // Estimated times are stretched to the real length once it is known.
    final scale = u.complete && u.estimated > Duration.zero
        ? heard.inMicroseconds / u.estimated.inMicroseconds
        : 1.0;
    var next = u.wordsSaid;
    while (next < u.words.length &&
        u.words[next].at.inMicroseconds * scale <= elapsed.inMicroseconds) {
      next++;
    }
    if (next > u.wordsSaid) {
      u.wordsSaid = next;
      final w = u.words[next - 1];
      u.onWord(w.start, w.end);
    }
  }

  Future<void> _finish(_Utterance u) async {
    if (!identical(_current, u)) return;
    _current = null;
    u.cancelTimers();
    await output.close();
    u.onDone();
  }

  @override
  Future<void> stop() async {
    final u = _current;
    if (u == null) return fallback.stop();
    _current = null;
    u.cancelTimers();
    await output.close();
    u.onDone();
  }

  /// Ends the live session (the page closed).
  Future<void> close() async {
    await stop();
    final session = _session;
    _session = null;
    if (session != null) {
      await session.close();
      session.dispose();
    }
  }
}

class _Utterance {
  _Utterance(this.text, this.onWord, this.onDone)
    : words = estimateWords(text) {
    final last = words.isEmpty ? null : words.last;
    estimated = last == null ? Duration.zero : last.at + last.length;
  }

  final String text;
  final void Function(int start, int end) onWord;
  final VoidCallback onDone;
  final List<TimedWord> words;
  late final Duration estimated;

  int turn = 0;
  int rate = 24000;
  int samples = 0;
  int wordsSaid = 0;
  bool complete = false;
  DateTime? startedAt;
  Future<void>? opened;
  Timer? noAudio;
  Timer? ticker;

  void cancelTimers() {
    noAudio?.cancel();
    ticker?.cancel();
  }
}
