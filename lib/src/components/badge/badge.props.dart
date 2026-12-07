/// Color variants for [CsBadge].
enum CsBadgeColor {
  blue,
  grey,
  green,
  red,
  severityCritical,
  severityHigh,
  severityMedium,
  severityLow,
  severityNeutral,
}

/// Configuration for [CsBadge].
class CsBadgeProps {
  const CsBadgeProps({
    required this.label,
    this.color = CsBadgeColor.grey,
  });

  final String label;
  final CsBadgeColor color;
}
