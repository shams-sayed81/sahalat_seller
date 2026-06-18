import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_promotion_models.dart';
import 'agri_promotion_state.dart';

class AgriPromotionCubit extends Cubit<AgriPromotionState> {
  AgriPromotionCubit() : super(AgriPromotionState.initial()) {
    _loadMockData();
  }

  void _loadMockData() {
    emit(state.copyWith(isLoading: true));
    final promos = [
      AgriPromotion(
        id: '1',
        name: 'خصم 15% على جميع أدوات الحراثة',
        type: AgriPromotionType.percentageDiscount,
        percentageValue: 15,
        couponCode: 'PLOW15',
        startDate: DateTime(2026, 6, 1),
        endDate: DateTime(2026, 6, 30),
        usageLimit: 150,
        usageCount: 42,
        isActive: true,
        targetCategories: const ['أدوات الحراثة'],
        targetRegions: const ['الرياض', 'الخرج'],
      ),
      AgriPromotion(
        id: '2',
        name: 'اشتري 2 واحصل على الثالث مجاناً - رشاشات ري دوارة',
        type: AgriPromotionType.buyXGetY,
        freeProducts: 1,
        startDate: DateTime(2026, 6, 1),
        endDate: DateTime(2026, 6, 15),
        usageLimit: 100,
        usageCount: 18,
        isActive: true,
        targetCategories: const ['أدوات الري'],
        targetRegions: const ['الرياض'],
      ),
      AgriPromotion(
        id: '3',
        name: 'خصم 50 ريال على الطلبات فوق 500 ريال',
        type: AgriPromotionType.fixedDiscount,
        fixedValue: 50,
        couponCode: 'AGRI50',
        startDate: DateTime(2026, 6, 1),
        endDate: DateTime(2026, 7, 31),
        usageLimit: 200,
        usageCount: 75,
        isActive: true,
        targetCategories: const [],
        targetRegions: const ['الرياض', 'القصيم', 'الدمام'],
      ),
    ];
    emit(state.copyWith(promotions: promos, isLoading: false));
  }

  void addPromotion(AgriPromotion promo) {
    emit(state.copyWith(promotions: [...state.promotions, promo]));
  }

  void togglePromotion(String id) {
    final updated = state.promotions.map((p) {
      if (p.id == id) return p.copyWith(isActive: !p.isActive);
      return p;
    }).toList();
    emit(state.copyWith(promotions: updated));
  }

  void deletePromotion(String id) {
    emit(state.copyWith(
        promotions: state.promotions.where((p) => p.id != id).toList()));
  }

  void updatePromotion(AgriPromotion updated) {
    final list =
        state.promotions.map((p) => p.id == updated.id ? updated : p).toList();
    emit(state.copyWith(promotions: list));
  }
}
