import 'package:sahalat/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:sahalat/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:sahalat/features/auth/data/models/user_model.dart';
import 'package:sahalat/features/auth/domain/entities/user_entity.dart';
import 'package:sahalat/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<UserEntity> login(String email, String password) async {
    final UserModel user = await remoteDataSource.login(email, password);
    await localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<void> logout() async {
    await localDataSource.clearCache();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    return await localDataSource.getCachedUser();
  }

  @override
  Future<UserEntity> registerSeller(Map<String, dynamic> sellerData) async {
    final UserModel user = await remoteDataSource.registerSeller(sellerData);
    await localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<UserEntity> registerUser(String name, String email, String password) async {
    final UserModel user = await remoteDataSource.registerUser(name, email, password);
    await localDataSource.cacheUser(user);
    return user;
  }
}
