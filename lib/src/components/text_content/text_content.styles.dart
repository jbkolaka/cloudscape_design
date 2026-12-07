import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

/// Typography styles for [CsTextContent].
abstract final class CsTextContentStyles {
  static TextStyle bodyStyle(AppThemeTokens tokens) =>
      CsTypography.bodyM.copyWith(color: tokens.textBodyDefault);

  static TextStyle heading1(AppThemeTokens tokens) =>
      CsTypography.headingXl.copyWith(color: tokens.textHeadingDefault);

  static TextStyle heading2(AppThemeTokens tokens) =>
      CsTypography.headingL.copyWith(color: tokens.textHeadingDefault);

  static TextStyle heading3(AppThemeTokens tokens) =>
      CsTypography.headingM.copyWith(color: tokens.textHeadingDefault);

  static TextStyle small(AppThemeTokens tokens) =>
      CsTypography.bodyS.copyWith(color: tokens.textSmall);
}
