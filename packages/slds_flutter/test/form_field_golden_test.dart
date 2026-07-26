import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Form Fieldset uses the frozen Figma dimensions', (tester) async {
    await tester.binding.setSurfaceSize(const Size(640, 280));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-form-fieldset'),
              child: SizedBox(
                width: 640,
                height: 280,
                child: ColoredBox(
                  color: const Color(0xfff7f7f7),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: SldsFormField(
                      label: 'Mailing Address',
                      width: 600,
                      children: const [
                        SldsInput(
                          label: 'Street Address',
                          placeholder: '123 Main Street',
                          width: 536,
                        ),
                        SldsInput(
                          label: 'City',
                          placeholder: 'Colombo',
                          width: 536,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await expectLater(
      find.byKey(const Key('figma-form-fieldset')),
      matchesGoldenFile('goldens/form_fieldset.png'),
    );
  });
}
