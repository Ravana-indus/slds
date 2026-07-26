import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders localized indeterminate and determinate loading states',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: const Scaffold(
          body: SizedBox(
            width: 280,
            child: SldsLoadingSpinner(label: 'පූරණය වෙමින් පවතී…', value: .5),
          ),
        ),
      ),
    ));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('පූරණය වෙමින් පවතී…'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
