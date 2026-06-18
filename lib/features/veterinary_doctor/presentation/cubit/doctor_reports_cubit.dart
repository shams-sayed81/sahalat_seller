import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_report.dart';
import 'doctor_reports_state.dart';

class DoctorReportsCubit extends Cubit<DoctorReportsState> {
  DoctorReportsCubit() : super(DoctorReportsState.initial()) {
    loadReports();
  }

  void loadReports() {
    emit(state.copyWith(isLoading: true));

    final mockReports = [
      DoctorReport(
        id: 'REP-2026-001',
        patientName: 'بوجي',
        species: 'كلب',
        breed: 'جولدن ريتريفر',
        age: 'سنتين',
        symptoms: 'خمول وفقدان شهية وتقيؤ مستمر مع إسهال مدمى',
        diagnosis: 'التهاب الأمعاء الفيروسي (البارفو)',
        treatment: 'عزل تام + تعويض سوائل بالوريد + أدوية مضادة للقيء ومضادات حيوية واسعة الطيف لمنع العدوى الثانوية',
        medications: ['محلول ملحي وريدي (Ringer Lactate)', 'مضاد حيوي سيرينيا (Cerenia)', 'حقن كلافوكس (Clavox)'],
        date: DateTime(2026, 6, 8),
        nextVisitDate: DateTime(2026, 6, 12),
        doctorName: 'د. محمد البيطرية',
      ),
      DoctorReport(
        id: 'REP-2026-002',
        patientName: 'مشمش',
        species: 'قطة',
        breed: 'شيرازي',
        age: 'سنة واحدة',
        symptoms: 'عطاس متكرر، إفرازات أنفية وعينية صديدية، ارتفاع طفيف في درجات الحرارة مع خمول',
        diagnosis: 'إنفلونزا القطط الفيروسية (Herpesvirus)',
        treatment: 'تنظيف العين والأنف + قطرات مضاد حيوي للعين + خافض حرارة ومحفز مناعي',
        medications: ['قطرة عينية توبرادكس (Tobradex)', 'مكمل غذائي ليسين (L-Lysine)', 'مضاد حيوي شراب فيبرامايسين'],
        date: DateTime(2026, 6, 7),
        nextVisitDate: DateTime(2026, 6, 14),
        doctorName: 'د. محمد البيطرية',
      ),
      DoctorReport(
        id: 'REP-2026-003',
        patientName: 'جميلة',
        species: 'خيل',
        breed: 'عربي أصيل',
        age: '4 سنوات',
        symptoms: 'عرج خفيف في القائمة الخلفية اليسرى بعد تمرين مكثف مع تورم طفيف في الوتر الخلفي',
        diagnosis: 'التهاب أوتار خفيف (Tendinitis)',
        treatment: 'راحة تامة في البوكس + كمادات ماء بارد مرتين يومياً + دهان مرهم مضاد للالتهاب ومسكنات ألم موضعية وعن طريق الفم',
        medications: ['مسكن آلام فينادين (Finadyne)', 'معجون فيوتاسيل مضاد للالتهاب', 'ضمادة ضاغطة'],
        date: DateTime(2026, 6, 5),
        nextVisitDate: DateTime(2026, 6, 20),
        doctorName: 'د. محمد البيطرية',
      ),
    ];

    emit(state.copyWith(
      isLoading: false,
      allReports: mockReports,
      filteredReports: mockReports,
    ));
  }

  void searchReports(String query) {
    final search = query.trim().toLowerCase();
    if (search.isEmpty) {
      emit(state.copyWith(
        searchQuery: query,
        filteredReports: state.allReports,
      ));
    } else {
      final filtered = state.allReports.where((rep) {
        return rep.patientName.toLowerCase().contains(search) ||
            rep.diagnosis.toLowerCase().contains(search) ||
            rep.species.toLowerCase().contains(search);
      }).toList();

      emit(state.copyWith(
        searchQuery: query,
        filteredReports: filtered,
      ));
    }
  }

  void addReport(DoctorReport report) {
    final updatedAll = List<DoctorReport>.from(state.allReports)..insert(0, report);
    emit(state.copyWith(allReports: updatedAll));
    searchReports(state.searchQuery); // Refresh filters
  }

  void updateReport(DoctorReport report) {
    final updatedAll = state.allReports.map((rep) {
      return rep.id == report.id ? report : rep;
    }).toList();

    emit(state.copyWith(allReports: updatedAll));
    searchReports(state.searchQuery);
  }

  void deleteReport(String id) {
    final updatedAll = state.allReports.where((rep) => rep.id != id).toList();
    emit(state.copyWith(allReports: updatedAll));
    searchReports(state.searchQuery);
  }
}
