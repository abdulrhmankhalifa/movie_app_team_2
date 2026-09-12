import 'package:flutter/material.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';

import '../../../../core/assets/auth_assets.dart';
import '../../widget/custom_elevated_button.dart';
import '../../widget/custom_text_form_field.dart';
import '../../widget/language_toggle.dart';
import '../../widget/texts_navigator.dart';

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
                const SizedBox(height: 16),
                Image.asset(
                  AuthAssets.moviesLogo,
                  width: MediaQuery.of(context).size.width * 0.28,
                  height: MediaQuery.of(context).size.height * 0.12,
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.07),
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
                    child: textForgetPassword(() {
                      Navigator.push(context, AppRouter.forgetPassword);
                    }),
                  ),
                ),
                SizedBox(height: 32),
                CustomElevatedButton(text: 'Login'),
                SizedBox(height: 22),
                textCreateOne(() {
                  Navigator.push(context, AppRouter.registerScreen);
                }),
                SizedBox(height: 28),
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
                  icon: Image.asset(AuthAssets.Icongoogle),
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
