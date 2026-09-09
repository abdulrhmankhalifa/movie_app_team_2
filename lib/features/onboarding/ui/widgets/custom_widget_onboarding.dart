import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';

class CustomWidgetOnboarding extends StatelessWidget {
  const new({super.key, required this.child, required this.image});
  final Widget child;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            opacity: 0.5,
            image: AssetImage(image),
            fit: BoxFit.fill,
          ),
        ),

        child: child,
      ),
    );
  }
}
