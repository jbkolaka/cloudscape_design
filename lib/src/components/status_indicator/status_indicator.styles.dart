import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../icon/index.dart';
import 'status_indicator.props.dart';

/// Styling tokens and icon mappings for [CsStatusIndicator].
abstract final class CsStatusIndicatorStyles {
  static Color resolveColor(
    AppThemeTokens tokens,
    CsStatusIndicatorType type,
    CsStatusIndicatorColor? colorOverride,
  ) {
    if (colorOverride != null) {
      return switch (colorOverride) {
        CsStatusIndicatorColor.blue => tokens.textStatusInfo,
        CsStatusIndicatorColor.grey => tokens.textStatusInactive,
        CsStatusIndicatorColor.green => tokens.textStatusSuccess,
        CsStatusIndicatorColor.red => tokens.textStatusError,
        CsStatusIndicatorColor.yellow => tokens.textStatusWarning,
      };
    }

    return switch (type) {
      CsStatusIndicatorType.error => tokens.textStatusError,
      CsStatusIndicatorType.warning => tokens.textStatusWarning,
      CsStatusIndicatorType.success => tokens.textStatusSuccess,
      CsStatusIndicatorType.info ||
      CsStatusIndicatorType.inProgress ||
      CsStatusIndicatorType.loading =>
        tokens.textStatusInfo,
      CsStatusIndicatorType.stopped ||
      CsStatusIndicatorType.pending ||
      CsStatusIndicatorType.notStarted ||
      CsStatusIndicatorType.log =>
        tokens.textStatusInactive,
    };
  }

  static CsIconName? resolveIcon(CsStatusIndicatorType type) => switch (type) {
    CsStatusIndicatorType.error => CsIconName.statusNegative,
    CsStatusIndicatorType.warning => CsIconName.statusWarning,
    CsStatusIndicatorType.success => CsIconName.statusPositive,
    CsStatusIndicatorType.info => CsIconName.statusInfo,
    CsStatusIndicatorType.stopped => CsIconName.statusStopped,
    CsStatusIndicatorType.pending => CsIconName.statusPending,
    CsStatusIndicatorType.inProgress => CsIconName.statusInProgress,
    CsStatusIndicatorType.notStarted => CsIconName.statusNotStarted,
    CsStatusIndicatorType.log => CsIconName.statusInfo,
    CsStatusIndicatorType.loading => null,
  };
}
