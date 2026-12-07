/// Shared design-token helpers (component state + Cloudscape palette colors)
/// for Cloudscape Flutter widgets.
library;

import 'package:material_ui/material_ui.dart';

/// Interaction state for Cloudscape widgets.
enum CsWidgetState { enabled, hovered, focused, pressed, disabled }

/// Cloudscape color palette constants ported from `style-dictionary/core/palette-values.ts`.
abstract final class CsColors {
  static const Color transparent = Color(0x00000000);
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color awsSquidInk = Color(0xFF232F3E);

  // Grey scale
  static const Color grey50 = Color(0xFFFCFCFD);
  static const Color grey100 = Color(0xFFF9F9FA);
  static const Color grey150 = Color(0xFFF6F6F9);
  static const Color grey200 = Color(0xFFF3F3F7);
  static const Color grey250 = Color(0xFFEBEBF0);
  static const Color grey300 = Color(0xFFDEDEE3);
  static const Color grey350 = Color(0xFFC6C6CD);
  static const Color grey400 = Color(0xFFB4B4BB);
  static const Color grey450 = Color(0xFFA4A4AD);
  static const Color grey500 = Color(0xFF8C8C94);
  static const Color grey550 = Color(0xFF72747E);
  static const Color grey600 = Color(0xFF656871);
  static const Color grey650 = Color(0xFF424650);
  static const Color grey700 = Color(0xFF333843);
  static const Color grey750 = Color(0xFF232B37);
  static const Color grey800 = Color(0xFF1B232D);
  static const Color grey850 = Color(0xFF161D26);
  static const Color grey900 = Color(0xFF131920);
  static const Color grey950 = Color(0xFF0F141A);
  static const Color grey1000 = Color(0xFF06080A);

  // Neutral grey scale
  static const Color neutralGrey50 = Color(0xFFFCFCFC);
  static const Color neutralGrey100 = Color(0xFFF9F9F9);
  static const Color neutralGrey150 = Color(0xFFF8F8F7);
  static const Color neutralGrey200 = Color(0xFFF3F3F1);
  static const Color neutralGrey250 = Color(0xFFEEEDEB);
  static const Color neutralGrey300 = Color(0xFFE3E1DE);
  static const Color neutralGrey350 = Color(0xFFCBC9C3);
  static const Color neutralGrey400 = Color(0xFFBAB7B0);
  static const Color neutralGrey450 = Color(0xFFACA9A2);
  static const Color neutralGrey500 = Color(0xFF949088);
  static const Color neutralGrey550 = Color(0xFF868279);
  static const Color neutralGrey600 = Color(0xFF6F6B63);
  static const Color neutralGrey650 = Color(0xFF4C4942);
  static const Color neutralGrey700 = Color(0xFF3E3B35);
  static const Color neutralGrey750 = Color(0xFF2F2D28);
  static const Color neutralGrey800 = Color(0xFF262420);
  static const Color neutralGrey850 = Color(0xFF201E1B);
  static const Color neutralGrey900 = Color(0xFF1B1A17);
  static const Color neutralGrey950 = Color(0xFF161512);
  static const Color neutralGrey1000 = Color(0xFF100F0D);

  // Blue scale (Primary & Info)
  static const Color blue50 = Color(0xFFF0FBFF);
  static const Color blue100 = Color(0xFFD1F1FF);
  static const Color blue200 = Color(0xFFB8E7FF);
  static const Color blue300 = Color(0xFF75CFFF);
  static const Color blue400 = Color(0xFF42B4FF);
  static const Color blue500 = Color(0xFF0099FF);
  static const Color blue600 = Color(0xFF006CE0);
  static const Color blue700 = Color(0xFF004A9E);
  static const Color blue800 = Color(0xFF003B8F);
  static const Color blue900 = Color(0xFF002B66);
  static const Color blue950 = Color(0xFF00204D);
  static const Color blue1000 = Color(0xFF001129);

  // Green scale (Success)
  static const Color green50 = Color(0xFFEFFFF1);
  static const Color green100 = Color(0xFFD9FFD6);
  static const Color green200 = Color(0xFFAEFFA8);
  static const Color green300 = Color(0xFF62FF57);
  static const Color green400 = Color(0xFF00E500);
  static const Color green500 = Color(0xFF2BB534);
  static const Color green600 = Color(0xFF00802F);
  static const Color green700 = Color(0xFF007029);
  static const Color green800 = Color(0xFF005C26);
  static const Color green900 = Color(0xFF00471E);
  static const Color green950 = Color(0xFF003311);
  static const Color green1000 = Color(0xFF001401);

  // Red scale (Error)
  static const Color red50 = Color(0xFFFFF5F5);
  static const Color red100 = Color(0xFFFFE0E0);
  static const Color red200 = Color(0xFFFFC2C2);
  static const Color red300 = Color(0xFFFF9E9E);
  static const Color red400 = Color(0xFFFF7A7A);
  static const Color red500 = Color(0xFFFF3D3D);
  static const Color red600 = Color(0xFFDB0000);
  static const Color red700 = Color(0xFFC20000);
  static const Color red800 = Color(0xFF990000);
  static const Color red900 = Color(0xFF700000);
  static const Color red950 = Color(0xFF520000);
  static const Color red1000 = Color(0xFF1F0000);

  // Yellow scale (Warning)
  static const Color yellow50 = Color(0xFFFFFEF0);
  static const Color yellow100 = Color(0xFFFFFBBD);
  static const Color yellow200 = Color(0xFFFEF571);
  static const Color yellow300 = Color(0xFFFFED4D);
  static const Color yellow400 = Color(0xFFFFE347);
  static const Color yellow500 = Color(0xFFFBD332);
  static const Color yellow600 = Color(0xFFF2B100);
  static const Color yellow700 = Color(0xFFDB9200);
  static const Color yellow800 = Color(0xFF9E6900);
  static const Color yellow900 = Color(0xFF855900);
  static const Color yellow950 = Color(0xFF573A00);
  static const Color yellow1000 = Color(0xFF191100);

