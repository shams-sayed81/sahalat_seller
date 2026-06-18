class AgriTool {
  final String id;
  final String name;
  final String category; // e.g. أدوات الحراثة, أدوات الري, أدوات التقليم
  final double price; // in SAR
  final int availableQuantity;
  final String season; // e.g. صيفي, شتوي, طوال العام
  final String originCountry; // e.g. إيطاليا, الصين, ألمانيا, المملكة العربية السعودية
  final String brand; // e.g. Gardena Pro, AquaFlex, سعودي زراعي
  final String packagingType; // e.g. فردي - كل أداة مغلفة منفصلة, جماعي - عدة أدوات في علبة
  final double weight; // in kg
  final String optimalUsage; // description
  final String experienceLevel; // e.g. مبتدئ, متوسط, محترف
  final List<String> instructions; // bulleted guide instructions

  const AgriTool({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.availableQuantity,
    required this.season,
    required this.originCountry,
    required this.brand,
    required this.packagingType,
    required this.weight,
    required this.optimalUsage,
    required this.experienceLevel,
    required this.instructions,
  });

  AgriTool copyWith({
    String? id,
    String? name,
    String? category,
    double? price,
    int? availableQuantity,
    String? season,
    String? originCountry,
    String? brand,
    String? packagingType,
    double? weight,
    String? optimalUsage,
    String? experienceLevel,
    List<String>? instructions,
  }) {
    return AgriTool(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      season: season ?? this.season,
      originCountry: originCountry ?? this.originCountry,
      brand: brand ?? this.brand,
      packagingType: packagingType ?? this.packagingType,
      weight: weight ?? this.weight,
      optimalUsage: optimalUsage ?? this.optimalUsage,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      instructions: instructions ?? this.instructions,
    );
  }
}
