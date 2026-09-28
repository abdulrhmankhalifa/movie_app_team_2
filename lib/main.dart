import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_flutter/adapters.dart';

import 'core/di/di.dart';
import 'core/sheared_prefrences/sheared_prefrences_srevice.dart';
import 'core/theme/app_theme.dart';
import 'features/movies/data/repository/home_repository/data_sources/offline_data_source/history_offline_data_source_impl.dart';
import 'features/splash/ui/splash_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefService.init();
  Hive.initFlutter();
  Hive.registerAdapter(MovieHiveAdapter());
  configureDependencies();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize(
    serverClientId: "471184640009-hg4kns11tvqui83qklt7q7vshrnudip5.apps.googleusercontent.com",
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.appTheme,
      home: SplashScreen(),
    );
  }
}
