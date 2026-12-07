import 'package:material_ui/material_ui.dart';

import 'themes.dart' as themes;

/// Semantic token bundle for Cloudscape application themes.
///
/// Implements [ThemeExtension] so all tokens are accessible via:
/// ```dart
/// context.tokens.backgroundLayoutMain
/// context.tokens.textBodyDefault
/// Theme.of(context).extension<AppThemeTokens>()!.backgroundContainerContent
/// ```
@immutable
class AppThemeTokens extends ThemeExtension<AppThemeTokens> {
  const AppThemeTokens({
    required this.name,
    required this.isDark,
    required this.isClassic,
    required this.isCompact,
    // Layout & surfaces
    required this.backgroundLayoutMain,
    required this.backgroundLayoutPanel,
    required this.backgroundLayoutPanelContent,
    required this.backgroundLayoutPanelHover,
    required this.backgroundLayoutToolbar,
    required this.backgroundLayoutToggleDefault,
    required this.backgroundLayoutToggleHover,
    required this.backgroundLayoutToggleSelectedDefault,
    required this.backgroundContainerContent,
    required this.backgroundContainerHeader,
    required this.backgroundCard,
    required this.backgroundDialog,
    required this.backgroundDialogDefault,
    required this.backgroundDrawer,
    required this.backgroundHomeHeader,
    required this.backgroundModalOverlay,
    required this.backgroundBackdrop,
    required this.backgroundCellShaded,
    required this.backgroundTableHeader,
    required this.backgroundItemSelected,
    required this.backgroundInlineCode,
    required this.backgroundCodeView,
    // Buttons
    required this.backgroundButtonPrimaryDefault,
    required this.backgroundButtonPrimaryHover,
    required this.backgroundButtonPrimaryActive,
    required this.backgroundButtonPrimaryDisabled,
    required this.backgroundButtonNormalDefault,
    required this.backgroundButtonNormalHover,
    required this.backgroundButtonNormalActive,
    required this.backgroundButtonNormalDisabled,
    required this.backgroundButtonLinkDefault,
    required this.backgroundButtonLinkHover,
    required this.backgroundButtonLinkActive,
    required this.backgroundToggleButtonNormalPressed,
    // Inputs & controls
    required this.backgroundInputDefault,
    required this.backgroundInputDisabled,
    required this.backgroundControlDefault,
    required this.backgroundControlChecked,
    required this.backgroundControlDisabled,
    required this.backgroundToggleDefault,
    required this.backgroundToggleCheckedDisabled,
    required this.backgroundTilesDisabled,
    required this.backgroundDropdownItemDefault,
    required this.backgroundDropdownItemHover,
    required this.backgroundDropdownItemSelected,
    required this.backgroundDropdownItemFilterMatch,
    required this.backgroundPopover,
    required this.backgroundSegmentDefault,
    required this.backgroundSegmentHover,
    required this.backgroundSegmentActive,
    required this.backgroundSegmentDisabled,
    required this.backgroundProgressBarDefault,
    required this.backgroundProgressBarValueDefault,
    required this.backgroundSliderHandleDefault,
    required this.backgroundSliderHandleActive,
    required this.backgroundSliderTrackDefault,
    required this.backgroundSliderHandleRing,
    required this.backgroundSkeleton,
    required this.backgroundSkeletonWave,
    // Status & notifications
    required this.backgroundStatusError,
    required this.backgroundStatusInfo,
    required this.backgroundStatusSuccess,
    required this.backgroundStatusWarning,
    required this.backgroundNotificationBlue,
    required this.backgroundNotificationGreen,
    required this.backgroundNotificationGrey,
    required this.backgroundNotificationRed,
    required this.backgroundNotificationYellow,
    required this.backgroundNotificationStackBar,
    required this.backgroundBadgeIcon,
    required this.backgroundDropzoneDefault,
    required this.backgroundDropzoneHover,
    // Action card
    required this.backgroundActionCardDefault,
    required this.backgroundActionCardHover,
    required this.backgroundActionCardActive,
    required this.backgroundActionCardDisabled,
    // Borders
    required this.borderDividerDefault,
    required this.borderDividerSecondary,
    required this.borderDividerActive,
    required this.borderDividerInteractiveDefault,
    required this.borderLayout,
    required this.borderCard,
    required this.borderCardHighlighted,
    required this.borderContainerTop,
    required this.borderButtonPrimaryDefault,
    required this.borderButtonPrimaryHover,
    required this.borderButtonPrimaryDisabled,
    required this.borderButtonNormalDefault,
    required this.borderButtonNormalHover,
    required this.borderButtonNormalActive,
    required this.borderButtonNormalDisabled,
    required this.borderInputDefault,
    required this.borderInputDisabled,
    required this.borderInputFocused,
    required this.borderItemFocused,
    required this.borderItemSelected,
    required this.borderControlDefault,
    required this.borderControlChecked,
    required this.borderControlDisabled,
    required this.borderDropdownContainer,
    required this.borderDropdownItemDefault,
    required this.borderDropdownItemHover,
    required this.borderDropdownItemSelected,
    required this.borderPopover,
    required this.borderSegmentDefault,
    required this.borderSegmentDivider,
    required this.borderTabsDivider,
    required this.borderTabsUnderline,
    required this.borderStatusError,
    required this.borderStatusInfo,
    required this.borderStatusSuccess,
    required this.borderStatusWarning,
    required this.borderActionCardDefault,
    required this.borderActionCardHover,
    required this.borderActionCardDisabled,
    required this.borderDropzoneDefault,
    required this.borderDropzoneHover,
    required this.borderTutorial,
    // Text & foreground
    required this.textBodyDefault,
    required this.textBodySecondary,
    required this.textHeadingDefault,
    required this.textHeadingSecondary,
    required this.textFormDefault,
    required this.textFormLabel,
    required this.textFormSecondary,
    required this.textGroupLabel,
    required this.textInputPlaceholder,
    required this.textInputDisabled,
    required this.textDisabled,
    required this.textInteractiveDefault,
    required this.textInteractiveHover,
    required this.textInteractiveActive,
    required this.textInteractiveDisabled,
    required this.textInverted,
    required this.textAccent,
    required this.textLinkDefault,
    required this.textLinkHover,
    required this.textButtonPrimaryDefault,
    required this.textButtonPrimaryHover,
    required this.textButtonPrimaryDisabled,
    required this.textButtonNormalDefault,
    required this.textButtonNormalHover,
    required this.textButtonNormalDisabled,
    required this.textButtonIconDisabled,
    required this.textColumnHeader,
    required this.textBreadcrumbCurrent,
    required this.textCounter,
    required this.textEmpty,
    required this.textSmall,
    required this.textNotificationDefault,
    required this.textNotificationYellow,
    required this.textSegmentActive,
    required this.textSegmentDefault,
    required this.textStatusError,
    required this.textStatusInfo,
    required this.textStatusSuccess,
    required this.textStatusWarning,
    required this.textStatusInactive,
    required this.textLabelGenAi,
    required this.textTopNavigationTitle,
    required this.foregroundControlDefault,
    required this.foregroundControlDisabled,
    required this.foregroundControlReadOnly,
    required this.textIconSubtle,
    required this.textIconCaret,
    // Severity
    required this.backgroundNotificationSeverityCritical,
    required this.backgroundNotificationSeverityHigh,
    required this.backgroundNotificationSeverityMedium,
    required this.backgroundNotificationSeverityLow,
    required this.backgroundNotificationSeverityNeutral,
    required this.textNotificationSeverityCritical,
    required this.textNotificationSeverityHigh,
    required this.textNotificationSeverityMedium,
    required this.textNotificationSeverityLow,
    required this.textNotificationSeverityNeutral,
  });

