import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sahalat/core/services/service_locator.dart';
import 'package:sahalat/core/routing/router.dart';
import 'package:sahalat/main.dart';

void main() {
  setUp(() async {
    // Clear and setup locator for tests
    await sl.reset();
    SharedPreferences.setMockInitialValues({});
    await setupLocator();
  });

  testWidgets('Auth screen load smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SahalatApp());
    await tester.pumpAndSettle();

    // Verify that the login screen is loaded and shows 'منصة سهالات'
    expect(find.text('منصة سهالات'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsWidgets); // Tabs and button

    // Go to admin dashboard screen
    AppRouter.router.go('/admin-dashboard');
    await tester.pumpAndSettle();

    // Verify that the admin dashboard is loaded
    expect(find.text('Admin Modules'), findsOneWidget);
  });
}