  // Accent scales
  static const Color purple50 = Color(0xFFFAF5FF);
  static const Color purple100 = Color(0xFFF2E5FF);
  static const Color purple300 = Color(0xFFD4A8FF);
  static const Color purple400 = Color(0xFFBF80FF);
  static const Color purple600 = Color(0xFF962EFF);
  static const Color purple700 = Color(0xFF7300E5);
  static const Color purple800 = Color(0xFF5900B2);
  static const Color purple950 = Color(0xFF300061);

  static const Color orange50 = Color(0xFFFFF7F5);
  static const Color orange100 = Color(0xFFFFE0D6);
  static const Color orange300 = Color(0xFFFF997A);
  static const Color orange400 = Color(0xFFFF6A3D);
  static const Color orange700 = Color(0xFFA82700);
  static const Color orange800 = Color(0xFF8A2000);
  static const Color orange950 = Color(0xFF471100);

  static const Color teal50 = Color(0xFFEBFFFE);
  static const Color teal100 = Color(0xFFCCFFFC);
  static const Color teal300 = Color(0xFF00F5E4);
  static const Color teal400 = Color(0xFF00D6C8);
  static const Color teal600 = Color(0xFF008077);
  static const Color teal700 = Color(0xFF00665F);
  static const Color teal800 = Color(0xFF00524C);
  static const Color teal950 = Color(0xFF003330);

  static const Color indigo50 = Color(0xFFF5F7FF);
  static const Color indigo100 = Color(0xFFDBE4FF);
  static const Color indigo400 = Color(0xFF7598FF);
  static const Color indigo600 = Color(0xFF295EFF);
  static const Color indigo950 = Color(0xFF001475);

  static const Color amber50 = Color(0xFFFFF7E6);
  static const Color amber100 = Color(0xFFFFE8BD);
  static const Color amber300 = Color(0xFFFFBB45);
  static const Color amber400 = Color(0xFFFF9900);
  static const Color amber500 = Color(0xFFFA6F00);
  static const Color amber700 = Color(0xFF9E3700);
  static const Color amber800 = Color(0xFF7A2B00);
  static const Color amber950 = Color(0xFF471500);

  static const Color lime50 = Color(0xFFF7FFEB);
  static const Color lime100 = Color(0xFFEBFFCC);
  static const Color lime300 = Color(0xFFACFF2E);
  static const Color lime400 = Color(0xFF7AE500);
  static const Color lime700 = Color(0xFF007000);
  static const Color lime800 = Color(0xFF005700);
  static const Color lime950 = Color(0xFF002E00);

  static const Color cyan50 = Color(0xFFF0FEFF);
  static const Color cyan100 = Color(0xFFD1FBFF);
  static const Color cyan400 = Color(0xFF00D2E5);
  static const Color cyan700 = Color(0xFF00627A);
  static const Color cyan800 = Color(0xFF004761);
  static const Color cyan950 = Color(0xFF00293D);

  static const Color pink50 = Color(0xFFFFF5FA);
  static const Color pink100 = Color(0xFFFFE0F0);
  static const Color pink300 = Color(0xFFFF99CC);
  static const Color pink400 = Color(0xFFFF66B2);
  static const Color pink700 = Color(0xFFBB005D);
  static const Color pink800 = Color(0xFF8F0047);
  static const Color pink950 = Color(0xFF4D0020);

  // Cloudscape chart categorical palette (light mode)
  static const List<Color> chartCategoricalLight = [
    Color(0xFF688AE8),
    Color(0xFFC33D69),
    Color(0xFF2EA597),
    Color(0xFF8456CE),
    Color(0xFFE07941),
    Color(0xFF3759CE),
    Color(0xFF962249),
    Color(0xFF096F64),
    Color(0xFF6237A7),
    Color(0xFFA84401),
    Color(0xFF273EA5),
    Color(0xFF780D35),
    Color(0xFF03524A),
    Color(0xFF4A238B),
    Color(0xFF7E3103),
  ];

  // Cloudscape chart categorical palette (dark mode)
  static const List<Color> chartCategoricalDark = [
    Color(0xFF486DE8),
    Color(0xFFE07F9D),
    Color(0xFF018977),
    Color(0xFFB088F5),
    Color(0xFFC55305),
    Color(0xFF8EA9FF),
    Color(0xFFFFB0C8),
    Color(0xFF40BFA9),
    Color(0xFFD6BAFF),
    Color(0xFFF89256),
    Color(0xFFC3D1FF),
    Color(0xFFFFDFE8),
    Color(0xFF94E0D0),
    Color(0xFFEFE2FF),
    Color(0xFFFFC6A4),
  ];

  // GenAI gradient colors
  static const List<Color> genAiGradient = [
    Color(0xFFB8E7FF),
    Color(0xFF0099FF),
    Color(0xFF5C7FFF),
    Color(0xFF8575FF),
    Color(0xFF962EFF),
  ];
}

/// Cloudscape font family helpers.
abstract final class CsFonts {
  static const String base = 'Open Sans';
  static const List<String> baseFallback = [
    'Open Sans',
    'Helvetica Neue',
    'Roboto',
    'Arial',
    'sans-serif',
  ];
  static const String monospace = 'Monaco';
  static const List<String> monospaceFallback = [
    'Monaco',
    'Menlo',
    'Consolas',
    'Courier Prime',
    'Courier',
    'monospace',
  ];
}
