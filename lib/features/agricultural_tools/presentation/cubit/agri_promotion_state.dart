import 'package:sahalat/features/agricultural_tools/domain/entities/agri_promotion_models.dart';

class AgriPromotionState {
  final List<AgriPromotion> promotions;
  final bool isLoading;

  const AgriPromotionState({required this.promotions, required this.isLoading});

  factory AgriPromotionState.initial() =>
      const AgriPromotionState(promotions: [], isLoading: false);

  List<AgriPromotion> get activePromotions =>
      promotions.where((p) => p.isActive).toList();

  int get totalUsage =>
      promotions.fold(0, (sum, p) => sum + p.usageCount);

  double get conversionRate {
    if (promotions.isEmpty) return 0;
    final active = activePromotions.length;
    return active > 0 ? 18.5 : 0;
  }

  AgriPromotionState copyWith({
    List<AgriPromotion>? promotions,
    bool? isLoading,
  }) =>
      AgriPromotionState(
        promotions: promotions ?? this.promotions,
        isLoading: isLoading ?? this.isLoading,
      );
}
