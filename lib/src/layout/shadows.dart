/// Cloudscape shadow tokens ported from `style-dictionary/visual-refresh/shadows.ts`.
library;

import 'package:flutter/widgets.dart';

/// Elevation shadow sets for Cloudscape Visual Refresh light & dark themes.
abstract final class CsShadows {
  static List<BoxShadow> container({required bool isDark}) => isDark
      ? const [
          BoxShadow(
            color: Color(0x99000716),
            offset: Offset(0, 1),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ]
      : const [
          BoxShadow(
            color: Color(0xFFE9EBED),
            offset: Offset(0, 0),
            blurRadius: 1,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Color(0x1F000716),
            offset: Offset(0, 1),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ];

  static List<BoxShadow> containerActive({required bool isDark}) => isDark
      ? const [
          BoxShadow(
            color: Color(0xFF192534),
            offset: Offset(0, 1),
            blurRadius: 1,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Color(0xFF00040C),
            offset: Offset(0, 6),
            blurRadius: 36,
          ),
        ]
      : const [
          BoxShadow(
            color: Color(0xFFE9EBED),
            offset: Offset(0, 1),
            blurRadius: 1,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Color(0x1A000716),
            offset: Offset(0, 6),
            blurRadius: 36,
          ),
        ];

  static List<BoxShadow> dropdown({required bool isDark}) => isDark
      ? const [
          BoxShadow(
            color: Color(0xFF00040C),
            offset: Offset(0, 4),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ]
      : const [
          BoxShadow(
            color: Color(0x1A000716),
            offset: Offset(0, 4),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ];

  static List<BoxShadow> modal({required bool isDark}) => dropdown(isDark: isDark);
  static List<BoxShadow> popover({required bool isDark}) => dropdown(isDark: isDark);

  static List<BoxShadow> panel({required bool isDark}) => [
    BoxShadow(
      color: isDark ? const Color(0xFF414D5C) : const Color(0xFFB6BEC9),
      offset: Offset.zero,
      blurRadius: 0,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> panelToggle({required bool isDark}) => [
    BoxShadow(
      color: isDark ? const Color(0xFF000716) : const Color(0x1F000716),
      offset: const Offset(0, 6),
      blurRadius: 12,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> flashSticky({required bool isDark}) => [
    BoxShadow(
      color: isDark ? const Color(0x80000716) : const Color(0x1A000716),
      offset: const Offset(0, 4),
      blurRadius: 8,
    ),
  ];

  static List<BoxShadow> sticky({required bool isDark}) => [
    BoxShadow(
      color: isDark ? const Color(0x80000716) : const Color(0x1A000716),
      offset: const Offset(0, 4),
      blurRadius: 8,
      spreadRadius: 1,
    ),
  ];
}
