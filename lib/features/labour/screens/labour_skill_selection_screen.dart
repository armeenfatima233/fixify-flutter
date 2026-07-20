import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';
import '../widgets/labour_button.dart';

const double _maxContentWidth = 480;

const double _inputHeight = 56;
const double _inputRadius = 14;
const double _inputBorderWidth = 1.5;

const double _iconTileSize = 44;
const double _iconTileRadius = 12;
const double _iconSize = 22;

const double _radioSize = 24;
const double _radioBorderWidth = 2;
const double _radioCheckSize = 14;

const double _rowRadius = 14;
const double _rowPadding = 14;
const double _rowSpacing = 12;
const double _rowBorderWidth = 1.5;
const double _rowSelectedBorderWidth = 2;

class _SkillOption {
  const _SkillOption({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

const List<_SkillOption> _skillOptions = [
  _SkillOption(icon: Icons.plumbing, label: 'Plumber'),
  _SkillOption(icon: Icons.bolt, label: 'Electrician'),
  _SkillOption(icon: Icons.carpenter, label: 'Carpenter'),
  _SkillOption(icon: Icons.cleaning_services, label: 'Cleaner'),
  _SkillOption(icon: Icons.hvac, label: 'HVAC Technician'),
  _SkillOption(icon: Icons.handyman, label: 'General Maintenance'),
  _SkillOption(icon: Icons.more_horiz, label: 'Other'),
];

const int _selectedSkillIndex = 0;

class LabourSkillSelectionScreen extends StatelessWidget {
  const LabourSkillSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LabourColors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Create Account', style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
                  const SizedBox(height: 24),
                  const _LabourTextInput(value: 'Ahmed Khan'),
                  const SizedBox(height: 14),
                  const _LabourTextInput(value: '300 1234567', prefixText: '+92'),
                  const SizedBox(height: 24),
                  Text(
                    'Select your skill'.toUpperCase(),
                    style: LabourTextStyles.label.copyWith(color: LabourColors.textGray),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.separated(
                      itemCount: _skillOptions.length,
                      separatorBuilder: (context, index) => const SizedBox(height: _rowSpacing),
                      itemBuilder: (context, index) {
                        final option = _skillOptions[index];
                        return _SkillOptionTile(
                          icon: option.icon,
                          label: option.label,
                          selected: index == _selectedSkillIndex,
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  LabourButton(
                    label: 'Continue',
                    fullWidth: true,
                    onPressed: () =>
                        Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.labourHome, (route) => false),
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

class _LabourTextInput extends StatelessWidget {
  const _LabourTextInput({required this.value, this.prefixText});

  final String value;
  final String? prefixText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _inputHeight,
      decoration: BoxDecoration(
        border: Border.all(color: LabourColors.border, width: _inputBorderWidth),
        borderRadius: BorderRadius.circular(_inputRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_inputRadius - 1),
        child: Row(
          children: [
            if (prefixText != null)
              Container(
                height: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                color: LabourColors.border,
                child: Text(
                  prefixText!,
                  style: LabourTextStyles.subheading.copyWith(color: LabourColors.textDark, fontWeight: FontWeight.w600),
                ),
              ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: TextEditingController(text: value),
                  style: LabourTextStyles.subheading.copyWith(color: LabourColors.textDark),
                  decoration: const InputDecoration(isDense: true, border: InputBorder.none),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillOptionTile extends StatelessWidget {
  const _SkillOptionTile({required this.icon, required this.label, required this.selected});

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(_rowPadding),
      decoration: BoxDecoration(
        color: selected ? LabourColors.tealLight : LabourColors.white,
        borderRadius: BorderRadius.circular(_rowRadius),
        border: Border.all(
          color: selected ? LabourColors.primaryTeal : LabourColors.border,
          width: selected ? _rowSelectedBorderWidth : _rowBorderWidth,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: _iconTileSize,
            height: _iconTileSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: LabourColors.tealLight,
              borderRadius: BorderRadius.circular(_iconTileRadius),
            ),
            child: Icon(icon, size: _iconSize, color: LabourColors.primaryTeal),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(label, style: LabourTextStyles.subheading.copyWith(color: LabourColors.textDark)),
          ),
          _RadioIndicator(selected: selected),
        ],
      ),
    );
  }
}

class _RadioIndicator extends StatelessWidget {
  const _RadioIndicator({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _radioSize,
      height: _radioSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? LabourColors.primaryTeal : Colors.transparent,
        border: Border.all(
          color: selected ? LabourColors.primaryTeal : LabourColors.border,
          width: _radioBorderWidth,
        ),
      ),
      child: selected ? Icon(Icons.check, size: _radioCheckSize, color: LabourColors.white) : null,
    );
  }
}
