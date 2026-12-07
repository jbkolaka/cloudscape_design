import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../../type/tokens.dart';
import 'header.props.dart';

/// Styling tokens for [CsHeader].
abstract final class CsHeaderStyles {
  static TextStyle titleStyle(
    AppThemeTokens tokens,
    CsHeaderVariant variant,
  ) {
    final base = switch (variant) {
      CsHeaderVariant.h1 || CsHeaderVariant.awsuiH1Sticky => CsTypography.headingXl,
      CsHeaderVariant.h2 => CsTypography.headingL,
      CsHeaderVariant.h3 => CsTypography.headingM,
    };
    return base.copyWith(color: tokens.textHeadingDefault);
  }

  static TextStyle counterStyle(
    AppThemeTokens tokens,
    CsHeaderVariant variant,
  ) {
    final size = switch (variant) {
      CsHeaderVariant.h1 || CsHeaderVariant.awsuiH1Sticky => fontSizeHeadingXl,
      CsHeaderVariant.h2 => fontSizeHeadingL,
      CsHeaderVariant.h3 => fontSizeHeadingM,
    };
    return TextStyle(
      fontFamily: fontFamilyHeading,
      fontSize: size,
      fontWeight: FontWeight.w400,
      color: tokens.textCounter,
    );
  }

  static TextStyle descriptionStyle(AppThemeTokens tokens) =>
      CsTypography.bodyM.copyWith(color: tokens.textHeadingSecondary);
}
