class EquipmentModel {
  final String id;
  final String name;
  final String classification; // e.g. أجهزة التشخيص, أجهزة الجراحة, أجهزة المختبرات
  final String status; // e.g. متاح, مؤجر, تحت الصيانة
  final String manufacturer; // e.g. EDAN, Mindray
  final String modelName; // e.g. DUS 60 VET
  final double salePrice;
  final double monthlyRent;
  final double yearlyRent;
  final double dailyRent;
  final String nextMaintenance; // e.g. 2025/3/15
  final String warrantyStatus; // e.g. سارٍ, منتهي
  final int availableQuantity;
  final int totalQuantity;
  final String imagePath;

  // ── Specifications ──
  final String dimensions; // e.g. 380 × 360 × 130 ملم
  final String weight; // e.g. 6.5 كجم
  final String powerRequirements; // e.g. 100-240V AC، 50/60Hz
  final List<Map<String, String>> additionalSpecs; // [{label, value}, ...]

  // ── Warranty ──
  final String warrantyProvider;
  final String warrantyStartDate;
  final String warrantyEndDate;
  final String warrantyCoverage;

  // ── Maintenance ──
  final String maintenanceFrequency; // e.g. كل 6 أشهر
  final String lastMaintenance;

  // ── Safety ──
  final List<String> safetyGuidelines;

  const EquipmentModel({
    required this.id,
    required this.name,
    required this.classification,
    required this.status,
    required this.manufacturer,
    required this.modelName,
    required this.salePrice,
    required this.monthlyRent,
    required this.yearlyRent,
    required this.dailyRent,
    required this.nextMaintenance,
    required this.warrantyStatus,
    required this.availableQuantity,
    required this.totalQuantity,
    required this.imagePath,
    // Specs
    this.dimensions = '',
    this.weight = '',
    this.powerRequirements = '',
    this.additionalSpecs = const [],
    // Warranty
    this.warrantyProvider = '',
    this.warrantyStartDate = '',
    this.warrantyEndDate = '',
    this.warrantyCoverage = '',
    // Maintenance
    this.maintenanceFrequency = 'كل 6 أشهر',
    this.lastMaintenance = '',
    // Safety
    this.safetyGuidelines = const [],
  });

  EquipmentModel copyWith({
    String? id,
    String? name,
    String? classification,
    String? status,
    String? manufacturer,
    String? modelName,
    double? salePrice,
    double? monthlyRent,
    double? yearlyRent,
    double? dailyRent,
    String? nextMaintenance,
    String? warrantyStatus,
    int? availableQuantity,
    int? totalQuantity,
    String? imagePath,
    String? dimensions,
    String? weight,
    String? powerRequirements,
    List<Map<String, String>>? additionalSpecs,
    String? warrantyProvider,
    String? warrantyStartDate,
    String? warrantyEndDate,
    String? warrantyCoverage,
    String? maintenanceFrequency,
    String? lastMaintenance,
    List<String>? safetyGuidelines,
  }) {
    return EquipmentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      classification: classification ?? this.classification,
      status: status ?? this.status,
      manufacturer: manufacturer ?? this.manufacturer,
      modelName: modelName ?? this.modelName,
      salePrice: salePrice ?? this.salePrice,
      monthlyRent: monthlyRent ?? this.monthlyRent,
      yearlyRent: yearlyRent ?? this.yearlyRent,
      dailyRent: dailyRent ?? this.dailyRent,
      nextMaintenance: nextMaintenance ?? this.nextMaintenance,
      warrantyStatus: warrantyStatus ?? this.warrantyStatus,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      imagePath: imagePath ?? this.imagePath,
      dimensions: dimensions ?? this.dimensions,
      weight: weight ?? this.weight,
      powerRequirements: powerRequirements ?? this.powerRequirements,
      additionalSpecs: additionalSpecs ?? this.additionalSpecs,
      warrantyProvider: warrantyProvider ?? this.warrantyProvider,
      warrantyStartDate: warrantyStartDate ?? this.warrantyStartDate,
      warrantyEndDate: warrantyEndDate ?? this.warrantyEndDate,
      warrantyCoverage: warrantyCoverage ?? this.warrantyCoverage,
      maintenanceFrequency: maintenanceFrequency ?? this.maintenanceFrequency,
      lastMaintenance: lastMaintenance ?? this.lastMaintenance,
      safetyGuidelines: safetyGuidelines ?? this.safetyGuidelines,
    );
  }
}
