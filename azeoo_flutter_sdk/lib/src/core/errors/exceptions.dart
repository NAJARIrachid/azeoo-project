/// Base class for all exceptions in the application
abstract class AppException implements Exception {
  final String message;
  
  const AppException(this.message);
  
  @override
  String toString() => message;
}

/// Server exception - when API returns an error response
class ServerException extends AppException {
  final int? statusCode;
  
  const ServerException(super.message, {this.statusCode});
}

/// Network exception - when network request fails
class NetworkException extends AppException {
  const NetworkException(super.message);
}

/// Cache exception - when local storage operations fail
class CacheException extends AppException {
  const CacheException(super.message);
}



