import 'package:flutter/material.dart';

class Responsive {
  static const double tabletBreakpoint = 720;
  static const double desktopBreakpoint = 1024;

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktopBreakpoint;
  }

  static EdgeInsets horizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 64, vertical: 24);
    }
    if (width >= tabletBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 40, vertical: 24);
    }
    return const EdgeInsets.symmetric(horizontal: 24, vertical: 20);
  }
}
