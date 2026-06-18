import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/auth/domain/entities/user_entity.dart';
import 'package:sahalat/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:sahalat/features/auth/domain/usecases/login_usecase.dart';
import 'package:sahalat/features/auth/domain/usecases/logout_usecase.dart';
import 'package:sahalat/features/auth/domain/usecases/register_seller_usecase.dart';
import 'package:sahalat/features/auth/domain/usecases/register_user_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final RegisterSellerUseCase registerSellerUseCase;
  final RegisterUserUseCase registerUserUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
    required this.registerSellerUseCase,
    required this.registerUserUseCase,
  }) : super(AuthInitial());

  Future<void> checkAuthStatus() async {
    try {
      final UserEntity? user = await getCurrentUserUseCase();
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    } catch (e) {
      emit(AuthError('حدث خطأ أثناء التحقق من حالة تسجيل الدخول: ${e.toString()}'));
    }
  }

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final UserEntity user = await loginUseCase(email, password);
      emit(Authenticated(user));
    } catch (e) {
      emit(AuthError('فشل تسجيل الدخول: ${e.toString()}'));
    }
  }

  Future<void> registerSeller(Map<String, dynamic> sellerData) async {
    emit(AuthLoading());
    try {
      final UserEntity user = await registerSellerUseCase(sellerData);
      emit(Authenticated(user));
    } catch (e) {
      emit(AuthError('فشل تسجيل التاجر: ${e.toString()}'));
    }
  }

  Future<void> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final UserEntity user = await registerUserUseCase(name, email, password);
      emit(Authenticated(user));
    } catch (e) {
      emit(AuthError('فشل إنشاء الحساب: ${e.toString()}'));
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());
    try {
      await logoutUseCase();
      emit(Unauthenticated());
    } catch (e) {
      emit(AuthError('حدث خطأ أثناء تسجيل الخروج: ${e.toString()}'));
    }
  }
}
