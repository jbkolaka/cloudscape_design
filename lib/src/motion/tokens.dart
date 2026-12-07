/// Cloudscape motion tokens ported from `style-dictionary/visual-refresh/motion.ts`.
library;

import 'package:flutter/animation.dart';

// Durations
const Duration motionDurationExtraFast = Duration(milliseconds: 45);
const Duration motionDurationFast = Duration(milliseconds: 90);
const Duration motionDurationModerate = Duration(milliseconds: 135);
const Duration motionDurationSlow = Duration(milliseconds: 180);
const Duration motionDurationExtraSlow = Duration(milliseconds: 270);
const Duration motionDurationRefreshOnlyAmbient = Duration(milliseconds: 2000);
const Duration motionDurationRefreshOnlyFast = Duration(milliseconds: 115);
const Duration motionDurationRefreshOnlyMedium = Duration(milliseconds: 165);
const Duration motionDurationRefreshOnlySlow = Duration(milliseconds: 250);
const Duration motionDurationAvatarGenAiGradient = Duration(milliseconds: 3600);
const Duration motionDurationAvatarLoadingDots = Duration(milliseconds: 1200);
const Duration motionDurationRotate180 = motionDurationModerate;
const Duration motionDurationRotate90 = motionDurationModerate;
const Duration motionDurationShowPaced = motionDurationSlow;
const Duration motionDurationShowQuick = motionDurationModerate;
const Duration motionDurationTransitionQuick = motionDurationFast;
const Duration motionDurationTransitionShowPaced = motionDurationSlow;
const Duration motionDurationTransitionShowQuick = motionDurationFast;
const Duration motionDurationResponsive = motionDurationRefreshOnlyFast;
const Duration motionDurationExpressive = motionDurationRefreshOnlyMedium;
const Duration motionDurationComplex = motionDurationRefreshOnlySlow;
const Duration motionDurationTooltipEnter = motionDurationRefreshOnlyFast;
const Duration motionDurationExpandableContentEnter = motionDurationShowPaced;

// Easings
const Curve motionEasingEaseOutQuart = Cubic(0.165, 0.84, 0.44, 1.0);
const Curve motionEasingRefreshOnlyA = Cubic(0.0, 0.0, 0.0, 1.0);
const Curve motionEasingRefreshOnlyB = Cubic(1.0, 0.0, 0.83, 1.0);
const Curve motionEasingRefreshOnlyC = Cubic(0.84, 0.0, 0.16, 1.0);
const Curve motionEasingRefreshOnlyD = Cubic(0.33, 0.0, 0.67, 1.0);
const Curve motionEasingAvatarGenAiGradient = Cubic(0.7, 0.0, 0.3, 1.0);
const Curve motionEasingRotate180 = motionEasingEaseOutQuart;
const Curve motionEasingRotate90 = motionEasingEaseOutQuart;
const Curve motionEasingShowPaced = Curves.easeOut;
const Curve motionEasingShowQuick = Curves.easeOut;
const Curve motionEasingTransitionQuick = Curves.linear;
const Curve motionEasingTransitionShowPaced = Curves.easeOut;
const Curve motionEasingTransitionShowQuick = Curves.linear;
const Curve motionEasingResponsive = motionEasingRefreshOnlyA;
const Curve motionEasingSticky = motionEasingRefreshOnlyB;
const Curve motionEasingExpressive = motionEasingRefreshOnlyC;
const Curve motionEasingTooltipEnter = motionEasingRefreshOnlyA;
const Curve motionEasingExpandableContentEnter = motionEasingShowPaced;
