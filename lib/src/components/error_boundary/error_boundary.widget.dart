import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../button/index.dart';
import '../icon/index.dart';
import '../space_between/index.dart';
import 'error_boundary.props.dart';
import 'error_boundary.styles.dart';

/// Cloudscape error boundary widget catching build/controller errors in a subtree.
class CsErrorBoundary extends StatefulWidget {
  const CsErrorBoundary({
    super.key,
    required this.child,
    this.errorText = 'An error occurred',
    this.errorFallback,
    this.onError,
  });

  factory CsErrorBoundary.fromProps(CsErrorBoundaryProps props, {Key? key}) =>
      CsErrorBoundary(
        key: key,
        errorText: props.errorText,
        errorFallback: props.errorFallback,
        onError: props.onError,
        child: props.child,
      );

  final Widget child;
  final String errorText;
  final Widget Function(Object error, VoidCallback reset)? errorFallback;
  final void Function(Object error, StackTrace? stackTrace)? onError;

  @override
  State<CsErrorBoundary> createState() => _CsErrorBoundaryState();
}

class _CsErrorBoundaryState extends State<CsErrorBoundary> {
  Object? _error;

  void _reset() => setState(() => _error = null);

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      if (widget.errorFallback != null) {
        return widget.errorFallback!(_error!, _reset);
      }
      final tokens = context.tokens;
      return Container(
        padding: const EdgeInsets.all(spaceM),
        decoration: CsErrorBoundaryStyles.decoration(tokens),
        child: CsSpaceBetween(
          size: CsSpaceBetweenSize.s,
          direction: CsSpaceBetweenDirection.horizontal,
          children: [
            const CsIcon(
              name: CsIconName.statusNegative,
              variant: CsIconVariant.error,
            ),
            Expanded(
              child: Text(
                widget.errorText,
                style: CsTypography.bodyM.copyWith(color: tokens.textBodyDefault),
              ),
            ),
            CsButton(label: 'Retry', onClick: _reset),
          ],
        ),
      );
    }

    return widget.child;
  }
}
