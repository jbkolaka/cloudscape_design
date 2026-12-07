import 'package:flutter/widgets.dart';

/// Message severity types for [CsAlert].
enum CsAlertType { success, error, warning, info }

/// Localized accessibility labels for [CsAlert].
class CsAlertI18nStrings {
  const CsAlertI18nStrings({
    this.successIconAriaLabel,
    this.errorIconAriaLabel,
    this.warningIconAriaLabel,
    this.infoIconAriaLabel,
    this.dismissAriaLabel,
  });

  final String? successIconAriaLabel;
  final String? errorIconAriaLabel;
  final String? warningIconAriaLabel;
  final String? infoIconAriaLabel;
  final String? dismissAriaLabel;
}

/// Configuration for [CsAlert].
class CsAlertProps {
  const CsAlertProps({
    this.type = CsAlertType.info,
    this.statusIconAriaLabel,
    this.visible = true,
    this.dismissible = false,
    this.dismissAriaLabel,
    this.header,
    this.headerText,
    this.message,
    this.buttonText,
    this.action,
    this.onDismiss,
    this.onButtonClick,
    this.i18nStrings,
    this.child,
  });

  final CsAlertType type;
  final String? statusIconAriaLabel;
  final bool visible;
  final bool dismissible;
  final String? dismissAriaLabel;
  final Widget? header;
  final String? headerText;
  final String? message;
  final String? buttonText;
  final Widget? action;
  final VoidCallback? onDismiss;
  final VoidCallback? onButtonClick;
  final CsAlertI18nStrings? i18nStrings;
  final Widget? child;
}
