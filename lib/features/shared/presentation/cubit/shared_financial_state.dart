import 'package:sahalat/features/shared/domain/entities/shared_financial.dart';

class SharedFinancialState {
  final List<SharedDailyRevenue> dailyRevenues;
  final List<SharedProductPerformance> products;
  final List<SharedPaymentMethodStat> paymentMethods;
  final String activeTab; // 'revenues' | 'orders' | 'products' | 'payments'
  final String selectedDuration; // e.g. 'آخر 7 أيام'
  final bool isLoading;

  const SharedFinancialState({
    required this.dailyRevenues,
    required this.products,
    required this.paymentMethods,
    required this.activeTab,
    required this.selectedDuration,
    required this.isLoading,
  });

  factory SharedFinancialState.initial() => const SharedFinancialState(
        dailyRevenues: [],
        products: [],
        paymentMethods: [],
        activeTab: 'revenues',
        selectedDuration: 'آخر 7 أيام',
        isLoading: false,
      );

  double get totalGross =>
      dailyRevenues.fold(0.0, (sum, d) => sum + d.grossAmount);
  double get vat => totalGross * 0.05;
  double get netRevenue => totalGross * 0.85;
  double get payout => totalGross * 0.80;
  int get totalOrders =>
      dailyRevenues.fold(0, (sum, d) => sum + d.ordersCount);

  SharedFinancialState copyWith({
    List<SharedDailyRevenue>? dailyRevenues,
    List<SharedProductPerformance>? products,
    List<SharedPaymentMethodStat>? paymentMethods,
    String? activeTab,
    String? selectedDuration,
    bool? isLoading,
  }) =>
      SharedFinancialState(
        dailyRevenues: dailyRevenues ?? this.dailyRevenues,
        products: products ?? this.products,
        paymentMethods: paymentMethods ?? this.paymentMethods,
        activeTab: activeTab ?? this.activeTab,
        selectedDuration: selectedDuration ?? this.selectedDuration,
        isLoading: isLoading ?? this.isLoading,
      );
}
