import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class TimelineStep {
  const TimelineStep({required this.status, required this.time, required this.done, this.note});

  final String status;
  final String time;
  final bool done;
  final String? note;
}

class TimelineRow extends StatelessWidget {
  const TimelineRow({super.key, required this.step, required this.isLast});

  final TimelineStep step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 4 : 14),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: step.done ? AppColors.primary : AppColors.gray5,
                    shape: BoxShape.circle,
                    border: Border.all(color: step.done ? AppColors.primary : AppColors.gray5, width: 2),
                  ),
                  child: step.done
                      ? const DecoratedBox(
                          decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: SizedBox(width: 8, height: 8),
                        )
                      : null,
                ),
                if (!isLast) ...[
                  const SizedBox(height: 2),
                  Expanded(
                    child: Container(
                      width: 2,
                      color: step.done ? AppColors.primary.withValues(alpha: 0x44 / 0xFF) : AppColors.gray5,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step.status,
                      style: AppTextStyles.bodyXs.copyWith(
                        fontWeight: FontWeight.w700,
                        color: step.done ? AppColors.gray1 : AppColors.gray4,
                      ),
                    ),
                    Text(step.time, style: AppTextStyles.navLabel.copyWith(color: AppColors.gray4)),
                    if (step.note != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          step.note!,
                          style: AppTextStyles.navLabel.copyWith(fontWeight: FontWeight.w600, color: AppColors.teal),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
