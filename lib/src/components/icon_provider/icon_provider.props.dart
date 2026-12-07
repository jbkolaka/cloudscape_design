import 'package:flutter/widgets.dart';

import '../icon/icon.props.dart';

typedef CsComponentIconBuilder = Widget? Function(Map<String, dynamic> state);

/// Overrides for component-specific stateful icons (table, tree-view, expandable-section).
class CsComponentIconOverrides {
  const CsComponentIconOverrides({
    this.tableExpandToggle,
    this.tableSortingIndicator,
    this.treeViewExpandToggle,
    this.expandableSectionExpandToggle,
  });

  final Widget? Function(bool expanded)? tableExpandToggle;
  final Widget? Function(String sortingState)? tableSortingIndicator;
  final Widget? Function(bool expanded)? treeViewExpandToggle;
  final Widget? Function(bool expanded)? expandableSectionExpandToggle;
}

/// Configuration for [CsIconProvider].
class CsIconProviderProps {
  const CsIconProviderProps({
    this.icons,
    this.componentIcons,
    required this.child,
  });

  final Map<CsIconName, Widget?>? icons;
  final CsComponentIconOverrides? componentIcons;
  final Widget child;
}
