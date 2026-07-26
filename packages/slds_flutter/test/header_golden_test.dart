import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Header Figma state matrix keeps the reference geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(425, 176));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-header-matrix'),
              child: const SizedBox(
                width: 425,
                height: 176,
                child: ColoredBox(
                    color: Color(0xfff7f7f7), child: _HeaderMatrix()),
              ),
            ),
          ),
        ),
      ),
    );
    await expectLater(
      find.byKey(const Key('figma-header-matrix')),
      matchesGoldenFile('goldens/header_matrix.png'),
    );
  });
}

class _HeaderMatrix extends StatelessWidget {
  const _HeaderMatrix();

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          Positioned(
            left: 16,
            top: 16,
            child: SldsHeader(
              pageTitle: 'Page Title',
              onLeadingPressed: _noop,
              onTrailingPressed: _noop,
            ),
          ),
          Positioned(
            left: 16,
            top: 96,
            child: SldsHeader(
              pageTitle: 'Page Title',
              state: SldsHeaderState.progress,
              onTrailingPressed: _noop,
            ),
          ),
        ],
      );
}

void _noop() {}
