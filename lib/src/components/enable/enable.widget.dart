import 'package:flutter/widgets.dart';

import 'enable.extension.dart';

/// Propagates enabled/disabled state down a subtree of Cloudscape widgets.
class CsEnable extends StatelessWidget {
  const CsEnable({
    super.key,
    this.value = true,
    this.inheritFromParent = true,
    required this.child,
  });

  final bool value;
  final bool inheritFromParent;
  final Widget child;

  static bool? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_InheritedCsEnable>()?.value;
  }

  bool _isEnabled(BuildContext context) {
    if (inheritFromParent) {
      return context.inheritedEnable ? value : false;
    }
    return value;
  }

  @override
  Widget build(BuildContext context) {
    return _InheritedCsEnable(
      value: _isEnabled(context),
      child: child,
    );
  }
}

class _InheritedCsEnable extends InheritedWidget {
  const _InheritedCsEnable({
    required this.value,
    required super.child,
  });

  final bool value;

  @override
  bool updateShouldNotify(_InheritedCsEnable old) => value != old.value;
}
