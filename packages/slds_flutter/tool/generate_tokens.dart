// Generates lib/src/tokens/slds_tokens.dart from tokens/slds_alpha.tokens.json.
//
// The JSON is the source of truth. Never hand-edit the generated Dart — add or
// change a token in the JSON and re-run:
//
//   dart run tool/generate_tokens.dart
//
// Pass --check to verify the committed Dart matches the JSON without writing
// (used by CI to fail the build on drift).
import 'dart:convert';
import 'dart:io';

const _source = 'tokens/slds_alpha.tokens.json';
const _target = 'lib/src/tokens/slds_tokens.dart';

void main(List<String> args) {
  final checkOnly = args.contains('--check');

  final sourceFile = File(_source);
  if (!sourceFile.existsSync()) {
    stderr.writeln('Missing $_source');
    exitCode = 1;
    return;
  }

  final tokens =
      jsonDecode(sourceFile.readAsStringSync()) as Map<String, Object?>;
  final generated = _format(_render(tokens));
  final targetFile = File(_target);

  if (checkOnly) {
    final current = targetFile.existsSync() ? targetFile.readAsStringSync() : '';
    if (current == generated) {
      stdout.writeln('Tokens up to date.');
      return;
    }
    stderr.writeln(
      'Token drift: $_target does not match $_source.\n'
      'Run `dart run tool/generate_tokens.dart` and commit the result.',
    );
    exitCode = 1;
    return;
  }

  targetFile.writeAsStringSync(generated);
  final colors = (tokens['colors']! as Map).length;
  final dimensions = (tokens['dimensions']! as Map).length;
  final styles = ((tokens['typography']! as Map)['styles']! as Map).length;
  stdout.writeln(
    'Generated $_target — $colors colors, $dimensions dimensions, '
    '$styles typography styles.',
  );
}

/// Runs `dart format` over [source] so generated output is canonical and the
/// --check comparison is not defeated by formatting differences.
String _format(String source) {
  final temp = File(
    '${Directory.systemTemp.path}/slds_tokens_${pid}_fmt.dart',
  )..writeAsStringSync(source);
  try {
    final result = Process.runSync('dart', ['format', temp.path]);
    if (result.exitCode != 0) {
      stderr.writeln('dart format failed:\n${result.stderr}');
      return source;
    }
    return temp.readAsStringSync();
  } finally {
    if (temp.existsSync()) temp.deleteSync();
  }
}

String _render(Map<String, Object?> tokens) {
  final colors = (tokens['colors']! as Map).cast<String, dynamic>();
  final dimensions = (tokens['dimensions']! as Map).cast<String, dynamic>();
  final typography = (tokens['typography']! as Map).cast<String, dynamic>();
  final styles = (typography['styles']! as Map).cast<String, dynamic>();
  final motion = (tokens['motion']! as Map).cast<String, dynamic>();

  final buffer = StringBuffer()
    ..writeln("import 'package:flutter/widgets.dart';")
    ..writeln()
    ..writeln('// GENERATED FILE — DO NOT EDIT BY HAND.')
    ..writeln('// Source: $_source')
    ..writeln('// Regenerate: dart run tool/generate_tokens.dart')
    ..writeln();

  _renderColors(buffer, colors);
  buffer.writeln();
  _renderDimensions(buffer, dimensions);
  buffer.writeln();
  _renderTypography(buffer, typography, styles);
  buffer.writeln();
  _renderMotion(buffer, motion);
  buffer.writeln();
  _renderTokenSet(buffer);

  return buffer.toString();
}

void _docs(StringBuffer buffer, Object? doc, String indent) {
  for (final line in (doc as List? ?? const []).cast<String>()) {
    buffer.writeln(line.isEmpty ? '$indent///' : '$indent/// $line');
  }
}

void _renderColors(StringBuffer buffer, Map<String, dynamic> colors) {
  buffer
    ..writeln('/// Figma-backed SLDS color tokens.')
    ..writeln('class SldsColorTokens {')
    ..writeln('  /// Creates color tokens.')
    ..writeln('  const SldsColorTokens({');
  for (final name in colors.keys) {
    buffer.writeln('    required this.$name,');
  }
  buffer
    ..writeln('  });')
    ..writeln();

  for (final entry in colors.entries) {
    _docs(buffer, entry.value['doc'], '  ');
    buffer
      ..writeln('  final Color ${entry.key};')
      ..writeln();
  }

  buffer
    ..writeln('  /// Creates a copy with only the supplied colors replaced.')
    ..writeln('  SldsColorTokens copyWith({');
  for (final name in colors.keys) {
    buffer.writeln('    Color? $name,');
  }
  buffer
    ..writeln('  }) =>')
    ..writeln('      SldsColorTokens(');
  for (final name in colors.keys) {
    buffer.writeln('        $name: $name ?? this.$name,');
  }
  buffer
    ..writeln('      );')
    ..writeln();

  const modes = <String, String>{
    'light': 'Light color mode.',
    'dark': 'Dark color mode.',
    'highContrast': 'High contrast color mode.',
  };
  for (final mode in modes.entries) {
    buffer
      ..writeln('  /// ${mode.value}')
      ..writeln(
          '  factory SldsColorTokens.${mode.key}() => const SldsColorTokens(');
    for (final entry in colors.entries) {
      final hex = entry.value[mode.key] as String;
      buffer.writeln('        ${entry.key}: Color(0xff${hex.substring(1)}),');
    }
    buffer
      ..writeln('      );')
      ..writeln();
  }

  buffer.writeln('}');
}

