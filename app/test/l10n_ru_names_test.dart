// GLB-02: Lina's name can be changed by the traveller, so Russian cannot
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
        r'([\p{L}]+)\s+\{name\}',
        unicode: true,
      ).allMatches(value)) {
        if (needsCase.contains(m.group(1)!.toLowerCase())) {
          found.add('$key: $value');
        }
      }
    }
    expect(found, isEmpty);
  });
}
