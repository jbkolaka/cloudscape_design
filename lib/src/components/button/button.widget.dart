import 'package:material_ui/material_ui.dart';

import '../../themes/variables.dart';
import '../enable/index.dart';
import '../icon/index.dart';
import '../inherited_styles/index.dart';
import '../spinner/index.dart';
import 'button.props.dart';
import 'button.styles.dart';

/// Cloudscape action button supporting `primary`, `normal`, `link`, `icon`,
/// `inlineIcon`, and `inlineLink` variants.
class CsButton extends StatefulWidget {
  const CsButton({
    super.key,
    this.label,
    this.child,
    this.variant = CsButtonVariant.normal,
    this.disabled = false,
    this.disabledReason,
    this.loading = false,
    this.loadingText,
    this.iconName,
    this.iconAlign = CsButtonIconAlign.left,
    this.customIcon,
    this.external = false,
    this.fullWidth = false,
    this.wrapText = true,
    this.ariaLabel,
    this.onClick,
  });

  factory CsButton.fromProps(CsButtonProps props, {Key? key}) => CsButton(
    key: key,
    label: props.label,
    variant: props.variant,
    disabled: props.disabled,
    disabledReason: props.disabledReason,
    loading: props.loading,
    loadingText: props.loadingText,
    iconName: props.iconName,
    iconAlign: props.iconAlign,
    customIcon: props.customIcon,
    external: props.external,
    fullWidth: props.fullWidth,
    wrapText: props.wrapText,
    ariaLabel: props.ariaLabel,
    onClick: props.onClick,
    child: props.child,
  );

  final String? label;
  final Widget? child;
  final CsButtonVariant variant;
  final bool disabled;
  final String? disabledReason;
  final bool loading;
  final String? loadingText;
  final CsIconName? iconName;
  final CsButtonIconAlign iconAlign;
  final Widget? customIcon;
  final bool external;
  final bool fullWidth;
  final bool wrapText;
  final String? ariaLabel;
  final VoidCallback? onClick;

  @override
  State<CsButton> createState() => _CsButtonState();
}

