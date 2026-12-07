import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'divider.props.dart';

/// Styling tokens for [CsDivider].
abstract final class CsDividerStyles {
  static const double defaultThickness = borderDividerSectionWidth;

  static Color resolveColor(AppThemeTokens tokens, CsDividerVariant variant) =>
      switch (variant) {
        CsDividerVariant.defaultVariant => tokens.borderDividerDefault,
        CsDividerVariant.subtle => tokens.borderDividerSecondary,
      };
}
