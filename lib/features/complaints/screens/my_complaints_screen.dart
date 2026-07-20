import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_tag.dart';
import '../../../core/widgets/app_top_bar.dart';

class MyComplaintsScreen extends StatelessWidget {
  const MyComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'My Complaints',
              showBack: false,
              action: 'Export',
              actionIcon: Icons.file_download_outlined,
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Column(
                children: [
                  _SearchBar(),
                  SizedBox(height: 12),
                  _FilterRow(),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                itemCount: _complaints.length,
                itemBuilder: (context, index) => _ComplaintCard(complaint: _complaints[index]),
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
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.search),
      child: Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppColors.gray6,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.gray5),
        ),
        child: Row(
          children: [
            const Icon(Icons.search_rounded, size: 18, color: AppColors.gray4),
            const SizedBox(width: 8),
            Text('Search complaints…', style: AppTextStyles.fieldText.copyWith(color: AppColors.gray4)),
          ],
        ),
      ),
    );
  }
}

const _filters = ['All', 'Pending', 'In Progress', 'Resolved', 'Urgent'];

class _FilterRow extends StatelessWidget {
  const _FilterRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 6),
        itemBuilder: (context, index) => _FilterChip(label: _filters[index], selected: index == 0),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.gray6,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? AppColors.primary : AppColors.gray5),
      ),
      child: Text(
        label,
        style: AppTextStyles.tagLabel.copyWith(letterSpacing: 0, color: selected ? Colors.white : AppColors.gray3),
      ),
    );
  }
}

class _Complaint {
  const _Complaint({
    required this.category,
    required this.id,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    required this.severity,
    required this.severityColor,
    required this.aiConfidence,
    required this.icon,
    required this.timeAgo,
    this.ratingLabel,
    this.ratingColor,
    this.ratingBg,
  });

  final String category;
  final String id;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final String severity;
  final Color severityColor;
  final String aiConfidence;
  final IconData icon;
  final String timeAgo;
  final String? ratingLabel;
  final Color? ratingColor;
  final Color? ratingBg;
}

const _complaints = [
  _Complaint(
    category: 'Water Supply',
    id: '#C-1042',
    status: 'In Progress',
    statusColor: AppColors.teal,
    statusBg: AppColors.tealBg,
    severity: 'High',
    severityColor: AppColors.amber,
    aiConfidence: '94%',
    icon: Icons.water_drop_rounded,
    timeAgo: '2h ago',
  ),
  _Complaint(
    category: 'Security',
    id: '#C-1039',
    status: 'Pending',
    statusColor: AppColors.amber,
    statusBg: AppColors.amberBg,
    severity: 'Critical',
    severityColor: AppColors.red,
    aiConfidence: '91%',
    icon: Icons.shield_rounded,
    timeAgo: '6h ago',
  ),
  _Complaint(
    category: 'Electricity',
    id: '#C-1033',
    status: 'Resolved',
    statusColor: AppColors.green,
    statusBg: AppColors.greenBg,
    severity: 'Medium',
    severityColor: AppColors.primary,
    aiConfidence: '89%',
    icon: Icons.bolt_rounded,
    timeAgo: '1d ago',
    ratingLabel: '★ Rate Now',
    ratingColor: AppColors.amber,
    ratingBg: AppColors.amberBg,
  ),
  _Complaint(
    category: 'Garbage',
    id: '#C-1027',
    status: 'Resolved',
    statusColor: AppColors.green,
    statusBg: AppColors.greenBg,
    severity: 'Low',
    severityColor: AppColors.green,
    aiConfidence: '97%',
    icon: Icons.delete_rounded,
    timeAgo: '3d ago',
    ratingLabel: '★★★★★ Rated',
    ratingColor: AppColors.green,
    ratingBg: AppColors.greenBg,
  ),
  _Complaint(
    category: 'Road Damage',
    id: '#C-1021',
    status: 'Pending',
    statusColor: AppColors.amber,
    statusBg: AppColors.amberBg,
    severity: 'Medium',
    severityColor: AppColors.primary,
    aiConfidence: '85%',
    icon: Icons.add_road_rounded,
    timeAgo: '5d ago',
  ),
];

class _ComplaintCard extends StatelessWidget {
  const _ComplaintCard({required this.complaint});

  final _Complaint complaint;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.complaintDetail),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.gray5, width: 1.5),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: AppColors.gray6, borderRadius: BorderRadius.circular(16)),
              child: Icon(complaint.icon, size: 22, color: AppColors.gray2),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          complaint.category,
                          style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w800, color: AppColors.gray1),
                        ),
                      ),
                      AppTag(label: complaint.status, color: complaint.statusColor, background: complaint.statusBg),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${complaint.id} · ${complaint.timeAgo}',
                    style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: AppColors.primary),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      AppTag(label: complaint.severity, color: complaint.severityColor),
                      AppTag(label: 'AI ${complaint.aiConfidence}', color: AppColors.teal),
                      if (complaint.ratingLabel != null)
                        AppTag(label: complaint.ratingLabel!, color: complaint.ratingColor!, background: complaint.ratingBg),
                    ],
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