void _renderDimensions(StringBuffer buffer, Map<String, dynamic> dimensions) {
  buffer
    ..writeln('/// SLDS dimension tokens.')
    ..writeln('class SldsDimensionTokens {')
    ..writeln('  /// Creates dimension tokens with optional overrides keyed by '
        'token name.')
    ..writeln('  const SldsDimensionTokens({'
        'Map<String, double> overrides = const {}})')
    ..writeln('      : _overrides = overrides;')
    ..writeln()
    ..writeln('  final Map<String, double> _overrides;')
    ..writeln()
    ..writeln('  /// Replaces only the supplied dimension values.')
    ..writeln('  SldsDimensionTokens copyWith('
        '{Map<String, double> overrides = const {}}) =>')
    ..writeln(
        '      SldsDimensionTokens(overrides: {..._overrides, ...overrides});')
    ..writeln()
    ..writeln('  double _value(String name, double fallback) => '
        '_overrides[name] ?? fallback;')
    ..writeln();

  for (final entry in dimensions.entries) {
    _docs(buffer, entry.value['doc'], '  ');
    // Alpha channels are integer constants rather than overridable doubles.
    if (entry.value['type'] == 'int') {
      buffer
        ..writeln('  int get ${entry.key} => ${entry.value['value']};')
        ..writeln();
      continue;
    }
    buffer
      ..writeln("  double get ${entry.key} => "
          "_value('${entry.key}', ${entry.value['value']});")
      ..writeln();
  }

  buffer.writeln('}');
}

void _renderTypography(
  StringBuffer buffer,
  Map<String, dynamic> typography,
  Map<String, dynamic> styles,
) {
  final overridable = styles.entries
      .where((e) => e.value['overridable'] == true)
      .map((e) => e.key)
      .toList();

  buffer
    ..writeln('/// SLDS typography tokens.')
    ..writeln('class SldsTypographyTokens {')
    ..writeln('  /// Creates typography tokens.')
    ..writeln('  const SldsTypographyTokens({')
    ..writeln("    this.fontFamily = '${typography['fontFamily']}',");
  for (final name in overridable) {
    buffer.writeln('    TextStyle? $name,');
  }
  buffer
    ..writeln('  })  : ${overridable.map((n) => '_$n = $n').join(',\n        ')};')
    ..writeln();

  buffer
    ..writeln('  /// Creates a copy with only the supplied typography values '
        'replaced.')
    ..writeln('  SldsTypographyTokens copyWith({')
    ..writeln('    String? fontFamily,');
  for (final name in overridable) {
    buffer.writeln('    TextStyle? $name,');
  }
  buffer
    ..writeln('  }) =>')
    ..writeln('      SldsTypographyTokens(')
    ..writeln('        fontFamily: fontFamily ?? this.fontFamily,');
  for (final name in overridable) {
    buffer.writeln('        $name: $name ?? _$name,');
  }
  buffer
    ..writeln('      );')
    ..writeln();

  buffer
    ..writeln('  /// Font stack primary family name.')
    ..writeln('  final String fontFamily;');
  for (final name in overridable) {
    buffer.writeln('  final TextStyle? _$name;');
  }
  buffer.writeln();

  for (final entry in styles.entries) {
    final name = entry.key;
    final style = entry.value as Map<String, dynamic>;
    _docs(buffer, style['doc'], '  ');

    final base = style['base'] as String?;
    final args = <String>[
      if (base == null) 'fontFamily: fontFamily',
      if (style['fontSize'] != null) 'fontSize: ${style['fontSize']}',
      if (style['lineHeight'] != null && style['fontSize'] != null)
        'height: ${style['lineHeight']} / ${style['fontSize']}',
      if (style['fontWeight'] != null)
        'fontWeight: FontWeight.w${style['fontWeight']}',
      if (style['letterSpacing'] != null)
        'letterSpacing: ${style['letterSpacing']}',
    ];

    buffer.writeln('  TextStyle get $name =>');
    if (style['overridable'] == true) {
      buffer.writeln('      _$name ??');
    }
    buffer.writeln('      ${base == null ? 'TextStyle' : '$base.copyWith'}(');
    for (final arg in args) {
      buffer.writeln('        $arg,');
    }
    buffer
      ..writeln('      );')
      ..writeln();
  }

  buffer.writeln('}');
}

