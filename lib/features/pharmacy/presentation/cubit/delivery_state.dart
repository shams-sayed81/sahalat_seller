import 'package:sahalat/features/pharmacy/domain/entities/delivery_models.dart';

class DeliveryState {
  final List<DeliveryAgent> agents;
  final List<DeliveryOrder> orders;
  final String activeTab; // 'live_tracking' or 'delivery_orders'
  final bool isLoading;
  final String? errorMessage;

  const DeliveryState({
    required this.agents,
    required this.orders,
    required this.activeTab,
    required this.isLoading,
    this.errorMessage,
  });

  factory DeliveryState.initial() {
    return const DeliveryState(
      agents: [],
      orders: [],
      activeTab: 'live_tracking',
      isLoading: false,
      errorMessage: null,
    );
  }

  DeliveryState copyWith({
    List<DeliveryAgent>? agents,
    List<DeliveryOrder>? orders,
    String? activeTab,
    bool? isLoading,
    String? errorMessage,
  }) {
    return DeliveryState(
      agents: agents ?? this.agents,
      orders: orders ?? this.orders,
      activeTab: activeTab ?? this.activeTab,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
