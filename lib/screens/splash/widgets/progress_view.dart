import 'package:expencetracker/core/constants/app_strings.dart';
import 'package:expencetracker/core/theme/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProgressView extends StatelessWidget {
  final Animation<double> progressAnimation;

  const ProgressView({
    super.key,
    required this.progressAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      spacing: 8,
      children: [
        Text(
          AppStrings.splash.loaderText,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: context.colors.classicSlate,
          ),
        ),
        const SizedBox(height: 1),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          height: 2.5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progressAnimation.value,
              valueColor: AlwaysStoppedAnimation<Color>(
                context.colors.classicSlate,
              ),
            ),
          ),
        ),
      ],
    );
  }
}