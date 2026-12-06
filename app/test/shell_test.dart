import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/main.dart';

void main() {
  testWidgets('shell shows the app name and the AI disclosure (CON-01)', (
    tester,
  ) async {
    await tester.pumpWidget(const TravelBuddyApp());
    expect(find.text(TravelBuddyApp.appName), findsOneWidget);
    expect(find.text(TravelBuddyApp.aiDisclosure), findsOneWidget);
  });

  testWidgets('shell lists the eight screens of Requirements v1.2', (
    tester,
  ) async {
    await tester.pumpWidget(const TravelBuddyApp());
    expect(DeskScreen.values.length, 8);
    for (final screen in DeskScreen.values) {
      await tester.scrollUntilVisible(
        find.text(screen.title),
        100,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text(screen.title), findsOneWidget);
    }
  });

  test('every screen names the requirement that first lands on it', () {
    final pattern = RegExp(r'^[A-Z]{3}-\d{2}$');
    for (final screen in DeskScreen.values) {
      expect(
        pattern.hasMatch(screen.requirement),
        isTrue,
        reason: '${screen.name} has requirement ${screen.requirement}',
      );
    }
  });
}
