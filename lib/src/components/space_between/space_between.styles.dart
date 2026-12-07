import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'space_between.props.dart';

/// Styling tokens and gap resolvers for [CsSpaceBetween].
abstract final class CsSpaceBetweenStyles {
  static double resolveGap(
    CsSpaceBetweenSize size, {
    bool compact = false,
  }) {
    final base = switch (size) {
      CsSpaceBetweenSize.xxxs => spaceXxxs,
      CsSpaceBetweenSize.xxs => spaceXxs,
      CsSpaceBetweenSize.xs => spaceXs,
      CsSpaceBetweenSize.s => spaceS,
      CsSpaceBetweenSize.m => spaceM,
      CsSpaceBetweenSize.l => spaceL,
      CsSpaceBetweenSize.xl => spaceXl,
      CsSpaceBetweenSize.xxl => spaceXxl,
    };
    return CsSpacing.scaled(base, compact: compact);
  }

  static CrossAxisAlignment resolveCrossAxisAlignment(
    CsSpaceBetweenAlignItems? alignItems,
    CsSpaceBetweenDirection direction,
  ) {
    if (alignItems == null) {
      return direction == CsSpaceBetweenDirection.vertical
          ? CrossAxisAlignment.stretch
          : CrossAxisAlignment.center;
    }
    return switch (alignItems) {
      CsSpaceBetweenAlignItems.start => CrossAxisAlignment.start,
      CsSpaceBetweenAlignItems.center => CrossAxisAlignment.center,
      CsSpaceBetweenAlignItems.end => CrossAxisAlignment.end,
    };
  }
}
