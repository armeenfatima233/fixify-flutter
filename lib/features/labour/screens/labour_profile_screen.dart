import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';
import '../widgets/labour_button.dart';

const double _maxContentWidth = 480;

const double _avatarSize = 88;
const double _avatarIconSize = 44;
const double _bannerPaddingV = 40;

const double _pillRadius = 20;

const double _cardRadius = 16;
const double _cardPadding = 16;
const double _cardSpacing = 16;
const double _cardBorderWidth = 1.5;

const double _progressBarHeight = 8;
const double _progressBarRadius = 4;

/// The single place a future developer wires this screen to real worker data.
const String _workerName = 'Ahmed Khan';
const String _workerSkill = 'Plumber';
const String _workerPhone = '+92 300 1234567';
const int _completedTasks = 3;
const int _totalTasks = 5;

class LabourProfileScreen extends StatelessWidget {
  const LabourProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LabourColors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: _bannerPaddingV),
                    color: LabourColors.primaryTeal,
                    child: Column(
                      children: [
                        Container(
                          width: _avatarSize,
                          height: _avatarSize,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: LabourColors.white.withValues(alpha: 0.2),
                            border: Border.all(color: LabourColors.white.withValues(alpha: 0.5), width: 2),
                          ),
                          child: Icon(Icons.person, size: _avatarIconSize, color: LabourColors.white),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Worker's profile photo",
                          style: LabourTextStyles.label.copyWith(color: LabourColors.white.withValues(alpha: 0.8)),
                        ),
                        const SizedBox(height: 16),
                        Text(_workerName, style: LabourTextStyles.heading.copyWith(color: LabourColors.white)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: LabourColors.tealLight,
                            borderRadius: BorderRadius.circular(_pillRadius),
                          ),
                          child: Text(
                            _workerSkill,
                            style: LabourTextStyles.label.copyWith(
                              color: LabourColors.primaryTeal,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(_cardPadding),
                          decoration: BoxDecoration(
                            color: LabourColors.white,
                            borderRadius: BorderRadius.circular(_cardRadius),
                            border: Border.all(color: LabourColors.border, width: _cardBorderWidth),
                          ),
                          child: Text(
                            _workerPhone,
                            style: LabourTextStyles.subheading.copyWith(
                              fontWeight: FontWeight.bold,
                              color: LabourColors.textDark,
                            ),
                          ),
                        ),
                        const SizedBox(height: _cardSpacing),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(_cardPadding),
                          decoration: BoxDecoration(
                            color: LabourColors.tealLight,
                            borderRadius: BorderRadius.circular(_cardRadius),
                            border: Border.all(color: LabourColors.border, width: _cardBorderWidth),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '$_completedTasks of $_totalTasks completed',
                                style: LabourTextStyles.subheading.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: LabourColors.textDark,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const _CompletionProgressBar(completed: _completedTasks, total: _totalTasks),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        LabourButton(
                          label: 'Log Out',
                          fullWidth: true,
                          outline: true,
                          color: LabourColors.dangerRed,
                          onPressed: () =>
                              Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.roleSelect, (route) => false),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Generic completed/total progress bar. Kept private to this file until a
/// second labour screen (e.g. a stats or history view) needs it too.
class _CompletionProgressBar extends StatelessWidget {
  const _CompletionProgressBar({required this.completed, required this.total});

  final int completed;
  final int total;

  @override
  Widget build(BuildContext context) {
    final fraction = total <= 0 ? 0.0 : (completed / total).clamp(0.0, 1.0);
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: _progressBarHeight,
          decoration: BoxDecoration(
            color: LabourColors.tealPale,
            borderRadius: BorderRadius.circular(_progressBarRadius),
          ),
        ),
        FractionallySizedBox(
          widthFactor: fraction,
          child: Container(
            height: _progressBarHeight,
            decoration: BoxDecoration(
              color: LabourColors.primaryTeal,
              borderRadius: BorderRadius.circular(_progressBarRadius),
            ),
          ),
        ),
      ],
    );
  }
}
