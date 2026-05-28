import 'package:flutter_test/flutter_test.dart';
import 'package:groupcheck/main.dart';

void main() {
  testWidgets('SplitMX app renders login page', (WidgetTester tester) async {
    await tester.pumpWidget(const SplitMXApp());
    expect(find.text('SplitMX'), findsOneWidget);
  });
}
