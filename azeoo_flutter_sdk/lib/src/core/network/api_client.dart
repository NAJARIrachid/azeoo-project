import 'package:dio/dio.dart';
import '../errors/exceptions.dart';

/// API Client for making HTTP requests to AZEOO API
class ApiClient {
  static const String baseUrl = 'https://api.azeoo.dev/v1';
  static const String authorizationToken = 
      'Bearer api_474758da8532e795f63bc4e5e6beca7298379993f65bb861f2e8e13c352cc4dcebcc3b10961a5c369edb05fbc0b0053cf63df1c53d9ddd7e4e5d680beb514d20';

  late final Dio _dio;

  ApiClient({String? userId}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept-Language': 'fr-FR',
          'Authorization': authorizationToken,
          if (userId != null) 'X-User-Id': userId,
        },
      ),
    );

    // Add interceptors for error handling
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          if (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.sendTimeout) {
            return handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                error: NetworkException('Connection timeout'),
              ),
            );
          }

          if (error.type == DioExceptionType.connectionError) {
            return handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                error: NetworkException('No internet connection'),
              ),
            );
          }

          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            final message = error.response!.data?['message'] ?? 
                          error.response!.statusMessage ?? 
                          'Server error occurred';
            return handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                error: ServerException(message, statusCode: statusCode),
                response: error.response,
              ),
            );
          }

          return handler.next(error);
        },
      ),
    );
  }

  /// Update userId in headers
  void updateUserId(String userId) {
    _dio.options.headers['X-User-Id'] = userId;
  }

  /// GET request
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      if (e.error is AppException) {
        throw e.error as AppException;
      }
      throw NetworkException('Failed to fetch data: ${e.message}');
    } catch (e) {
      throw NetworkException('Unexpected error: $e');
    }
  }

  /// POST request
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      if (e.error is AppException) {
        throw e.error as AppException;
      }
      throw NetworkException('Failed to post data: ${e.message}');
    } catch (e) {
      throw NetworkException('Unexpected error: $e');
    }
  }
}

