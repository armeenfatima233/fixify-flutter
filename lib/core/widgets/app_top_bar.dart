import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.onBackPressed,
    this.action,
    this.actionIcon,
  });

  final String title;
  final bool showBack;
  final VoidCallback? onBackPressed;
  final String? action;
  final IconData? actionIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.gray5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 36,
            height: 36,
            child: showBack
                ? Material(
                    color: AppColors.gray6,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: onBackPressed,
                      child: const Icon(Icons.chevron_left, size: 24, color: AppColors.gray2),
                    ),
                  )
                : null,
          ),
          Text(title, style: AppTextStyles.topBarTitle.copyWith(color: AppColors.gray1)),
          action != null
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (actionIcon != null) ...[
                      Icon(actionIcon, size: 14, color: AppColors.primary),
                      const SizedBox(width: 4),
                    ],
                    Text(action!, style: AppTextStyles.topBarAction.copyWith(color: AppColors.primary)),
                  ],
                )
              : const SizedBox(width: 36),
        ],
      ),
    );
  }
}
