import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'button.props.dart';

/// Styling tokens and color/dimension resolvers for [CsButton].
abstract final class CsButtonStyles {
  static Color backgroundColor(
    AppThemeTokens tokens,
    CsButtonVariant variant,
    CsWidgetState state,
  ) {
    final disabled = state == CsWidgetState.disabled;
    final pressed = state == CsWidgetState.pressed;
    final hovered = state == CsWidgetState.hovered;

    switch (variant) {
      case CsButtonVariant.primary:
        if (disabled) return tokens.backgroundButtonPrimaryDisabled;
        if (pressed) return tokens.backgroundButtonPrimaryActive;
        if (hovered) return tokens.backgroundButtonPrimaryHover;
        return tokens.backgroundButtonPrimaryDefault;
      case CsButtonVariant.normal:
        if (disabled) return tokens.backgroundButtonNormalDisabled;
        if (pressed) return tokens.backgroundButtonNormalActive;
        if (hovered) return tokens.backgroundButtonNormalHover;
        return tokens.backgroundButtonNormalDefault;
      case CsButtonVariant.link:
      case CsButtonVariant.inlineLink:
        if (disabled) return CsColors.transparent;
        if (pressed) return tokens.backgroundButtonLinkActive;
        if (hovered) return tokens.backgroundButtonLinkHover;
        return tokens.backgroundButtonLinkDefault;
      case CsButtonVariant.icon:
      case CsButtonVariant.inlineIcon:
        if (disabled) return CsColors.transparent;
        if (pressed) return tokens.backgroundButtonLinkActive;
        if (hovered) return tokens.backgroundButtonLinkHover;
        return CsColors.transparent;
    }
  }

  static Color foregroundColor(
    AppThemeTokens tokens,
    CsButtonVariant variant,
    CsWidgetState state,
  ) {
    final disabled = state == CsWidgetState.disabled;
    final pressedOrHovered =
        state == CsWidgetState.pressed || state == CsWidgetState.hovered;

    switch (variant) {
      case CsButtonVariant.primary:
        if (disabled) return tokens.textButtonPrimaryDisabled;
        return pressedOrHovered
            ? tokens.textButtonPrimaryHover
            : tokens.textButtonPrimaryDefault;
      case CsButtonVariant.normal:
      case CsButtonVariant.link:
      case CsButtonVariant.inlineLink:
        if (disabled) return tokens.textButtonNormalDisabled;
        return pressedOrHovered
            ? tokens.textButtonNormalHover
            : tokens.textButtonNormalDefault;
      case CsButtonVariant.icon:
      case CsButtonVariant.inlineIcon:
        if (disabled) return tokens.textButtonIconDisabled;
        return pressedOrHovered
            ? tokens.textInteractiveHover
            : tokens.textInteractiveDefault;
    }
  }

  static Color borderColor(
    AppThemeTokens tokens,
    CsButtonVariant variant,
    CsWidgetState state,
  ) {
    final disabled = state == CsWidgetState.disabled;
    final pressed = state == CsWidgetState.pressed;
    final hovered = state == CsWidgetState.hovered;

    switch (variant) {
      case CsButtonVariant.primary:
        if (disabled) return tokens.borderButtonPrimaryDisabled;
        if (pressed || hovered) return tokens.borderButtonPrimaryHover;
        return tokens.borderButtonPrimaryDefault;
      case CsButtonVariant.normal:
        if (disabled) return tokens.borderButtonNormalDisabled;
        if (pressed) return tokens.borderButtonNormalActive;
        if (hovered) return tokens.borderButtonNormalHover;
        return tokens.borderButtonNormalDefault;
      case CsButtonVariant.link:
      case CsButtonVariant.inlineLink:
      case CsButtonVariant.icon:
      case CsButtonVariant.inlineIcon:
        return CsColors.transparent;
    }
  }

  static EdgeInsets padding(
    CsButtonVariant variant, {
    bool compact = false,
  }) {
    final vertical = compact ? spaceXxxs : spaceButtonVertical;
    switch (variant) {
      case CsButtonVariant.primary:
      case CsButtonVariant.normal:
      case CsButtonVariant.link:
        return EdgeInsets.symmetric(
          horizontal: compact ? spaceM : spaceButtonHorizontal,
          vertical: vertical,
        );
      case CsButtonVariant.icon:
        return EdgeInsets.all(compact ? spaceXxs : spaceButtonIconOnlyHorizontal);
      case CsButtonVariant.inlineIcon:
      case CsButtonVariant.inlineLink:
        return const EdgeInsets.symmetric(horizontal: spaceXxs, vertical: 2);
    }
  }

  static const Duration animationDuration = motionDurationFast;
  static const Curve animationCurve = motionEasingTransitionQuick;
}
