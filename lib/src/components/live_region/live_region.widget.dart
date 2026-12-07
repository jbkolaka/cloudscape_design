import 'package:flutter/widgets.dart';

import 'live_region.props.dart';

/// Cloudscape accessible live-region announcement wrapper.
class CsLiveRegion extends StatelessWidget {
  const CsLiveRegion({
    super.key,
    required this.child,
    this.assertive = false,
    this.delay,
    this.message,
  });

  factory CsLiveRegion.fromProps(CsLiveRegionProps props, {Key? key}) =>
      CsLiveRegion(
        key: key,
        assertive: props.assertive,
        delay: props.delay,
        message: props.message,
        child: props.child,
      );

  final Widget child;
  final bool assertive;
  final Duration? delay;
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: message,
      child: child,
    );
  }
}
