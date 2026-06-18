import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_report.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_reports_cubit.dart';

void main() {
  group('DoctorReportsCubit Tests', () {
    late DoctorReportsCubit cubit;

    setUp(() {
      cubit = DoctorReportsCubit();
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has loaded mock reports', () {
      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.allReports.length, 3);
      expect(cubit.state.filteredReports.length, 3);
      expect(cubit.state.searchQuery, '');
    });

    test('searchReports filters correct matches by name or diagnosis', () {
      cubit.searchReports('بوجي');
      expect(cubit.state.filteredReports.length, 1);
      expect(cubit.state.filteredReports[0].patientName, 'بوجي');

      cubit.searchReports('التهاب أوتار');
      expect(cubit.state.filteredReports.length, 1);
      expect(cubit.state.filteredReports[0].patientName, 'جميلة');
    });

    test('addReport inserts a new report record', () {
      final newReport = DoctorReport(
        id: 'REP-TEST-999',
        patientName: 'زعتر',
        species: 'قطة',
        breed: 'بلدي',
        age: '6 أشهر',
        symptoms: 'عسر تبول وخمول',
        diagnosis: 'التهاب مجاري بولية بسيط',
        treatment: 'مضاد حيوي + زيادة شرب المياه',
        medications: ['شراب سينولكس (Synulox)'],
        date: DateTime(2026, 6, 8),
        doctorName: 'د. محمد البيطرية',
      );

      cubit.addReport(newReport);
      expect(cubit.state.allReports.length, 4);
      expect(cubit.state.allReports.first.id, 'REP-TEST-999');
      expect(cubit.state.filteredReports.first.patientName, 'زعتر');
    });

    test('updateReport modifies existing report record', () {
      final initial = cubit.state.allReports.first;
      final updated = initial.copyWith(diagnosis: 'تشخيص معدل للبارفو', age: '3 سنوات');

      cubit.updateReport(updated);
      final report = cubit.state.allReports.firstWhere((r) => r.id == initial.id);
      expect(report.diagnosis, 'تشخيص معدل للبارفو');
      expect(report.age, '3 سنوات');
    });

    test('deleteReport removes report by id', () {
      final initialId = cubit.state.allReports.first.id;
      cubit.deleteReport(initialId);
      expect(cubit.state.allReports.length, 2);
      expect(cubit.state.allReports.any((r) => r.id == initialId), isFalse);
    });
  });
}
