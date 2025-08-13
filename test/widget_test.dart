import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stt_v2/main.dart' as app;

void main() {
  testWidgets('SplashScreen is shown then navigates to MainScreen',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    app.main();
    await tester.pumpAndSettle(); // pump initial frame

    // Expect SplashScreen content
    expect(find.byType(Image), findsNothing); // no Image widget in simple splash
    expect(find.text('University App'), findsOneWidget);

    // Fast-forward the splash timer (1.5 s)
    await tester.pump(const Duration(milliseconds: 1600));

    // After navigation
    expect(find.text('University App'), findsNothing); // splash gone
    expect(find.byType(app.main() as Type), findsOneWidget);
  });
}