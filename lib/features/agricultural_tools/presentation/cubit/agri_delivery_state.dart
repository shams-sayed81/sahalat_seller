import 'package:sahalat/features/agricultural_tools/domain/entities/agri_delivery_models.dart';

class AgriDeliveryState {
  final List<AgriDeliveryAgent> agents;
  final List<AgriDeliveryOrder> orders;
  final String activeTab; // 'التتبع المباشر', 'طلبات التوصيل'
  final bool isLoading;

  const AgriDeliveryState({
    required this.agents,
    required this.orders,
    required this.activeTab,
    required this.isLoading,
  });

  factory AgriDeliveryState.initial() {
    return const AgriDeliveryState(
      agents: [],
      orders: [],
      activeTab: 'التتبع المباشر',
      isLoading: false,
    );
  }

  AgriDeliveryState copyWith({
    List<AgriDeliveryAgent>? agents,
    List<AgriDeliveryOrder>? orders,
    String? activeTab,
    bool? isLoading,
  }) {
    return AgriDeliveryState(
      agents: agents ?? this.agents,
      orders: orders ?? this.orders,
      activeTab: activeTab ?? this.activeTab,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
