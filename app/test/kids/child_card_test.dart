/// KID-01: the child card.  Book, screens, the card in the local language,
/// sharing without leaving a copy, and every shipped language.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/stored_changes.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/kids/child_card_screens.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

/// Keeps photos as names only and records what was removed.
class FakePhotos implements PhotoStore {
  final kept = <String>[];
  final removed = <String>[];

  @override
  Future<String> keep(String sourcePath, String cardId) async {
    final p = 'kept/$cardId-${kept.length}.jpg';
    kept.add(p);
    return p;
  }

  @override
  Future<void> remove(String path) async => removed.add(path);

  bool Function(String path)? sweptInUse;
  DateTime? sweptBefore;

  @override
  Future<void> sweep(bool Function(String path) inUse, DateTime before) async {
    sweptInUse = inUse;
    sweptBefore = before;
  }
}

class RefusingStore extends InMemorySharedPreferencesStore {
  RefusingStore(super.data) : super.withData();
  bool refuse = false;

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      refuse ? Future.value(false) : super.setValue(valueType, key, value);
}

ChildCard ana(String id, {String? photo}) => ChildCard(
  id: id,
  name: 'Ana',
  age: 6,
  notes: 'Peanut allergy',
  parentPhone: '+44 7700 900123',
  stay: 'Hotel Sakura, Kyoto',
  photo: photo,
);

