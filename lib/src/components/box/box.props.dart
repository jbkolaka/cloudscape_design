import 'package:flutter/widgets.dart';

/// Semantic element variants for [CsBox].
enum CsBoxVariant {
  div,
  span,
  h1,
  h2,
  h3,
  h4,
  h5,
  p,
  strong,
  small,
  code,
  pre,
  samp,
  awsuiKeyLabel,
  awsuiGenAiLabel,
  awsuiValueLarge,
  awsuiInlineCode,
}

/// Spacing scale tokens supported by [CsBox].
enum CsBoxSpacingSize { none, xxxs, xxs, xs, s, m, l, xl, xxl, xxxl }

/// Side-specific spacing for [CsBox] margin and padding.
class CsBoxSpacing {
  const CsBoxSpacing({
    this.top,
    this.right,
    this.bottom,
    this.left,
    this.horizontal,
    this.vertical,
    this.all,
  });

  const CsBoxSpacing.all(CsBoxSpacingSize size)
      : all = size,
        top = null,
        right = null,
        bottom = null,
        left = null,
        horizontal = null,
        vertical = null;

  const CsBoxSpacing.symmetric({
    this.horizontal,
    this.vertical,
  })  : all = null,
        top = null,
        right = null,
        bottom = null,
        left = null;

  final CsBoxSpacingSize? top;
  final CsBoxSpacingSize? right;
  final CsBoxSpacingSize? bottom;
  final CsBoxSpacingSize? left;
  final CsBoxSpacingSize? horizontal;
  final CsBoxSpacingSize? vertical;
  final CsBoxSpacingSize? all;
}

/// Color variants for [CsBox].
enum CsBoxColor {
  inherit,
  textBodySecondary,
  textStatusError,
  textStatusSuccess,
  textStatusInfo,
  textStatusWarning,
  textStatusInactive,
  textLabel,
}

/// Font size options for [CsBox].
enum CsBoxFontSize {
  bodyS,
  bodyM,
  headingXs,
  headingS,
  headingM,
  headingL,
  headingXl,
  displayL,
  displayXl,
}

/// Font weight options for [CsBox].
enum CsBoxFontWeight { light, normal, bold, heavy }

/// Display options for [CsBox].
enum CsBoxDisplay { block, inline, inlineBlock, none }

/// Configuration for [CsBox].
class CsBoxProps {
  const CsBoxProps({
    this.variant = CsBoxVariant.div,
    this.display,
    this.margin,
    this.padding,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.text,
    this.child,
  });

  final CsBoxVariant variant;
  final CsBoxDisplay? display;
  final CsBoxSpacing? margin;
  final CsBoxSpacing? padding;
  final CsBoxColor? color;
  final CsBoxFontSize? fontSize;
  final CsBoxFontWeight? fontWeight;
  final TextAlign? textAlign;
  final String? text;
  final Widget? child;
}
