import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_patient.dart';
import 'doctor_patients_state.dart';

class DoctorPatientsCubit extends Cubit<DoctorPatientsState> {
  DoctorPatientsCubit() : super(DoctorPatientsState.initial()) {
    _loadInitialPatients();
  }

  void _loadInitialPatients() {
    final mockList = [
      const DoctorPatient(
        id: 'F-2025-001',
        name: 'محمد أحمد السالم',
        age: '39 سنة',
        gender: 'ذكر',
        nationalId: '1098765432',
        phone: '0501234567',
        email: 'mohamed.salem@email.com',
        city: 'الرياض',
        address: 'حي المروج، شارع العليا، مبنى 12',
        bloodType: 'O+',
        isInsured: true,
        allergies: ['البنسلين', 'الفول السوداني'],
        chronicDiseases: ['ضغط الدم', 'السكري من النوع الثاني'],
        emergencyContactName: 'سارة السالم',
        emergencyContactRelation: 'زوجة',
        emergencyContactPhone: '0501112233',
      ),
      const DoctorPatient(
        id: 'F-2025-002',
        name: 'سارة خالد المطيري',
        age: '32 سنة',
        gender: 'أنثى',
        nationalId: '1023456789',
        phone: '0551234567',
        email: 'sarah.k@email.com',
        city: 'جدة',
        address: 'حي النعيم، شارع حراء، مبنى 5',
        bloodType: 'A+',
        isInsured: true,
        allergies: [],
        chronicDiseases: [],
        emergencyContactName: 'خالد المطيري',
        emergencyContactRelation: 'والد',
        emergencyContactPhone: '0554445566',
      ),
      const DoctorPatient(
        id: 'F-2025-003',
        name: 'عبدالله سعد القحطاني',
        age: '46 سنة',
        gender: 'ذكر',
        nationalId: '1087654321',
        phone: '0561234567',
        email: 'abdullah.q@email.com',
        city: 'الدمام',
        address: 'حي الشاطئ، شارع الخليج، مبنى 10',
        bloodType: 'B+',
        isInsured: false,
        allergies: ['الأسبرين'],
        chronicDiseases: ['الربو'],
        emergencyContactName: 'سعد القحطاني',
        emergencyContactRelation: 'والد',
        emergencyContactPhone: '0567778899',
      ),
    ];
    emit(state.copyWith(patients: mockList));
    _applyFilters(mockList, state.searchQuery, state.filterType);
  }

  void addPatient(DoctorPatient patient) {
    final updatedList = List<DoctorPatient>.from(state.patients)..add(patient);
    emit(state.copyWith(patients: updatedList));
    _applyFilters(updatedList, state.searchQuery, state.filterType);
  }

  void searchPatients(String query) {
    emit(state.copyWith(searchQuery: query));
    _applyFilters(state.patients, query, state.filterType);
  }

  void filterPatients(String filterType) {
    emit(state.copyWith(filterType: filterType));
    _applyFilters(state.patients, state.searchQuery, filterType);
  }

  void _applyFilters(List<DoctorPatient> all, String query, String filter) {
    var filtered = all;

    if (filter == 'مؤمن') {
      filtered = filtered.where((p) => p.isInsured).toList();
    } else if (filter == 'غير مؤمن') {
      filtered = filtered.where((p) => !p.isInsured).toList();
    }

    if (query.trim().isNotEmpty) {
      final q = query.trim().toLowerCase();
      filtered = filtered.where((p) {
        return p.name.toLowerCase().contains(q) ||
            p.id.toLowerCase().contains(q) ||
            p.phone.toLowerCase().contains(q) ||
            p.nationalId.toLowerCase().contains(q);
      }).toList();
    }

    emit(state.copyWith(filteredPatients: filtered));
  }
}
