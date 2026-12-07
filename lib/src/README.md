# Internal library structure

`lib/src/` contains implementation details. Public APIs are exposed through the
barrels in `lib/` (`cloudscape_design.dart`, `components.dart`, `theme.dart`,
and `tokens.dart`).

## Modules

- `components/` — Flutter Cloudscape components, grouped by component
  (`<component>.props.dart`, `<component>.styles.dart`, `<component>.widget.dart`, `index.dart`).
- `themes/` — Cloudscape Visual Refresh & Classic theme data, `AppThemeTokens`,
  and runtime theming utilities (`theming-core` port).
- `styles/` — Consolidated style APIs and design token re-exports.
- `grid/`, `layout/`, `motion/`, and `type/` — Design-system foundations.
- `shared/` — Shared helpers, palette constants, and inherited providers.
