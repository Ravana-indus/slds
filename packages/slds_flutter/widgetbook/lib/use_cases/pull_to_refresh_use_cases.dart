import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma states',
  type: SldsPullToRefresh,
  path: '[Navigation]/Pull To Refresh',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=342-825',
)
Widget pullToRefreshUseCase(BuildContext context) => SldsPullToRefresh(
  loadingLabel: 'Loading…',
  semanticLabel: 'Refreshing',
  state: context.knobs.object.segmented(
    label: 'Figma state',
    options: SldsPullToRefreshState.values,
    labelBuilder: (value) => value.name,
  ),
);
