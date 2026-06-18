import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/pharmacy/domain/entities/promotion_models.dart';
import 'promotion_state.dart';

class PromotionCubit extends Cubit<PromotionState> {
  PromotionCubit() : super(PromotionState.initial()) {
    _loadMockData();
  }

  void _loadMockData() {
    emit(state.copyWith(isLoading: true));
    final promos = [
      Promotion(
        id: '1',
        name: 'خصم 20% على جميع المضادات الحيوية',
        type: PromotionType.percentageDiscount,
        percentageValue: 20,
        couponCode: 'ANTIBIO20',
        startDate: DateTime(2024, 11, 1),
        endDate: DateTime(2024, 11, 30),
        usageLimit: 100,
        usageCount: 45,
        isActive: true,
        targetCategories: ['أدوية', 'مضادات حيوية'],
        targetRegions: ['الرياض', 'العليا'],
      ),
      Promotion(
        id: '2',
        name: 'اشتري 2 واحصل على الثالث مجاناً - الفيتامينات',
        type: PromotionType.buyXGetY,
        freeProducts: 1,
        startDate: DateTime(2024, 11, 1),
        endDate: DateTime(2024, 11, 10),
        usageLimit: 100,
        usageCount: 23,
        isActive: true,
        targetCategories: ['فيتامينات', 'مكملات غذائية'],
        targetRegions: ['الرياض'],
      ),
      Promotion(
        id: '3',
        name: 'خصم 50 ريال على الطلبات فوق 500 ريال',
        type: PromotionType.fixedDiscount,
        fixedValue: 50,
        couponCode: 'SAVE50',
        startDate: DateTime(2024, 11, 1),
        endDate: DateTime(2024, 12, 31),
        usageLimit: 200,
        usageCount: 67,
        isActive: true,
        targetCategories: [],
        targetRegions: ['الرياض', 'جدة', 'الدمام'],
      ),
    ];
    emit(state.copyWith(promotions: promos, isLoading: false));
  }

  void addPromotion(Promotion promo) {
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

  void updatePromotion(Promotion updated) {
    final list =
        state.promotions.map((p) => p.id == updated.id ? updated : p).toList();
    emit(state.copyWith(promotions: list));
  }
}
