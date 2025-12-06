import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

/// Remote data source for user data from API
abstract class UserRemoteDataSource {
  Future<UserModel> getUserProfile(String userId);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiClient apiClient;

  UserRemoteDataSourceImpl(this.apiClient);

  @override
  Future<UserModel> getUserProfile(String userId) async {
    try {
      // Update userId in headers
      apiClient.updateUserId(userId);
      
      // Make API request
      final response = await apiClient.get('/users/me');
      
      if (response.data == null) {
        throw ServerException('No data received from server');
      }

      return UserModel.fromJson(response.data as Map<String, dynamic>);
    } on AppException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to fetch user profile: $e');
    }
  }
}



