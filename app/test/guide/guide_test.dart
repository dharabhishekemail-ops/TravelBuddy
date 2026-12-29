/// WP-28 (HUM-01, CON-01) and WP-29 (UXQ-01): the guide preview with its
/// lip-sync timing, and the direction-B shell and Today screen.
library;

import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/guide/guide_face.dart';
import 'package:travelbuddy/guide/guide_name.dart';
import 'package:travelbuddy/guide/guide_screen.dart';
import 'package:travelbuddy/guide/guide_voice.dart';
import 'package:travelbuddy/guide/visemes.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/l10n/app_localizations.dart';
import 'package:travelbuddy/kids/child_card_screens.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/settings/app_settings.dart';
import 'package:travelbuddy/theme/fonts.dart';
import 'package:travelbuddy/theme/tb_theme.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/trips/trip_editor.dart';

import '../helpers.dart';

/// A voice that speaks only when the test says so.
class FakeVoice implements GuideVoice {
  FakeVoice({this.languages = const {'en-US', 'en', 'ja'}});

  final Set<String> languages;
  String? text;
  String? tag;
  void Function(int start, int end)? word;
  VoidCallback? done;
  int stops = 0;

  @override
  Future<bool> canSpeak(String languageTag) async =>
      languages.contains(languageTag);

  @override
  Future<void> speak(
    String text,
    String languageTag, {
    required void Function(int start, int end) onWord,
    required VoidCallback onDone,
  }) async {
    this.text = text;
    tag = languageTag;
    word = onWord;
    done = onDone;
  }

  @override
  Future<void> stop() async {
    stops++;
    final d = done;
    done = null;
    d?.call();
  }
}

class FakeClock {
  DateTime now = DateTime.utc(2027, 1, 1, 12);
  DateTime call() => now;
}

Viseme mouthOf(WidgetTester tester) =>
    tester.widget<GuideFace>(find.byKey(const Key('guide-face'))).mouth;

Future<void> showGuide(
  WidgetTester tester,
  GuideVoice voice, {
  DateTime Function()? clock,
  Locale locale = const Locale('en'),
}) async {
  phoneSurface(tester, height: 1400);
  await tester.pumpWidget(
    localized(
      GuideScreen(voice: voice, clock: clock ?? DateTime.now),
      locale: locale,
    ),
  );
  await tester.pump();
}

