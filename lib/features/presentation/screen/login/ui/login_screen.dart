import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/login_assets.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';

import '../../../widgets/login/custom_elevated_button.dart';
import '../../../widgets/login/language_toggle.dart';
import '../../../widgets/login/text_from_field.dart';
import '../../../widgets/login/texts_navigator.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Column(
              crossAxisAlignment: .center,
              children: [
                SizedBox(height: 69),
                Image.asset(LoginAssets.moviesLogo, width: 121, height: 118),
                SizedBox(height: 69),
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
                SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: textForgetPassword(() {}),
                  ),
                ),
                SizedBox(height: 33),
                CustomElevatedButton(text: 'Login'),
                SizedBox(height: 22),
                textCreateOne(() {}),
                SizedBox(height: 27),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Expanded(child: Divider(indent: 50, endIndent: 15)),
                    Text(
                      'OR',
                      style: AppTheme.appTheme.textTheme.labelSmall!.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                    Expanded(child: Divider(indent: 15, endIndent: 50)),
                  ],
                ),
                SizedBox(height: 28),
                CustomElevatedButton(
                  text: 'Login With Google',
                  onPressed: () {},
                  icon: Image.asset(LoginAssets.logoGoogle),
                ),
                SizedBox(height: 33),
                LanguageToggle(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
