import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_delivery_models.dart';
import 'agri_delivery_state.dart';

class AgriDeliveryCubit extends Cubit<AgriDeliveryState> {
  AgriDeliveryCubit() : super(AgriDeliveryState.initial()) {
    loadDeliveryData();
  }

  void loadDeliveryData() {
    emit(state.copyWith(isLoading: true));

    final mockAgents = [
      const AgriDeliveryAgent(
        id: '1',
        name: 'عبدالله الغامدي',
        activeOrdersCount: 1,
        isOnline: true,
        avatarInitials: 'عا',
      ),
      const AgriDeliveryAgent(
        id: '2',
        name: 'محمد السالم',
        activeOrdersCount: 2,
        isOnline: true,
        avatarInitials: 'ما',
      ),
    ];

    final mockOrders = [
      const AgriDeliveryOrder(
        id: 'ORD-2024-004',
        status: 'جاهز للاستلام',
        timeLabel: 'منذ ٣ ساعة',
        customerName: 'نورة إبراهيم المطيري',
        agentName: 'محمد السالم',
        address: 'حي الملقا، شارع الأمير سلطان، الرياض',
        price: 105.00,
      ),
      const AgriDeliveryOrder(
        id: 'ORD-2024-005',
        status: 'قيد التوصيل',
        timeLabel: 'منذ ٥ ساعة',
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
