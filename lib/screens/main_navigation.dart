import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_provider.dart';
import '../theme/app_theme.dart';
import 'culinary_screen.dart';
import 'destinations_screen.dart';
import 'home_screen.dart';
import 'map_screen.dart';
import 'profile_screen.dart';
import 'quiz_screen.dart';

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  static const List<Widget> _screens = [
    HomeScreen(),
    DestinationsScreen(),
    CulinaryScreen(),
    MapScreen(),
    ProfileScreen(),
    QuizScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: provider.currentNavIndex,
        children: _screens,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.96),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.black.withOpacity(0.04),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 26,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Row(
            children: [
              _NavItem(
                index: 0,
                currentIndex: provider.currentNavIndex,
                icon: Icons.home_rounded,
                inactiveIcon: Icons.home_outlined,
                label: 'Home',
                onTap: provider.setNavIndex,
              ),
              _NavItem(
                index: 1,
                currentIndex: provider.currentNavIndex,
                icon: Icons.terrain_rounded,
                inactiveIcon: Icons.explore_outlined,
                label: 'Wisata',
                onTap: provider.setNavIndex,
              ),
              _NavItem(
                index: 2,
                currentIndex: provider.currentNavIndex,
                icon: Icons.restaurant_rounded,
                inactiveIcon: Icons.restaurant_outlined,
                label: 'Kuliner',
                onTap: provider.setNavIndex,
              ),
              _NavItem(
                index: 3,
                currentIndex: provider.currentNavIndex,
                icon: Icons.map_rounded,
                inactiveIcon: Icons.map_outlined,
                label: 'Peta',
                onTap: provider.setNavIndex,
              ),
              _NavItem(
                index: 4,
                currentIndex: provider.currentNavIndex,
                icon: Icons.person_rounded,
                inactiveIcon: Icons.person_outline_rounded,
                label: 'Profil',
                onTap: provider.setNavIndex,
              ),
              _NavItem(
                index: 5,
                currentIndex: provider.currentNavIndex,
                icon: Icons.quiz_rounded,
                inactiveIcon: Icons.quiz_outlined,
                label: 'Kuis',
                onTap: provider.setNavIndex,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final IconData icon;
  final IconData inactiveIcon;
  final String label;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.inactiveIcon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == currentIndex;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 3,
          ),
          decoration: BoxDecoration(
            color: isActive
                ? AppTheme.primaryGreen.withOpacity(0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: isActive ? 32 : 29,
                height: isActive ? 32 : 29,
                decoration: BoxDecoration(
                  color: isActive ? AppTheme.primaryGreen : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isActive ? icon : inactiveIcon,
                  size: isActive ? 17 : 19,
                  color: isActive ? Colors.white : AppTheme.textLight,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 220),
                style: TextStyle(
                  color: isActive ? AppTheme.primaryGreen : AppTheme.textLight,
                  fontSize: 9.5,
                  fontWeight: isActive ? FontWeight.w900 : FontWeight.w700,
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
