/// Cloudscape TextStyle definitions ported from `style-dictionary/visual-refresh/typography.ts`.
library;

import 'package:flutter/widgets.dart';

import 'font_family.dart';
import 'font_weight.dart';
import 'scale.dart';

/// Semantic typography styles matching Cloudscape Visual Refresh.
abstract final class CsTypography {
  static const TextStyle bodyS = TextStyle(
    fontFamily: fontFamilyBase,
    fontSize: fontSizeBodyS,
    height: lineHeightBodyS / fontSizeBodyS,
    fontWeight: fontWeightNormal,
    letterSpacing: letterSpacingBodyS,
  );

  static const TextStyle bodyM = TextStyle(
    fontFamily: fontFamilyBase,
    fontSize: fontSizeBodyM,
    height: lineHeightBodyM / fontSizeBodyM,
    fontWeight: fontWeightNormal,
    letterSpacing: letterSpacingBodyM,
  );

  static const TextStyle headingXs = TextStyle(
    fontFamily: fontFamilyHeading,
    fontSize: fontSizeHeadingXs,
    height: lineHeightHeadingXs / fontSizeHeadingXs,
    fontWeight: fontWeightHeadingXs,
    letterSpacing: letterSpacingHeadingXs,
  );

  static const TextStyle headingS = TextStyle(
    fontFamily: fontFamilyHeading,
    fontSize: fontSizeHeadingS,
    height: lineHeightHeadingS / fontSizeHeadingS,
    fontWeight: fontWeightHeadingS,
    letterSpacing: letterSpacingHeadingS,
  );

  static const TextStyle headingM = TextStyle(
    fontFamily: fontFamilyHeading,
    fontSize: fontSizeHeadingM,
    height: lineHeightHeadingM / fontSizeHeadingM,
    fontWeight: fontWeightHeadingM,
    letterSpacing: letterSpacingHeadingM,
  );

  static const TextStyle headingL = TextStyle(
    fontFamily: fontFamilyHeading,
    fontSize: fontSizeHeadingL,
    height: lineHeightHeadingL / fontSizeHeadingL,
    fontWeight: fontWeightHeadingL,
    letterSpacing: letterSpacingHeadingL,
  );

  static const TextStyle headingXl = TextStyle(
    fontFamily: fontFamilyHeading,
    fontSize: fontSizeHeadingXl,
    height: lineHeightHeadingXl / fontSizeHeadingXl,
    fontWeight: fontWeightHeadingXl,
    letterSpacing: letterSpacingHeadingXl,
  );

  static const TextStyle displayL = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: fontSizeDisplayL,
    height: lineHeightDisplayL / fontSizeDisplayL,
    fontWeight: fontWeightDisplayL,
    letterSpacing: letterSpacingDisplayL,
  );

  static const TextStyle displayXl = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: fontSizeDisplayXl,
    height: lineHeightDisplayXl / fontSizeDisplayXl,
    fontWeight: fontWeightDisplayXl,
    letterSpacing: letterSpacingDisplayXl,
  );

  static const TextStyle code = TextStyle(
    fontFamily: fontFamilyMonospace,
    fontSize: fontSizeBodyS,
    height: lineHeightBodyS / fontSizeBodyS,
    fontWeight: fontWeightNormal,
  );

  static const TextStyle button = TextStyle(
    fontFamily: fontFamilyBase,
    fontSize: fontSizeBodyM,
    height: lineHeightBodyM / fontSizeBodyM,
    fontWeight: fontWeightButton,
    letterSpacing: letterSpacingButton,
  );

  static const TextStyle formLabel = TextStyle(
    fontFamily: fontFamilyBase,
    fontSize: fontSizeFormLabel,
    height: lineHeightFormLabel / fontSizeFormLabel,
    fontWeight: fontWeightFormLabel,
  );
}
