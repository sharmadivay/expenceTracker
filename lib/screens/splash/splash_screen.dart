import 'package:expencetracker/core/theme/theme_extensions.dart';
import 'package:expencetracker/screens/splash/widgets/progress_view.dart';
import 'package:expencetracker/screens/splash/widgets/strings_view.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _progressAnimation =
        Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
        )..addListener(() {
          setState(() {});
        });

    _progressController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.midnightBlueColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            children: [
              SizedBox(
                height: 200,
                width: 200,
                child: Image.asset("assets/images/app_logo.png"),
              ),

              Center(child: StringsView()),

              Expanded(child: Container()),

              ProgressView(progressAnimation: _progressAnimation),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
