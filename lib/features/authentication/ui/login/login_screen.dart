// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/authentication/ui/login/cubit/login_cubit.dart';
import 'package:movies_app/features/authentication/ui/login/cubit_google_sign_in/google_sign_in_cubit.dart';
import 'package:movies_app/features/authentication/ui/login/cubit_google_sign_in/google_sign_in_state.dart';
import 'package:movies_app/features/authentication/ui/widgets/app_validator.dart';

import '../../../../core/assets/auth_assets.dart';
import '../../../../core/common/widgets/custom_elevated_button.dart';
import '../../../../core/constants/authentication_constants.dart';
import '../../../../core/di/di.dart';
import '../widgets/custom_text_form_field.dart';
import '../widgets/language_toggle.dart';
import '../widgets/texts_navigator.dart';
import 'cubit/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailEditingController = TextEditingController();
  final TextEditingController _passwordEditingController =
      TextEditingController();

  LoginCubit loginCubit = getIt();
  GoogleSignInCubit googleSignInCubit = getIt();

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;
    return MultiBlocListener(
      listeners: [
        BlocListener<LoginCubit, LoginState>(
          bloc: loginCubit,
          listener: (context, state) {
            if (state.loginResource.hasError) {
              Fluttertoast.showToast(
                msg: state.loginResource.errorMessage,
                toastLength: Toast.LENGTH_LONG,
              );
            } else if (state.loginResource.isSuccess) {
              Fluttertoast.showToast(
                msg: "Login successful.",
                toastLength: Toast.LENGTH_LONG,
              );
              Navigator.pushReplacement(context, AppRouter.main());
            }
          },
        ),
        BlocListener<GoogleSignInCubit, GoogleSignInState>(
          bloc: googleSignInCubit,
          listener: (context, state) {
            if (state.googleSignInResource.hasError) {
              Fluttertoast.showToast(
                msg: state.googleSignInResource.errorMessage,
                toastLength: Toast.LENGTH_LONG,
              );
            } else if (state.googleSignInResource.isSuccess) {
              Fluttertoast.showToast(
                msg: "Google sign-in successful.",
                toastLength: Toast.LENGTH_LONG,
              );
              Navigator.pushReplacement(context, AppRouter.main());
            }
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SingleChildScrollView(
          child: SafeArea(
            child: Center(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: .center,
                  children: [
                    SizedBox(height: heightQuery * 0.07),
                    Image.asset(
                      AuthAssets.moviesLogo,
                      width: MediaQuery.of(context).size.width * 0.28,
                      height: MediaQuery.of(context).size.height * 0.12,
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.07),
                    CustomTextFormField(
                      controller: _emailEditingController,
                      validator: AppValidator.emailValidator,
                      hintText: AuthHardCoded.email,
                      icon: Icon(Icons.email_outlined, size: 30),
                    ),
                    SizedBox(height: heightQuery * 0.023),
                    CustomTextFormField(
                      controller: _passwordEditingController,
                      validator: AppValidator.passwordValidator,
                      hintText: AuthHardCoded.password,
                      icon: Icon(Icons.lock_rounded, size: 30),
                      passwordIcon: Icon(
                        Icons.visibility_off_rounded,
                        size: 25,
                      ),
                    ),
                    SizedBox(height: heightQuery * 0.019),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: textForgetPassword(() {
                          Navigator.push(context, AppRouter.forgetPassword);
                        }),
                      ),
                    ),
                    SizedBox(height: heightQuery * 0.034),
                    BlocBuilder<LoginCubit, LoginState>(
                      bloc: loginCubit,
                      builder: (context, state) {
                        return CustomElevatedButton(
                          text: AuthHardCoded.login,
                          onPressed: state.loginResource.isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    loginCubit.login(
                                      email: _emailEditingController.text,
                                      password: _passwordEditingController.text,
                                    );
                                  }
                                },
                        );
                      },
                    ),
                    SizedBox(height: heightQuery * 0.023),
                    textCreateOne(() {
                      Navigator.push(context, AppRouter.registerScreen);
                    }),
                    SizedBox(height: heightQuery * 0.03),
                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        Expanded(child: Divider(indent: 50, endIndent: 15)),
                        Text(
                          AuthHardCoded.or,
                          style: AppTheme.appTheme.textTheme.labelSmall!
                              .copyWith(color: AppColors.onPrimary),
                        ),
                        Expanded(child: Divider(indent: 15, endIndent: 50)),
                      ],
                    ),
                    SizedBox(height: heightQuery * 0.03),
                    CustomElevatedButton(
                      text: AuthHardCoded.loginWithGoogle,
                      onPressed: () {
                        googleSignInCubit.googleSignIn();
                      },
                      icon: Image.asset(AuthAssets.icongoogle),
                    ),
                    SizedBox(height: heightQuery * 0.03),
                    LanguageToggle(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailEditingController.dispose();
    _passwordEditingController.dispose();
    super.dispose();
  }
}
