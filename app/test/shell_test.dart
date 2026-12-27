import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/settings/app_settings.dart';

import 'helpers.dart';

void main() {
  setUp(useDiskRegistry);

  testWidgets('shell shows its tabs and the AI disclosure (CON-01)', (
    tester,
  ) async {
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await freshSettings(),
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    // Wallet is not in the app until it is finished (App Store 2.1): More
    // takes its place in the tab bar, so no tab opens a placeholder.
    for (final k in ['companion', 'trip', 'help', 'more']) {
      expect(find.byKey(Key('tab-$k')), findsOneWidget);
    }
    expect(find.byKey(const Key('tab-wallet')), findsNothing);
    expect(find.byKey(const Key('tab-guide')), findsOneWidget);
    expect(find.byKey(const Key('ai-disclosure')), findsOneWidget);
    expect(
      find.text('Your guide is an AI companion, not a person.'),
      findsOneWidget,
    );
  });

  testWidgets('help reaches emergency numbers in two taps, no pass (SAF-01)', (
    tester,
  ) async {
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await freshSettings(),
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-help')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('help-emergency-numbers')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('coverage-search')), 'Japan');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Japan'));
    await tester.pumpAndSettle();
    expect(find.text('110'), findsOneWidget);
    expect(find.text('Call 110'), findsOneWidget);
  });

  testWidgets('interface language changes and persists (ACC-02, GLB-02)', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-more')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('more-settings')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('translation-notice')), findsNothing);
    await tester.tap(find.byKey(const Key('settings-language')));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('language-ja')),
      200,
      scrollable: find.descendant(
        of: find.byType(SimpleDialog),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(find.byKey(const Key('language-ja')));
    await tester.pumpAndSettle();
    expect(find.text('設定'), findsWidgets);
    expect(find.byKey(const Key('translation-notice')), findsOneWidget);
    expect(settings.localeTag, 'ja');
    final reloaded = await AppSettings.load();
    expect(reloaded.localeTag, 'ja');
  });

  testWidgets('text size and reduce motion reach the whole app (PRV-04)', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    await settings.setTextScale(1.6);
    await settings.setReduceMotion(true);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    final context = tester.element(find.byKey(const Key('ai-disclosure')));
    expect(MediaQuery.textScalerOf(context).scale(10), closeTo(16, 0.01));
    expect(MediaQuery.disableAnimationsOf(context), isTrue);
  });

  test(
    'settings ignore an unknown stored language and clamp text size',
    () async {
      final s = await freshSettings({
        'settings.locale': 'xx',
        'settings.textScale': 9.0,
      });
      expect(s.localeTag, isNull);
      expect(s.textScale, AppSettings.maxTextScale);
      expect(() => s.setLocaleTag('xx'), throwsArgumentError);
    },
  );

  test(
    'Chinese resolves to traditional characters in Taiwan and Hong Kong',
    () {
      const supported = [Locale('en'), Locale('zh')];
      expect(
        resolveUiLocale(const Locale('zh', 'TW'), supported).scriptCode,
        'Hant',
      );
      expect(
        resolveUiLocale(const Locale('zh', 'HK'), supported).scriptCode,
        'Hant',
      );
      expect(
        resolveUiLocale(const Locale('zh', 'CN'), supported).scriptCode,
        isNull,
      );
      expect(
        resolveUiLocale(const Locale('sw'), supported),
        const Locale('en'),
      );
    },
  );
}
