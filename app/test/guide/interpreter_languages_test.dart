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

  group('the language Lina speaks', () {
    test("the trip's choice comes first", () {
      expect(guideSpeechTag(reply: 'sw', app: 'en', phone: 'kk-KZ'), 'sw');
    });
    test('a phone in a language the screens lack hears Lina in it', () {
      expect(guideSpeechTag(app: 'en', phone: 'kk-KZ'), 'kk');
      expect(guideSpeechTag(app: 'en', phone: 'sw-KE'), 'sw');
      expect(guideSpeechTag(app: 'ru', phone: 'uk-UA'), 'uk');
    });
    test('a language the screens have is left to the app language', () {
      expect(guideSpeechTag(app: 'ja', phone: 'ja-JP'), 'ja');
      expect(guideSpeechTag(app: 'zh-Hant', phone: 'zh-TW'), 'zh-Hant');
      expect(guideSpeechTag(app: 'pt-BR', phone: 'pt-PT'), 'pt-BR');
    });
    test('an app language the traveller picked is kept', () {
      expect(guideSpeechTag(app: 'de', chosen: 'de', phone: 'kk-KZ'), 'de');
    });
    test('a phone language Lina does not speak leaves the app language', () {
      expect(guideSpeechTag(app: 'en', phone: 'xx-YY'), 'en');
      expect(guideSpeechTag(app: 'en'), 'en');
      expect(guideSpeechTag(reply: '', app: 'en'), 'en');
    });
  });
}
