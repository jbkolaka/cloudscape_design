import 'package:flutter/widgets.dart';

import 'inherited_styles.extension.dart';

typedef CsStylesMap = Map<String, dynamic>;

/// Propagates contextual style attributes down a Cloudscape widget subtree.
class CsInheritedStyles extends StatelessWidget {
  const CsInheritedStyles({
    super.key,
    required this.styles,
    required this.child,
    this.inheritFromParent = true,
  });

  final Widget child;
  final CsStylesMap styles;
  final bool inheritFromParent;

  static CsStylesMap? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_CsInheritedStylesWidget>()
        ?.value;
  }

  CsStylesMap _styles(BuildContext context) {
    if (inheritFromParent) {
      final parentStyles = context.inheritedStyles;
      return {...parentStyles, ...styles};
    }
    return styles;
  }

  @override
  Widget build(BuildContext context) {
    return _CsInheritedStylesWidget(
      value: _styles(context),
      child: child,
    );
  }
}

class _CsInheritedStylesWidget extends InheritedWidget {
  const _CsInheritedStylesWidget({
    required this.value,
    required super.child,
  });

  final CsStylesMap value;

  @override
  bool updateShouldNotify(_CsInheritedStylesWidget old) => value != old.value;
}
