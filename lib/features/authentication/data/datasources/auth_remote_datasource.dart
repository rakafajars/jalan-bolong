import '../models/user_model.dart';

/// Remote data source for authentication
/// Handles API calls for authentication
abstract class AuthRemoteDataSource {
  /// Login with email and password
  Future<UserModel> login({required String email, required String password});

  /// Register new user
  Future<UserModel> register({
    required String email,
    required String password,
    required String name,
  });

  /// Logout current user
  Future<void> logout();

  /// Get current user from server
  Future<UserModel> getCurrentUser();
}

/// Implementation of AuthRemoteDataSource
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  // final http.Client client;
  // final String baseUrl;

  // AuthRemoteDataSourceImpl({
  //   required this.client,
  //   required this.baseUrl,
  // });

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    // TODO: Implement API call
    throw UnimplementedError();
  }

  @override
  Future<UserModel> register({
    required String email,
    required String password,
    required String name,
  }) async {
    // TODO: Implement API call
    throw UnimplementedError();
  }

  @override
  Future<void> logout() async {
    // TODO: Implement API call
    throw UnimplementedError();
  }

  @override
  Future<UserModel> getCurrentUser() async {
    // TODO: Implement API call
    throw UnimplementedError();
  }
}
