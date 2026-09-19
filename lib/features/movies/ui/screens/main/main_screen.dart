import 'package:flutter/material.dart';
import 'package:movies_app/features/common/widgets/navigation_bar.dart';
import 'package:movies_app/features/movies/ui/screens/browse/browse_screen.dart';
import 'package:movies_app/features/movies/ui/screens/home/home_screen.dart';
import 'package:movies_app/features/movies/ui/screens/search/search_screen.dart';

import '../../../../../core/theme/colors.dart';
import '../../../../authentication/ui/update_profile/update_profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> tabs = [
    const HomeScreen(),
    const SearchScreen(),
    const BrowseScreen(),
    const UpdateProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.transparent,
      body: tabs[currentIndex],
      bottomNavigationBar: CustomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
