/// Mouth shapes for the guide's speech (WP-28, docs/research/AVATAR_ON_DEVICE.md).
///
/// The guide's face shows one of these while it speaks.  The phone's speech
/// engine reports which word it is saying; [visemesForWord] turns that word into
/// a short run of shapes and [VisemeTimeline] spreads them over the time the
/// word takes.  Realistic portrait frames (one per shape) replace the drawn
/// placeholder later without changing this timing code.
enum Viseme {
  /// Lips together at rest.
  rest,

  /// Jaw open: "a".
  open,

  /// Lips spread: "e", "i".
  wide,

  /// Lips rounded: "o", "u", "w".
  round,

  /// Lips pressed: "m", "b", "p".
  closed,

  /// Lower lip to teeth: "f", "v".
  teeth,
}

const _hiraganaVowels = {
  Viseme.open: 'あかさたなはまやらわがざだばぱぁゃゎ',
  Viseme.wide: 'いきしちにひみりぎじぢびぴぃえけせてねへめれげぜでべぺぇ',
  Viseme.round: 'うくすつぬふむゆるぐずづぶぷぅゅゔおこそとのほもよろをごぞどぼぽぉょ',
  Viseme.closed: 'んっ',
};

// Latin vowels with their accents, as written in the shipped languages
// (Vietnamese, Turkish, the European languages); other Latin letters are
// consonants and do not move the lips on their own.
const _open = 'aáàâäãåăạảấầẩẫậắằẳẵặ';
const _wide = 'eiéíèêëìîïyýỳỷỹỵıẹẻẽếềểễệịỉĩ';
const _round = 'ouwóòôõöúùûüøơưọỏốồổỗộớờởỡợụủũứừửữự';
final _latin = RegExp(r'[a-z\u00C0-\u024F\u1E00-\u1EFF]');

final Map<int, Viseme> _kana = () {
  final map = <int, Viseme>{};
  _hiraganaVowels.forEach((v, chars) {
    for (final c in chars.runes) {
      map[c] = v;
      map[c + 0x60] = v; // the katakana of the same sound
    }
  });
  return map;
}();

/// The shapes for one spoken [word].  Latin letters and Japanese kana follow
/// their sounds; other scripts alternate open and spread, which reads as
/// speech without claiming a phonetic match.  Never empty for a word with
/// letters.
List<Viseme> visemesForWord(String word) {
  final out = <Viseme>[];
  var other = 0;
  for (final r in word.toLowerCase().runes) {
    final c = String.fromCharCode(r);
    // A long-vowel mark holds the shape before it; a combining mark (an
    // accent written separately, a vowel sign) belongs to its letter.
    if (c == 'ー' || RegExp(r'^\p{M}$', unicode: true).hasMatch(c)) continue;
    Viseme? v;
    if (_open.contains(c)) {
      v = Viseme.open;
    } else if (_wide.contains(c)) {
      v = Viseme.wide;
    } else if (_round.contains(c)) {
      v = Viseme.round;
    } else if ('mbp'.contains(c)) {
      v = Viseme.closed;
    } else if ('fv'.contains(c)) {
      v = Viseme.teeth;
    } else if (_kana.containsKey(r)) {
      v = _kana[r];
    } else if (RegExp(r'^\p{L}$', unicode: true).hasMatch(c) &&
        !_latin.hasMatch(c)) {
      v = (other++).isEven ? Viseme.open : Viseme.wide;
    }
    if (v != null && (out.isEmpty || out.last != v)) out.add(v);
  }
  // A word of consonants only ("st", "Hm") still moves the mouth.
  if (out.isEmpty && RegExp(r'[\p{L}]', unicode: true).hasMatch(word)) {
    out.add(Viseme.open);
  }
  return out;
}

/// About how long [word] takes to say at the speech rate the guide uses (the
/// phone's voice at rate 0.5, an ordinary speaking pace): roughly 70 ms per
/// letter, never shorter than a short syllable or longer than a long word.
Duration spokenLength(String word) {
  final letters = RegExp(r'\p{L}', unicode: true).allMatches(word).length;
  final ms = (letters * 70).clamp(180, 900);
  return Duration(milliseconds: ms);
}

/// The shape to show at a moment while a word is spoken.
class VisemeTimeline {
  List<Viseme> _shapes = const [];
  DateTime? _wordStart;
  Duration _length = Duration.zero;

  /// The speech engine started saying [word] at [at].  Its shapes are spread
  /// over the time the word takes ([length], or an estimate from its letters),
  /// so the lips move for the whole word instead of closing after the first
  /// shapes while the voice is still speaking.
  void startWord(String word, DateTime at, {Duration? length}) {
    _shapes = visemesForWord(word);
    _wordStart = at;
    _length = length ?? spokenLength(word);
  }

  /// Speech stopped or finished: back to rest.
  void stop() {
    _shapes = const [];
    _wordStart = null;
  }

  /// The shape at [now]: the word's shapes in turn across its length, then
  /// rest until the next word starts.
  Viseme at(DateTime now) {
    final start = _wordStart;
    if (start == null || _shapes.isEmpty) return Viseme.rest;
    final elapsed = now.difference(start);
    if (elapsed.isNegative || elapsed >= _length) return Viseme.rest;
    final i = elapsed.inMicroseconds * _shapes.length ~/ _length.inMicroseconds;
    return _shapes[i.clamp(0, _shapes.length - 1)];
  }
}

/// One word of a text, where it is and when it is expected to be heard.
typedef TimedWord = ({int start, int end, Duration at, Duration length});

/// When each word of [text] is expected to be heard, for phones whose voice
/// does not report word timings: each word's [spokenLength], a short gap
/// between words and a longer pause after a comma or full stop.
List<TimedWord> estimateWords(String text) {
  final out = <TimedWord>[];
  var t = Duration.zero;
  for (final m in RegExp(r'\S+').allMatches(text)) {
    final word = m.group(0)!;
    final length = spokenLength(word);
    out.add((start: m.start, end: m.end, at: t, length: length));
    t += length + const Duration(milliseconds: 60);
    if (RegExp(r'[,;:]$').hasMatch(word)) {
      t += const Duration(milliseconds: 150);
    }
    if (RegExp(r'[.!?。！？]$').hasMatch(word)) {
      t += const Duration(milliseconds: 300);
    }
  }
  return out;
}
