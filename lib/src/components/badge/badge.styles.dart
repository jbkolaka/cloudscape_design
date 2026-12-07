import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'badge.props.dart';

/// Styling resolvers for [CsBadge].
abstract final class CsBadgeStyles {
  static Color backgroundColor(AppThemeTokens tokens, CsBadgeColor color) =>
      switch (color) {
        CsBadgeColor.blue => tokens.backgroundNotificationBlue,
        CsBadgeColor.grey => tokens.backgroundNotificationGrey,
        CsBadgeColor.green => tokens.backgroundNotificationGreen,
        CsBadgeColor.red => tokens.backgroundNotificationRed,
        CsBadgeColor.severityCritical =>
          tokens.backgroundNotificationSeverityCritical,
        CsBadgeColor.severityHigh => tokens.backgroundNotificationSeverityHigh,
        CsBadgeColor.severityMedium =>
          tokens.backgroundNotificationSeverityMedium,
        CsBadgeColor.severityLow => tokens.backgroundNotificationSeverityLow,
        CsBadgeColor.severityNeutral =>
          tokens.backgroundNotificationSeverityNeutral,
      };

  static Color textColor(AppThemeTokens tokens, CsBadgeColor color) =>
      switch (color) {
        CsBadgeColor.blue ||
        CsBadgeColor.grey ||
        CsBadgeColor.green ||
        CsBadgeColor.red =>
          tokens.textNotificationDefault,
        CsBadgeColor.severityCritical => tokens.textNotificationSeverityCritical,
        CsBadgeColor.severityHigh => tokens.textNotificationSeverityHigh,
        CsBadgeColor.severityMedium => tokens.textNotificationSeverityMedium,
        CsBadgeColor.severityLow => tokens.textNotificationSeverityLow,
        CsBadgeColor.severityNeutral => tokens.textNotificationSeverityNeutral,
      };

  static const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: spaceXs,
    vertical: spaceXxxs,
  );
}
