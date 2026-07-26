import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders Figma breadcrumb states and invokes default item',
      (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsBreadcrumbs(items: [
              SldsBreadcrumbItem(
                label: 'Home',
                leading: const Icon(Icons.home),
                onPressed: () => taps++,
              ),
              const SldsBreadcrumbItem(
                label: 'Services',
                state: SldsBreadcrumbState.disabled,
              ),
              const SldsBreadcrumbItem(
                label: 'Current page',
                state: SldsBreadcrumbState.current,
              ),
            ]),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Home'));
    expect(taps, 1);
    expect(find.text('Current page'), findsOneWidget);
  });

  testWidgets('wraps localized breadcrumbs at phone width', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsBreadcrumbs(items: const [
              SldsBreadcrumbItem(label: 'මුල් පිටුව'),
              SldsBreadcrumbItem(label: 'සේවා'),
              SldsBreadcrumbItem(
                label: 'தற்போதைய பக்கம்',
                state: SldsBreadcrumbState.current,
              ),
            ]),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
