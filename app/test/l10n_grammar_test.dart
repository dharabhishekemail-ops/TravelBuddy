// GLB-02: Lina's name can be changed by the traveller, so Russian cannot
// (nor Turkish, whose suffixes follow the name's vowels)
// decline it ("с Линой", "Заметка Лины").  Every Russian string keeps the name
// in the nominative: it never follows a preposition or a word that would
// need another case (found in the 200 % audit: "Поговорить с Лина").
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Russian never puts a name where it would have to be declined', () {
    final ru = jsonDecode(
      File('lib/l10n/app_ru.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    const needsCase = {
      'с',
      'со',
      'у',
      'к',
      'ко',
      'о',
      'об',
      'от',
      'без',
      'до',
      'из',
      'по',
      'при',
      'про',
      'для',
      'напишите',
      'написать',
      'покажите',
      'показать',
      'попросить',
      'попросите',
      'заметка',
      'видеолицо',
      'голосом',
      'голос',
      'карточку',
      'лицо',
    };
    final found = <String>[];
    for (final MapEntry(:key, :value) in ru.entries) {
      if (key.startsWith('@') || value is! String) continue;
      for (final m in RegExp(
        // The guide's name and a check-in contact's name (SOL-01), both typed
        // by the traveller.
        r'([\p{L}]+)\s+\{(?:name|contact)\}',
        unicode: true,
      ).allMatches(value)) {
        if (needsCase.contains(m.group(1)!.toLowerCase())) {
          found.add('$key: $value');
        }
      }
    }
    expect(found, isEmpty);
  });

  test('Turkish never adds a suffix to a name (Lina\'ya but Ali\'ye)', () {
    final tr = jsonDecode(
      File('lib/l10n/app_tr.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final found = [
      for (final MapEntry(:key, :value) in tr.entries)
        if (!key.startsWith('@') &&
            value is String &&
            RegExp(r"\{(?:name|contact)\}['\u2019]").hasMatch(value))
          '$key: $value',
    ];
    expect(found, isEmpty);
  });

  test('German says du throughout, never the formal Sie to the traveller', () {
    final de = jsonDecode(
      File('lib/l10n/app_de.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    // "Geben Sie", "versuchen Sie", "Ihnen", "Ihres Telefons"; "Sie öffnen
    // sich" (they open) and "Ihr Name" (her name) are not addressing anyone.
    final formal = RegExp(
      r'\b\p{L}+en Sie\b|\bIhnen\b|\bIhre?s? (Telefons?|Reisen)\b',
      unicode: true,
    );
    final found = [
      for (final MapEntry(:key, :value) in de.entries)
        if (!key.startsWith('@') && value is String && formal.hasMatch(value))
          '$key: $value',
    ];
    expect(found, isEmpty);
  });
}