  final String name;
  final bool isDark;
  final bool isClassic;
  final bool isCompact;

  // Layout & surfaces
  final Color backgroundLayoutMain;
  final Color backgroundLayoutPanel;
  final Color backgroundLayoutPanelContent;
  final Color backgroundLayoutPanelHover;
  final Color backgroundLayoutToolbar;
  final Color backgroundLayoutToggleDefault;
  final Color backgroundLayoutToggleHover;
  final Color backgroundLayoutToggleSelectedDefault;
  final Color backgroundContainerContent;
  final Color backgroundContainerHeader;
  final Color backgroundCard;
  final Color backgroundDialog;
  final Color backgroundDialogDefault;
  final Color backgroundDrawer;
  final Color backgroundHomeHeader;
  final Color backgroundModalOverlay;
  final Color backgroundBackdrop;
  final Color backgroundCellShaded;
  final Color backgroundTableHeader;
  final Color backgroundItemSelected;
  final Color backgroundInlineCode;
  final Color backgroundCodeView;

  // Buttons
  final Color backgroundButtonPrimaryDefault;
  final Color backgroundButtonPrimaryHover;
  final Color backgroundButtonPrimaryActive;
  final Color backgroundButtonPrimaryDisabled;
  final Color backgroundButtonNormalDefault;
  final Color backgroundButtonNormalHover;
  final Color backgroundButtonNormalActive;
  final Color backgroundButtonNormalDisabled;
  final Color backgroundButtonLinkDefault;
  final Color backgroundButtonLinkHover;
  final Color backgroundButtonLinkActive;
  final Color backgroundToggleButtonNormalPressed;

  // Inputs & controls
  final Color backgroundInputDefault;
  final Color backgroundInputDisabled;
  final Color backgroundControlDefault;
  final Color backgroundControlChecked;
  final Color backgroundControlDisabled;
  final Color backgroundToggleDefault;
  final Color backgroundToggleCheckedDisabled;
  final Color backgroundTilesDisabled;
  final Color backgroundDropdownItemDefault;
  final Color backgroundDropdownItemHover;
  final Color backgroundDropdownItemSelected;
  final Color backgroundDropdownItemFilterMatch;
  final Color backgroundPopover;
  final Color backgroundSegmentDefault;
  final Color backgroundSegmentHover;
  final Color backgroundSegmentActive;
  final Color backgroundSegmentDisabled;
  final Color backgroundProgressBarDefault;
  final Color backgroundProgressBarValueDefault;
  final Color backgroundSliderHandleDefault;
  final Color backgroundSliderHandleActive;
  final Color backgroundSliderTrackDefault;
  final Color backgroundSliderHandleRing;
  final Color backgroundSkeleton;
  final Color backgroundSkeletonWave;

