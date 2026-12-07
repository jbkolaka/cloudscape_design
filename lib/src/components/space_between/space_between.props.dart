import 'package:flutter/widgets.dart';

/// Layout direction for [CsSpaceBetween].
enum CsSpaceBetweenDirection { vertical, horizontal }

/// Spacing scale values for [CsSpaceBetween].
enum CsSpaceBetweenSize { xxxs, xxs, xs, s, m, l, xl, xxl }

/// Cross-axis alignment for [CsSpaceBetween].
enum CsSpaceBetweenAlignItems { center, start, end }

/// Configuration for [CsSpaceBetween].
class CsSpaceBetweenProps {
  const CsSpaceBetweenProps({
    required this.size,
    this.direction = CsSpaceBetweenDirection.vertical,
    this.alignItems,
    this.children = const <Widget>[],
  });

  final CsSpaceBetweenSize size;
  final CsSpaceBetweenDirection direction;
  final CsSpaceBetweenAlignItems? alignItems;
  final List<Widget> children;
}
