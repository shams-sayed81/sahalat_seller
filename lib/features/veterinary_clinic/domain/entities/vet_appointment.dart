class VetAppointment {
  final String id;
  final String time; // e.g. "10:00"
  final String durationLabel; // e.g. "60 دقيقة"
  final String patientName;
  final String animalType; // e.g. "إبل"
  final String ownerName;
  final String ownerPhone;
  final String appointmentType; // e.g. "طوارئ", "تطعيم", "فحص عام"
  final DateTime date;
  final String doctorName;
  final String notes;
  final bool isEmergency;
  final String status; // 'مجدول', 'مؤكد', 'جاري الفحص', 'مكتمل'

  const VetAppointment({
    required this.id,
    required this.time,
    required this.durationLabel,
    required this.patientName,
    required this.animalType,
    required this.ownerName,
    required this.ownerPhone,
    required this.appointmentType,
    required this.date,
    required this.doctorName,
    required this.notes,
    required this.isEmergency,
    required this.status,
  });

  VetAppointment copyWith({
    String? id,
    String? time,
    String? durationLabel,
    String? patientName,
    String? animalType,
    String? ownerName,
    String? ownerPhone,
    String? appointmentType,
    DateTime? date,
    String? doctorName,
    String? notes,
    bool? isEmergency,
    String? status,
  }) {
    return VetAppointment(
      id: id ?? this.id,
      time: time ?? this.time,
      durationLabel: durationLabel ?? this.durationLabel,
      patientName: patientName ?? this.patientName,
      animalType: animalType ?? this.animalType,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      appointmentType: appointmentType ?? this.appointmentType,
      date: date ?? this.date,
      doctorName: doctorName ?? this.doctorName,
      notes: notes ?? this.notes,
      isEmergency: isEmergency ?? this.isEmergency,
      status: status ?? this.status,
    );
  }
}
