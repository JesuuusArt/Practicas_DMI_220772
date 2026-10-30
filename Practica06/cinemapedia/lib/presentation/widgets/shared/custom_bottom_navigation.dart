import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigation extends ConsumerWidget {
  final int currentIndex;

  const CustomBottomNavigation({
    super.key,
    required this.currentIndex,
  });

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/home/0');
        break;
      case 1:
        context.go('/home/1');
        break;
      case 2:
        context.go('/home/2');
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.slateSurface,
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex.clamp(0, 2),
        onDestinationSelected: (value) => _onItemTapped(context, value),
        backgroundColor: AppTheme.slateSurface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppTheme.crimsonAccent.withValues(alpha: 0.22),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined, color: AppTheme.textSecondary),
            selectedIcon: const Icon(Icons.home_rounded, color: AppTheme.crimsonAccent),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_fire_department_outlined, color: AppTheme.textSecondary),
            selectedIcon: const Icon(Icons.local_fire_department_rounded, color: AppTheme.crimsonAccent),
            label: l10n.navPopular,
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_outline_rounded, color: AppTheme.textSecondary),
            selectedIcon: const Icon(Icons.favorite_rounded, color: AppTheme.crimsonAccent),
            label: l10n.navFavorites,
          ),
        ],
      ),
    );
  }
}
