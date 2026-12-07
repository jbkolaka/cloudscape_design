/// Status types for [CsStatusIndicator].
enum CsStatusIndicatorType {
  error,
  warning,
  success,
  info,
  stopped,
  pending,
  inProgress,
  loading,
  notStarted,
  log,
}

/// Optional color overrides for [CsStatusIndicator].
enum CsStatusIndicatorColor { blue, grey, green, red, yellow }

/// Configuration for [CsStatusIndicator].
class CsStatusIndicatorProps {
  const CsStatusIndicatorProps({
    this.type = CsStatusIndicatorType.success,
    this.label,
    this.iconAriaLabel,
    this.colorOverride,
    this.wrapText = true,
  });

  final CsStatusIndicatorType type;
  final String? label;
  final String? iconAriaLabel;
  final CsStatusIndicatorColor? colorOverride;
  final bool wrapText;
}
