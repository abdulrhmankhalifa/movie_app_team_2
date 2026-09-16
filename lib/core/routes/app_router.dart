import 'package:flutter/material.dart';
import 'package:movies_app/features/authentication/ui/forget_password/forget_password_screen.dart';
import 'package:movies_app/features/authentication/ui/register/register_screen.dart';
import 'package:movies_app/features/authentication/ui/update_profile/update_profile_screen.dart';
import 'package:movies_app/features/movies/ui/screens/browse/browse_screen.dart';
import 'package:movies_app/features/movies/ui/screens/home/home_screen.dart';
import 'package:movies_app/features/movies/ui/screens/profile/profile_screen.dart';
import 'package:movies_app/features/movies/ui/screens/search/search_screen.dart';
import 'package:movies_app/features/onboarding/ui/screens/on_boarding_screen_five.dart';
import 'package:movies_app/features/onboarding/ui/screens/on_boarding_screen_four.dart';
import 'package:movies_app/features/onboarding/ui/screens/onboarding_screen%20_one.dart';
import 'package:movies_app/features/onboarding/ui/screens/onboarding_screen_six.dart';
import 'package:movies_app/features/onboarding/ui/screens/onboarding_screen_three.dart';
import 'package:movies_app/features/onboarding/ui/screens/onboarding_screen_two.dart';

import '../../features/authentication/ui/login/login_screen.dart';

abstract class AppRouter {
  static MaterialPageRoute get loginScreen =>
      MaterialPageRoute(builder: (context) => const LoginScreen());
  static MaterialPageRoute get registerScreen =>
      MaterialPageRoute(builder: (context) => const RegisterScreen());
  static MaterialPageRoute get forgetPassword =>
      MaterialPageRoute(builder: (context) => const ForgetPasswordScreen());
  static MaterialPageRoute get updateProfile =>
      MaterialPageRoute(builder: (context) => const UpdateProfileScreen());
  static MaterialPageRoute get onboarding =>
      MaterialPageRoute(builder: (context) => const OnboardingScreenOne());
  static MaterialPageRoute get onboardingScreenTwo =>
      MaterialPageRoute(builder: (context) => const OnBoardingScreenTwo());
  static MaterialPageRoute get onboardingScreenThree =>
      MaterialPageRoute(builder: (context) => const OnBoardingScreenThree());
  static MaterialPageRoute get onboardingScreenFour =>
      MaterialPageRoute(builder: (context) => const OnBoardingScreenFour());
  static MaterialPageRoute get onboardingScreenFive =>
      MaterialPageRoute(builder: (context) => const OnBoardingScreenFive());
  static MaterialPageRoute get onboardingScreenSix =>
      MaterialPageRoute(builder: (context) => const OnBoardingScreenSix());

  static MaterialPageRoute get homeScreen =>
      MaterialPageRoute(builder: (context) =>  HomeScreen());
  static MaterialPageRoute get searchScreen =>
      MaterialPageRoute(builder: (context) => const SearchScreen());
  static MaterialPageRoute get browseScreen =>
      MaterialPageRoute(builder: (context) => const BrowseScreen());
  static MaterialPageRoute get profileScreen =>
      MaterialPageRoute(builder: (context) => const ProfileScreen());
}
