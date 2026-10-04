// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/splash_assets.dart';
import 'package:movies_app/core/theme/app_theme.dart';

import '../../../core/routes/app_router.dart';
import '../../authentication/data/firebase_firestore_auth_service.dart';
import '../../authentication/domain/entity/user_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const String supervised = 'Supervised by Mohamed Nabil';
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () async {
      if (context.mounted) {
        if (FirebaseAuth.instance.currentUser != null) {
          try {
            UserModel.user =
                (await FirebaseFirestoreAuthService.getUserFromFirestore(
                  FirebaseAuth.instance.currentUser!.uid,
                ))!;
            Navigator.pushReplacement(context, AppRouter.main());
          } catch (e) {
            Navigator.pushReplacement(context, AppRouter.loginScreen);
          }
        } else {
          Navigator.pushReplacement(context, AppRouter.loginScreen);
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            buildSplashLogo(SplashAssets.splashLogo),
            const Spacer(),
            buildSplashLogo(SplashAssets.routeLogo),
            buildSplashText(supervised),
            const SizedBox(height: 22),
          ],
        ),
      ),
    );
  }

  Widget buildSplashLogo(String imagePath) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.3, end: 1.0).animate(_animation),
      child: FadeTransition(
        opacity: _animation,
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.27,
          height: MediaQuery.of(context).size.height * 0.13,
          child: Image.asset(imagePath),
        ),
      ),
    );
  }

  Widget buildSplashText(String text) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.3, end: 1.0).animate(_animation),
      child: FadeTransition(
        opacity: _animation,
        child: Text(
          text,
          maxLines: 1,
          style: AppTheme.appTheme.textTheme.labelLarge,
        ),
      ),
    );
  }
}