  // Status & notifications
  final Color backgroundStatusError;
  final Color backgroundStatusInfo;
  final Color backgroundStatusSuccess;
  final Color backgroundStatusWarning;
  final Color backgroundNotificationBlue;
  final Color backgroundNotificationGreen;
  final Color backgroundNotificationGrey;
  final Color backgroundNotificationRed;
  final Color backgroundNotificationYellow;
  final Color backgroundNotificationStackBar;
  final Color backgroundBadgeIcon;
  final Color backgroundDropzoneDefault;
  final Color backgroundDropzoneHover;

  // Action card
  final Color backgroundActionCardDefault;
  final Color backgroundActionCardHover;
  final Color backgroundActionCardActive;
  final Color backgroundActionCardDisabled;

  // Borders
  final Color borderDividerDefault;
  final Color borderDividerSecondary;
  final Color borderDividerActive;
  final Color borderDividerInteractiveDefault;
  final Color borderLayout;
  final Color borderCard;
  final Color borderCardHighlighted;
  final Color borderContainerTop;
  final Color borderButtonPrimaryDefault;
  final Color borderButtonPrimaryHover;
  final Color borderButtonPrimaryDisabled;
  final Color borderButtonNormalDefault;
  final Color borderButtonNormalHover;
  final Color borderButtonNormalActive;
  final Color borderButtonNormalDisabled;
  final Color borderInputDefault;
  final Color borderInputDisabled;
  final Color borderInputFocused;
  final Color borderItemFocused;
  final Color borderItemSelected;
  final Color borderControlDefault;
  final Color borderControlChecked;
  final Color borderControlDisabled;
  final Color borderDropdownContainer;
  final Color borderDropdownItemDefault;
  final Color borderDropdownItemHover;
  final Color borderDropdownItemSelected;
  final Color borderPopover;
  final Color borderSegmentDefault;
  final Color borderSegmentDivider;
  final Color borderTabsDivider;
  final Color borderTabsUnderline;
  final Color borderStatusError;
  final Color borderStatusInfo;
  final Color borderStatusSuccess;
  final Color borderStatusWarning;
  final Color borderActionCardDefault;
  final Color borderActionCardHover;
  final Color borderActionCardDisabled;
  final Color borderDropzoneDefault;
  final Color borderDropzoneHover;
  final Color borderTutorial;

  // Text & foreground
  final Color textBodyDefault;
  final Color textBodySecondary;
  final Color textHeadingDefault;
  final Color textHeadingSecondary;
  final Color textFormDefault;
  final Color textFormLabel;
  final Color textFormSecondary;
  final Color textGroupLabel;
  final Color textInputPlaceholder;
  final Color textInputDisabled;
  final Color textDisabled;
  final Color textInteractiveDefault;
  final Color textInteractiveHover;
  final Color textInteractiveActive;
  final Color textInteractiveDisabled;
  final Color textInverted;
  final Color textAccent;
  final Color textLinkDefault;
  final Color textLinkHover;
  final Color textButtonPrimaryDefault;
  final Color textButtonPrimaryHover;
  final Color textButtonPrimaryDisabled;
  final Color textButtonNormalDefault;
  final Color textButtonNormalHover;
  final Color textButtonNormalDisabled;
  final Color textButtonIconDisabled;
  final Color textColumnHeader;
  final Color textBreadcrumbCurrent;
  final Color textCounter;
  final Color textEmpty;
  final Color textSmall;
  final Color textNotificationDefault;
  final Color textNotificationYellow;
  final Color textSegmentActive;
  final Color textSegmentDefault;
  final Color textStatusError;
  final Color textStatusInfo;
  final Color textStatusSuccess;
  final Color textStatusWarning;
  final Color textStatusInactive;
  final Color textLabelGenAi;
  final Color textTopNavigationTitle;
  final Color foregroundControlDefault;
  final Color foregroundControlDisabled;
  final Color foregroundControlReadOnly;
  final Color textIconSubtle;
  final Color textIconCaret;

  // Severity
  final Color backgroundNotificationSeverityCritical;
  final Color backgroundNotificationSeverityHigh;
  final Color backgroundNotificationSeverityMedium;
  final Color backgroundNotificationSeverityLow;
  final Color backgroundNotificationSeverityNeutral;
  final Color textNotificationSeverityCritical;
  final Color textNotificationSeverityHigh;
  final Color textNotificationSeverityMedium;
  final Color textNotificationSeverityLow;
  final Color textNotificationSeverityNeutral;

  static Color parseColor(String value) {
    final trimmed = value.trim();
    if (trimmed == 'transparent') return const Color(0x00000000);
    if (trimmed.startsWith('rgba(') || trimmed.startsWith('rgb(')) {
      final inner = trimmed.substring(trimmed.indexOf('(') + 1, trimmed.length - 1);
      final parts = inner.split(',').map((e) => e.trim()).toList();
      final r = int.parse(parts[0]);
      final g = int.parse(parts[1]);
      final b = int.parse(parts[2]);
      final a = parts.length > 3 ? (double.parse(parts[3]) * 255).round() : 255;
      return Color.fromARGB(a.clamp(0, 255), r, g, b);
    }
    var hex = trimmed.replaceFirst('#', '');
    if (hex.length == 3) {
      hex = '${hex[0]}${hex[0]}${hex[1]}${hex[1]}${hex[2]}${hex[2]}';
    }
    if (hex.length == 6) hex = 'FF$hex';
    return Color(int.parse(hex, radix: 16));
  }

