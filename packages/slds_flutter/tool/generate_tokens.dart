import 'dart:convert';
import 'dart:io';

void main() {
  final source = File('tokens/slds_alpha.tokens.json');
  if (!source.existsSync()) {
    stderr.writeln('Missing tokens/slds_alpha.tokens.json');
    exitCode = 1;
    return;
  }

  final decoded = jsonDecode(source.readAsStringSync()) as Map<String, Object?>;
  final version = decoded['version'];
  stdout.writeln('SLDS token source loaded: $version');
  stdout.writeln(
    'Generation is intentionally conservative for Alpha; update lib/src/tokens/slds_tokens.dart when token schema changes.',
  );
}
