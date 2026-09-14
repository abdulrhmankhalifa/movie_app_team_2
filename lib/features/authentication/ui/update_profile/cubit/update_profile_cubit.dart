import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/authentication/domain/usecases/delete_account_usecase.dart';
import 'package:movies_app/features/authentication/domain/usecases/update_profile_usecase.dart';
import 'package:movies_app/features/authentication/ui/update_profile/cubit/update_profile_state.dart';

import '../../../../common/utils/resource.dart';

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
    emit(state.copyWith(updateProfileResource: Resource.loading()));
    try {
      final user = await _updateProfileUsecase.call(
        name: name,
        phoneNumber: phoneNumber,
        avatar: avatar,
      );
      if (user) {
        emit(
          state.copyWith(updateProfileResource: Resource.success(data: user)),
        );
      } else {
        emit(
          state.copyWith(
            updateProfileResource: Resource.error(
              errorMessage:
                  'Update Profile failed. Please check your credentials.',
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          updateProfileResource: Resource.error(errorMessage: e.toString()),
        ),
      );
    }
  }

  Future<void> deleteAccount({required String id}) async {
    emit(state.copyWith(deleteAccountResource: Resource.loading()));
    try {
      final user = await _deleteAccountUsecase.call(id: id);
      if (user) {
        emit(
          state.copyWith(deleteAccountResource: Resource.success(data: user)),
        );
      } else {
        emit(
          state.copyWith(
            deleteAccountResource: Resource.error(
              errorMessage:
                  'Delete Profile failed. Please check your credentials.',
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          deleteAccountResource: Resource.error(errorMessage: e.toString()),
        ),
      );
    }
  }
}
