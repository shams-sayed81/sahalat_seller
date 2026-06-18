import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String token;
  final String role; // 'admin' | 'seller' | 'user'

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
    required this.role,
  });

  @override
  List<Object?> get props => [id, name, email, token, role];
}
