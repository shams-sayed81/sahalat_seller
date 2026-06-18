import 'package:sahalat/core/constants/constants.dart';
import 'package:sahalat/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> registerSeller(Map<String, dynamic> sellerData);
  Future<UserModel> registerUser(String name, String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(AppConstants.mockDelay);

    final normalizedEmail = email.trim().toLowerCase();

    if (normalizedEmail == 'admin@sahalat.com') {
      return const UserModel(
        id: 'admin_1',
        name: 'مدير النظام',
        email: 'admin@sahalat.com',
        token: 'mock_admin_token_xyz123',
        role: 'admin',
      );
    } else if (normalizedEmail == 'seller@sahalat.com') {
      return const UserModel(
        id: 'seller_1',
        name: 'متجر الأمل',
        email: 'seller@sahalat.com',
        token: 'mock_seller_token_abc456',
        role: 'seller',
      );
    } else if (normalizedEmail == 'feed@sahalat.com') {
      return const UserModel(
        id: 'feed_1',
        name: 'شركة الأعلاف المتميزة',
        email: 'feed@sahalat.com',
        token: 'mock_feed_token_xyz987',
        role: 'seller',
      );
    } else if (normalizedEmail == 'clinic@sahalat.com') {
      return const UserModel(
        id: 'clinic_1',
        name: 'عيادة الشفاء البيطرية',
        email: 'clinic@sahalat.com',
        token: 'mock_clinic_token_123',
        role: 'seller',
      );
    } else if (normalizedEmail == 'mobile_clinic@sahalat.com') {
      return const UserModel(
        id: 'mobile_clinic_1',
        name: 'العيادة البيطرية المتنقلة السريعة',
        email: 'mobile_clinic@sahalat.com',
        token: 'mock_mobile_clinic_token_456',
        role: 'seller',
      );
    } else if (normalizedEmail == 'equipment@sahalat.com') {
      return const UserModel(
        id: 'equipment_1',
        name: 'شركة الوفاق للمعدات',
        email: 'equipment@sahalat.com',
        token: 'mock_equipment_token_789',
        role: 'seller',
      );
    } else if (normalizedEmail == 'agri@sahalat.com') {
      return const UserModel(
        id: 'agri_1',
        name: 'شركة نماء للأدوات الزراعية',
        email: 'agri@sahalat.com',
        token: 'mock_agri_token_012',
        role: 'seller',
      );
    } else if (normalizedEmail == 'doctor@sahalat.com') {
      return const UserModel(
        id: 'doctor_1',
        name: 'عيادة د. محمد البيطرية',
        email: 'doctor@sahalat.com',
        token: 'mock_doctor_token_345',
        role: 'seller',
      );
    } else if (normalizedEmail == 'other@sahalat.com') {
      return const UserModel(
        id: 'other_1',
        name: 'مؤسسة الخدمات العامة',
        email: 'other@sahalat.com',
        token: 'mock_other_token_678',
        role: 'seller',
      );
    } else if (normalizedEmail == 'user@sahalat.com') {
      return const UserModel(
        id: 'user_1',
        name: 'أحمد علي',
        email: 'user@sahalat.com',
        token: 'mock_user_token_qwe789',
        role: 'user',
      );
    } else {
      // Mock successful login for any email with a generic user role
      return UserModel(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: email.split('@').first,
        email: email,
        token: 'mock_user_token_${DateTime.now().millisecondsSinceEpoch}',
        role: 'user',
      );
    }
  }

  @override
  Future<UserModel> registerSeller(Map<String, dynamic> sellerData) async {
    await Future.delayed(AppConstants.mockDelay);

    final email = sellerData['email'] as String? ?? 'seller@sahalat.com';
    final storeName = sellerData['storeName'] as String? ?? 'متجر جديد';

    return UserModel(
      id: 'seller_${DateTime.now().millisecondsSinceEpoch}',
      name: storeName,
      email: email,
      token: 'mock_seller_token_${DateTime.now().millisecondsSinceEpoch}',
      role: 'seller',
    );
  }

  @override
  Future<UserModel> registerUser(String name, String email, String password) async {
    await Future.delayed(AppConstants.mockDelay);

    return UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      token: 'mock_user_token_${DateTime.now().millisecondsSinceEpoch}',
      role: 'user',
    );
  }
}
