import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color midnightBlueColor;
  final Color classicSlate;
  final Color carbonCloud;
  final Color statusBarColor;

  const AppColors({
    required this.midnightBlueColor,
    required this.classicSlate,
    required this.carbonCloud,
    required this.statusBarColor,
  });

  @override
  AppColors copyWith({
    Color? midnightBlueColor,
    Color? classicSlate,
    Color? carbonCloud,
    Color? statusBarColor,
  }) {
    return AppColors(
      midnightBlueColor: midnightBlueColor ?? this.midnightBlueColor,
      classicSlate: classicSlate ?? this.classicSlate,
      carbonCloud: carbonCloud ?? this.carbonCloud,
      statusBarColor: statusBarColor ?? this.statusBarColor,
    );
  }

  @override
  ThemeExtension<AppColors> lerp(
    ThemeExtension<AppColors>? other, double t
  ) {
    if (other is! AppColors) {
      return this;
    }
    return AppColors(
      midnightBlueColor: Color.lerp(midnightBlueColor, other.midnightBlueColor, t)!,
      classicSlate: Color.lerp(classicSlate, other.classicSlate, t)!,
      carbonCloud: Color.lerp(carbonCloud, other.carbonCloud, t)!,
      statusBarColor: Color.lerp(statusBarColor, other.statusBarColor, t)!,
    );
  }
}
