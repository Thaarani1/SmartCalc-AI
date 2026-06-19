import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_calculator/app/router/route_names.dart';
import 'package:smart_calculator/core/widgets/app_scaffold.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Settings',
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.palette_outlined),
            title: const Text('Appearance'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(RoutePaths.appearanceSettings),
          ),
          ListTile(
            leading: const Icon(Icons.calculate_outlined),
            title: const Text('Calculator'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(RoutePaths.calculatorSettings),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(RoutePaths.about),
          ),
        ],
      ),
    );
  }
}
