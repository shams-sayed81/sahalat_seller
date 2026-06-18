import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterSellerUseCase {
  final AuthRepository repository;

  RegisterSellerUseCase(this.repository);

  Future<UserEntity> call(Map<String, dynamic> sellerData) {
    return repository.registerSeller(sellerData);
  }
}
