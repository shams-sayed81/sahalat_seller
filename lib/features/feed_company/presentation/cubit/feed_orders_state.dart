import 'package:sahalat/features/feed_company/domain/entities/feed_order.dart';

class FeedOrdersState {
  final List<FeedOrder> allOrders;
  final List<FeedOrder> filteredOrders;
  final String activePriorityFilter; // 'الكل', 'عاجل', 'عادي'
  final String activeStatusFilter; // 'الكل', 'جديد', 'مقبول', 'قيد التحضير', 'جاهز', 'مكتمل'
  final bool isLoading;
  final String? errorMessage;

  const FeedOrdersState({
    required this.allOrders,
    required this.filteredOrders,
    required this.activePriorityFilter,
    required this.activeStatusFilter,
    required this.isLoading,
    this.errorMessage,
  });

  factory FeedOrdersState.initial() {
    return const FeedOrdersState(
      allOrders: [],
      filteredOrders: [],
      activePriorityFilter: 'الكل',
      activeStatusFilter: 'الكل',
      isLoading: false,
      errorMessage: null,
    );
  }

  FeedOrdersState copyWith({
    List<FeedOrder>? allOrders,
    List<FeedOrder>? filteredOrders,
    String? activePriorityFilter,
    String? activeStatusFilter,
    bool? isLoading,
    String? errorMessage,
  }) {
    return FeedOrdersState(
      allOrders: allOrders ?? this.allOrders,
      filteredOrders: filteredOrders ?? this.filteredOrders,
      activePriorityFilter: activePriorityFilter ?? this.activePriorityFilter,
      activeStatusFilter: activeStatusFilter ?? this.activeStatusFilter,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
