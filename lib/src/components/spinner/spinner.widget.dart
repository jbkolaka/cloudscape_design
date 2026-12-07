import 'package:material_ui/material_ui.dart';

import '../../themes/variables.dart';
import 'spinner.props.dart';
import 'spinner.styles.dart';

/// Cloudscape loading spinner component.
class CsSpinner extends StatelessWidget {
  const CsSpinner({
    super.key,
    this.size = CsSpinnerSize.normal,
    this.variant = CsSpinnerVariant.normal,
    this.color,
  });

  factory CsSpinner.fromProps(CsSpinnerProps props, {Key? key}) => CsSpinner(
    key: key,
    size: props.size,
    variant: props.variant,
  );

  final CsSpinnerSize size;
  final CsSpinnerVariant variant;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final dimension = CsSpinnerStyles.resolveSize(size);
    final strokeWidth = CsSpinnerStyles.resolveStrokeWidth(size);
    final resolvedColor = color ?? CsSpinnerStyles.resolveColor(tokens, variant);

    return Semantics(
      label: 'Loading',
      child: SizedBox(
        width: dimension,
        height: dimension,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(resolvedColor),
        ),
      ),
    );
  }
}
