import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';
import '../widgets/labour_button.dart';

const double _maxContentWidth = 480;
const double _overlayOpacity = 0.6;
const double _cardRadius = 24;
const double _cardPadding = 24;
const double _pillRadius = 20;
const double _imageRadius = 20;
const double _imageIconSize = 48;

class LabourNewTaskAlertScreen extends StatelessWidget {
  const LabourNewTaskAlertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LabourColors.textDark.withValues(alpha: _overlayOpacity),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: Align(
              alignment: const Alignment(0, 0.4),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.all(_cardPadding),
                  decoration: BoxDecoration(
                    color: LabourColors.white,
                    borderRadius: BorderRadius.circular(_cardRadius),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: LabourColors.tealLight,
                          borderRadius: BorderRadius.circular(_pillRadius),
                        ),
                        child: Text(
                          'New Task Assigned',
                          style: LabourTextStyles.label.copyWith(color: LabourColors.primaryTeal),
                        ),
                      ),
                      const SizedBox(height: 20),
                      AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: LabourColors.border,
                            borderRadius: BorderRadius.circular(_imageRadius),
                          ),
                          child: Icon(Icons.image_rounded, size: _imageIconSize, color: LabourColors.textLightGray),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text('No Power', style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
                      const SizedBox(height: 6),
                      Text(
                        'Block A, House 7',
                        style: LabourTextStyles.body.copyWith(color: LabourColors.textGray),
                      ),
                      const SizedBox(height: 24),
                      LabourButton(
                        label: 'OK, Got It',
                        fullWidth: true,
                        onPressed: () =>
                            Navigator.of(context).pushReplacementNamed(AppRoutes.labourTaskDetail),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
