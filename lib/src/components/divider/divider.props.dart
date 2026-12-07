/// Orientation for [CsDivider].
enum CsDividerOrientation { horizontal, vertical }

/// Visual emphasis variants for [CsDivider].
enum CsDividerVariant { defaultVariant, subtle }

/// Configuration for [CsDivider].
class CsDividerProps {
  const CsDividerProps({
    this.orientation = CsDividerOrientation.horizontal,
    this.variant = CsDividerVariant.defaultVariant,
    this.thickness,
  });

  final CsDividerOrientation orientation;
  final CsDividerVariant variant;
  final double? thickness;
}
