import 'package:sahalat/features/feed_company/domain/entities/feed_promotion_models.dart';

class FeedPromotionState {
  final List<FeedPromotion> promotions;
  final bool isLoading;

  const FeedPromotionState({required this.promotions, required this.isLoading});

  factory FeedPromotionState.initial() =>
      const FeedPromotionState(promotions: [], isLoading: false);

  List<FeedPromotion> get activePromotions =>
      promotions.where((p) => p.isActive).toList();

  int get totalUsage =>
      promotions.fold(0, (sum, p) => sum + p.usageCount);

  double get conversionRate {
    if (promotions.isEmpty) return 0;
    final active = activePromotions.length;
    return active > 0 ? 18.5 : 0;
  }

  FeedPromotionState copyWith({
    List<FeedPromotion>? promotions,
    bool? isLoading,
  }) =>
      FeedPromotionState(
        promotions: promotions ?? this.promotions,
        isLoading: isLoading ?? this.isLoading,
      );
}
