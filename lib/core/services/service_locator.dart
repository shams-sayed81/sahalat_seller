import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

// Auth Feature
import 'package:sahalat/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:sahalat/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:sahalat/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:sahalat/features/auth/domain/repositories/auth_repository.dart';
import 'package:sahalat/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:sahalat/features/auth/domain/usecases/login_usecase.dart';
import 'package:sahalat/features/auth/domain/usecases/logout_usecase.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';

import 'package:sahalat/features/auth/domain/usecases/register_seller_usecase.dart';
import 'package:sahalat/features/auth/domain/usecases/register_user_usecase.dart';

final GetIt sl = GetIt.instance;

Future<void> setupLocator() async {
  // External
  final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Core Services
  sl.registerLazySingleton<StorageService>(() => StorageService(sl<SharedPreferences>()));

  // ==================== AUTH FEATURE ====================
  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl());
  sl.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSourceImpl(sl<StorageService>()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      localDataSource: sl<AuthLocalDataSource>(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => LogoutUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => RegisterSellerUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => RegisterUserUseCase(sl<AuthRepository>()));

  // Cubits
  sl.registerFactory(
    () => AuthCubit(
      loginUseCase: sl<LoginUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
      getCurrentUserUseCase: sl<GetCurrentUserUseCase>(),
      registerSellerUseCase: sl<RegisterSellerUseCase>(),
      registerUserUseCase: sl<RegisterUserUseCase>(),
    ),
  );
}
