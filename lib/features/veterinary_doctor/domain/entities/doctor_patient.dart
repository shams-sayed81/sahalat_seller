class DoctorPatient {
  final String id;
  final String name;
  final String age;
  final String gender;
  final String nationalId;
  final String phone;
  final String email;
  final String city;
  final String address;
  final String bloodType;
  final bool isInsured;
  final List<String> allergies;
  final List<String> chronicDiseases;
  final String emergencyContactName;
  final String emergencyContactRelation;
  final String emergencyContactPhone;

  const DoctorPatient({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.nationalId,
    required this.phone,
    required this.email,
    required this.city,
    required this.address,
    required this.bloodType,
    required this.isInsured,
    required this.allergies,
    required this.chronicDiseases,
    required this.emergencyContactName,
    required this.emergencyContactRelation,
    required this.emergencyContactPhone,
  });

  DoctorPatient copyWith({
    String? id,
    String? name,
    String? age,
    String? gender,
    String? nationalId,
    String? phone,
    String? email,
    String? city,
    String? address,
    String? bloodType,
    bool? isInsured,
    List<String>? allergies,
    List<String>? chronicDiseases,
    String? emergencyContactName,
    String? emergencyContactRelation,
    String? emergencyContactPhone,
  }) {
    return DoctorPatient(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      nationalId: nationalId ?? this.nationalId,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      city: city ?? this.city,
      address: address ?? this.address,
      bloodType: bloodType ?? this.bloodType,
      isInsured: isInsured ?? this.isInsured,
      allergies: allergies ?? this.allergies,
      chronicDiseases: chronicDiseases ?? this.chronicDiseases,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactRelation: emergencyContactRelation ?? this.emergencyContactRelation,
      emergencyContactPhone: emergencyContactPhone ?? this.emergencyContactPhone,
    );
  }
}
