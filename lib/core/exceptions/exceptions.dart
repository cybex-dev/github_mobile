abstract class GHException implements Exception {
  final String? message;

  const GHException({this.message});

  @override
  String toString() {
    return message ?? 'No message for this exception: $runtimeType';
  }
}

class ServerException extends GHException {
  final int? statusCode;
  const ServerException({super.message, this.statusCode});

  @override
  String toString() {
    return message ?? 'No message for this ServerException: $runtimeType';
  }
}

class DatabaseException extends GHException {
  final int? statusCode;
  const DatabaseException({super.message, this.statusCode});

  @override
  String toString() {
    return message ?? 'No message for this DatabaseException: $runtimeType';
  }
}
