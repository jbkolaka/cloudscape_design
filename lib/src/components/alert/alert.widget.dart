import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../button/index.dart';
import '../icon/index.dart';
import '../live_region/index.dart';
import 'alert.props.dart';
import 'alert.styles.dart';

/// Cloudscape Alert banner displaying status messages, optional actions, and dismissal.
class CsAlert extends StatelessWidget {
  const CsAlert({
    super.key,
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

  factory CsAlert.fromProps(CsAlertProps props, {Key? key}) => CsAlert(
    key: key,
    type: props.type,
    statusIconAriaLabel: props.statusIconAriaLabel,
    visible: props.visible,
    dismissible: props.dismissible,
    dismissAriaLabel: props.dismissAriaLabel,
    header: props.header,
    headerText: props.headerText,
    message: props.message,
    buttonText: props.buttonText,
    action: props.action,
    onDismiss: props.onDismiss,
    onButtonClick: props.onButtonClick,
    i18nStrings: props.i18nStrings,
    child: props.child,
  );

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

  String? _resolveIconAriaLabel() {
    final i18n = i18nStrings;
    final fromI18n = switch (type) {
      CsAlertType.success => i18n?.successIconAriaLabel,
      CsAlertType.error => i18n?.errorIconAriaLabel,
      CsAlertType.warning => i18n?.warningIconAriaLabel,
      CsAlertType.info => i18n?.infoIconAriaLabel,
    };
    return fromI18n ?? statusIconAriaLabel;
  }

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink();

    final tokens = context.tokens;
    final bg = CsAlertStyles.backgroundColor(tokens, type);
    final border = CsAlertStyles.borderColor(tokens, type);
    final iconColor = CsAlertStyles.iconColor(tokens, type);
    final resolvedHeader =
        header ??
        (headerText != null
            ? Text(
                headerText!,
                style: CsTypography.bodyM.copyWith(
                  fontWeight: FontWeight.w700,
                  color: tokens.textBodyDefault,
                ),
              )
            : null);

    final resolvedBody =
        child ?? (message != null ? Text(message!) : null);

    final resolvedAction =
        action ??
        (buttonText != null
            ? CsButton(
                label: buttonText,
                variant: CsButtonVariant.normal,
                onClick: onButtonClick,
              )
            : null);

    final effectiveDismissLabel =
        i18nStrings?.dismissAriaLabel ?? dismissAriaLabel ?? 'Dismiss alert';

    final alertContent = CsThemeContextScope(
      themeContext: CsThemeContext.alert,
      child: Container(
        padding: CsAlertStyles.padding(compact: tokens.isCompact),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: CsBorderRadius.alert,
          border: Border.all(color: border, width: borderWidthAlert),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: spaceXxxs),
              child: CsIcon(
                name: CsAlertStyles.iconName(type),
                color: iconColor,
                size: CsIconSize.normal,
                ariaLabel: _resolveIconAriaLabel(),
              ),
            ),
            const SizedBox(width: spaceXs),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: spaceAlertMessageRight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (resolvedHeader != null)
                      DefaultTextStyle(
                        style: CsTypography.bodyM.copyWith(
                          fontWeight: FontWeight.w700,
                          color: tokens.textBodyDefault,
                        ),
                        child: resolvedHeader,
                      ),
                    if (resolvedHeader != null && resolvedBody != null)
                      const SizedBox(height: spaceXxxs),
                    if (resolvedBody != null)
                      DefaultTextStyle(
                        style: CsTypography.bodyM.copyWith(
                          color: tokens.textBodyDefault,
                        ),
                        child: resolvedBody,
                      ),
                  ],
                ),
              ),
            ),
            if (resolvedAction != null) ...[
              const SizedBox(width: spaceAlertActionLeft),
              resolvedAction,
            ],
            if (dismissible) ...[
              const SizedBox(width: spaceXs),
              CsButton(
                variant: CsButtonVariant.icon,
                iconName: CsIconName.close,
                ariaLabel: effectiveDismissLabel,
                onClick: onDismiss,
              ),
            ],
          ],
        ),
      ),
    );

    return CsLiveRegion(
      assertive: type == CsAlertType.error,
      child: alertContent,
    );
  }
}
