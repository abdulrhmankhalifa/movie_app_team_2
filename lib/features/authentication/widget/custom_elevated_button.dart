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
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 19),
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),

        ///! I will leave it like thisfor now so the button’s appearance is visible.
        onPressed: onPressed ?? () {},

        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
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
        ),
      ),
    );
  }
}
