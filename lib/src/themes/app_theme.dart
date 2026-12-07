import 'package:material_ui/material_ui.dart';

import '../type/styles.dart';
import 'app_theme_tokens.dart';
export 'app_theme_tokens.dart';

/// Available theme modes matching Cloudscape's Visual Refresh & Classic themes.
enum AppThemeMode {
  light('Visual Refresh (Light)', Brightness.light, false),
  dark('Visual Refresh (Dark)', Brightness.dark, false),
  classicLight('Classic (Light)', Brightness.light, true),
  classicDark('Classic (Dark)', Brightness.dark, true);

  const AppThemeMode(this.displayName, this.brightness, this.isClassic);

  final String displayName;
  final Brightness brightness;
  final bool isClassic;

  bool get isDark => brightness == Brightness.dark;
  bool get isLight => brightness == Brightness.light;

  static AppThemeMode fromBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}

/// Cloudscape density mode.
enum AppThemeDensity { comfortable, compact }

/// Controller for reacting to and updating the current active Cloudscape theme and density.
class AppThemeController extends ValueNotifier<AppThemeMode> {
  AppThemeController([
    super.value = AppThemeMode.light,
    AppThemeDensity density = AppThemeDensity.comfortable,
  ]) : _density = density;

  AppThemeDensity _density;

  AppThemeDensity get density => _density;
  bool get isCompact => _density == AppThemeDensity.compact;

  void setThemeMode(AppThemeMode mode) {
    if (value != mode) {
      value = mode;
    }
  }

  void setDensity(AppThemeDensity density) {
    if (_density != density) {
      _density = density;
      notifyListeners();
    }
  }

  void toggleBrightness() {
    switch (value) {
      case AppThemeMode.light:
        value = AppThemeMode.dark;
      case AppThemeMode.dark:
        value = AppThemeMode.light;
      case AppThemeMode.classicLight:
        value = AppThemeMode.classicDark;
      case AppThemeMode.classicDark:
        value = AppThemeMode.classicLight;
    }
  }

  AppThemeMode get mode => value;
}

/// Builds Flutter [ThemeData] for the Cloudscape token sets.
class AppTheme {
  AppTheme._();

  static AppThemeTokens tokensFor(
    AppThemeMode mode, {
    AppThemeDensity density = AppThemeDensity.comfortable,
  }) {
    final compact = density == AppThemeDensity.compact;
    switch (mode) {
      case AppThemeMode.light:
        return AppThemeTokens.light(compact: compact);
      case AppThemeMode.dark:
        return AppThemeTokens.dark(compact: compact);
      case AppThemeMode.classicLight:
        return AppThemeTokens.classicLight(compact: compact);
      case AppThemeMode.classicDark:
        return AppThemeTokens.classicDark(compact: compact);
    }
  }

  static ThemeData buildThemeData(
    AppThemeMode mode, {
    AppThemeDensity density = AppThemeDensity.comfortable,
    AppThemeTokens? overrideTokens,
  }) {
    final tokens = overrideTokens ?? tokensFor(mode, density: density);
    return ThemeData(
      brightness: mode.brightness,
      scaffoldBackgroundColor: tokens.backgroundLayoutMain,
      colorScheme: ColorScheme(
        brightness: mode.brightness,
        primary: tokens.backgroundButtonPrimaryDefault,
        onPrimary: tokens.textButtonPrimaryDefault,
        secondary: tokens.textAccent,
        onSecondary: tokens.textInverted,
        error: tokens.textStatusError,
        onError: tokens.textInverted,
        surface: tokens.backgroundContainerContent,
        onSurface: tokens.textBodyDefault,
      ),
      textTheme: TextTheme(
        bodyMedium: CsTypography.bodyM.copyWith(color: tokens.textBodyDefault),
        bodySmall: CsTypography.bodyS.copyWith(color: tokens.textBodySecondary),
        titleLarge: CsTypography.headingL.copyWith(color: tokens.textHeadingDefault),
        titleMedium: CsTypography.headingM.copyWith(color: tokens.textHeadingDefault),
        titleSmall: CsTypography.headingS.copyWith(color: tokens.textHeadingDefault),
        headlineMedium: CsTypography.headingXl.copyWith(color: tokens.textHeadingDefault),
        displayLarge: CsTypography.displayXl.copyWith(color: tokens.textHeadingDefault),
        displayMedium: CsTypography.displayL.copyWith(color: tokens.textHeadingDefault),
      ),
      dividerColor: tokens.borderDividerDefault,
      extensions: <ThemeExtension<dynamic>>[tokens],
    );
  }
}
