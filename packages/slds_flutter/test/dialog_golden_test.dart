import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Dialog keeps the frozen Figma geometry', (tester) async {
    await tester.binding.setSurfaceSize(const Size(324, 202));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-dialog'),
              child: SizedBox(
                width: 324,
                height: 202,
                child: ColoredBox(
                  color: const Color(0xfff7f7f7),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 12,
                        top: 12,
                        child: SldsDialog(
                          title: 'Basic dialog title',
                          message:
                              'A dialog is a modal window that appears\nin front of app content to provide critical\ninformation or ask for a decision',
                          secondaryAction: SldsButton(
                            label: 'Cancel',
                            variant: SldsButtonVariant.secondary,
                            size: SldsButtonSize.medium,
                            onPressed: _noop,
                          ),
                          primaryAction: SldsButton(
                            label: 'Continue',
                            size: SldsButtonSize.medium,
                            onPressed: _noop,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await expectLater(
      find.byKey(const Key('figma-dialog')),
      matchesGoldenFile('goldens/dialog.png'),
    );
  });
}

void _noop() {}
