import 'package:sahalat/features/feed_company/domain/entities/feed_delivery_models.dart';

class FeedDeliveryState {
  final List<FeedDeliveryAgent> agents;
  final List<FeedDeliveryOrder> orders;
  final String activeTab; // 'live_tracking' or 'delivery_orders'
  final bool isLoading;
  final String? errorMessage;

  const FeedDeliveryState({
    required this.agents,
    required this.orders,
    required this.activeTab,
    required this.isLoading,
    this.errorMessage,
  });

  factory FeedDeliveryState.initial() {
    return const FeedDeliveryState(
      agents: [],
      orders: [],
      activeTab: 'live_tracking',
      isLoading: false,
      errorMessage: null,
    );
  }

  FeedDeliveryState copyWith({
    List<FeedDeliveryAgent>? agents,
    List<FeedDeliveryOrder>? orders,
    String? activeTab,
    bool? isLoading,
    String? errorMessage,
  }) {
    return FeedDeliveryState(
      agents: agents ?? this.agents,
      orders: orders ?? this.orders,
      activeTab: activeTab ?? this.activeTab,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
