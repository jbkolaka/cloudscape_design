/// Cloudscape theming-core Dart port (`theming-core/src/shared/theme/`):
/// theme definitions, merging, token resolution, validation, and seed-based
/// palette generation.
library;

import 'package:flutter/widgets.dart';

import 'app_theme.dart';
import 'themes.dart' as theme_maps;

/// Seed-based color overrides matching Cloudscape's `ReferenceTokens` API.
class CsColorReferenceOverride {
  const CsColorReferenceOverride({
    this.primary,
    this.neutral,
    this.error,
    this.success,
    this.warning,
    this.info,
  });

  final Color? primary;
  final Color? neutral;
  final Color? error;
  final Color? success;
  final Color? warning;
  final Color? info;
}

/// Theme override definition matching Cloudscape's `applyTheme` / `Theme` API.
class CsThemeOverride {
  const CsThemeOverride({
    this.tokens = const {},
    this.darkTokens = const {},
    this.referenceColors,
  });

  final Map<String, String> tokens;
  final Map<String, String> darkTokens;
  final CsColorReferenceOverride? referenceColors;
}

/// Generates a 12-step tonal palette (50..1000) from a seed [Color].
Map<int, Color> generatePaletteFromSeed(Color seed) {
  final hsl = HSLColor.fromColor(seed);
  const lightnessMap = <int, double>{
    50: 0.96,
    100: 0.91,
    200: 0.85,
    300: 0.74,
    400: 0.62,
    500: 0.50,
    600: 0.43,
    700: 0.34,
    800: 0.25,
    900: 0.18,
    950: 0.13,
    1000: 0.08,
  };
  return {
    for (final entry in lightnessMap.entries)
      entry.key: hsl.withLightness(entry.value).toColor(),
  };
}

String _colorToHex(Color color) {
  final argb = color.toARGB32();
  final rgb = (argb & 0x00FFFFFF).toRadixString(16).padLeft(6, '0');
  return '#$rgb';
}

/// Resolves a [CsThemeOverride] against a base [AppThemeMode] into [AppThemeTokens].
AppThemeTokens applyThemeOverride(
  AppThemeMode mode,
  CsThemeOverride override, {
  AppThemeDensity density = AppThemeDensity.comfortable,
}) {
  final baseMap = Map<String, String>.from(switch (mode) {
    AppThemeMode.light => theme_maps.visualRefreshLight,
    AppThemeMode.dark => theme_maps.visualRefreshDark,
    AppThemeMode.classicLight => theme_maps.classicLight,
    AppThemeMode.classicDark => theme_maps.classicDark,
  });

  final ref = override.referenceColors;
  if (ref != null) {
    if (ref.primary case final primary?) {
      final palette = generatePaletteFromSeed(primary);
      final p600 = _colorToHex(palette[600]!);
      final p400 = _colorToHex(palette[400]!);
      final p300 = _colorToHex(palette[300]!);
      final p900 = _colorToHex(palette[900]!);
      final p50 = _colorToHex(palette[50]!);
      final p100 = _colorToHex(palette[100]!);
      final p1000 = _colorToHex(palette[1000]!);
      if (mode.isDark) {
        baseMap['colorBackgroundButtonPrimaryDefault'] = p400;
        baseMap['colorBorderButtonPrimaryDefault'] = p400;
        baseMap['colorBackgroundButtonPrimaryHover'] = p300;
        baseMap['colorBorderButtonPrimaryHover'] = p300;
        baseMap['colorBackgroundControlChecked'] = p400;
        baseMap['colorBorderControlChecked'] = p400;
        baseMap['colorTextAccent'] = p400;
        baseMap['colorTextLinkDefault'] = p400;
        baseMap['colorTextLinkHover'] = p300;
        baseMap['colorBorderItemFocused'] = p400;
        baseMap['colorBorderInputFocused'] = p400;
        baseMap['colorBackgroundItemSelected'] = p1000;
        baseMap['colorBorderItemSelected'] = p400;
      } else {
        baseMap['colorBackgroundButtonPrimaryDefault'] = p600;
        baseMap['colorBorderButtonPrimaryDefault'] = p600;
        baseMap['colorBackgroundButtonPrimaryHover'] = p900;
        baseMap['colorBorderButtonPrimaryHover'] = p900;
        baseMap['colorBackgroundControlChecked'] = p600;
        baseMap['colorBorderControlChecked'] = p600;
        baseMap['colorTextAccent'] = p600;
        baseMap['colorTextLinkDefault'] = p600;
        baseMap['colorTextLinkHover'] = p900;
        baseMap['colorBorderItemFocused'] = p600;
        baseMap['colorBorderInputFocused'] = p600;
        baseMap['colorBackgroundItemSelected'] = p50;
        baseMap['colorBackgroundButtonNormalHover'] = p50;
        baseMap['colorBackgroundButtonNormalActive'] = p100;
        baseMap['colorBorderItemSelected'] = p600;
      }
    }
    if (ref.error case final err?) {
      final palette = generatePaletteFromSeed(err);
      final c = _colorToHex(mode.isDark ? palette[400]! : palette[600]!);
      baseMap['colorTextStatusError'] = c;
      baseMap['colorBorderStatusError'] = c;
    }
    if (ref.success case final suc?) {
      final palette = generatePaletteFromSeed(suc);
      final c = _colorToHex(mode.isDark ? palette[500]! : palette[600]!);
      baseMap['colorTextStatusSuccess'] = c;
      baseMap['colorBorderStatusSuccess'] = c;
    }
    if (ref.info case final info?) {
      final palette = generatePaletteFromSeed(info);
      final c = _colorToHex(mode.isDark ? palette[400]! : palette[600]!);
      baseMap['colorTextStatusInfo'] = c;
      baseMap['colorBorderStatusInfo'] = c;
    }
  }

  baseMap.addAll(override.tokens);
  if (mode.isDark) {
    baseMap.addAll(override.darkTokens);
  }

  return AppThemeTokens.fromMap(
    '${mode.displayName} (Custom)',
    mode.isDark,
    baseMap,
    isClassic: mode.isClassic,
    isCompact: density == AppThemeDensity.compact,
  );
}

/// Validates that all values in a token map are parseable colors.
List<String> validateTokenMap(Map<String, String> tokens) {
  final errors = <String>[];
  for (final entry in tokens.entries) {
    try {
      AppThemeTokens.parseColor(entry.value);
    } catch (_) {
      errors.add('Invalid color token "${entry.key}": ${entry.value}');
    }
  }
  return errors;
}
