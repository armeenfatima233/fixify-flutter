import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_tag.dart';
import '../../../core/widgets/app_top_bar.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Search Complaints',
              onBackPressed: () => navigateBack(context, AppRoutes.myComplaints),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SearchBar(),
                  SizedBox(height: 10),
                  _CategoryFilterRow(),
                  SizedBox(height: 10),
                  _ResultCountLabel(),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                itemCount: _results.length,
                itemBuilder: (context, index) => _ResultCard(result: _results[index]),
              ),
            ),
            const AppBottomNav(active: 'complaints'),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          Text('water', style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w600, color: AppColors.primary)),
        ],
      ),
    );
  }
}

const _categoryFilters = ['All Categories', 'Water', 'Electricity', 'Security', 'Garbage', 'Roads'];

class _CategoryFilterRow extends StatelessWidget {
  const _CategoryFilterRow();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (var i = 0; i < _categoryFilters.length; i++) _CategoryChip(label: _categoryFilters[i], selected: i == 1),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: selected ? AppColors.teal : AppColors.gray6,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? AppColors.teal : AppColors.gray5),
      ),
      child: Text(
        label,
        style: AppTextStyles.tagLabel.copyWith(letterSpacing: 0, color: selected ? Colors.white : AppColors.gray3),
      ),
    );
  }
}

class _ResultCountLabel extends StatelessWidget {
  const _ResultCountLabel();

  @override
  Widget build(BuildContext context) {
    return Text(
      '3 RESULTS FOR "WATER"',
      style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray4),
    );
  }
}

class _SearchResult {
  const _SearchResult({
    required this.category,
    required this.icon,
    required this.id,
    required this.status,
    required this.statusColor,
    required this.timeAgo,
    required this.matchSnippet,
  });

  final String category;
  final IconData icon;
  final String id;
  final String status;
  final Color statusColor;
  final String timeAgo;
  final String matchSnippet;
}

const _results = [
  _SearchResult(
    category: 'Water Supply',
    icon: Icons.water_drop_rounded,
    id: '#C-1042',
    status: 'In Progress',
    statusColor: AppColors.teal,
    timeAgo: '2h ago',
    matchSnippet: '…no water supply since morning in Block A…',
  ),
  _SearchResult(
    category: 'Water Supply',
    icon: Icons.water_drop_rounded,
    id: '#C-1031',
    status: 'Resolved',
    statusColor: AppColors.green,
    timeAgo: '2w ago',
    matchSnippet: '…water pipeline burst near Block B gate…',
  ),
  _SearchResult(
    category: 'Water Supply',
    icon: Icons.water_drop_rounded,
    id: '#C-1019',
    status: 'Resolved',
    statusColor: AppColors.green,
    timeAgo: '1m ago',
    matchSnippet: '…low water pressure for 3 days…',
  ),
];

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result});

  final _SearchResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gray5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: AppColors.gray6, borderRadius: BorderRadius.circular(12)),
                child: Icon(result.icon, size: 20, color: AppColors.gray2),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.category,
                      style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w800, color: AppColors.gray1),
                    ),
                    Text('${result.id} · ${result.timeAgo}', style: AppTextStyles.metaText.copyWith(color: AppColors.gray4)),
                  ],
                ),
              ),
              AppTag(label: result.status, color: result.statusColor),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(color: AppColors.gray6, borderRadius: BorderRadius.circular(8)),
            child: Text(
              result.matchSnippet,
              style: AppTextStyles.caption.copyWith(color: AppColors.gray3, fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}
