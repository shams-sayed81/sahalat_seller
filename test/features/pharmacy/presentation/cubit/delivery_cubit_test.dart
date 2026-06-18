import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/delivery_cubit.dart';

void main() {
  group('DeliveryCubit Tests', () {
    late DeliveryCubit deliveryCubit;

    setUp(() {
      deliveryCubit = DeliveryCubit();
    });

    tearDown(() {
      deliveryCubit.close();
    });

    test('initial state has loaded mock agents and orders', () {
      expect(deliveryCubit.state.isLoading, isFalse);
      expect(deliveryCubit.state.agents.length, 2);
      expect(deliveryCubit.state.orders.length, 2);
      expect(deliveryCubit.state.activeTab, 'live_tracking');
      
      final firstAgent = deliveryCubit.state.agents.first;
      expect(firstAgent.name, 'عبدالله الغامدي');
      expect(firstAgent.avatarInitials, 'عا');
      
      final firstOrder = deliveryCubit.state.orders.first;
      expect(firstOrder.id, 'ORD-2024-004');
      expect(firstOrder.status, 'جاهز للاستلام');
    });

    test('setTab updates the activeTab state', () {
      deliveryCubit.setTab('delivery_orders');
      expect(deliveryCubit.state.activeTab, 'delivery_orders');
      
      deliveryCubit.setTab('live_tracking');
      expect(deliveryCubit.state.activeTab, 'live_tracking');
    });
  });
}
