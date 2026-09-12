import 'package:flutter/material.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/authentication/widget/avatar_selector.dart';
import 'package:movies_app/features/authentication/widget/custom_text_form_field.dart';
import 'package:movies_app/features/authentication/widget/language_toggle.dart';

import '../../../common/widgets/custom_elevated_button.dart';
import '../../widget/texts_navigator.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('Register'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Column(
              children: [
                AvatarSelector(),
                SizedBox(height: heightQuery * 0.012),
                CustomTextFormField(
                  hintText: "Name",
                  icon: Icon(Icons.badge_outlined, size: 30),
                ),
                SizedBox(height: heightQuery * 0.025),
                CustomTextFormField(
                  hintText: 'Email',
                  icon: Icon(Icons.email_outlined, size: 30),
                ),
                SizedBox(height: heightQuery * 0.025),
                CustomTextFormField(
                  hintText: 'Password',
                  icon: Icon(Icons.lock_rounded, size: 30),
                  passwordIcon: Icon(Icons.visibility_off_rounded, size: 25),
                ),
                SizedBox(height: heightQuery * 0.025),
                CustomTextFormField(
                  hintText: 'Confirm Password',
                  icon: Icon(Icons.lock_rounded, size: 30),
                  passwordIcon: Icon(Icons.visibility_off_rounded, size: 25),
                ),
                SizedBox(height: heightQuery * 0.025),
                CustomTextFormField(
                  hintText: 'Phone Number',
                  icon: Icon(Icons.phone_rounded, size: 30),
                ),
                SizedBox(height: heightQuery * 0.025),
                CustomElevatedButton(text: "Create Account"),
                SizedBox(height: heightQuery * 0.019),
                alreadyHaveAccount(() {
                  Navigator.push(context, AppRouter.loginScreen);
                }),
                SizedBox(height: heightQuery * 0.019),
                LanguageToggle(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
