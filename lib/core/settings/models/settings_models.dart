class WorkingHours {
  final String day;
  final String openTime;
  final String closeTime;
  final bool isOpen;

  const WorkingHours({
    required this.day,
    required this.openTime,
    required this.closeTime,
    required this.isOpen,
  });

  WorkingHours copyWith({String? openTime, String? closeTime, bool? isOpen}) =>
      WorkingHours(
        day: day,
        openTime: openTime ?? this.openTime,
        closeTime: closeTime ?? this.closeTime,
        isOpen: isOpen ?? this.isOpen,
      );
}

class PaymentMethod {
  final String id;
  final String name;
  final String description;
  final String iconPath; // emoji fallback
  final bool isEnabled;

  const PaymentMethod({
    required this.id,
    required this.name,
    required this.description,
    required this.iconPath,
    required this.isEnabled,
  });

  PaymentMethod copyWith({bool? isEnabled}) => PaymentMethod(
        id: id,
        name: name,
        description: description,
        iconPath: iconPath,
        isEnabled: isEnabled ?? this.isEnabled,
      );
}

class StoreSettings {
  // Profile
  final String storeName;
  final String businessType;
  final String email;
  final String phone;
  final String address;
  final String city;
  final String district;

  // Business info
  final String sfdaLicense;
  final String pharmacistName;
  final String pharmacistLicense;
  final String commercialRegNo;
  final String vatNumber;

  // Working hours
  final List<WorkingHours> workingHours;

  // Coverage
  final List<String> coverageAreas;

  // Payment methods
  final List<PaymentMethod> paymentMethods;
  final String hyperPayEntityId;
  final String hyperPayToken;

  const StoreSettings({
    required this.storeName,
    required this.businessType,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.district,
    required this.sfdaLicense,
    required this.pharmacistName,
    required this.pharmacistLicense,
    required this.commercialRegNo,
    required this.vatNumber,
    required this.workingHours,
    required this.coverageAreas,
    required this.paymentMethods,
    required this.hyperPayEntityId,
    required this.hyperPayToken,
  });

  StoreSettings copyWith({
    String? storeName,
    String? businessType,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? district,
    String? sfdaLicense,
    String? pharmacistName,
    String? pharmacistLicense,
    String? commercialRegNo,
    String? vatNumber,
    List<WorkingHours>? workingHours,
    List<String>? coverageAreas,
    List<PaymentMethod>? paymentMethods,
    String? hyperPayEntityId,
    String? hyperPayToken,
  }) =>
      StoreSettings(
        storeName: storeName ?? this.storeName,
        businessType: businessType ?? this.businessType,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        address: address ?? this.address,
        city: city ?? this.city,
        district: district ?? this.district,
        sfdaLicense: sfdaLicense ?? this.sfdaLicense,
        pharmacistName: pharmacistName ?? this.pharmacistName,
        pharmacistLicense: pharmacistLicense ?? this.pharmacistLicense,
        commercialRegNo: commercialRegNo ?? this.commercialRegNo,
        vatNumber: vatNumber ?? this.vatNumber,
        workingHours: workingHours ?? this.workingHours,
        coverageAreas: coverageAreas ?? this.coverageAreas,
        paymentMethods: paymentMethods ?? this.paymentMethods,
        hyperPayEntityId: hyperPayEntityId ?? this.hyperPayEntityId,
        hyperPayToken: hyperPayToken ?? this.hyperPayToken,
      );
}
