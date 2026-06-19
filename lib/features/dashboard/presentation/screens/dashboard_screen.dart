import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_calculator/app/router/route_names.dart';
import 'package:smart_calculator/features/dashboard/presentation/widgets/dashboard_hero.dart';
import 'package:smart_calculator/features/dashboard/presentation/widgets/dashboard_layout.dart';
import 'package:smart_calculator/features/dashboard/presentation/widgets/modules_grid.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  DashboardLayout.pagePadding(width).left,
                  12,
                  DashboardLayout.pagePadding(width).right,
                  0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _DashboardActionButton(
                      icon: Icons.history_rounded,
                      tooltip: 'History',
                      onPressed: () => context.push(RoutePaths.history),
                    ),
                    const SizedBox(width: 4),
                    _DashboardActionButton(
                      icon: Icons.settings_outlined,
                      tooltip: 'Settings',
                      onPressed: () => context.push(RoutePaths.settings),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: DashboardLayout.maxContentWidth,
                  ),
                  child: Padding(
                    padding: DashboardLayout.pagePadding(width),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: const [
                        DashboardHero(),
                        SizedBox(height: DashboardLayout.sectionSpacing),
                        ModulesGrid(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardActionButton extends StatelessWidget {
  const _DashboardActionButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IconButton.filledTonal(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        backgroundColor: colorScheme.surfaceContainerHigh,
        foregroundColor: colorScheme.onSurface,
      ),
    );
  }
}
