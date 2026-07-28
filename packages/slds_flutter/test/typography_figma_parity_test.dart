import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  test('Typography tokens match the named Figma foundation styles', () {
    final type = const SldsTypographyTokens();
    const expected = <String, _TextSpec>{
      'mobile body 1': _TextSpec(16, 20, FontWeight.w400, 0),
      'desktop body 2': _TextSpec(14, 22, FontWeight.w400, 0),
      'mobile caption 1': _TextSpec(12, 16, FontWeight.w400, 0),
      'desktop caption 2': _TextSpec(11, 16, FontWeight.w400, .3),
      'mobile caption 2': _TextSpec(11, 20, FontWeight.w400, 0),
      'mobile display 1': _TextSpec(36, 44, FontWeight.w500, -2),
      'desktop display 2': _TextSpec(44, 56, FontWeight.w700, -.3),
      'desktop heading 4': _TextSpec(24, 32, FontWeight.w500, -.1),
      'mobile heading 1': _TextSpec(26, 28, FontWeight.w500, 0),
      'mobile heading 2': _TextSpec(24, 32, FontWeight.w500, 0),
      'mobile heading 3': _TextSpec(22, 36, FontWeight.w700, -.5),
      'desktop heading 2': _TextSpec(28, 40, FontWeight.w700, -.2),
      'desktop title 1': _TextSpec(18, 28, FontWeight.w500, 0),
      'input field label': _TextSpec(16, 20, FontWeight.w400, 0),
      'bottom navigation label': _TextSpec(12, 18, FontWeight.w400, .2),
    };
    final actual = <String, TextStyle>{
      'mobile body 1': type.body1,
      'desktop body 2': type.body2,
      'mobile caption 1': type.caption1,
      'desktop caption 2': type.caption2,
      'mobile caption 2': type.mobileCaption2,
      'mobile display 1': type.mobileDisplay1,
      'desktop display 2': type.display2,
      'desktop heading 4': type.heading4,
      'mobile heading 1': type.heading1,
      'mobile heading 2': type.heading2,
      'mobile heading 3': type.heading3,
      'desktop heading 2': type.desktopHeading2,
      'desktop title 1': type.desktopTitle1,
      'input field label': type.fieldLabel,
      'bottom navigation label': type.bottomNavigationLabel,
    };

    for (final entry in expected.entries) {
      final style = actual[entry.key]!;
      expect(style.fontFamily, 'Google Sans', reason: entry.key);
      expect(style.fontSize, entry.value.fontSize, reason: entry.key);
      expect(style.height,
          closeTo(entry.value.lineHeight / entry.value.fontSize, .0001),
          reason: entry.key);
      expect(style.fontWeight, entry.value.weight, reason: entry.key);
      expect(style.letterSpacing, entry.value.letterSpacing, reason: entry.key);
    }
  });
}

class _TextSpec {
  const _TextSpec(
      this.fontSize, this.lineHeight, this.weight, this.letterSpacing);

  final double fontSize;
  final double lineHeight;
  final FontWeight weight;
  final double letterSpacing;
}
