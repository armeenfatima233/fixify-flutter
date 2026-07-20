import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_tag.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../widgets/timeline_row.dart';

class ComplaintDetailScreen extends StatelessWidget {
  const ComplaintDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Complaint Detail',
              onBackPressed: () => navigateBack(context, AppRoutes.myComplaints),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 14),
                    const _HeroCard(),
                    const SizedBox(height: 14),
                    const _AiAnalysisCard(),
                    const SizedBox(height: 14),
                    const _GpsPreviewCard(),
                    const SizedBox(height: 14),
                    Text(
                      'Status Timeline',
                      style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w700, color: AppColors.gray1),
                    ),
                    const SizedBox(height: 12),
                    for (var i = 0; i < _timelineSteps.length; i++)
                      TimelineRow(step: _timelineSteps[i], isLast: i == _timelineSteps.length - 1),
                    const SizedBox(height: 4),
                    AppButton(
                      label: 'Get Status Update',
                      fullWidth: true,
                      onPressed: () => Navigator.of(context).pushNamed(AppRoutes.feedback),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            const AppBottomNav(active: 'complaints'),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.teal.withValues(alpha: 0x15 / 0xFF), AppColors.primary.withValues(alpha: 0x15 / 0xFF)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.teal.withValues(alpha: 0x33 / 0xFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.water_drop_rounded, size: 32, color: AppColors.teal),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Water Supply', style: AppTextStyles.detailTitle.copyWith(color: AppColors.gray1)),
                    Text('#C-1042 · Block A · 2h ago', style: AppTextStyles.metaText.copyWith(color: AppColors.gray4)),
                  ],
                ),
              ),
              const AppTag(label: 'In Progress', color: AppColors.teal, background: AppColors.tealBg),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'No water supply since morning in Block A, Unit A-12. Taps completely dry. '
            'Already contacted the plumber but no response.',
            style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray2, height: 1.6),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            height: 80,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AppColors.gray5, borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.photo_camera_rounded, size: 16, color: AppColors.gray4),
                const SizedBox(width: 6),
                Text('1 photo attached — tap to view', style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AiAnalysisResult {
  const _AiAnalysisResult({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;
}

const _aiResults = [
  _AiAnalysisResult(label: 'Category', value: 'Water Supply', color: AppColors.teal),
  _AiAnalysisResult(label: 'Severity', value: 'High', color: AppColors.amber),
  _AiAnalysisResult(label: 'Confidence', value: '94%', color: AppColors.green),
  _AiAnalysisResult(label: 'Assigned To', value: 'Plumbing Team', color: AppColors.primary),
];

class _AiAnalysisCard extends StatelessWidget {
  const _AiAnalysisCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0x22 / 0xFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('◉ AI ANALYSIS', style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w800, color: AppColors.primary)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _AiAnalysisTile(result: _aiResults[0])),
              const SizedBox(width: 8),
              Expanded(child: _AiAnalysisTile(result: _aiResults[1])),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: _AiAnalysisTile(result: _aiResults[2])),
              const SizedBox(width: 8),
              Expanded(child: _AiAnalysisTile(result: _aiResults[3])),
            ],
          ),
        ],
      ),
    );
  }
}

class _AiAnalysisTile extends StatelessWidget {
  const _AiAnalysisTile({required this.result});

  final _AiAnalysisResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(result.label.toUpperCase(), style: AppTextStyles.tileLabel.copyWith(color: AppColors.gray4)),
          const SizedBox(height: 2),
          Text(result.value, style: AppTextStyles.bodyXs.copyWith(fontWeight: FontWeight.w800, color: result.color)),
        ],
      ),
    );
  }
}

class _GpsPreviewCard extends StatelessWidget {
  const _GpsPreviewCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gray5),
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 80,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.greenTintLight, AppColors.greenTintDark],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(child: CustomPaint(painter: _MapGridPainter())),
                Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(color: AppColors.primary.withValues(alpha: 0x44 / 0xFF), blurRadius: 12, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: const Icon(Icons.location_on_rounded, size: 12, color: Colors.white),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            color: AppColors.greenBg,
            child: Text(
              'Block A, Gate 2 · 31.5204°N, 74.3587°E',
              style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: AppColors.green),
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
      ..color = Colors.black.withValues(alpha: 0.06)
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

const _timelineSteps = [
  TimelineStep(status: 'Submitted', time: 'Oct 18 · 9:30 AM', done: true),
  TimelineStep(status: 'AI Classified', time: 'Oct 18 · 9:31 AM', done: true, note: 'Water Supply · High · 94%'),
  TimelineStep(status: 'Assigned to Plumbing', time: 'Oct 18 · 10:00 AM', done: true),
  TimelineStep(status: 'In Progress', time: 'Oct 18 · 11:30 AM', done: true),
  TimelineStep(status: 'Resolved', time: 'Awaiting…', done: false),
];