  static AppThemeTokens fromMap(
    String name,
    bool isDark,
    Map<String, String> m, {
    bool isClassic = false,
    bool isCompact = false,
  }) {
    Color g(String key, [String fallback = '#000000']) =>
        parseColor(m[key] ?? fallback);

    return AppThemeTokens(
      name: name,
      isDark: isDark,
      isClassic: isClassic,
      isCompact: isCompact,
      backgroundLayoutMain: g('colorBackgroundLayoutMain'),
      backgroundLayoutPanel: g('colorBackgroundLayoutPanel'),
      backgroundLayoutPanelContent: g('colorBackgroundLayoutPanelContent'),
      backgroundLayoutPanelHover: g('colorBackgroundLayoutPanelHover'),
      backgroundLayoutToolbar: g('colorBackgroundLayoutToolbar'),
      backgroundLayoutToggleDefault: g('colorBackgroundLayoutToggleDefault'),
      backgroundLayoutToggleHover: g('colorBackgroundLayoutToggleHover'),
      backgroundLayoutToggleSelectedDefault: g('colorBackgroundLayoutToggleSelectedDefault'),
      backgroundContainerContent: g('colorBackgroundContainerContent'),
      backgroundContainerHeader: g('colorBackgroundContainerHeader'),
      backgroundCard: g('colorBackgroundCard'),
      backgroundDialog: g('colorBackgroundDialog'),
      backgroundDialogDefault: g('colorBackgroundDialogDefault'),
      backgroundDrawer: g('colorBackgroundDrawer'),
      backgroundHomeHeader: g('colorBackgroundHomeHeader'),
      backgroundModalOverlay: g('colorBackgroundModalOverlay'),
      backgroundBackdrop: g('colorBackgroundBackdrop'),
      backgroundCellShaded: g('colorBackgroundCellShaded'),
      backgroundTableHeader: g('colorBackgroundTableHeader'),
      backgroundItemSelected: g('colorBackgroundItemSelected'),
      backgroundInlineCode: g('colorBackgroundInlineCode'),
      backgroundCodeView: g('colorBackgroundCodeView'),
      backgroundButtonPrimaryDefault: g('colorBackgroundButtonPrimaryDefault'),
      backgroundButtonPrimaryHover: g('colorBackgroundButtonPrimaryHover'),
      backgroundButtonPrimaryActive: g('colorBackgroundButtonPrimaryActive'),
      backgroundButtonPrimaryDisabled: g('colorBackgroundButtonPrimaryDisabled'),
      backgroundButtonNormalDefault: g('colorBackgroundButtonNormalDefault'),
      backgroundButtonNormalHover: g('colorBackgroundButtonNormalHover'),
      backgroundButtonNormalActive: g('colorBackgroundButtonNormalActive'),
      backgroundButtonNormalDisabled: g('colorBackgroundButtonNormalDisabled'),
      backgroundButtonLinkDefault: g('colorBackgroundButtonLinkDefault'),
      backgroundButtonLinkHover: g('colorBackgroundButtonLinkHover'),
      backgroundButtonLinkActive: g('colorBackgroundButtonLinkActive'),
      backgroundToggleButtonNormalPressed: g('colorBackgroundToggleButtonNormalPressed'),
      backgroundInputDefault: g('colorBackgroundInputDefault'),
      backgroundInputDisabled: g('colorBackgroundInputDisabled'),
      backgroundControlDefault: g('colorBackgroundControlDefault'),
      backgroundControlChecked: g('colorBackgroundControlChecked'),
      backgroundControlDisabled: g('colorBackgroundControlDisabled'),
      backgroundToggleDefault: g('colorBackgroundToggleDefault'),
      backgroundToggleCheckedDisabled: g('colorBackgroundToggleCheckedDisabled'),
      backgroundTilesDisabled: g('colorBackgroundTilesDisabled'),
      backgroundDropdownItemDefault: g('colorBackgroundDropdownItemDefault'),
      backgroundDropdownItemHover: g('colorBackgroundDropdownItemHover'),
      backgroundDropdownItemSelected: g('colorBackgroundDropdownItemSelected'),
      backgroundDropdownItemFilterMatch: g('colorBackgroundDropdownItemFilterMatch'),
      backgroundPopover: g('colorBackgroundPopover'),
      backgroundSegmentDefault: g('colorBackgroundSegmentDefault'),
      backgroundSegmentHover: g('colorBackgroundSegmentHover'),
      backgroundSegmentActive: g('colorBackgroundSegmentActive'),
      backgroundSegmentDisabled: g('colorBackgroundSegmentDisabled'),
      backgroundProgressBarDefault: g('colorBackgroundProgressBarDefault'),
      backgroundProgressBarValueDefault: g('colorBackgroundProgressBarValueDefault'),
      backgroundSliderHandleDefault: g('colorBackgroundSliderHandleDefault'),
      backgroundSliderHandleActive: g('colorBackgroundSliderHandleActive'),
      backgroundSliderTrackDefault: g('colorBackgroundSliderTrackDefault'),
      backgroundSliderHandleRing: g('colorBackgroundSliderHandleRing'),
      backgroundSkeleton: g('colorBackgroundSkeleton'),
      backgroundSkeletonWave: g('colorBackgroundSkeletonWave'),
      backgroundStatusError: g('colorBackgroundStatusError'),
      backgroundStatusInfo: g('colorBackgroundStatusInfo'),
      backgroundStatusSuccess: g('colorBackgroundStatusSuccess'),
      backgroundStatusWarning: g('colorBackgroundStatusWarning'),
      backgroundNotificationBlue: g('colorBackgroundNotificationBlue'),
      backgroundNotificationGreen: g('colorBackgroundNotificationGreen'),
      backgroundNotificationGrey: g('colorBackgroundNotificationGrey'),
      backgroundNotificationRed: g('colorBackgroundNotificationRed'),
      backgroundNotificationYellow: g('colorBackgroundNotificationYellow'),
      backgroundNotificationStackBar: g('colorBackgroundNotificationStackBar'),
      backgroundBadgeIcon: g('colorBackgroundBadgeIcon'),
      backgroundDropzoneDefault: g('colorBackgroundDropzoneDefault'),
      backgroundDropzoneHover: g('colorBackgroundDropzoneHover'),
      backgroundActionCardDefault: g('colorBackgroundActionCardDefault'),
      backgroundActionCardHover: g('colorBackgroundActionCardHover'),
      backgroundActionCardActive: g('colorBackgroundActionCardActive'),
      backgroundActionCardDisabled: g('colorBackgroundActionCardDisabled'),
      borderDividerDefault: g('colorBorderDividerDefault'),
      borderDividerSecondary: g('colorBorderDividerSecondary'),
      borderDividerActive: g('colorBorderDividerActive'),
      borderDividerInteractiveDefault: g('colorBorderDividerInteractiveDefault'),
      borderLayout: g('colorBorderLayout'),
      borderCard: g('colorBorderCard'),
      borderCardHighlighted: g('colorBorderCardHighlighted'),
      borderContainerTop: g('colorBorderContainerTop'),
      borderButtonPrimaryDefault: g('colorBorderButtonPrimaryDefault'),
      borderButtonPrimaryHover: g('colorBorderButtonPrimaryHover'),
      borderButtonPrimaryDisabled: g('colorBorderButtonPrimaryDisabled'),
      borderButtonNormalDefault: g('colorBorderButtonNormalDefault'),
      borderButtonNormalHover: g('colorBorderButtonNormalHover'),
      borderButtonNormalActive: g('colorBorderButtonNormalActive'),
      borderButtonNormalDisabled: g('colorBorderButtonNormalDisabled'),
      borderInputDefault: g('colorBorderInputDefault'),
      borderInputDisabled: g('colorBorderInputDisabled'),
      borderInputFocused: g('colorBorderInputFocused'),
      borderItemFocused: g('colorBorderItemFocused'),
      borderItemSelected: g('colorBorderItemSelected'),
      borderControlDefault: g('colorBorderControlDefault'),
      borderControlChecked: g('colorBorderControlChecked'),
      borderControlDisabled: g('colorBorderControlDisabled'),
      borderDropdownContainer: g('colorBorderDropdownContainer'),
      borderDropdownItemDefault: g('colorBorderDropdownItemDefault'),
      borderDropdownItemHover: g('colorBorderDropdownItemHover'),
      borderDropdownItemSelected: g('colorBorderDropdownItemSelected'),
      borderPopover: g('colorBorderPopover'),
      borderSegmentDefault: g('colorBorderSegmentDefault'),
      borderSegmentDivider: g('colorBorderSegmentDivider'),
      borderTabsDivider: g('colorBorderTabsDivider'),
      borderTabsUnderline: g('colorBorderTabsUnderline'),
      borderStatusError: g('colorBorderStatusError'),
      borderStatusInfo: g('colorBorderStatusInfo'),
      borderStatusSuccess: g('colorBorderStatusSuccess'),
      borderStatusWarning: g('colorBorderStatusWarning'),
      borderActionCardDefault: g('colorBorderActionCardDefault'),
      borderActionCardHover: g('colorBorderActionCardHover'),
      borderActionCardDisabled: g('colorBorderActionCardDisabled'),
      borderDropzoneDefault: g('colorBorderDropzoneDefault'),
      borderDropzoneHover: g('colorBorderDropzoneHover'),
      borderTutorial: g('colorBorderTutorial'),
      textBodyDefault: g('colorTextBodyDefault'),
      textBodySecondary: g('colorTextBodySecondary'),
      textHeadingDefault: g('colorTextHeadingDefault'),
      textHeadingSecondary: g('colorTextHeadingSecondary'),
      textFormDefault: g('colorTextFormDefault'),
      textFormLabel: g('colorTextFormLabel'),
      textFormSecondary: g('colorTextFormSecondary'),
      textGroupLabel: g('colorTextGroupLabel'),
      textInputPlaceholder: g('colorTextInputPlaceholder'),
      textInputDisabled: g('colorTextInputDisabled'),
      textDisabled: g('colorTextDisabled'),
      textInteractiveDefault: g('colorTextInteractiveDefault'),
      textInteractiveHover: g('colorTextInteractiveHover'),
      textInteractiveActive: g('colorTextInteractiveActive'),
      textInteractiveDisabled: g('colorTextInteractiveDisabled'),
      textInverted: g('colorTextInverted'),
      textAccent: g('colorTextAccent'),
      textLinkDefault: g('colorTextLinkDefault'),
      textLinkHover: g('colorTextLinkHover'),
      textButtonPrimaryDefault: g('colorTextButtonPrimaryDefault'),
      textButtonPrimaryHover: g('colorTextButtonPrimaryHover'),
      textButtonPrimaryDisabled: g('colorTextButtonPrimaryDisabled'),
      textButtonNormalDefault: g('colorTextButtonNormalDefault'),
      textButtonNormalHover: g('colorTextButtonNormalHover'),
      textButtonNormalDisabled: g('colorTextButtonNormalDisabled'),
      textButtonIconDisabled: g('colorTextButtonIconDisabled'),
      textColumnHeader: g('colorTextColumnHeader'),
      textBreadcrumbCurrent: g('colorTextBreadcrumbCurrent'),
      textCounter: g('colorTextCounter'),
      textEmpty: g('colorTextEmpty'),
      textSmall: g('colorTextSmall'),
      textNotificationDefault: g('colorTextNotificationDefault'),
      textNotificationYellow: g('colorTextNotificationYellow'),
      textSegmentActive: g('colorTextSegmentActive'),
      textSegmentDefault: g('colorTextSegmentDefault'),
      textStatusError: g('colorTextStatusError'),
      textStatusInfo: g('colorTextStatusInfo'),
      textStatusSuccess: g('colorTextStatusSuccess'),
      textStatusWarning: g('colorTextStatusWarning'),
      textStatusInactive: g('colorTextStatusInactive'),
      textLabelGenAi: g('colorTextLabelGenAi'),
      textTopNavigationTitle: g('colorTextTopNavigationTitle'),
      foregroundControlDefault: g('colorForegroundControlDefault'),
      foregroundControlDisabled: g('colorForegroundControlDisabled'),
      foregroundControlReadOnly: g('colorForegroundControlReadOnly'),
      textIconSubtle: g('colorTextIconSubtle'),
      textIconCaret: g('colorTextIconCaret'),
      backgroundNotificationSeverityCritical: g('colorBackgroundNotificationSeverityCritical'),
      backgroundNotificationSeverityHigh: g('colorBackgroundNotificationSeverityHigh'),
      backgroundNotificationSeverityMedium: g('colorBackgroundNotificationSeverityMedium'),
      backgroundNotificationSeverityLow: g('colorBackgroundNotificationSeverityLow'),
      backgroundNotificationSeverityNeutral: g('colorBackgroundNotificationSeverityNeutral'),
      textNotificationSeverityCritical: g('colorTextNotificationSeverityCritical'),
      textNotificationSeverityHigh: g('colorTextNotificationSeverityHigh'),
      textNotificationSeverityMedium: g('colorTextNotificationSeverityMedium'),
      textNotificationSeverityLow: g('colorTextNotificationSeverityLow'),
      textNotificationSeverityNeutral: g('colorTextNotificationSeverityNeutral'),
    );
  }

