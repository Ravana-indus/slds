import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget buildSignup({ValueChanged<String>? onSubscribe}) => MaterialApp(
          home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
            body: SldsNewsletterSignup(
          title: 'Stay up to date',
          description: 'Receive timely updates.',
          emailPlaceholder: 'Email address',
          emailController: TextEditingController(),
          subscribeLabel: 'Subscribe',
          consent: false,
          onConsentChanged: (_) {},
          consentContent: const Text('I accept the terms and privacy policy.'),
          consentSemanticLabel: 'Accept terms',
          onSubscribe: onSubscribe ?? (_) {},
          emailValidator: (value) =>
              value?.contains('@') == true ? null : 'Invalid email',
        )),
      ));

  testWidgets('renders the Figma desktop content and form contract',
      (tester) async {
    await tester.pumpWidget(buildSignup());
    expect(find.text('Stay up to date'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.bySemanticsLabel('Accept terms'), findsOneWidget);
  });

  testWidgets('validates email before subscribing', (tester) async {
    String? submitted;
    await tester
        .pumpWidget(buildSignup(onSubscribe: (value) => submitted = value));
    await tester.tap(find.text('Subscribe'));
    await tester.pump();
    expect(find.text('Invalid email'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'team@example.com');
    await tester.tap(find.text('Subscribe'));
    expect(submitted, 'team@example.com');
  });

  testWidgets('stacks responsively on a phone width', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    await tester.pumpWidget(buildSignup());
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
