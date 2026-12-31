import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';
import 'package:travelbuddy/widgets/tb_notice.dart';

import '../helpers.dart';
import '../widgets/tb_notice_test.dart' show expectNothingCut;
import 'wallet_test.dart' show MemoryPhotos;

/// The ticket editor's layout (UXQ-01, WAL-01): one photo card with the two
/// ways to add a photo, a refusal told in a notice right under it, then the
/// details, the dates, the notes and Save, at every phone and text size.
void main() {
  Future<WalletBook> show(
    WidgetTester tester, {
    double width = 320,
    double height = 2400,
    double scale = 2,
    Future<String?> Function(ImageSource)? picker,
  }) async {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    final book = await WalletBook.load(photos: MemoryPhotos());
    phoneSurface(tester, width: width, height: height);
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await currentSettings(),
        book: await currentBook(),
        medication: await currentMedication(),
        wallet: book,
        home: WalletEditorScreen(
          picker: picker ?? (_) async => '/tmp/picked.jpg',
        ),
      ),
    );
    await tester.pumpAndSettle();
    return book;
  }

  Rect at(WidgetTester tester, String key) =>
      tester.getRect(find.byKey(Key(key)));

  testWidgets('320 pt phone at 200 % text: the photo buttons stack at full '
      'width and nothing on the page is cut', (tester) async {
    await show(tester);
    expect(tester.takeException(), isNull);
    final take = at(tester, 'wallet-photo-take');
    final choose = at(tester, 'wallet-photo-choose');
    expect(choose.top, greaterThan(take.bottom));
    expect(choose.width, take.width);
    expect(take.height, greaterThanOrEqualTo(52));
    expect(find.text('Add a photo of it'), findsOneWidget);
    expectNothingCut(tester, find.byType(Scaffold));
    // The heading is larger than the line under it, and its lines come out
    // even: no word left alone on the last line.
    final title = tester.renderObject<RenderParagraph>(
      find.text('Add a photo of it'),
    );
    final note = tester.renderObject<RenderParagraph>(
      find.descendant(
        of: find.byKey(const Key('wallet-privacy')),
        matching: find.byType(RichText),
      ),
    );
    expect(
      title.text.style!.fontSize! * 1.0,
      greaterThan(note.text.style!.fontSize!),
    );
    final painter = TextPainter(
      text: title.text,
      textScaler: title.textScaler,
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: title.size.width);
    final lines = painter.computeLineMetrics();
    painter.dispose();
    expect(lines.length, greaterThan(1));
    expect(lines.last.width, greaterThan(lines.first.width * 0.5));
    // Both labels drawn at one size, so the buttons read as a pair.
    double labelSize(String text) => tester
        .renderObject<RenderParagraph>(find.text(text))
        .textScaler
        .scale(14);
    expect(labelSize('Take a photo'), labelSize('Choose a photo'));
    // The order a traveller reads: photo, details, dates, notes, Save.
    expect(at(tester, 'wallet-kind').top, greaterThan(choose.bottom));
    expect(
      at(tester, 'wallet-choose-dates').top,
      greaterThan(at(tester, 'wallet-holder').bottom),
    );
    expect(
      at(tester, 'wallet-save').top,
      greaterThan(at(tester, 'wallet-notes').bottom),
    );
  });

  testWidgets('a wide screen at normal text: the photo buttons sit side by '
      'side at equal width', (tester) async {
    // Measured in the app's own font: the test font draws every letter as a
    // full square, twice as wide as on a phone.
    await tester.runAsync(() async {
      final inter = FontLoader('Inter')
        ..addFont(
          Future.value(
            ByteData.sublistView(
              File('assets/fonts/Inter-Variable.ttf').readAsBytesSync(),
            ),
          ),
        );
      await inter.load();
    });
    await show(tester, width: 800, height: 1400, scale: 1);
    final take = at(tester, 'wallet-photo-take');
    final choose = at(tester, 'wallet-photo-choose');
    expect(take.top, choose.top);
    expect(take.width, choose.width);
    // The page keeps a readable column on a tablet.
    expect(at(tester, 'wallet-save').width, lessThanOrEqualTo(640));
  });

  testWidgets('camera refused at 200 % text: the notice sits right under the '
      'photo card, whole, before the details', (tester) async {
    await show(
      tester,
      picker: (_) async =>
          throw PlatformException(code: 'camera_access_denied'),
    );
    await tester.tap(find.byKey(const Key('wallet-photo-take')));
    await tester.pumpAndSettle();
    final notice = find.byType(TbNotice);
    expect(notice, findsOneWidget);
    expect(
      tester.getRect(notice).top,
      greaterThan(at(tester, 'wallet-photo-choose').bottom),
    );
    expect(
      tester.getRect(notice).bottom,
      lessThan(at(tester, 'wallet-kind').top),
    );
    expect(
      find.descendant(
        of: notice,
        matching: find.byKey(const Key('wallet-open-settings')),
      ),
      findsOneWidget,
    );
    expectNothingCut(tester, notice);
    // At this size the icon goes above the message, which takes the width.
    final mark = tester.getRect(
      find.descendant(
        of: notice,
        matching: find.byIcon(Icons.no_photography_outlined),
      ),
    );
    final message = tester.getRect(find.byKey(const Key('wallet-error')));
    expect(message.top, greaterThan(mark.bottom));
    expect(message.left, closeTo(mark.left, 1));
  });

  testWidgets('camera refused at normal text: the icon sits beside the '
      'message', (tester) async {
    await show(
      tester,
      scale: 1,
      width: 402,
      height: 1400,
      picker: (_) async =>
          throw PlatformException(code: 'camera_access_denied'),
    );
    await tester.tap(find.byKey(const Key('wallet-photo-take')));
    await tester.pumpAndSettle();
    final mark = tester.getRect(find.byIcon(Icons.no_photography_outlined));
    final message = tester.getRect(find.byKey(const Key('wallet-error')));
    expect(message.left, greaterThan(mark.right));
    expect(message.top, lessThan(mark.bottom));
  });

  testWidgets('a photo fills the card with a way to take it out; taken out, '
      'the card asks for one again', (tester) async {
    await show(tester, scale: 1, width: 402, height: 1400);
    await tester.tap(find.byKey(const Key('wallet-photo-choose')));
    await tester.pumpAndSettle();
    expect(find.text('Add a photo of it'), findsNothing);
    // The file cannot be read here: a quiet placeholder, never an error.
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('wallet-privacy')), findsOneWidget);
    await tester.tap(find.byKey(const Key('wallet-photo-remove')));
    await tester.pumpAndSettle();
    expect(find.text('Add a photo of it'), findsOneWidget);
    expect(find.byKey(const Key('wallet-photo-remove')), findsNothing);
  });

  testWidgets('a failure to save is a notice in the page, not red text', (
    tester,
  ) async {
    await show(
      tester,
      scale: 1,
      width: 402,
      height: 1400,
      picker: (_) async => throw PlatformException(code: 'no_space'),
    );
    await tester.tap(find.byKey(const Key('wallet-photo-take')));
    await tester.pumpAndSettle();
    final notice = find.byType(TbNotice);
    expect(notice, findsOneWidget);
    expect(tester.widget<TbNotice>(notice).tone, TbNoticeTone.error);
    expect(find.byKey(const Key('wallet-open-settings')), findsNothing);
    expect(
      tester.getRect(notice).top,
      greaterThan(at(tester, 'wallet-notes').bottom),
    );
  });
}
