import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_calculator/app/router/route_names.dart';
import 'package:smart_calculator/features/currency_converter/presentation/screens/currency_converter_screen.dart';
import 'package:smart_calculator/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:smart_calculator/features/engineering_toolkit/presentation/screens/engineering_toolkit_screen.dart';
import 'package:smart_calculator/features/formula_library/presentation/screens/formula_library_screen.dart';
import 'package:smart_calculator/features/history/presentation/screens/history_screen.dart';
import 'package:smart_calculator/features/scientific_calculator/presentation/screens/scientific_calculator_screen.dart';
import 'package:smart_calculator/features/settings/presentation/screens/about_screen.dart';
import 'package:smart_calculator/features/settings/presentation/screens/appearance_settings_screen.dart';
import 'package:smart_calculator/features/settings/presentation/screens/calculator_settings_screen.dart';
import 'package:smart_calculator/features/settings/presentation/screens/settings_screen.dart';
import 'package:smart_calculator/features/standard_calculator/presentation/screens/standard_calculator_screen.dart';
import 'package:smart_calculator/features/student_toolkit/presentation/screens/student_toolkit_screen.dart';
import 'package:smart_calculator/features/unit_converter/presentation/screens/unit_converter_screen.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: RoutePaths.dashboard,
    routes: [
      GoRoute(
        path: RoutePaths.dashboard,
        name: RouteNames.dashboard,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: RoutePaths.standardCalculator,
        name: RouteNames.standardCalculator,
        builder: (context, state) => const StandardCalculatorScreen(),
      ),
      GoRoute(
        path: RoutePaths.scientificCalculator,
        name: RouteNames.scientificCalculator,
        builder: (context, state) => const ScientificCalculatorScreen(),
      ),
      GoRoute(
        path: RoutePaths.unitConverter,
        name: RouteNames.unitConverter,
        builder: (context, state) => const UnitConverterScreen(),
      ),
      GoRoute(
        path: RoutePaths.currencyConverter,
        name: RouteNames.currencyConverter,
        builder: (context, state) => const CurrencyConverterScreen(),
      ),
      GoRoute(
        path: RoutePaths.studentToolkit,
        name: RouteNames.studentToolkit,
        builder: (context, state) => const StudentToolkitScreen(),
      ),
      GoRoute(
        path: RoutePaths.engineeringToolkit,
        name: RouteNames.engineeringToolkit,
        builder: (context, state) => const EngineeringToolkitScreen(),
      ),
      GoRoute(
        path: RoutePaths.formulaLibrary,
        name: RouteNames.formulaLibrary,
        builder: (context, state) => const FormulaLibraryScreen(),
      ),
      GoRoute(
        path: RoutePaths.history,
        name: RouteNames.history,
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: RoutePaths.settings,
        name: RouteNames.settings,
        builder: (context, state) => const SettingsScreen(),
        routes: [
          GoRoute(
            path: 'appearance',
            name: RouteNames.appearanceSettings,
            builder: (context, state) => const AppearanceSettingsScreen(),
          ),
          GoRoute(
            path: 'calculator',
            name: RouteNames.calculatorSettings,
            builder: (context, state) => const CalculatorSettingsScreen(),
          ),
          GoRoute(
            path: 'about',
            name: RouteNames.about,
            builder: (context, state) => const AboutScreen(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page not found')),
      body: Center(
        child: Text('No route defined for: ${state.uri}'),
      ),
    ),
  );
}
