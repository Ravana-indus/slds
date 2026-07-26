import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget buildForm({ValueChanged<SldsContactFormData>? onSubmit}) =>
      MaterialApp(
          home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
            body: SldsContactForm(
          title: 'Contact us',
          description: 'Get updates from the Ministry.',
          nameLabel: 'Name',
          namePlaceholder: 'Enter your name here',
          emailLabel: 'Email',
          emailPlaceholder: 'info@example.com',
          subjectLabel: 'Subject',
          subjectPlaceholder: 'General inquiry',
          messageLabel: 'Description',
          messagePlaceholder: 'Your message details',
          submitLabel: 'Submit message',
          nameController: TextEditingController(),
          emailController: TextEditingController(),
          subjectController: TextEditingController(),
          messageController: TextEditingController(),
          onSubmit: onSubmit ?? (_) {},
          nameValidator: (value) =>
              value?.isEmpty ?? true ? 'Name is required' : null,
          emailValidator: (value) =>
              value?.contains('@') == true ? null : 'Email is invalid',
          messageValidator: (value) =>
              value?.isEmpty ?? true ? 'Message is required' : null,
        )),
      ));
  testWidgets('renders Figma fields and character-count text area',
      (tester) async {
    await tester.pumpWidget(buildForm());
    expect(find.text('Contact us'), findsOneWidget);
    expect(find.byType(SldsInput), findsNWidgets(3));
    expect(find.byType(SldsTextArea), findsOneWidget);
    expect(find.text('Submit message'), findsOneWidget);
  });
  testWidgets('submits only valid form values', (tester) async {
    SldsContactFormData? submitted;
    await tester.pumpWidget(buildForm(onSubmit: (data) => submitted = data));
    await tester.ensureVisible(find.text('Submit message'));
    await tester.tap(find.text('Submit message'));
    await tester.pump();
    expect(find.text('Name is required'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Asha');
    await tester.enterText(fields.at(1), 'asha@example.com');
    await tester.enterText(fields.at(3), 'Help needed');
    await tester.ensureVisible(find.text('Submit message'));
    await tester.tap(find.text('Submit message'));
    await tester.pump();
    expect(submitted?.email, 'asha@example.com');
    expect(submitted?.description, 'Help needed');
  });
  testWidgets('does not overflow a 360dp phone parent', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 900));
    await tester.pumpWidget(buildForm());
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
