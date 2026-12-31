/// A ticket shared or opened into TravelBuddy lands on the Wallet's add
/// screen with its picture (Abhishek, 31-Dec-2026).
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/wallet/incoming_tickets.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';

import '../helpers.dart';
import 'wallet_test.dart' show MemoryPhotos;

class FakeIncoming implements IncomingTickets {
  final waiting = <String>[];
  final _arrived = StreamController<void>.broadcast();
  @override
  Future<List<String>> take() async {
    final out = List<String>.of(waiting);
    waiting.clear();
    return out;
  }

  @override
  Stream<void> get arrived => _arrived.stream;
  void arrive(String path) {
    waiting.add(path);
    _arrived.add(null);
  }
}

void main() {
  setUp(useDiskRegistry);
  tearDown(() => incomingTickets = null);

  testWidgets('a boarding pass shared into the app opens the Wallet with its '
      'picture, which is copied in and the temporary file removed', (
    tester,
  ) async {
    phoneSurface(tester);
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    late WalletBook wallet;
    late File first, second;
    final fake = FakeIncoming();
    await tester.runAsync(() async {
      wallet = await WalletBook.load(photos: MemoryPhotos());
      final dir = await Directory.systemTemp.createTemp('incoming');
      first = File('${dir.path}/ticket-1.jpg')..writeAsBytesSync([1, 2, 3]);
      second = File('${dir.path}/ticket-2.jpg')..writeAsBytesSync([4, 5, 6]);
    });
    fake.waiting.add(first.path); // it started the app
    incomingTickets = fake;
    final settings = await freshSettings();
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: await currentMedication(),
        wallet: wallet,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(WalletEditorScreen), findsOneWidget);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(
      first.existsSync(),
      isFalse,
      reason: 'the temporary copy is removed',
    );
    await tester.enterText(
      find.byKey(const Key('wallet-title')),
      'IndiGo 6E 6437',
    );
    await scrollAndTap(tester, const Key('wallet-save'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(wallet.items.single.title, 'IndiGo 6E 6437');
    expect(
      wallet.items.single.photo,
      isNotNull,
      reason: 'kept as the original',
    );

    // Another arrives while the app is open.
    fake.arrive(second.path);
    await tester.pumpAndSettle();
    expect(find.byType(WalletEditorScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(wallet.items, hasLength(1), reason: 'nothing saved unless asked');
  });

  testWidgets('without the phone side nothing opens', (tester) async {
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
    expect(find.byType(WalletEditorScreen), findsNothing);
  });

  test('the phone channel: takes what is waiting, hears arrivals, and '
      'copes with a phone that does not answer', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    const channel = MethodChannel('travelbuddy/incoming');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'take');
      return ['/tmp/incoming/ticket-1.jpg'];
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final phone = PhoneIncomingTickets();
    expect(await phone.take(), ['/tmp/incoming/ticket-1.jpg']);
    final heard = phone.arrived.first;
    await messenger.handlePlatformMessage(
      'travelbuddy/incoming',
      const StandardMethodCodec().encodeMethodCall(const MethodCall('arrived')),
      (_) {},
    );
    await heard;
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => throw PlatformException(code: 'none'),
    );
    expect(await phone.take(), isEmpty);
  });
}
