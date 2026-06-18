import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/equipment_company/domain/entities/maintenance_model.dart';
import 'maintenance_state.dart';

class MaintenanceCubit extends Cubit<MaintenanceState> {
  MaintenanceCubit() : super(MaintenanceState.initial()) {
    loadData();
  }

  void loadData() {
    emit(state.copyWith(isLoading: true));

    final mockTickets = [
      const MaintenanceTicket(
        id: 'SR-2024-001',
        equipmentName: 'جهاز أشعة إكس رقمي محمول',
        clientName: 'عيادة الرحمة البيطرية',
        assignedTech: 'م. أحمد السالم',
        priority: 'عالي',
        status: 'معين',
        requestDate: '2026-06-09',
        description: 'تذبذب في دقة التصوير ووضوح الأشعة الصادرة.',
      ),
      const MaintenanceTicket(
        id: 'SR-2024-002',
        equipmentName: 'طاولة جراحة بيطرية كهربائية',
        clientName: 'مستشفى الحيوانات الكبيرة',
        assignedTech: 'م. خالد المطيري',
        priority: 'عاجل',
        status: 'قيد التنفيذ',
        requestDate: '2026-06-09',
        description: 'توقف مفاجئ لمحرك الرفع والتحكم بالارتفاع أثناء العملية.',
      ),
      const MaintenanceTicket(
        id: 'SR-2024-003',
        equipmentName: 'جهاز الموجات فوق الصوتية البيطري',
        clientName: 'عيادة الحيوانات الأليفة',
        assignedTech: '',
        priority: 'عادي',
        status: 'جديد',
        requestDate: '2026-06-08',
        description: 'طلب موعد لتثبيت تحديث النظام وإعادة معايرة المسبار.',
      ),
    ];

    final mockContracts = [
      const MaintenanceContract(
        id: 'MC-2026-001',
        clientName: 'العيادة الوطنية الحديثة',
        equipmentName: 'جهاز التخدير البيطري CX',
        contractValue: 15000.00,
        startDate: '2026/01/01',
        endDate: '2027/01/01',
        status: 'نشط',
      ),
      const MaintenanceContract(
        id: 'MC-2026-002',
        clientName: 'مشفى الخيول الملكي',
        equipmentName: 'جهاز الأشعة السينية المحمول',
        contractValue: 20000.00,
        startDate: '2026/03/10',
        endDate: '2027/03/10',
        status: 'نشط',
      ),
      const MaintenanceContract(
        id: 'MC-2026-003',
        clientName: 'مركز الرياض البيطري',
        equipmentName: 'جهاز فحص كيمياء الدم',
        contractValue: 10000.00,
        startDate: '2026/05/20',
        endDate: '2027/05/20',
        status: 'نشط',
      ),
    ];

    emit(state.copyWith(
      allTickets: mockTickets,
      filteredTickets: mockTickets,
      contracts: mockContracts,
      isLoading: false,
    ));
    _filter();
  }

  void setSearchQuery(String q) {
    emit(state.copyWith(searchQuery: q));
    _filter();
  }

  void setFilter(String filter) {
    emit(state.copyWith(activeFilter: filter));
    _filter();
  }

  void addTicket(MaintenanceTicket ticket) {
    final updated = List<MaintenanceTicket>.from(state.allTickets)..add(ticket);
    emit(state.copyWith(allTickets: updated));
    _filter();
  }

  void updateTicket(MaintenanceTicket ticket) {
    final updated = state.allTickets.map((t) => t.id == ticket.id ? ticket : t).toList();
    emit(state.copyWith(allTickets: updated));
    _filter();
  }

  void deleteTicket(String id) {
    final updated = state.allTickets.where((t) => t.id != id).toList();
    emit(state.copyWith(allTickets: updated));
    _filter();
  }

  void assignTechnician(String ticketId, String techName) {
    final updated = state.allTickets.map((t) {
      if (t.id == ticketId) {
        return t.copyWith(
          assignedTech: techName,
          status: techName.isEmpty ? 'جديد' : 'معين',
        );
      }
      return t;
    }).toList();
    emit(state.copyWith(allTickets: updated));
    _filter();
  }

  void updateTicketStatus(String ticketId, String status) {
    final updated = state.allTickets.map((t) {
      if (t.id == ticketId) {
        return t.copyWith(status: status);
      }
      return t;
    }).toList();
    emit(state.copyWith(allTickets: updated));
    _filter();
  }

  void _filter() {
    var list = state.allTickets;

    if (state.activeFilter != 'الكل') {
      list = list.where((t) => t.status == state.activeFilter).toList();
    }

    if (state.searchQuery.isNotEmpty) {
      final q = state.searchQuery.toLowerCase();
      list = list.where((t) =>
          t.equipmentName.toLowerCase().contains(q) ||
          t.clientName.toLowerCase().contains(q) ||
          t.assignedTech.toLowerCase().contains(q) ||
          t.id.toLowerCase().contains(q)).toList();
    }

    emit(state.copyWith(filteredTickets: list));
  }
}
