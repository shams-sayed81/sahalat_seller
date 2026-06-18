import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_promotion_models.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_promotion_cubit.dart';

void main() {
  group('AgriPromotionCubit Tests', () {
    late AgriPromotionCubit promotionCubit;

    setUp(() {
      promotionCubit = AgriPromotionCubit();
    });

    tearDown(() {
      promotionCubit.close();
    });

    test('initial state has loaded mock promotions', () {
      expect(promotionCubit.state.isLoading, isFalse);
      expect(promotionCubit.state.promotions.length, 3);
      expect(promotionCubit.state.activePromotions.length, 3);
      expect(promotionCubit.state.totalUsage, 135);
      expect(promotionCubit.state.conversionRate, 18.5);
    });

    test('addPromotion adds a new promotion', () {
      final newPromo = AgriPromotion(
        id: '4',
        name: 'خصم 10% صيفي',
        type: AgriPromotionType.percentageDiscount,
        percentageValue: 10,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 10)),
        usageLimit: 100,
        usageCount: 0,
        isActive: true,
      );
      promotionCubit.addPromotion(newPromo);
      expect(promotionCubit.state.promotions.length, 4);
      expect(promotionCubit.state.promotions.any((p) => p.id == '4'), isTrue);
    });

    test('togglePromotion switches active status of promotion', () {
      promotionCubit.togglePromotion('2');
      final promo = promotionCubit.state.promotions.firstWhere((p) => p.id == '2');
      expect(promo.isActive, isFalse);

      promotionCubit.togglePromotion('2');
      final promo2 = promotionCubit.state.promotions.firstWhere((p) => p.id == '2');
      expect(promo2.isActive, isTrue);
    });

    test('deletePromotion removes promotion from list', () {
      promotionCubit.deletePromotion('3');
      expect(promotionCubit.state.promotions.length, 2);
      expect(promotionCubit.state.promotions.any((p) => p.id == '3'), isFalse);
    });

    test('updatePromotion modifies promotion details', () {
      final updatedPromo = promotionCubit.state.promotions.firstWhere((p) => p.id == '1').copyWith(
            name: 'خصم 15% على جميع أدوات الحراثة والزراعة التلقائية',
          );
      promotionCubit.updatePromotion(updatedPromo);
      final promo = promotionCubit.state.promotions.firstWhere((p) => p.id == '1');
      expect(promo.name, 'خصم 15% على جميع أدوات الحراثة والزراعة التلقائية');
    });
  });
}
