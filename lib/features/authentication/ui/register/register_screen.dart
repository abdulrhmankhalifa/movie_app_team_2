import 'package:flutter/material.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/authentication/widget/avatar_selector.dart';
import 'package:movies_app/features/authentication/widget/custom_text_form_field.dart';
import 'package:movies_app/features/authentication/widget/language_toggle.dart';
import 'package:movies_app/features/authentication/widget/register_header.dart';

import '../../widget/custom_elevated_button.dart';
import '../../widget/texts_navigator.dart';
import '../login/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 20),
                RegisterHeader(),
                SizedBox(height: 40),
                AvatarSelector(),
                SizedBox(height: 20),
                CustomTextFormField(
                  hintText: "Name",
                  icon: Icon(Icons.badge_outlined, size: 30),
                ),
                SizedBox(height: 22),
                CustomTextFormField(
                  hintText: 'Email',
                  icon: Icon(Icons.email_outlined, size: 30),
                ),
                SizedBox(height: 22),
                CustomTextFormField(
                  hintText: 'Password',
                  icon: Icon(Icons.lock_rounded, size: 30),
                  passwordIcon: Icon(Icons.visibility_off_rounded, size: 25),
                ),
                SizedBox(height: 22),
                CustomTextFormField(
                  hintText: 'Confirm Password',
                  icon: Icon(Icons.lock_rounded, size: 30),
                  passwordIcon: Icon(Icons.visibility_off_rounded, size: 25),
                ),
                SizedBox(height: 22),
                CustomTextFormField(
                  hintText: 'Phone Number',
                  icon: Icon(Icons.phone_rounded, size: 30),
                ),
                SizedBox(height: 22),
                CustomElevatedButton(text: "Create Account"),
                SizedBox(height: 25),
                alreadyHaveAccount(() {
                  Navigator.push(context, AppRouter.loginScreen);
                }),
                SizedBox(height: 25),
                LanguageToggle(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
