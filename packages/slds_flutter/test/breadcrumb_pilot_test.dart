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
                leading: const Icon(Icons.home_outlined),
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

  testWidgets('uses the Figma 14/22 label and 16px caller icon slots',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsBreadcrumbs(
              items: [
                SldsBreadcrumbItem(
                  label: 'Home',
                  leading: const Icon(Icons.home_outlined, size: 72),
                  trailing: const Icon(Icons.chevron_right, size: 72),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final style = tester.widget<Text>(find.text('Home')).style!;
    expect(style.fontSize, 14);
    expect(style.height, closeTo(22 / 14, .0001));
    expect(
      find.descendant(
        of: find.byType(SldsBreadcrumbs),
        matching: find.byType(FittedBox),
      ),
      findsNWidgets(2),
    );
    final slots = find.descendant(
      of: find.byType(SldsBreadcrumbs),
      matching: find.byWidgetPredicate(
        (widget) =>
            widget is SizedBox && widget.width == 16 && widget.height == 16,
      ),
    );
    expect(slots, findsNWidgets(2));
  });
}
