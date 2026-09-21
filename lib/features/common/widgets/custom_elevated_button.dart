import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? bottomColor;
  final Color? textColor;
  final String? text;
  final Widget? icon;
  final TextStyle? textStyle;
  final Color? borderSide;

  const CustomElevatedButton({
    super.key,
    this.icon,
    this.text,
    this.onPressed,
    this.bottomColor,
    this.textColor,
    this.textStyle,
    this.borderSide,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bottomColor ?? AppColors.onPrimary,
          disabledBackgroundColor: AppColors.gray,
          disabledForegroundColor: AppColors.white60Opacity,
          padding: const EdgeInsets.symmetric(horizontal: 19),
          elevation: 1,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: borderSide ?? AppColors.transparent),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ?icon,
              if (icon != null) const SizedBox(width: 8),
              Text(
                text!,
                style:
                    textStyle ??
                    AppTheme.appTheme.textTheme.labelMedium!.copyWith(
                      color: onPressed == null
                          ? AppColors.white60Opacity
                          : (textColor ?? AppColors.gray),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
