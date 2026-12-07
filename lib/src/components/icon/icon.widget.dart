import 'package:material_ui/material_ui.dart';

import '../../themes/variables.dart';
import '../icon_provider/index.dart';
import 'icon.props.dart';
import 'icon.styles.dart';

/// Cloudscape icon component supporting built-in icons, sizes, variants, and
/// [CsIconProvider] overrides.
class CsIcon extends StatelessWidget {
  const CsIcon({
    super.key,
    this.name,
    this.size = CsIconSize.normal,
    this.variant = CsIconVariant.normal,
    this.customIcon,
    this.ariaLabel,
    this.color,
  });

  factory CsIcon.fromProps(CsIconProps props, {Key? key}) => CsIcon(
    key: key,
    name: props.name,
    size: props.size,
    variant: props.variant,
    customIcon: props.customIcon,
    ariaLabel: props.ariaLabel,
    color: props.color,
  );

  final CsIconName? name;
  final CsIconSize size;
  final CsIconVariant variant;
  final Widget? customIcon;
  final String? ariaLabel;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final defaultTextStyle = DefaultTextStyle.of(context).style;
    final iconTheme = IconTheme.of(context);
    final resolvedSize = CsIconStyles.resolveSize(
      size,
      inheritedFontSize: defaultTextStyle.fontSize,
    );
    final resolvedColor =
        color ??
        CsIconStyles.resolveColor(
          tokens,
          variant,
          inheritedColor: iconTheme.color ?? defaultTextStyle.color,
        );

    final override = name != null ? CsIconProvider.iconOverrideOf(context, name!) : null;
    final Widget content;
    if (customIcon != null) {
      content = IconTheme(
        data: IconThemeData(size: resolvedSize, color: resolvedColor),
        child: SizedBox(
          width: resolvedSize,
          height: resolvedSize,
          child: FittedBox(fit: BoxFit.contain, child: customIcon),
        ),
      );
    } else if (override != null) {
      content = IconTheme(
        data: IconThemeData(size: resolvedSize, color: resolvedColor),
        child: override,
      );
    } else if (name != null) {
      content = Icon(
        CsIconStyles.iconDataFor(name!),
        size: resolvedSize,
        color: resolvedColor,
        semanticLabel: ariaLabel,
      );
    } else {
      content = SizedBox(width: resolvedSize, height: resolvedSize);
    }

    if (ariaLabel != null && customIcon != null) {
      return Semantics(label: ariaLabel, image: true, child: content);
    }
    return content;
  }
}
