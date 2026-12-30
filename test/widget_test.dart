import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sprint_1/main.dart';
import 'package:sprint_1/screens/dashboard_screen.dart';
import 'package:sprint_1/screens/login_screen.dart';
import 'package:sprint_1/screens/signup_screen.dart';

void main() {
  testWidgets('splash leads to onboarding and login', (tester) async {
    await tester.pumpWidget(const MithilaGheeApp());
    expect(find.text('A little tradition.\nEvery day.'), findsNothing);

    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    expect(find.text('A little tradition.\nEvery day.'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Pure ghee.\nNothing else.'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('From Mithila\nto your table.'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('signup can be opened from login', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.tap(find.text('New to Mithila?  Sign up'));
    await tester.pumpAndSettle();
    expect(find.text('Join the Mithila family'), findsOneWidget);
  });

  testWidgets('signup shows password feedback and checks confirmation', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SignupScreen()));

    expect(find.text('Confirm password'), findsOneWidget);
    expect(find.text('Not set'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(2), 'Mithila123');
    await tester.pump();
    expect(find.text('Strong'), findsOneWidget);

    await tester.ensureVisible(find.text('Confirm password'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).last, 'Mithila1234');
    await tester.ensureVisible(find.text('Create my account'));
    await tester.tap(find.text('Create my account'));
    await tester.pumpAndSettle();
    expect(find.text('Passwords do not match'), findsOneWidget);

    await tester.ensureVisible(find.text('Terms'));
    await tester.tap(find.text('Terms'));
    await tester.pumpAndSettle();
    expect(find.text('Terms of service'), findsOneWidget);
    expect(
      find.textContaining('This preview does not save personal information.'),
      findsOneWidget,
    );
  });

  testWidgets('tapping splash does not interrupt the next screen', (
    tester,
  ) async {
    await tester.pumpWidget(const MithilaGheeApp());
    await tester.tapAt(const Offset(160, 350));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('skip login opens the dashboard', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardScreen), findsOneWidget);
  });

  testWidgets('dashboard searches products, adds to bag, and navigates', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardScreen()));

    expect(find.text('Your everyday essentials'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'not a product');
    await tester.pumpAndSettle();
    expect(find.text('No ghee found. Try another search.'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'classic');
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -180));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pump();
    expect(find.text('Classic Cow Ghee added to your bag'), findsOneWidget);

    await tester.tap(find.text('Shop').last);
    await tester.pumpAndSettle();
    expect(find.text('Shop ghee'), findsOneWidget);

    await tester.tap(find.text('Orders').last);
    await tester.pumpAndSettle();
    expect(find.text('Order #MG-1042'), findsOneWidget);

    await tester.tap(find.text('Account').last);
    await tester.pumpAndSettle();
    expect(find.text('Your account'), findsOneWidget);
  });
}