  factory AppThemeTokens.light({bool compact = false}) => fromMap(
    'Visual Refresh Light',
    false,
    themes.visualRefreshLight,
    isCompact: compact,
  );

  factory AppThemeTokens.dark({bool compact = false}) => fromMap(
    'Visual Refresh Dark',
    true,
    themes.visualRefreshDark,
    isCompact: compact,
  );

  factory AppThemeTokens.classicLight({bool compact = false}) => fromMap(
    'Classic Light',
    false,
    themes.classicLight,
    isClassic: true,
    isCompact: compact,
  );

  factory AppThemeTokens.classicDark({bool compact = false}) => fromMap(
    'Classic Dark',
    true,
    themes.classicDark,
    isClassic: true,
    isCompact: compact,
  );

  @override
  AppThemeTokens copyWith({
    String? name,
    bool? isDark,
    bool? isClassic,
    bool? isCompact,
    Color? backgroundLayoutMain,
    Color? backgroundContainerContent,
    Color? textBodyDefault,
  }) {
    return AppThemeTokens(
      name: name ?? this.name,
      isDark: isDark ?? this.isDark,
      isClassic: isClassic ?? this.isClassic,
      isCompact: isCompact ?? this.isCompact,
      backgroundLayoutMain: backgroundLayoutMain ?? this.backgroundLayoutMain,
      backgroundLayoutPanel: backgroundLayoutPanel,
      backgroundLayoutPanelContent: backgroundLayoutPanelContent,
      backgroundLayoutPanelHover: backgroundLayoutPanelHover,
      backgroundLayoutToolbar: backgroundLayoutToolbar,
      backgroundLayoutToggleDefault: backgroundLayoutToggleDefault,
      backgroundLayoutToggleHover: backgroundLayoutToggleHover,
      backgroundLayoutToggleSelectedDefault: backgroundLayoutToggleSelectedDefault,
      backgroundContainerContent: backgroundContainerContent ?? this.backgroundContainerContent,
      backgroundContainerHeader: backgroundContainerHeader,
      backgroundCard: backgroundCard,
      backgroundDialog: backgroundDialog,
      backgroundDialogDefault: backgroundDialogDefault,
      backgroundDrawer: backgroundDrawer,
      backgroundHomeHeader: backgroundHomeHeader,
      backgroundModalOverlay: backgroundModalOverlay,
      backgroundBackdrop: backgroundBackdrop,
      backgroundCellShaded: backgroundCellShaded,
      backgroundTableHeader: backgroundTableHeader,
      backgroundItemSelected: backgroundItemSelected,
      backgroundInlineCode: backgroundInlineCode,
      backgroundCodeView: backgroundCodeView,
      backgroundButtonPrimaryDefault: backgroundButtonPrimaryDefault,
      backgroundButtonPrimaryHover: backgroundButtonPrimaryHover,
      backgroundButtonPrimaryActive: backgroundButtonPrimaryActive,
      backgroundButtonPrimaryDisabled: backgroundButtonPrimaryDisabled,
      backgroundButtonNormalDefault: backgroundButtonNormalDefault,
      backgroundButtonNormalHover: backgroundButtonNormalHover,
      backgroundButtonNormalActive: backgroundButtonNormalActive,
      backgroundButtonNormalDisabled: backgroundButtonNormalDisabled,
      backgroundButtonLinkDefault: backgroundButtonLinkDefault,
      backgroundButtonLinkHover: backgroundButtonLinkHover,
      backgroundButtonLinkActive: backgroundButtonLinkActive,
      backgroundToggleButtonNormalPressed: backgroundToggleButtonNormalPressed,
      backgroundInputDefault: backgroundInputDefault,
      backgroundInputDisabled: backgroundInputDisabled,
      backgroundControlDefault: backgroundControlDefault,
      backgroundControlChecked: backgroundControlChecked,
      backgroundControlDisabled: backgroundControlDisabled,
      backgroundToggleDefault: backgroundToggleDefault,
      backgroundToggleCheckedDisabled: backgroundToggleCheckedDisabled,
      backgroundTilesDisabled: backgroundTilesDisabled,
      backgroundDropdownItemDefault: backgroundDropdownItemDefault,
      backgroundDropdownItemHover: backgroundDropdownItemHover,
      backgroundDropdownItemSelected: backgroundDropdownItemSelected,
      backgroundDropdownItemFilterMatch: backgroundDropdownItemFilterMatch,
      backgroundPopover: backgroundPopover,
      backgroundSegmentDefault: backgroundSegmentDefault,
      backgroundSegmentHover: backgroundSegmentHover,
      backgroundSegmentActive: backgroundSegmentActive,
      backgroundSegmentDisabled: backgroundSegmentDisabled,
      backgroundProgressBarDefault: backgroundProgressBarDefault,
      backgroundProgressBarValueDefault: backgroundProgressBarValueDefault,
      backgroundSliderHandleDefault: backgroundSliderHandleDefault,
      backgroundSliderHandleActive: backgroundSliderHandleActive,
      backgroundSliderTrackDefault: backgroundSliderTrackDefault,
      backgroundSliderHandleRing: backgroundSliderHandleRing,
      backgroundSkeleton: backgroundSkeleton,
      backgroundSkeletonWave: backgroundSkeletonWave,
      backgroundStatusError: backgroundStatusError,
      backgroundStatusInfo: backgroundStatusInfo,
      backgroundStatusSuccess: backgroundStatusSuccess,
      backgroundStatusWarning: backgroundStatusWarning,
      backgroundNotificationBlue: backgroundNotificationBlue,
      backgroundNotificationGreen: backgroundNotificationGreen,
      backgroundNotificationGrey: backgroundNotificationGrey,
      backgroundNotificationRed: backgroundNotificationRed,
      backgroundNotificationYellow: backgroundNotificationYellow,
      backgroundNotificationStackBar: backgroundNotificationStackBar,
      backgroundBadgeIcon: backgroundBadgeIcon,
      backgroundDropzoneDefault: backgroundDropzoneDefault,
      backgroundDropzoneHover: backgroundDropzoneHover,
      backgroundActionCardDefault: backgroundActionCardDefault,
      backgroundActionCardHover: backgroundActionCardHover,
      backgroundActionCardActive: backgroundActionCardActive,
      backgroundActionCardDisabled: backgroundActionCardDisabled,
      borderDividerDefault: borderDividerDefault,
      borderDividerSecondary: borderDividerSecondary,
      borderDividerActive: borderDividerActive,
      borderDividerInteractiveDefault: borderDividerInteractiveDefault,
      borderLayout: borderLayout,
      borderCard: borderCard,
      borderCardHighlighted: borderCardHighlighted,
      borderContainerTop: borderContainerTop,
      borderButtonPrimaryDefault: borderButtonPrimaryDefault,
      borderButtonPrimaryHover: borderButtonPrimaryHover,
      borderButtonPrimaryDisabled: borderButtonPrimaryDisabled,
      borderButtonNormalDefault: borderButtonNormalDefault,
      borderButtonNormalHover: borderButtonNormalHover,
      borderButtonNormalActive: borderButtonNormalActive,
      borderButtonNormalDisabled: borderButtonNormalDisabled,
      borderInputDefault: borderInputDefault,
      borderInputDisabled: borderInputDisabled,
      borderInputFocused: borderInputFocused,
      borderItemFocused: borderItemFocused,
      borderItemSelected: borderItemSelected,
      borderControlDefault: borderControlDefault,
      borderControlChecked: borderControlChecked,
      borderControlDisabled: borderControlDisabled,
      borderDropdownContainer: borderDropdownContainer,
      borderDropdownItemDefault: borderDropdownItemDefault,
      borderDropdownItemHover: borderDropdownItemHover,
      borderDropdownItemSelected: borderDropdownItemSelected,
      borderPopover: borderPopover,
      borderSegmentDefault: borderSegmentDefault,
      borderSegmentDivider: borderSegmentDivider,
      borderTabsDivider: borderTabsDivider,
      borderTabsUnderline: borderTabsUnderline,
      borderStatusError: borderStatusError,
      borderStatusInfo: borderStatusInfo,
      borderStatusSuccess: borderStatusSuccess,
      borderStatusWarning: borderStatusWarning,
      borderActionCardDefault: borderActionCardDefault,
      borderActionCardHover: borderActionCardHover,
      borderActionCardDisabled: borderActionCardDisabled,
      borderDropzoneDefault: borderDropzoneDefault,
      borderDropzoneHover: borderDropzoneHover,
      borderTutorial: borderTutorial,
      textBodyDefault: textBodyDefault ?? this.textBodyDefault,
      textBodySecondary: textBodySecondary,
      textHeadingDefault: textHeadingDefault,
      textHeadingSecondary: textHeadingSecondary,
      textFormDefault: textFormDefault,
      textFormLabel: textFormLabel,
      textFormSecondary: textFormSecondary,
      textGroupLabel: textGroupLabel,
      textInputPlaceholder: textInputPlaceholder,
      textInputDisabled: textInputDisabled,
      textDisabled: textDisabled,
      textInteractiveDefault: textInteractiveDefault,
      textInteractiveHover: textInteractiveHover,
      textInteractiveActive: textInteractiveActive,
      textInteractiveDisabled: textInteractiveDisabled,
      textInverted: textInverted,
      textAccent: textAccent,
      textLinkDefault: textLinkDefault,
      textLinkHover: textLinkHover,
      textButtonPrimaryDefault: textButtonPrimaryDefault,
      textButtonPrimaryHover: textButtonPrimaryHover,
      textButtonPrimaryDisabled: textButtonPrimaryDisabled,
      textButtonNormalDefault: textButtonNormalDefault,
      textButtonNormalHover: textButtonNormalHover,
      textButtonNormalDisabled: textButtonNormalDisabled,
      textButtonIconDisabled: textButtonIconDisabled,
      textColumnHeader: textColumnHeader,
      textBreadcrumbCurrent: textBreadcrumbCurrent,
      textCounter: textCounter,
      textEmpty: textEmpty,
      textSmall: textSmall,
      textNotificationDefault: textNotificationDefault,
      textNotificationYellow: textNotificationYellow,
      textSegmentActive: textSegmentActive,
      textSegmentDefault: textSegmentDefault,
      textStatusError: textStatusError,
      textStatusInfo: textStatusInfo,
      textStatusSuccess: textStatusSuccess,
      textStatusWarning: textStatusWarning,
      textStatusInactive: textStatusInactive,
      textLabelGenAi: textLabelGenAi,
      textTopNavigationTitle: textTopNavigationTitle,
      foregroundControlDefault: foregroundControlDefault,
      foregroundControlDisabled: foregroundControlDisabled,
      foregroundControlReadOnly: foregroundControlReadOnly,
      textIconSubtle: textIconSubtle,
      textIconCaret: textIconCaret,
      backgroundNotificationSeverityCritical: backgroundNotificationSeverityCritical,
      backgroundNotificationSeverityHigh: backgroundNotificationSeverityHigh,
      backgroundNotificationSeverityMedium: backgroundNotificationSeverityMedium,
      backgroundNotificationSeverityLow: backgroundNotificationSeverityLow,
      backgroundNotificationSeverityNeutral: backgroundNotificationSeverityNeutral,
      textNotificationSeverityCritical: textNotificationSeverityCritical,
      textNotificationSeverityHigh: textNotificationSeverityHigh,
      textNotificationSeverityMedium: textNotificationSeverityMedium,
      textNotificationSeverityLow: textNotificationSeverityLow,
      textNotificationSeverityNeutral: textNotificationSeverityNeutral,
    );
  }

  @override
  AppThemeTokens lerp(ThemeExtension<AppThemeTokens>? other, double t) {
    if (other is! AppThemeTokens) return this;
    return t < 0.5 ? this : other;
  }
}

extension AppThemeTokensContextExtension on BuildContext {
  AppThemeTokens get tokens =>
      Theme.of(this).extension<AppThemeTokens>() ?? AppThemeTokens.light();
}
