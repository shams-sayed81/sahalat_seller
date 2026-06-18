class FeedDeliveryAgent {
  final String id;
  final String name;
  final int activeOrdersCount;
  final bool isOnline;
  final String avatarInitials;

  const FeedDeliveryAgent({
    required this.id,
    required this.name,
    required this.activeOrdersCount,
    required this.isOnline,
    required this.avatarInitials,
  });
}

class FeedDeliveryOrder {
  final String id;
  final String status; // 'جاهز للاستلام' or 'قيد التوصيل'
  final String timeLabel; // e.g. 'منذ 2 ساعة'
  final String customerName;
  final String agentName;
  final String address;
  final double price;

  const FeedDeliveryOrder({
    required this.id,
    required this.status,
    required this.timeLabel,
    required this.customerName,
    required this.agentName,
    required this.address,
    required this.price,
  });

  FeedDeliveryOrder copyWith({
    String? id,
    String? status,
    String? timeLabel,
    String? customerName,
    String? agentName,
    String? address,
    double? price,
  }) {
    return FeedDeliveryOrder(
      id: id ?? this.id,
      status: status ?? this.status,
      timeLabel: timeLabel ?? this.timeLabel,
      customerName: customerName ?? this.customerName,
      agentName: agentName ?? this.agentName,
      address: address ?? this.address,
      price: price ?? this.price,
    );
  }
}
