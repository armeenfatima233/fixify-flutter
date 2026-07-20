import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_top_bar.dart';

class DownloadHistoryScreen extends StatelessWidget {
  const DownloadHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Complaint History',
              onBackPressed: () => navigateBack(context, AppRoutes.profile),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Download Records',
                      style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w800, color: AppColors.gray1),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Export your complaint history with all details including dates, categories, '
                      'severity and final status.',
                      style: AppTextStyles.caption.copyWith(color: AppColors.gray3, height: 1.6),
                    ),
                    const SizedBox(height: 20),
                    const _SummaryGrid(),
                    const SizedBox(height: 20),
                    Text('SELECT FORMAT', style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray3)),
                    const SizedBox(height: 10),
                    const _FormatRow(),
                    const SizedBox(height: 20),
                    Text('DATE RANGE', style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray3)),
                    const SizedBox(height: 10),
                    const _DateRangeRow(),
                    const SizedBox(height: 20),
                    const AppButton(
                      label: 'Download History',
                      icon: Icons.file_download_rounded,
                      fullWidth: true,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primary, AppColors.purple],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const AppButton(label: 'Preview Before Download', outline: true, fullWidth: true),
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

class _SummaryStat {
  const _SummaryStat({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;
}

const _summaryStats = [
  _SummaryStat(label: 'Total', value: '8', color: AppColors.primary),
  _SummaryStat(label: 'Resolved', value: '5', color: AppColors.green),
  _SummaryStat(label: 'Active', value: '2', color: AppColors.amber),
  _SummaryStat(label: 'Avg. Rating', value: '4.2★', color: AppColors.amber),
];

class _SummaryGrid extends StatelessWidget {
  const _SummaryGrid();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _SummaryStatCard(stat: _summaryStats[0])),
            const SizedBox(width: 10),
            Expanded(child: _SummaryStatCard(stat: _summaryStats[1])),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _SummaryStatCard(stat: _summaryStats[2])),
            const SizedBox(width: 10),
            Expanded(child: _SummaryStatCard(stat: _summaryStats[3])),
          ],
        ),
      ],
    );
  }
}

class _SummaryStatCard extends StatelessWidget {
  const _SummaryStatCard({required this.stat});

  final _SummaryStat stat;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: stat.color.withValues(alpha: 0x12 / 0xFF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: stat.color.withValues(alpha: 0x22 / 0xFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(stat.value, style: AppTextStyles.headingMd.copyWith(fontWeight: FontWeight.w900, color: stat.color)),
          Text(stat.label, style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray3)),
        ],
      ),
    );
  }
}

class _FormatOption {
  const _FormatOption({required this.label, required this.icon, this.selected = false});

  final String label;
  final IconData icon;
  final bool selected;
}

const _formatOptions = [
  _FormatOption(label: 'PDF', icon: Icons.picture_as_pdf_rounded, selected: true),
  _FormatOption(label: 'CSV', icon: Icons.table_rows_rounded),
  _FormatOption(label: 'Excel', icon: Icons.grid_on_rounded),
];

class _FormatRow extends StatelessWidget {
  const _FormatRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < _formatOptions.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(child: _FormatCard(option: _formatOptions[i])),
        ],
      ],
    );
  }
}

class _FormatCard extends StatelessWidget {
  const _FormatCard({required this.option});

  final _FormatOption option;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: option.selected ? AppColors.primaryLight : AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: option.selected ? AppColors.primary : AppColors.gray5, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(option.icon, size: 22, color: option.selected ? AppColors.primary : AppColors.gray3),
          const SizedBox(height: 4),
          Text(
            option.label,
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              color: option.selected ? AppColors.primary : AppColors.gray3,
            ),
          ),
        ],
      ),
    );
  }
}

class _DateRangeRow extends StatelessWidget {
  const _DateRangeRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: _DateCard(label: 'From', value: 'Jan 01, 2026')),
        SizedBox(width: 10),
        Expanded(child: _DateCard(label: 'To', value: 'May 03, 2026')),
      ],
    );
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.navLabel.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray4)),
          const SizedBox(height: 4),
          Text(value, style: AppTextStyles.bodyXs.copyWith(fontWeight: FontWeight.w700, color: AppColors.gray1)),
        ],
      ),
    );
  }
}
