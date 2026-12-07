import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'box.props.dart';
import 'box.styles.dart';

/// Cloudscape layout & typography container primitive.
class CsBox extends StatelessWidget {
  const CsBox({
    super.key,
    this.variant = CsBoxVariant.div,
    this.display,
    this.margin,
    this.padding,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.text,
    this.child,
  });

  factory CsBox.fromProps(CsBoxProps props, {Key? key}) => CsBox(
    key: key,
    variant: props.variant,
    display: props.display,
    margin: props.margin,
    padding: props.padding,
    color: props.color,
    fontSize: props.fontSize,
    fontWeight: props.fontWeight,
    textAlign: props.textAlign,
    text: props.text,
    child: props.child,
  );

  final CsBoxVariant variant;
  final CsBoxDisplay? display;
  final CsBoxSpacing? margin;
  final CsBoxSpacing? padding;
  final CsBoxColor? color;
  final CsBoxFontSize? fontSize;
  final CsBoxFontWeight? fontWeight;
  final TextAlign? textAlign;
  final String? text;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    if (display == CsBoxDisplay.none) return const SizedBox.shrink();

    final tokens = context.tokens;
    final compact = tokens.isCompact;
    final resolvedPadding = CsBoxStyles.resolveEdgeInsets(
      padding,
      compact: compact,
    );
    final resolvedMargin = CsBoxStyles.resolveEdgeInsets(
      margin,
      compact: compact,
    );
    final style = CsBoxStyles.resolveTextStyle(
      tokens,
      variant: variant,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );

    Widget content = child ??
        (text != null
            ? Text(text!, style: style, textAlign: textAlign)
            : const SizedBox.shrink());

    if (variant == CsBoxVariant.awsuiInlineCode) {
      content = Container(
        padding: const EdgeInsets.symmetric(horizontal: spaceXxs, vertical: 1),
        decoration: BoxDecoration(
          color: tokens.backgroundInlineCode,
          borderRadius: BorderRadius.circular(borderRadiusBadge),
        ),
        child: content,
      );
    }

    if (resolvedPadding != EdgeInsets.zero) {
      content = Padding(padding: resolvedPadding, child: content);
    }
    if (resolvedMargin != EdgeInsets.zero) {
      content = Padding(padding: resolvedMargin, child: content);
    }

    return DefaultTextStyle(
      style: style,
      textAlign: textAlign,
      child: content,
    );
  }
}
