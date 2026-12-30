/// Every currency can be chosen, the traveller's own first, found by code or
/// by country in the app's language (BDD workflow, 30-Dec-2026).
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/widgets/currency_field.dart';

import '../helpers.dart';

void main() {
  setUp(useDiskRegistry);

  Future<List<String>> picked(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    String? search,
    String? choose,
  }) async {
    final chosen = <String>[];
    var value = 'INR';
    await tester.pumpWidget(
      localized(
        StatefulBuilder(
          builder: (context, set) => Scaffold(
            body: CurrencyField(
              key: const Key('field'),
              value: value,
              label: 'Currency',
              preferred: const ['PEN', 'JPY'],
              onChanged: (c) => set(() {
                value = c;
                chosen.add(c);
              }),
            ),
          ),
        ),
        locale: locale,
      ),
    );
    await tester.tap(find.byKey(const Key('field')));
    await tester.pumpAndSettle();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pumpAndSettle();
    if (search != null) {
      await tester.enterText(find.byKey(const Key('currency-search')), search);
      await tester.pumpAndSettle();
    }
    if (choose != null) {
      await tester.tap(find.byKey(Key('currency-$choose')));
      await tester.pumpAndSettle();
    }
    return chosen;
  }

  testWidgets('the current and preferred currencies come first', (
    tester,
  ) async {
    await picked(tester);
    final keys = tester
        .widgetList<ListTile>(find.byType(ListTile))
        .map((t) => (t.key! as ValueKey<String>).value)
        .take(3)
        .toList();
    expect(keys, ['currency-INR', 'currency-PEN', 'currency-JPY']);
  });

  testWidgets('any currency of the registry, by code', (tester) async {
    expect(await picked(tester, search: 'kes', choose: 'KES'), ['KES']);
    expect(find.text('KES  Ksh'), findsOneWidget);
  });

  testWidgets('found by the country, in the app\'s language', (tester) async {
    final got = await picked(
      tester,
      locale: const Locale('bn'),
      search: 'রাশিয়া',
      choose: 'RUB',
    );
    expect(got, ['RUB']);
  });

  testWidgets('choosing the same currency changes nothing', (tester) async {
    expect(await picked(tester, choose: 'INR'), isEmpty);
  });
}
