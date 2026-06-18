import 'package:sahalat/core/services/storage_service.dart';
import 'package:sahalat/features/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearCache();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final StorageService storageService;

  AuthLocalDataSourceImpl(this.storageService);

  @override
  Future<void> cacheUser(UserModel user) async {
    await storageService.saveToken(user.token);
    await storageService.saveRole(user.role);
    await storageService.saveUserData(user.toJson());
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final userData = storageService.getUserData();
    if (userData != null) {
      return UserModel.fromJson(userData);
    }
    return null;
  }

  @override
  Future<void> clearCache() async {
    await storageService.clearSession();
  }
}
