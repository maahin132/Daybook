
import 'package:flutter_test/flutter_test.dart';
import 'package:daybook/app/app.dart';

void main() {
  testWidgets('DAYBOOK app renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const DaybookApp());

    expect(find.text('DAYBOOK'), findsOneWidget);
  });
}
