import 'package:flutter_test/flutter_test.dart';
import 'package:saathi/main.dart';
import 'package:saathi/state/app_state.dart';

void main() {
  testWidgets('Language screen, onboarding and moves to role selection',
      (tester) async {
    await tester.pumpWidget(SaathiApp(state: AppState()));
    expect(find.text('Choose your language'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Saathi'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Who is using Saathi?'), findsOneWidget);
  });

  test('Check-in marks status OK', () {
    final s = AppState();
    s.checkIn();
    expect(s.lastCheckIn, isNotNull);
    expect(s.activity.first.key, 'actCheckIn');
  });
}
