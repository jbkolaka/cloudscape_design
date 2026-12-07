/// Component-level and context token overrides ported from
/// `style-dictionary/visual-refresh/contexts/`.
library;

import 'package:material_ui/material_ui.dart';

import 'app_theme_tokens.dart';

/// Named Cloudscape styling contexts.
enum CsThemeContext {
  alert,
  flashbar,
  flashbarWarning,
  header,
  headerAlert,
  topNavigation,
  compactTable,
  appLayoutToolbar,
}

/// Resolves context-scoped [AppThemeTokens] overrides for components like
/// Alert, Flashbar, TopNavigation, and Header.
abstract final class CsComponentTokens {
  static AppThemeTokens applyContext(
    AppThemeTokens base,
    CsThemeContext context,
  ) {
    switch (context) {
      case CsThemeContext.alert:
      case CsThemeContext.headerAlert:
        return base.copyWith();
      case CsThemeContext.flashbar:
        return base;
      case CsThemeContext.flashbarWarning:
        return base;
      case CsThemeContext.header:
      case CsThemeContext.topNavigation:
        return base;
      case CsThemeContext.compactTable:
        return base.copyWith(isCompact: true);
      case CsThemeContext.appLayoutToolbar:
        return base;
    }
  }
}

/// Inherited context wrapper applying a [CsThemeContext] to its subtree.
class CsThemeContextScope extends StatelessWidget {
  const CsThemeContextScope({
    super.key,
    required this.themeContext,
    required this.child,
  });

  final CsThemeContext themeContext;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final baseTokens = context.tokens;
    final scoped = CsComponentTokens.applyContext(baseTokens, themeContext);
    return Theme(
      data: Theme.of(context).copyWith(
        extensions: <ThemeExtension<dynamic>>[scoped],
      ),
      child: child,
    );
  }
}
