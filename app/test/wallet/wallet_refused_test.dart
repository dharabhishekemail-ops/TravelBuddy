/// ACC-03: a phone that refuses the camera or the photos still lets the
/// traveller keep a ticket: the editor says which was refused, offers the
/// other way and the phone's settings.
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/screens/privacy_screen.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';

import '../helpers.dart';
import 'wallet_test.dart' show MemoryPhotos;

void main() {
  Future<WalletBook> show(
    WidgetTester tester, {
    required Future<String?> Function(ImageSource) picker,
    String locale = 'en',
    double width = 400,
    double scale = 1,
  }) async {
    SharedPreferences.setMockInitialValues({
      'welcome.seen': true,
      'settings.locale': locale,
    });
    final book = await WalletBook.load(photos: MemoryPhotos());
    phoneSurface(tester, width: width, height: 860);
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await currentSettings(),
        book: await currentBook(),
        medication: await currentMedication(),
        wallet: book,
        home: WalletEditorScreen(picker: picker),
      ),
    );
    await tester.pumpAndSettle();
    return book;
  }

  Future<String?> refuse(ImageSource source) async => throw PlatformException(
    code: source == ImageSource.camera
        ? 'camera_access_denied'
        : 'photo_access_denied',
  );

  testWidgets('camera refused: told so, Open settings, then a chosen photo '
      'is kept and the message goes', (tester) async {
    var opened = false;
    final before = openPhoneSettings;
    addTearDown(() => openPhoneSettings = before);
    openPhoneSettings = () async => opened = true;
    final book = await show(
      tester,
      picker: (source) async => source == ImageSource.camera
          ? await refuse(source)
          : '/tmp/picked.jpg',
    );
    await tester.tap(find.byKey(const Key('wallet-photo-take')));
    await tester.pumpAndSettle();
    expect(
      find.text(
        "The camera is off for TravelBuddy. Choose a photo instead, or allow "
        "the camera in the phone's settings.",
      ),
      findsOneWidget,
    );
    await scrollAndTap(tester, const Key('wallet-open-settings'));
    await tester.pumpAndSettle();
    expect(opened, isTrue);
    await scrollAndTap(tester, const Key('wallet-photo-choose'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('wallet-error')), findsNothing);
    expect(find.byKey(const Key('wallet-open-settings')), findsNothing);
    await tester.enterText(find.byKey(const Key('wallet-title')), 'Louvre');
    await scrollAndTap(tester, const Key('wallet-save'));
    await tester.pumpAndSettle();
    expect(book.items.single.photo, isNotNull);
  });

  testWidgets('photos refused: told so, with the camera as the other way', (
    tester,
  ) async {
    await show(tester, picker: refuse);
    await scrollAndTap(tester, const Key('wallet-photo-choose'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'TravelBuddy may not see your photos. Take a photo instead, or allow '
        "photos in the phone's settings.",
      ),
      findsOneWidget,
    );
    expect(
      find.byKey(const Key('wallet-open-settings'), skipOffstage: false),
      findsOneWidget,
    );
    expect(
      find.byKey(const Key('wallet-photo-take'), skipOffstage: false),
      findsOneWidget,
    );
  });

  testWidgets('another picker failure is the plain message, no settings', (
    tester,
  ) async {
    await show(
      tester,
      picker: (_) async => throw PlatformException(code: 'invalid_image'),
    );
    await scrollAndTap(tester, const Key('wallet-photo-choose'));
    await tester.pumpAndSettle();
    expect(find.text('Could not save. Please try again.'), findsOneWidget);
    expect(find.byKey(const Key('wallet-open-settings')), findsNothing);
  });

  for (final (locale, width, scale) in [
    ('ar', 320.0, 2.0),
    ('bn', 320.0, 2.0),
  ]) {
    testWidgets('the message and button fit a $width pt phone at '
        '${scale * 100} % text in $locale', (tester) async {
      await show(
        tester,
        picker: refuse,
        locale: locale,
        width: width,
        scale: scale,
      );
      await scrollAndTap(tester, const Key('wallet-photo-take'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(const Key('wallet-open-settings')),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
