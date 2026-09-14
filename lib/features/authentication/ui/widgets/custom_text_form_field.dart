import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';

class CustomTextFormField extends StatelessWidget {
  final String? hintText;
  final Icon? icon;
  final Icon? passwordIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const CustomTextFormField({
    super.key,
    this.hintText,
    this.icon,
    this.passwordIcon,
    this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.06,
        width: double.infinity,
        child: TextFormField(
          controller: controller,
          validator: validator,
          textAlignVertical: TextAlignVertical.center,
          style: AppTheme.appTheme.textTheme.labelMedium,
          cursorColor: AppColors.onPrimary,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 16,
            ),
            filled: true,
            fillColor: AppColors.gray,
            hintText: hintText,
            hintStyle: AppTheme.appTheme.textTheme.labelMedium,
            prefixIcon: icon,
            prefixIconConstraints: const BoxConstraints(
              minWidth: 50,
              minHeight: 0,
            ),
            prefixIconColor: AppColors.white,
            suffixIcon: passwordIcon,
            suffixIconColor: AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.red),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.gray),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.gray),
            ),
          ),
        ),
      ),
    );
  }
}
