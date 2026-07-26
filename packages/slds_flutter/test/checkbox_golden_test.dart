import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Checkbox Figma matrix keeps the reference geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(90, 396));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-checkbox-matrix'),
              child: const SizedBox(
                width: 90,
                height: 396,
                child: ColoredBox(
                    color: Color(0xfff7f7f7), child: _CheckboxMatrix()),
              ),
            ),
          ),
        ),
      ),
    );
    await expectLater(
      find.byKey(const Key('figma-checkbox-matrix')),
      matchesGoldenFile('goldens/checkbox_matrix.png'),
    );
  });
}

class _CheckboxMatrix extends StatelessWidget {
  const _CheckboxMatrix();

  @override
  Widget build(BuildContext context) => Stack(
        clipBehavior: Clip.none,
        children: [
          for (var row = 0; row < 8; row++) ...[
            Positioned(
              left: 5,
              top: 4 + row * 48,
              child: _checkbox(SldsCheckboxSize.large, row),
            ),
            Positioned(
              left: 41,
              top: 4 + row * 48,
              child: _checkbox(SldsCheckboxSize.defaultSize, row),
            ),
          ],
        ],
      );

  Widget _checkbox(SldsCheckboxSize size, int row) {
    final checked = row == 2 || row == 3 || row == 5 || row == 6 || row == 7;
    return SldsCheckbox(
      value: checked,
      indeterminate: row >= 6,
      focused: row == 1 || row == 3 || row == 6,
      size: size,
      onChanged: row == 4 || row == 5 ? null : (_) {},
    );
  }
}
