import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';
import 'header.props.dart';
import 'header.styles.dart';

/// Cloudscape section/page/container header with counter, info link, description, and actions.
class CsHeader extends StatelessWidget {
  const CsHeader({
    super.key,
    this.title,
    this.titleWidget,
    this.variant = CsHeaderVariant.h2,
    this.description,
    this.descriptionWidget,
    this.actions,
    this.counter,
    this.info,
    this.secondaryContent,
  });

  factory CsHeader.fromProps(CsHeaderProps props, {Key? key}) => CsHeader(
    key: key,
    title: props.title,
    variant: props.variant,
    description: props.description,
    actions: props.actions,
    counter: props.counter,
    info: props.info,
    secondaryContent: props.secondaryContent,
  );

  final String? title;
  final Widget? titleWidget;
  final CsHeaderVariant variant;
  final String? description;
  final Widget? descriptionWidget;
  final Widget? actions;
  final String? counter;
  final Widget? info;
  final Widget? secondaryContent;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    final headingRow = Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: spaceXs,
      runSpacing: spaceXxs,
      children: [
        if (titleWidget != null)
          DefaultTextStyle(
            style: CsHeaderStyles.titleStyle(tokens, variant),
            child: titleWidget!,
          )
        else if (title != null)
          Semantics(
            header: true,
            child: Text(
              title!,
              style: CsHeaderStyles.titleStyle(tokens, variant),
            ),
          ),
        if (counter != null)
          Text(
            counter!,
            style: CsHeaderStyles.counterStyle(tokens, variant),
          ),
        ?info,
        ?secondaryContent,
      ],
    );

    final desc = descriptionWidget ??
        (description != null
            ? Text(description!, style: CsHeaderStyles.descriptionStyle(tokens))
            : null);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              headingRow,
              if (desc != null) ...[
                const SizedBox(height: spaceXxxs),
                desc,
              ],
            ],
          ),
        ),
        if (actions != null) ...[
          const SizedBox(width: spaceM),
          actions!,
        ],
      ],
    );
  }
}
