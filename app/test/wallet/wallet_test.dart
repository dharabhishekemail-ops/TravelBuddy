/// Wallet v1 (WP-17): WAL-01 import and keep the original, WAL-02 retrieve by
/// voice, WAL-03 an expired item is never shown as valid, WAL-06 lifecycle,
/// WAL-07 the right item for the right person.
library;

import 'dart:typed_data';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/conversation/shown_photo.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';

import '../helpers.dart';

/// Photos kept in memory: a kept photo's name is its record id.
/// Reads what it is asked to keep, as the phone's store copies it.
class _ReadingPhotos extends MemoryPhotos {
  final copied = <Uint8List>[];
  @override
  Future<String> keep(String sourcePath, String recordId) async {
    copied.add(File(sourcePath).readAsBytesSync());
    return super.keep(sourcePath, recordId);
  }
}

class MemoryPhotos implements PhotoStore {
  final Set<String> kept = {};
  final List<String> removed = [];
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => '/nowhere/$name';
  @override
  Future<String> keep(String sourcePath, String recordId) async {
    final name = '$recordId-${kept.length}.jpg';
    kept.add(name);
    return name;
  }

  @override
  Future<void> remove(String name) async {
    kept.remove(name);
    removed.add(name);
  }

  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

const today = CalendarDate(2027, 4, 15);

WalletItem item(
  String id, {
  String title = 'Train',
  String holder = '',
  CalendarDate? from,
  CalendarDate? until,
  bool used = false,
  WalletKind kind = WalletKind.ticket,
  String? photo,
}) => WalletItem(
  id: id,
  kind: kind,
  title: title,
  holder: holder,
  validFrom: from,
  validUntil: until,
  used: used,
  photo: photo,
);

Future<(WalletBook, ActionRegistry)> world([
  Map<String, Object> prefs = const {},
]) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true, ...prefs});
  final book = await WalletBook.load(photos: MemoryPhotos());
  final registry = ActionRegistry()
    ..registerAll(walletActions(book, today: () => today));
  return (book, registry);
}

