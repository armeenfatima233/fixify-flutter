import 'package:flutter/material.dart';

import '../routing.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, this.active = 'home'});

  final String active;

  static const _items = [
    _NavItem(id: 'home', icon: Icons.home_rounded, label: 'Home', route: AppRoutes.home),
    _NavItem(id: 'submit', icon: Icons.add_rounded, label: 'Report', route: AppRoutes.submitStep1),
    _NavItem(id: 'complaints', icon: Icons.assignment_rounded, label: 'My Issues', route: AppRoutes.myComplaints),
    _NavItem(id: 'profile', icon: Icons.person_rounded, label: 'Profile', route: AppRoutes.profile),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 8, 0, 4),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.gray5)),
      ),
      child: Row(
        children: _items.map((item) {
          final isActive = item.id == active;
          final isSubmit = item.id == 'submit';
          final iconColor = isSubmit ? Colors.white : (isActive ? AppColors.primary : AppColors.gray4);
          final labelColor = isSubmit || isActive ? AppColors.primary : AppColors.gray4;
          return Expanded(
            child: GestureDetector(
              onTap: isActive ? null : () => Navigator.of(context).pushReplacementNamed(item.route),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSubmit ? AppColors.primary : (isActive ? AppColors.primaryLight : Colors.transparent),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(item.icon, size: isSubmit ? 20 : 18, color: iconColor),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.label,
                    style: AppTextStyles.navLabel.copyWith(
                      color: labelColor,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({required this.id, required this.icon, required this.label, required this.route});

  final String id;
  final IconData icon;
  final String label;
  final String route;
}
