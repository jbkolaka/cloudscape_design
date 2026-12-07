import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'container.props.dart';

/// Styling tokens for [CsContainer].
abstract final class CsContainerStyles {
  static EdgeInsets headerPadding({bool compact = false}) => EdgeInsets.fromLTRB(
    spaceContainerHorizontal,
    spaceContainerHeaderTop,
    spaceContainerHorizontal,
    CsSpacing.scaled(spaceXs, compact: compact),
  );

  static EdgeInsets contentPadding({
    required bool hasHeader,
    bool compact = false,
  }) => EdgeInsets.fromLTRB(
    spaceContainerHorizontal,
    hasHeader ? spaceContainerContentTop : CsSpacing.scaled(spaceL, compact: compact),
    spaceContainerHorizontal,
    CsSpacing.scaled(spaceL, compact: compact),
  );

  static EdgeInsets footerPadding({bool compact = false}) => EdgeInsets.symmetric(
    horizontal: spaceContainerHorizontal,
    vertical: CsSpacing.scaled(spaceS, compact: compact),
  );

  static BoxDecoration decoration(
    AppThemeTokens tokens,
    CsContainerVariant variant,
  ) {
    final radius = variant == CsContainerVariant.stacked
        ? BorderRadius.zero
        : CsBorderRadius.container;

    return BoxDecoration(
      color: tokens.backgroundContainerContent,
      borderRadius: radius,
      border: Border.all(
        color: tokens.isDark ? tokens.borderCard : tokens.borderDividerSecondary,
        width: borderWidthCard,
      ),
      boxShadow: tokens.isClassic || variant == CsContainerVariant.stacked
          ? const []
          : CsShadows.container(isDark: tokens.isDark),
    );
  }
}
