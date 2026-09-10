import 'package:flutter/material.dart';
import 'package:movies_app/features/authentication/ui/register/register_screen.dart';
import 'package:movies_app/features/onboarding/ui/onboarding_screen.dart';

import '../../features/authentication/ui/login/login_screen.dart';

abstract class AppRouter {
  static MaterialPageRoute get onboarding =>
      MaterialPageRoute(builder: (context) => const OnboardingScreen());
  static MaterialPageRoute get loginScreen =>
      MaterialPageRoute(builder: (context) => const LoginScreen());
  static MaterialPageRoute get registerScreen =>
      MaterialPageRoute(builder: (context) => const RegisterScreen());
}
