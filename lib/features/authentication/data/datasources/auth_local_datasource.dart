import '../models/user_model.dart';

/// Local data source for authentication
/// Handles local storage operations
abstract class AuthLocalDataSource {
  /// Cache user data
  Future<void> cacheUser(UserModel user);

  /// Get cached user
  Future<UserModel?> getCachedUser();

  /// Clear cached user
  Future<void> clearCache();

  /// Check if user is logged in
  Future<bool> isLoggedIn();
}

/// Implementation of AuthLocalDataSource
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  // final SharedPreferences sharedPreferences;

  // static const cachedUserKey = 'CACHED_USER';

  // AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> cacheUser(UserModel user) async {
    // TODO: Implement local caching
    throw UnimplementedError();
  }

  @override
  Future<UserModel?> getCachedUser() async {
    // TODO: Implement getting cached user
    throw UnimplementedError();
  }

  @override
  Future<void> clearCache() async {
    // TODO: Implement clearing cache
    throw UnimplementedError();
  }

  @override
  Future<bool> isLoggedIn() async {
    // TODO: Implement login check
    throw UnimplementedError();
  }
}
