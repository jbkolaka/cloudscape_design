import 'package:flutter/widgets.dart';

/// Visual variant for [CsLink].
enum CsLinkVariant { primary, secondary, info, awsuiValueLarge }

/// Font size options for [CsLink].
enum CsLinkFontSize { bodyS, bodyM, headingXs, headingS, headingM, headingL, headingXl, displayL, inherit }

/// Configuration for [CsLink].
class CsLinkProps {
  const CsLinkProps({
    required this.label,
    this.href,
    this.external = false,
    this.externalIconAriaLabel,
    this.variant = CsLinkVariant.secondary,
    this.fontSize = CsLinkFontSize.bodyM,
    this.colorInverted = false,
    this.ariaLabel,
    this.onFollow,
  });

  final String label;
  final String? href;
  final bool external;
  final String? externalIconAriaLabel;
  final CsLinkVariant variant;
  final CsLinkFontSize fontSize;
  final bool colorInverted;
  final String? ariaLabel;
  final VoidCallback? onFollow;
}
