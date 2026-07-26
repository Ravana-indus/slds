import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget app(SldsPullToRefreshState state) => MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsPullToRefresh(
              state: state,
              loadingLabel: 'Loading…',
              semanticLabel: 'Refreshing',
            ),
          ),
        ),
      );

  testWidgets('renders Figma loading and zero-height states', (tester) async {
    await tester.pumpWidget(app(SldsPullToRefreshState.loading));
    expect(find.text('Loading…'), findsOneWidget);
    expect(tester.getSize(find.byType(SldsPullToRefresh)).height, 56);
    await tester.pumpWidget(app(SldsPullToRefreshState.collapsed));
    expect(tester.getSize(find.byType(SldsPullToRefresh)).height, 0);
    await tester.pumpWidget(app(SldsPullToRefreshState.close));
    expect(tester.getSize(find.byType(SldsPullToRefresh)).height, 0);
  });

  testWidgets('fits a narrow mobile parent', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    await tester.pumpWidget(app(SldsPullToRefreshState.loading));
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
