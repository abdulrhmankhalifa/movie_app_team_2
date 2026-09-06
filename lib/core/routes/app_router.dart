import 'package:flutter/material.dart';
import 'package:movies_app/features/onboarding/ui/onboarding_screen.dart';

abstract class AppRouter {
  static MaterialPageRoute get onboarding =>
      MaterialPageRoute(builder: (context) => const OnboardingScreen());
}
