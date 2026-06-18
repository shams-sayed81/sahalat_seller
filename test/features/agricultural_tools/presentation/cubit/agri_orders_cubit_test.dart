import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_orders_cubit.dart';

void main() {
  group('AgriOrdersCubit Tests', () {
    late AgriOrdersCubit ordersCubit;

    setUp(() {
      ordersCubit = AgriOrdersCubit();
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
      ordersCubit.acceptOrder('ORD-2024-001');
      final updatedOrder = ordersCubit.state.allOrders.firstWhere((o) => o.id == 'ORD-2024-001');
      expect(updatedOrder.status, 'مقبول');
    });

    test('rejectOrder removes the order from allOrders', () {
      ordersCubit.rejectOrder('ORD-2024-001');
      expect(ordersCubit.state.allOrders.any((o) => o.id == 'ORD-2024-001'), isFalse);
      expect(ordersCubit.state.allOrders.length, 4);
    });

    test('prepareOrder updates the order status to قيد التجهيز', () {
      ordersCubit.prepareOrder('ORD-2024-002');
      final updatedOrder = ordersCubit.state.allOrders.firstWhere((o) => o.id == 'ORD-2024-002');
      expect(updatedOrder.status, 'قيد التجهيز');
    });

    test('markAsReady updates the order status to جاهز للتسليم', () {
      ordersCubit.markAsReady('ORD-2024-002');
      final updatedOrder = ordersCubit.state.allOrders.firstWhere((o) => o.id == 'ORD-2024-002');
      expect(updatedOrder.status, 'جاهز للتسليم');
    });

    test('markAsDelivered updates the order status to تم التسليم', () {
      ordersCubit.markAsDelivered('ORD-2024-002');
      final updatedOrder = ordersCubit.state.allOrders.firstWhere((o) => o.id == 'ORD-2024-002');
      expect(updatedOrder.status, 'تم التسليم');
    });

    test('setPriorityFilter filters orders by priority', () {
      ordersCubit.setPriorityFilter('عاجل');
      expect(ordersCubit.state.activePriorityFilter, 'عاجل');
      expect(ordersCubit.state.filteredOrders.length, 2);
      expect(ordersCubit.state.filteredOrders.every((o) => o.priority == 'عاجل'), isTrue);

      ordersCubit.setPriorityFilter('الكل');
      expect(ordersCubit.state.filteredOrders.length, 5);
    });

    test('setStatusFilter filters orders by status', () {
      ordersCubit.setStatusFilter('جاهز للتسليم');
      expect(ordersCubit.state.activeStatusFilter, 'جاهز للتسليم');
      expect(ordersCubit.state.filteredOrders.length, 1);
      expect(ordersCubit.state.filteredOrders.first.id, 'ORD-2024-004');
    });
  });
}
