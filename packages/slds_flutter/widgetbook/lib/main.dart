import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'main.directories.g.dart';

void main() => runApp(const SldsWidgetbook());

/// Flutter Web catalog for the SLDS review pilot.
@widgetbook.App()
class SldsWidgetbook extends StatelessWidget {
  const SldsWidgetbook({super.key});

  @override
  Widget build(BuildContext context) => Widgetbook.material(
    directories: directories,
    addons: [
      ThemeAddon<SldsTokenSet>(
        themes: [
          WidgetbookTheme(name: 'Light', data: SldsTokenSet.light()),
          WidgetbookTheme(name: 'Dark', data: SldsTokenSet.dark()),
          WidgetbookTheme(
            name: 'High contrast',
            data: SldsTokenSet.highContrast(),
          ),
          WidgetbookTheme(
            name: 'Reduced motion',
            data: SldsTokenSet.light(reducedMotion: true),
          ),
        ],
        themeBuilder: (_, tokens, child) => SldsTheme(
          data: tokens,
          child: Material(color: tokens.colors.surfacePage, child: child),
        ),
      ),
      LocalizationAddon(
        locales: const [Locale('en'), Locale('si'), Locale('ta')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
      ),
      ViewportAddon(const [
        ViewportData(
          name: 'Mobile',
          pixelRatio: 1,
          platform: TargetPlatform.android,
          height: 844,
          width: 390,
        ),
        ViewportData(
          name: 'Desktop',
          pixelRatio: 1,
          platform: TargetPlatform.macOS,
          height: 900,
          width: 1440,
        ),
      ]),
    ],
  );
}
