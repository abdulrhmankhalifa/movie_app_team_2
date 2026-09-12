import 'package:flutter/material.dart';

import '../../../../core/assets/auth_assets.dart';
import '../../../common/widgets/custom_elevated_button.dart';
import '../../widget/custom_text_form_field.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Forget Password'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          Image.asset(
            AuthAssets.forgetPasswordImage,
            height: MediaQuery.of(context).size.height * 0.5,
          ),
          CustomTextFormField(
            hintText: 'Email',
            icon: Icon(Icons.email, size: 30),
          ),
          const SizedBox(height: 24),
          CustomElevatedButton(
            text: 'Verify Email',
            onPressed: () {
              // Handle send reset link action
            },
          ),
        ],
      ),
    );
  }
}
