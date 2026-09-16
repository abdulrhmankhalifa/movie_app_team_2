import 'package:flutter/material.dart';

class CustomWidgetOnboarding extends StatelessWidget {
  const CustomWidgetOnboarding({
    super.key,
    required this.child,
    required this.image,
    required this.colorGradient,
  });

  final Widget child;
  final String image;
  final Color colorGradient;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.3),
                  colorGradient.withValues(alpha: 0.2),
                  colorGradient,
                ],
                stops: [0.0, 0.2, 1.0],
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
