/// Cloudscape grid breakpoint definitions (`default`, `xxs`, `xs`, `s`, `m`, `l`, `xl`).
library;

import '../layout/breakpoint.dart';

enum CsGridBreakpoint {
  defaultSize(0),
  xxs(CsBreakpoints.xxSmall),
  xs(CsBreakpoints.xSmall),
  s(CsBreakpoints.small),
  m(CsBreakpoints.medium),
  l(CsBreakpoints.large),
  xl(CsBreakpoints.xLarge);

  const CsGridBreakpoint(this.minWidth);

  final double minWidth;

  static CsGridBreakpoint fromWidth(double width) {
    if (width >= xl.minWidth) return CsGridBreakpoint.xl;
    if (width >= l.minWidth) return CsGridBreakpoint.l;
    if (width >= m.minWidth) return CsGridBreakpoint.m;
    if (width >= s.minWidth) return CsGridBreakpoint.s;
    if (width >= xs.minWidth) return CsGridBreakpoint.xs;
    if (width >= xxs.minWidth) return CsGridBreakpoint.xxs;
    return CsGridBreakpoint.defaultSize;
  }
}
