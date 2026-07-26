import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Toggle Figma matrix keeps the reference geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(83, 295));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-toggle-matrix'),
              child: const SizedBox(
                width: 83,
                height: 295,
                child: ColoredBox(
                    color: Color(0xfff7f7f7), child: _ToggleMatrix()),
              ),
            ),
          ),
        ),
      ),
    );
    await expectLater(
      find.byKey(const Key('figma-toggle-matrix')),
      matchesGoldenFile('goldens/toggle_matrix.png'),
    );
  });
}

class _ToggleMatrix extends StatelessWidget {
  const _ToggleMatrix();

  @override
  Widget build(BuildContext context) => Stack(
        clipBehavior: Clip.none,
        children: [
          for (var row = 0; row < 6; row++)
            Positioned(
              left: 16,
              top: 6 + row * 47,
              child: SldsToggle(
                value: row == 2 || row == 3 || row == 5,
                focused: row == 1 || row == 3,
                onChanged: row >= 4 ? null : (_) {},
              ),
            ),
        ],
      );
}
