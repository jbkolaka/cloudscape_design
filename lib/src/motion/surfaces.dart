/// Cloudscape motion surface helpers (respecting reduced-motion preferences).
library;

import 'package:flutter/widgets.dart';

import 'tokens.dart';

/// Motion preset combining duration and curve, respecting disabled/reduced motion.
abstract final class CsMotion {
  static Duration resolveDuration(
    BuildContext context,
    Duration duration, {
    bool motionDisabled = false,
  }) {
    final disableAnimations =
        motionDisabled || MediaQuery.maybeDisableAnimationsOf(context) == true;
    return disableAnimations ? Duration.zero : duration;
  }

  static const Duration responsiveDuration = motionDurationResponsive;
  static const Curve responsiveCurve = motionEasingResponsive;

  static const Duration expressiveDuration = motionDurationExpressive;
  static const Curve expressiveCurve = motionEasingExpressive;

  static const Duration stickyDuration = motionDurationComplex;
  static const Curve stickyCurve = motionEasingSticky;
}
