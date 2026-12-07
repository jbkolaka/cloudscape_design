import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

/// Styling tokens for [CsErrorBoundary].
abstract final class CsErrorBoundaryStyles {
  static BoxDecoration decoration(AppThemeTokens tokens) => BoxDecoration(
    color: tokens.backgroundStatusError,
    border: Border.all(color: tokens.borderStatusError, width: borderWidthAlert),
    borderRadius: CsBorderRadius.alert,
  );
}
