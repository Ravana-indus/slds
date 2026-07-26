import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('uses caller-owned localized alert actions', (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SldsAlertDialog(
                    title: 'තහවුරු කරන්න',
                    message: 'செயலை உறுதிப்படுத்து',
                    cancelAction: const Text('අවලංගු'),
                    declineAction: const Text('மறுக்கவும்'),
                    confirmAction: const Text('තහවුරු'))))));
    expect(find.text('තහවුරු'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
