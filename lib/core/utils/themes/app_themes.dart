import 'package:flutter/material.dart';
import 'package:social_media_app/core/utils/themes/app_colors.dart';

class AppThemes {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryColor,
      primary: AppColors.primaryColor,
      surface: AppColors.backgroundColor,
      surfaceDim: AppColors.whiteColor,
      shadow: AppColors.greyColor,
      onPrimary: AppColors.dividerColor,
      onSurface: AppColors.indicatorColor,
      onSurfaceVariant: AppColors.unselectedColor,
      outline: AppColors.blackColor,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.indicatorColor),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
  );

  // static ThemeData get darkTheme => ThemeData.from(
  //   useMaterial3: true,
  //   colorScheme: ColorScheme.fromSeed(
  //     seedColor: AppColors.primaryColor,
  //     primary: AppColors.primaryColor,
  //     surface: AppColors.backgroundColor,
  //     onPrimary: AppColors.dividerColor,
  //     onSurfaceVariant: AppColors.unselectedColor,
  //   ),
  // );
}
