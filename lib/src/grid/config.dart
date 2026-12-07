/// Cloudscape 12-column grid configuration.
library;

import '../layout/spacing.dart';

abstract final class CsGridConfig {
  static const int totalColumns = 12;
  static const double defaultGutter = spaceGridGutter;
  static const double compactGutter = spaceM;
}
