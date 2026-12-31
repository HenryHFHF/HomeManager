import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:homemanager/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('HomeManager shows its dashboard and navigation', (tester) async {
    await tester.pumpWidget(const HomeManagerApp());
    await tester.pumpAndSettle();

    expect(find.text('HomeManager'), findsOneWidget);
    expect(find.text('Meine Bereiche'), findsOneWidget);
    expect(find.text('Bereiche'), findsOneWidget);
  });
}
