class DoctorAppointment {
  final String id;
  final String patientName;
  final String patientPhone;
  final DateTime date;
  final String time;
  final String status; // 'اليوم' | 'قادمة' | 'مكتملة' | 'ملغاة'
  final String caseType; // 'عادية' | 'طوارئ'

  const DoctorAppointment({
    required this.id,
    required this.patientName,
    required this.patientPhone,
    required this.date,
    required this.time,
    required this.status,
    required this.caseType,
  });

  DoctorAppointment copyWith({
    String? id,
    String? patientName,
    String? patientPhone,
    DateTime? date,
    String? time,
    String? status,
    String? caseType,
  }) {
    return DoctorAppointment(
      id: id ?? this.id,
      patientName: patientName ?? this.patientName,
      patientPhone: patientPhone ?? this.patientPhone,
      date: date ?? this.date,
      time: time ?? this.time,
      status: status ?? this.status,
      caseType: caseType ?? this.caseType,
    );
  }
}
