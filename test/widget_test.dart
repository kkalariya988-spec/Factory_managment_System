import 'package:flutter_test/flutter_test.dart';
import 'package:factory_monitering/app/app.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FactoryMonitoringApp());
    expect(find.byType(FactoryMonitoringApp), findsOneWidget);
  });
}
