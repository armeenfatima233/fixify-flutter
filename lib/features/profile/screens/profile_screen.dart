import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_top_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'My Profile', showBack: false, action: 'Edit'),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const _ProfileHeader(),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Transform.translate(
                            offset: const Offset(0, -20),
                            child: const _StatsRow(),
                          ),
                          const SizedBox(height: 20),
                          for (final item in _settingsItems) _SettingsRow(item: item),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const AppBottomNav(active: 'profile'),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.purple],
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 3),
            ),
            child: const Icon(Icons.person_rounded, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Text('Armeen Fatima', style: AppTextStyles.headingSm.copyWith(fontWeight: FontWeight.w900, color: Colors.white)),
          const SizedBox(height: 2),
          Text('armeen@greenacres.pk', style: AppTextStyles.caption.copyWith(color: Colors.white.withValues(alpha: 0.7))),
          const SizedBox(height: 4),
          Text('Block A · Unit A-12', style: AppTextStyles.metaText.copyWith(color: Colors.white.withValues(alpha: 0.6))),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_rounded, size: 14, color: Colors.white),
                const SizedBox(width: 5),
                Text('Verified Resident', style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat {
  const _ProfileStat({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;
}

const _profileStats = [
  _ProfileStat(label: 'Complaints', value: '8', color: AppColors.primary),
  _ProfileStat(label: 'Resolved', value: '5', color: AppColors.green),
  _ProfileStat(label: 'Avg Rating', value: '4.2', color: AppColors.amber),
];

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < _profileStats.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(child: _ProfileStatCard(stat: _profileStats[i])),
        ],
      ],
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({required this.stat});

  final _ProfileStat stat;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gray5),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(stat.value, style: AppTextStyles.headingSm.copyWith(fontWeight: FontWeight.w900, color: stat.color)),
          Text(stat.label, style: AppTextStyles.navLabel.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray4)),
        ],
      ),
    );
  }
}

class _SettingsItem {
  const _SettingsItem({
    required this.icon,
    required this.label,
    this.subtitle,
    required this.color,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final Color color;
  final bool danger;
}

const _settingsItems = [
  _SettingsItem(
    icon: Icons.notifications_rounded,
    label: 'Notification Settings',
    subtitle: 'Manage push notifications',
    color: AppColors.primary,
  ),
  _SettingsItem(
    icon: Icons.location_on_rounded,
    label: 'Location Access',
    subtitle: 'GPS for complaint tagging',
    color: AppColors.teal,
  ),
  _SettingsItem(icon: Icons.lock_rounded, label: 'Privacy & Security', subtitle: 'Password · 2FA', color: AppColors.amber),
  _SettingsItem(
    icon: Icons.file_download_rounded,
    label: 'Download History',
    subtitle: 'Export all complaint records',
    color: AppColors.purple,
  ),
  _SettingsItem(icon: Icons.help_rounded, label: 'Help & Support', subtitle: 'FAQs and contact admin', color: AppColors.gray3),
  _SettingsItem(icon: Icons.logout_rounded, label: 'Sign Out', color: AppColors.red, danger: true),
];

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({required this.item});

  final _SettingsItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.label == 'Download History'
          ? () => Navigator.of(context).pushNamed(AppRoutes.downloadHistory)
          : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: item.danger ? AppColors.red.withValues(alpha: 0x33 / 0xFF) : AppColors.gray5),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: item.color.withValues(alpha: 0x15 / 0xFF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(item.icon, size: 18, color: item.color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.label,
                    style: AppTextStyles.fieldText.copyWith(
                      fontWeight: FontWeight.w700,
                      color: item.danger ? AppColors.red : AppColors.gray1,
                    ),
                  ),
                  if (item.subtitle != null)
                    Text(item.subtitle!, style: AppTextStyles.metaText.copyWith(color: AppColors.gray4)),
                ],
              ),
            ),
            if (!item.danger) const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.gray4),
          ],
        ),
      ),
    );
  }
}
