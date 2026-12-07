/// Cloudscape size tokens ported from `style-dictionary/visual-refresh/sizes.ts`.
library;

const double sizeCalendarGridWidth = 238.0;
const double sizeControl = 16.0;
const double sizeIconNormal = 16.0;
const double sizeIconMedium = 20.0;
const double sizeIconBig = 32.0;
const double sizeIconLarge = 48.0;
const double sizeTableSelectionHorizontal = 40.0;
const double sizeVerticalInput = 32.0;
const double sizeVerticalInputCompact = 28.0;
const double sizeVerticalPanelIconOffset = 15.0;
const double sizeVerticalPanelIconOffsetCompact = 13.0;
const double sizeSideNavigationItemHeight = 28.0;
const double sizeSideNavigationItemHeightCompact = 24.0;
const double sizeSideNavigationItemCollapsed = 30.0;
const double sizeSideNavigationCollapsedWidth = 52.0;

/// Density-aware size helpers.
abstract final class CsSizes {
  static double verticalInput({bool compact = false}) =>
      compact ? sizeVerticalInputCompact : sizeVerticalInput;

  static double sideNavigationItemHeight({bool compact = false}) =>
      compact ? sizeSideNavigationItemHeightCompact : sizeSideNavigationItemHeight;
}
