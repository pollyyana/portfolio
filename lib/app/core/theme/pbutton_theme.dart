import 'package:flutter/material.dart';
import 'package:portfolio/app/core/theme/color_theme.dart';

class AppButtonTheme {
  static ButtonStyle primary() {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryButton,
      foregroundColor: AppColors.onPrimaryButton,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 11,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }

  static ButtonStyle secondary() {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.secondaryButton,
      foregroundColor: AppColors.onSecondaryButton,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 11,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }

  static ButtonStyle outlined() {
    return OutlinedButton.styleFrom(
      foregroundColor: AppColors.primaryButton,
      side: const BorderSide(
        color: AppColors.primaryButton,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 16,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
