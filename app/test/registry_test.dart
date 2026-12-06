import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/registry/coverage_screen.dart';
import 'package:travelbuddy/registry/registry.dart';

/// Reads the bundled registry straight from disk so the test does not depend on
/// the asset bundle wiring; `pubspec.yaml` lists the same file as an asset.
Registry loadRegistryFromDisk() {
  final file = File('assets/registry/registry.json');
  return Registry.fromJson(
    jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
  );
}

void main() {
  final reg = loadRegistryFromDisk();

  test('registry covers every country and territory (GLB-01)', () {
    expect(reg.schemaVersion, 1);
    expect(reg.countries.length, greaterThanOrEqualTo(249));
    expect(
      reg.countries.map((c) => c.iso2).toSet().length,
      reg.countries.length,
    );
    expect(reg.languages.length, greaterThan(150));
  });

  test('Japan record is complete and honest about its status', () {
    final jp = reg.country('JP')!;
    expect(jp.m49, 392);
    expect(jp.callingCode, '+81');
    expect(jp.timezones, ['Asia/Tokyo']);
    expect(jp.currencies.single.code, 'JPY');
    expect(jp.emergency.police, '110');
    expect(jp.emergency.ambulance, '119');
    expect(jp.emergency.fire, '119');
    expect(jp.emergency.status, 'sourced-unreviewed');
    expect(jp.layer, CoverageLayer.available);
    expect(jp.appleAppStore, isTrue);
    expect(jp.transitGoogleRoutes, 'yes');
  });

  test('India uses a single all-services number', () {
    final india = reg.country('IN')!;
    expect(india.emergency.general, '112');
    expect(india.languages, containsAll(['en', 'hi']));
  });

  test('unknown stays unknown: no number is invented (DAT-02, SAF-01)', () {
    final uninhabited = reg.country('BV')!;
    expect(uninhabited.emergency.isKnown, isFalse);
    expect(uninhabited.emergency.police, isNull);
  });

  test('language capabilities carry direction, script and status (GLB-03)', () {
    final bn = reg.language('bn')!;
    expect(bn.script, 'Beng');
    expect(bn.ocrOnDevice, isFalse);
    expect(bn.capabilityStatus, 'compiled-unverified');
    final ar = reg.language('ar')!;
    expect(ar.isRtl, isTrue);
    final ja = reg.language('ja')!;
    expect(ja.ocrOnDevice, isTrue);
    for (final c in reg.countries) {
      for (final t in c.languages) {
        expect(
          reg.language(t),
          isNotNull,
          reason: '${c.iso2} lists language $t',
        );
      }
    }
  });

  test('search finds by name, code and native name', () {
    expect(reg.search('japan').single.iso2, 'JP');
    expect(reg.search('jp').single.iso2, 'JP');
    expect(reg.search('日本').map((c) => c.iso2), contains('JP'));
    expect(reg.search(''), hasLength(reg.countries.length));
  });

  testWidgets('coverage screen lists destinations and opens a card', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: CoverageScreen(registryLoader: () async => reg)),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('countries and territories'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('coverage-search')), 'Japan');
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, 'Japan'), findsOneWidget);
    await tester.tap(find.widgetWithText(ListTile, 'Japan'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('coverage-layer')), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const Key('emergency-status')),
      200,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('110'), findsOneWidget);
    expect(find.byKey(const Key('emergency-status')), findsOneWidget);
  });

  testWidgets('coverage card says unknown when the registry does not know', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: CoverageCard(country: reg.country('BV')!, registry: reg),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('emergency-unknown')), findsOneWidget);
  });
}
