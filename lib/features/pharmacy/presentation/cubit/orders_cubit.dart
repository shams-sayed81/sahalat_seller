import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/pharmacy/domain/entities/pharmacy_order.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(OrdersState.initial()) {
    loadOrders();
  }

  void loadOrders() {
    emit(state.copyWith(isLoading: true));

    final List<PharmacyOrder> mockOrders = [
      PharmacyOrder(
        id: 'PH-2024-001',
        priority: 'عاجل',
        status: 'جديد',
        timeLabel: 'منذ 1 ساعة',
        customerName: 'أحمد محمد العتيبي',
        customerPhone: '+966501111111',
        requiresPrescription: true,
        prescriptionImageUrl: 'assets/images/mock_prescription.png',
        items: const [
          OrderItem(name: 'أموكسيسيلين 500 مجم', quantity: 2, price: 75.0),
          OrderItem(name: 'باراسيتامول 500 مجم', quantity: 1, price: 22.0),
        ],
        subTotal: 172.0,
        tax: 8.60,
        total: 180.60,
        shippingAddress: 'حي النرجس، شارع التحلية، الرياض',
        paymentMethod: 'الدفع بالتقسيط - Tabby',
        orderDate: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      PharmacyOrder(
        id: 'PH-2024-002',
        priority: 'عادي',
        status: 'مقبول',
        timeLabel: 'منذ 3 ساعات',
        customerName: 'محمد علي السالم',
        customerPhone: '+966502222222',
        requiresPrescription: false,
        items: const [
          OrderItem(name: 'باراسيتامول بيطري 500 مجم', quantity: 2, price: 22.0),
        ],
        subTotal: 44.0,
        tax: 2.20,
        total: 46.20,
        shippingAddress: 'حي الصحافة، طريق الملك عبدالعزيز، الرياض',
        paymentMethod: 'مدى',
        orderDate: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      PharmacyOrder(
        id: 'PH-2024-003',
        priority: 'عاجل',
        status: 'قيد التحضير',
        timeLabel: 'منذ 1 ساعة',
        customerName: 'خالد عبدالله الدوسري',
        customerPhone: '+966503333333',
        requiresPrescription: true,
        prescriptionImageUrl: 'assets/images/mock_prescription.png',
        items: const [
          OrderItem(name: 'سيفيكسيم 400 مجم', quantity: 1, price: 125.0),
        ],
        subTotal: 125.0,
        tax: 6.25,
        total: 131.25,
        shippingAddress: 'حي الياسمين، طريق الملك فهد، الرياض',
        paymentMethod: 'أمريكان إكسبريس',
        orderDate: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      PharmacyOrder(
        id: 'PH-2024-004',
        priority: 'عادي',
        status: 'جاهز',
        timeLabel: 'منذ 1 ساعة',
        customerName: 'نورة إبراهيم المطيري',
        customerPhone: '+966504444444',
        requiresPrescription: false,
        items: const [
          OrderItem(name: 'أموكسيل بيطري 250 مجم', quantity: 1, price: 120.0),
          OrderItem(name: 'محقنة 5 مل معقمة', quantity: 5, price: 3.50),
        ],
        subTotal: 137.50,
        tax: 6.88,
        total: 144.38,
        shippingAddress: 'حي الملقا، شارع الأمير سلطان، الرياض',
        paymentMethod: 'الدفع بالتقسيط - Tamara',
        orderDate: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      PharmacyOrder(
        id: 'PH-2024-005',
        priority: 'عادي',
        status: 'مكتمل',
        timeLabel: 'منذ 2 ساعة',
        customerName: 'سارة حمد الشمري',
        customerPhone: '+966505555555',
        requiresPrescription: false,
        items: const [
          OrderItem(name: 'أوميبرازول 20 مجم', quantity: 2, price: 55.0),
        ],
        subTotal: 110.0,
        tax: 5.50,
        total: 115.50,
        shippingAddress: 'حي الملقا، شارع الأمير سلطان، الرياض',
        paymentMethod: 'الدفع بالتقسيط - Tamara',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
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
    // Instead of deleting, we change status to 'مرفوض' to be clean, or remove it from allOrders list
    final list = List<PharmacyOrder>.from(state.allOrders);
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
    List<PharmacyOrder> list = state.allOrders;

    // Filter by priority
    if (state.activePriorityFilter != 'الكل') {
      list = list.where((o) => o.priority == state.activePriorityFilter).toList();
    }

    // Filter by status
    if (state.activeStatusFilter != 'الكل') {
      list = list.where((o) {
        // Status mapping to match state naming
        return o.status == state.activeStatusFilter;
      }).toList();
    }

    emit(state.copyWith(filteredOrders: list));
  }
}
