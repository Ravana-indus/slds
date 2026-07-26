import 'package:flutter_test/flutter_test.dart';
import 'package:slds_widgetbook/main.dart';
import 'package:widgetbook/widgetbook.dart';

void main() {
  testWidgets('renders the SLDS Widgetbook shell', (tester) async {
    await tester.pumpWidget(const SldsWidgetbook());
    expect(find.byType(Widgetbook), findsOneWidget);
  });
}
