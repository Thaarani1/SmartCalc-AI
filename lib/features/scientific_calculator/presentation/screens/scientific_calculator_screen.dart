import 'package:flutter/material.dart';
import 'package:smart_calculator/core/widgets/app_scaffold.dart';

class ScientificCalculatorScreen extends StatelessWidget {
  const ScientificCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: 'Scientific Calculator',
      body: Center(
        child: Text('Scientific Calculator — coming soon'),
      ),
    );
  }
}
