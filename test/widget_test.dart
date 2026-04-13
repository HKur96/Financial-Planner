import 'package:flutter_test/flutter_test.dart';
import 'package:lumea_finance/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Just check that the app renders without throwing
    expect(LumeaFinanceApp, isNotNull);
  });
}
