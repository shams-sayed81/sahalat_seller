import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_delivery_cubit.dart';

void main() {
  group('AgriDeliveryCubit Tests', () {
    late AgriDeliveryCubit deliveryCubit;

    setUp(() {
      deliveryCubit = AgriDeliveryCubit();
    });

    tearDown(() {
      deliveryCubit.close();
    });

    test('initial state has loaded mock agents and orders', () {
      expect(deliveryCubit.state.isLoading, isFalse);
      expect(deliveryCubit.state.agents.length, 2);
      expect(deliveryCubit.state.orders.length, 2);
      expect(deliveryCubit.state.activeTab, 'التتبع المباشر');
    });

    test('setTab updates activeTab state', () {
      deliveryCubit.setTab('طلبات التوصيل');
      expect(deliveryCubit.state.activeTab, 'طلبات التوصيل');
    });
  });
}
