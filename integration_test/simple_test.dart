import 'package:flutter_test/flutter_test.dart';
import 'package:anitgravity_app/main.dart';
import 'package:anitgravity_app/src/rust/frb_generated.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async => await RustLib.init());

  testWidgets('App launches with Dawn Patrol theme', (WidgetTester tester) async {
    await tester.pumpWidget(const AnitgravityApp());
    expect(find.text('Anitgravity'), findsOneWidget);
    expect(find.text('Dawn Patrol Active'), findsOneWidget);
  });

  testWidgets('Rust bridge is functional', (WidgetTester tester) async {
    await tester.pumpWidget(const AnitgravityApp());
    expect(find.textContaining('Hello, Athlete!'), findsOneWidget);
  });
}
