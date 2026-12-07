import 'package:material_ui/material_ui.dart';

import '../../themes/variables.dart';
import '../icon/index.dart';
import 'link.props.dart';
import 'link.styles.dart';

/// Cloudscape anchor/link component with primary, secondary, info, and external states.
class CsLink extends StatefulWidget {
  const CsLink({
    super.key,
    required this.label,
    this.href,
    this.external = false,
    this.externalIconAriaLabel,
    this.variant = CsLinkVariant.secondary,
    this.fontSize = CsLinkFontSize.bodyM,
    this.colorInverted = false,
    this.ariaLabel,
    this.onFollow,
  });

  factory CsLink.fromProps(CsLinkProps props, {Key? key}) => CsLink(
    key: key,
    label: props.label,
    href: props.href,
    external: props.external,
    externalIconAriaLabel: props.externalIconAriaLabel,
    variant: props.variant,
    fontSize: props.fontSize,
    colorInverted: props.colorInverted,
    ariaLabel: props.ariaLabel,
    onFollow: props.onFollow,
  );

  final String label;
  final String? href;
  final bool external;
  final String? externalIconAriaLabel;
  final CsLinkVariant variant;
  final CsLinkFontSize fontSize;
  final bool colorInverted;
  final String? ariaLabel;
  final VoidCallback? onFollow;

  @override
  State<CsLink> createState() => _CsLinkState();
}

class _CsLinkState extends State<CsLink> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final color = CsLinkStyles.resolveColor(
      tokens,
      hovered: _hovered,
      inverted: widget.colorInverted,
    );
    final resolvedSize =
        CsLinkStyles.resolveFontSize(widget.fontSize) ??
        DefaultTextStyle.of(context).style.fontSize ??
        14.0;
    final isUnderlined =
        widget.variant == CsLinkVariant.primary ||
        widget.variant == CsLinkVariant.info ||
        _hovered;

    return Semantics(
      link: true,
      label: widget.ariaLabel ?? widget.label,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowHoverHighlight: (v) => setState(() => _hovered = v),
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onFollow?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          onTap: widget.onFollow,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            decoration: _focused
                ? BoxDecoration(
                    border: Border.all(color: tokens.borderItemFocused, width: 2),
                    borderRadius: BorderRadius.circular(borderRadiusControlDefaultFocusRing),
                  )
                : null,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    widget.label,
                    style: TextStyle(
                      color: color,
                      fontSize: resolvedSize,
                      fontWeight: widget.variant == CsLinkVariant.awsuiValueLarge
                          ? FontWeight.w700
                          : FontWeight.w400,
                      decoration: isUnderlined
                          ? TextDecoration.underline
                          : TextDecoration.none,
                      decorationColor: color,
                    ),
                  ),
                ),
                if (widget.external) ...[
                  const SizedBox(width: spaceXxxs),
                  CsIcon(
                    name: CsIconName.externalIcon,
                    size: CsIconSize.small,
                    color: color,
                    ariaLabel: widget.externalIconAriaLabel,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
