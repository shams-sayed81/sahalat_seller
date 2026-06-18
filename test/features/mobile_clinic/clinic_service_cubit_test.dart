import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_service_cubit.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_service_state.dart';

void main() {
  group('ClinicServiceCubit', () {
    late ClinicServiceCubit cubit;

    setUp(() {
      cubit = ClinicServiceCubit();
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has default Arabic mock services', () {
      expect(cubit.state.services, isNotEmpty);
      expect(cubit.state.filteredServices, isNotEmpty);
      expect(cubit.state.searchQuery, '');
      expect(cubit.state.selectedCategoryFilter, 'الكل');
    });

    blocTest<ClinicServiceCubit, ClinicServiceState>(
      'filterByCategory updates category filter and filters list',
      build: () => ClinicServiceCubit(),
      act: (c) => c.filterByCategory('تحصينات'),
      verify: (c) {
        expect(c.state.selectedCategoryFilter, 'تحصينات');
        expect(c.state.filteredServices.every((s) => s.category == 'تحصينات'), true);
      },
    );

    blocTest<ClinicServiceCubit, ClinicServiceState>(
      'searchServices filters services by keyword',
      build: () => ClinicServiceCubit(),
      act: (c) => c.searchServices('سونار'),
      verify: (c) {
        expect(c.state.searchQuery, 'سونار');
        expect(c.state.filteredServices.every((s) => s.name.contains('سونار')), true);
      },
    );
  });
}
