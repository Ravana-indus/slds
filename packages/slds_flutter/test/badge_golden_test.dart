import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Badge Figma matrix keeps the reference geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(138, 596));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-badge-matrix'),
              child: const SizedBox(
                width: 138,
                height: 596,
                child:
                    ColoredBox(color: Color(0xfff7f7f7), child: _BadgeMatrix()),
              ),
            ),
          ),
        ),
      ),
    );
    await expectLater(
      find.byKey(const Key('figma-badge-matrix')),
      matchesGoldenFile('goldens/badge_matrix.png'),
    );
  });
}

class _BadgeMatrix extends StatelessWidget {
  const _BadgeMatrix();

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          for (var index = 0; index < SldsBadgeType.values.length; index++)
            Positioned(
              left: 20,
              top: 20 + index * 44,
              child: SldsBadge(
                  type: SldsBadgeType.values[index], label: _labels[index]),
            ),
        ],
      );
}

const _labels = [
  'Success',
  'Pending',
  'Error',
  'Info',
  'Neutral',
  'Draft',
  'Submitted',
  'In Review',
  'Approved',
  'Rejected',
  'Escalated',
  'On Hold',
  'Archived'
];
