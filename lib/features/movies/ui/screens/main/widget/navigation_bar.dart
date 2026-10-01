import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/assets/navigation_bar_assets.dart';
import 'package:movies_app/core/constants/movies_constants.dart';
import 'package:movies_app/core/theme/colors.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: MediaQuery.removePadding(
          context: context,
          removeBottom: true,
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.068,
            child: BottomNavigationBar(
              backgroundColor: AppColors.gray,
              currentIndex: currentIndex,
              onTap: onTap,
              type: BottomNavigationBarType.fixed,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              selectedFontSize: 0,
              unselectedFontSize: 0,
              items: [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppNavigationBarAssets.homeIcon,
                    colorFilter: ColorFilter.mode(
                      currentIndex == 0 ? AppColors.onPrimary : AppColors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: '',
                  tooltip: MoviesConstants.home,
                ),

                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppNavigationBarAssets.searchIcon,
                    colorFilter: ColorFilter.mode(
                      currentIndex == 1 ? AppColors.onPrimary : AppColors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: '',
                  tooltip: MoviesConstants.search,
                ),

                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppNavigationBarAssets.exploreIcon,
                    colorFilter: ColorFilter.mode(
                      currentIndex == 2 ? AppColors.onPrimary : AppColors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: '',
                  tooltip: MoviesConstants.browse,
                ),

                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppNavigationBarAssets.profileIcon,
                    colorFilter: ColorFilter.mode(
                      currentIndex == 3 ? AppColors.onPrimary : AppColors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: '',
                  tooltip: MoviesConstants.profile,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
