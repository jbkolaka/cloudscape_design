/// Metadata for a Cloudscape design token.
library;

class CsDesignToken {
  const CsDesignToken({
    required this.name,
    required this.value,
    this.darkValue,
    this.compactValue,
    this.description,
    this.deprecated = false,
  });

  final String name;
  final String value;
  final String? darkValue;
  final String? compactValue;
  final String? description;
  final bool deprecated;
}
