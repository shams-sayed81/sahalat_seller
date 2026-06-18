import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/orders_cubit.dart';

void main() {
  group('OrdersCubit Tests', () {
    late OrdersCubit ordersCubit;

    setUp(() {
      ordersCubit = OrdersCubit();
    });

    tearDown(() {
      ordersCubit.close();
    });

    test('initial state has loaded mock orders', () {
      expect(ordersCubit.state.isLoading, isFalse);
      expect(ordersCubit.state.allOrders.length, 5);
      expect(ordersCubit.state.filteredOrders.length, 5);
      expect(ordersCubit.state.activePriorityFilter, 'الكل');
      expect(ordersCubit.state.activeStatusFilter, 'الكل');
    });

    test('acceptOrder updates the order status to مقبول', () {
      ordersCubit.acceptOrder('PH-2024-001');
      final updatedOrder = ordersCubit.state.allOrders.firstWhere((o) => o.id == 'PH-2024-001');
      expect(updatedOrder.status, 'مقبول');
    });

    test('rejectOrder removes the order from allOrders', () {
      ordersCubit.rejectOrder('PH-2024-001');
      expect(ordersCubit.state.allOrders.any((o) => o.id == 'PH-2024-001'), isFalse);
      expect(ordersCubit.state.allOrders.length, 4);
    });

    test('prepareOrder updates the order status to قيد التحضير', () {
      ordersCubit.prepareOrder('PH-2024-002');
      final updatedOrder = ordersCubit.state.allOrders.firstWhere((o) => o.id == 'PH-2024-002');
      expect(updatedOrder.status, 'قيد التحضير');
    });

    test('markAsReady updates the order status to جاهز', () {
      ordersCubit.markAsReady('PH-2024-002');
      final updatedOrder = ordersCubit.state.allOrders.firstWhere((o) => o.id == 'PH-2024-002');
      expect(updatedOrder.status, 'جاهز');
    });

    test('markAsDelivered updates the order status to مكتمل', () {
      ordersCubit.markAsDelivered('PH-2024-002');
      final updatedOrder = ordersCubit.state.allOrders.firstWhere((o) => o.id == 'PH-2024-002');
      expect(updatedOrder.status, 'مكتمل');
    });

    test('setPriorityFilter filters orders by priority', () {
      // Set to 'عاجل'
      ordersCubit.setPriorityFilter('عاجل');
      expect(ordersCubit.state.activePriorityFilter, 'عاجل');
      // PH-2024-001 and PH-2024-003 are 'عاجل'
      expect(ordersCubit.state.filteredOrders.length, 2);
      expect(ordersCubit.state.filteredOrders.every((o) => o.priority == 'عاجل'), isTrue);

      // Reset to 'الكل'
      ordersCubit.setPriorityFilter('الكل');
      expect(ordersCubit.state.filteredOrders.length, 5);
    });

    test('setStatusFilter filters orders by status', () {
      // Set to 'جاهز'
      ordersCubit.setStatusFilter('جاهز');
      expect(ordersCubit.state.activeStatusFilter, 'جاهز');
      // Only PH-2024-004 is 'جاهز'
      expect(ordersCubit.state.filteredOrders.length, 1);
      expect(ordersCubit.state.filteredOrders.first.id, 'PH-2024-004');
    });
  });
}
