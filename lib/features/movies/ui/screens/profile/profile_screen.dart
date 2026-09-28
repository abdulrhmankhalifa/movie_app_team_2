import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/home_assets.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/features/authentication/data/firebase_auth_service.dart';

import '../../../../../core/assets/auth_assets.dart';
import '../../../../../core/routes/app_router.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../authentication/domain/entity/user_model.dart';
import '../../../../network/model/response/movie_details/movie_details_dm.dart';
import '../../../data/repository/home_repository/data_sources/offline_data_source/history_offline_data_source_impl.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  var userAvatar = int.parse(UserModel.user.avatar);
  var userName = UserModel.user.name;
  final List<String> avatars = AuthAssets.avatars;

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              SizedBox(height: heightQuery * 0.03),
              _buildProfileSection(widthQuery, heightQuery),
              SizedBox(height: heightQuery * 0.012),
              _buildEditProfileSection(widthQuery, heightQuery),
              SizedBox(height: heightQuery * 0.02),
              _buildTabBarSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabBarSection() {
    return Expanded(
      child: Column(
        children: [
          TabBar(
            indicatorColor: AppColors.onPrimary,
            indicatorWeight: 2.0,
            indicatorSize: TabBarIndicatorSize.tab,
            labelStyle: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
              color: AppColors.white,
            ),
            unselectedLabelColor: AppColors.white,
            tabs: const [
              Tab(
                icon: Icon(
                  Icons.format_list_bulleted_rounded,
                  color: AppColors.onPrimary,
                ),
                text: 'Watch List',
              ),
              Tab(
                icon: Icon(Icons.folder, color: AppColors.onPrimary),
                text: 'History',
              ),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                Center(child: Image.asset(HomeAssets.popCorn)),
                Center(
                  child: Text(
                    'History',
                    style: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection(double widthQuery, double heightQuery) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widthQuery * 0.055,
        vertical: heightQuery * 0.025,
      ),
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: widthQuery * 0.27,
                height: heightQuery * 0.12,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFA8D8E8),
                ),
                child: ClipOval(
                  child: Image.asset(avatars[userAvatar], fit: BoxFit.cover),
                ),
              ),
              SizedBox(height: heightQuery * 0.017),
              SizedBox(
                width: widthQuery * 0.27,
                child: Text(
                  userName,
                  style: AppTheme.appTheme.textTheme.titleLarge!.copyWith(
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(width: widthQuery * 0.08),
          Column(
            children: [
              Text('12', style: AppTheme.appTheme.textTheme.titleLarge),
              SizedBox(height: heightQuery * 0.021),
              Text('Wish List', style: AppTheme.appTheme.textTheme.titleLarge),
            ],
          ),
          SizedBox(width: widthQuery * 0.08),
          Column(
            children: [
              Text('10', style: AppTheme.appTheme.textTheme.titleLarge),
              SizedBox(height: heightQuery * 0.021),
              Text('History', style: AppTheme.appTheme.textTheme.titleLarge),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEditProfileSection(double widthQuery, double heightQuery) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widthQuery * 0.037),
      child: Row(
        children: [
          SizedBox(
            width: widthQuery * 0.58,
            height: heightQuery * 0.06,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.onPrimary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                Navigator.push(context, AppRouter.updateProfile);
              },
              child: Text(
                'Edit Profile',
                style: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          SizedBox(width: widthQuery * 0.023),
          SizedBox(
            width: widthQuery * 0.31,
            height: heightQuery * 0.06,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.red,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                FirebaseAuthService.logout(context);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Exit',
                    style: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(width: widthQuery * 0.014),
                  Icon(Icons.exit_to_app, color: AppColors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
