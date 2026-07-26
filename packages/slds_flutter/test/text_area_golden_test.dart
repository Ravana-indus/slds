import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Text Area Figma state matrix preserves its reference geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1568, 214));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
      data: SldsTokenSet.light(),
      child: Scaffold(
          body: RepaintBoundary(
        key: const Key('figma-text-area-matrix'),
        child: SizedBox(
            width: 1568,
            height: 214,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final state in SldsTextAreaState.values)
                  SldsTextArea(
                    label: 'Description',
                    required: true,
                    placeholder: 'Description placeholder',
                    helperText: 'Help Text',
                    errorText: 'Error Text',
                    visualState: state,
                    width: 361,
                  )
              ],
            )),
      )),
    )));
    await expectLater(find.byKey(const Key('figma-text-area-matrix')),
        matchesGoldenFile('goldens/text_area_matrix.png'));
  });
}
