import 'package:flutter/material.dart';

class ResponsiveHelper {
  // Screen breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  // Check device type
  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < mobileBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= mobileBreakpoint && MediaQuery.of(context).size.width < tabletBreakpoint;

  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= tabletBreakpoint;

  // Screen dimensions
  static double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;

  static double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;

  // Responsive padding
  static EdgeInsets responsivePadding(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.all(16);
    } else if (isTablet(context)) {
      return const EdgeInsets.all(24);
    } else {
      return const EdgeInsets.all(32);
    }
  }

  // Responsive margin
  static EdgeInsets responsiveMargin(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.all(8);
    } else if (isTablet(context)) {
      return const EdgeInsets.all(12);
    } else {
      return const EdgeInsets.all(16);
    }
  }

  // Responsive font sizes
  static double titleFontSize(BuildContext context) {
    if (isMobile(context)) return 18;
    if (isTablet(context)) return 22;
    return 26;
  }

  static double headingFontSize(BuildContext context) {
    if (isMobile(context)) return 24;
    if (isTablet(context)) return 28;
    return 32;
  }

  static double bodyFontSize(BuildContext context) {
    if (isMobile(context)) return 14;
    if (isTablet(context)) return 16;
    return 18;
  }

  static double smallFontSize(BuildContext context) {
    if (isMobile(context)) return 12;
    if (isTablet(context)) return 14;
    return 16;
  }

  // Responsive card width for grid layouts
  static double cardWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (isMobile(context)) {
      return screenWidth - 32; // Full width minus padding
    } else if (isTablet(context)) {
      return (screenWidth - 48) / 2; // Two columns with margins
    } else {
      return (screenWidth - 64) / 3; // Three columns with margins
    }
  }

  // Responsive grid columns
  static int gridColumns(BuildContext context) {
    if (isMobile(context)) return 1;
    if (isTablet(context)) return 2;
    return 3;
  }

  // Safe area padding
  static EdgeInsets safeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  // Responsive container constraints
  static BoxConstraints responsiveConstraints(BuildContext context) {
    final width = screenWidth(context);
    if (isDesktop(context)) {
      return BoxConstraints(
        maxWidth: width * 0.8, // 80% of screen width on desktop
        minWidth: 600,
      );
    }
    return BoxConstraints(maxWidth: width);
  }

  // Responsive icon size
  static double iconSize(BuildContext context) {
    if (isMobile(context)) return 20;
    if (isTablet(context)) return 24;
    return 28;
  }

  // Responsive button height
  static double buttonHeight(BuildContext context) {
    if (isMobile(context)) return 48;
    if (isTablet(context)) return 52;
    return 56;
  }

  // Responsive spacing
  static double spacing(BuildContext context) {
    if (isMobile(context)) return 16;
    if (isTablet(context)) return 20;
    return 24;
  }

  // Orientation helpers
  static bool isPortrait(BuildContext context) => MediaQuery.of(context).orientation == Orientation.portrait;

  static bool isLandscape(BuildContext context) => MediaQuery.of(context).orientation == Orientation.landscape;

  // Responsive chart size
  static double chartSize(BuildContext context) {
    if (isMobile(context)) return 120;
    if (isTablet(context)) return 150;
    return 180;
  }

  // Responsive app bar height
  static double appBarHeight(BuildContext context) {
    if (isMobile(context)) return 56;
    if (isTablet(context)) return 64;
    return 72;
  }
}

// Extension for easier usage
extension ResponsiveExtension on BuildContext {
  bool get isMobile => ResponsiveHelper.isMobile(this);
  bool get isResponsiveTablet => ResponsiveHelper.isTablet(this);
  bool get isDesktop => ResponsiveHelper.isDesktop(this);

  double get screenWidth => ResponsiveHelper.screenWidth(this);
  double get screenHeight => ResponsiveHelper.screenHeight(this);

  EdgeInsets get responsivePadding => ResponsiveHelper.responsivePadding(this);
  EdgeInsets get responsiveMargin => ResponsiveHelper.responsiveMargin(this);

  double get titleFontSize => ResponsiveHelper.titleFontSize(this);
  double get headingFontSize => ResponsiveHelper.headingFontSize(this);
  double get bodyFontSize => ResponsiveHelper.bodyFontSize(this);
  double get smallFontSize => ResponsiveHelper.smallFontSize(this);

  double get iconSize => ResponsiveHelper.iconSize(this);
  double get spacing => ResponsiveHelper.spacing(this);
}
