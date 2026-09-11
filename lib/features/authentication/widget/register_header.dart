import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';

class RegisterHeader extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const RegisterHeader({
    super.key,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Back Arrow
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: onBackPressed ?? () => Navigator.pop(context),
              icon: const Icon(
                Icons.arrow_back,
                size: 35,
                color: AppColors.onPrimary,
              ),
            ),
          ),

          // Register
          Text(
            'Register',
            style: AppTheme.appTheme.textTheme.titleLarge?.copyWith(
              color: AppColors.onPrimary,
            ),
          ),
        ],
      ),
    );
  }
}