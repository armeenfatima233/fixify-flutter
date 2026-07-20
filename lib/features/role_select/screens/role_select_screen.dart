import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _RoleSelectLogoMark(),
              const SizedBox(height: 20),
              Text(
                'Welcome to Fixify',
                textAlign: TextAlign.center,
                style: AppTextStyles.headingXl.copyWith(color: AppColors.gray1),
              ),
              const SizedBox(height: 8),
              Text(
                "Please select how you'd like to continue",
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySm.copyWith(color: AppColors.gray3),
              ),
              const SizedBox(height: 36),
              _RoleCard(
                icon: Icons.home_rounded,
                title: "I'm a Resident",
                subtitle: 'Report issues, track complaints, and stay updated',
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.onboarding),
              ),
              const SizedBox(height: 16),
              _RoleCard(
                icon: Icons.build_rounded,
                title: "I'm a Worker",
                subtitle: 'View assigned tasks and update job status',
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.labourLogin),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleSelectLogoMark extends StatelessWidget {
  const _RoleSelectLogoMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.purple],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.27), blurRadius: 24, offset: const Offset(0, 8)),
        ],
      ),
      child: const Icon(Icons.apartment_rounded, size: 40, color: Colors.white),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        highlightColor: AppColors.primaryLight,
        splashColor: AppColors.primaryLight,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.gray5, width: 1.5),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(16)),
                child: Icon(icon, size: 24, color: AppColors.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.ctaTitle.copyWith(color: AppColors.gray1)),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray3, height: 1.4),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded, size: 22, color: AppColors.gray4),
            ],
          ),
        ),
      ),
    );
  }
}
