/// Typing, then choosing dates: closing the picker leaves the keyboard down
/// (it came back up over the dates just chosen, on every phone).
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart' show ByteData, FontLoader;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/trips/trip_editor.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';

import '../helpers.dart';
import 'rollback_test.dart' show NoPhotos;

Future<void> typeThenPick(
  WidgetTester t,
  Widget page,
  Key field,
  Key dates,
) async {
  phoneSurface(t);
  SharedPreferences.setMockInitialValues({});
  await t.pumpWidget(
    TravelBuddyApp(
      settings: await freshSettings(),
      book: await currentBook(),
      medication: await currentMedication(),
      wallet: await WalletBook.load(photos: NoPhotos()),
    ),
  );
  await t.pumpAndSettle();
  final nav = t.state<NavigatorState>(find.byType(Navigator).first);
  unawaited(nav.push(MaterialPageRoute<void>(builder: (_) => page)));
  await t.pumpAndSettle();
  await t.tap(find.byKey(field));
  await t.enterText(find.byKey(field), 'Kyoto');
  await t.pumpAndSettle();
  expect(t.testTextInput.isVisible, isTrue);
  await t.ensureVisible(find.byKey(dates));
  await t.pumpAndSettle();
  await t.tap(find.byKey(dates));
  await t.pumpAndSettle();
  nav.pop();
  await t.pumpAndSettle();
  expect(t.testTextInput.isVisible, isFalse, reason: 'the keyboard came back');
  expect(
    FocusManager.instance.primaryFocus?.context?.widget,
    isNot(isA<EditableText>()),
  );
  expect(
    t.widget<TextField>(find.byKey(field)).controller!.text,
    'Kyoto',
    reason: 'what was typed stays',
  );
}

/// The app's fonts, so the pickers are laid out as on a phone (the test
/// font draws every letter as a full square).
Future<void> loadAppFonts() async {
  for (final (family, file) in [
    ('Inter', 'assets/fonts/Inter-Variable.ttf'),
    ('Roboto', 'assets/fonts/Inter-Variable.ttf'),
    ('Fraunces', 'assets/fonts/Fraunces-Variable.ttf'),
  ]) {
    final loader = FontLoader(family)
      ..addFont(
        Future.value(ByteData.view(File(file).readAsBytesSync().buffer)),
      );
    await loader.load();
  }
}

void main() {
  setUpAll(loadAppFonts);
  setUp(useDiskRegistry);

  testWidgets('trip editor: the place, then the dates', (t) async {
    await typeThenPick(
      t,
      const TripEditorScreen(),
      const Key('trip-place'),
      const Key('trip-choose-dates'),
    );
  });

  testWidgets('wallet: the title, then the dates', (t) async {
    await typeThenPick(
      t,
      const WalletEditorScreen(),
      const Key('wallet-title'),
      const Key('wallet-choose-dates'),
    );
  });
}
