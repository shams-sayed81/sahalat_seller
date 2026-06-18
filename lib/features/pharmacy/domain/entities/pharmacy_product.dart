/// Entity model representing a pharmacy product (drug or medical supply).
class PharmacyProduct {
  final String id;
  final String name;
  final String scientificName;
  final String activeIngredient;
  final String concentration;
  final String dosageForm; // e.g. أقراص, كبسولات, سائل, بودرة
  final String classification; // 'أدوية بيطرية' or 'مستلزمات طبية'
  final String subClassification; // e.g. مسكنات, مضادات حيوية
  final DateTime expiryDate;
  final String batchNumber;
  final double basePrice;
  final double sellingPrice;
  final int availableQuantity;
  final int warningThreshold;
  final String description;
  final bool requiresPrescription;

  const PharmacyProduct({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.activeIngredient,
    required this.concentration,
    required this.dosageForm,
    required this.classification,
    required this.subClassification,
    required this.expiryDate,
    required this.batchNumber,
    required this.basePrice,
    required this.sellingPrice,
    required this.availableQuantity,
    required this.warningThreshold,
    required this.description,
    required this.requiresPrescription,
  });

  PharmacyProduct copyWith({
    String? id,
    String? name,
    String? scientificName,
    String? activeIngredient,
    String? concentration,
    String? dosageForm,
    String? classification,
    String? subClassification,
    DateTime? expiryDate,
    String? batchNumber,
    double? basePrice,
    double? sellingPrice,
    int? availableQuantity,
    int? warningThreshold,
    String? description,
    bool? requiresPrescription,
  }) {
    return PharmacyProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      scientificName: scientificName ?? this.scientificName,
      activeIngredient: activeIngredient ?? this.activeIngredient,
      concentration: concentration ?? this.concentration,
      dosageForm: dosageForm ?? this.dosageForm,
      classification: classification ?? this.classification,
      subClassification: subClassification ?? this.subClassification,
      expiryDate: expiryDate ?? this.expiryDate,
      batchNumber: batchNumber ?? this.batchNumber,
      basePrice: basePrice ?? this.basePrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      warningThreshold: warningThreshold ?? this.warningThreshold,
      description: description ?? this.description,
      requiresPrescription: requiresPrescription ?? this.requiresPrescription,
    );
  }
}
