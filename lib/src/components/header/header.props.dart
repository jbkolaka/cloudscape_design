import 'package:flutter/widgets.dart';

/// Semantic heading variants for [CsHeader].
enum CsHeaderVariant { h1, h2, h3, awsuiH1Sticky }

/// Configuration for [CsHeader].
class CsHeaderProps {
  const CsHeaderProps({
    required this.title,
    this.variant = CsHeaderVariant.h2,
    this.description,
    this.actions,
    this.counter,
    this.info,
    this.secondaryContent,
  });

  final String title;
  final CsHeaderVariant variant;
  final String? description;
  final Widget? actions;
  final String? counter;
  final Widget? info;
  final Widget? secondaryContent;
}
