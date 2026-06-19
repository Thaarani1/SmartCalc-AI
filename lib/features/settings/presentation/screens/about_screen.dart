import 'package:flutter/material.dart';
import 'package:smart_calculator/core/widgets/app_scaffold.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: 'About',
      body: Center(
        child: Text('SmartCalc AI v1.0.0'),
      ),
    );
  }
}
