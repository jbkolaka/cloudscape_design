import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'text_content.props.dart';
import 'text_content.styles.dart';

/// Cloudscape formatted text container providing consistent body typography.
class CsTextContent extends StatelessWidget {
  const CsTextContent({
    super.key,
    required this.child,
  });

  factory CsTextContent.fromProps(CsTextContentProps props, {Key? key}) =>
      CsTextContent(key: key, child: props.child);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return DefaultTextStyle(
      style: CsTextContentStyles.bodyStyle(tokens),
      child: child,
    );
  }
}
