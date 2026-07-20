import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';

class SubmitSuccessScreen extends StatelessWidget {
  const SubmitSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _SuccessIcon(),
              const SizedBox(height: 20),
              Text(
                'Complaint Submitted!',
                textAlign: TextAlign.center,
                style: AppTextStyles.statValue.copyWith(color: AppColors.gray1),
              ),
              const SizedBox(height: 8),
              Text(
                'Your issue has been received and the AI is analyzing it now.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray3, height: 1.6),
              ),
              const SizedBox(height: 20),
              const _AiResultCard(),
              const SizedBox(height: 24),
              Text.rich(
                TextSpan(
                  style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray3),
                  children: [
                    const TextSpan(text: 'Complaint ID: '),
                    TextSpan(
                      text: '#C-1045',
                      style: AppTextStyles.bodyXs.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              AppButton(
                label: 'View My Complaints',
                fullWidth: true,
                onPressed: () => Navigator.of(context).pushReplacementNamed(AppRoutes.myComplaints),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuccessIcon extends StatelessWidget {
  const _SuccessIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.green, AppColors.teal],
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(color: AppColors.green.withValues(alpha: 0x44 / 0xFF), blurRadius: 40, offset: const Offset(0, 16)),
        ],
      ),
      child: const Icon(Icons.check_rounded, size: 48, color: Colors.white),
    );
  }
}

class _ClassificationResult {
  const _ClassificationResult({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;
}

const _results = [
  _ClassificationResult(label: 'Category', value: 'Water Supply', color: AppColors.teal),
  _ClassificationResult(label: 'Severity', value: 'High', color: AppColors.amber),
  _ClassificationResult(label: 'AI Confidence', value: '94%', color: AppColors.green),
  _ClassificationResult(label: 'Routed To', value: 'Plumbing Dept', color: AppColors.primary),
];

class _AiResultCard extends StatelessWidget {
  const _AiResultCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gray5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '◉ AI CLASSIFICATION RESULT',
            style: AppTextStyles.metaText.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          const _ResultGrid(),
        ],
      ),
    );
  }
}

class _ResultGrid extends StatelessWidget {
  const _ResultGrid();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _ResultTile(result: _results[0])),
            const SizedBox(width: 10),
            Expanded(child: _ResultTile(result: _results[1])),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _ResultTile(result: _results[2])),
            const SizedBox(width: 10),
            Expanded(child: _ResultTile(result: _results[3])),
          ],
        ),
      ],
    );
  }
}

class _ResultTile extends StatelessWidget {
  const _ResultTile({required this.result});

  final _ClassificationResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: result.color.withValues(alpha: 0x12 / 0xFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: result.color.withValues(alpha: 0x22 / 0xFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(result.label.toUpperCase(), style: AppTextStyles.tileLabel.copyWith(color: AppColors.gray4)),
          const SizedBox(height: 3),
          Text(result.value, style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w800, color: result.color)),
        ],
      ),
    );
  }
}
