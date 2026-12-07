/// Cloudscape spacing tokens ported from `style-dictionary/visual-refresh/spacing.ts`.
library;

// Base spacing scale (in logical pixels)
const double spaceNone = 0.0;
const double spaceXxxs = 2.0;
const double spaceXxs = 4.0;
const double spaceXs = 8.0;
const double spaceS = 12.0;
const double spaceM = 16.0;
const double spaceL = 20.0;
const double spaceXl = 24.0;
const double spaceXxl = 32.0;
const double spaceXxxl = 40.0;

// Static spacing aliases
const double spaceStaticXxxs = spaceXxxs;
const double spaceStaticXxs = spaceXxs;
const double spaceStaticXs = spaceXs;
const double spaceStaticS = spaceS;
const double spaceStaticM = spaceM;
const double spaceStaticL = spaceL;
const double spaceStaticXl = spaceXl;
const double spaceStaticXxl = spaceXxl;
const double spaceStaticXxxl = spaceXxxl;

// Scaled spacing (comfortable defaults, compact resolvers below)
const double spaceScaledNone = spaceNone;
const double spaceScaledXxxs = spaceXxxs;
const double spaceScaledXxs = spaceXxs;
const double spaceScaledXs = spaceXs;
const double spaceScaledS = spaceS;
const double spaceScaledM = spaceM;
const double spaceScaledL = spaceL;
const double spaceScaledXl = spaceXl;
const double spaceScaledXxl = spaceXxl;
const double spaceScaledXxxl = spaceXxxl;

const double spaceScaled2xNone = spaceNone;
const double spaceScaled2xXxxs = spaceXxxs;
const double spaceScaled2xXxs = spaceXxs;
const double spaceScaled2xXs = spaceXs;
const double spaceScaled2xS = spaceS;
const double spaceScaled2xM = spaceM;
const double spaceScaled2xL = spaceL;
const double spaceScaled2xXl = spaceXl;
const double spaceScaled2xXxl = spaceXxl;
const double spaceScaled2xXxxl = spaceXxxl;

// Component-specific spacing tokens
const double spaceAlertActionLeft = spaceS;
const double spaceAlertHorizontal = spaceFlashbarHorizontal;
const double spaceAlertMessageRight = spaceXxs;
const double spaceAlertVertical = spaceFlashbarVertical;
const double spaceButtonFocusOutlineGutter = 4.0;
const double spaceExpandToggleFocusOutlineGutter = spaceButtonFocusOutlineGutter;
const double spaceButtonInlineLinkFocusOutlineGutter = spaceButtonFocusOutlineGutter;
const double spaceButtonHorizontal = spaceScaledL;
const double spaceButtonVertical = spaceScaledXxs;
const double spaceTokenVertical = spaceScaledXxs;
const double spaceFieldVertical = 5.0;
const double spaceButtonIconFocusOutlineGutterVertical = 0.0;
const double spaceButtonIconOnlyHorizontal = 6.0;
const double spaceButtonModalDismissVertical = spaceScaledXxxs;
const double spaceCalendarGridGutter = 6.0;
const double spaceCardHorizontalDefault = spaceContainerHorizontal;
const double spaceCardHorizontalEmbedded = spaceS;
const double spaceCardVerticalDefault = spaceScaledM;
const double spaceCardVerticalEmbedded = 10.0;
const double spaceContainerContentTop = spaceXxs;
const double spaceContainerContentVertical = spaceScaledL;
const double spaceContainerHeaderTop = spaceS;
const double spaceContainerHeaderBottom = spaceScaledXs;
const double spaceContainerHorizontal = spaceL;
const double spaceContentHeaderPaddingBottom = spaceScaledM;
const double spaceDarkHeaderOverlapDistance = 36.0;
const double spaceFieldHorizontal = spaceS;
const double spaceFieldIconOffset = 36.0;
const double spaceFlashbarActionLeft = spaceS;
const double spaceFlashbarDismissRight = 0.0;
const double spaceFlashbarHorizontal = spaceM;
const double spaceFlashbarVertical = spaceScaledXs;
const double spaceGridGutter = spaceL;
const double spaceKeyValueGap = 0.0;
const double spaceLayoutContentBottom = spaceScaled2xXxxl;
const double spaceLayoutContentHorizontal = spaceScaled2xXl;
const double spaceLayoutToggleDiameter = 36.0;
const double spaceLayoutTogglePadding = spaceStaticS;
const double spaceModalContentBottom = spaceScaled2xM;
const double spaceModalHorizontal = spaceContainerHorizontal;
const double spacePanelContentBottom = spaceScaledXxxl;
const double spacePanelContentTop = spaceScaledL;
const double spacePanelDividerMarginHorizontal = spaceXs;
const double spacePanelHeaderVertical = spaceScaledL;
const double spacePanelNavLeft = 28.0;
const double spacePanelSideLeft = 28.0;
const double spacePanelSideRight = spaceScaledXl;
const double spacePanelSplitTop = spaceScaledL;
const double spacePanelSplitBottom = spaceScaledL;
const double spaceTabsContentTop = spaceScaledS;
const double spaceTabsVertical = spaceScaledXxs;
const double spaceTableContentBottom = spaceXxs;
const double spaceTableHorizontal = spaceContainerHorizontal;
const double spaceTableCellVertical = spaceScaledXs;
const double spaceTreeViewIndentation = spaceXl;
const double spaceTileGutter = spaceXl;
const double spaceOptionPaddingVertical = spaceXxs;
const double spaceOptionPaddingHorizontal = spaceL;

/// Density-aware spacing token helpers for Cloudscape comfortable & compact modes.
abstract final class CsSpacing {
  static double scaled(double comfortable, {bool compact = false}) {
    if (!compact) return comfortable;
    if (comfortable == spaceXxxs) return spaceNone;
    if (comfortable == spaceXxs) return spaceXxxs;
    if (comfortable == spaceXs) return spaceXxs;
    if (comfortable == spaceS) return spaceXs;
    if (comfortable == spaceM) return spaceS;
    if (comfortable == spaceL) return spaceM;
    if (comfortable == spaceXl) return spaceL;
    if (comfortable == spaceXxl) return spaceXl;
    if (comfortable == spaceXxxl) return spaceXxl;
    return comfortable;
  }

  static double fieldVertical({bool compact = false}) => compact ? 3.0 : 5.0;
  static double gridGutter({bool compact = false}) => compact ? spaceM : spaceL;
  static double tileGutter({bool compact = false}) => compact ? spaceM : spaceXl;
}
