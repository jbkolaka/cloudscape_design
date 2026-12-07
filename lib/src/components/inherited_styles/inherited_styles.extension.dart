import 'package:flutter/widgets.dart';

import 'inherited_styles.widget.dart';

extension CsInheritedStylesExtension on BuildContext {
  CsStylesMap get inheritedStyles => CsInheritedStyles.of(this) ?? const {};
}
