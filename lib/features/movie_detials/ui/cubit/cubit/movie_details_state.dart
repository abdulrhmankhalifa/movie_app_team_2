part of 'movie_details_cubit.dart';

@immutable
sealed class MovieDetailsState {}

final class MovieDetailsInitial extends MovieDetailsState {}

final class MovieDetailsLoading extends MovieDetailsState {}

final class MovieDetailsSuccess extends MovieDetailsState {
  final MovieDetailsEntity movieDetailsEntity;
  MovieDetailsSuccess({required this.movieDetailsEntity});
}

final class MovieDetailsFailure extends MovieDetailsState {
  final String messageError;
  MovieDetailsFailure({required this.messageError});
}
