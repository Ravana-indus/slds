import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma layouts',
  type: SldsPagination,
  path: '[Navigation]/Pagination',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1023-34230',
)
Widget paginationUseCase(BuildContext context) => Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    for (final type in SldsPaginationType.values) ...[
      Text(type.name),
      const SizedBox(height: 8),
      SldsPagination(
        currentPage: switch (type) {
          SldsPaginationType.withCounter ||
          SldsPaginationType.withoutCounter => 2,
          SldsPaginationType.withCounterStart => 1,
          SldsPaginationType.withCounterMiddle => 10,
          SldsPaginationType.withCounterEnd => 16,
        },
        totalPages: switch (type) {
          SldsPaginationType.withCounter ||
          SldsPaginationType.withoutCounter => 4,
          SldsPaginationType.withCounterStart ||
          SldsPaginationType.withCounterEnd => 16,
          SldsPaginationType.withCounterMiddle => 25,
        },
        type: type,
        onPageChanged: (_) {},
        firstPageSemanticLabel: 'First page',
        previousPageSemanticLabel: 'Previous page',
        nextPageSemanticLabel: 'Next page',
        lastPageSemanticLabel: 'Last page',
      ),
      const SizedBox(height: 24),
    ],
  ],
);
