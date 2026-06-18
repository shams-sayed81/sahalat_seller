import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_order.dart';
import 'agri_orders_state.dart';

class AgriOrdersCubit extends Cubit<AgriOrdersState> {
  AgriOrdersCubit() : super(AgriOrdersState.initial()) {
    loadOrders();
  }

  void loadOrders() {
    emit(state.copyWith(isLoading: true));

    final mockOrders = [
      AgriOrder(
        id: 'ORD-2024-001',
        priority: 'عاجل',
        status: 'طلب جديد',
        timeLabel: 'منذ ٣ ساعة',
        customerName: 'أحمد محمد العتيبي',
        customerPhone: '+966501111111',
        items: const [
          AgriOrderItem(name: 'فأس تقليم أشجار - رأس مزدوج', quantity: 2, price: 65.0),
          AgriOrderItem(name: 'معول حفر - مقبض خشبي', quantity: 3, price: 35.0),
        ],
        total: 283.50,
        shippingAddress: 'حي النرجس، شارع التحلية، الرياض',
        paymentMethod: 'مدى',
        orderDate: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      AgriOrder(
        id: 'ORD-2024-002',
        priority: 'عادي',
        status: 'مقبول',
        timeLabel: 'منذ ٣ ساعة',
        customerName: 'فاطمة سعيد القحطاني',
        customerPhone: '+966502222222',
        items: const [
          AgriOrderItem(name: 'منجل حصاد قمح - شفرة فولاذية', quantity: 5, price: 45.0),
        ],
        total: 267.75,
        shippingAddress: 'حي العليا، شارع التحرير، الرياض',
        paymentMethod: 'Apple Pay',
        orderDate: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      AgriOrder(
        id: 'ORD-2024-003',
        priority: 'عاجل',
        status: 'قيد التجهيز',
        timeLabel: 'منذ ٣ ساعة',
        customerName: 'خالد عبدالله الدوسري',
        customerPhone: '+966503333333',
        items: const [
          AgriOrderItem(name: 'مضخة ري كهربائية - 1 حصان', quantity: 2, price: 450.0),
        ],
        total: 971.25,
        shippingAddress: 'حي الياسمين، طريق الملك فهد، الرياض',
        paymentMethod: 'مدى',
        orderDate: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      AgriOrder(
        id: 'ORD-2024-004',
        priority: 'عادي',
        status: 'جاهز للتسليم',
        timeLabel: 'منذ ٣ ساعة',
        customerName: 'نورة إبراهيم المطيري',
        customerPhone: '+966504444444',
        items: const [
          AgriOrderItem(name: 'رشاش ري دوار - تغطية 360 درجة', quantity: 1, price: 85.0),
        ],
        total: 105.00,
        shippingAddress: 'حي الملقا، شارع الأمير سلطان، الرياض',
        paymentMethod: 'STC Pay',
        orderDate: DateTime.now().subtract(const Duration(hours: 3)),
        deliveryAgentName: 'محمد السالم',
      ),
      AgriOrder(
        id: 'ORD-2024-005',
        priority: 'عادي',
        status: 'تم التسليم',
        timeLabel: 'منذ ٥ ساعة',
        customerName: 'سارة حمد الشمري',
        customerPhone: '+966505555555',
        items: const [
          AgriOrderItem(name: 'خرطوم ري قابل للتمدد - 30 متر', quantity: 2, price: 120.0),
        ],
        total: 252.00,
        shippingAddress: 'حي النرجس، شارع التخصصي، الرياض',
        paymentMethod: 'ماستركارد',
        orderDate: DateTime.now().subtract(const Duration(hours: 5)),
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
    final list = List<AgriOrder>.from(state.allOrders);
    list.removeWhere((o) => o.id == orderId);
    emit(state.copyWith(allOrders: list));
    _applyFilters();
  }

  void prepareOrder(String orderId) {
    _updateOrderStatus(orderId, 'قيد التجهيز');
  }

  void markAsReady(String orderId) {
    _updateOrderStatus(orderId, 'جاهز للتسليم');
  }

  void markAsDelivered(String orderId) {
    _updateOrderStatus(orderId, 'تم التسليم');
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
    List<AgriOrder> list = state.allOrders;

    if (state.activePriorityFilter != 'الكل') {
      list = list.where((o) => o.priority == state.activePriorityFilter).toList();
    }

    if (state.activeStatusFilter != 'الكل') {
      list = list.where((o) => o.status == state.activeStatusFilter).toList();
    }

    emit(state.copyWith(filteredOrders: list));
  }
}
