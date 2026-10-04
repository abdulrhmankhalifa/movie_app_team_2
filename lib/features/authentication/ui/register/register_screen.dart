import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/authentication/ui/register/cubit/register_cubit.dart';
import 'package:movies_app/features/authentication/ui/register/cubit/register_state.dart';
import 'package:movies_app/features/authentication/ui/register/widgets/avatar_selector.dart';
import 'package:movies_app/features/authentication/ui/widgets/custom_text_form_field.dart';
import 'package:movies_app/features/authentication/ui/widgets/language_toggle.dart';

import '../../../../core/common/widgets/custom_elevated_button.dart';
import '../../../../core/constants/authentication_constants.dart';
import '../../../../core/di/di.dart';
import '../widgets/app_validator.dart';
import '../widgets/texts_navigator.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  int selectedAvatar = 1;
  final TextEditingController _emailEditingController = TextEditingController();
  final TextEditingController _passwordEditingController =
      TextEditingController();
  final TextEditingController _confirmPasswordEditingController =
      TextEditingController();
  final TextEditingController _nameEditingController = TextEditingController();
  final TextEditingController _phoneNumberEditingController =
      TextEditingController();
  final RegisterCubit _registerCubit = getIt();

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;

    return BlocListener<RegisterCubit, RegisterState>(
      bloc: _registerCubit,
      listener: (context, state) {
        if (state.registerResource.hasError) {
          Fluttertoast.showToast(
            msg: state.registerResource.errorMessage,
            toastLength: Toast.LENGTH_LONG,
          );
        } else if (state.registerResource.isSuccess) {
          Fluttertoast.showToast(
            msg: "Registration successful.",
            toastLength: Toast.LENGTH_LONG,
          );
          Navigator.pushReplacement(context, AppRouter.main());
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(AuthHardCoded.register),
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
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    AvatarSelector(
                      selectedAvatar: selectedAvatar,
                      onAvatarSelected: (index) {
                        setState(() {
                          selectedAvatar = index;
                        });
                      },
                    ),
                    SizedBox(height: heightQuery * 0.012),
                    CustomTextFormField(
                      controller: _nameEditingController,
                      validator: AppValidator.nameValidator,
                      hintText: AuthHardCoded.name,
                      icon: Icon(Icons.badge_outlined, size: 30),
                    ),
                    SizedBox(height: heightQuery * 0.025),
                    CustomTextFormField(
                      controller: _emailEditingController,
                      validator: AppValidator.emailValidator,
                      hintText: AuthHardCoded.email,
                      icon: Icon(Icons.email_outlined, size: 30),
                    ),
                    SizedBox(height: heightQuery * 0.025),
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
                    SizedBox(height: heightQuery * 0.025),
                    CustomTextFormField(
                      controller: _confirmPasswordEditingController,
                      validator: (value) =>
                          AppValidator.confirmPasswordValidator(
                            _passwordEditingController.text,
                            confirmPassword: value,
                          ),
                      hintText: AuthHardCoded.confirmPassword,
                      icon: Icon(Icons.lock_rounded, size: 30),
                      passwordIcon: Icon(
                        Icons.visibility_off_rounded,
                        size: 25,
                      ),
                    ),
                    SizedBox(height: heightQuery * 0.025),
                    CustomTextFormField(
                      controller: _phoneNumberEditingController,
                      validator: AppValidator.validatePhoneNumber,
                      hintText: AuthHardCoded.phoneNumber,
                      icon: Icon(Icons.phone_rounded, size: 30),
                    ),
                    SizedBox(height: heightQuery * 0.025),
                    BlocBuilder<RegisterCubit, RegisterState>(
                      bloc: _registerCubit,
                      builder: (context, state) {
                        return CustomElevatedButton(
                          text: AuthHardCoded.createAccount,
                          onPressed: state.registerResource.isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    _registerCubit.signUp(
                                      email: _emailEditingController.text,
                                      password: _passwordEditingController.text,
                                      name: _nameEditingController.text,
                                      phoneNumber:
                                          _phoneNumberEditingController.text,
                                      avatar: selectedAvatar.toString(),
                                    );
                                  }
                                },
                        );
                      },
                    ),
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
        ),
      ),
    );
  }
}
