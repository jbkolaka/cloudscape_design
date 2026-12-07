/// Cloudscape breakpoints ported from `src/internal/styles/foundation/breakpoints.scss`.
library;

import 'package:flutter/widgets.dart';

/// Cloudscape responsive breakpoint widths in logical pixels.
enum CsBreakpoint {
  xxxSmall(0),
  xxSmall(576),
  xSmall(688),
  small(992),
  medium(1200),
  large(1400),
  xLarge(1920),
  xxLarge(2540);

  const CsBreakpoint(this.minWidth);

  final double minWidth;
}

/// Breakpoint utilities for Cloudscape responsive layouts.
abstract final class CsBreakpoints {
  static const double xxxSmall = 0.0;
  static const double xxSmall = 576.0;
  static const double xSmall = 688.0;
  static const double small = 992.0;
  static const double medium = 1200.0;
  static const double large = 1400.0;
  static const double xLarge = 1920.0;
  static const double xxLarge = 2540.0;

  static CsBreakpoint fromWidth(double width) {
    if (width >= xxLarge) return CsBreakpoint.xxLarge;
    if (width >= xLarge) return CsBreakpoint.xLarge;
    if (width >= large) return CsBreakpoint.large;
    if (width >= medium) return CsBreakpoint.medium;
    if (width >= small) return CsBreakpoint.small;
    if (width >= xSmall) return CsBreakpoint.xSmall;
    if (width >= xxSmall) return CsBreakpoint.xxSmall;
    return CsBreakpoint.xxxSmall;
  }

  static CsBreakpoint of(BuildContext context) =>
      fromWidth(MediaQuery.sizeOf(context).width);
}
