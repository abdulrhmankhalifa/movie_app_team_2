part of 'profile_cubit.dart';

@immutable
abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileHistoryLoading extends ProfileState {}

class ProfileHistorySuccess extends ProfileState {
  final List<MovieEntity> movies;
  ProfileHistorySuccess(this.movies);
}

class ProfileHistoryError extends ProfileState {
  final String message;
  ProfileHistoryError(this.message);
}
