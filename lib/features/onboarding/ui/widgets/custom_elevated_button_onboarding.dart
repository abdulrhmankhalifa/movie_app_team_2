import 'package:flutter/material.dart';

class CustomElevatedButtonOnboarding extends StatelessWidget {
  CustomElevatedButtonOnboarding({
    super.key,
    required this.textButton,
    required this.onpressed,
    required this.textStyle,
    this.backgroundColorButton,
    required this.colorSide,
    this.textColor,
  });
  final String textButton;
  final Function() onpressed;
  final TextStyle textStyle;
  Color? backgroundColorButton;
  final Color colorSide;
  Color? textColor;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onpressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColorButton,
        minimumSize: Size(double.infinity, 55),

        side: BorderSide(style: BorderStyle.solid, color: colorSide),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),

        textStyle: textStyle,
      ),
      child: Text(textButton, style: TextStyle(color: textColor)),
    );
  }
}
