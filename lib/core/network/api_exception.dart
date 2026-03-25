class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  const NetworkException(super.message);
}

class TimeoutException extends ApiException {
  const TimeoutException(super.message);
}

class ServerException extends ApiException {
  const ServerException(super.message, {super.statusCode});
}

class ResponseFormatException extends ApiException {
  const ResponseFormatException(super.message);
}

class UnauthorizedException extends ApiException {
  const UnauthorizedException(super.message, {super.statusCode});
}
