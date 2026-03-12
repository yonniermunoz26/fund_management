class Result<T, E extends BackError> {
  final T? data;
  final E? error;

  const Result({this.data, this.error});

  bool get isSuccess => data != null;
  bool get isError => error != null;

  R when<R>({
    required R Function(T data) onSuccess,
    required R Function(E error) onError,
  }) {
    if (isSuccess) {
      return onSuccess(data!);
    } else if (isError) {
      return onError(error!);
    } else {
      throw Exception('Result must have either data or error');
    }
  }
}

class Error<T, E extends BackError> extends Result<T, E> {
  const Error(E error) : super(error: error);
}

class Success<T, E extends BackError> extends Result<T, E> {
  const Success(T data) : super(data: data);
}

class BackError {
  final String message;
  final int code;

  const BackError({required this.message, required this.code});
}

typedef FutureResult<T> = Future<Result<T, BackError>>;
typedef FutureResultList<T> = Future<Result<List<T>, BackError>>;
