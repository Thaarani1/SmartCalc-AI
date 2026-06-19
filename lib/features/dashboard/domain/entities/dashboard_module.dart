import 'package:flutter/material.dart';

class DashboardModule {
  const DashboardModule({
    required this.title,
    required this.description,
    required this.icon,
    required this.route,
    required this.accentColor,
  });

  final String title;
  final String description;
  final IconData icon;
  final String route;
  final Color accentColor;
}
