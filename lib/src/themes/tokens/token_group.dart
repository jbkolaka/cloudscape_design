/// Named group of related Cloudscape design tokens.
library;

import 'token.dart';

class CsTokenGroup {
  const CsTokenGroup({
    required this.name,
    required this.tokens,
  });

  final String name;
  final List<CsDesignToken> tokens;
}
