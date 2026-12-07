import 'package:flutter/widgets.dart';

/// Variant options for [CsContainer].
enum CsContainerVariant { defaultVariant, stacked }

/// Media position options for [CsContainer].
enum CsContainerMediaPosition { top, side }

/// Media slot definition for [CsContainer].
class CsContainerMedia {
  const CsContainerMedia({
    required this.content,
    this.position = CsContainerMediaPosition.top,
    this.width,
    this.height,
  });

  final Widget content;
  final CsContainerMediaPosition position;
  final double? width;
  final double? height;
}

/// Configuration for [CsContainer].
class CsContainerProps {
  const CsContainerProps({
    this.header,
    this.children,
    this.footer,
    this.media,
    this.disableHeaderPaddings = false,
    this.disableContentPaddings = false,
    this.disableFooterPaddings = false,
    this.fitHeight = false,
    this.variant = CsContainerVariant.defaultVariant,
  });

  final Widget? header;
  final Widget? children;
  final Widget? footer;
  final CsContainerMedia? media;
  final bool disableHeaderPaddings;
  final bool disableContentPaddings;
  final bool disableFooterPaddings;
  final bool fitHeight;
  final CsContainerVariant variant;
}