void _renderMotion(StringBuffer buffer, Map<String, dynamic> motion) {
  buffer
    ..writeln('/// SLDS motion tokens.')
    ..writeln('class SldsMotionTokens {')
    ..writeln('  /// Creates motion tokens.')
    ..writeln('  const SldsMotionTokens({')
    ..writeln('    required this.reducedMotion,')
    ..writeln('    this.fastDuration = '
        "const Duration(milliseconds: ${motion['fastMs']}),")
    ..writeln('    this.normalDuration = '
        "const Duration(milliseconds: ${motion['normalMs']}),")
    ..writeln('  });')
    ..writeln()
    ..writeln('  /// Whether reduced motion is active.')
    ..writeln('  final bool reducedMotion;')
    ..writeln()
    ..writeln('  /// Fast transition before reduced-motion handling.')
    ..writeln('  final Duration fastDuration;')
    ..writeln()
    ..writeln('  /// Normal transition before reduced-motion handling.')
    ..writeln('  final Duration normalDuration;')
    ..writeln()
    ..writeln('  /// Creates a copy with only the supplied motion values '
        'replaced.')
    ..writeln('  SldsMotionTokens copyWith({')
    ..writeln('    bool? reducedMotion,')
    ..writeln('    Duration? fastDuration,')
    ..writeln('    Duration? normalDuration,')
    ..writeln('  }) =>')
    ..writeln('      SldsMotionTokens(')
    ..writeln('        reducedMotion: reducedMotion ?? this.reducedMotion,')
    ..writeln('        fastDuration: fastDuration ?? this.fastDuration,')
    ..writeln('        normalDuration: normalDuration ?? this.normalDuration,')
    ..writeln('      );')
    ..writeln()
    ..writeln('  /// Fast transition duration.')
    ..writeln(
        '  Duration get fast => reducedMotion ? Duration.zero : fastDuration;')
    ..writeln()
    ..writeln('  /// Normal transition duration.')
    ..writeln('  Duration get normal => '
        'reducedMotion ? Duration.zero : normalDuration;')
    ..writeln('}');
}

void _renderTokenSet(StringBuffer buffer) {
  buffer
    ..writeln('/// Combined SLDS token set for a mode.')
    ..writeln('class SldsTokenSet {')
    ..writeln('  /// Creates a token set.')
    ..writeln('  const SldsTokenSet({')
    ..writeln('    required this.colors,')
    ..writeln('    this.dimensions = const SldsDimensionTokens(),')
    ..writeln('    this.typography = const SldsTypographyTokens(),')
    ..writeln('    required this.motion,')
    ..writeln('  });')
    ..writeln()
    ..writeln('  /// Color tokens.')
    ..writeln('  final SldsColorTokens colors;')
    ..writeln()
    ..writeln('  /// Dimension tokens.')
    ..writeln('  final SldsDimensionTokens dimensions;')
    ..writeln()
    ..writeln('  /// Typography tokens.')
    ..writeln('  final SldsTypographyTokens typography;')
    ..writeln()
    ..writeln('  /// Motion tokens.')
    ..writeln('  final SldsMotionTokens motion;')
    ..writeln()
    ..writeln('  /// Creates a token set with only the supplied categories '
        'replaced.')
    ..writeln('  SldsTokenSet copyWith({')
    ..writeln('    SldsColorTokens? colors,')
    ..writeln('    SldsDimensionTokens? dimensions,')
    ..writeln('    SldsTypographyTokens? typography,')
    ..writeln('    SldsMotionTokens? motion,')
    ..writeln('  }) =>')
    ..writeln('      SldsTokenSet(')
    ..writeln('        colors: colors ?? this.colors,')
    ..writeln('        dimensions: dimensions ?? this.dimensions,')
    ..writeln('        typography: typography ?? this.typography,')
    ..writeln('        motion: motion ?? this.motion,')
    ..writeln('      );')
    ..writeln();

  const modes = <String, String>{
    'light': 'Light mode token set.',
    'dark': 'Dark mode token set.',
    'highContrast': 'High contrast token set.',
  };
  for (final mode in modes.entries) {
    buffer
      ..writeln('  /// ${mode.value}')
      ..writeln('  factory SldsTokenSet.${mode.key}('
          '{bool reducedMotion = false}) =>')
      ..writeln('      SldsTokenSet(')
      ..writeln('        colors: SldsColorTokens.${mode.key}(),')
      ..writeln('        motion: SldsMotionTokens(reducedMotion: reducedMotion),')
      ..writeln('      );')
      ..writeln();
  }

  buffer.writeln('}');
}
