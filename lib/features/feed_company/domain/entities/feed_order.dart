class FeedOrderItem {
  final String name;
  final int quantity;
  final double price;

  const FeedOrderItem({
    required this.name,
    required this.quantity,
    required this.price,
  });

  double get total => price * quantity;
}

class FeedOrder {
  final String id;
  final String priority; // 'عاجل' or 'عادي'
  final String status; // 'جديد', 'مقبول', 'قيد التحضير', 'جاهز', 'مكتمل'
  final String timeLabel; // e.g. 'منذ 1 ساعة'
  final String customerName;
  final String customerPhone;
  final bool requiresPrescription;
  final String? prescriptionImageUrl;
  final List<FeedOrderItem> items;
  final double subTotal;
  final double tax;
  final double total;
  final String shippingAddress;
  final String paymentMethod;
  final DateTime orderDate;
  final String? deliveryAgentName;

  const FeedOrder({
    required this.id,
    required this.priority,
    required this.status,
    required this.timeLabel,
    required this.customerName,
    required this.customerPhone,
    required this.requiresPrescription,
    this.prescriptionImageUrl,
    required this.items,
    required this.subTotal,
    required this.tax,
    required this.total,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.orderDate,
    this.deliveryAgentName,
  });

  FeedOrder copyWith({
    String? id,
    String? priority,
    String? status,
    String? timeLabel,
    String? customerName,
    String? customerPhone,
    bool? requiresPrescription,
    String? prescriptionImageUrl,
    List<FeedOrderItem>? items,
    double? subTotal,
    double? tax,
    double? total,
    String? shippingAddress,
    String? paymentMethod,
    DateTime? orderDate,
    String? deliveryAgentName,
  }) {
    return FeedOrder(
      id: id ?? this.id,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      timeLabel: timeLabel ?? this.timeLabel,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      requiresPrescription: requiresPrescription ?? this.requiresPrescription,
      prescriptionImageUrl: prescriptionImageUrl ?? this.prescriptionImageUrl,
      items: items ?? this.items,
      subTotal: subTotal ?? this.subTotal,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderDate: orderDate ?? this.orderDate,
      deliveryAgentName: deliveryAgentName ?? this.deliveryAgentName,
    );
  }
}
