import 'package:sahalat/features/pharmacy/domain/entities/promotion_models.dart';

class PromotionState {
  final List<Promotion> promotions;
  final bool isLoading;

  const PromotionState({required this.promotions, required this.isLoading});

  factory PromotionState.initial() =>
      const PromotionState(promotions: [], isLoading: false);

  List<Promotion> get activePromotions =>
      promotions.where((p) => p.isActive).toList();

  int get totalUsage =>
      promotions.fold(0, (sum, p) => sum + p.usageCount);

  double get conversionRate {
    if (promotions.isEmpty) return 0;
    final active = activePromotions.length;
    return active > 0 ? 18.5 : 0;
  }

  PromotionState copyWith({
    List<Promotion>? promotions,
    bool? isLoading,
  }) =>
      PromotionState(
        promotions: promotions ?? this.promotions,
        isLoading: isLoading ?? this.isLoading,
      );
}
