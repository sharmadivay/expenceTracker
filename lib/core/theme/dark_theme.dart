import 'package:flutter/material.dart';
import 'app_colors.dart';

class DarkTheme {
  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    extensions: const [
      AppColors(
        midnightBlueColor: Color(0xFF0A1326),
        classicSlate: Color(0xFFC0C1FF),
        carbonCloud: Color(0xFFC5C2D5),
        statusBarColor: Color(0xFFFFFFFF)
      ),
    ],
  );
}