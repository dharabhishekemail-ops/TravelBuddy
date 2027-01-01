/// KID-01: the child card.  Book, screens, the card in the local language,
/// sharing without leaving a copy, and every shipped language.
library;

import 'dart:async';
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

  @override
  Future<void> init() async {}

  @override
  String? fileFor(String name) => name;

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
        // Brought into view by itself, though it sits below the fields:
        // the traveller sees why nothing happened without scrolling.
        expect(
          find.byKey(const Key('child-error')).hitTestable(),
          findsOneWidget,
        );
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
      await pumpEventQueue(); // the sweep starts once the folder is known
      // Stored as a name; the sweep asks by name.
      expect(photos.sweptInUse!('a.jpg'), isTrue);
      expect(photos.sweptInUse!('other.jpg'), isFalse);
      expect(photos.sweptBefore, isNotNull);
    });
  });

  group('review round 3', () {
    test(
      'K2 a photo stays in use while its card\'s change is being stored',
      () async {
        final store = SlowStore({});
        SharedPreferences.setMockInitialValues({});
        SharedPreferencesStorePlatform.instance = store;
        final photos = FakePhotos();
        final book = await ChildCardBook.load(photos: photos);
        final id = book.newId();
        await book.save(ana(id, photo: 'a.jpg'));
        store.hold = Completer<void>();
        final deleting = book.delete(id);
        await Future<void>.delayed(Duration.zero);
        expect(book.card(id), isNull, reason: 'the change is applied');
        expect(photos.sweptInUse!('a.jpg'), isTrue, reason: 'but not stored');
        store.hold!.complete();
        await deleting;
        expect(photos.sweptInUse!('a.jpg'), isFalse);
        expect(photos.removed, ['a.jpg']);
      },
    );

    test(
      'K3 a card saved with an old full path finds its photo after an update',
      () async {
        final root = Directory.systemTemp.createTempSync('newcontainer');
        addTearDown(() => root.deleteSync(recursive: true));
        final dir = Directory('${root.path}/child_cards')..createSync();
        File('${dir.path}/ana-1.jpg')
          ..writeAsStringSync('x')
          ..setLastModifiedSync(DateTime(2026));
        SharedPreferences.setMockInitialValues({
          ChildCardBook.storeKey: jsonEncode({
            'cards': [
              {
                ...ana('c').toJson(),
                'photo': '/var/mobile/Containers/Data/Application/OLD/Library/child_cards/ana-1.jpg',
              },
            ],
          }),
        });
        final store = FilePhotoStore(root: () async => root);
        final book = await ChildCardBook.load(photos: store);
        expect(book.card('c')!.photo, 'ana-1.jpg');
        await store.init();
        expect(book.photoFile('ana-1.jpg'), '${dir.path}/ana-1.jpg');
        // The sweep keeps it: it is in use by name.
        await store.sweep((n) => n == 'ana-1.jpg', DateTime.now());
        expect(File('${dir.path}/ana-1.jpg').existsSync(), isTrue);
      },
    );
  });

  group('review round 4', () {
    test('L3 a photo folder lookup that failed is tried again', () async {
      SharedPreferences.setMockInitialValues({});
      final photos = FlakyFolderPhotos();
      final book = await ChildCardBook.load(photos: photos);
      await Future<void>.delayed(Duration.zero);
      expect(photos.inits, 1);
      expect(book.photoFile('a.jpg'), isNull, reason: 'the folder is unknown');
      expect(photos.sweptBefore, isNull);
      await book.photosReady();
      expect(photos.inits, 2);
      expect(book.photoFile('a.jpg'), 'a.jpg');
      await Future<void>.delayed(Duration.zero);
      expect(photos.sweptBefore, isNotNull, reason: 'M7 the clean-up runs');
    });

    testWidgets('L3 a card whose photo cannot be found is not shared', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final cards = await ChildCardBook.load(photos: FakePhotos());
      final id = cards.newId();
      await cards.save(ana(id, photo: 'kept/gone.jpg'));
      final dir = Directory.systemTemp.createTempSync('cards');
      addTearDown(() => dir.deleteSync(recursive: true));
      var shared = 0;
      await showApp(
        tester,
        cards: cards,
        home: ChildCardView(
          cardId: id,
          tempDir: () async => dir,
          sharer: (_) async => shared++,
        ),
      );
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const Key('child-share')));
        for (var i = 0; i < 20; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 10));
          await tester.pump();
        }
      });
      await tester.pump();
      expect(shared, 0);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(dir.listSync(), isEmpty);
    });

    testWidgets('L3 a card with its photo is shared with it', (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final dir = Directory.systemTemp.createTempSync('cards');
      addTearDown(() => dir.deleteSync(recursive: true));
      final photo = File('${dir.path}/ana.png')
        ..writeAsBytesSync(base64Decode(onePixelPng));
      final cards = await ChildCardBook.load(photos: FakePhotos());
      final id = cards.newId();
      await cards.save(ana(id, photo: photo.path));
      String? shared;
      await showApp(
        tester,
        cards: cards,
        home: ChildCardView(
          cardId: id,
          tempDir: () async => dir,
          sharer: (path) async => shared = path,
        ),
      );
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const Key('child-share')));
        for (var i = 0; i < 50 && shared == null; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
          await tester.pump();
        }
      });
      await tester.pumpAndSettle();
      expect(shared, endsWith('.png'));
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('M3 a photo that cannot be read is not shared', (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final dir = Directory.systemTemp.createTempSync('cards');
      addTearDown(() => dir.deleteSync(recursive: true));
      final photo = File('${dir.path}/ana.jpg')..writeAsStringSync('broken');
      final cards = await ChildCardBook.load(photos: FakePhotos());
      final id = cards.newId();
      await cards.save(ana(id, photo: photo.path));
      var shared = 0;
      await showApp(
        tester,
        cards: cards,
        home: ChildCardView(
          cardId: id,
          tempDir: () async => dir,
          sharer: (_) async => shared++,
        ),
      );
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const Key('child-share')));
        for (var i = 0; i < 30; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 10));
          await tester.pump();
        }
      });
      await tester.pump();
      expect(shared, 0);
      expect(find.byType(SnackBar), findsOneWidget);
      tester.takeException();
    });

    testWidgets('M5 while a card saves, photo changes wait', (tester) async {
      final store = SlowStore({'welcome.seen': true});
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      SharedPreferencesStorePlatform.instance = store;
      final cards = await ChildCardBook.load(photos: FakePhotos());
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
      await tester.enterText(find.byKey(const Key('child-name')), 'Ana');
      await tester.enterText(find.byKey(const Key('child-phone')), '+44 1');
      store.hold = Completer<void>();
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pump();
      await nav.maybePop();
      await tester.pump();
      expect(
        find.byType(ChildCardEditorScreen),
        findsOneWidget,
        reason: 'P2 back waits while the card is stored',
      );
      for (final key in ['child-photo-take', 'child-photo-choose']) {
        final button = tester.widget<ButtonStyleButton>(find.byKey(Key(key)));
        expect(button.onPressed, isNull, reason: key);
      }
      store.hold!.complete();
      await tester.pumpAndSettle();
      expect(find.byType(ChildCardEditorScreen), findsNothing);
      expect(cards.cards.single.name, 'Ana');
    });

    testWidgets('N1 a delete that ends after the editor closed pops nothing', (
      tester,
    ) async {
      final store = SlowStore({'welcome.seen': true});
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      SharedPreferencesStorePlatform.instance = store;
      final photos = FakePhotos();
      final cards = await ChildCardBook.load(photos: photos);
      final id = cards.newId();
      await cards.save(ana(id));
      await showApp(tester, cards: cards, home: const ChildCardListScreen());
      Navigator.of(tester.element(find.byType(ChildCardListScreen))).push(
        MaterialPageRoute<void>(
          builder: (_) => ChildCardView(
            cardId: id,
            picker: (ImageSource s) async => '/tmp/p.jpg',
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-edit')));
      await tester.pumpAndSettle();
      final nav = Navigator.of(
        tester.element(find.byType(ChildCardEditorScreen)),
      );
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.pumpAndSettle();
      expect(photos.kept, hasLength(1));
      await tester.tap(find.byKey(const Key('child-delete')));
      await tester.pumpAndSettle();
      store.hold = Completer<void>();
      await tester.tap(find.byKey(const Key('child-confirm-delete')));
      await tester.pump();
      nav.pop();
      await tester.pumpAndSettle();
      store.hold!.complete();
      await tester.pumpAndSettle();
      expect(cards.cards, isEmpty);
      expect(find.byType(ChildCardView), findsOneWidget, reason: 'not popped');
      expect(find.byType(ChildCardListScreen, skipOffstage: false), findsOne);
      expect(
        photos.removed,
        photos.kept,
        reason: 'the photo picked before deleting is not left behind',
      );
    });

    testWidgets('N2 a save refused after the editor closed drops its photo', (
      tester,
    ) async {
      final store = HoldRefuseStore({'welcome.seen': true});
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      SharedPreferencesStorePlatform.instance = store;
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
      await tester.enterText(find.byKey(const Key('child-name')), 'Ana');
      await tester.enterText(find.byKey(const Key('child-phone')), '+44 1');
      store
        ..hold = Completer<void>()
        ..refuse = true;
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pump();
      nav.pop();
      await tester.pumpAndSettle();
      store.hold!.complete();
      await tester.pumpAndSettle();
      expect(cards.cards, isEmpty);
      expect(photos.removed, photos.kept);
      expect(find.byType(ChildCardListScreen), findsOneWidget);
    });

    test('N4 the clean-up spares every photo while one is copied in', () async {
      SharedPreferences.setMockInitialValues({});
      final photos = SlowKeepPhotos();
      final book = await ChildCardBook.load(photos: photos);
      await Future<void>.delayed(Duration.zero);
      final inUse = photos.sweptInUse!;
      expect(inUse('old.jpg'), isFalse);
      final keeping = book.keepPhoto('/tmp/p.jpg', 'c');
      expect(inUse('old.jpg'), isTrue);
      photos.gate.complete();
      await keeping;
      expect(inUse('old.jpg'), isFalse);
    });

    testWidgets('N5 Save waits while a photo is being copied in', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = SlowKeepPhotos();
      final cards = await ChildCardBook.load(photos: photos);
      await showApp(
        tester,
        cards: cards,
        home: ChildCardEditorScreen(
          picker: (ImageSource s) async => '/tmp/p.jpg',
        ),
      );
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.pump();
      await tester.scrollUntilVisible(
        find.byKey(const Key('child-save')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      ButtonStyleButton save() =>
          tester.widget<ButtonStyleButton>(find.byKey(const Key('child-save')));
      expect(save().onPressed, isNull);
      photos.gate.complete();
      await tester.pumpAndSettle();
      expect(save().onPressed, isNotNull);
    });

    test('P1 unused photos are deleted while another is copied in', () async {
      SharedPreferences.setMockInitialValues({});
      final photos = SlowKeepPhotos();
      final book = await ChildCardBook.load(photos: photos);
      final keeping = book.keepPhoto('/tmp/p.jpg', 'c');
      await book.discardPhoto('unused.jpg');
      expect(photos.removed, ['unused.jpg']);
      photos.gate.complete();
      await keeping;
    });

    test('P3 a slow photo folder never holds up a delete or save', () async {
      SharedPreferences.setMockInitialValues({});
      final photos = HangingRemovePhotos();
      final book = await ChildCardBook.load(photos: photos);
      final id = book.newId();
      await book.save(ana(id, photo: 'a.jpg'));
      await book.save(ana(id, photo: 'b.jpg'));
      await book.delete(id);
      expect(book.cards, isEmpty);
      expect(photos.asked, ['a.jpg', 'b.jpg']);
    });

    testWidgets('P6 an open photo picker does not hold up Save', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final picking = Completer<String?>();
      final cards = await ChildCardBook.load(photos: FakePhotos());
      await showApp(
        tester,
        cards: cards,
        home: ChildCardEditorScreen(picker: (ImageSource s) => picking.future),
      );
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.pump();
      await tester.scrollUntilVisible(
        find.byKey(const Key('child-save')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        tester
            .widget<ButtonStyleButton>(find.byKey(const Key('child-save')))
            .onPressed,
        isNotNull,
      );
      picking.complete(null);
      await tester.pumpAndSettle();
    });

    testWidgets('Q1 a slow photo folder never holds the editor open', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = HangingRemovePhotos();
      final cards = await ChildCardBook.load(photos: photos);
      await showApp(tester, cards: cards, home: const ChildCardListScreen());
      Navigator.of(tester.element(find.byType(ChildCardListScreen))).push(
        MaterialPageRoute<void>(
          builder: (_) => ChildCardEditorScreen(
            picker: (ImageSource s) async => '/tmp/p.jpg',
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-photo-choose')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('child-name')), 'Ana');
      await tester.enterText(find.byKey(const Key('child-phone')), '+44 1');
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pumpAndSettle();
      expect(find.byType(ChildCardEditorScreen), findsNothing);
      expect(photos.asked, [photos.kept.first]);
    });

    testWidgets('Q2 back works while a photo is copied in', (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = SlowKeepPhotos();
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
      await tester.pump();
      await nav.maybePop();
      await tester.pumpAndSettle();
      expect(find.byType(ChildCardEditorScreen), findsNothing);
      photos.gate.complete();
      await tester.pumpAndSettle();
      expect(photos.removed, photos.kept);
    });

    testWidgets('Q4 a double tap opens one photo picker', (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final picking = Completer<String?>();
      var opened = 0;
      final cards = await ChildCardBook.load(photos: FakePhotos());
      await showApp(
        tester,
        cards: cards,
        home: ChildCardEditorScreen(
          picker: (ImageSource s) {
            opened++;
            return picking.future;
          },
        ),
      );
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.tap(
        find.byKey(const Key('child-photo-take')),
        warnIfMissed: false,
      );
      await tester.pump();
      expect(opened, 1);
      picking.complete(null);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(const Key('child-save')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.byKey(const Key('child-error')), findsNothing);
    });

    testWidgets('R2 a photo picked while the card is stored is not kept', (
      tester,
    ) async {
      final store = SlowStore({'welcome.seen': true});
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      SharedPreferencesStorePlatform.instance = store;
      final photos = FakePhotos();
      final picking = Completer<String?>();
      final cards = await ChildCardBook.load(photos: photos);
      await showApp(tester, cards: cards, home: const ChildCardListScreen());
      Navigator.of(tester.element(find.byType(ChildCardListScreen))).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              ChildCardEditorScreen(picker: (ImageSource s) => picking.future),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.pump();
      await tester.enterText(find.byKey(const Key('child-name')), 'Ana');
      await tester.enterText(find.byKey(const Key('child-phone')), '+44 1');
      store.hold = Completer<void>();
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pump();
      picking.complete('/tmp/p.jpg');
      await tester.pump();
      store.hold!.complete();
      await tester.pumpAndSettle();
      expect(cards.cards.single.photo, isNull);
      expect(photos.kept, isEmpty);
      expect(find.byType(ChildCardEditorScreen), findsNothing);
    });

    testWidgets('S3 a delete confirmed during a photo copy waits for it', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = SlowKeepPhotos();
      final picking = Completer<String?>();
      final cards = await ChildCardBook.load(photos: photos);
      final id = cards.newId();
      await cards.save(ana(id));
      await showApp(tester, cards: cards, home: const ChildCardListScreen());
      Navigator.of(tester.element(find.byType(ChildCardListScreen))).push(
        MaterialPageRoute<void>(
          builder: (_) => ChildCardView(
            cardId: id,
            picker: (ImageSource s) => picking.future,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-edit')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('child-delete')));
      await tester.pumpAndSettle();
      picking.complete('/tmp/p.jpg');
      await tester.pump();
      await tester.tap(find.byKey(const Key('child-confirm-delete')));
      // Fixed frames: the progress bar never settles.
      await tester.pump(const Duration(milliseconds: 500));
      expect(cards.card(id), isNotNull, reason: 'the copy is still running');
      expect(find.byKey(const Key('child-working')), findsOneWidget);
      await Navigator.of(tester.element(find.byType(ChildCardEditorScreen)))
          .maybePop();
      await tester.pump();
      expect(
        find.byType(ChildCardEditorScreen),
        findsOneWidget,
        reason: 'back waits with the confirmed delete',
      );
      photos.gate.complete();
      await tester.pumpAndSettle();
      expect(cards.card(id), isNull, reason: 'deleted once it is settled');
      expect(photos.removed, photos.kept, reason: 'with the photo copied in');
      expect(find.byType(ChildCardListScreen), findsOneWidget);
    });

    testWidgets('V1 a delete that waits too long for a photo says so', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = SlowKeepPhotos();
      final picking = Completer<String?>();
      final cards = await ChildCardBook.load(photos: photos);
      final id = cards.newId();
      await cards.save(ana(id));
      await showApp(tester, cards: cards, home: const ChildCardListScreen());
      Navigator.of(tester.element(find.byType(ChildCardListScreen))).push(
        MaterialPageRoute<void>(
          builder: (_) => ChildCardView(
            cardId: id,
            picker: (ImageSource s) => picking.future,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-edit')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('child-photo-take')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('child-delete')));
      await tester.pumpAndSettle();
      picking.complete('/tmp/p.jpg');
      await tester.pump();
      await tester.tap(find.byKey(const Key('child-confirm-delete')));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const Key('child-working')), findsOneWidget);
      await tester.pump(const Duration(seconds: 11));
      expect(cards.card(id), isNotNull);
      expect(
        find.byKey(const Key('child-working')),
        findsOneWidget,
        reason: 'the copy is still running, and the page says so',
      );
      await tester.scrollUntilVisible(
        find.byKey(const Key('child-error')),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ChildCardEditorScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.textContaining('the card was not deleted'), findsOneWidget);
      photos.gate.complete();
      await tester.pumpAndSettle();
    });

    testWidgets('L5 leaving while the card saves keeps its photo', (
      tester,
    ) async {
      final store = SlowStore({'welcome.seen': true});
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      SharedPreferencesStorePlatform.instance = store;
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
      await tester.enterText(find.byKey(const Key('child-name')), 'Ana');
      await tester.enterText(find.byKey(const Key('child-phone')), '+44 1');
      store.hold = Completer<void>();
      await scrollAndTap(tester, const Key('child-save'));
      await tester.pump();
      nav.pop();
      await tester.pumpAndSettle();
      expect(photos.removed, isEmpty, reason: 'the save is still running');
      store.hold!.complete();
      await tester.pumpAndSettle();
      expect(cards.cards.single.photo, photos.kept.single);
      expect(photos.removed, isEmpty);
      expect(
        find.byType(ChildCardListScreen),
        findsOneWidget,
        reason: 'the late save closes no other page',
      );
    });

    testWidgets('L6 a photo copied after the editor closed is deleted', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = SlowKeepPhotos();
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
      await tester.pump();
      nav.pop();
      await tester.pumpAndSettle();
      photos.gate.complete();
      await tester.pumpAndSettle();
      expect(photos.kept, hasLength(1));
      expect(photos.removed, photos.kept);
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

/// A store whose writes wait while [hold] is set and not completed.
class SlowStore extends InMemorySharedPreferencesStore {
  SlowStore(super.data) : super.withData();
  Completer<void>? hold;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    final h = hold;
    if (h != null) await h.future;
    return super.setValue(valueType, key, value);
  }
}

/// A photo store whose first folder lookup fails.
class FlakyFolderPhotos extends FakePhotos {
  int inits = 0;
  bool _known = false;

  @override
  Future<void> init() async {
    inits++;
    if (inits == 1) throw const FileSystemException('not yet');
    _known = true;
  }

  @override
  String? fileFor(String name) => _known ? name : null;
}

/// A photo store whose copies wait for [gate].
class SlowKeepPhotos extends FakePhotos {
  final gate = Completer<void>();

  @override
  Future<String> keep(String sourcePath, String cardId) async {
    await gate.future;
    return super.keep(sourcePath, cardId);
  }
}

/// A 1 x 1 PNG.
const onePixelPng =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==';

/// A store whose writes wait while [hold] is set, then refuse if [refuse].
class HoldRefuseStore extends SlowStore {
  HoldRefuseStore(super.data);
  bool refuse = false;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    final stored = await super.setValue(valueType, key, value);
    return refuse ? false : stored;
  }
}

/// A photo store whose deletions never finish.
class HangingRemovePhotos extends FakePhotos {
  final asked = <String>[];

  @override
  Future<void> remove(String path) {
    asked.add(path);
    return Completer<void>().future;
  }
}
