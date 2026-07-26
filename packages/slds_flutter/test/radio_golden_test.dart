import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Radio Figma matrix keeps the reference geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(79, 216));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-radio-matrix'),
              child: const SizedBox(
                width: 79,
                height: 216,
                child:
                    ColoredBox(color: Color(0xfff7f7f7), child: _RadioMatrix()),
              ),
            ),
          ),
        ),
      ),
    );
    await expectLater(
      find.byKey(const Key('figma-radio-matrix')),
      matchesGoldenFile('goldens/radio_matrix.png'),
    );
  });
}

class _RadioMatrix extends StatelessWidget {
  const _RadioMatrix();

  @override
  Widget build(BuildContext context) => Stack(
        clipBehavior: Clip.none,
        children: [
          for (var row = 0; row < 6; row++) ...[
            Positioned(
                left: -8,
                top: -1 + row * 32,
                child: _radio(SldsRadioSize.defaultSize, row)),
            Positioned(
                left: 32,
                top: -1 + row * 32,
                child: _radio(SldsRadioSize.large, row)),
          ],
        ],
      );

  Widget _radio(SldsRadioSize size, int row) => SldsRadio<int>(
        value: 1,
        groupValue: row >= 2 ? 1 : 2,
        focused: row == 1 || row == 3,
        size: size,
        onChanged: row == 4 || row == 5 ? null : (_) {},
      );
}
