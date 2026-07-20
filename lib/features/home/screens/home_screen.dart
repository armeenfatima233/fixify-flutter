import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_tag.dart';
import '../../chatbot/widgets/chat_bubble.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                      child: _GreetingHeader(),
                    ),
                    const SizedBox(height: 16),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: _QuickActionCard(),
                    ),
                    const SizedBox(height: 16),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: _StatsRow(),
                    ),
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Recent Complaints',
                            style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w700, color: AppColors.gray1),
                          ),
                          const SizedBox(height: 10),
                          ..._complaints.map((c) => _ComplaintItem(complaint: c)),
                          const _AlertBanner(),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const AppBottomNav(active: 'home'),
          ],
        ),
      ),
    );
  }
}

class _GreetingHeader extends StatelessWidget {
  const _GreetingHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning,',
                style: AppTextStyles.caption.copyWith(color: AppColors.gray3, fontWeight: FontWeight.w500),
              ),
              Text('Armeen Fatima 👋', style: AppTextStyles.headingSm.copyWith(color: AppColors.gray1)),
              Text(
                'Block A · Unit A-12 · Verified',
                style: AppTextStyles.metaText.copyWith(color: AppColors.gray4),
              ),
            ],
          ),
        ),
        const _ChatButton(),
        const SizedBox(width: 10),
        const _NotificationBell(),
      ],
    );
  }
}

class _ChatButton extends StatelessWidget {
  const _ChatButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.aiChat),
      child: const BotAvatar(size: 44, borderRadius: 14, iconSize: 20),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.notifications),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AppColors.gray6, borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.notifications_rounded, size: 20, color: AppColors.gray2),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: AppColors.red,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.submitStep1),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.purple],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: AppColors.primary.withValues(alpha: 0x44 / 0xFF), blurRadius: 32, offset: const Offset(0, 10)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'QUICK ACTION',
              style: AppTextStyles.metaText.copyWith(color: Colors.white.withValues(alpha: 0.7), fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text('Report an Issue', style: AppTextStyles.ctaTitle.copyWith(color: Colors.white)),
            const SizedBox(height: 4),
            Text(
              'AI classifies & routes your complaint instantly',
              style: AppTextStyles.caption.copyWith(color: Colors.white.withValues(alpha: 0.75)),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.add_rounded, size: 14, color: Colors.white),
                  const SizedBox(width: 6),
                  Text('New Complaint', style: AppTextStyles.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _StatCard(label: 'Total', value: '8', color: AppColors.primary, background: AppColors.primaryLight),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _StatCard(label: 'Active', value: '3', color: AppColors.amber, background: AppColors.amberBg),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _StatCard(label: 'Resolved', value: '5', color: AppColors.green, background: AppColors.greenBg),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.color, required this.background});

  final String label;
  final String value;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(16)),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: AppTextStyles.statValue.copyWith(color: color)),
          Text(label, style: AppTextStyles.navLabel.copyWith(color: color.withValues(alpha: 0.8), fontWeight: FontWeight.w600)),
        ],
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
    required this.icon,
    required this.timeAgo,
  });

  final String category;
  final String id;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final IconData icon;
  final String timeAgo;
}

const _complaints = [
  _Complaint(
    category: 'Water Supply',
    id: '#C-1042',
    status: 'In Progress',
    statusColor: AppColors.teal,
    statusBg: AppColors.tealBg,
    icon: Icons.water_drop_rounded,
    timeAgo: '2h ago',
  ),
  _Complaint(
    category: 'Electricity',
    id: '#C-1039',
    status: 'Pending',
    statusColor: AppColors.amber,
    statusBg: AppColors.amberBg,
    icon: Icons.bolt_rounded,
    timeAgo: '6h ago',
  ),
  _Complaint(
    category: 'Garbage',
    id: '#C-1033',
    status: 'Resolved',
    statusColor: AppColors.green,
    statusBg: AppColors.greenBg,
    icon: Icons.delete_rounded,
    timeAgo: '1d ago',
  ),
];

class _ComplaintItem extends StatelessWidget {
  const _ComplaintItem({required this.complaint});

  final _Complaint complaint;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.complaintDetail),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.gray5),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: AppColors.gray6, borderRadius: BorderRadius.circular(14)),
              child: Icon(complaint.icon, size: 20, color: AppColors.gray2),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    complaint.category,
                    style: AppTextStyles.fieldText.copyWith(fontWeight: FontWeight.w700, color: AppColors.gray1),
                  ),
                  Text('${complaint.id} · ${complaint.timeAgo}', style: AppTextStyles.metaText.copyWith(color: AppColors.gray4)),
                ],
              ),
            ),
            AppTag(label: complaint.status, color: complaint.statusColor, background: complaint.statusBg),
          ],
        ),
      ),
    );
  }
}

class _AlertBanner extends StatelessWidget {
  const _AlertBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.redBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.red.withValues(alpha: 0x22 / 0xFF)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(Icons.warning_rounded, size: 20, color: AppColors.red),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Flood Alert — Block C',
                  style: AppTextStyles.caption.copyWith(color: AppColors.red, fontWeight: FontWeight.w700),
                ),
                Text(
                  'Emergency team dispatched · 12m ago',
                  style: AppTextStyles.navLabel.copyWith(color: AppColors.red.withValues(alpha: 0.7)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
