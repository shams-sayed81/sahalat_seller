class MobileClinicService {
  final String id;
  final String name;
  final String category;
  final double basePrice;
  final String description;
  final List<String> requiredTools;
  final int estimatedDurationMinutes;

  const MobileClinicService({
    required this.id,
    required this.name,
    required this.category,
    required this.basePrice,
    required this.description,
    required this.requiredTools,
    required this.estimatedDurationMinutes,
  });

  MobileClinicService copyWith({
    String? id,
    String? name,
    String? category,
    double? basePrice,
    String? description,
    List<String>? requiredTools,
    int? estimatedDurationMinutes,
  }) {
    return MobileClinicService(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      basePrice: basePrice ?? this.basePrice,
      description: description ?? this.description,
      requiredTools: requiredTools ?? this.requiredTools,
      estimatedDurationMinutes: estimatedDurationMinutes ?? this.estimatedDurationMinutes,
    );
  }
}
