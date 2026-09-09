import 'package:flutter/material.dart';
import 'package:movies_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:movies_app/features/onboarding/ui/screens/onboarding_screen_three.dart';
import 'package:movies_app/features/onboarding/ui/screens/onboarding_screen_two.dart';

import '../../features/authentication/ui/login/login_screen.dart';

abstract class AppRouter {
  //static MaterialPageRoute get onboarding =>
  //    MaterialPageRoute(builder: (context) => const OnboardingScreen());
  static MaterialPageRoute get loginScreen =>
      MaterialPageRoute(builder: (context) => const LoginScreen());

  static MaterialPageRoute get onboardingScreenTwo =>
      MaterialPageRoute(builder: (context) => const OnboardingScreenTwo());

  static MaterialPageRoute get onboardingScreenThree =>
      MaterialPageRoute(builder: (context) => const OnboardingScreenThree());
}
