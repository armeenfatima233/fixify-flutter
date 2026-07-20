import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';
import '../widgets/labour_button.dart';

class LabourLoginScreen extends StatelessWidget {
  const LabourLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LabourColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Fixify', style: LabourTextStyles.heading.copyWith(color: LabourColors.primaryTeal)),
              const SizedBox(height: 24),
              const _PhotoPlaceholder(),
              const SizedBox(height: 28),
              Text('Enter your phone number', style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
              const SizedBox(height: 8),
              Text(
                "We'll send you a code to sign in",
                style: LabourTextStyles.body.copyWith(color: LabourColors.textGray),
              ),
              const SizedBox(height: 24),
              const _PhoneInput(),
              const Expanded(child: SizedBox()),
              LabourButton(
                label: 'Send Code',
                fullWidth: true,
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.labourOtp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: LabourColors.border, borderRadius: BorderRadius.circular(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.image_rounded, size: 56, color: LabourColors.textLightGray),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'Illustrative photo: worker smiling, holding phone',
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

class _PhoneInput extends StatelessWidget {
  const _PhoneInput();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        border: Border.all(color: LabourColors.border, width: 1.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: Row(
          children: [
            Container(
              height: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              color: LabourColors.border,
              child: Text(
                '+92',
                style: LabourTextStyles.subheading.copyWith(color: LabourColors.textDark, fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  keyboardType: TextInputType.phone,
                  style: LabourTextStyles.subheading.copyWith(color: LabourColors.textDark),
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: '300 1234567',
                    hintStyle: LabourTextStyles.subheading.copyWith(color: LabourColors.textLightGray),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
