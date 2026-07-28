import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host({required Widget child, double width = 1400}) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: SizedBox(width: width, child: child)),
      ),
    );

void main() {
  testWidgets('renders the Figma middle pagination controls and ellipses',
      (tester) async {
    await tester.pumpWidget(_host(
      child: SldsPagination(
        currentPage: 10,
        totalPages: 25,
        type: SldsPaginationType.withCounterMiddle,
        onPageChanged: (_) {},
        firstPageSemanticLabel: 'First page',
        previousPageSemanticLabel: 'Previous page',
        nextPageSemanticLabel: 'Next page',
        lastPageSemanticLabel: 'Last page',
      ),
    ));

    expect(find.text('…'), findsNWidgets(2));
    expect(find.text('9'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    expect(find.text('11'), findsOneWidget);
    expect(find.byIcon(Icons.first_page), findsOneWidget);
    expect(find.byIcon(Icons.last_page), findsOneWidget);
    expect(find.byType(GestureDetector), findsNWidgets(9));
    expect(
        tester.getSize(find.byType(GestureDetector).first), const Size(36, 36));
  });

  testWidgets('uses the source 68px row and 12px control gaps', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1440, 200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_host(
      child: SldsPagination(
        currentPage: 2,
        totalPages: 4,
        type: SldsPaginationType.withCounter,
        onPageChanged: (_) {},
      ),
    ));

    final row = find.byWidgetPredicate(
      (widget) => widget is SizedBox && widget.height == 68,
    );
    expect(tester.getSize(row), const Size(1400, 68));
    final controls = find.byType(GestureDetector);
    expect(controls, findsNWidgets(6));
    final first = tester.getTopLeft(controls.at(0));
    final second = tester.getTopLeft(controls.at(1));
    expect(second.dx - first.dx, 48);
  });

  testWidgets(
      'full pagination uses supplied localized metadata and stays responsive',
      (tester) async {
    var selectedSize = 10;
    await tester.pumpWidget(_host(
      width: 320,
      child: SldsPagination(
        currentPage: 1,
        totalPages: 16,
        type: SldsPaginationType.withCounter,
        onPageChanged: (_) {},
        itemRangeLabel: '1–05 of 76 items',
        itemsPerPageLabel: 'Items per Page',
        pageSize: selectedSize,
        pageSizeOptions: const [10, 25],
        onPageSizeChanged: (value) => selectedSize = value,
      ),
    ));

    expect(tester.takeException(), isNull);
    expect(find.text('1–05 of 76 items'), findsOneWidget);
    expect(find.text('Items per Page'), findsOneWidget);
    expect(find.text('…'), findsOneWidget);
  });
}
