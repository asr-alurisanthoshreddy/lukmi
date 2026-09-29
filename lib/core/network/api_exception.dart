class ApiException implements Exception {
  final String message;
  final String? code;

  ApiException(this.message, [this.code]);

  @override
  String toString() => 'ApiException: $message [Code: $code]';
}

class NetworkError extends ApiException {
  NetworkError([String? message]) : super(message ?? 'No Internet connection.');
}

class TimeoutError extends ApiException {
  TimeoutError([String? message]) : super(message ?? 'Connection timed out.');
}

class ServerError extends ApiException {
  ServerError([String? message]) : super(message ?? 'Internal server error occurred.');
}
