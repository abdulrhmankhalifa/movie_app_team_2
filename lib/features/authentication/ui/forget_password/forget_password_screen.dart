import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/features/authentication/ui/forget_password/cubit/forget_password_cubit.dart';

import '../../../../core/assets/auth_assets.dart';
import '../../../../core/common/widgets/custom_elevated_button.dart';
import '../../../../core/constants/authentication_constants.dart';
import '../../../../core/di/di.dart';
import '../../../../core/routes/app_router.dart';
import '../widgets/app_validator.dart';
import '../widgets/custom_text_form_field.dart';
import 'cubit/forget_password_state.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailEditingController = TextEditingController();
  final ForgetPasswordCubit _forgetPasswordCubit = getIt();

  @override
  void dispose() {
    _emailEditingController.dispose();
    _forgetPasswordCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
      bloc: _forgetPasswordCubit,
      listener: (context, state) {
        if (state.forgetPasswordResource.hasError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.forgetPasswordResource.errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        } else if (state.forgetPasswordResource.isSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AuthHardCoded.forgetPasswordReset),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pushReplacement(context, AppRouter.loginScreen);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AuthHardCoded.forgetPassword),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Image.asset(
                  AuthAssets.forgetPasswordImage,
                  height: MediaQuery.of(context).size.height * 0.45,
                ),
                CustomTextFormField(
                  controller: _emailEditingController,
                  validator: AppValidator.emailValidator,
                  hintText: AuthHardCoded.email,
                  icon: const Icon(Icons.email, size: 30),
                ),
                const SizedBox(height: 24),
                BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
                  bloc: _forgetPasswordCubit,
                  builder: (context, state) {
                    if (state.forgetPasswordResource.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return CustomElevatedButton(
                      text: AuthHardCoded.verifyEmail,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _forgetPasswordCubit.resetPassword(
                            context,
                            email: _emailEditingController.text.trim(),
                          );
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
