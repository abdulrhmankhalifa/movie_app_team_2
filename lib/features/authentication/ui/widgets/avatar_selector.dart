import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/auth_assets.dart';
import 'package:movies_app/core/theme/app_theme.dart';

class AvatarSelector extends StatefulWidget {
  int selectedAvatar;
  AvatarSelector({super.key, required this.selectedAvatar});

  @override
  State<AvatarSelector> createState() => _AvatarSelectorState();
}

class _AvatarSelectorState extends State<AvatarSelector> {
  final List<String> avatars = [
    AuthAssets.profileImage1,
    AuthAssets.profileImage2,
    AuthAssets.profileImage3,
    AuthAssets.profileImage4,
    AuthAssets.profileImage5,
    AuthAssets.profileImage6,
    AuthAssets.profileImage7,
    AuthAssets.profileImage8,
    AuthAssets.profileImage9,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.17,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAvatar(widget.selectedAvatar - 1),

              _buildAvatar(widget.selectedAvatar),

              _buildAvatar(widget.selectedAvatar + 1),
            ],
          ),
        ),

        const SizedBox(height: 10),

        Text('Avatar', style: AppTheme.appTheme.textTheme.labelMedium),
      ],
    );
  }

  Widget _buildAvatar(int index) {
    if (index < 0 || index >= avatars.length) {
      return const SizedBox(width: 90);
    }

    final bool isSelected = index == widget.selectedAvatar;

    return GestureDetector(
      onTap: () {
        setState(() {
          widget.selectedAvatar = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,

        margin: const EdgeInsets.symmetric(horizontal: 8),

        width: isSelected
            ? MediaQuery.of(context).size.width * 0.367
            : MediaQuery.of(context).size.width * 0.218,
        height: isSelected
            ? MediaQuery.of(context).size.height * 0.17
            : MediaQuery.of(context).size.height * 0.10,

        child: ClipOval(child: Image.asset(avatars[index], fit: BoxFit.cover)),
      ),
    );
  }
}
