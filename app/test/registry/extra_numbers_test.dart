/// A country's other numbers, read from the source notes (GLB-02, SAF-01).
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/l10n/app_localizations.dart';
import 'package:travelbuddy/registry/dial.dart';
import 'package:travelbuddy/registry/extra_numbers.dart';
import 'package:travelbuddy/registry/extra_numbers_view.dart';

import '../helpers.dart';

void main() {
  test('each service the notes name often is recognised; specific before '
      'general; words in brackets explain', () {
    final cases = {
      'Mobile phones': ExtraService.mobile,
      'From mobile phones': ExtraService.mobile,
      'Tourist police': ExtraService.tourist,
      'Travel Hotline': ExtraService.tourist,
      'Deaf FAX/SMS': ExtraService.deaf,
      'Traffic police': ExtraService.traffic,
      'Federal highway police': ExtraService.traffic,
      'Non-emergency police': ExtraService.nonEmergency,
      'Municipal police': ExtraService.municipal,
      'Coast guard': ExtraService.coastGuard,
      'Emergency at sea': ExtraService.sea,
      'Maritime rescue': ExtraService.sea,
      'Mountain rescue': ExtraService.mountain,
      'Search & rescue': ExtraService.searchRescue,
      'Rescue': ExtraService.searchRescue,
      'Civil defense': ExtraService.civil,
      'Natural disasters': ExtraService.civil,
      'Gas leaks': ExtraService.gas,
      'Gas leakage': ExtraService.gas,
      'Electricity failure': ExtraService.electricity,
      'Power outages': ExtraService.electricity,
      'Water emergency': ExtraService.water,
      'Poison control': ExtraService.poison,
      'Road help': ExtraService.road,
      'Hotline for beaten children': ExtraService.children,
      'Child abuse (Bantay Bata)': ExtraService.children,
      'Crisis hotline': ExtraService.crisis,
      'Domestic violence': ExtraService.violence,
      'Doctors': ExtraService.doctor,
      'Health call centre': ExtraService.doctor,
      'Forest fire': ExtraService.forest,
      'General emergencies': ExtraService.general,
      'Livesaving services': ExtraService.general,
      'National police': ExtraService.police,
      'Gendarmerie': ExtraService.police,
      'Ambulance (SAMU)': ExtraService.ambulance,
      'Bomberos (Fire)': ExtraService.fire,
    };
    for (final MapEntry(:key, :value) in cases.entries) {
      expect(serviceOf(key), value, reason: key);
    }
    expect(serviceOf('Reporting spies'), isNull);
    expect(serviceOf('Non-emergency number for the fire department'), isNull);
  });

  test('numbers are read whole; prose and cut notes stay as the source '
      'wrote them', () {
    final jp = extraNumbers(
      'Coast guard – 118; Information about emergencies – #7119 free call; '
      'Roadside assistance – #8139 …',
    );
    expect(jp.numbers.map((n) => (n.service, n.shown, n.dial)), [
      (ExtraService.coastGuard, '118', '118'),
      // "free call" after the number is read past; the number is the same.
      (ExtraService.advice, '#7119', '#7119'),
      (ExtraService.road, '#8139', '#8139'),
    ]);
    // Nothing left in English; the source's cut is kept, not hidden.
    expect(jp.rest, isNull);
    expect(jp.cut, isTrue);

    final vn = extraNumbers('111 – Child abuse, 112 – Livesaving services');
    expect(vn.numbers.map((n) => (n.service, n.dial)), [
      (ExtraService.children, '111'),
      (ExtraService.general, '112'),
    ]);
    expect(vn.rest, isNull);

    final at = extraNumbers('Non-emergency police – 059 133.');
    expect(at.numbers.single.shown, '059 133');
    expect(at.numbers.single.dial, '059133');

    expect(extraNumbers(null).numbers, isEmpty);
    expect(extraNumbers(null).rest, isNull);
    expect(extraNumbers(null).cut, isFalse);
    expect(extraNumbers('  ').numbers, isEmpty);
    expect(extraNumbers('Only prose here …').rest, 'Only prose here …');
    expect(extraNumbers('Only prose here …').cut, isTrue);
    expect(extraNumbers('Coast guard – 118 …').rest, isNull);
    expect(extraNumbers('Coast guard – 118 …').cut, isTrue);
    expect(extraNumbers('Coast guard – 118').cut, isFalse);
    final paid = extraNumbers('Information about emergencies – #9110 pay call')
        .numbers
        .single;
    expect((paid.dial, paid.free), ('#9110', false));
    expect(jp.numbers[1].free, isTrue, reason: '#7119 free call');
    expect(jp.numbers[0].free, isNull, reason: 'the source does not say');
    final kr = extraNumbers('Reporting spies – 113');
    expect(kr.numbers.single.service, isNull);
    expect(kr.numbers.single.label, 'Reporting spies');
  });

  test('every note in the registry reads without error; every number '
      'dials only digits and # * +; most are named', () {
    final reg = jsonDecode(
      File('assets/registry/registry.json').readAsStringSync(),
    ) as Map;
    final countries = reg['countries'];
    var numbers = 0, named = 0;
    for (final c in countries is Map ? countries.values : countries as List) {
      final notes = (c['emergency'] as Map?)?['notes'] as String?;
      final x = extraNumbers(notes);
      for (final n in x.numbers) {
        numbers++;
        if (n.service != null) named++;
        expect(
          n.dial,
          matches(RegExp(r'^[0-9+#*]{2,}$')),
          reason: '${c['iso2']} ${n.label}',
        );
        expect(
          notes,
          contains(n.shown),
          reason: 'never a number the source does not give',
        );
      }
    }
    expect(numbers, greaterThan(250));
    expect(named / numbers, greaterThan(0.85));
  });

  testWidgets('every service has its own name in every language', (
    tester,
  ) async {
    for (final locale in AppLocalizations.supportedLocales) {
      final l = await AppLocalizations.delegate.load(locale);
      final names = {
        for (final s in ExtraService.values)
          extraLabel(l, (
            service: s,
            label: 'x',
            shown: '1',
            dial: '1',
            free: null,
          )),
      };
      expect(names.length, ExtraService.values.length, reason: '$locale');
    }
  });

  testWidgets('the rows call their number; the rest is marked as English and '
      'read left to right', (tester) async {
    final called = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ExtraNumbersView(
            notes: 'Coast guard – 996; Non-emergency police – 901; Water handled by the city',
            onCall: (dial, shown) => called.add(dial),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('خفر السواحل'), findsOne);
    expect(find.text('الشرطة، لغير الطوارئ'), findsOne);
    await tester.tap(find.byKey(const Key('help-extra-1')));
    expect(called, ['901']);
    final rest = tester.widget<Text>(find.byKey(const Key('help-extra-rest')));
    expect(rest.data, 'Water handled by the city');
    expect(rest.textDirection, TextDirection.ltr);
    expect(find.text('المزيد من المصدر، بالإنجليزية'), findsOne);
  });

  test('an iPhone dials # and * numbers only from the keypad', () {
    expect(dialsFromApp('118', TargetPlatform.iOS), isTrue);
    expect(dialsFromApp('#7119', TargetPlatform.iOS), isFalse);
    expect(dialsFromApp('*111', TargetPlatform.iOS), isFalse);
    expect(dialsFromApp('#7119', TargetPlatform.android), isTrue);
  });

  for (final (name, width, scale, stacked) in [
    ('a phone at normal text: name and number side by side', 402.0, 1.0, false),
    (
      'a small phone at 200 % text: the number under the name',
      320.0,
      2.0,
      true,
    ),
  ]) {
    testWidgets(name, (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 900);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(
        localized(
          Scaffold(
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ExtraNumbersView(
                  notes: 'Information about emergencies – #7119 free call',
                  onCall: (_, _) async {},
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        find.byKey(const Key('help-extra-stacked')),
        stacked ? findsOne : findsNothing,
      );
      // No word of the name is split across lines.
      final label = tester.getSize(find.text('Emergency advice line'));
      expect(label.width, greaterThan(width / 3));
    });
  }
}
