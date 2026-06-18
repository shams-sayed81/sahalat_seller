class AppConstants {
  static const String appName = 'سهالات';

  // Local Storage Keys
  static const String keyUserToken = 'sahalat_user_token';
  static const String keyUserRole = 'sahalat_user_role';
  static const String keyUserData = 'sahalat_user_data';

  // Categories
  static const List<String> categories = [
    'الكل',
    'الملابس',
    'الإلكترونيات',
    'المنزل والحديقة',
    'العطور والتجميل',
    'الإكسسوارات',
  ];

  // API/Database simulation delay
  static const Duration mockDelay = Duration(milliseconds: 1200);
}
