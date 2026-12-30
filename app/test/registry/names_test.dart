/// Found by the journey simulation (29-Dec-2026): travellers type their
/// destination in their own language or by its city, and see country names
/// in their language (Unicode CLDR in the registry).
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/trips/budget_screen.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

void main() {
  final r = diskRegistry;
  String? first(String q) => r.search(q).firstOrNull?.iso2;

  test('the destination is found in the traveller\'s own language', () {
    expect(first('রাশিয়া'), 'RU');
    expect(first('Japão'), 'JP');
    expect(first('Japón'), 'JP');
    expect(first('فرنسا'), 'FR');
    expect(first('थाईलैंड'), 'TH');
    expect(first('이탈리아'), 'IT');
    expect(first('Turki'), 'TR');
    expect(first('阿拉伯联合酋长国'), 'AE');
    // Everyday short forms CLDR lacks, from content/registry/name_aliases.json.
    expect(first('阿联酋'), 'AE');
    expect(first('韓國'), 'KR');
    expect(first('南韓'), 'KR');
    expect(first('Непал'), 'NP');
  });

  test('and by its city, in any script', () {
    expect(first('Tokyo'), 'JP');
    expect(first('Tóquio'), 'JP');
    expect(first('মস্কো'), 'RU');
    expect(first('Moscow'), 'RU');
    expect(first('باريس'), 'FR');
    expect(first('Istanbul'), 'TR');
    expect(first('迪拜'), 'AE');
    expect(first('Kathmandu'), 'NP');
    expect(first('Reykjavik'), 'IS');
    expect(first('UK'), 'GB');
    // Major destinations that are not time-zone cities.
    expect(first('Kyoto'), 'JP');
    expect(first('Bali'), 'ID');
    expect(first('Hanoi'), 'VN');
    expect(first('Mecca'), 'SA');
    // A city in one country is not also another's (zone.tab, not the
    // merged zone1970 list).
    expect(r.search('Bangkok').map((c) => c.iso2), ['TH']);
  });

  test('a country\'s own name comes before a city that contains the words', () {
    expect(first('India'), 'IN');
    expect(first('Japan'), 'JP');
  });

  test('names are shown in the interface language', () {
    final ru = r.country('RU')!;
    expect(ru.nameIn(const Locale('bn')), 'রাশিয়া');
    expect(ru.nameIn(const Locale('en')), 'Russia');
    expect(ru.nameIn(const Locale('sw')), 'Russia', reason: 'no Swahili UI');
    final kr = r.country('KR')!;
    expect(kr.nameIn(const Locale('zh')), '韩国');
    expect(
      kr.nameIn(
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      ),
      '南韓',
    );
    expect(kr.nameIn(const Locale('zh', 'TW')), '南韓');
  });

  test('the budget opens in the currency of the phone\'s country', () {
    String cur(String tag) => defaultBudgetCurrency(
      deviceLocale: tag,
      destination: 'JPY',
      registry: r,
    );
    expect(cur('es-PE'), 'PEN');
    expect(cur('en-NG'), 'NGN');
    expect(cur('sw-KE'), 'KES');
    expect(cur('bn-BD'), 'BDT');
    expect(cur('zh-Hant-TW'), 'TWD');
    expect(cur('ja'), 'JPY', reason: 'no region: the destination');
  });

  test('a trip always has someone on it', () async {
    await freshSettings();
    final book = await TripBook.load();
    final t = await book.createTrip(
      title: 'Moscow',
      destination: 'RU',
      travelerIds: const [],
    );
    expect(t.travelerIds, [book.self!.id]);
    expect(
      () => book.updateTrip(t.copyWith(travelerIds: const [])),
      throwsArgumentError,
    );
  });

  test(
    'Lina names the traveller "self" on a first trip with companions',
    () async {
      await freshSettings();
      final book = await TripBook.load();
      final wife = await book.addTraveler(name: 'Ayesha');
      final t = await book.createTrip(
        title: 'Moscow',
        destination: 'RU',
        travelerIds: book.resolveTravelers(['self', wife.id]),
      );
      expect(t.travelerIds, [book.self!.id, wife.id]);
    },
  );
}
