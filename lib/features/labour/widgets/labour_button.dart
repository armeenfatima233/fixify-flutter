import 'package:flutter/material.dart';

import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';

class LabourButton extends StatelessWidget {
  const LabourButton({
    super.key,
    required this.label,
    this.onPressed,
    this.fullWidth = false,
    this.outline = false,
    this.color = LabourColors.primaryTeal,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool fullWidth;
  final bool outline;
  final Color color;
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
            color: outline ? Colors.transparent : color,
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
              Text(label, style: LabourTextStyles.button.copyWith(color: labelColor)),
            ],
          ),
        ),
      ),
    );
  }
}
