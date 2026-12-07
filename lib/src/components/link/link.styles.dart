import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../../type/tokens.dart';
import 'link.props.dart';

/// Styling tokens for [CsLink].
abstract final class CsLinkStyles {
  static Color resolveColor(
    AppThemeTokens tokens, {
    required bool hovered,
    required bool inverted,
  }) {
    if (inverted) {
      return hovered ? tokens.textInverted : tokens.textNotificationDefault;
    }
    return hovered ? tokens.textLinkHover : tokens.textLinkDefault;
  }

  static double? resolveFontSize(CsLinkFontSize fontSize) => switch (fontSize) {
    CsLinkFontSize.bodyS => fontSizeBodyS,
    CsLinkFontSize.bodyM => fontSizeBodyM,
    CsLinkFontSize.headingXs => fontSizeHeadingXs,
    CsLinkFontSize.headingS => fontSizeHeadingS,
    CsLinkFontSize.headingM => fontSizeHeadingM,
    CsLinkFontSize.headingL => fontSizeHeadingL,
    CsLinkFontSize.headingXl => fontSizeHeadingXl,
    CsLinkFontSize.displayL => fontSizeDisplayL,
    CsLinkFontSize.inherit => null,
  };
}