void main() {
  setUp(useDiskRegistry);

  group('mouth shapes', () {
    test('Latin letters follow their sounds; repeats merge', () {
      expect(visemesForWord('map'), [
        Viseme.closed,
        Viseme.open,
        Viseme.closed,
      ]);
      expect(visemesForWord('food'), [Viseme.teeth, Viseme.round]);
      expect(visemesForWord('Hello!'), [Viseme.wide, Viseme.round]);
      expect(visemesForWord('café'), [Viseme.open, Viseme.teeth, Viseme.wide]);
    });

    test('Japanese kana follow their vowels, in hiragana and katakana', () {
      expect(visemesForWord('こんにちは'), [
        Viseme.round,
        Viseme.closed,
        Viseme.wide,
        Viseme.open,
      ]);
      expect(visemesForWord('コンニチハ'), visemesForWord('こんにちは'));
    });

    test('other scripts alternate, and a word with letters always moves', () {
      expect(visemesForWord('ভ্রমণ'), isNotEmpty);
      expect(visemesForWord('你好'), [Viseme.open, Viseme.wide]);
      expect(visemesForWord('st'), [Viseme.open]);
      expect(visemesForWord('123 ...'), isEmpty);
    });

    test('the timeline spreads a word\'s shapes over the time it takes', () {
      final t0 = DateTime.utc(2027);
      Duration ms(int n) => Duration(milliseconds: n);
      final line = VisemeTimeline();
      expect(line.at(t0), Viseme.rest);
      // "map": closed, open, closed over about 210 ms (3 letters x 70 ms).
      line.startWord('map', t0);
      expect(line.at(t0), Viseme.closed);
      expect(line.at(t0.add(ms(100))), Viseme.open);
      expect(line.at(t0.add(ms(180))), Viseme.closed);
      expect(line.at(t0.add(ms(215))), Viseme.rest);
      expect(line.at(t0.subtract(const Duration(seconds: 1))), Viseme.rest);
      // A long word keeps the lips moving for its whole length, never closing
      // after the first shapes while the voice still speaks.
      line.startWord('beautiful', t0); // 9 letters: 630 ms
      final shapes = visemesForWord('beautiful');
      for (var t = 0; t < 630; t += 20) {
        expect(line.at(t0.add(ms(t))), isNot(Viseme.rest), reason: '$t ms');
      }
      expect(line.at(t0.add(ms(640))), Viseme.rest);
      expect(shapes.length, greaterThan(2));
      // A length the engine knows wins over the estimate.
      line.startWord('map', t0, length: ms(600));
      expect(line.at(t0.add(ms(300))), Viseme.open);
      line.stop();
      expect(line.at(t0), Viseme.rest);
    });

    test('word lengths and the timing estimate for silent engines', () {
      expect(spokenLength('a'), const Duration(milliseconds: 180));
      expect(spokenLength('trip'), const Duration(milliseconds: 280));
      expect(spokenLength('x' * 40), const Duration(milliseconds: 900));
      final words = estimateWords('Hello! I am Lina, your guide.');
      expect([for (final w in words) w.start], [0, 7, 9, 12, 18, 23]);
      expect(words.first.at, Duration.zero);
      // After "Hello!" a full-stop pause; after "Lina," a shorter one.
      expect(
        words[1].at,
        spokenLength('Hello!') + const Duration(milliseconds: 360),
      );
      final afterLina = words[4].at - words[3].at;
      expect(
        afterLina,
        spokenLength('Lina,') + const Duration(milliseconds: 210),
      );
      expect(estimateWords('   '), isEmpty);
    });
  });

  group('face', () {
    testWidgets('it blinks now and then, and holds still with reduced motion', (
      tester,
    ) async {
      final face = GuideFace(mouth: Viseme.open, random: Random(1));
      await tester.pumpWidget(localized(face));
      String shown() =>
          (tester.widget<Image>(find.byType(Image)).image as AssetImage)
              .assetName;
      // No mouth pictures: the portrait stays at rest while she speaks.
      expect(shown(), 'assets/guide/guide1/rest.jpg');
      // Within the first blink window the eyes close, then open again.
      await tester.pump(const Duration(seconds: 5, milliseconds: 1));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pump(const Duration(seconds: 6));

      await tester.pumpWidget(
        localized(
          MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: face,
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 10));
      expect(tester.takeException(), isNull);
      // Unmounting cancels every timer.
      await tester.pumpWidget(const SizedBox());
    });

    test('the guide has one picture per mouth shape, and a blink', () {
      const look = PhotoAppearance();
      expect(look.assetFor(Viseme.open, false), 'assets/guide/guide1/open.jpg');
      expect(look.assetFor(Viseme.rest, true), 'assets/guide/guide1/blink.jpg');
      expect(
        look.assetFor(Viseme.round, true),
        'assets/guide/guide1/round.jpg',
        reason: 'a blink shows only with the mouth at rest',
      );
      final pubspec = File('pubspec.yaml').readAsStringSync();
      expect(pubspec, contains('- assets/guide/guide1/'));
      expect(look.assets, hasLength(Viseme.values.length + 1));
      var total = 0;
      for (final a in look.assets) {
        final f = File(a);
        expect(f.existsSync(), isTrue, reason: a);
        // Small, so the app stays quick to download.
        expect(f.lengthSync(), lessThan(120 * 1024), reason: a);
        total += f.lengthSync();
      }
      expect(total, lessThan(700 * 1024));
    });

    testWidgets('the guide blinks; no mouth pictures, a voice level instead', (
      tester,
    ) async {
      String shown() =>
          (tester.widget<Image>(find.byType(Image)).image as AssetImage)
              .assetName;
      // A still portrait never swaps mouth pictures (horrible lip-sync,
      // 29-Dec-2026); while talking, the voice level shows on it instead.
      double opacity() => tester
          .widget<AnimatedOpacity>(find.byKey(const Key('guide-voice-level')))
          .opacity;
      for (final v in Viseme.values) {
        await tester.pumpWidget(
          localized(GuideFace(mouth: v, talking: true, random: Random(1))),
        );
        expect(shown(), 'assets/guide/guide1/rest.jpg');
        expect(opacity(), v == Viseme.rest ? 0 : 1, reason: '$v');
      }
      // Not talking (Today): no voice mark at all.
      await tester.pumpWidget(
        localized(GuideFace(mouth: Viseme.open, random: Random(1))),
      );
      expect(find.byKey(const Key('guide-voice-level')), findsNothing);
      await tester.pumpWidget(
        localized(GuideFace(mouth: Viseme.rest, random: Random(1))),
      );
      // A blink comes within 5 s and lasts a moment.
      var blinked = false;
      for (var i = 0; i < 110 && !blinked; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        blinked = shown() == 'assets/guide/guide1/blink.jpg';
      }
      expect(blinked, isTrue);
      await tester.pump(const Duration(milliseconds: 150));
      expect(shown(), 'assets/guide/guide1/rest.jpg');
      await tester.pumpWidget(const SizedBox());
    });
  });

  group('Lina', () {
    test('her name is written in the script of the app language', () {
      expect(guideName(const Locale('en')), 'Lina');
      expect(guideName(const Locale('de')), 'Lina');
      expect(guideName(const Locale('ja')), 'リナ');
      expect(guideName(const Locale('ko')), '리나');
      expect(guideName(const Locale('bn')), 'লিনা');
      expect(
        guideName(
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        ),
        '莉娜',
      );
      final ja = lookupAppLocalizations(const Locale('ja'));
      expect(ja.guideGreeting(guideName(const Locale('ja'))), contains('リナ'));
      expect(ja.navTalk('リナ'), contains('リナ'));
    });
  });

  group('guide pictures', () {
    testWidgets('Today loads two pictures; the guide screen loads all', (
      tester,
    ) async {
      final look = PreloadLog();
      await tester.pumpWidget(
        localized(GuideFace(mouth: Viseme.rest, appearance: look)),
      );
      expect(look.calls, [false]);
      await tester.pumpWidget(
        localized(
          GuideFace(mouth: Viseme.rest, appearance: look, talking: true),
        ),
      );
      expect(look.calls, [false, true], reason: 'a change loads again');
      final other = PreloadLog();
      await tester.pumpWidget(
        localized(
          GuideFace(mouth: Viseme.rest, appearance: other, talking: true),
        ),
      );
      expect(other.calls, [true]);
      await tester.pumpWidget(const SizedBox());

      final shown = PreloadLog();
      await tester.pumpWidget(
        localized(GuideScreen(voice: FakeVoice(), appearance: shown)),
      );
      expect(shown.calls, [true]);
      await tester.pumpWidget(const SizedBox());
      expect(const PhotoAppearance().stillAssets, [
        'assets/guide/guide1/rest.jpg',
        'assets/guide/guide1/blink.jpg',
      ]);
    });

    testWidgets('a picture that cannot load falls back to the resting face', (
      tester,
    ) async {
      const look = PhotoAppearance(folder: 'assets/guide/none');
      await tester.pumpWidget(
        localized(GuideFace(mouth: Viseme.open, appearance: look)),
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await tester.pump();
      final names = tester
          .widgetList<Image>(find.byType(Image))
          .map((i) => (i.image as AssetImage).assetName)
          .toList();
      expect(names, contains('assets/guide/none/rest.jpg'));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  });

  group('guide preview', () {
    testWidgets(
      'a voice that reports no words still moves the lips, by estimate',
      (tester) async {
        final voice = FakeVoice();
        final clock = FakeClock();
        await showGuide(tester, voice, clock: clock.call);
        await tester.tap(find.byKey(const Key('guide-hear')));
        await tester.pump();
        // The voice speaks but never says which word: after a short wait the
        // face follows the estimate.
        final seen = <Viseme>{};
        for (var i = 0; i < 90; i++) {
          clock.now = clock.now.add(const Duration(milliseconds: 33));
          await tester.pump(const Duration(milliseconds: 33));
          seen.add(mouthOf(tester));
        }
        expect(
          seen.difference({Viseme.rest}),
          isNotEmpty,
          reason: 'the lips moved',
        );
        // A real word event takes over from the estimate at once.
        voice.word!(0, 6); // "Hello!"
        await tester.pump();
        expect(mouthOf(tester), Viseme.wide);
        clock.now = clock.now.add(const Duration(seconds: 3));
        await tester.pump(const Duration(milliseconds: 33));
        expect(
          mouthOf(tester),
          Viseme.rest,
          reason: 'no estimate after real words',
        );
        await voice.stop();
        await tester.pump();
        expect(mouthOf(tester), Viseme.rest);
        await tester.pumpWidget(const SizedBox());
      },
    );

    testWidgets('the guide speaks the greeting with captions and moving lips', (
      tester,
    ) async {
      final voice = FakeVoice();
      final clock = FakeClock();
      await showGuide(tester, voice, clock: clock.call);
      const greeting =
          "Hello! I'm Lina, your AI guide. I'll help you find your way, talk with people and stay safe on your trip.";
      expect(find.text(greeting), findsOneWidget);
      expect(find.byKey(const Key('guide-note')), findsOneWidget);
      expect(find.text('Lina · AI guide'), findsOneWidget);
      expect(mouthOf(tester), Viseme.rest);

      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(voice.text, greeting);
      expect(voice.tag, 'en');
      expect(find.text('Stop'), findsOneWidget);

      // The engine says "Hello!"; the first shape shows at once.
      voice.word!(0, 6);
      await tester.pump();
      expect(mouthOf(tester), Viseme.wide);
      final caption = tester.widget<RichText>(
        find.descendant(
          of: find.byKey(const Key('guide-caption')),
          matching: find.byType(RichText),
        ),
      );
      // The word being spoken is underlined in the caption.
      String? underlined;
      caption.text.visitChildren((span) {
        if (span is TextSpan &&
            span.style?.decoration == TextDecoration.underline) {
          underlined = span.text;
          return false;
        }
        return true;
      });
      expect(underlined, 'Hello!');
      // The word's two shapes share its length (about 350 ms for "Hello!"):
      // the second half shows the next shape; then rest once it is over.
      clock.now = clock.now.add(const Duration(milliseconds: 200));
      await tester.pump(const Duration(milliseconds: 34));
      expect(mouthOf(tester), Viseme.round);
      clock.now = clock.now.add(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 34));
      expect(mouthOf(tester), Viseme.rest);
      // An impossible range from the engine is ignored.
      voice.word!(5, 999);
      await tester.pump();
      expect(mouthOf(tester), Viseme.rest);

      voice.done!();
      await tester.pump();
      expect(find.text('Hear your guide'), findsOneWidget);
      expect(find.text(greeting), findsOneWidget);
    });

    testWidgets('Stop ends the speech and the lips rest', (tester) async {
      final voice = FakeVoice();
      await showGuide(tester, voice);
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      voice.word!(0, 6);
      await tester.pump();
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(voice.stops, 1);
      expect(mouthOf(tester), Viseme.rest);
      expect(find.text('Hear your guide'), findsOneWidget);
    });

    testWidgets('a phone without the language speaks English and says so', (
      tester,
    ) async {
      final voice = FakeVoice(languages: {'en-US'});
      await showGuide(tester, voice, locale: const Locale('th'));
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(voice.tag, 'en-US');
      expect(voice.text, startsWith('Hello!'));
      expect(find.byKey(const Key('guide-fallback')), findsOneWidget);
      voice.done!();
      await tester.pump();
    });

    testWidgets('leaving while the guide speaks stops the voice', (
      tester,
    ) async {
      final voice = FakeVoice();
      await showGuide(tester, voice);
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      await tester.pumpWidget(const SizedBox());
      expect(voice.stops, 1);
    });

    test('the phone voice reports no language when the engine fails', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      const channel = MethodChannel('flutter_tts');
      final calls = <String>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call.method);
            if (call.method == 'isLanguageAvailable') {
              return call.arguments == 'ja-JP';
            }
            if (call.method == 'speak') throw PlatformException(code: 'x');
            return 1;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      final voice = TtsGuideVoice();
      expect(await voice.canSpeak('ja-JP'), isTrue);
      expect(await voice.canSpeak('xx'), isFalse);
      var done = 0;
      await voice.speak('Hi', 'ja-JP', onWord: (_, _) {}, onDone: () => done++);
      expect(done, 1, reason: 'a failed speak ends the speech once');
      await voice.stop();
      expect(done, 1);
      expect(calls, containsAll(['setLanguage', 'speak', 'stop']));
    });
  });

  group('direction B', () {
    testWidgets('the talk button opens the guide; the gear opens More', (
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
      expect(find.text('Today'), findsWidgets);
      await tester.tap(find.byKey(const Key('tab-guide')));
      await tester.pumpAndSettle();
      expect(find.byType(GuideScreen), findsOneWidget);
      Navigator.of(tester.element(find.byType(GuideScreen))).pop();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('tab-more')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('more-settings')), findsOneWidget);
    });

    testWidgets(
      'Today without a trip offers to start one and opens the tools',
      (tester) async {
        SharedPreferences.setMockInitialValues({'welcome.seen': true});
        phoneSurface(tester);
        await tester.pumpWidget(
          TravelBuddyApp(
            settings: await currentSettings(),
            book: await currentBook(),
            medication: await currentMedication(),
            childCards: await ChildCardBook.load(),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Where are we going?'), findsOneWidget);
        await scrollAndTap(tester, const Key('today-primary'));
        await tester.pumpAndSettle();
        expect(find.byType(TripEditorScreen), findsOneWidget);
        Navigator.of(tester.element(find.byType(TripEditorScreen))).pop();
        await tester.pumpAndSettle();

        for (final (key, type) in [
          ('today-hear', GuideScreen),
          ('today-guide', GuideScreen),
          ('today-medicine', MedicationListScreen),
          ('today-child-cards', ChildCardListScreen),
        ]) {
          await scrollAndTap(tester, Key(key));
          await tester.pumpAndSettle();
          expect(find.byType(type), findsOneWidget, reason: key);
          Navigator.of(tester.element(find.byType(type))).pop();
          await tester.pumpAndSettle();
        }
      },
    );

    testWidgets('the app starts at night; light is a choice', (tester) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      expect(settings.themeMode, ThemeMode.dark);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: await currentBook(),
          medication: await currentMedication(),
        ),
      );
      await tester.pumpAndSettle();
      final context = tester.element(find.byKey(const Key('ai-disclosure')));
      expect(Theme.of(context).brightness, Brightness.dark);
      expect(Theme.of(context).scaffoldBackgroundColor, TbColors.night);
      await settings.setThemeMode(ThemeMode.light);
      await tester.pumpAndSettle();
      expect(
        Theme.of(tester.element(find.byKey(const Key('ai-disclosure'))))
            .brightness,
        Brightness.light,
      );
      final reloaded = await AppSettings.load();
      expect(reloaded.themeMode, ThemeMode.light);
      expect(tbLightTheme().textTheme.headlineMedium?.fontFamily, 'Fraunces');
      expect(tbDarkTheme().textTheme.bodyMedium?.fontFamily, 'Inter');
    });

    test('the bundled fonts\' licences reach the licence page', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      registerFontLicences();
      final names = <String>[];
      await for (final entry in LicenseRegistry.licenses) {
        names.addAll(entry.packages);
      }
      expect(names, containsAll(['Inter', 'Fraunces', 'Unicode CLDR']));
    });
  });

  group('review round 1', () {
    test(
      'H1 the photo sweep spares new photos and asks about use live',
      () async {
        final root = Directory.systemTemp.createTempSync('photos');
        addTearDown(() => root.deleteSync(recursive: true));
        final dir = Directory('${root.path}/child_cards')..createSync();
        final before = DateTime.now();
        final old = DateTime.now().subtract(const Duration(days: 1));
        final orphan = File('${dir.path}/orphan.jpg')
          ..writeAsStringSync('x')
          ..setLastModifiedSync(old);
        final used = File('${dir.path}/used.jpg')
          ..writeAsStringSync('x')
          ..setLastModifiedSync(old);
        final fresh = File('${dir.path}/fresh.jpg')
          ..writeAsStringSync('x')
          ..setLastModifiedSync(before.add(const Duration(seconds: 5)));
        final store = FilePhotoStore(root: () async => root);
        // Cards hold file names; the sweep asks by name.
        await store.sweep((name) => name == 'used.jpg', before);
        expect(orphan.existsSync(), isFalse);
        expect(used.existsSync(), isTrue);
        expect(
          fresh.existsSync(),
          isTrue,
          reason: 'kept after the app started',
        );
        // keep() copies into the same folder.
        final src = File('${root.path}/picked.jpg')..writeAsStringSync('y');
        final kept = await store.keep(src.path, 'card');
        expect(kept, isNot(contains('/')), reason: 'a name, not a path');
        final file = File(store.fileFor(kept)!);
        expect(file.existsSync(), isTrue);
        await store.remove(kept);
        expect(file.existsSync(), isFalse);
        await store.remove(kept);
      },
    );

    test('H2 a speak stopped while it sets up never starts talking', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      const channel = MethodChannel('flutter_tts');
      final gate = Completer<void>();
      final calls = <String>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call.method);
            if (call.method == 'setLanguage') await gate.future;
            return 1;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      final voice = TtsGuideVoice();
      var done = 0;
      final speaking = voice.speak(
        'Hi',
        'en-US',
        onWord: (_, _) {},
        onDone: () => done++,
      );
      await voice.stop();
      gate.complete();
      await speaking;
      expect(calls, isNot(contains('speak')));
      expect(done, 1);
    });

    test('H4 an utterance the engine refuses ends the speech', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      const channel = MethodChannel('flutter_tts');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            channel,
            (call) async => call.method == 'speak' ? 0 : 1,
          );
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      var done = 0;
      await TtsGuideVoice().speak(
        'Hi',
        'en-US',
        onWord: (_, _) {},
        onDone: () => done++,
      );
      expect(done, 1);
    });

    testWidgets('H3 a double tap on Hear speaks once', (tester) async {
      final voice = SlowVoice();
      await showGuide(tester, voice);
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      voice.gate.complete();
      await tester.pump();
      await tester.pump();
      expect(voice.speaks, 1);
      voice.done!();
      await tester.pump();
    });

    testWidgets('H6 no voice at all says so and speaks nothing', (
      tester,
    ) async {
      final voice = FakeVoice(languages: {});
      await showGuide(tester, voice);
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(voice.text, isNull);
      expect(find.byKey(const Key('guide-no-voice')), findsOneWidget);
      expect(find.byKey(const Key('guide-fallback')), findsNothing);
      expect(find.text('Hear your guide'), findsOneWidget);
    });

    testWidgets('H6 English without "en" but with en-US claims no fallback', (
      tester,
    ) async {
      final voice = FakeVoice(languages: {'en-US'});
      await showGuide(tester, voice);
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(voice.tag, 'en-US');
      expect(find.byKey(const Key('guide-fallback')), findsNothing);
      voice.done!();
      await tester.pump();
    });

    testWidgets('H5 Today with trips but none active asks which one', (
      tester,
    ) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      final book = await currentBook();
      final t = await book.createTrip(title: 'Kyoto', destination: 'JP');
      await book.setActive(null);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Which trip are we on?'), findsOneWidget);
      expect(find.text('Where are we going?'), findsNothing);
      await scrollAndTap(tester, const Key('today-primary'));
      await tester.pumpAndSettle();
      expect(find.byKey(Key('trip-activate-${t.id}')), findsOneWidget);
      expect(
        TripScope.of(tester.element(find.byType(Scaffold).first)).active,
        isNull,
      );
    });

    testWidgets('H7 the middle button promises a preview, read once', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      phoneSurface(tester);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: await freshSettings(),
          book: await currentBook(),
          medication: await currentMedication(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Meet Lina'), findsWidgets);
      expect(
        find.bySemanticsLabel(RegExp('Meet Lina.*Meet Lina')),
        findsNothing,
        reason: 'never read twice',
      );
      expect(find.bySemanticsLabel(RegExp('Talk')), findsNothing);
      semantics.dispose();
    });

    test('H8 Vietnamese and Turkish vowels move the lips as vowels', () {
      expect(visemesForWord('hướng'), [Viseme.round]);
      expect(visemesForWord('ơi'), [Viseme.round, Viseme.wide]);
      expect(visemesForWord('ırmak'), [
        Viseme.wide,
        Viseme.closed,
        Viseme.open,
      ]);
      expect(visemesForWord('año'), [Viseme.open, Viseme.round]);
      expect(visemesForWord('ß'), [Viseme.open], reason: 'a consonant word');
    });

    testWidgets('H9 a hidden face does not blink', (tester) async {
      final look = RecordingAppearance();
      await tester.pumpWidget(
        localized(
          TickerMode(
            enabled: false,
            child: GuideFace(mouth: Viseme.open, appearance: look),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 20));
      expect(look.closedFrames, everyElement(isFalse));
      // Visible again: it blinks within a few seconds.
      await tester.pumpWidget(
        localized(GuideFace(mouth: Viseme.open, appearance: look)),
      );
      for (var i = 0; i < 120; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(look.closedFrames, contains(isTrue));
      await tester.pumpWidget(const SizedBox());
    });
  });

  group('review round 2', () {
    test(
      'J2 a late cancel from earlier words does not end the new ones',
      () async {
        TestWidgetsFlutterBinding.ensureInitialized();
        const channel = MethodChannel('flutter_tts');
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(channel, (call) async => 1);
        addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
        Future<void> engine(String method) => messenger.handlePlatformMessage(
          'flutter_tts',
          const StandardMethodCodec().encodeMethodCall(MethodCall(method)),
          (_) {},
        );
        final voice = TtsGuideVoice();
        var first = 0;
        var second = 0;
        await voice.speak(
          'One',
          'en-US',
          onWord: (_, _) {},
          onDone: () => first++,
        );
        await engine('speak.onStart');
        await voice.stop();
        expect(first, 1);
        final speaking = voice.speak(
          'Two',
          'en-US',
          onWord: (_, _) {},
          onDone: () => second++,
        );
        // The engine reports the first words' cancel only now.
        await engine('speak.onCancel');
        await speaking;
        expect(second, 0, reason: 'a late cancel belongs to the first words');
        await engine('speak.onStart');
        await engine('speak.onComplete');
        expect(second, 1);
      },
    );

    test(
      'J3 a kept photo is stamped as new, whatever the picked file says',
      () async {
        final root = Directory.systemTemp.createTempSync('photos');
        addTearDown(() => root.deleteSync(recursive: true));
        final src = File('${root.path}/old.jpg')
          ..writeAsStringSync('x')
          ..setLastModifiedSync(DateTime(2020));
        final before = DateTime.now().subtract(const Duration(seconds: 1));
        final store = FilePhotoStore(root: () async => root);
        final kept = await store.keep(src.path, 'c');
        expect(
          File(store.fileFor(kept)!).lastModifiedSync().isAfter(before),
          isTrue,
        );
      },
    );

    testWidgets('J4 Traditional Chinese uses the phone\'s zh-TW voice', (
      tester,
    ) async {
      expect(
        speechTagsFor(
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        ),
        ['zh-TW', 'zh-HK', 'zh-Hant'],
      );
      expect(speechTagsFor(const Locale('zh')), ['zh-CN', 'zh-Hans', 'zh']);
      expect(speechTagsFor(const Locale('ja')), ['ja']);
      final voice = FakeVoice(languages: {'zh-TW', 'en-US'});
      await showGuide(
        tester,
        voice,
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hant',
        ),
      );
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(voice.tag, 'zh-TW');
      expect(find.byKey(const Key('guide-fallback')), findsNothing);
      voice.done!();
      await tester.pump();
    });

    test('J5 every bold or semi-bold text also sets the font weight axis', () {
      for (final f in Directory('lib').listSync(recursive: true)) {
        if (f is! File || !f.path.endsWith('.dart')) continue;
        if (f.path.contains('/l10n/') || f.path.endsWith('tb_theme.dart')) {
          continue;
        }
        final text = f.readAsStringSync();
        for (final m in RegExp('fontWeight:').allMatches(text)) {
          final around = text.substring(
            (m.start - 200).clamp(0, text.length),
            (m.end + 200).clamp(0, text.length),
          );
          expect(
            around.contains('fontVariations') || around.contains('weighted('),
            isTrue,
            reason: '${f.path}: use weighted() so the variable font shows it',
          );
        }
      }
      final style = weighted(const TextStyle(), FontWeight.w600);
      expect(style.fontVariations, [const FontVariation('wght', 600)]);
    });

    testWidgets('J6 the Today face rests while another tab is shown', (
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
      final face = find.byType(GuideFace, skipOffstage: false);
      expect(TickerMode.valuesOf(tester.element(face)).enabled, isTrue);
      await tester.tap(find.byKey(const Key('tab-trip')));
      await tester.pumpAndSettle();
      expect(TickerMode.valuesOf(tester.element(face)).enabled, isFalse);
    });

    testWidgets('J7 a voice that fails to stop never breaks the screen', (
      tester,
    ) async {
      final voice = ThrowingStopVoice();
      await showGuide(tester, voice);
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(find.text('Hear your guide'), findsOneWidget);
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      await tester.pumpWidget(const SizedBox());
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'J8 with reduced motion the screen does not repaint 30 times a second',
      (tester) async {
        Future<int> buildsInOneSecond({required bool still}) async {
          final look = RecordingAppearance();
          final voice = FakeVoice();
          phoneSurface(tester, height: 1400);
          await tester.pumpWidget(
            MediaQuery(
              data: MediaQueryData(disableAnimations: still),
              child: localized(GuideScreen(voice: voice, appearance: look)),
            ),
          );
          await tester.pump();
          await tester.tap(find.byKey(const Key('guide-hear')));
          await tester.pump();
          look.closedFrames.clear();
          for (var i = 0; i < 20; i++) {
            await tester.pump(const Duration(milliseconds: 50));
          }
          final n = look.closedFrames.length;
          voice.done!();
          await tester.pumpWidget(const SizedBox());
          return n;
        }

        expect(await buildsInOneSecond(still: false), greaterThan(15));
        expect(await buildsInOneSecond(still: true), lessThan(3));
      },
    );

    test(
      'J9 っ closes the lips, ー holds the vowel, a written accent adds no shape',
      () {
        expect(visemesForWord('ちょっと'), [
          Viseme.wide,
          Viseme.round,
          Viseme.closed,
          Viseme.round,
        ]);
        expect(visemesForWord('ビール'), [Viseme.wide, Viseme.round]);
        expect(visemesForWord('ヴ'), [Viseme.round]);
        expect(visemesForWord('cafe\u0301'), [
          Viseme.open,
          Viseme.teeth,
          Viseme.wide,
        ]);
      },
    );
  });

  group('review round 3', () {
    test('K1 a stop that finishes late never ends newer words', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      const channel = MethodChannel('flutter_tts');
      final stopping = Completer<void>();
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'stop') await stopping.future;
        return 1;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      Future<void> engine(String method) => messenger.handlePlatformMessage(
        'flutter_tts',
        const StandardMethodCodec().encodeMethodCall(MethodCall(method)),
        (_) {},
      );
      final voice = TtsGuideVoice();
      var first = 0;
      var second = 0;
      await voice.speak(
        'One',
        'en-US',
        onWord: (_, _) {},
        onDone: () => first++,
      );
      final stop = voice.stop();
      final speaking = voice.speak(
        'Two',
        'en-US',
        onWord: (_, _) {},
        onDone: () => second++,
      );
      // The engine reports the first words' end; the stop call itself
      // answers only later.
      await engine('speak.onCancel');
      await speaking;
      stopping.complete();
      await stop;
      expect(first, 1);
      expect(second, 0, reason: 'the late stop belonged to the first words');
    });

    testWidgets('K4 Simplified Chinese prefers the zh-CN voice', (
      tester,
    ) async {
      final voice = FakeVoice(languages: {'zh', 'zh-CN', 'zh-HK'});
      await showGuide(tester, voice, locale: const Locale('zh'));
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(voice.tag, 'zh-CN');
      voice.done!();
      await tester.pump();
    });

    testWidgets('K5 K6 Today says it opens the guide; a double tap opens one', (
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
      expect(
        find.descendant(
          of: find.byKey(const Key('today-hear')),
          matching: find.text('Meet Lina'),
        ),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('tab-guide')));
      await tester.tap(find.byKey(const Key('tab-guide')), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.byType(GuideScreen), findsOneWidget);
      Navigator.of(tester.element(find.byType(GuideScreen))).pop();
      await tester.pumpAndSettle();
      // Closed: it opens again.
      await scrollAndTap(tester, const Key('today-hear'));
      await tester.pumpAndSettle();
      expect(find.byType(GuideScreen), findsOneWidget);
    });
  });

  group('review round 4', () {
    late List<MethodCall> calls;
    late Future<void> Function(String method) engine;
    late Completer<void>? languageGate;

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      calls = [];
      languageGate = null;
      const channel = MethodChannel('flutter_tts');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        final gate = languageGate;
        if (call.method == 'setLanguage' && gate != null) await gate.future;
        return 1;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      engine = (method) => messenger.handlePlatformMessage(
        'flutter_tts',
        const StandardMethodCodec().encodeMethodCall(MethodCall(method)),
        (_) {},
      );
    });

    test('L1 iOS gets other apps\' sound back after a stop', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        final voice = TtsGuideVoice();
        await voice.speak('Hi', 'en-US', onWord: (_, _) {}, onDone: () {});
        await engine('speak.onStart');
        await voice.stop();
        await engine('speak.onCancel');
        await Future<void>.delayed(Duration.zero);
        final release = calls.where((c) => c.method == 'setSharedInstance');
        expect(release, isNotEmpty);
        expect(release.every((c) => c.arguments == false), isTrue);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    test(
      'L2 late start and cancel of stopped words never end newer ones',
      () async {
        final voice = TtsGuideVoice();
        var second = 0;
        await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
        await voice.stop();
        languageGate = Completer<void>();
        final speaking = voice.speak(
          'Two',
          'en-US',
          onWord: (_, _) {},
          onDone: () => second++,
        );
        // The engine reports the first words' start and cancel only now,
        // while the second ones are still being set up.
        await engine('speak.onStart');
        await engine('speak.onCancel');
        languageGate!.complete();
        await speaking;
        expect(second, 0);
        await engine('speak.onStart');
        await engine('speak.onComplete');
        expect(second, 1);
      },
    );

    test('L4 words cancelled before they start still end', () async {
      final voice = TtsGuideVoice();
      var done = 0;
      final words = <int>[];
      await voice.speak(
        'Hi there',
        'en-US',
        onWord: (start, _) => words.add(start),
        onDone: () => done++,
      );
      // An interruption: the engine cancels without having started.
      await engine('speak.onCancel');
      expect(done, 1);
      await engine('speak.onComplete');
      expect(done, 1);
    });

    test('M1 words the engine refused after a stop hold nothing up', () async {
      final voice = TtsGuideVoice();
      final engineAnswer = Completer<int>();
      const channel = MethodChannel('flutter_tts');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            if (call.method == 'speak' && !engineAnswer.isCompleted) {
              return engineAnswer.future;
            }
            return 1;
          });
      final first = voice.speak(
        'One',
        'en-US',
        onWord: (_, _) {},
        onDone: () {},
      );
      await Future<void>.delayed(Duration.zero);
      await voice.stop();
      engineAnswer.complete(0);
      await first;
      var second = 0;
      final stopwatch = Stopwatch()..start();
      await voice.speak(
        'Two',
        'en-US',
        onWord: (_, _) {},
        onDone: () => second++,
      );
      expect(stopwatch.elapsed, lessThan(voice.settleTimeout));
      // The engine fails these words before they start.
      await engine('speak.onError');
      expect(second, 1);
    });

    test('M2 new words wait for the stopped ones to end', () async {
      final voice = TtsGuideVoice();
      var second = 0;
      final words = <int>[];
      await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
      await engine('speak.onStart');
      await voice.stop();
      final speaking = voice.speak(
        'Two',
        'en-US',
        onWord: (start, _) => words.add(start),
        onDone: () => second++,
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(
        calls.where((c) => c.method == 'speak'),
        hasLength(1),
        reason: 'not handed over before the first words ended',
      );
      await engine('speak.onCancel');
      await speaking;
      expect(calls.where((c) => c.method == 'speak'), hasLength(2));
      expect(second, 0);
      await engine('speak.onComplete');
      expect(second, 1);
    });

    test('M2 an end that never comes delays new words briefly', () async {
      final voice = TtsGuideVoice(
        settleTimeout: const Duration(milliseconds: 20),
      );
      var second = 0;
      await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
      await voice.stop();
      // Some engines never report the end of stopped words.
      await voice.speak(
        'Two',
        'en-US',
        onWord: (_, _) {},
        onDone: () => second++,
      );
      expect(calls.where((c) => c.method == 'speak'), hasLength(2));
      expect(second, 0);
      await engine('speak.onStart');
      await engine('speak.onComplete');
      expect(second, 1);
    });

    test('N3 new words stop the ones still playing first', () async {
      final voice = TtsGuideVoice();
      var first = 0;
      var second = 0;
      await voice.speak(
        'One',
        'en-US',
        onWord: (_, _) {},
        onDone: () => first++,
      );
      await engine('speak.onStart');
      final speaking = voice.speak(
        'Two',
        'en-US',
        onWord: (_, _) {},
        onDone: () => second++,
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(first, 1);
      expect(calls.map((c) => c.method), contains('stop'));
      await engine('speak.onCancel');
      await speaking;
      expect(calls.where((c) => c.method == 'speak'), hasLength(2));
      expect(second, 0);
      await engine('speak.onComplete');
      expect(second, 1);
    });

    test('P4 iOS keeps the sound while new words replace old ones', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        final voice = TtsGuideVoice();
        await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
        await engine('speak.onStart');
        final speaking = voice.speak(
          'Two',
          'en-US',
          onWord: (_, _) {},
          onDone: () {},
        );
        await Future<void>.delayed(const Duration(milliseconds: 10));
        await engine('speak.onCancel');
        await speaking;
        await Future<void>.delayed(Duration.zero);
        expect(calls.where((c) => c.method == 'setSharedInstance'), isEmpty);
        expect(calls.where((c) => c.method == 'speak'), hasLength(2));
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    test(
      'P5 an engine that never answers a stop holds new words briefly',
      () async {
        const channel = MethodChannel('flutter_tts');
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (call) async {
              calls.add(call);
              if (call.method == 'stop') return Completer<int>().future;
              return 1;
            });
        final voice = TtsGuideVoice(
          settleTimeout: const Duration(milliseconds: 20),
        );
        await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
        await engine('speak.onStart');
        var second = 0;
        await voice.speak(
          'Two',
          'en-US',
          onWord: (_, _) {},
          onDone: () => second++,
        );
        expect(calls.where((c) => c.method == 'speak'), hasLength(2));
        await engine('speak.onStart');
        await engine('speak.onComplete');
        expect(second, 1);
      },
    );

    test('Q3 iOS gets the sound back when new words fail to start', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        const channel = MethodChannel('flutter_tts');
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (call) async {
              calls.add(call);
              if (call.method == 'setLanguage' && call.arguments == 'xx') {
                throw PlatformException(code: 'no voice');
              }
              return 1;
            });
        final voice = TtsGuideVoice();
        await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
        await engine('speak.onStart');
        var second = 0;
        final speaking = voice.speak(
          'Two',
          'xx',
          onWord: (_, _) {},
          onDone: () => second++,
        );
        await engine('speak.onCancel');
        await speaking;
        await Future<void>.delayed(Duration.zero);
        expect(second, 1);
        expect(calls.where((c) => c.method == 'setSharedInstance'), isNotEmpty);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    test(
      'Q5 overlapping new words keep the sound; a stop gives it back',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        try {
          final voice = TtsGuideVoice();
          await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
          await engine('speak.onStart');
          final a = voice.speak(
            'Two',
            'en-US',
            onWord: (_, _) {},
            onDone: () {},
          );
          final b = voice.speak(
            'Three',
            'en-US',
            onWord: (_, _) {},
            onDone: () {},
          );
          await engine('speak.onCancel');
          await Future<void>.delayed(Duration.zero);
          expect(calls.where((c) => c.method == 'setSharedInstance'), isEmpty);
          await Future.wait([a, b]);
          await voice.stop();
          await Future<void>.delayed(Duration.zero);
          expect(
            calls.where((c) => c.method == 'setSharedInstance'),
            isNotEmpty,
          );
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      },
    );

    test('Q6 an unanswered stop and end together wait one timeout', () async {
      const channel = MethodChannel('flutter_tts');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            if (call.method == 'stop') return Completer<int>().future;
            return 1;
          });
      final voice = TtsGuideVoice(
        settleTimeout: const Duration(milliseconds: 150),
      );
      await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
      await engine('speak.onStart');
      final clock = Stopwatch()..start();
      await voice.speak('Two', 'en-US', onWord: (_, _) {}, onDone: () {});
      expect(clock.elapsedMilliseconds, lessThan(260));
    });

    test('R1 slow set-up does not use up the wait for the old words', () async {
      const channel = MethodChannel('flutter_tts');
      var slowLanguage = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            if (call.method == 'setLanguage' && slowLanguage) {
              await Future<void>.delayed(const Duration(milliseconds: 150));
            }
            return 1;
          });
      final voice = TtsGuideVoice(
        settleTimeout: const Duration(milliseconds: 100),
      );
      await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
      await engine('speak.onStart');
      slowLanguage = true;
      var second = 0;
      final speaking = voice.speak(
        'Two',
        'en-US',
        onWord: (_, _) {},
        onDone: () => second++,
      );
      await Future<void>.delayed(const Duration(milliseconds: 170));
      expect(
        calls.where((c) => c.method == 'speak'),
        hasLength(1),
        reason: 'still waiting for the old words to end',
      );
      await engine('speak.onCancel');
      await speaking;
      expect(calls.where((c) => c.method == 'speak'), hasLength(2));
      expect(second, 0);
      await engine('speak.onStart');
      await engine('speak.onComplete');
      expect(second, 1);
    });

    test('S1 old words stop at once, even if newer words overtake', () async {
      final voice = TtsGuideVoice(
        settleTimeout: const Duration(milliseconds: 50),
      );
      await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
      await engine('speak.onStart');
      languageGate = Completer<void>();
      final b = voice.speak('Two', 'en-US', onWord: (_, _) {}, onDone: () {});
      await Future<void>.delayed(Duration.zero);
      expect(
        calls.map((c) => c.method),
        contains('stop'),
        reason: 'stopped before set-up',
      );
      var third = 0;
      final c = voice.speak(
        'Three',
        'en-US',
        onWord: (_, _) {},
        onDone: () => third++,
      );
      await engine('speak.onCancel');
      languageGate!.complete();
      await Future.wait([b, c]);
      expect(calls.where((x) => x.method == 'speak'), hasLength(2));
      expect(third, 0);
      await engine('speak.onComplete');
      expect(third, 1);
    });

    test('S2 old words stop even when set-up of new ones fails', () async {
      const channel = MethodChannel('flutter_tts');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            if (call.method == 'setLanguage' && call.arguments == 'xx') {
              throw PlatformException(code: 'no voice');
            }
            return 1;
          });
      final voice = TtsGuideVoice();
      await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
      await engine('speak.onStart');
      await voice.speak('Two', 'xx', onWord: (_, _) {}, onDone: () {});
      expect(calls.map((c) => c.method), contains('stop'));
    });

    test('T1 an end later than the limit never leaves words stuck', () async {
      final voice = TtsGuideVoice(
        settleTimeout: const Duration(milliseconds: 20),
      );
      await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
      await voice.stop();
      var second = 0;
      await voice.speak(
        'Two',
        'en-US',
        onWord: (_, _) {},
        onDone: () => second++,
      );
      // The stopped words' cancel comes after the limit.  Known limit: it
      // ends the new words' caption early - but never keeps it going.
      await engine('speak.onCancel');
      expect(second, 1);
      await engine('speak.onComplete');
      expect(second, 1);
      var third = 0;
      await voice.speak(
        'Three',
        'en-US',
        onWord: (_, _) {},
        onDone: () => third++,
      );
      await engine('speak.onStart');
      await engine('speak.onComplete');
      expect(third, 1);
    });

    test('W1 a wait cut short by a stop leaves no wait behind', () async {
      final voice = TtsGuideVoice(
        settleTimeout: const Duration(milliseconds: 200),
      );
      await voice.speak('One', 'en-US', onWord: (_, _) {}, onDone: () {});
      final two = voice.speak('Two', 'en-US', onWord: (_, _) {}, onDone: () {});
      await Future<void>.delayed(const Duration(milliseconds: 10));
      await voice.stop();
      await two;
      await Future<void>.delayed(const Duration(milliseconds: 250));
      final clock = Stopwatch()..start();
      await voice.speak('Three', 'en-US', onWord: (_, _) {}, onDone: () {});
      expect(clock.elapsedMilliseconds, lessThan(150));
      expect(calls.where((c) => c.method == 'speak'), hasLength(2));
    });

    test('T3 a stop the engine never answers still ends the words', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        const channel = MethodChannel('flutter_tts');
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (call) async {
              calls.add(call);
              if (call.method == 'stop') return Completer<int>().future;
              return 1;
            });
        final voice = TtsGuideVoice(
          settleTimeout: const Duration(milliseconds: 20),
        );
        var done = 0;
        await voice.speak(
          'One',
          'en-US',
          onWord: (_, _) {},
          onDone: () => done++,
        );
        await engine('speak.onStart');
        await voice.stop();
        expect(done, 1);
        await Future<void>.delayed(Duration.zero);
        expect(
          calls.where((c) => c.method == 'setSharedInstance'),
          isNotEmpty,
          reason: 'other apps never stay lowered',
        );
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('L7 Today offers the guide to screen readers once', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      phoneSurface(tester);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: await freshSettings(),
          book: await currentBook(),
          medication: await currentMedication(),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const Key('today-guide')),
          matching: find.bySemanticsLabel('Meet Lina'),
        ),
        findsNothing,
      );
      expect(find.bySemanticsLabel('Lina, AI guide'), findsWidgets);
      expect(
        find.bySemanticsLabel(RegExp('Meet Lina')),
        findsNWidgets(2),
        reason: 'the Today button and the tab bar',
      );
      final today = tester.widget<Text>(
        find.descendant(
          of: find.byKey(const Key('tab-companion')),
          matching: find.text('Today'),
        ),
      );
      expect(today.style?.fontVariations, [const FontVariation('wght', 700)]);
      semantics.dispose();
    });
  });
}

