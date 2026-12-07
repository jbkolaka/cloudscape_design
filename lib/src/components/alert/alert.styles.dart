import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../icon/index.dart';
import 'alert.props.dart';

/// Styling tokens and color/dimension resolvers for [CsAlert].
abstract final class CsAlertStyles {
  static Color backgroundColor(AppThemeTokens tokens, CsAlertType type) {
    switch (type) {
      case CsAlertType.success:
        return tokens.backgroundStatusSuccess;
      case CsAlertType.error:
        return tokens.backgroundStatusError;
      case CsAlertType.warning:
        return tokens.backgroundStatusWarning;
      case CsAlertType.info:
        return tokens.backgroundStatusInfo;
    }
  }

  static Color borderColor(AppThemeTokens tokens, CsAlertType type) {
    switch (type) {
      case CsAlertType.success:
        return tokens.borderStatusSuccess;
      case CsAlertType.error:
        return tokens.borderStatusError;
      case CsAlertType.warning:
        return tokens.borderStatusWarning;
      case CsAlertType.info:
        return tokens.borderStatusInfo;
    }
  }

  static Color iconColor(AppThemeTokens tokens, CsAlertType type) {
    switch (type) {
      case CsAlertType.success:
        return tokens.textStatusSuccess;
      case CsAlertType.error:
        return tokens.textStatusError;
      case CsAlertType.warning:
        return tokens.textStatusWarning;
      case CsAlertType.info:
        return tokens.textStatusInfo;
    }
  }

  static CsIconName iconName(CsAlertType type) {
    switch (type) {
      case CsAlertType.success:
        return CsIconName.statusPositive;
      case CsAlertType.error:
        return CsIconName.statusNegative;
      case CsAlertType.warning:
        return CsIconName.statusWarning;
      case CsAlertType.info:
        return CsIconName.statusInfo;
    }
  }

  static EdgeInsets padding({bool compact = false}) => EdgeInsets.symmetric(
    horizontal: spaceAlertHorizontal,
    vertical: CsSpacing.scaled(spaceAlertVertical, compact: compact),
  );
}
