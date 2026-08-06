import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

/// The JSON is the source of truth for tokens. These tests fail if the
/// committed Dart drifts from it, or if a token exists in one but not the
/// other — the failure mode that let the previous "generated" file quietly
/// become hand-maintained.
void main() {
  final tokens = jsonDecode(
    File('tokens/slds_alpha.tokens.json').readAsStringSync(),
  ) as Map<String, Object?>;

  test('committed Dart matches the token source', () {
    final result = Process.runSync(
      'dart',
      ['run', 'tool/generate_tokens.dart', '--check'],
    );
    expect(
      result.exitCode,
      0,
      reason: 'Token drift detected.\n'
          '${result.stdout}${result.stderr}\n'
          'Run: dart run tool/generate_tokens.dart',
    );
  });

  test('every colour in the source resolves in all three modes', () {
    final colors = (tokens['colors']! as Map).cast<String, dynamic>();
    expect(colors, isNotEmpty);

    for (final entry in colors.entries) {
      for (final mode in ['light', 'dark', 'highContrast']) {
        final hex = entry.value[mode] as String?;
        expect(
          hex,
          isNotNull,
          reason: '${entry.key} has no $mode value in the token source',
        );
        expect(
          RegExp(r'^#[0-9a-f]{6}$').hasMatch(hex!),
          isTrue,
          reason: '${entry.key}.$mode is not a 6-digit lowercase hex: $hex',
        );
      }
    }
  });

  test('source colour values match the generated light token set', () {
    final colors = (tokens['colors']! as Map).cast<String, dynamic>();
    final light = SldsColorTokens.light();

    // Spot-check the tokens that this review cycle corrected, so a regenerate
    // that silently reverts a Figma fix fails here.
    final expectations = <String, int>{
      'textPrimary': 0xff222222,
      'surfaceRaised': 0xffeeeeee,
      'shadowColor': 0xff000000,
      'cardBorder': 0xffdddddd,
      'buttonSecondaryBorder': 0xffcdcdcd,
      'borderDefault': 0xffbcbcbc,
      'summaryBoxAccent': 0xff0e9db0,
    };
    for (final entry in expectations.entries) {
      final hex = colors[entry.key]['light'] as String;
      expect(
        int.parse('ff${hex.substring(1)}', radix: 16),
        entry.value,
        reason: '${entry.key} drifted from its Figma-verified value',
      );
    }
    expect(light.textPrimary.toARGB32(), 0xff222222);
    expect(light.surfaceRaised.toARGB32(), 0xffeeeeee);
  });

  test('dimension and typography sources cover the generated API', () {
    final dimensions = (tokens['dimensions']! as Map).cast<String, dynamic>();
    final styles = ((tokens['typography']! as Map)
        as Map<String, dynamic>)['styles'] as Map<String, dynamic>;

    expect(dimensions.containsKey('inputHeight'), isTrue);
    expect(dimensions['inputHeight']['value'], 52);
    expect(dimensions['inputHeightCompact']['value'], 32);
    expect(dimensions['radiusLg']['value'], 6);
    // Alpha channels stay integers, not overridable doubles.
    expect(dimensions['elevationAlpha']['type'], 'int');
    expect(dimensions['elevationAlpha']['value'], 31);

    expect(styles.containsKey('body1'), isTrue);
    expect(styles['body1']['fontSize'], 16);
    expect(styles['title1']['fontSize'], 18);
  });
}
