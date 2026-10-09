class BaseState<T> {
  String errorMessage = '';

  T? data;

  Status status = Status.initial;

  bool get isLoading => status == Status.loading;
  bool get hasError => status == Status.error;

  bool get isSuccess => status == Status.success;

  BaseState.initial();

  BaseState.loading({this.errorMessage = '', this.data}) {
    status = Status.loading;
  }

  BaseState.success({this.errorMessage = '', this.data}) {
    status = Status.success;
  }

  BaseState.error({this.errorMessage = '', this.data}) {
    status = Status.error;
  }
}

enum Status { initial, loading, success, error }
