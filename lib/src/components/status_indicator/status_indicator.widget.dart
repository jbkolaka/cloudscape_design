import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../icon/index.dart';
import '../spinner/index.dart';
import 'status_indicator.props.dart';
import 'status_indicator.styles.dart';

/// Cloudscape status indicator communicating resource/operation state.
class CsStatusIndicator extends StatelessWidget {
  const CsStatusIndicator({
    super.key,
    this.type = CsStatusIndicatorType.success,
    this.label,
    this.child,
    this.iconAriaLabel,
    this.colorOverride,
    this.wrapText = true,
  });

  factory CsStatusIndicator.fromProps(CsStatusIndicatorProps props, {Key? key}) =>
      CsStatusIndicator(
        key: key,
        type: props.type,
        label: props.label,
        iconAriaLabel: props.iconAriaLabel,
        colorOverride: props.colorOverride,
        wrapText: props.wrapText,
      );

  final CsStatusIndicatorType type;
  final String? label;
  final Widget? child;
  final String? iconAriaLabel;
  final CsStatusIndicatorColor? colorOverride;
  final bool wrapText;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final color = CsStatusIndicatorStyles.resolveColor(
      tokens,
      type,
      colorOverride,
    );
    final iconName = CsStatusIndicatorStyles.resolveIcon(type);

    final leading = type == CsStatusIndicatorType.loading
        ? CsSpinner(size: CsSpinnerSize.normal, color: color)
        : CsIcon(
            name: iconName,
            color: color,
            size: CsIconSize.normal,
            ariaLabel: iconAriaLabel,
          );

    final textContent = child ??
        (label != null
            ? Text(
                label!,
                maxLines: wrapText ? null : 1,
                overflow: wrapText ? null : TextOverflow.ellipsis,
                style: CsTypography.bodyM.copyWith(color: color),
              )
            : null);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        leading,
        if (textContent != null) ...[
          const SizedBox(width: spaceXs),
          Flexible(
            child: DefaultTextStyle(
              style: CsTypography.bodyM.copyWith(color: color),
              child: textContent,
            ),
          ),
        ],
      ],
    );
  }
}
