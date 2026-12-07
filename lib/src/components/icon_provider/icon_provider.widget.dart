import 'package:flutter/widgets.dart';

import '../icon/icon.props.dart';
import 'icon_provider.props.dart';

/// Provides custom icon overrides to descendant Cloudscape components.
class CsIconProvider extends StatelessWidget {
  const CsIconProvider({
    super.key,
    this.icons,
    this.componentIcons,
    required this.child,
  });

  final Map<CsIconName, Widget?>? icons;
  final CsComponentIconOverrides? componentIcons;
  final Widget child;

  static Widget? iconOverrideOf(BuildContext context, CsIconName name) {
    final inherited = context.dependOnInheritedWidgetOfExactType<_InheritedCsIconProvider>();
    return inherited?.icons[name];
  }

  static CsComponentIconOverrides? componentIconsOf(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<_InheritedCsIconProvider>();
    return inherited?.componentIcons;
  }

  @override
  Widget build(BuildContext context) {
    final parent = context.dependOnInheritedWidgetOfExactType<_InheritedCsIconProvider>();
    final mergedIcons = <CsIconName, Widget?>{
      if (icons != null && parent != null) ...parent.icons,
      ...?icons,
    };
    final mergedComponentIcons = componentIcons ?? parent?.componentIcons;

    return _InheritedCsIconProvider(
      icons: mergedIcons,
      componentIcons: mergedComponentIcons,
      child: child,
    );
  }
}

class _InheritedCsIconProvider extends InheritedWidget {
  const _InheritedCsIconProvider({
    required this.icons,
    required this.componentIcons,
    required super.child,
  });

  final Map<CsIconName, Widget?> icons;
  final CsComponentIconOverrides? componentIcons;

  @override
  bool updateShouldNotify(_InheritedCsIconProvider oldWidget) =>
      icons != oldWidget.icons || componentIcons != oldWidget.componentIcons;
}
