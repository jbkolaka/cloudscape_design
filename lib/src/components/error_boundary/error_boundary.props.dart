import 'package:flutter/widgets.dart';

/// Configuration for [CsErrorBoundary].
class CsErrorBoundaryProps {
  const CsErrorBoundaryProps({
    required this.child,
    this.errorText = 'An error occurred',
    this.errorFallback,
    this.onError,
  });

  final Widget child;
  final String errorText;
  final Widget Function(Object error, VoidCallback reset)? errorFallback;
  final void Function(Object error, StackTrace? stackTrace)? onError;
}
