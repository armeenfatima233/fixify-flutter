import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.fullWidth = false,
    this.outline = false,
    this.color = AppColors.primary,
    this.gradient,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool fullWidth;
  final bool outline;
  final Color color;
  final Gradient? gradient;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final labelColor = outline ? color : Colors.white;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 52,
          width: fullWidth ? double.infinity : null,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: outline ? Colors.transparent : (gradient == null ? color : null),
            gradient: outline ? null : gradient,
            borderRadius: BorderRadius.circular(14),
            border: outline ? Border.all(color: color, width: 1.5) : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: labelColor),
                const SizedBox(width: 8),
              ],
              Text(label, style: AppTextStyles.buttonLabel.copyWith(color: labelColor)),
            ],
          ),
        ),
      ),
    );
  }
}
