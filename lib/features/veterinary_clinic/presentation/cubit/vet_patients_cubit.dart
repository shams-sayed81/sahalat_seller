import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_patient.dart';
import 'vet_patients_state.dart';

class VetPatientsCubit extends Cubit<VetPatientsState> {
  VetPatientsCubit() : super(VetPatientsState.initial()) {
    loadPatients();
  }

  void loadPatients() {
    emit(state.copyWith(isLoading: true));

    final mockPatients = [
      const VetPatient(
        id: 'PT-001',
        name: 'شموخ',
        type: 'إبل',
        breed: 'مجاهيم',
        gender: 'ذكر',
        age: '5 سنة',
        ownerName: 'سعد سعد بن عبدالله المري',
        ownerPhone: '+966501111111',
        ownerEmail: 'saad@example.com',
        ownerAddress: 'مزرعة النخيل، حوطة بني تميم',
        weight: 450.0,
        color: 'بني غامق',
        microchipNo: 'RC-2020-081234',
        registrationDate: '2023/3/15',
        allergies: 'بعض المضادات الحيوية',
        chronicConditions: 'ضعف خفيف في المفاصل',
        currentMedications: 'مكملات غذائية للمفاصل',
      ),
      const VetPatient(
        id: 'PT-002',
        name: 'غزالة',
        type: 'إبل',
        breed: 'وضاح',
        gender: 'أنثى',
        age: '3 سنة',
        ownerName: 'فهد بن محمد القحطاني',
        ownerPhone: '+966502222222',
        ownerEmail: 'fahad@example.com',
        ownerAddress: 'حي العقيق، الرياض',
        weight: 380.0,
        color: 'أبيض وضاح',
        microchipNo: 'RC-2021-094321',
        registrationDate: '2024/5/10',
        allergies: 'لا يوجد',
        chronicConditions: 'لا يوجد',
        currentMedications: 'لا يوجد',
      ),
      const VetPatient(
        id: 'PT-003',
        name: 'عاصف',
        type: 'إبل',
        breed: 'شعل',
        gender: 'ذكر',
        age: '7 سنة',
        ownerName: 'خالد بن سعد الدوسري',
        ownerPhone: '+966503333333',
        ownerEmail: 'khaled@example.com',
        ownerAddress: 'حي الياسمين، الرياض',
        weight: 520.0,
        color: 'أشعل',
        microchipNo: 'RC-2019-031245',
        registrationDate: '2022/1/12',
        allergies: 'لا يوجد',
        chronicConditions: 'لا يوجد',
        currentMedications: 'لا يوجد',
      ),
      const VetPatient(
        id: 'PT-004',
        name: 'وضحة',
        type: 'إبل',
        breed: 'مغاتيير',
        gender: 'أنثى',
        age: '2 سنة',
        ownerName: 'عبدالرحمن بن إبراهيم المطيري',
        ownerPhone: '+966504444444',
        ownerEmail: 'abdulrahman@example.com',
        ownerAddress: 'حي الملقا، الرياض',
        weight: 310.0,
        color: 'أبيض مغتر',
        microchipNo: 'RC-2024-041890',
        registrationDate: '2025/2/20',
        allergies: 'بنسلين',
        chronicConditions: 'لا يوجد',
        currentMedications: 'فيتامين د3',
      ),
      const VetPatient(
        id: 'PT-005',
        name: 'سهيل',
        type: 'إبل',
        breed: 'حمر',
        gender: 'ذكر',
        age: '4 سنة',
        ownerName: 'ناصر بن محمد الشمري',
        ownerPhone: '+966505555555',
        ownerEmail: 'nasser@example.com',
        ownerAddress: 'حي النرجس، الرياض',
        weight: 460.0,
        color: 'أحمر غامق',
        microchipNo: 'RC-2022-075412',
        registrationDate: '2023/11/05',
        allergies: 'لا يوجد',
        chronicConditions: 'لا يوجد',
        currentMedications: 'مكملات الكالسيوم',
      ),
      const VetPatient(
        id: 'PT-006',
        name: 'شهباء',
        type: 'إبل',
        breed: 'ملح',
        gender: 'أنثى',
        age: '5 سنة',
        ownerName: 'ماجد بن عبدالعزيز العتيبي',
        ownerPhone: '+966506666666',
        ownerEmail: 'majed@example.com',
        ownerAddress: 'الدرعية، الرياض',
        weight: 430.0,
        color: 'ملحاء شهباء',
        microchipNo: 'RC-2020-110943',
        registrationDate: '2023/8/18',
        allergies: 'لا يوجد',
        chronicConditions: 'حساسية صدرية موسمية',
        currentMedications: 'موسع شعب هوائية عند اللزوم',
      ),
      const VetPatient(
        id: 'PT-007',
        name: 'فارس',
        type: 'أغنام',
        breed: 'نجدي',
        gender: 'ذكر',
        age: '2 سنة',
        ownerName: 'سلطان بن راشد الدوسري',
        ownerPhone: '+966507777777',
        ownerEmail: 'sultan@example.com',
        ownerAddress: 'حي الصحافة، الرياض',
        weight: 65.0,
        color: 'أسود برأس أبيض',
        microchipNo: 'RC-2024-123456',
        registrationDate: '2025/1/15',
        allergies: 'لا يوجد',
        chronicConditions: 'لا يوجد',
        currentMedications: 'لا يوجد',
      ),
    ];

    emit(state.copyWith(
      isLoading: false,
      allPatients: mockPatients,
      filteredPatients: mockPatients,
      selectedPatient: mockPatients.first,
    ));
  }

  void selectPatient(String id) {
    final selected = state.allPatients.firstWhere((p) => p.id == id, orElse: () => state.allPatients.first);
    emit(state.copyWith(selectedPatient: selected));
  }

  void searchPatients(String query) {
    final queryLower = query.trim().toLowerCase();
    if (queryLower.isEmpty) {
      emit(state.copyWith(searchQuery: query, filteredPatients: state.allPatients));
      return;
    }

    final filtered = state.allPatients.where((patient) {
      return patient.name.toLowerCase().contains(queryLower) ||
          patient.ownerName.toLowerCase().contains(queryLower) ||
          patient.microchipNo.toLowerCase().contains(queryLower);
    }).toList();

    emit(state.copyWith(
      searchQuery: query,
      filteredPatients: filtered,
      selectedPatient: filtered.isNotEmpty ? filtered.first : null,
    ));
  }

  void registerPatient(VetPatient patient) {
    final updatedList = List<VetPatient>.from(state.allPatients)..add(patient);
    emit(state.copyWith(
      allPatients: updatedList,
      filteredPatients: _applySearch(updatedList, state.searchQuery),
      selectedPatient: patient,
    ));
  }

  void updatePatient(VetPatient patient) {
    final updatedList = state.allPatients.map((p) => p.id == patient.id ? patient : p).toList();
    emit(state.copyWith(
      allPatients: updatedList,
      filteredPatients: _applySearch(updatedList, state.searchQuery),
      selectedPatient: patient,
    ));
  }

  List<VetPatient> _applySearch(List<VetPatient> list, String query) {
    final queryLower = query.trim().toLowerCase();
    if (queryLower.isEmpty) return list;
    return list.where((p) {
      return p.name.toLowerCase().contains(queryLower) ||
          p.ownerName.toLowerCase().contains(queryLower) ||
          p.microchipNo.toLowerCase().contains(queryLower);
    }).toList();
  }
}
