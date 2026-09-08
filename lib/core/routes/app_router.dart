import 'package:flutter/material.dart';

import '../../features/presentation/screen/login/ui/login_screen.dart';

import '../../features/presentation/screen/onboarding/ui/onboarding_screen.dart';
abstract class AppRouter {
  static MaterialPageRoute get onboarding =>
      MaterialPageRoute(builder: (context) => const OnboardingScreen());

  static MaterialPageRoute get loginScreen =>
      MaterialPageRoute(builder: (context) => const LoginScreen());
}
