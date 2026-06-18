import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/feed_company/domain/entities/feed_delivery_models.dart';
import 'feed_delivery_state.dart';

class FeedDeliveryCubit extends Cubit<FeedDeliveryState> {
  FeedDeliveryCubit() : super(FeedDeliveryState.initial()) {
    loadDeliveryData();
  }

  void loadDeliveryData() {
    emit(state.copyWith(isLoading: true));

    final mockAgents = [
      const FeedDeliveryAgent(
        id: '1',
        name: 'عبدالله الغامدي',
        activeOrdersCount: 1,
        isOnline: true,
        avatarInitials: 'عا',
      ),
      const FeedDeliveryAgent(
        id: '2',
        name: 'محمد السالم',
        activeOrdersCount: 2,
        isOnline: true,
        avatarInitials: 'ما',
      ),
    ];

    final mockOrders = [
      const FeedDeliveryOrder(
        id: 'ORD-2024-004',
        status: 'جاهز للاستلام',
        timeLabel: 'منذ 2 ساعة',
        customerName: 'نورة إبراهيم المطيري',
        agentName: 'محمد السالم',
        address: 'حي الملقا، شارع الأمير سلطان، الرياض',
        price: 105.00,
      ),
      const FeedDeliveryOrder(
        id: 'ORD-2024-005',
        status: 'قيد التوصيل',
        timeLabel: 'منذ 4 ساعة',
        customerName: 'سارة حمد الشمري',
        agentName: 'عبدالله الغامدي',
        address: 'حي النرجس، شارع التخصصي، الرياض',
        price: 252.00,
      ),
    ];

    emit(state.copyWith(
      agents: mockAgents,
      orders: mockOrders,
      isLoading: false,
    ));
  }

  void setTab(String tab) {
    emit(state.copyWith(activeTab: tab));
  }
}
