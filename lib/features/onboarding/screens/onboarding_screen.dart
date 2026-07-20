import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.primaryLight, AppColors.backgroundTint],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 220,
                      height: 220,
                      margin: const EdgeInsets.only(bottom: 32),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(48),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.35),
                            blurRadius: 64,
                            offset: const Offset(0, 24),
                          ),
                        ],
                      ),
                      child: const Text('🏘️', style: AppTextStyles.heroIcon),
                    ),
                    Text(
                      'Report Community Issues Instantly',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headingLg.copyWith(color: AppColors.gray1),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Submit complaints with photos and GPS location. AI classifies and routes them automatically.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodySm.copyWith(color: AppColors.gray3),
                    ),
                    const SizedBox(height: 28),
                    const _PaginationDots(count: 3, activeIndex: 0),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              child: Column(
                children: [
                  AppButton(
                    label: 'Get Started',
                    fullWidth: true,
                    onPressed: () => Navigator.of(context).pushNamed(AppRoutes.signUp),
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    label: 'Sign In to Existing Account',
                    fullWidth: true,
                    outline: true,
                    onPressed: () => Navigator.of(context).pushNamed(AppRoutes.login),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaginationDots extends StatelessWidget {
  const _PaginationDots({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final isActive = i == activeIndex;
        return Container(
          margin: EdgeInsets.only(right: i == count - 1 ? 0 : 8),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : AppColors.gray5,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
