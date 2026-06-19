import 'package:flutter/material.dart';
import 'package:smart_calculator/app/router/route_names.dart';
import 'package:smart_calculator/features/dashboard/domain/entities/dashboard_module.dart';

const dashboardModules = <DashboardModule>[
  DashboardModule(
    title: 'Standard Calculator',
    description: 'Basic arithmetic operations',
    icon: Icons.calculate_rounded,
    route: RoutePaths.standardCalculator,
    accentColor: Color(0xFF1E88E5),
  ),
  DashboardModule(
    title: 'Scientific Calculator',
    description: 'Advanced mathematical functions',
    icon: Icons.functions_rounded,
    route: RoutePaths.scientificCalculator,
    accentColor: Color(0xFF7E57C2),
  ),
  DashboardModule(
    title: 'Unit Converter',
    description: 'Convert length, weight, temperature and more',
    icon: Icons.swap_horiz_rounded,
    route: RoutePaths.unitConverter,
    accentColor: Color(0xFF00897B),
  ),
  DashboardModule(
    title: 'Currency Converter',
    description: 'Convert between world currencies',
    icon: Icons.currency_exchange_rounded,
    route: RoutePaths.currencyConverter,
    accentColor: Color(0xFF43A047),
  ),
  DashboardModule(
    title: 'Student Toolkit',
    description: 'CGPA, Attendance and Academic Tools',
    icon: Icons.school_rounded,
    route: RoutePaths.studentToolkit,
    accentColor: Color(0xFFFB8C00),
  ),
  DashboardModule(
    title: 'Engineering Toolkit',
    description: 'Binary, Hex and Engineering Utilities',
    icon: Icons.precision_manufacturing_rounded,
    route: RoutePaths.engineeringToolkit,
    accentColor: Color(0xFF5E35B1),
  ),
  DashboardModule(
    title: 'Formula Library',
    description: 'Quick access to formulas',
    icon: Icons.menu_book_rounded,
    route: RoutePaths.formulaLibrary,
    accentColor: Color(0xFFE53935),
  ),
  DashboardModule(
    title: 'History',
    description: 'View previous calculations',
    icon: Icons.history_rounded,
    route: RoutePaths.history,
    accentColor: Color(0xFF546E7A),
  ),
  DashboardModule(
    title: 'Settings',
    description: 'Personalize the application',
    icon: Icons.tune_rounded,
    route: RoutePaths.settings,
    accentColor: Color(0xFF6D4C41),
  ),
];
