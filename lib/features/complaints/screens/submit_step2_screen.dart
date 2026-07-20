import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../widgets/section_label.dart';
import '../widgets/step_progress.dart';

class SubmitStep2Screen extends StatelessWidget {
  const SubmitStep2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Add Details',
              onBackPressed: () => navigateBack(context, AppRoutes.submitStep1),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionLabel('STEP 2 OF 3 — PHOTO & DESCRIPTION'),
                  const SizedBox(height: 8),
                  const StepProgress(currentStep: 2, totalSteps: 3),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionLabel('ATTACH PHOTO (OPTIONAL)'),
                    const SizedBox(height: 8),
                    const _PhotoUploadCard(),
                    const SizedBox(height: 16),
                    const SectionLabel('DESCRIPTION'),
                    const SizedBox(height: 8),
                    const _DescriptionBox(),
                    const SizedBox(height: 16),
                    const SectionLabel('GPS LOCATION (AUTO-DETECTED)'),
                    const SizedBox(height: 8),
                    const _GpsCard(),
                    const SizedBox(height: 14),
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
                      onPressed: () => navigateBack(context, AppRoutes.submitStep1),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: AppButton(
                      label: 'Continue →',
                      fullWidth: true,
                      onPressed: () => Navigator.of(context).pushNamed(AppRoutes.submitStep3),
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

class _PhotoUploadCard extends StatelessWidget {
  const _PhotoUploadCard();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _DashedBorderPainter(color: AppColors.primary.withValues(alpha: 0x66 / 0xFF), radius: 18),
      child: Container(
        height: 160,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primaryLight, AppColors.purpleLight],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0x22 / 0xFF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.photo_camera_rounded, size: 24, color: AppColors.primary),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap to add a photo',
              style: AppTextStyles.bodyXs.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
            ),
            const SizedBox(height: 8),
            Text(
              'Camera or Gallery · AI will analyze damage',
              style: AppTextStyles.metaText.copyWith(color: AppColors.gray4),
            ),
            const SizedBox(height: 12),
            const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _PillButton(icon: Icons.camera_alt_rounded, label: 'Camera'),
                SizedBox(width: 8),
                _PillButton(icon: Icons.image_rounded, label: 'Gallery'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    const dashWidth = 6.0;
    const dashSpace = 4.0;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        canvas.drawPath(metric.extractPath(distance, next.clamp(0, metric.length)), paint);
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

class _PillButton extends StatelessWidget {
  const _PillButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.white),
          const SizedBox(width: 4),
          Text(label, style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: Colors.white)),
        ],
      ),
    );
  }
}

class _DescriptionBox extends StatelessWidget {
  const _DescriptionBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 100),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0x66 / 0xFF), width: 1.5),
      ),
      child: Text(
        'No water supply since morning in Block A. Taps are completely dry…',
        style: AppTextStyles.bodySm.copyWith(color: AppColors.gray2),
      ),
    );
  }
}

class _GpsCard extends StatelessWidget {
  const _GpsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.green.withValues(alpha: 0x66 / 0xFF), width: 1.5),
      ),
      child: Column(
        children: [
          Container(
            height: 100,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.greenTintLight, AppColors.greenTintDark],
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(child: CustomPaint(painter: _MapGridPainter())),
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(color: AppColors.primary.withValues(alpha: 0x66 / 0xFF), blurRadius: 12, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: const Icon(Icons.location_on_rounded, size: 14, color: Colors.white),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            color: AppColors.greenBg,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Block A — Gate 2 Area',
                      style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.green),
                    ),
                    Text(
                      '31.5204° N, 74.3587° E',
                      style: AppTextStyles.navLabel.copyWith(color: AppColors.green.withValues(alpha: 0.8)),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(color: AppColors.green, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 4),
                    Text('GPS Verified', style: AppTextStyles.navLabel.copyWith(fontWeight: FontWeight.w700, color: AppColors.green)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withValues(alpha: 0.05)
      ..strokeWidth = 1;
    for (final p in [0.2, 0.4, 0.6, 0.8]) {
      final y = size.height * p;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
      final x = size.width * p;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _MapGridPainter oldDelegate) => false;
}