void main() {
  group('WAL-03, WAL-06 status', () {
    test('valid through its last day, expired the day after', () {
      final pass = item('a', from: today, until: today);
      expect(pass.statusOn(today), WalletStatus.valid);
      expect(
        pass.statusOn(const CalendarDate(2027, 4, 16)),
        WalletStatus.expired,
      );
      expect(
        pass.statusOn(const CalendarDate(2027, 4, 14)),
        WalletStatus.upcoming,
      );
    });

    test('no dates is valid; used is used; expired wins over used', () {
      expect(item('a').statusOn(today), WalletStatus.valid);
      expect(item('a', used: true).statusOn(today), WalletStatus.used);
      expect(
        item(
          'a',
          used: true,
          until: const CalendarDate(2027, 1, 1),
        ).statusOn(today),
        WalletStatus.expired,
      );
    });
  });

  group('stored items', () {
    test('round trip, and bad entries are refused', () {
      final i = item(
        'a',
        holder: 'Ana',
        from: today,
        until: const CalendarDate(2027, 4, 20),
        kind: WalletKind.pass,
        photo: 'a.jpg',
      );
      final back = WalletItem.fromJson(
        (jsonDecode(jsonEncode(i.toJson())) as Map).cast<String, Object?>(),
      );
      expect(back.toJson(), i.toJson());
      Map<String, Object?> j(Map<String, Object?> change) => {
        ...i.toJson(),
        ...change,
      };
      for (final bad in [
        j({'title': ' '}),
        j({'kind': 'spaceship'}),
        j({'validFrom': '2027-05-01'}),
        j({'validUntil': 7}),
      ]) {
        expect(
          () => WalletItem.fromJson(bad),
          throwsA(anything),
          reason: '$bad',
        );
      }
      // A full path from an older store keeps only the file name.
      expect(WalletItem.fromJson(j({'photo': '/a/b/c.jpg'})).photo, 'c.jpg');
    });

    test('kept across a restart; an unreadable entry is set aside', () async {
      final good = item('wallet-1', title: 'Louvre').toJson();
      final (book, _) = await world({
        WalletBook.storeKey: jsonEncode({
          'version': 1,
          'items': [
            good,
            {'id': 'x', 'title': ''},
          ],
        }),
      });
      expect(book.items.map((i) => i.title), ['Louvre']);
      expect(book.recoveredFromCorruption, isTrue);
      expect(book.hasSetAside, isTrue);
      await book.save(item('wallet-2', title: 'Rail pass'));
      final again = await WalletBook.load(photos: MemoryPhotos());
      expect(again.items.map((i) => i.title), ['Louvre', 'Rail pass']);
      await again.discardSetAside();
      expect(again.hasSetAside, isFalse);
    });

    test(
      'the book refuses an item without a title or with dates reversed',
      () async {
        final (book, _) = await world();
        expect(() => book.save(item('a', title: '')), throwsArgumentError);
        expect(
          () => book.save(
            item('a', from: today, until: const CalendarDate(2027, 4, 1)),
          ),
          throwsArgumentError,
        );
        expect(book.newId(), startsWith('wallet-'));
      },
    );

    test('photos live in their own folder', () async {
      final root = await Directory.systemTemp.createTemp('wallet');
      addTearDown(() => root.delete(recursive: true));
      final store = FilePhotoStore(root: () async => root, folder: 'wallet');
      final src = File('${root.path}/picked.jpg')..writeAsStringSync('x');
      final name = await store.keep(src.path, 'wallet-1');
      expect(File('${root.path}/wallet/$name').existsSync(), isTrue);
      expect(store.fileFor(name), '${root.path}/wallet/$name');
    });
  });

  group('actions (HUM-03)', () {
    test('save makes, changes only given fields, and clears a date', () async {
      final (book, r) = await world();
      expect(
        () => r.perform('wallet.save', {'title': 'Train'}),
        throwsArgumentError,
        reason: 'a new item needs a kind',
      );
      final made = await r.perform('wallet.save', {
        'kind': 'ticket',
        'title': 'Shinkansen',
        'validFrom': '2027-04-15',
        'validUntil': '2027-04-15',
        'notes': 'Car 7 seat 12A',
      });
      final id = made.facts['id']! as String;
      expect(made.show, Presentation(AppScreen.walletItem, id: id));
      await r.perform('wallet.save', {'itemId': id, 'holder': 'Ana'});
      var i = book.item(id)!;
      expect(
        (i.title, i.holder, i.notes),
        ('Shinkansen', 'Ana', 'Car 7 seat 12A'),
      );
      await r.perform('wallet.save', {'itemId': id, 'validUntil': null});
      i = book.item(id)!;
      expect((i.validFrom, i.validUntil), (today, null));
      expect(
        () => r.perform('wallet.save', {'itemId': 'nope', 'title': 'X'}),
        throwsArgumentError,
      );
    });

    test('Lina keeps the ticket the traveler showed her: the shown photo '
        'becomes the original, after their tap', () async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final photos = _ReadingPhotos();
      final book = await WalletBook.load(photos: photos);
      final r = ActionRegistry()
        ..registerAll(walletActions(book, today: () => today));
      addTearDown(shownPhoto.clear);
      final args = {
        'kind': 'ticket',
        'title': 'IndiGo 6E 6437 Kolkata-Chennai',
        'validFrom': '2027-04-15',
        'notes': 'PNR X7K2QD, seat 14C',
        'useShownPhoto': true,
      };
      // Nothing shown yet: Lina is told to ask for it.
      expect(
        () => r.perform('wallet.save', args),
        throwsA(
          isA<ArgumentError>().having(
            (e) => '${e.message}',
            'message',
            contains('show it with the camera'),
          ),
        ),
      );
      final jpeg = Uint8List.fromList([0xFF, 0xD8, 1, 2, 3, 0xFF, 0xD9]);
      shownPhoto.set(jpeg, DateTime.now());
      final asked = await r.invoke(
        'wallet.save',
        args,
        origin: ActionOrigin.model,
      );
      expect(asked, isA<ActionNeedsTap>(), reason: 'kept only on a tap');
      expect(book.items, isEmpty);
      final done = await r.perform('wallet.save', args);
      expect(done.facts['photoKept'], isTrue);
      final i = book.item(done.facts['id']! as String)!;
      expect(i.photo, isNotNull);
      expect(photos.copied.single, jpeg, reason: 'the shown photo, unchanged');
      expect(i.notes, 'PNR X7K2QD, seat 14C');
      // An old photo (over half an hour) is not used.
      shownPhoto.set(jpeg, DateTime.now().subtract(const Duration(hours: 1)));
      expect(() => r.perform('wallet.save', args), throwsArgumentError);
      shownPhoto.clear();
      expect(shownPhoto.take(DateTime.now()), isNull);
    });

    test('mark used, then delete; Lina only prepares them', () async {
      final (book, r) = await world();
      await book.save(item('a'));
      final asked = await r.invoke('wallet.markUsed', {
        'itemId': 'a',
        'used': true,
      }, origin: ActionOrigin.model);
      expect(asked, isA<ActionNeedsTap>());
      expect(book.item('a')!.used, isFalse);
      await r.perform('wallet.markUsed', {'itemId': 'a', 'used': true});
      expect(book.item('a')!.statusOn(today), WalletStatus.used);
      await r.perform('wallet.delete', {'itemId': 'a'});
      expect(book.items, isEmpty);
      expect(
        () => r.perform('wallet.delete', {'itemId': 'a'}),
        throwsArgumentError,
      );
    });

    test('list gives each item with its status', () async {
      final (book, r) = await world();
      await book.save(item('a', until: const CalendarDate(2027, 1, 1)));
      final res = await r.perform('wallet.list', const {});
      expect(
        (res.facts['items']! as List).single,
        containsPair('status', 'expired'),
      );
      expect(res.show, const Presentation(AppScreen.wallet));
    });

    group('WAL-02, WAL-07 find', () {
      test('one match opens it', () async {
        final (book, r) = await world();
        await book.save(item('a', title: 'Shinkansen Tokyo-Kyoto'));
        await book.save(
          item('b', title: 'Louvre entry', kind: WalletKind.pass),
        );
        final res = await r.perform('wallet.find', {'query': 'my kyoto train'});
        expect(res.show, const Presentation(AppScreen.walletItem, id: 'a'));
        expect(res.facts['found'], 1);
      });

      test('two passengers: both returned to ask which, none opened', () async {
        final (book, r) = await world();
        await book.save(item('a', title: 'Train', holder: 'Ana'));
        await book.save(item('b', title: 'Train', holder: 'Ben'));
        final both = await r.perform('wallet.find', {'query': 'train ticket'});
        expect(both.show, const Presentation(AppScreen.wallet));
        expect(both.facts['found'], 2);
        final ben = await r.perform('wallet.find', {'query': "Ben's train"});
        expect(ben.show, const Presentation(AppScreen.walletItem, id: 'b'));
      });

      test(
        'today\'s ticket is opened, tomorrow\'s stays in the list',
        () async {
          final (book, r) = await world();
          const tomorrow = CalendarDate(2027, 4, 16);
          await book.save(
            item('t2', title: 'Train 09:00', from: tomorrow, until: tomorrow),
          );
          await book.save(
            item('t1', title: 'Train 18:10', from: today, until: today),
          );
          final res = await r.perform('wallet.find', {'query': 'train ticket'});
          expect(res.show, const Presentation(AppScreen.walletItem, id: 't1'));
          // Two tickets both for today: still asked which.
          await book.save(
            item('t3', title: 'Train 20:00', from: today, until: today),
          );
          final two = await r.perform('wallet.find', {'query': 'train ticket'});
          expect(two.show, const Presentation(AppScreen.wallet));
          expect(two.facts['found'], 2);
        },
      );

      test('a valid item wins over an expired one of the same name', () async {
        final (book, r) = await world();
        await book.save(
          item(
            'old',
            title: 'Museum pass',
            until: const CalendarDate(2027, 1, 1),
          ),
        );
        await book.save(item('new', title: 'Museum pass'));
        final res = await r.perform('wallet.find', {'query': 'museum pass'});
        expect(res.show, const Presentation(AppScreen.walletItem, id: 'new'));
      });

      test('an expired item alone is opened and reported expired', () async {
        final (book, r) = await world();
        await book.save(
          item(
            'old',
            title: 'Museum pass',
            until: const CalendarDate(2027, 1, 1),
          ),
        );
        final res = await r.perform('wallet.find', {'query': 'museum'});
        expect(res.show, const Presentation(AppScreen.walletItem, id: 'old'));
        expect(res.facts['item'], containsPair('status', 'expired'));
      });

      test('languages written without spaces still match', () async {
        final (book, r) = await world();
        await book.save(item('a', title: '東京から京都の新幹線'));
        await book.save(item('b', title: 'ルーヴル美術館'));
        await book.save(item('c', title: 'ตั๋วรถไฟไปเชียงใหม่'));
        final ja = await r.perform('wallet.find', {'query': '京都の切符'});
        expect(ja.show, const Presentation(AppScreen.walletItem, id: 'a'));
        final th = await r.perform('wallet.find', {'query': 'ตั๋วรถไฟ'});
        expect(th.show, const Presentation(AppScreen.walletItem, id: 'c'));
        final de = await r.perform('wallet.find', {'query': 'Zugticket'});
        expect(de.facts['found'], 0, reason: 'spaced scripts match words only');
      });

      test('nothing matching opens the wallet', () async {
        final (book, r) = await world();
        await book.save(item('a', title: 'Train'));
        final res = await r.perform('wallet.find', {'query': 'hotel'});
        expect(
          (res.facts['found'], res.show),
          (0, const Presentation(AppScreen.wallet)),
        );
      });
    });
  });

  group('screens', () {
    setUp(() => walletToday = () => today);
    tearDown(
      () => walletToday = () => CalendarDate.fromDateTime(DateTime.now()),
    );

    Future<WalletBook> show(
      WidgetTester tester, {
      List<WalletItem> items = const [],
      double width = 400,
      double scale = 1,
    }) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final book = await WalletBook.load(photos: MemoryPhotos());
      for (final i in items) {
        await book.save(i);
      }
      phoneSurface(tester, width: width, height: 860);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: await currentSettings(),
          book: await currentBook(),
          medication: await currentMedication(),
          wallet: book,
          home: Scaffold(
            body: WalletScreen(picker: (source) async => '/tmp/picked.jpg'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return book;
    }

    testWidgets('empty: says what to add', (tester) async {
      await show(tester);
      expect(find.byKey(const Key('wallet-empty')), findsOneWidget);
      expect(find.byKey(const Key('wallet-add')), findsOneWidget);
    });

    testWidgets('add: photo, name and dates, then the item is shown', (
      tester,
    ) async {
      final book = await show(tester);
      await tester.tap(find.byKey(const Key('wallet-add')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('wallet-privacy')), findsOneWidget);
      await scrollAndTap(tester, const Key('wallet-save'));
      await tester.pumpAndSettle();
      expect(find.text('Give it a name.'), findsOneWidget);
      expect(book.items, isEmpty);
      await tester.tap(find.byKey(const Key('wallet-photo-choose')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('wallet-title')), 'Louvre');
      await tester.enterText(find.byKey(const Key('wallet-holder')), 'Ana');
      await scrollAndTap(tester, const Key('wallet-save'));
      await tester.pumpAndSettle();
      final saved = book.items.single;
      expect((saved.title, saved.holder), ('Louvre', 'Ana'));
      expect(saved.photo, isNotNull, reason: 'the original photo is kept');
      expect(find.byType(WalletItemView), findsOneWidget);
      expect(find.text('For Ana'), findsOneWidget);
    });

    testWidgets('sections keep expired items apart, marked expired', (
      tester,
    ) async {
      await show(
        tester,
        items: [
          item('a', title: 'Train today', from: today, until: today),
          item('b', title: 'Hotel', from: const CalendarDate(2027, 5, 1)),
          item('c', title: 'Old pass', until: const CalendarDate(2027, 4, 14)),
        ],
      );
      Finder inSection(String s, String title) => find.descendant(
        of: find.byKey(Key('wallet-section-$s')),
        matching: find.text(title),
      );
      expect(inSection('ready', 'Train today'), findsOneWidget);
      expect(inSection('upcoming', 'Hotel'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byKey(const Key('wallet-section-past')),
        100,
      );
      expect(inSection('past', 'Old pass'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const Key('wallet-item-c')),
          matching: find.text('Expired'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('an expired item says so above and across its photo', (
      tester,
    ) async {
      await show(
        tester,
        items: [
          item(
            'c',
            title: 'Old pass',
            until: const CalendarDate(2027, 4, 14),
            photo: 'c.jpg',
          ),
        ],
      );
      await tester.tap(find.byKey(const Key('wallet-item-c')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('wallet-banner-expired')), findsOneWidget);
      expect(find.textContaining('Not valid any more'), findsOneWidget);
      expect(find.byKey(const Key('wallet-expired-stripe')), findsOneWidget);
      expect(find.text('Valid'), findsNothing);
      expect(
        tester.widget<Text>(find.byKey(const Key('wallet-dates'))).data,
        startsWith('Until '),
        reason: 'only a last day: "Until <date>"',
      );
      expect(find.byKey(const Key('wallet-mark-used')), findsNothing);
      // The stand-in photo has no file, so it draws nothing to tap on.
      tester.widget<InkWell>(find.byKey(const Key('wallet-photo'))).onTap!();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('wallet-photo-full')), findsOneWidget);
      expect(find.byKey(const Key('wallet-expired-stripe')), findsOneWidget);
    });

    testWidgets('mark used, edit and delete go through the actions', (
      tester,
    ) async {
      final book = await show(tester, items: [item('a', title: 'Train')]);
      await tester.tap(find.byKey(const Key('wallet-item-a')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('wallet-mark-used'));
      await tester.pumpAndSettle();
      expect(book.item('a')!.used, isTrue);
      expect(find.byKey(const Key('wallet-banner-used')), findsOneWidget);
      await tester.tap(find.byKey(const Key('wallet-edit')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('wallet-title')), 'Train 2');
      await scrollAndTap(tester, const Key('wallet-save'));
      await tester.pumpAndSettle();
      expect(book.item('a')!.title, 'Train 2');
      expect(book.item('a')!.used, isTrue, reason: 'editing keeps used');
      await tester.tap(find.byKey(const Key('wallet-edit')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('wallet-delete')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('wallet-confirm-delete')));
      await tester.pumpAndSettle();
      expect(book.items, isEmpty);
      expect(find.byKey(const Key('wallet-empty')), findsOneWidget);
    });

    testWidgets('dates are chosen and cleared in the editor', (tester) async {
      await show(tester);
      await tester.tap(find.byKey(const Key('wallet-add')));
      await tester.pumpAndSettle();
      expect(find.text('No dates set'), findsOneWidget);
      await scrollAndTap(tester, const Key('wallet-choose-dates'));
      await tester.pumpAndSettle();
      expect(find.byType(DateRangePickerDialog), findsOneWidget);
      Navigator.of(tester.element(find.byType(DateRangePickerDialog))).pop(
        DateTimeRange(start: DateTime(2027, 4, 15), end: DateTime(2027, 4, 18)),
      );
      await tester.pumpAndSettle();
      expect(find.text('No dates set'), findsNothing);
      await scrollAndTap(tester, const Key('wallet-clear-dates'));
      await tester.pumpAndSettle();
      expect(find.text('No dates set'), findsOneWidget);
    });

    testWidgets('a narrow phone at 2x text: nothing overflows', (tester) async {
      await show(
        tester,
        width: 320,
        scale: 2,
        items: [
          item(
            'a',
            title: 'Shinkansen Tokyo to Kyoto, reserved',
            holder: 'Anastasia Konstantinopoulou',
            from: today,
            until: const CalendarDate(2027, 4, 20),
          ),
        ],
      );
      expect(tester.takeException(), isNull);
      await scrollAndTap(tester, const Key('wallet-item-a'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.byKey(const Key('wallet-edit')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
