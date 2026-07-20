import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_tag.dart';
import '../../../core/widgets/app_top_bar.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  int _rating = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Rate Resolution',
              onBackPressed: () => navigateBack(context, AppRoutes.myComplaints),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How satisfied are you?',
                      style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w800, color: AppColors.gray1),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Share your experience after your complaint was resolved',
                      style: AppTextStyles.caption.copyWith(color: AppColors.gray3),
                    ),
                    const SizedBox(height: 20),
                    const _ComplaintRefCard(),
                    const SizedBox(height: 24),
                    _StarRatingSection(rating: _rating, onRate: (rating) => setState(() => _rating = rating)),
                    const SizedBox(height: 24),
                    const _UppercaseLabel('ADD COMMENT (OPTIONAL)'),
                    const SizedBox(height: 8),
                    const _CommentBox(),
                    const SizedBox(height: 16),
                    const _UppercaseLabel('QUICK TAGS'),
                    const SizedBox(height: 10),
                    const _QuickTagsRow(),
                    const SizedBox(height: 24),
                    AppButton(
                      label: 'Submit Feedback',
                      fullWidth: true,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primary, AppColors.purple],
                      ),
                      onPressed: () => Navigator.of(context).pushReplacementNamed(AppRoutes.myComplaints),
                    ),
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

class _UppercaseLabel extends StatelessWidget {
  const _UppercaseLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.5, color: AppColors.gray3),
    );
  }
}

class _ComplaintRefCard extends StatelessWidget {
  const _ComplaintRefCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.greenBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.green.withValues(alpha: 0x33 / 0xFF)),
      ),
      child: Row(
        children: [
          const Icon(Icons.bolt_rounded, size: 20, color: AppColors.green),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Electricity Complaint',
                  style: AppTextStyles.bodyXs.copyWith(fontWeight: FontWeight.w700, color: AppColors.gray1),
                ),
                Text('#C-1033 · Resolved 1 day ago', style: AppTextStyles.metaText.copyWith(color: AppColors.gray3)),
              ],
            ),
          ),
          const AppTag(label: 'Resolved ✓', color: AppColors.green, background: AppColors.greenBg),
        ],
      ),
    );
  }
}

const _ratingLabels = ['Poor', 'Fair', 'Average', 'Good', 'Excellent'];

class _StarRatingSection extends StatelessWidget {
  const _StarRatingSection({required this.rating, required this.onRate});

  final int rating;
  final ValueChanged<int> onRate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const _UppercaseLabel('Tap a star to rate'),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 1; i <= 5; i++) ...[
                if (i > 1) const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => onRate(i),
                  child: Icon(
                    Icons.star_rounded,
                    size: 44,
                    color: i <= rating ? AppColors.amber : AppColors.gray5,
                    shadows: i <= rating
                        ? [Shadow(color: AppColors.amber.withValues(alpha: 0x66 / 0xFF), blurRadius: 6)]
                        : null,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${_ratingLabels[rating - 1]} · $rating Star${rating == 1 ? '' : 's'}',
            style: AppTextStyles.topBarTitle.copyWith(fontWeight: FontWeight.w800, color: AppColors.amber),
          ),
        ],
      ),
    );
  }
}

class _CommentBox extends StatelessWidget {
  const _CommentBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 90),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0x55 / 0xFF), width: 1.5),
      ),
      child: Text(
        'Good response but took a day longer than expected.',
        style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray2, height: 1.6),
      ),
    );
  }
}

class _QuickTag {
  const _QuickTag(this.label, this.selected);

  final String label;
  final bool selected;
}

const _quickTags = [
  _QuickTag('Fast Response', true),
  _QuickTag('Team was polite', true),
  _QuickTag('Fully resolved', false),
  _QuickTag('Issue recurred', false),
  _QuickTag('Would recommend', false),
];

class _QuickTagsRow extends StatelessWidget {
  const _QuickTagsRow();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [for (final tag in _quickTags) _QuickTagChip(tag: tag)],
    );
  }
}

class _QuickTagChip extends StatelessWidget {
  const _QuickTagChip({required this.tag});

  final _QuickTag tag;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: tag.selected ? AppColors.primary : AppColors.gray6,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tag.selected ? AppColors.primary : AppColors.gray5),
      ),
      child: Text(
        tag.label,
        style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: tag.selected ? Colors.white : AppColors.gray3),
      ),
    );
  }
}
