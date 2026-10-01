import 'package:dio/dio.dart';

import '../../../features/network/api_result/api_resulte.dart';

FailureApiResult<T> handleDioError<T>(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.connectionError:
      return FailureApiResult(NetworkError());

    case DioExceptionType.badResponse:
      var json = e.response?.data as Map?;
      return FailureApiResult(ServerError(message: json?["message"]));

    default:
      return FailureApiResult(ServerError());
  }
}
