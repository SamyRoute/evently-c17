import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? label;
  final Widget? icon;
  final Color? backgroundColor;

  const CustomButton({
    super.key,
    this.onPressed,
    this.label,
    this.icon,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor:
            backgroundColor ?? Theme.of(context).colorScheme.primary,
        textStyle: AppTextStyles.titleMedium.copyWith(color: AppColors.white),
      ),
      onPressed: onPressed,
      icon: icon,
      label: label ?? Text(''),
    );
  }
}
