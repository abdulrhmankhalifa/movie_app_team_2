import '../../../../../core/common/utils/base_state.dart';

class UpdateProfileState {
  late BaseState<void> updateProfileResource;
  late BaseState<void> deleteAccountResource;

  UpdateProfileState({
    required this.updateProfileResource,
    required this.deleteAccountResource,
  });

  UpdateProfileState.initial() {
    updateProfileResource = BaseState.initial();
    deleteAccountResource = BaseState.initial();
  }

  UpdateProfileState copyWith({
    BaseState<void>? updateProfileResource,
    BaseState<void>? deleteAccountResource,
  }) {
    return UpdateProfileState(
      updateProfileResource:
          updateProfileResource ?? this.updateProfileResource,
      deleteAccountResource:
          deleteAccountResource ?? this.deleteAccountResource,
    );
  }
}
