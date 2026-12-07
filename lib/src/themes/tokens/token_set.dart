/// Complete token set for a Cloudscape theme mode.
library;

class CsTokenSet {
  const CsTokenSet({
    required this.id,
    required this.tokens,
  });

  final String id;
  final Map<String, String> tokens;

  String? operator [](String key) => tokens[key];
}
