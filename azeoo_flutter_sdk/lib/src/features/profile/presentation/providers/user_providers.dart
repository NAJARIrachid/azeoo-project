import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/utils/either.dart';
import '../../data/datasources/user_local_data_source.dart';
import '../../data/datasources/user_remote_data_source.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';

/// Provider for userId (can be overridden when embedding the SDK)
final userIdProvider = StateProvider<String?>((ref) => null);

/// Provider for ApiClient (initialized with userId when available)
final apiClientProvider = Provider<ApiClient>((ref) {
  final userId = ref.watch(userIdProvider);
  return ApiClient(userId: userId);
});

/// Provider for UserRemoteDataSource
final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return UserRemoteDataSourceImpl(apiClient);
});

/// Provider for UserLocalDataSource
final userLocalDataSourceProvider = Provider<UserLocalDataSource>((ref) {
  return UserLocalDataSourceImpl();
});

/// Provider for UserRepository
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final remoteDataSource = ref.watch(userRemoteDataSourceProvider);
  final localDataSource = ref.watch(userLocalDataSourceProvider);
  return UserRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
});

/// Provider for fetching user profile
final userProfileProvider = FutureProvider.autoDispose.family<User, String>(
  (ref, userId) async {
    final repository = ref.watch(userRepositoryProvider);
    final result = await repository.getUserProfile(userId);
    
    return result.fold(
      (failure) => throw failure,
      (user) => user,
    );
  },
);

/// Provider that automatically fetches profile for current userId
final currentUserProfileProvider = FutureProvider.autoDispose<User?>((ref) async {
  final userId = ref.watch(userIdProvider);
  
  if (userId == null || userId.isEmpty) {
    return null;
  }

  final repository = ref.watch(userRepositoryProvider);
  final result = await repository.getUserProfile(userId);
  
  return result.fold(
    (failure) => throw failure,
    (user) => user,
  );
});



