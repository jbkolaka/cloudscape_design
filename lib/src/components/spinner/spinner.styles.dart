import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'spinner.props.dart';

/// Styling tokens for [CsSpinner].
abstract final class CsSpinnerStyles {
  static double resolveSize(CsSpinnerSize size) => switch (size) {
    CsSpinnerSize.normal => sizeIconNormal,
    CsSpinnerSize.big => sizeIconBig,
    CsSpinnerSize.large => sizeIconLarge,
  };

  static double resolveStrokeWidth(CsSpinnerSize size) => switch (size) {
    CsSpinnerSize.normal => borderWidthIconNormal,
    CsSpinnerSize.big => borderWidthIconBig,
    CsSpinnerSize.large => borderWidthIconLarge,
  };

  static Color resolveColor(AppThemeTokens tokens, CsSpinnerVariant variant) =>
      switch (variant) {
        CsSpinnerVariant.normal => tokens.textBodyDefault,
        CsSpinnerVariant.disabled => tokens.textDisabled,
        CsSpinnerVariant.inverted => tokens.textInverted,
      };
}
