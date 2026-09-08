import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';

class CustomElevatedButton extends StatelessWidget {
  CustomElevatedButton({this.icon, this.text, this.onPressed});

  final VoidCallback? onPressed;

  final String? text;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 19),
        fixedSize: Size(392, 50),
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),

      ///! I will leave it like thisfor now so the button’s appearance is visible.
      onPressed: onPressed ?? () {},

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) icon!,
          const SizedBox(width: 8),
          Text(
            text!,
            style: AppTheme.appTheme.textTheme.labelMedium!.copyWith(
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}
