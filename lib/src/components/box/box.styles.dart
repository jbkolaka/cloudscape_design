import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../../type/tokens.dart';
import 'box.props.dart';

/// Styling resolvers for [CsBox].
abstract final class CsBoxStyles {
  static double resolveSpacingValue(
    CsBoxSpacingSize? size, {
    bool compact = false,
  }) {
    if (size == null) return 0;
    final base = switch (size) {
      CsBoxSpacingSize.none => spaceNone,
      CsBoxSpacingSize.xxxs => spaceXxxs,
      CsBoxSpacingSize.xxs => spaceXxs,
      CsBoxSpacingSize.xs => spaceXs,
      CsBoxSpacingSize.s => spaceS,
      CsBoxSpacingSize.m => spaceM,
      CsBoxSpacingSize.l => spaceL,
      CsBoxSpacingSize.xl => spaceXl,
      CsBoxSpacingSize.xxl => spaceXxl,
      CsBoxSpacingSize.xxxl => spaceXxxl,
    };
    return CsSpacing.scaled(base, compact: compact);
  }

  static EdgeInsets resolveEdgeInsets(
    CsBoxSpacing? spacing, {
    bool compact = false,
  }) {
    if (spacing == null) return EdgeInsets.zero;
    if (spacing.all != null) {
      return EdgeInsets.all(
        resolveSpacingValue(spacing.all, compact: compact),
      );
    }
    final v = resolveSpacingValue(spacing.vertical, compact: compact);
    final h = resolveSpacingValue(spacing.horizontal, compact: compact);
    return EdgeInsets.only(
      top: spacing.top != null
          ? resolveSpacingValue(spacing.top, compact: compact)
          : v,
      right: spacing.right != null
          ? resolveSpacingValue(spacing.right, compact: compact)
          : h,
      bottom: spacing.bottom != null
          ? resolveSpacingValue(spacing.bottom, compact: compact)
          : v,
      left: spacing.left != null
          ? resolveSpacingValue(spacing.left, compact: compact)
          : h,
    );
  }

  static Color? resolveColor(AppThemeTokens tokens, CsBoxColor? color) {
    if (color == null || color == CsBoxColor.inherit) return null;
    return switch (color) {
      CsBoxColor.inherit => null,
      CsBoxColor.textBodySecondary => tokens.textBodySecondary,
      CsBoxColor.textStatusError => tokens.textStatusError,
      CsBoxColor.textStatusSuccess => tokens.textStatusSuccess,
      CsBoxColor.textStatusInfo => tokens.textStatusInfo,
      CsBoxColor.textStatusWarning => tokens.textStatusWarning,
      CsBoxColor.textStatusInactive => tokens.textStatusInactive,
      CsBoxColor.textLabel => tokens.textFormLabel,
    };
  }

  static TextStyle resolveTextStyle(
    AppThemeTokens tokens, {
    required CsBoxVariant variant,
    CsBoxColor? color,
    CsBoxFontSize? fontSize,
    CsBoxFontWeight? fontWeight,
  }) {
    var base = switch (variant) {
      CsBoxVariant.h1 => CsTypography.headingXl.copyWith(color: tokens.textHeadingDefault),
      CsBoxVariant.h2 => CsTypography.headingL.copyWith(color: tokens.textHeadingDefault),
      CsBoxVariant.h3 => CsTypography.headingM.copyWith(color: tokens.textHeadingDefault),
      CsBoxVariant.h4 => CsTypography.headingS.copyWith(color: tokens.textHeadingDefault),
      CsBoxVariant.h5 => CsTypography.headingXs.copyWith(color: tokens.textHeadingDefault),
      CsBoxVariant.small => CsTypography.bodyS.copyWith(color: tokens.textSmall),
      CsBoxVariant.strong => CsTypography.bodyM.copyWith(
        color: tokens.textBodyDefault,
        fontWeight: fontWeightBold,
      ),
      CsBoxVariant.code ||
      CsBoxVariant.pre ||
      CsBoxVariant.samp ||
      CsBoxVariant.awsuiInlineCode =>
        CsTypography.code.copyWith(color: tokens.textBodyDefault),
      CsBoxVariant.awsuiKeyLabel => CsTypography.formLabel.copyWith(
        color: tokens.textFormLabel,
      ),
      CsBoxVariant.awsuiGenAiLabel => CsTypography.bodyS.copyWith(
        color: tokens.textLabelGenAi,
        fontWeight: fontWeightBold,
      ),
      CsBoxVariant.awsuiValueLarge => CsTypography.displayL.copyWith(
        color: tokens.textHeadingDefault,
      ),
      CsBoxVariant.div ||
      CsBoxVariant.span ||
      CsBoxVariant.p =>
        CsTypography.bodyM.copyWith(color: tokens.textBodyDefault),
    };

    final resolvedColor = resolveColor(tokens, color);
    if (resolvedColor != null) {
      base = base.copyWith(color: resolvedColor);
    }

    if (fontSize != null) {
      final sizeVal = switch (fontSize) {
        CsBoxFontSize.bodyS => fontSizeBodyS,
        CsBoxFontSize.bodyM => fontSizeBodyM,
        CsBoxFontSize.headingXs => fontSizeHeadingXs,
        CsBoxFontSize.headingS => fontSizeHeadingS,
        CsBoxFontSize.headingM => fontSizeHeadingM,
        CsBoxFontSize.headingL => fontSizeHeadingL,
        CsBoxFontSize.headingXl => fontSizeHeadingXl,
        CsBoxFontSize.displayL => fontSizeDisplayL,
        CsBoxFontSize.displayXl => fontSizeDisplayXl,
      };
      base = base.copyWith(fontSize: sizeVal);
    }

    if (fontWeight != null) {
      final weightVal = switch (fontWeight) {
        CsBoxFontWeight.light => fontWeightLighter,
        CsBoxFontWeight.normal => fontWeightNormal,
        CsBoxFontWeight.bold => fontWeightBold,
        CsBoxFontWeight.heavy => fontWeightHeavy,
      };
      base = base.copyWith(fontWeight: weightVal);
    }

    return base;
  }
}
