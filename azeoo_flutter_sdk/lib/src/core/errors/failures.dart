/// Base class for all failures in the application
abstract class Failure {
  final String message;
  
  const Failure(this.message);
  
  @override
  String toString() => message;
}

/// Server failure - when API returns an error
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Network failure - when there's no internet connection
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Cache failure - when local storage operations fail
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Unknown failure - for unexpected errors
class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}



