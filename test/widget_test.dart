import 'package:flutter_test/flutter_test.dart';
import 'package:groupcheck/app.dart';
import 'package:groupcheck/injection_container.dart';

void main() {
  testWidgets('SplitMX app renders', (WidgetTester tester) async {
    final container = InjectionContainer();
    await tester.pumpWidget(SplitMXApp(injectionContainer: container));
    expect(find.text('SplitMX'), findsOneWidget);
  });
}
