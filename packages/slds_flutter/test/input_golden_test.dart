import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Text Input state matrix retains the frozen Figma geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1568, 138));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: RepaintBoundary(
            key: const Key('figma-text-input-matrix'),
            child: SizedBox(
              width: 1568,
              height: 138,
              child: ColoredBox(
                color: const Color(0xfff7f7f7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (final state in SldsInputState.values)
                      SldsInput(
                        label: 'Email',
                        placeholder: 'info@example.com',
                        helperText: 'Help Text',
                        errorText: 'Error Text',
                        required: true,
                        visualState: state,
                        width: 361,
                        leading: const ExcludeSemantics(
                          child: Icon(Icons.star_border),
                        ),
                        trailing: const ExcludeSemantics(
                          child: Icon(Icons.star_border),
                        ),
                        showInfoButton: true,
                        onInfoPressed: () {},
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ));

    await expectLater(
      find.byKey(const Key('figma-text-input-matrix')),
      matchesGoldenFile('goldens/text_input_matrix.png'),
    );
  });
}
