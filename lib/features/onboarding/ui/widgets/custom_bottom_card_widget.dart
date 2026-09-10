import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/colors.dart';

class CustomBottomCardWidget extends StatelessWidget {
  const new({super.key, required this.childBody});
  final Widget childBody;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 16,
          left: 10,
          bottom: 10,
          right: 10,
        ),
        child: childBody,
      ),
    );
  }
}
