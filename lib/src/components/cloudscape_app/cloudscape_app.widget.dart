import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';
import '../../themes/tools.dart';

/// Root application widget configuring Cloudscape themes, density, and overrides.
class CloudscapeApp extends StatelessWidget {
  const CloudscapeApp({
    super.key,
    required this.title,
    this.theme,
    this.density = AppThemeDensity.comfortable,
    this.themeOverride,
    this.themeController,
    this.navigatorKey,
    this.home,
    this.routes = const <String, WidgetBuilder>{},
    this.initialRoute,
    this.onGenerateRoute,
    this.onGenerateInitialRoutes,
    this.onUnknownRoute,
    this.navigatorObservers = const <NavigatorObserver>[],
    this.builder,
    this.onGenerateTitle,
    this.color,
    this.locale,
    this.localizationsDelegates,
    this.localeListResolutionCallback,
    this.localeResolutionCallback,
    this.supportedLocales = const <Locale>[Locale('en', 'US')],
    this.debugShowMaterialGrid = false,
    this.showPerformanceOverlay = false,
    this.checkerboardRasterCacheImages = false,
    this.checkerboardOffscreenLayers = false,
    this.showSemanticsDebugger = false,
    this.debugShowCheckedModeBanner = true,
    this.shortcuts,
    this.actions,
  });

  final GlobalKey<NavigatorState>? navigatorKey;
  final AppThemeMode? theme;
  final AppThemeDensity density;
  final CsThemeOverride? themeOverride;
  final AppThemeController? themeController;
  final Widget? home;
  final Map<String, WidgetBuilder> routes;
  final String? initialRoute;
  final RouteFactory? onGenerateRoute;
  final InitialRouteListFactory? onGenerateInitialRoutes;
  final RouteFactory? onUnknownRoute;
  final List<NavigatorObserver> navigatorObservers;
  final TransitionBuilder? builder;
  final String title;
  final GenerateAppTitle? onGenerateTitle;
  final Color? color;
  final Locale? locale;
  final Iterable<LocalizationsDelegate<dynamic>>? localizationsDelegates;
  final LocaleListResolutionCallback? localeListResolutionCallback;
  final LocaleResolutionCallback? localeResolutionCallback;
  final Iterable<Locale> supportedLocales;
  final bool debugShowMaterialGrid;
  final bool showPerformanceOverlay;
  final bool checkerboardRasterCacheImages;
  final bool checkerboardOffscreenLayers;
  final bool showSemanticsDebugger;
  final bool debugShowCheckedModeBanner;
  final Map<LogicalKeySet, Intent>? shortcuts;
  final Map<Type, Action<Intent>>? actions;

  ThemeData _buildTheme(AppThemeMode mode, AppThemeDensity activeDensity) {
    final override = themeOverride;
    final tokens = override != null
        ? applyThemeOverride(mode, override, density: activeDensity)
        : AppTheme.tokensFor(mode, density: activeDensity);
    return AppTheme.buildThemeData(
      mode,
      density: activeDensity,
      overrideTokens: tokens,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (themeController != null) {
      return ListenableBuilder(
        listenable: themeController!,
        builder: (context, _) {
          final mode = themeController!.mode;
          final activeDensity = themeController!.density;
          return _buildMaterialApp(mode, activeDensity);
        },
      );
    }

    return _buildMaterialApp(theme, density);
  }

  Widget _buildMaterialApp(
    AppThemeMode? selectedTheme,
    AppThemeDensity activeDensity,
  ) {
    final lightMode = selectedTheme ?? AppThemeMode.light;
    final darkMode = selectedTheme != null && selectedTheme.isClassic
        ? AppThemeMode.classicDark
        : AppThemeMode.dark;

    return MaterialApp(
      theme: _buildTheme(lightMode, activeDensity),
      darkTheme: _buildTheme(darkMode, activeDensity),
      themeMode: selectedTheme == null
          ? ThemeMode.system
          : selectedTheme.isDark
          ? ThemeMode.dark
          : ThemeMode.light,
      home: home,
      routes: routes,
      navigatorKey: navigatorKey,
      initialRoute: initialRoute,
      onGenerateRoute: onGenerateRoute,
      onGenerateInitialRoutes: onGenerateInitialRoutes,
      onUnknownRoute: onUnknownRoute,
      navigatorObservers: navigatorObservers,
      builder: builder,
      title: title,
      onGenerateTitle: onGenerateTitle,
      color: color,
      locale: locale,
      localizationsDelegates: localizationsDelegates,
      localeListResolutionCallback: localeListResolutionCallback,
      localeResolutionCallback: localeResolutionCallback,
      supportedLocales: supportedLocales,
      debugShowMaterialGrid: debugShowMaterialGrid,
      showPerformanceOverlay: showPerformanceOverlay,
      checkerboardRasterCacheImages: checkerboardRasterCacheImages,
      checkerboardOffscreenLayers: checkerboardOffscreenLayers,
      showSemanticsDebugger: showSemanticsDebugger,
      debugShowCheckedModeBanner: debugShowCheckedModeBanner,
      shortcuts: shortcuts,
      actions: actions,
    );
  }
}
