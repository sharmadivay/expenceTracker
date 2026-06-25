import 'package:expencetracker/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LightTheme {
  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    extensions: const [
      AppColors(
        midnightBlueColor: Color(0xFFFFFFFF),
        classicSlate:  Color(0xFF3F5AA9),
        carbonCloud: Color(0xFF464951),
        statusBarColor: Color(0xFF000000),
      )],
  );
}
