import 'package:expencetracker/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

extension ThemeGetter on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
