import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'divider.props.dart';
import 'divider.styles.dart';

/// Cloudscape divider line separating sections or inline items.
class CsDivider extends StatelessWidget {
  const CsDivider({
    super.key,
    this.orientation = CsDividerOrientation.horizontal,
    this.variant = CsDividerVariant.defaultVariant,
    this.thickness,
  });

  factory CsDivider.fromProps(CsDividerProps props, {Key? key}) => CsDivider(
    key: key,
    orientation: props.orientation,
    variant: props.variant,
    thickness: props.thickness,
  );

  final CsDividerOrientation orientation;
  final CsDividerVariant variant;
  final double? thickness;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final resolvedThickness = thickness ?? CsDividerStyles.defaultThickness;
    final color = CsDividerStyles.resolveColor(tokens, variant);

    if (orientation == CsDividerOrientation.vertical) {
      return Container(width: resolvedThickness, color: color);
    }
    return Container(height: resolvedThickness, color: color);
  }
}
