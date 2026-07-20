import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (mounted) Navigator.of(context).pushReplacementNamed(AppRoutes.roleSelect);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _LogoMark(),
                    const SizedBox(height: 24),
                    Text(
                      'Fixify',
                      style: AppTextStyles.display.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Smart Community Problem Solver',
                      style: AppTextStyles.subtitle.copyWith(color: Colors.white.withValues(alpha: 0.7)),
                    ),
                    const SizedBox(height: 48),
                    const _LoadingDot(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 0, 32, 40),
              child: Text(
                'AI-Powered Complaint Management',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(color: Colors.white.withValues(alpha: 0.5)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2), width: 2),
        boxShadow: [
          BoxShadow(color: Colors.white.withValues(alpha: 0.2), blurRadius: 60),
        ],
      ),
      child: CustomPaint(size: const Size(54, 54), painter: _LogoIconPainter()),
    );
  }
}

class _LogoIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final outerMark = Path()
      ..moveTo(27, 6)
      ..lineTo(6, 18)
      ..lineTo(6, 36)
      ..lineTo(27, 48)
      ..lineTo(48, 36)
      ..lineTo(48, 18)
      ..close();
    canvas.drawPath(outerMark, Paint()..color = Colors.white.withValues(alpha: 0.3));

    final innerMark = Path()
      ..moveTo(27, 12)
      ..lineTo(10, 22)
      ..lineTo(10, 32)
      ..lineTo(27, 42)
      ..lineTo(44, 32)
      ..lineTo(44, 22)
      ..close();
    canvas.drawPath(innerMark, Paint()..color = Colors.white.withValues(alpha: 0.5));

    canvas.drawCircle(const Offset(27, 27), 9, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _LogoIconPainter oldDelegate) => false;
}

class _LoadingDot extends StatelessWidget {
  const _LoadingDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
      child: const DecoratedBox(
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: SizedBox(width: 14, height: 14),
      ),
    );
  }
}
