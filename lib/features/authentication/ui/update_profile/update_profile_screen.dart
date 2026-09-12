import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/authentication/ui/update_profile/widgets/avatar_option.dart';

import '../../../../core/assets/auth_assets.dart';
import '../../../common/widgets/custom_elevated_button.dart';
import '../../widget/custom_text_form_field.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  int selectedAvatar = 1;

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
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;
    final TextEditingController nameEditingController = TextEditingController(
      text: 'John Safwat',
    );
    final TextEditingController phoneNumberEditingController =
        TextEditingController(text: '01000000000');

    return Scaffold(
      appBar: AppBar(
        title: Text('pick avatar'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: heightQuery * 0.038),
        child: Column(
          children: [
            Center(
              child: GestureDetector(
                onTap: openAvatarPicker,

                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width * 0.34,
                      height: MediaQuery.of(context).size.height * 0.16,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFA8D8E8),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          avatars[selectedAvatar],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: heightQuery * 0.036),
            CustomTextFormField(
              icon: Icon(Icons.person, size: 30),
              controller: nameEditingController,
            ),
            SizedBox(height: heightQuery * 0.021),
            CustomTextFormField(
              icon: Icon(Icons.phone_rounded, size: 30),
              controller: phoneNumberEditingController,
            ),
            const Spacer(),
            CustomElevatedButton(
              text: 'Delete Account',
              bottomColor: AppColors.red,
              textColor: AppColors.white,
            ),
            SizedBox(height: heightQuery * 0.021),
            CustomElevatedButton(text: 'Update Data'),
          ],
        ),
      ),
    );
  }

  void openAvatarPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            return Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.gray,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  const Text(
                    'Pick Avatar',
                    style: TextStyle(
                      color: AppColors.onPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.gray,
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: avatars.length,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1,
                          ),

                      itemBuilder: (context, index) {
                        final avatar = avatars[index];

                        final isSelected = avatar == selectedAvatar;

                        return AvatarOption(
                          imagePath: avatar,

                          isSelected: isSelected,

                          onTap: () {
                            setSheetState(() {
                              selectedAvatar = index;
                            });

                            setState(() {
                              selectedAvatar = index;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
