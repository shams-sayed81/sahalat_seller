import 'package:sahalat/features/equipment_company/domain/entities/maintenance_model.dart';

class MaintenanceState {
  final List<MaintenanceTicket> allTickets;
  final List<MaintenanceTicket> filteredTickets;
  final List<MaintenanceContract> contracts;
  final String activeFilter; // الكل, جديد, قيد التنفيذ, مكتمل
  final String searchQuery;
  final bool isLoading;

  const MaintenanceState({
    required this.allTickets,
    required this.filteredTickets,
    required this.contracts,
    required this.activeFilter,
    required this.searchQuery,
    required this.isLoading,
  });

  factory MaintenanceState.initial() => const MaintenanceState(
        allTickets: [],
        filteredTickets: [],
        contracts: [],
        activeFilter: 'الكل',
        searchQuery: '',
        isLoading: false,
      );

  MaintenanceState copyWith({
    List<MaintenanceTicket>? allTickets,
    List<MaintenanceTicket>? filteredTickets,
    List<MaintenanceContract>? contracts,
    String? activeFilter,
    String? searchQuery,
    bool? isLoading,
  }) {
    return MaintenanceState(
      allTickets: allTickets ?? this.allTickets,
      filteredTickets: filteredTickets ?? this.filteredTickets,
      contracts: contracts ?? this.contracts,
      activeFilter: activeFilter ?? this.activeFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
