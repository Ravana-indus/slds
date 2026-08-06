import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The entry points exist so a mobile app does not have to import web-only
/// controls and page sections. That guarantee is only as good as the
/// classification staying complete, so this fails when a new component file
/// is added without being placed in exactly one surface.
void main() {
  List<String> exportsOf(String barrel) => File('lib/$barrel.dart')
      .readAsLinesSync()
      .map((line) => RegExp(r"export 'src/components/(slds_\w+)\.dart';")
          .firstMatch(line)
          ?.group(1))
      .whereType<String>()
      .toList();

  final componentFiles = Directory('lib/src/components')
      .listSync()
      .map((entity) => entity.uri.pathSegments.last)
      .where((name) => name.startsWith('slds_') && name.endsWith('.dart'))
      .map((name) => name.substring(0, name.length - '.dart'.length))
      .toSet();

  final mobile = exportsOf('mobile');
  final web = exportsOf('web');
  final sections = exportsOf('sections');

  test('every component belongs to exactly one surface', () {
    final all = [...mobile, ...web, ...sections];
    final counts = <String, int>{};
    for (final name in all) {
      counts[name] = (counts[name] ?? 0) + 1;
    }

    final duplicated = counts.entries.where((e) => e.value > 1).map((e) => e.key);
    expect(duplicated, isEmpty, reason: 'exported from more than one surface');

    final unclassified = componentFiles.difference(all.toSet());
    expect(
      unclassified,
      isEmpty,
      reason: 'new component files must be added to mobile.dart, web.dart or '
          'sections.dart so the mobile surface stays curated',
    );

    final missingFiles = all.toSet().difference(componentFiles);
    expect(missingFiles, isEmpty, reason: 'exported files that do not exist');
  });

  test('the mobile surface excludes web-only controls and page sections', () {
    // Spot-check the components N-able specifically called out as irrelevant
    // to a Flutter mobile app.
    for (final webOnly in [
      'slds_breadcrumb',
      'slds_pagination',
      'slds_skip_link',
      'slds_time_picker',
      'slds_range_slider',
    ]) {
      expect(mobile, isNot(contains(webOnly)));
      expect(web, contains(webOnly));
    }

    for (final section in [
      'slds_footer',
      'slds_masthead',
      'slds_contact_form',
      'slds_cookie_consent',
    ]) {
      expect(mobile, isNot(contains(section)));
      expect(sections, contains(section));
    }
  });

  test('the mobile surface keeps the components a mobile app needs', () {
    for (final name in [
      'slds_button',
      'slds_input',
      'slds_bottom_sheet',
      'slds_bottom_tab_bar',
      'slds_pull_to_refresh',
      'slds_button_dock',
      'slds_otp_field',
      'slds_mobile_number_input',
    ]) {
      expect(mobile, contains(name));
    }
  });

  test('the legacy entry point still exports everything', () {
    final legacy = exportsOf('slds_flutter').toSet();
    expect(
      componentFiles.difference(legacy),
      isEmpty,
      reason: 'slds_flutter.dart must stay a complete surface so existing '
          'imports keep working',
    );
  });
}
