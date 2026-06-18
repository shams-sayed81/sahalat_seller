import 'package:sahalat/features/pharmacy/domain/entities/pharmacy_order.dart';

class OrdersState {
  final List<PharmacyOrder> allOrders;
  final List<PharmacyOrder> filteredOrders;
  final String activePriorityFilter; // 'الكل', 'عاجل', 'عادي'
  final String activeStatusFilter; // 'الكل', 'جديد', 'مقبول', 'قيد التحضير', 'جاهز', 'مكتمل'
  final bool isLoading;
  final String? errorMessage;

  const OrdersState({
    required this.allOrders,
    required this.filteredOrders,
    required this.activePriorityFilter,
    required this.activeStatusFilter,
    required this.isLoading,
    this.errorMessage,
  });

  factory OrdersState.initial() {
    return const OrdersState(
      allOrders: [],
      filteredOrders: [],
      activePriorityFilter: 'الكل',
      activeStatusFilter: 'الكل',
      isLoading: false,
      errorMessage: null,
    );
  }

  OrdersState copyWith({
    List<PharmacyOrder>? allOrders,
    List<PharmacyOrder>? filteredOrders,
    String? activePriorityFilter,
    String? activeStatusFilter,
    bool? isLoading,
    String? errorMessage,
  }) {
    return OrdersState(
      allOrders: allOrders ?? this.allOrders,
      filteredOrders: filteredOrders ?? this.filteredOrders,
      activePriorityFilter: activePriorityFilter ?? this.activePriorityFilter,
      activeStatusFilter: activeStatusFilter ?? this.activeStatusFilter,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
