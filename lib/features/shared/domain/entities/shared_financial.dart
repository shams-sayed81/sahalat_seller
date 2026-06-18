import 'dart:ui';

class SharedDailyRevenue {
  final String date;
  final double grossAmount;
  final double netAmount;
  final int ordersCount;

  const SharedDailyRevenue({
    required this.date,
    required this.grossAmount,
    required this.netAmount,
    required this.ordersCount,
  });
}

class SharedProductPerformance {
  final int rank;
  final String productName;
  final int unitsSold;
  final double revenue;

  const SharedProductPerformance({
    required this.rank,
    required this.productName,
    required this.unitsSold,
    required this.revenue,
  });
}

class SharedPaymentMethodStat {
  final String methodName;
  final double percentage;
  final int orderCount;
  final Color color;

  const SharedPaymentMethodStat({
    required this.methodName,
    required this.percentage,
    required this.orderCount,
    required this.color,
  });
}
