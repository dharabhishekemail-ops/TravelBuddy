/// A conversation with Lina lasts across screens (Abhishek, 29-Dec-2026:
/// "as soon as the screen changes to any other screen, Lina stops talking").
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/presenter.dart';
import 'package:travelbuddy/guide/conversation_screen.dart';
import 'package:travelbuddy/guide/lina_call.dart';
import 'package:travelbuddy/screens/help_screen.dart';
import 'package:travelbuddy/shell/home_shell.dart';

import '../conversation/fakes.dart';
import '../helpers.dart';

void main() {
  setUp(useDiskRegistry);

  Future<BuildContext> show(WidgetTester tester) async {
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await freshSettings(),
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    return tester.element(find.byType(HomeShell));
  }

  LinaCall callOf(WidgetTester tester) =>
      LinaCallScope.maybeOf(tester.element(find.byType(HomeShell)))!;

  State conversation(WidgetTester tester) =>
      tester.state(find.byType(ConversationScreen, skipOffstage: false));

  testWidgets('something waiting for a tap brings a small conversation back', (
    tester,
  ) async {
    final context = await show(tester);
    openConversation(context, worker: FakeWorker().client());
    await tester.pumpAndSettle();
    final call = callOf(tester);
    call.screen!.onTalkingChanged!(true);
    await tester.tap(find.byKey(const Key('conv-minimize')));
    await tester.pumpAndSettle();
    expect(call.expanded, isFalse);
    call.screen!.onTapWaiting!();
    await tester.pumpAndSettle();
    expect(call.expanded, isTrue);
    expect(find.byType(ConversationScreen).hitTestable(), findsOne);
  });

  testWidgets('a screen Lina opens makes her small; she goes on talking', (
    tester,
  ) async {
    final context = await show(tester);
    openConversation(context, worker: FakeWorker().client());
    await tester.pumpAndSettle();
    expect(find.byType(ConversationScreen).hitTestable(), findsOne);
    final call = callOf(tester);
    final session = conversation(tester);
    // The live session is on (as when the traveller pressed Start).
    call.screen!.onTalkingChanged!(true);
    await tester.pump();

    // Lina shows Help: the screen comes up, the conversation is not closed.
    PresenterScope.maybeOf(context)!.show(const Presentation(AppScreen.help));
    await tester.pumpAndSettle();
    expect(find.byType(HelpScreen).hitTestable(), findsOne);
    expect(find.byKey(const Key('lina-bubble')), findsOne);
    expect(
      identical(conversation(tester), session),
      isTrue,
      reason: 'the same session, not a new one',
    );
    expect(call.expanded, isFalse);

    // A tap on the bubble opens it again, the same conversation.
    await tester.tap(find.byKey(const Key('lina-bubble-open')));
    await tester.pumpAndSettle();
    expect(find.byType(ConversationScreen).hitTestable(), findsOne);
    expect(identical(conversation(tester), session), isTrue);

    // The phone's back gesture makes it small too.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(call.expanded, isFalse);
    expect(find.byKey(const Key('lina-bubble')), findsOne);

    // So does its own back arrow.
    await tester.tap(find.byKey(const Key('lina-bubble-open')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('conv-minimize')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('lina-bubble')), findsOne);

    // End stops it: nothing is left.
    await tester.tap(find.byKey(const Key('lina-bubble-end')));
    await tester.pumpAndSettle();
    expect(find.byType(ConversationScreen, skipOffstage: false), findsNothing);
    expect(find.byKey(const Key('lina-bubble')), findsNothing);
    expect(call.active, isFalse);
  });

  testWidgets('left before talking, or after it ended: it closes', (
    tester,
  ) async {
    final context = await show(tester);
    openConversation(context, worker: FakeWorker().client());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('conv-minimize')));
    await tester.pumpAndSettle();
    expect(find.byType(ConversationScreen, skipOffstage: false), findsNothing);
    expect(find.byKey(const Key('lina-bubble')), findsNothing);

    // Talking, then small, then the session ends by itself: gone.
    openConversation(context, worker: FakeWorker().client());
    await tester.pumpAndSettle();
    final call = callOf(tester);
    call.screen!.onTalkingChanged!(true);
    await tester.tap(find.byKey(const Key('conv-minimize')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('lina-bubble')), findsOne);
    call.screen!.onSpeakingChanged!(true);
    await tester.pump();
    call.screen!.onTalkingChanged!(false);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('lina-bubble')), findsNothing);
    expect(call.active, isFalse);
  });

  testWidgets('the Interpreter replaces a conversation, and back', (
    tester,
  ) async {
    final context = await show(tester);
    final worker = FakeWorker().client();
    openConversation(context, worker: worker);
    await tester.pumpAndSettle();
    final first = conversation(tester);
    openConversation(context, worker: worker, interpreter: true);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ConversationScreen>(find.byType(ConversationScreen))
          .interpreter,
      isTrue,
    );
    expect(identical(conversation(tester), first), isFalse);
    // The same kind again: the one already open.
    final interp = conversation(tester);
    openConversation(context, worker: worker, interpreter: true);
    await tester.pumpAndSettle();
    expect(identical(conversation(tester), interp), isTrue);
  });

  testWidgets('without the app around it, a page of its own', (tester) async {
    await tester.pumpWidget(
      localized(
        Builder(
          builder: (context) => TextButton(
            onPressed: () =>
                openConversation(context, worker: FakeWorker().client()),
            child: const Text('go'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.byType(ConversationScreen), findsOne);
    expect(find.byKey(const Key('conv-minimize')), findsNothing);
  });
}
