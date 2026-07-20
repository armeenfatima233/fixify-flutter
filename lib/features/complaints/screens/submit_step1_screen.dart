import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../widgets/section_label.dart';
import '../widgets/step_progress.dart';

class SubmitStep1Screen extends StatefulWidget {
  const SubmitStep1Screen({super.key});

  @override
  State<SubmitStep1Screen> createState() => _SubmitStep1ScreenState();
}

class _SubmitStep1ScreenState extends State<SubmitStep1Screen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Report an Issue',
              onBackPressed: () => navigateBack(context, AppRoutes.home),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionLabel('STEP 1 OF 3 — SELECT CATEGORY'),
                  const SizedBox(height: 8),
                  const StepProgress(currentStep: 1, totalSteps: 3),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _CategoryGrid(
                  selectedIndex: _selectedIndex,
                  onSelect: (index) => setState(() => _selectedIndex = index),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: AppButton(
                label: 'Continue →',
                fullWidth: true,
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.submitStep2),
              ),
            ),
            const AppBottomNav(active: 'submit'),
          ],
        ),
      ),
    );
  }
}

class _Category {
  const _Category({required this.label, required this.icon, required this.color});

  final String label;
  final IconData icon;
  final Color color;
}

const _categories = [
  _Category(label: 'Water Supply', icon: Icons.water_drop_rounded, color: AppColors.teal),
  _Category(label: 'Electricity', icon: Icons.bolt_rounded, color: AppColors.amber),
  _Category(label: 'Garbage / Sanitation', icon: Icons.delete_rounded, color: AppColors.green),
  _Category(label: 'Security', icon: Icons.shield_rounded, color: AppColors.red),
  _Category(label: 'Road Damage', icon: Icons.add_road_rounded, color: AppColors.purple),
  _Category(label: 'Flooding', icon: Icons.waves_rounded, color: AppColors.primary),
  _Category(label: 'Street Lighting', icon: Icons.lightbulb_rounded, color: AppColors.amber),
  _Category(label: 'Other Issue', icon: Icons.category_rounded, color: AppColors.gray3),
];

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({required this.selectedIndex, required this.onSelect});

  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < _categories.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _CategoryCard(
                  category: _categories[i],
                  selected: i == selectedIndex,
                  onTap: () => onSelect(i),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _CategoryCard(
                  category: _categories[i + 1],
                  selected: i + 1 == selectedIndex,
                  onTap: () => onSelect(i + 1),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.selected, required this.onTap});

  final _Category category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
        decoration: BoxDecoration(
          color: selected ? category.color : AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? category.color : AppColors.gray5, width: 1.5),
          boxShadow: selected
              ? [BoxShadow(color: category.color.withValues(alpha: 0x33 / 0xFF), blurRadius: 20, offset: const Offset(0, 6))]
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(category.icon, size: 32, color: selected ? Colors.white : AppColors.gray2),
            const SizedBox(height: 8),
            Text(
              category.label,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption.copyWith(
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppColors.gray2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
