import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/guide/interpreter_languages.dart';

void main() {
  test('travellers from Kazakhstan, Kenya, Nepal and Iceland find their '
      'language (Google lists them for Gemini Live)', () {
    expect(interpreterLanguageOf('kk-KZ'), 'kk');
    expect(interpreterLanguageOf('sw-KE'), 'sw');
    expect(interpreterLanguageOf('ne-NP'), 'ne');
    expect(interpreterLanguageOf('is-IS'), 'is');
    expect(interpreterLanguageOf('fil-PH'), 'fil');
  });

  test("retired codes older phones report still find the language", () {
    expect(interpreterLanguageOf('iw-IL'), 'he');
    expect(interpreterLanguageOf('in_ID'), 'id');
    expect(interpreterLanguageOf('tl-PH'), 'fil');
    expect(interpreterLanguageOf('no-NO'), 'nb');
    expect(interpreterLanguageOf('nn'), 'nb');
    expect(interpreterLanguageOf('nb-NO'), 'nb');
  });

  test('a language not offered, or no language, is null, never a guess', () {
    expect(interpreterLanguageOf('xx-YY'), isNull);
    expect(interpreterLanguageOf(null), isNull);
    expect(interpreterLanguageOf(''), isNull);
  });

  test('every language is named in its own words, once, in code order', () {
    final codes = interpreterLanguages.keys.toList();
    expect(codes, [...codes]..sort());
    expect(interpreterLanguages.values.toSet().length, codes.length);
    for (final MapEntry(:key, :value) in interpreterLanguages.entries) {
      expect(value.trim(), isNotEmpty, reason: key);
      expect(RegExp(r'^[a-z]{2,3}$').hasMatch(key), isTrue, reason: key);
    }
    expect(codes.length, greaterThanOrEqualTo(80));
  });
}
