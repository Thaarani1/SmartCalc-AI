import 'package:flutter/material.dart';
import 'package:smart_calculator/core/widgets/app_scaffold.dart';

class AppearanceSettingsScreen extends StatelessWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: 'Appearance',
      body: Center(
        child: Text('Appearance Settings — coming soon'),
      ),
    );
  }
}
