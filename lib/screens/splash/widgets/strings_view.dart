import 'package:expencetracker/core/constants/app_strings.dart';
import 'package:expencetracker/core/theme/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StringsView extends StatelessWidget {
  const StringsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          AppStrings.splash.titleText,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: context.colors.classicSlate,
          ),
        ),

        Text(
          AppStrings.splash.descriptionText,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: context.colors.classicSlate,
          ),
        ),
      ],
    );
  }
}