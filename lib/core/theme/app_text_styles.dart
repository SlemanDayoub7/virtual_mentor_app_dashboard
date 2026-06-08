import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppFonts {
  AppFonts._();
  static const String primary = 'Tajawal';
}

class AppTextStyles {
  AppTextStyles._();

  static TextStyle displayBold({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.0,
    color: color ?? AppColors.textPrimary,
  );

  static TextStyle titleBold({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.0,
    color: color ?? AppColors.textPrimary,
  );

  static TextStyle titleMedium({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 20,
    fontWeight: FontWeight.w500,
    height: 1.0,
    color: color ?? AppColors.textPrimary,
  );

  static TextStyle bodyBold({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.0,
    color: color ?? AppColors.textPrimary,
  );

  static TextStyle bodyRegular({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.0,
    color: color ?? AppColors.textPrimary,
  );

  static TextStyle labelRegular({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.0,
    color: color ?? AppColors.textSecondary,
  );

  static TextStyle labelLagre({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 18,
    height: 1.0,
    color: color ?? AppColors.textSecondary,
  );

  static TextStyle captionRegular({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.0,
    color: color ?? AppColors.textSecondary,
  );

  static TextStyle button({Color? color}) => TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.0,
    color: color ?? AppColors.white,
  );

  // ─── Aliases ──────────────────────────────────────────────
  static TextStyle headingL({Color? color}) => displayBold(color: color);
  static TextStyle headingM({Color? color}) => titleMedium(color: color);
  static TextStyle headingS({Color? color}) => bodyBold(color: color);
  static TextStyle bodyL({Color? color}) => bodyRegular(color: color);
  static TextStyle bodyM({Color? color}) => labelRegular(color: color);
  static TextStyle bodyS({Color? color}) => captionRegular(color: color);
  static TextStyle labelM({Color? color}) => labelRegular(color: color);
  static TextStyle labelS({Color? color}) => captionRegular(color: color);
  static TextStyle caption({Color? color}) => captionRegular(color: color);
  static TextStyle displayMedium({Color? color}) => displayBold(color: color);
  static TextStyle displayLarge({Color? color}) => displayBold(color: color);
  static TextStyle labelL({Color? color}) => labelLagre(color: color);
  static TextStyle link({Color? color}) =>
      labelRegular(color: color ?? AppColors.primary).copyWith(
        decoration: TextDecoration.underline,
        decorationColor: color ?? AppColors.primary,
      );
}
