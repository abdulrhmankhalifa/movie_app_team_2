import 'package:flutter/material.dart';
import 'package:movies_app/features/onboarding/ui/screens/onboarding_screen%20_one.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

import 'core/theme/app_theme.dart';
import 'features/splash/ui/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.appTheme,
      home: OnboardingScreenOne(),
      //const SplashScreen(),
    );
  }
}
