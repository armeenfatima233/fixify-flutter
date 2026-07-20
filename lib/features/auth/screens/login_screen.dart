import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_input.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _LoginLogoMark(),
              const SizedBox(height: 16),
              Text('Welcome back', style: AppTextStyles.headingXl.copyWith(color: AppColors.gray1)),
              const SizedBox(height: 4),
              Text(
                'Sign in to your Fixify account',
                style: AppTextStyles.bodySm.copyWith(color: AppColors.gray3),
              ),
              const SizedBox(height: 32),
              AppInput(
                label: 'Email',
                hint: 'Enter your email',
                icon: Icons.email_outlined,
                controller: TextEditingController(text: 'armeen@greenacres.pk'),
                keyboardType: TextInputType.emailAddress,
              ),
              AppInput(
                label: 'Password',
                hint: 'Your password',
                icon: Icons.lock_outline,
                controller: TextEditingController(text: 'password123'),
                obscureText: true,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Text(
                    'Forgot Password?',
                    style: AppTextStyles.bodyXs.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              AppButton(
                label: 'Sign In',
                fullWidth: true,
                onPressed: () =>
                    Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false),
              ),
              const SizedBox(height: 16),
              const _OrDivider(),
              const SizedBox(height: 16),
              const _GoogleButton(),
              const Expanded(child: SizedBox()),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('New resident? ', style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray3)),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed(AppRoutes.signUp),
                      child: Text(
                        'Create Account',
                        style: AppTextStyles.bodyXs.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoginLogoMark extends StatelessWidget {
  const _LoginLogoMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.27), blurRadius: 24, offset: const Offset(0, 8)),
        ],
      ),
      child: CustomPaint(size: const Size(28, 28), painter: _LoginLogoPainter()),
    );
  }
}

class _LoginLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 54, size.height / 54);
    canvas.drawCircle(const Offset(27, 27), 15, Paint()..color = Colors.white);

    final outerMark = Path()
      ..moveTo(27, 6)
      ..lineTo(6, 18)
      ..lineTo(6, 36)
      ..lineTo(27, 48)
      ..lineTo(48, 36)
      ..lineTo(48, 18)
      ..close();
    canvas.drawPath(outerMark, Paint()..color = Colors.white.withValues(alpha: 0.3));
  }

  @override
  bool shouldRepaint(covariant _LoginLogoPainter oldDelegate) => false;
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: AppColors.gray5)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('or', style: AppTextStyles.caption.copyWith(color: AppColors.gray4)),
        ),
        Expanded(child: Container(height: 1, color: AppColors.gray5)),
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  const _GoogleButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gray5, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('G', style: AppTextStyles.iconLetter.copyWith(color: AppColors.gray2)),
          const SizedBox(width: 10),
          Text(
            'Continue with Google',
            style: AppTextStyles.fieldText.copyWith(color: AppColors.gray2, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
