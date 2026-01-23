import 'package:flutter/material.dart';

class ResponsiveUtils {
  static double getMaxWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth >= 1400) {
      return 1400; // XXL
    } else if (screenWidth >= 1200) {
      return 1200; // XL
    } else if (screenWidth >= 992) {
      return 992; // LG
    } else if (screenWidth >= 768) {
      return 768; // MD
    } else if (screenWidth >= 576) {
      return 576; // SM
    } else {
      return screenWidth; // XS
    }
  }

  static int getGridColumns(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth >= 1200) {
      return 4; // XL and above
    } else if (screenWidth >= 992) {
      return 3; // LG
    } else if (screenWidth >= 768) {
      return 2; // MD
    } else {
      return 1; // SM and XS
    }
  }
}
