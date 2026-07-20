import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';
import '../widgets/labour_button.dart';

const double _maxContentWidth = 480;

const double _backIconSize = 30;

const double _badgeRadius = 20;

const double _imageRadius = 20;
const double _imageIconSize = 44;
const double _imageSpacing = 24;

const double _locationCardRadius = 16;
const double _locationCardPadding = 16;

class LabourTaskDetailScreen extends StatelessWidget {
  const LabourTaskDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LabourColors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () => navigateBack(context, AppRoutes.labourHome),
                        borderRadius: BorderRadius.circular(_backIconSize),
                        child: Icon(Icons.chevron_left_rounded, size: _backIconSize, color: LabourColors.textDark),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Task Details',
                        style: LabourTextStyles.subheading.copyWith(
                          fontWeight: FontWeight.bold,
                          color: LabourColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: LabourColors.statusInProgressBg,
                            borderRadius: BorderRadius.circular(_badgeRadius),
                          ),
                          child: Text(
                            'In Progress',
                            style: LabourTextStyles.label.copyWith(color: LabourColors.statusInProgressText),
                          ),
                        ),
                        const SizedBox(height: _imageSpacing),
                        const _ImagePlaceholderCard(caption: 'Photo: electrician at work (category image)'),
                        const SizedBox(height: _imageSpacing),
                        Text(
                          "Resident's Photo",
                          style: LabourTextStyles.label.copyWith(
                            fontWeight: FontWeight.bold,
                            color: LabourColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const _ImagePlaceholderCard(
                          caption: 'Resident-uploaded photo: the broken switchboard',
                        ),
                        const SizedBox(height: _imageSpacing),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(_locationCardPadding),
                          decoration: BoxDecoration(
                            color: LabourColors.tealLight,
                            borderRadius: BorderRadius.circular(_locationCardRadius),
                          ),
                          child: Text(
                            'Block A, House 7, Askari Residency',
                            style: LabourTextStyles.subheading.copyWith(
                              fontWeight: FontWeight.bold,
                              color: LabourColors.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: LabourButton(
                    label: 'Navigate',
                    fullWidth: true,
                    onPressed: () => Navigator.of(context).pushNamed(AppRoutes.labourMap),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ImagePlaceholderCard extends StatelessWidget {
  const _ImagePlaceholderCard({required this.caption});

  final String caption;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: LabourColors.border, borderRadius: BorderRadius.circular(_imageRadius)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.image_rounded, size: _imageIconSize, color: LabourColors.textLightGray),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                caption,
                textAlign: TextAlign.center,
                style: LabourTextStyles.label.copyWith(color: LabourColors.textGray),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
