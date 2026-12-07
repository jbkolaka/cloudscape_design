import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import '../divider/index.dart';
import 'container.props.dart';
import 'container.styles.dart';

/// Cloudscape container card component with header, content, media, and footer slots.
class CsContainer extends StatelessWidget {
  const CsContainer({
    super.key,
    this.header,
    this.child,
    this.footer,
    this.media,
    this.disableHeaderPaddings = false,
    this.disableContentPaddings = false,
    this.disableFooterPaddings = false,
    this.fitHeight = false,
    this.variant = CsContainerVariant.defaultVariant,
  });

  factory CsContainer.fromProps(CsContainerProps props, {Key? key}) =>
      CsContainer(
        key: key,
        header: props.header,
        footer: props.footer,
        media: props.media,
        disableHeaderPaddings: props.disableHeaderPaddings,
        disableContentPaddings: props.disableContentPaddings,
        disableFooterPaddings: props.disableFooterPaddings,
        fitHeight: props.fitHeight,
        variant: props.variant,
        child: props.children,
      );

  final Widget? header;
  final Widget? child;
  final Widget? footer;
  final CsContainerMedia? media;
  final bool disableHeaderPaddings;
  final bool disableContentPaddings;
  final bool disableFooterPaddings;
  final bool fitHeight;
  final CsContainerVariant variant;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final compact = tokens.isCompact;
    final decoration = CsContainerStyles.decoration(tokens, variant);

    final bodyColumn = Column(
      mainAxisSize: fitHeight ? MainAxisSize.max : MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (header != null)
          Container(
            padding: disableHeaderPaddings
                ? EdgeInsets.zero
                : CsContainerStyles.headerPadding(compact: compact),
            color: tokens.backgroundContainerHeader,
            child: header,
          ),
        if (child != null)
          fitHeight
              ? Expanded(
                  child: SingleChildScrollView(
                    padding: disableContentPaddings
                        ? EdgeInsets.zero
                        : CsContainerStyles.contentPadding(
                            hasHeader: header != null,
                            compact: compact,
                          ),
                    child: child,
                  ),
                )
              : Padding(
                  padding: disableContentPaddings
                      ? EdgeInsets.zero
                      : CsContainerStyles.contentPadding(
                          hasHeader: header != null,
                          compact: compact,
                        ),
                  child: child,
                ),
        if (footer != null) ...[
          const CsDivider(variant: CsDividerVariant.subtle),
          Padding(
            padding: disableFooterPaddings
                ? EdgeInsets.zero
                : CsContainerStyles.footerPadding(compact: compact),
            child: footer,
          ),
        ],
      ],
    );

    Widget content = bodyColumn;

    if (media != null) {
      if (media!.position == CsContainerMediaPosition.top) {
        content = Column(
          mainAxisSize: fitHeight ? MainAxisSize.max : MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: media!.height, child: media!.content),
            if (fitHeight) Expanded(child: bodyColumn) else bodyColumn,
          ],
        );
      } else {
        content = Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: media!.width ?? 200, child: media!.content),
            Expanded(child: bodyColumn),
          ],
        );
      }
    }

    return Container(
      decoration: decoration,
      clipBehavior: Clip.antiAlias,
      child: DefaultTextStyle(
        style: CsTypography.bodyM.copyWith(color: tokens.textBodyDefault),
        child: content,
      ),
    );
  }
}
