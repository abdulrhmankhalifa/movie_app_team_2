import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/authentication/ui/update_profile/cubit/update_profile_cubit.dart';
import 'package:movies_app/features/authentication/ui/update_profile/cubit/update_profile_state.dart';
import 'package:movies_app/features/authentication/ui/update_profile/widgets/avatar_option.dart';

import '../../../../core/assets/auth_assets.dart';
import '../../../../core/common/widgets/custom_elevated_button.dart';
import '../../../../core/constants/authentication_constants.dart';
import '../../../../core/di/di.dart';
import '../../../../core/routes/app_router.dart';
import '../../domain/entity/user_model.dart';
import '../widgets/custom_text_form_field.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final UpdateProfileCubit _updateProfileCubit = getIt();
  int selectedAvatar = int.parse(UserModel.user.avatar);
  late final TextEditingController nameEditingController;
  late final TextEditingController phoneNumberEditingController;

  final List<String> avatars = AuthAssets.avatars;

  int _getAvatarIndex(String avatarStr) {
    final parsed = int.tryParse(avatarStr);
    if (parsed != null && parsed >= 0 && parsed < avatars.length) {
      return parsed;
    }
    final index = avatars.indexOf(avatarStr);
    if (index != -1) {
      return index;
    }
    return 0;
  }

  @override
  void initState() {
    super.initState();
    selectedAvatar = _getAvatarIndex(UserModel.user.avatar);
    nameEditingController = TextEditingController(text: UserModel.user.name);
    phoneNumberEditingController = TextEditingController(
      text: UserModel.user.phoneNumber,
    );

    nameEditingController.addListener(_onFieldChanged);
    phoneNumberEditingController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() {
    setState(() {});
  }

  bool get isDataChanged {
    final nameChanged =
        nameEditingController.text.trim() != UserModel.user.name.trim();
    final phoneChanged =
        phoneNumberEditingController.text.trim() !=
        UserModel.user.phoneNumber.trim();
    final avatarChanged =
        selectedAvatar != _getAvatarIndex(UserModel.user.avatar);
    return nameChanged || phoneChanged || avatarChanged;
  }

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;

    return MultiBlocListener(
      listeners: [
        BlocListener<UpdateProfileCubit, UpdateProfileState>(
          bloc: _updateProfileCubit,
          listener: (context, state) {
            if (state.updateProfileResource.hasError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.updateProfileResource.errorMessage),
                ),
              );
            } else if (state.updateProfileResource.isSuccess) {
              setState(() {});
            }
          },
        ),
        BlocListener<UpdateProfileCubit, UpdateProfileState>(
          bloc: _updateProfileCubit,
          listener: (context, state) {
            if (state.deleteAccountResource.hasError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.deleteAccountResource.errorMessage),
                ),
              );
            } else if (state.deleteAccountResource.isSuccess) {
              Navigator.pushReplacement(context, AppRouter.loginScreen);
            }
          },
        ),
      ],
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text(AuthHardCoded.pickAvatar),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context, true);
            },
          ),
        ),
        body: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  children: [
                    SizedBox(height: heightQuery * 0.038),
                    // Profile Avatar Section
                    Center(
                      child: GestureDetector(
                        onTap: openAvatarPicker,
                        child: Container(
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
                      ),
                    ),

                    SizedBox(height: heightQuery * 0.036),

                    // Input Form Fields
                    CustomTextFormField(
                      icon: const Icon(Icons.person, size: 30),
                      controller: nameEditingController,
                    ),
                    SizedBox(height: heightQuery * 0.021),
                    CustomTextFormField(
                      icon: const Icon(Icons.phone_rounded, size: 30),
                      controller: phoneNumberEditingController,
                    ),

                    // 👈 This pushes the buttons to the bottom when space is available
                    const Spacer(),

                    // Action Buttons Section
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child:
                          BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
                            bloc: _updateProfileCubit,
                            builder: (context, state) {
                              return Column(
                                children: [
                                  CustomElevatedButton(
                                    onPressed: () {
                                      _updateProfileCubit.deleteAccount(
                                        id: UserModel.user.id,
                                      );
                                    },
                                    text: AuthHardCoded.deleteAccount,
                                    bottomColor: AppColors.red,
                                    textColor: AppColors.white,
                                  ),
                                  SizedBox(height: heightQuery * 0.021),
                                  CustomElevatedButton(
                                    onPressed:
                                        state.updateProfileResource.isLoading ||
                                            isDataChanged &&
                                                !state
                                                    .updateProfileResource
                                                    .isLoading
                                        ? () {
                                            _updateProfileCubit.updateProfile(
                                              name: nameEditingController.text
                                                  .trim(),
                                              phoneNumber:
                                                  phoneNumberEditingController
                                                      .text
                                                      .trim(),
                                              avatar: selectedAvatar.toString(),
                                            );
                                          }
                                        : null,
                                    text: AuthHardCoded.updateData,
                                  ),
                                ],
                              );
                            },
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
                    AuthHardCoded.pickAvatar,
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
                        final isSelected = index == selectedAvatar;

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

  @override
  void dispose() {
    nameEditingController.removeListener(_onFieldChanged);
    phoneNumberEditingController.removeListener(_onFieldChanged);
    nameEditingController.dispose();
    phoneNumberEditingController.dispose();
    _updateProfileCubit.close();
    super.dispose();
  }
}
