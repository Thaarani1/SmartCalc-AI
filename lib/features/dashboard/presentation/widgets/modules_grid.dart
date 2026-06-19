import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_calculator/features/dashboard/data/dashboard_modules.dart';
import 'package:smart_calculator/features/dashboard/presentation/widgets/dashboard_layout.dart';
import 'package:smart_calculator/features/dashboard/presentation/widgets/module_card.dart';

class ModulesGrid extends StatelessWidget {
  const ModulesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = DashboardLayout.gridColumnCount(width);
    final aspectRatio = DashboardLayout.gridChildAspectRatio(width, columns);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Explore Modules',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          'Select a tool to get started',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: aspectRatio,
          ),
          itemCount: dashboardModules.length,
          itemBuilder: (context, index) {
            final module = dashboardModules[index];
            return ModuleCard(
              module: module,
              animationDelay: Duration(milliseconds: 120 + (index * 70)),
              onTap: () => context.push(module.route),
            );
          },
        ),
      ],
    );
  }
}
