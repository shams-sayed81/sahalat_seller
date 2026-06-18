import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/feed_company/domain/entities/feed_promotion_models.dart';
import 'feed_promotion_state.dart';

class FeedPromotionCubit extends Cubit<FeedPromotionState> {
  FeedPromotionCubit() : super(FeedPromotionState.initial()) {
    _loadMockData();
  }

  void _loadMockData() {
    emit(state.copyWith(isLoading: true));
    final promos = [
      FeedPromotion(
        id: '1',
        name: 'خصم 15% على جميع أنواع الأعلاف المركزة',
        type: FeedPromotionType.percentageDiscount,
        percentageValue: 15,
        couponCode: 'CONC15',
        startDate: DateTime(2024, 11, 1),
        endDate: DateTime(2024, 11, 30),
        usageLimit: 150,
        usageCount: 55,
        isActive: true,
        targetCategories: ['أعلاف مركزة', 'دواجن'],
        targetRegions: ['الرياض', 'الخرج'],
      ),
      FeedPromotion(
        id: '2',
        name: 'اشتري 2 واحصل على الثالث مجاناً - فيتامينات تسمين',
        type: FeedPromotionType.buyXGetY,
        freeProducts: 1,
        startDate: DateTime(2024, 11, 1),
        endDate: DateTime(2024, 11, 10),
        usageLimit: 100,
        usageCount: 23,
        isActive: true,
        targetCategories: ['مكملات تسمين', 'فيتامينات'],
        targetRegions: ['الرياض'],
      ),
      FeedPromotion(
        id: '3',
        name: 'خصم 100 ريال على طلبات الأعلاف فوق 1000 ريال',
        type: FeedPromotionType.fixedDiscount,
        fixedValue: 100,
        couponCode: 'FEED100',
        startDate: DateTime(2024, 11, 1),
        endDate: DateTime(2024, 12, 31),
        usageLimit: 250,
        usageCount: 88,
        isActive: true,
        targetCategories: [],
        targetRegions: ['الرياض', 'القصيم', 'حائل'],
      ),
    ];
    emit(state.copyWith(promotions: promos, isLoading: false));
  }

  void addPromotion(FeedPromotion promo) {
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

  void updatePromotion(FeedPromotion updated) {
    final list =
        state.promotions.map((p) => p.id == updated.id ? updated : p).toList();
    emit(state.copyWith(promotions: list));
  }
}
