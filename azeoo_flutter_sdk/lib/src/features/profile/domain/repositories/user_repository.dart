import '../../../../core/errors/failures.dart';
import '../../../../core/utils/either.dart';
import '../entities/user.dart';

/// Repository interface for user operations
abstract class UserRepository {
  /// Fetches user profile from remote API
  Future<Either<Failure, User>> getUserProfile(String userId);

  /// Caches user profile locally
  Future<Either<Failure, void>> cacheUserProfile(User user);

  /// Retrieves cached user profile
  Future<Either<Failure, User?>> getCachedUserProfile(String userId);
}



