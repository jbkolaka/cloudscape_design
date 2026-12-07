import 'package:flutter/widgets.dart';

import '../icon/index.dart';

/// Visual variant options for [CsButton].
enum CsButtonVariant { primary, normal, link, icon, inlineIcon, inlineLink }

/// Icon alignment relative to button label.
enum CsButtonIconAlign { left, right }

/// Configuration for [CsButton].
class CsButtonProps {
  const CsButtonProps({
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
}
