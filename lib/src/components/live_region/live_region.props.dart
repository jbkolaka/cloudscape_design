import 'package:flutter/widgets.dart';

/// Politeness setting for [CsLiveRegion].
enum CsLiveRegionAssertive { polite, assertive }

/// Configuration for [CsLiveRegion].
class CsLiveRegionProps {
  const CsLiveRegionProps({
    required this.child,
    this.assertive = false,
    this.delay,
    this.message,
  });

  final Widget child;
  final bool assertive;
  final Duration? delay;
  final String? message;
}
