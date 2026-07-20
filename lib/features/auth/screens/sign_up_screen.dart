import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_input.dart';
import '../../../core/widgets/app_top_bar.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Create Account', showBack: false),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Join Fixify', style: AppTextStyles.headingMd.copyWith(color: AppColors.gray1)),
                    const SizedBox(height: 4),
                    Text(
                      'Register as a verified society resident',
                      style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray3),
                    ),
                    const SizedBox(height: 24),
                    const AppInput(label: 'Full Name', hint: 'Your full name', icon: Icons.person_outline),
                    const AppInput(
                      label: 'Email Address',
                      hint: 'you@example.com',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const AppInput(
                      label: 'Password',
                      hint: 'Create a strong password',
                      icon: Icons.lock_outline,
                      obscureText: true,
                    ),
                    const AppInput(
                      label: 'Block & Unit',
                      hint: 'e.g. Block A, Unit A-07',
                      icon: Icons.home_outlined,
                    ),
                    const _SocietySelector(),
                    const _AgreementCheckbox(),
                    AppButton(
                      label: 'Create Account',
                      fullWidth: true,
                      onPressed: () =>
                          Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray3),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.of(context).pushNamed(AppRoutes.login),
                            child: Text(
                              'Sign In',
                              style: AppTextStyles.bodyXs.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocietySelector extends StatelessWidget {
  const _SocietySelector();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SOCIETY', style: AppTextStyles.inputLabel.copyWith(color: AppColors.gray3)),
          const SizedBox(height: 6),
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.primary, width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Green Acres Housing Society',
                  style: AppTextStyles.fieldText.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                ),
                const Icon(Icons.check, size: 16, color: AppColors.primary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AgreementCheckbox extends StatelessWidget {
  const _AgreementCheckbox();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(width: 10),
          Text('I agree to the Terms & Privacy Policy', style: AppTextStyles.caption.copyWith(color: AppColors.gray3)),
        ],
      ),
    );
  }
}
