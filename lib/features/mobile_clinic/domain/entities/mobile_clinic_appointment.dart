class MobileClinicAppointment {
  final String id;
  final String clientName;
  final String farmName;
  final String time;
  final int durationMinutes;
  final double distanceKm;
  final int animalCount;
  final double price;
  final String locationArea;
  final String locationAddress;
  final List<String> services;
  final String notes;
  final String priority; // عاجل، عادي، روتيني
  final String status; // في الطريق، مجدول، مؤكد، مكتمل

  const MobileClinicAppointment({
    required this.id,
    required this.clientName,
    required this.farmName,
    required this.time,
    required this.durationMinutes,
    required this.distanceKm,
    required this.animalCount,
    required this.price,
    required this.locationArea,
    required this.locationAddress,
    required this.services,
    required this.notes,
    required this.priority,
    required this.status,
  });

  MobileClinicAppointment copyWith({
    String? id,
    String? clientName,
    String? farmName,
    String? time,
    int? durationMinutes,
    double? distanceKm,
    int? animalCount,
    double? price,
    String? locationArea,
    String? locationAddress,
    List<String>? services,
    String? notes,
    String? priority,
    String? status,
  }) {
    return MobileClinicAppointment(
      id: id ?? this.id,
      clientName: clientName ?? this.clientName,
      farmName: farmName ?? this.farmName,
      time: time ?? this.time,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      distanceKm: distanceKm ?? this.distanceKm,
      animalCount: animalCount ?? this.animalCount,
      price: price ?? this.price,
      locationArea: locationArea ?? this.locationArea,
      locationAddress: locationAddress ?? this.locationAddress,
      services: services ?? this.services,
      notes: notes ?? this.notes,
      priority: priority ?? this.priority,
      status: status ?? this.status,
    );
  }
}
