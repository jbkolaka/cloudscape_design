/// Size options for [CsSpinner].
enum CsSpinnerSize { normal, big, large }

/// Color variant options for [CsSpinner].
enum CsSpinnerVariant { normal, disabled, inverted }

/// Configuration for [CsSpinner].
class CsSpinnerProps {
  const CsSpinnerProps({
    this.size = CsSpinnerSize.normal,
    this.variant = CsSpinnerVariant.normal,
  });

  final CsSpinnerSize size;
  final CsSpinnerVariant variant;
}
