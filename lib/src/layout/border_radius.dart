/// Cloudscape border radius & width tokens ported from `style-dictionary/visual-refresh/borders.ts`.
library;

import 'package:flutter/widgets.dart';

// Border radii
const double borderRadiusAlert = borderRadiusFlashbar;
const double borderRadiusBadge = 4.0;
const double borderRadiusButton = 20.0;
const double borderRadiusCalendarDayFocusRing = 3.0;
const double borderRadiusCardDefault = borderRadiusContainer;
const double borderRadiusCardEmbedded = borderRadiusChatBubble;
const double borderRadiusChatBubble = 8.0;
const double borderRadiusCodeEditor = borderRadiusInput;
const double borderRadiusContainer = 16.0;
const double borderRadiusControlCircularFocusRing = 4.0;
const double borderRadiusControlDefaultFocusRing = 4.0;
const double borderRadiusDropdown = borderRadiusItem;
const double borderRadiusDropzone = 12.0;
const double borderRadiusFlashbar = 12.0;
const double borderRadiusInput = 8.0;
const double borderRadiusItem = 8.0;
const double borderRadiusSideNavigationItem = borderRadiusItem;
const double borderRadiusItemCardDefault = borderRadiusCardDefault;
const double borderRadiusItemCardEmbedded = borderRadiusCardEmbedded;
const double borderRadiusDialog = borderRadiusCardEmbedded;
const double borderRadiusPopover = borderRadiusInput;
const double borderRadiusSkeleton = 8.0;
const double borderRadiusStatusIndicator = borderRadiusBadge;
const double borderRadiusTabsFocusRing = 20.0;
const double borderRadiusTiles = borderRadiusInput;
const double borderRadiusToken = borderRadiusInput;
const double borderRadiusTokenInline = 4.0;
const double borderRadiusTutorialPanelItem = borderRadiusInput;

// Border widths
const double borderActiveWidth = 4.0;
const double borderContainerStickyWidth = 0.0;
const double borderContainerTopWidth = 0.0;
const double borderControlFocusRingShadowSpread = 1.0;
const double borderControlInvalidFocusRingShadowSpread = 2.0;
const double borderDividerListWidth = 1.0;
const double borderDividerSectionWidth = 1.0;
const double borderDropdownVirtualOffsetWidth = 2.0;
const double borderWidthFieldStatusInlineStart = 8.0;
const double borderItemWidth = 2.0;
const double borderLineChartWidth = 2.0;
const double borderPanelHeaderWidth = 1.0;
const double borderPanelTopWidth = 1.0;
const double borderTableStickyWidth = 1.0;
const double borderWidthAlert = 2.0;
const double borderWidthButton = 2.0;
const double borderWidthCard = borderDividerSectionWidth;
const double borderWidthCardSelected = borderItemWidth;
const double borderWidthDropdown = 2.0;
const double borderWidthField = 1.0;
const double borderWidthIconBig = 3.0;
const double borderWidthIconLarge = 4.0;
const double borderWidthIconMedium = 2.0;
const double borderWidthIconNormal = 2.0;
const double borderWidthIconSmall = 2.0;
const double borderWidthIconXSmall = 1.5;
const double borderWidthItemSelected = 2.0;
const double borderWidthLayoutSideNavigation = borderDividerSectionWidth;
const double borderWidthNotificationStackBar = 2.0;
const double borderWidthBadge = 0.0;
const double borderWidthPopover = 2.0;
const double borderWidthToken = 2.0;

/// Helper to build [BorderRadius] from Cloudscape radius tokens.
abstract final class CsBorderRadius {
  static final BorderRadius button = BorderRadius.circular(borderRadiusButton);
  static final BorderRadius container = BorderRadius.circular(borderRadiusContainer);
  static final BorderRadius input = BorderRadius.circular(borderRadiusInput);
  static final BorderRadius item = BorderRadius.circular(borderRadiusItem);
  static final BorderRadius badge = BorderRadius.circular(borderRadiusBadge);
  static final BorderRadius alert = BorderRadius.circular(borderRadiusAlert);
  static final BorderRadius flashbar = BorderRadius.circular(borderRadiusFlashbar);
  static final BorderRadius dropzone = BorderRadius.circular(borderRadiusDropzone);
  static final BorderRadius popover = BorderRadius.circular(borderRadiusPopover);
  static final BorderRadius dropdown = BorderRadius.circular(borderRadiusDropdown);
  static final BorderRadius skeleton = BorderRadius.circular(borderRadiusSkeleton);
  static final BorderRadius token = BorderRadius.circular(borderRadiusToken);
  static final BorderRadius dialog = BorderRadius.circular(borderRadiusDialog);
}
