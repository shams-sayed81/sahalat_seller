class VetPatient {
  final String id;
  final String name;
  final String type; // e.g., 'إبل', 'أغنام'
  final String breed; // e.g., 'مجاهيم'
  final String gender; // e.g., 'ذكر', 'أنثى'
  final String age; // e.g., '5 سنة'
  final String ownerName;
  final String ownerPhone;
  final String ownerEmail;
  final String ownerAddress;
  final double weight; // in kg
  final String color;
  final String microchipNo;
  final String registrationDate;
  final String allergies;
  final String chronicConditions;
  final String currentMedications;

  const VetPatient({
    required this.id,
    required this.name,
    required this.type,
    required this.breed,
    required this.gender,
    required this.age,
    required this.ownerName,
    required this.ownerPhone,
    required this.ownerEmail,
    required this.ownerAddress,
    required this.weight,
    required this.color,
    required this.microchipNo,
    required this.registrationDate,
    required this.allergies,
    required this.chronicConditions,
    required this.currentMedications,
  });

  VetPatient copyWith({
    String? id,
    String? name,
    String? type,
    String? breed,
    String? gender,
    String? age,
    String? ownerName,
    String? ownerPhone,
    String? ownerEmail,
    String? ownerAddress,
    double? weight,
    String? color,
    String? microchipNo,
    String? registrationDate,
    String? allergies,
    String? chronicConditions,
    String? currentMedications,
  }) {
    return VetPatient(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      breed: breed ?? this.breed,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      ownerEmail: ownerEmail ?? this.ownerEmail,
      ownerAddress: ownerAddress ?? this.ownerAddress,
      weight: weight ?? this.weight,
      color: color ?? this.color,
      microchipNo: microchipNo ?? this.microchipNo,
      registrationDate: registrationDate ?? this.registrationDate,
      allergies: allergies ?? this.allergies,
      chronicConditions: chronicConditions ?? this.chronicConditions,
      currentMedications: currentMedications ?? this.currentMedications,
    );
  }
}
