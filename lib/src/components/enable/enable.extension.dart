import 'package:flutter/widgets.dart';

import 'enable.widget.dart';

extension CsEnableExtension on BuildContext {
  bool get inheritedEnable => CsEnable.of(this) ?? true;
}
