import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/splash_assets.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context, AppRouter.loginScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Image.asset(
              SplashAssets.splashLogo,
              width: MediaQuery.of(context).size.width * 0.27,
              height: MediaQuery.of(context).size.height * 0.13,
            ),
            const Spacer(),
            Image.asset(
              SplashAssets.routeLogo,
              width: MediaQuery.of(context).size.width * 0.42,
              height: MediaQuery.of(context).size.height * 0.08,
            ),
            Text(
              'Supervised by Mohamed Nabil',
              style: AppTheme.appTheme.textTheme.labelLarge,
            ),
            SizedBox(height: 22),
          ],
        ),
      ),
    );
  }
}
