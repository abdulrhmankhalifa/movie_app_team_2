// ignore_for_file: void_checks

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/authentication/domain/usecases/delete_account_usecase.dart';
import 'package:movies_app/features/authentication/domain/usecases/update_profile_usecase.dart';
import 'package:movies_app/features/authentication/ui/update_profile/cubit/update_profile_state.dart';

import '../../../../../core/common/utils/base_state.dart';
import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/colors.dart';

@injectable
class UpdateProfileCubit extends Cubit<UpdateProfileState> {
  final UpdateProfileUsecase _updateProfileUsecase;
  final DeleteAccountUsecase _deleteAccountUsecase;

  UpdateProfileCubit(this._updateProfileUsecase, this._deleteAccountUsecase)
    : super(UpdateProfileState.initial());

  Future<void> updateProfile({
    required String name,
    required String phoneNumber,
    required String avatar,
  }) async {
    emit(state.copyWith(updateProfileResource: BaseState.loading()));
    try {
      final user = await _updateProfileUsecase.call(
        name: name,
        phoneNumber: phoneNumber,
        avatar: avatar,
      );
      if (user) {
        emit(
          state.copyWith(updateProfileResource: BaseState.success(data: user)),
        );
        Fluttertoast.showToast(
          msg: AppConstants.profileUpdated,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
          fontSize: 16,
        );
      } else {
        emit(
          state.copyWith(
            updateProfileResource: BaseState.error(
              errorMessage: AppConstants.profileUpdateFailed,
            ),
          ),
        );
        Fluttertoast.showToast(
          msg: AppConstants.profileUpdateFailed,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.red,
          textColor: AppColors.white,
          fontSize: 16,
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          updateProfileResource: BaseState.error(errorMessage: e.toString()),
        ),
      );
      Fluttertoast.showToast(
        msg: AppConstants.profileUpdateFailed,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        fontSize: 16,
      );
    }
  }

  Future<void> deleteAccount({
    required String id,
    required AuthCredential credential,
  }) async {
    emit(state.copyWith(deleteAccountResource: BaseState.loading()));
    try {
      final user = await _deleteAccountUsecase.call(
        id: id,
        credential: credential,
      );
      if (user) {
        emit(
          state.copyWith(deleteAccountResource: BaseState.success(data: user)),
        );
      } else {
        emit(
          state.copyWith(
            deleteAccountResource: BaseState.error(
              errorMessage: AppConstants.accountDeleteFailed,
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          deleteAccountResource: BaseState.error(errorMessage: e.toString()),
        ),
      );
    }
  }
}
