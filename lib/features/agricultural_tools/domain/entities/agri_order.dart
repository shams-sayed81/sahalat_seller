class AgriOrderItem {
  final String name;
  final int quantity;
  final double price;

  const AgriOrderItem({
    required this.name,
    required this.quantity,
    required this.price,
  });

  double get total => price * quantity;
}

class AgriOrder {
  final String id;
  final String priority; // 'عاجل' or 'عادي'
  final String status; // 'طلب جديد', 'مقبول', 'قيد التجهيز', 'جاهز للتسليم', 'تم التسليم'
  final String timeLabel; // e.g. 'منذ 3 ساعة'
  final String customerName;
  final String customerPhone;
  final List<AgriOrderItem> items;
  final double total;
  final String shippingAddress;
  final String paymentMethod; // e.g. Apple Pay, مدى, STC Pay, ماستركارد
  final DateTime orderDate;
  final String? deliveryAgentName;

  const AgriOrder({
    required this.id,
    required this.priority,
    required this.status,
    required this.timeLabel,
    required this.customerName,
    required this.customerPhone,
    required this.items,
    required this.total,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.orderDate,
    this.deliveryAgentName,
  });

  AgriOrder copyWith({
    String? id,
    String? priority,
    String? status,
    String? timeLabel,
    String? customerName,
    String? customerPhone,
    List<AgriOrderItem>? items,
    double? total,
    String? shippingAddress,
    String? paymentMethod,
    DateTime? orderDate,
    String? deliveryAgentName,
  }) {
    return AgriOrder(
      id: id ?? this.id,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      timeLabel: timeLabel ?? this.timeLabel,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      items: items ?? this.items,
      total: total ?? this.total,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderDate: orderDate ?? this.orderDate,
      deliveryAgentName: deliveryAgentName ?? this.deliveryAgentName,
    );
  }
}
