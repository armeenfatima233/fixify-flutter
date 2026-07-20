import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../widgets/section_label.dart';
import '../widgets/step_progress.dart';

class SubmitStep3Screen extends StatelessWidget {
  const SubmitStep3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Review & Submit',
              onBackPressed: () => navigateBack(context, AppRoutes.submitStep2),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionLabel('STEP 3 OF 3 — CONFIRM DETAILS'),
                  const SizedBox(height: 8),
                  const StepProgress(currentStep: 3, totalSteps: 3),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const _ReviewCard(),
                    const SizedBox(height: 16),
                    const _AiNoteBanner(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Back',
                      outline: true,
                      color: AppColors.gray3,
                      fullWidth: true,
                      onPressed: () => navigateBack(context, AppRoutes.submitStep2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: AppButton(
                      label: 'Submit Complaint',
                      fullWidth: true,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primary, AppColors.purple],
                      ),
                      onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                        AppRoutes.submitSuccess,
                        (route) => route.settings.name == AppRoutes.home,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const AppBottomNav(active: 'submit'),
          ],
        ),
      ),
    );
  }
}

class _ReviewRow {
  const _ReviewRow({required this.label, required this.value, this.icon, this.iconColor = AppColors.gray2});

  final String label;
  final String value;
  final IconData? icon;
  final Color iconColor;
}

const _reviewRows = [
  _ReviewRow(label: 'Category', value: 'Water Supply', icon: Icons.water_drop_rounded),
  _ReviewRow(label: 'Severity (AI)', value: 'High', icon: Icons.circle, iconColor: AppColors.red),
  _ReviewRow(label: 'Description', value: 'No water supply since morning in Block A…'),
  _ReviewRow(label: 'Photo', value: '1 photo attached', icon: Icons.photo_camera_rounded),
  _ReviewRow(label: 'Location', value: 'Block A, Gate 2 Area · GPS ✓', icon: Icons.location_on_rounded),
  _ReviewRow(label: 'Resident', value: 'Armeen Fatima · A-12', icon: Icons.person_rounded),
];

class _ReviewCard extends StatelessWidget {
  const _ReviewCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gray5),
      ),
      child: Column(
        children: [
          for (var i = 0; i < _reviewRows.length; i++)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: i < _reviewRows.length - 1 ? Border(bottom: BorderSide(color: AppColors.gray5)) : null,
              ),
              child: _ReviewRowTile(row: _reviewRows[i]),
            ),
        ],
      ),
    );
  }
}

class _ReviewRowTile extends StatelessWidget {
  const _ReviewRowTile({required this.row});

  final _ReviewRow row;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 20,
          child: Icon(row.icon ?? Icons.arrow_right_rounded, size: 15, color: row.iconColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                row.label.toUpperCase(),
                style: AppTextStyles.navLabel.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray4),
              ),
              const SizedBox(height: 2),
              Text(row.value, style: AppTextStyles.bodyXs.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray1)),
            ],
          ),
        ),
      ],
    );
  }
}

class _AiNoteBanner extends StatelessWidget {
  const _AiNoteBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0x22 / 0xFF)),
      ),
      child: Text(
        '◉ AI will classify and route this complaint automatically. '
        "You'll receive push notifications on every status update.",
        style: AppTextStyles.caption.copyWith(color: AppColors.primary, height: 1.6),
      ),
    );
  }
}
