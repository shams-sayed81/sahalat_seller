import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/pharmacy/domain/entities/delivery_models.dart';
import 'delivery_state.dart';

class DeliveryCubit extends Cubit<DeliveryState> {
  DeliveryCubit() : super(DeliveryState.initial()) {
    loadDeliveryData();
  }

  void loadDeliveryData() {
    emit(state.copyWith(isLoading: true));

    final mockAgents = [
      const DeliveryAgent(
        id: '1',
        name: 'عبدالله الغامدي',
        activeOrdersCount: 1,
        isOnline: true,
        avatarInitials: 'عا',
      ),
      const DeliveryAgent(
        id: '2',
        name: 'محمد السالم',
        activeOrdersCount: 2,
        isOnline: true,
        avatarInitials: 'ما',
      ),
    ];

    final mockOrders = [
      const DeliveryOrder(
        id: 'ORD-2024-004',
        status: 'جاهز للاستلام',
        timeLabel: 'منذ 2 ساعة',
        customerName: 'نورة إبراهيم المطيري',
        agentName: 'محمد السالم',
        address: 'حي الملقا، شارع الأمير سلطان، الرياض',
        price: 105.00,
      ),
      const DeliveryOrder(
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
