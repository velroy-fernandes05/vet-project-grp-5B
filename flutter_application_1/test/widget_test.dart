import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/screens/auth/sign_in_screen.dart';

void main() {
  testWidgets('SignInScreen renders PawCare branding and Sign In button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: SignInScreen()),
    );

    expect(find.text('PawCare'), findsOneWidget);
    expect(find.text('Sign In'), findsWidgets);
    expect(find.text('Pet Owner'), findsOneWidget);
    expect(find.text('Clinic Owner'), findsOneWidget);
  });
}
