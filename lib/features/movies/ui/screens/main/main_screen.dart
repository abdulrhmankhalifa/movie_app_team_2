import 'package:flutter/material.dart';
import 'package:movies_app/features/movies/ui/screens/browse/browse_screen.dart';
import 'package:movies_app/features/movies/ui/screens/home/home_screen.dart';
import 'package:movies_app/features/movies/ui/screens/main/widget/navigation_bar.dart';
import 'package:movies_app/features/movies/ui/screens/search/search_screen.dart';

import '../../../../../core/theme/colors.dart';
import '../profile/profile_screen.dart';

class MainScreen extends StatefulWidget {
  final String? genreSelected;
  final int? index;
  const MainScreen({super.key, this.genreSelected, this.index});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late int currentIndex = widget.index ?? 0;

  late final List<Widget> tabs = [
    const HomeScreen(),
    const SearchScreen(),
    BrowseScreen(genreSelected: widget.genreSelected),
    const ProfileScreen(),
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
