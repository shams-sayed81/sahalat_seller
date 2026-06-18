import 'package:sahalat/features/agricultural_tools/domain/entities/agri_order.dart';

class AgriOrdersState {
  final List<AgriOrder> allOrders;
  final List<AgriOrder> filteredOrders;
  final String activePriorityFilter; // 'الكل', 'عاجل', 'عادي'
  final String activeStatusFilter; // 'الكل', 'طلب جديد', 'مقبول', 'قيد التجهيز', 'جاهز للتسليم', 'تم التسليم'
  final bool isLoading;
  final String? errorMessage;

  const AgriOrdersState({
    required this.allOrders,
    required this.filteredOrders,
    required this.activePriorityFilter,
    required this.activeStatusFilter,
    required this.isLoading,
    this.errorMessage,
  });

  factory AgriOrdersState.initial() {
    return const AgriOrdersState(
      allOrders: [],
      filteredOrders: [],
      activePriorityFilter: 'الكل',
      activeStatusFilter: 'الكل',
      isLoading: false,
      errorMessage: null,
    );
  }

  AgriOrdersState copyWith({
    List<AgriOrder>? allOrders,
    List<AgriOrder>? filteredOrders,
    String? activePriorityFilter,
    String? activeStatusFilter,
    bool? isLoading,
    String? errorMessage,
  }) {
    return AgriOrdersState(
      allOrders: allOrders ?? this.allOrders,
      filteredOrders: filteredOrders ?? this.filteredOrders,
      activePriorityFilter: activePriorityFilter ?? this.activePriorityFilter,
      activeStatusFilter: activeStatusFilter ?? this.activeStatusFilter,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
