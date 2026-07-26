import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders localized confirmation content and both caller actions',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 320,
            child: SldsConfirmationDialog(
              title: 'ඔබට මකා දැමීමට අවශ්‍යද?',
              description: 'මෙම ක්‍රියාව ආපසු හැරවිය නොහැක.',
              cancelAction:
                  SldsButton.label(label: 'අවලංගු කරන්න', onPressed: () {}),
              confirmAction:
                  SldsButton.label(label: 'තහවුරු කරන්න', onPressed: () {}),
            ),
          ),
        ),
      ),
    ));
    expect(find.text('ඔබට මකා දැමීමට අවශ්‍යද?'), findsOneWidget);
    expect(find.text('තහවුරු කරන්න'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