class _CsButtonState extends State<CsButton> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _effectiveEnabled =>
      context.inheritedEnable && !widget.disabled && !widget.loading;

  CsWidgetState get _state {
    if (widget.disabled || !context.inheritedEnable) {
      return CsWidgetState.disabled;
    }
    if (_pressed) return CsWidgetState.pressed;
    if (_hovered) return CsWidgetState.hovered;
    if (_focused) return CsWidgetState.focused;
    return CsWidgetState.enabled;
  }

  Widget? _buildLeadingIcon(Color fg) {
    if (widget.loading) {
      return CsSpinner(size: CsSpinnerSize.normal, color: fg);
    }
    if (widget.iconAlign == CsButtonIconAlign.left) {
      if (widget.customIcon != null) {
        return IconTheme(
          data: IconThemeData(size: sizeIconNormal, color: fg),
          child: widget.customIcon!,
        );
      }
      if (widget.iconName != null) {
        return CsIcon(name: widget.iconName, color: fg, size: CsIconSize.normal);
      }
    }
    return null;
  }

  Widget? _buildTrailingIcon(Color fg) {
    if (widget.loading) return null;
    if (widget.iconAlign == CsButtonIconAlign.right) {
      if (widget.customIcon != null) {
        return IconTheme(
          data: IconThemeData(size: sizeIconNormal, color: fg),
          child: widget.customIcon!,
        );
      }
      if (widget.iconName != null) {
        return CsIcon(name: widget.iconName, color: fg, size: CsIconSize.normal);
      }
    }
    if (widget.external) {
      return CsIcon(
        name: CsIconName.externalIcon,
        color: fg,
        size: CsIconSize.normal,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final state = _state;
    final bg = CsButtonStyles.backgroundColor(tokens, widget.variant, state);
    final fg = CsButtonStyles.foregroundColor(tokens, widget.variant, state);
    final border = CsButtonStyles.borderColor(tokens, widget.variant, state);
    final isIconOnly =
        widget.variant == CsButtonVariant.icon ||
        widget.variant == CsButtonVariant.inlineIcon;
    final isPill =
        widget.variant == CsButtonVariant.primary ||
        widget.variant == CsButtonVariant.normal ||
        widget.variant == CsButtonVariant.link;

    final leading = _buildLeadingIcon(fg);
    final trailing = _buildTrailingIcon(fg);
    final textWidget = widget.child ??
        (widget.label != null
            ? Text(
                widget.label!,
                maxLines: widget.wrapText ? null : 1,
                overflow: widget.wrapText ? null : TextOverflow.ellipsis,
                style: CsTypography.button.copyWith(color: fg),
              )
            : null);

    Widget innerContent;
    if (isIconOnly) {
      innerContent = leading ?? trailing ?? const SizedBox.shrink();
    } else {
      innerContent = Row(
        mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (leading != null) ...[
            leading,
            if (textWidget != null) const SizedBox(width: spaceXs),
          ],
          if (textWidget != null) Flexible(child: textWidget),
          if (trailing != null) ...[
            if (textWidget != null) const SizedBox(width: spaceXs),
            trailing,
          ],
        ],
      );
    }

    Widget buttonBody = AnimatedContainer(
      duration: CsButtonStyles.animationDuration,
      curve: CsButtonStyles.animationCurve,
      width: widget.fullWidth ? double.infinity : null,
      constraints: BoxConstraints(
        minHeight: isIconOnly
            ? 28
            : CsSizes.verticalInput(compact: tokens.isCompact),
      ),
      padding: CsButtonStyles.padding(
        widget.variant,
        compact: tokens.isCompact,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(
          isPill ? borderRadiusButton : borderRadiusControlDefaultFocusRing,
        ),
        border: Border.all(
          color: _focused ? tokens.borderItemFocused : border,
          width: _focused || widget.variant == CsButtonVariant.primary || widget.variant == CsButtonVariant.normal
              ? borderWidthButton
              : 0,
        ),
      ),
      child: DefaultTextStyle(
        style: CsTypography.button.copyWith(color: fg),
        child: innerContent,
      ),
    );

    if (widget.disabled && widget.disabledReason != null) {
      buttonBody = Tooltip(
        message: widget.disabledReason!,
        child: buttonBody,
      );
    }

    return CsInheritedStyles(
      styles: {'button-content-color': fg},
      child: CsEnable(
        value: _effectiveEnabled,
        child: Semantics(
          button: true,
          enabled: _effectiveEnabled,
          label: widget.ariaLabel ??
              (widget.loading ? widget.loadingText ?? widget.label : widget.label),
          child: FocusableActionDetector(
            enabled: _effectiveEnabled || widget.disabledReason != null,
            mouseCursor: _effectiveEnabled
                ? SystemMouseCursors.click
                : SystemMouseCursors.basic,
            onShowHoverHighlight: (v) => setState(() => _hovered = v),
            onShowFocusHighlight: (v) => setState(() => _focused = v),
            actions: {
              ActivateIntent: CallbackAction<ActivateIntent>(
                onInvoke: (_) {
                  if (_effectiveEnabled) widget.onClick?.call();
                  return null;
                },
              ),
            },
            child: GestureDetector(
              onTap: _effectiveEnabled ? widget.onClick : null,
              onTapDown: _effectiveEnabled
                  ? (_) => setState(() => _pressed = true)
                  : null,
              onTapUp: _effectiveEnabled
                  ? (_) => setState(() => _pressed = false)
                  : null,
              onTapCancel: _effectiveEnabled
                  ? () => setState(() => _pressed = false)
                  : null,
              child: buttonBody,
            ),
          ),
        ),
      ),
    );
  }
}