Future<void> showApp(
  WidgetTester tester, {
  required ChildCardBook cards,
  TripBook? trips,
  Widget? home,
  double width = 400,
}) async {
  phoneSurface(tester, width: width, height: 800);
  await tester.pumpWidget(
    TravelBuddyApp(
      settings: await currentSettings(),
      book: trips ?? await currentBook(),
      medication: await currentMedication(),
      childCards: cards,
      home: home,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(useDiskRegistry);

  group('book', () {
    test('a card is kept across a restart, apart from trips', () async {
      SharedPreferences.setMockInitialValues({});
      final book = await ChildCardBook.load(photos: FakePhotos());
      await book.save(ana(book.newId()));
      final again = await ChildCardBook.load(photos: FakePhotos());
      expect(again.cards.single.name, 'Ana');
      expect(again.cards.single.age, 6);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(TripBook.storeKey) ?? '', isNot(contains('Ana')));
    });

    test('a card needs a name and a phone number', () async {
      SharedPreferences.setMockInitialValues({});
      final book = await ChildCardBook.load(photos: FakePhotos());
      expect(
        () => book.save(const ChildCard(id: 'x', name: ' ', parentPhone: '1')),
        throwsArgumentError,
      );
      expect(
        () => book.save(const ChildCard(id: 'x', name: 'A', parentPhone: '')),
        throwsArgumentError,
      );
    });

    test('an unreadable card is set aside; the others stay', () async {
      SharedPreferences.setMockInitialValues({
        ChildCardBook.storeKey: jsonEncode({
          'cards': [
            ana('good').toJson(),
            {'id': 'bad', 'name': 'B', 'parentPhone': '1', 'age': 40},
          ],
        }),
      });
      final book = await ChildCardBook.load(photos: FakePhotos());
      expect(book.recoveredFromCorruption, isTrue);
      expect(book.cards.map((c) => c.id), ['good']);
      expect(book.hasSetAside, isTrue);
      await book.discardSetAside();
      expect(book.hasSetAside, isFalse);
      expect(book.recoveredFromCorruption, isFalse);
    });

    test('unreadable stored cards are set aside whole', () async {
      SharedPreferences.setMockInitialValues({
        ChildCardBook.storeKey: '{"cards":[',
      });
      final book = await ChildCardBook.load(photos: FakePhotos());
      expect(book.cards, isEmpty);
      expect(book.hasSetAside, isTrue);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(ChildCardBook.storeKey), isNull);
    });

    test(
      'deleting a card deletes its photo and its copies in backups (PRV-02)',
      () async {
        SharedPreferences.setMockInitialValues({});
        final photos = FakePhotos();
        final book = await ChildCardBook.load(photos: photos);
        final id = book.newId();
        await book.save(ana(id, photo: 'kept/a.jpg'));
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          '${ChildCardBook.corruptKey}.x',
          jsonEncode({
            'cards': [ana(id).toJson(), ana('other').toJson()],
          }),
        );
        await prefs.setString(
          '${ChildCardBook.corruptKey}.y',
          '{"cards":[{"id":"$id"',
        );
        await book.delete(id);
        expect(book.cards, isEmpty);
        expect(photos.removed, ['kept/a.jpg']);
        expect(prefs.getString('${ChildCardBook.corruptKey}.y'), isNull);
        final left = prefs.getString('${ChildCardBook.corruptKey}.x')!;
        expect(left, isNot(contains(id)));
        expect(left, contains('other'));
      },
    );

    test('a replaced photo is deleted once the change is stored', () async {
      SharedPreferences.setMockInitialValues({});
      final photos = FakePhotos();
      final book = await ChildCardBook.load(photos: photos);
      final id = book.newId();
      await book.save(ana(id, photo: 'kept/old.jpg'));
      await book.save(ana(id, photo: 'kept/new.jpg'));
      expect(photos.removed, ['kept/old.jpg']);
      // A photo a saved card still uses is never deleted.
      await book.discardPhoto('kept/new.jpg');
      expect(photos.removed, ['kept/old.jpg']);
    });

    test('a save the phone refuses changes nothing', () async {
      SharedPreferences.setMockInitialValues({});
      final store = RefusingStore({});
      SharedPreferencesStorePlatform.instance = store;
      final photos = FakePhotos();
      final book = await ChildCardBook.load(photos: photos);
      final id = book.newId();
      await book.save(ana(id, photo: 'kept/a.jpg'));
      store.refuse = true;
      await expectLater(
        book.save(ana(id, photo: 'kept/b.jpg')),
        throwsA(isA<StorageRefused>()),
      );
      expect(book.card(id)!.photo, 'kept/a.jpg');
      expect(photos.removed, isEmpty);
      await expectLater(book.delete(id), throwsA(isA<StorageRefused>()));
      expect(book.card(id), isNotNull);
    });

    test('the card language follows the trip, with English as fallback', () {
      expect(cardLocaleFor('ja')?.tag, 'ja');
      expect(cardLocaleFor('zh-Hant')?.tag, 'zh_Hant');
      expect(cardLocaleFor('zh')?.tag, 'zh');
      expect(cardLocaleFor('pt-BR')?.tag, 'pt');
      expect(cardLocaleFor('sw'), isNull);
      expect(cardLocaleFor(null), isNull);
    });
  });

  group('screens', () {
    testWidgets('a parent makes a card from the Help tab, offline', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = FakePhotos();
      final cards = await ChildCardBook.load(photos: photos);
      final trips = await currentBook();
      await trips.createTrip(
        title: 'Kyoto',
        destination: 'JP',
        localLanguage: 'ja',
      );
      phoneSurface(tester, width: 400, height: 800);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: await currentSettings(),
          book: trips,
          medication: await currentMedication(),
          childCards: cards,
          home: ChildCardListScreen(
            picker: (source) async => '/tmp/picked.jpg',
            sharer: (_) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('child-empty')), findsOneWidget);
      await tester.tap(find.byKey(const Key('child-add')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('child-privacy')), findsOneWidget);
      // Validation first.
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pumpAndSettle();
      expect(find.text("Enter the child's name."), findsOneWidget);
      await tester.enterText(find.byKey(const Key('child-name')), 'Ana');
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a phone number to call.'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('child-phone')),
        '+44 7700 900123',
      );
      await tester.enterText(find.byKey(const Key('child-age')), '40');
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter an age from 0 to 17.'), findsOneWidget);
      await tester.enterText(find.byKey(const Key('child-age')), '6');
      await tester.tap(find.byKey(const Key('child-photo-choose')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pumpAndSettle();
      final card = cards.cards.single;
      expect(card.photo, photos.kept.single);
      expect(find.byKey(Key('child-${card.id}')), findsOneWidget);

      // The card: Japanese first, then English.
      await tester.tap(find.byKey(Key('child-${card.id}')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('child-face-local')), findsOneWidget);
      expect(find.text('迷子になりました。助けてください。'), findsOneWidget);
      expect(find.text('わたしの名前はAnaです。'), findsOneWidget);
      expect(find.text('I am lost. Please help me.'), findsOneWidget);
      expect(
        find.text('Please call my parent: +44 7700 900123'),
        findsOneWidget,
      );
    });

    testWidgets('without an active trip the card is English and says why', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final cards = await ChildCardBook.load(photos: FakePhotos());
      final id = cards.newId();
      await cards.save(ana(id));
      await showApp(
        tester,
        cards: cards,
        home: ChildCardView(cardId: id),
      );
      expect(find.byKey(const Key('child-no-trip')), findsOneWidget);
      expect(find.byKey(const Key('child-face-local')), findsNothing);
      expect(find.byKey(const Key('child-face-en')), findsOneWidget);
    });

    testWidgets(
      'a language the app does not have yet is named, and English is shown',
      (tester) async {
        SharedPreferences.setMockInitialValues({'welcome.seen': true});
        final cards = await ChildCardBook.load(photos: FakePhotos());
        final id = cards.newId();
        await cards.save(ana(id));
        final trips = await currentBook();
        await trips.createTrip(
          title: 'Nairobi',
          destination: 'KE',
          localLanguage: 'sw',
        );
        await showApp(
          tester,
          cards: cards,
          trips: trips,
          home: ChildCardView(cardId: id),
        );
        expect(find.byKey(const Key('child-no-local')), findsOneWidget);
        expect(find.textContaining('Swahili'), findsOneWidget);
        expect(find.byKey(const Key('child-face-local')), findsNothing);
      },
    );

    testWidgets('sharing hands over a picture and leaves no copy behind', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final cards = await ChildCardBook.load(photos: FakePhotos());
      final id = cards.newId();
      await cards.save(ana(id));
      final dir = Directory.systemTemp.createTempSync('cards');
      addTearDown(() => dir.deleteSync(recursive: true));
      String? shared;
      var existedWhileShared = false;
      await showApp(
        tester,
        cards: cards,
        home: ChildCardView(
          cardId: id,
          tempDir: () async => dir,
          sharer: (path) async {
            shared = path;
            existedWhileShared = File(path).existsSync();
          },
        ),
      );
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const Key('child-share')));
        for (var i = 0; i < 50 && shared == null; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
          await tester.pump();
        }
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pumpAndSettle();
      expect(shared, endsWith('.png'));
      expect(existedWhileShared, isTrue);
      expect(File(shared!).existsSync(), isFalse);
    });

    testWidgets('deleting from the editor asks first and removes the card', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = FakePhotos();
      final cards = await ChildCardBook.load(photos: photos);
      final id = cards.newId();
      await cards.save(ana(id, photo: 'kept/a.jpg'));
      await showApp(tester, cards: cards, home: const ChildCardListScreen());
      await tester.tap(find.byKey(Key('child-$id')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-edit')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-delete')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-confirm-delete')));
      await tester.pumpAndSettle();
      expect(cards.cards, isEmpty);
      expect(photos.removed, ['kept/a.jpg']);
      expect(find.byType(ChildCardListScreen), findsOneWidget);
      expect(find.byKey(const Key('child-empty')), findsOneWidget);
    });

    testWidgets('a photo picked but not saved is deleted', (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = FakePhotos();
      final cards = await ChildCardBook.load(photos: photos);
      await showApp(tester, cards: cards, home: const ChildCardListScreen());
      final nav = Navigator.of(
        tester.element(find.byType(ChildCardListScreen)),
      );
      nav.push(
        MaterialPageRoute<void>(
          builder: (_) => ChildCardEditorScreen(
            picker: (ImageSource s) async => '/tmp/p.jpg',
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.pumpAndSettle();
      expect(photos.kept, hasLength(1));
      nav.pop();
      await tester.pumpAndSettle();
      expect(photos.removed, photos.kept);
    });

    testWidgets('the Help tab opens the child cards', (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final cards = await ChildCardBook.load(photos: FakePhotos());
      await showApp(tester, cards: cards);
      await tester.tap(find.byKey(const Key('tab-help')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('help-child-cards'));
      await tester.pumpAndSettle();
      expect(find.byType(ChildCardListScreen), findsOneWidget);
    });
  });

  group('review round 1', () {
    testWidgets(
      'F1 the privacy note does not promise more than the phone does',
      (tester) async {
        SharedPreferences.setMockInitialValues({'welcome.seen': true});
        final cards = await ChildCardBook.load(photos: FakePhotos());
        await showApp(
          tester,
          cards: cards,
          home: const ChildCardEditorScreen(),
        );
        expect(find.textContaining('backup may include it'), findsOneWidget);
        expect(find.textContaining('only on this phone'), findsNothing);
      },
    );

    test(
      'F2 pictures left from sharing are deleted; other files stay',
      () async {
        final dir = Directory.systemTemp.createTempSync('cards');
        addTearDown(() => dir.deleteSync(recursive: true));
        Directory('${dir.path}/share_plus').createSync();
        final copy = File('${dir.path}/share_plus/child-card-x.png')
          ..writeAsStringSync('x');
        final own = File('${dir.path}/child-card-x.png')
          ..writeAsStringSync('x');
        final other = File('${dir.path}/share_plus/ticket.png')
          ..writeAsStringSync('x');
        await clearSharedCopies(() async => dir, cardId: 'x');
        expect(copy.existsSync(), isFalse);
        expect(own.existsSync(), isFalse);
        expect(other.existsSync(), isTrue);
        // A folder that cannot be found is not an error.
        await clearSharedCopies(
          () async => throw const FileSystemException('x'),
        );
      },
    );

    testWidgets('F2 opening and deleting a card both clear shared pictures', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final cards = await ChildCardBook.load(photos: FakePhotos());
      final id = cards.newId();
      await cards.save(ana(id));
      var asked = 0;
      Future<Directory> spy() async {
        asked++;
        throw const FileSystemException('not in tests');
      }

      await showApp(
        tester,
        cards: cards,
        home: ChildCardView(cardId: id, tempDir: spy),
      );
      expect(asked, 1, reason: 'on open');
      await tester.tap(find.byKey(const Key('child-edit')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-delete')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-confirm-delete')));
      await tester.pumpAndSettle();
      expect(cards.cards, isEmpty);
      expect(asked, 2, reason: 'on delete');
    });

    testWidgets(
      'F3 a trip without a stored local language uses its destination\'s',
      (tester) async {
        SharedPreferences.setMockInitialValues({'welcome.seen': true});
        final cards = await ChildCardBook.load(photos: FakePhotos());
        final id = cards.newId();
        await cards.save(ana(id));
        final trips = await currentBook();
        await trips.createTrip(title: 'Kyoto', destination: 'JP');
        expect(trips.active!.localLanguage, isNull);
        await showApp(
          tester,
          cards: cards,
          trips: trips,
          home: ChildCardView(cardId: id),
        );
        expect(find.byKey(const Key('child-face-local')), findsOneWidget);
        expect(find.text('迷子になりました。助けてください。'), findsOneWidget);
      },
    );

    test('F4 overlapping saves leave no unused photo behind', () async {
      SharedPreferences.setMockInitialValues({});
      final photos = FakePhotos();
      final book = await ChildCardBook.load(photos: photos);
      final id = book.newId();
      await book.save(ana(id, photo: 'kept/a.jpg'));
      await Future.wait([
        book.save(ana(id, photo: 'kept/b.jpg')),
        book.save(ana(id, photo: 'kept/c.jpg')),
      ]);
      expect(photos.removed, ['kept/a.jpg', 'kept/b.jpg']);
      expect(book.card(id)!.photo, 'kept/c.jpg');
    });

    testWidgets(
      'F5 a photo that cannot be copied, or a failed share, is reported',
      (tester) async {
        SharedPreferences.setMockInitialValues({'welcome.seen': true});
        final cards = await ChildCardBook.load(photos: FakePhotos());
        await showApp(
          tester,
          cards: cards,
          home: ChildCardEditorScreen(
            picker: (ImageSource s) async =>
                throw const FileSystemException('gone'),
          ),
        );
        await tester.tap(find.byKey(const Key('child-photo-choose')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('child-error')), findsOneWidget);
        expect(tester.takeException(), isNull);

        final id = cards.newId();
        await cards.save(ana(id));
        await showApp(
          tester,
          cards: cards,
          home: ChildCardView(
            cardId: id,
            tempDir: () async => throw const FileSystemException('no temp'),
          ),
        );
        await tester.runAsync(() async {
          await tester.tap(find.byKey(const Key('child-share')));
          await Future<void>.delayed(const Duration(milliseconds: 100));
        });
        await tester.pumpAndSettle();
        expect(
          find.text('The card could not be shared. Please try again.'),
          findsOneWidget,
        );
      },
    );

    test('F6 the iOS permission texts exist in every shipped language', () {
      final project = File('ios/Runner.xcodeproj/project.pbxproj')
          .readAsStringSync();
      for (final ui in kUiLocales) {
        final folder = switch (ui.tag) {
          'zh' => 'zh-Hans',
          'zh_Hant' => 'zh-Hant',
          final t => t,
        };
        final f = File('ios/Runner/$folder.lproj/InfoPlist.strings');
        expect(f.existsSync(), isTrue, reason: folder);
        final text = f.readAsStringSync();
        expect(text, contains('"NSCameraUsageDescription"'), reason: folder);
        expect(
          text,
          contains('"NSPhotoLibraryUsageDescription"'),
          reason: folder,
        );
        expect(
          project,
          contains('path = $folder.lproj/InfoPlist.strings;'),
          reason: folder,
        );
      }
    });
  });

  group('review round 2', () {
    test(
      'G1 cleanup on open spares a fresh picture; deleting a card does not',
      () async {
        final dir = Directory.systemTemp.createTempSync('cards');
        addTearDown(() => dir.deleteSync(recursive: true));
        final fresh = File('${dir.path}/child-card-a.png')
          ..writeAsStringSync('x');
        final old = File('${dir.path}/child-card-b.png')
          ..writeAsStringSync('x');
        old.setLastModifiedSync(
          DateTime.now().subtract(const Duration(hours: 1)),
        );
        await clearSharedCopies(() async => dir);
        expect(fresh.existsSync(), isTrue);
        expect(old.existsSync(), isFalse);
        await clearSharedCopies(() async => dir, cardId: 'a');
        expect(fresh.existsSync(), isFalse);
      },
    );

    testWidgets('G2 a destination with no known language says so', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final cards = await ChildCardBook.load(photos: FakePhotos());
      final id = cards.newId();
      await cards.save(ana(id));
      final trips = await currentBook();
      await trips.createTrip(title: 'Antarctica', destination: 'AQ');
      await showApp(
        tester,
        cards: cards,
        trips: trips,
        home: ChildCardView(cardId: id),
      );
      expect(
        find.text(
          'No local language is known for this destination, so the card is shown in English.',
        ),
        findsOneWidget,
      );
    });

    test('G3 photos no card uses are swept at start', () async {
      SharedPreferences.setMockInitialValues({});
      final first = await ChildCardBook.load(photos: FakePhotos());
      await first.save(ana(first.newId(), photo: 'kept/a.jpg'));
      final photos = FakePhotos();
      await ChildCardBook.load(photos: photos);
      expect(photos.sweptInUse!('kept/a.jpg'), isTrue);
      expect(photos.sweptInUse!('kept/other.jpg'), isFalse);
      expect(photos.sweptBefore, isNotNull);
    });
  });

  // GLB-02: the card and its screens in every shipped language, on a narrow
  // phone with large text, with the card's local block in that language.
  for (final ui in kUiLocales) {
    testWidgets('child card screens render in ${ui.tag} at 320 pt and 1.5x', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({
        'welcome.seen': true,
        'settings.locale': ui.tag,
      });
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final cards = await ChildCardBook.load(photos: FakePhotos());
      final id = cards.newId();
      await cards.save(ana(id));
      final trips = await currentBook();
      await trips.createTrip(
        title: 'Trip',
        destination: 'JP',
        localLanguage: ui.locale.toLanguageTag(),
      );
      await showApp(
        tester,
        cards: cards,
        trips: trips,
        home: const ChildCardListScreen(),
        width: 320,
      );
      expect(tester.takeException(), isNull, reason: 'list');
      await tester.tap(find.byKey(Key('child-$id')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'card');
      if (ui.tag != 'en') {
        expect(find.byKey(const Key('child-face-local')), findsOneWidget);
      }
      await tester.tap(find.byKey(const Key('child-edit')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'editor');
    });
  }
}
