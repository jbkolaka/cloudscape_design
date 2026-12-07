import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'space_between.props.dart';
import 'space_between.styles.dart';

/// Cloudscape layout component inserting uniform spacing between child widgets.
class CsSpaceBetween extends StatelessWidget {
  const CsSpaceBetween({
    super.key,
    required this.size,
    this.direction = CsSpaceBetweenDirection.vertical,
    this.alignItems,
    this.wrap = false,
    required this.children,
  });

  factory CsSpaceBetween.fromProps(CsSpaceBetweenProps props, {Key? key}) =>
      CsSpaceBetween(
        key: key,
        size: props.size,
        direction: props.direction,
        alignItems: props.alignItems,
        children: props.children,
      );

  final CsSpaceBetweenSize size;
  final CsSpaceBetweenDirection direction;
  final CsSpaceBetweenAlignItems? alignItems;
  final bool wrap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final compact = context.tokens.isCompact;
    final gap = CsSpaceBetweenStyles.resolveGap(size, compact: compact);

    if (children.isEmpty) return const SizedBox.shrink();

    if (direction == CsSpaceBetweenDirection.horizontal && wrap) {
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        crossAxisAlignment: switch (alignItems) {
          CsSpaceBetweenAlignItems.start => WrapCrossAlignment.start,
          CsSpaceBetweenAlignItems.end => WrapCrossAlignment.end,
          _ => WrapCrossAlignment.center,
        },
        children: children,
      );
    }

    final spaced = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      spaced.add(children[i]);
      if (i < children.length - 1) {
        spaced.add(
          direction == CsSpaceBetweenDirection.vertical
              ? SizedBox(height: gap)
              : SizedBox(width: gap),
        );
      }
    }

    final crossAxisAlignment = CsSpaceBetweenStyles.resolveCrossAxisAlignment(
      alignItems,
      direction,
    );

    if (direction == CsSpaceBetweenDirection.vertical) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: crossAxisAlignment,
        children: spaced,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAxisAlignment,
      children: spaced,
    );
  }
}
