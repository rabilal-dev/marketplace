import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';

enum UserRole { customer, provider, admin }

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final UserRole role;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    if (role == UserRole.admin) return const SizedBox.shrink();

    final List<BottomNavItem> items = role == UserRole.customer
        ? [
            BottomNavItem(icon: Icons.home_outlined, label: 'Home', path: '/home'),
            BottomNavItem(icon: Icons.grid_view_outlined, label: 'Categories', path: '/categories'),
            BottomNavItem(icon: Icons.calendar_today_outlined, label: 'Bookings', path: '/my-bookings'),
            BottomNavItem(icon: Icons.person_outline, label: 'Profile', path: '/profile'),
          ]
        : [
            BottomNavItem(icon: Icons.bar_chart_outlined, label: 'Stats', path: '/provider-dashboard'),
            BottomNavItem(icon: Icons.inventory_2_outlined, label: 'Catalog', path: '/provider-manage-services'),
            BottomNavItem(icon: Icons.person_outline, label: 'Account', path: '/provider-profile'),
          ];

    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isSelected = index == currentIndex;
          return InkWell(
            onTap: () {
              if (!isSelected) {
                context.go(item.path);
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item.icon,
                  color: isSelected ? AppColors.primary : AppColors.darkTextSecondary,
                  size: 24,
                ),
                const SizedBox(height: 4),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? AppColors.primary : AppColors.darkTextSecondary,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class BottomNavItem {
  final IconData icon;
  final String label;
  final String path;

  BottomNavItem({required this.icon, required this.label, required this.path});
}
