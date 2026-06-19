import 'package:flutter/material.dart';

abstract final class DashboardLayout {
  static const double maxContentWidth = 1280;
  static const double horizontalPadding = 24;
  static const double sectionSpacing = 32;

  static int gridColumnCount(double width) {
    if (width >= 1100) return 3;
    if (width >= 640) return 2;
    return 1;
  }

  static double gridChildAspectRatio(double width, int columns) {
    if (columns == 1) return 2.8;
    if (columns == 2) return 1.55;
    return 1.45;
  }

  static EdgeInsets pagePadding(double width) {
    final horizontal = width >= 640 ? horizontalPadding : 16.0;
    return EdgeInsets.fromLTRB(horizontal, 0, horizontal, 32);
  }
}
