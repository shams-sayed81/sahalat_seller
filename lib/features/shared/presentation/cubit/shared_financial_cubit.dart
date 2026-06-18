import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/shared/domain/entities/shared_financial.dart';
import 'shared_financial_state.dart';

class SharedFinancialCubit extends Cubit<SharedFinancialState> {
  SharedFinancialCubit({
    required List<SharedDailyRevenue> initialDailyRevenues,
    required List<SharedProductPerformance> initialProducts,
    required List<SharedPaymentMethodStat> initialPaymentMethods,
  }) : super(SharedFinancialState(
          dailyRevenues: initialDailyRevenues,
          products: initialProducts,
          paymentMethods: initialPaymentMethods,
          activeTab: 'revenues',
          selectedDuration: 'آخر 7 أيام',
          isLoading: false,
        ));

  void setTab(String tab) {
    emit(state.copyWith(activeTab: tab));
  }

  void setDuration(String duration) {
    emit(state.copyWith(selectedDuration: duration));
  }

  void loadData({
    required List<SharedDailyRevenue> dailyRevenues,
    required List<SharedProductPerformance> products,
    required List<SharedPaymentMethodStat> paymentMethods,
  }) {
    emit(state.copyWith(isLoading: true));
    emit(state.copyWith(
      dailyRevenues: dailyRevenues,
      products: products,
      paymentMethods: paymentMethods,
      isLoading: false,
    ));
  }
}
