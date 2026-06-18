import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/feed_company/domain/entities/feed_order.dart';
import 'feed_orders_state.dart';

class FeedOrdersCubit extends Cubit<FeedOrdersState> {
  FeedOrdersCubit() : super(FeedOrdersState.initial()) {
    loadOrders();
  }

  void loadOrders() {
    emit(state.copyWith(isLoading: true));

    final mockOrders = [
      FeedOrder(
        id: 'ORD-2024-001',
        priority: 'عاجل',
        status: 'جديد',
        timeLabel: 'منذ 1 ساعة',
        customerName: 'أحمد محمد العتيبي',
        customerPhone: '+966501111111',
        requiresPrescription: false,
        items: const [
          FeedOrderItem(name: 'أموكسيسيلين 500 مجم', quantity: 2, price: 75.0),
          FeedOrderItem(name: 'فيتامينات متعددة للماشية', quantity: 1, price: 120.0),
        ],
        subTotal: 270.0,
        tax: 13.50,
        total: 283.50,
        shippingAddress: 'حي النرجس، شارع التحلية، الرياض',
        paymentMethod: 'مدى',
        orderDate: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      FeedOrder(
        id: 'ORD-2024-002',
        priority: 'عادي',
        status: 'مقبول',
        timeLabel: 'منذ 3 ساعات',
        customerName: 'فاطمة سعيد القحطاني',
        customerPhone: '+966502222222',
        requiresPrescription: false,
        items: const [
          FeedOrderItem(name: 'علاج الطفيليات الخارجية', quantity: 3, price: 85.0),
        ],
        subTotal: 255.0,
        tax: 12.75,
        total: 267.75,
        shippingAddress: 'حي العقيق، شارع التخصصي، الرياض',
        paymentMethod: 'Apple Pay',
        orderDate: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      FeedOrder(
        id: 'ORD-2024-003',
        priority: 'عاجل',
        status: 'قيد التحضير',
        timeLabel: 'منذ 1 ساعة',
        customerName: 'خالد عبدالله الدوسري',
        customerPhone: '+966503333333',
        requiresPrescription: false,
        items: const [
          FeedOrderItem(name: 'أعلاف مركزة للأبقار - 50 كجم', quantity: 5, price: 185.0),
        ],
        subTotal: 925.0,
        tax: 46.25,
        total: 971.25,
        shippingAddress: 'حي الياسمين، طريق الملك فهد، الرياض',
        paymentMethod: 'مدى',
        orderDate: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      FeedOrder(
        id: 'ORD-2024-004',
        priority: 'عادي',
        status: 'جاهز',
        timeLabel: 'منذ 1 ساعة',
        customerName: 'نورة إبراهيم المطيري',
        customerPhone: '+966504444444',
        requiresPrescription: false,
        items: const [
          FeedOrderItem(name: 'محقنة بيطرية 5 مل', quantity: 40, price: 2.50),
        ],
        subTotal: 100.0,
        tax: 5.00,
        total: 105.00,
        shippingAddress: 'حي الملقا، شارع الأمير سلطان، الرياض',
        paymentMethod: 'STC Pay',
        orderDate: DateTime.now().subtract(const Duration(hours: 1)),
        deliveryAgentName: 'محمد السالم',
      ),
      FeedOrder(
        id: 'ORD-2024-005',
        priority: 'عادي',
        status: 'مكتمل',
        timeLabel: 'منذ 2 ساعة',
        customerName: 'سارة حمد الشمري',
        customerPhone: '+966505555555',
        requiresPrescription: false,
        items: const [
          FeedOrderItem(name: 'فيتامينات متعددة للماشية', quantity: 2, price: 120.0),
        ],
        subTotal: 240.0,
        tax: 12.00,
        total: 252.00,
        shippingAddress: 'حي النرجس، شارع التخصصي، الرياض',
        paymentMethod: 'ماستركارد',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
        deliveryAgentName: 'عبدالله الغامدي',
      ),
    ];

    emit(state.copyWith(
      allOrders: mockOrders,
      isLoading: false,
    ));
    _applyFilters();
  }

  void acceptOrder(String orderId) {
    _updateOrderStatus(orderId, 'مقبول');
  }

  void rejectOrder(String orderId) {
    final list = List<FeedOrder>.from(state.allOrders);
    list.removeWhere((o) => o.id == orderId);
    emit(state.copyWith(allOrders: list));
    _applyFilters();
  }

  void prepareOrder(String orderId) {
    _updateOrderStatus(orderId, 'قيد التحضير');
  }

  void markAsReady(String orderId) {
    _updateOrderStatus(orderId, 'جاهز');
  }

  void markAsDelivered(String orderId) {
    _updateOrderStatus(orderId, 'مكتمل');
  }

  void setPriorityFilter(String priority) {
    emit(state.copyWith(activePriorityFilter: priority));
    _applyFilters();
  }

  void setStatusFilter(String status) {
    emit(state.copyWith(activeStatusFilter: status));
    _applyFilters();
  }

  void _updateOrderStatus(String orderId, String newStatus) {
    final updated = state.allOrders.map((o) {
      if (o.id == orderId) {
        return o.copyWith(status: newStatus);
      }
      return o;
    }).toList();

    emit(state.copyWith(allOrders: updated));
    _applyFilters();
  }

  void _applyFilters() {
    List<FeedOrder> list = state.allOrders;

    if (state.activePriorityFilter != 'الكل') {
      list = list.where((o) => o.priority == state.activePriorityFilter).toList();
    }

    if (state.activeStatusFilter != 'الكل') {
      list = list.where((o) => o.status == state.activeStatusFilter).toList();
    }

    emit(state.copyWith(filteredOrders: list));
  }
}
