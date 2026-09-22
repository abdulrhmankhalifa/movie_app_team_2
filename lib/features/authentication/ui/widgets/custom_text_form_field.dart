import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';

class CustomTextFormField extends StatefulWidget {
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
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late final FocusNode _focusNode;

  /// True after the user leaves this field for the first time — enables live
  /// validation so the error appears (and updates) as they type corrections.
  bool _hasLeft = false;

  /// Tracks whether the password text is currently hidden.
  bool _obscureText = true;

  bool get _isPasswordField => widget.passwordIcon != null;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus && !_hasLeft) {
      setState(() => _hasLeft = true);
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: TextFormField(
        focusNode: _focusNode,
        controller: widget.controller,
        validator: widget.validator,
        obscureText: _isPasswordField && _obscureText,
        autovalidateMode: _hasLeft
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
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
          hintText: widget.hintText,
          hintStyle: AppTheme.appTheme.textTheme.labelMedium,
          prefixIcon: widget.icon,
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50,
            minHeight: 0,
          ),
          prefixIconColor: AppColors.white,
          // Show toggle icon only for password fields
          suffixIcon: _isPasswordField
              ? GestureDetector(
                  onTap: () => setState(() => _obscureText = !_obscureText),
                  child: Icon(
                    _obscureText
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                    color: AppColors.white,
                    size: 25,
                  ),
                )
              : null,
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
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.red, width: 1.5),
          ),
        ),
      ),
    );
  }
}
