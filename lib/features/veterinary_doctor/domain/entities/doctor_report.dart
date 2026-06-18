class DoctorReport {
  final String id;
  final String patientName;
  final String species;
  final String breed;
  final String age;
  final String symptoms;
  final String diagnosis;
  final String treatment;
  final List<String> medications;
  final DateTime date;
  final DateTime? nextVisitDate;
  final String doctorName;

  const DoctorReport({
    required this.id,
    required this.patientName,
    required this.species,
    required this.breed,
    required this.age,
    required this.symptoms,
    required this.diagnosis,
    required this.treatment,
    required this.medications,
    required this.date,
    this.nextVisitDate,
    required this.doctorName,
  });

  DoctorReport copyWith({
    String? id,
    String? patientName,
    String? species,
    String? breed,
    String? age,
    String? symptoms,
    String? diagnosis,
    String? treatment,
    List<String>? medications,
    DateTime? date,
    DateTime? nextVisitDate,
    String? doctorName,
  }) {
    return DoctorReport(
      id: id ?? this.id,
      patientName: patientName ?? this.patientName,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      age: age ?? this.age,
      symptoms: symptoms ?? this.symptoms,
      diagnosis: diagnosis ?? this.diagnosis,
      treatment: treatment ?? this.treatment,
      medications: medications ?? this.medications,
      date: date ?? this.date,
      nextVisitDate: nextVisitDate ?? this.nextVisitDate,
      doctorName: doctorName ?? this.doctorName,
    );
  }
}
