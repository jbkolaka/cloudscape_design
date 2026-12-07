import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'badge.props.dart';
import 'badge.styles.dart';

/// Cloudscape badge component for displaying counts, tags, or severity labels.
class CsBadge extends StatelessWidget {
  const CsBadge({
    super.key,
    required this.label,
    this.color = CsBadgeColor.grey,
  });

  factory CsBadge.fromProps(CsBadgeProps props, {Key? key}) => CsBadge(
    key: key,
    label: props.label,
    color: props.color,
  );

  final String label;
  final CsBadgeColor color;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final bg = CsBadgeStyles.backgroundColor(tokens, color);
    final fg = CsBadgeStyles.textColor(tokens, color);

    return Container(
      padding: CsBadgeStyles.padding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: CsBorderRadius.badge,
      ),
      child: Text(
        label,
        style: CsTypography.bodyS.copyWith(
          color: fg,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
