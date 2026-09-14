import '../../../../common/utils/resource.dart';

class UpdateProfileState {
  late Resource<void> updateProfileResource;
  late Resource<void> deleteAccountResource;

  UpdateProfileState({
    required this.updateProfileResource,
    required this.deleteAccountResource,
  });

  UpdateProfileState.initial() {
    updateProfileResource = Resource.initial();
    deleteAccountResource = Resource.initial();
  }

  UpdateProfileState copyWith({
    Resource<void>? updateProfileResource,
    Resource<void>? deleteAccountResource,
  }) {
    return UpdateProfileState(
      updateProfileResource:
          updateProfileResource ?? this.updateProfileResource,
      deleteAccountResource:
          deleteAccountResource ?? this.deleteAccountResource,
    );
  }
}
