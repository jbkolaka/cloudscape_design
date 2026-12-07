/// Responsive 12-column grid calculation helpers for Cloudscape.
library;

import 'breakpoint.dart';
import 'config.dart';

/// Resolves a breakpoint-mapped integer (e.g. colspan or offset) for a given width.
int resolveGridBreakpointValue(
  Map<CsGridBreakpoint, int> mapping,
  double width, {
  int fallback = 12,
}) {
  final current = CsGridBreakpoint.fromWidth(width);
  const ordered = [
    CsGridBreakpoint.xl,
    CsGridBreakpoint.l,
    CsGridBreakpoint.m,
    CsGridBreakpoint.s,
    CsGridBreakpoint.xs,
    CsGridBreakpoint.xxs,
    CsGridBreakpoint.defaultSize,
  ];

  final startIndex = ordered.indexOf(current);
  for (var i = startIndex; i < ordered.length; i++) {
    final value = mapping[ordered[i]];
    if (value != null) {
      return value.clamp(0, CsGridConfig.totalColumns);
    }
  }
  return mapping[CsGridBreakpoint.defaultSize] ?? fallback;
}