/// A guide look that records each preload and whether it was for talking.
class PreloadLog extends PhotoAppearance {
  PreloadLog();
  final calls = <bool>[];

  @override
  void precache(BuildContext context, {required bool talking}) =>
      calls.add(talking);
}

/// Appearance that records every eye state it is asked to draw.
class RecordingAppearance extends GuideAppearance {
  final closedFrames = <bool>[];
  @override
  Widget build(BuildContext context, Viseme mouth, bool eyesClosed) {
    closedFrames.add(eyesClosed);
    return const SizedBox.expand();
  }
}

/// A voice whose language check waits for the test.
class SlowVoice extends FakeVoice {
  final gate = Completer<void>();
  int speaks = 0;
  @override
  Future<bool> canSpeak(String languageTag) async {
    await gate.future;
    return true;
  }

  @override
  Future<void> speak(
    String text,
    String languageTag, {
    required void Function(int start, int end) onWord,
    required VoidCallback onDone,
  }) {
    speaks++;
    return super.speak(text, languageTag, onWord: onWord, onDone: onDone);
  }
}

/// A voice whose engine throws when told to stop.
class ThrowingStopVoice extends FakeVoice {
  @override
  Future<void> stop() async {
    await super.stop();
    throw StateError('engine gone');
  }
}
