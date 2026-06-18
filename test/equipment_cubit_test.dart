import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/equipment_cubit.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/equipment_state.dart';
import 'package:sahalat/features/equipment_company/domain/entities/equipment_model.dart';

void main() {
  group('EquipmentCubit', () {
    late EquipmentCubit cubit;

    setUp(() {
      cubit = EquipmentCubit();
    });

    tearDown(() => cubit.close());

    test('initial state has empty lists and default filters', () {
      final initial = EquipmentState.initial();
      expect(initial.allEquipment, isEmpty);
      expect(initial.filteredEquipment, isEmpty);
      expect(initial.activeCategory, 'الكل');
      expect(initial.activeStatus, 'الكل');
      expect(initial.searchQuery, '');
      expect(initial.isLoading, false);
    });

    test('loadEquipment populates equipment list', () {
      expect(cubit.state.allEquipment, isNotEmpty);
      expect(cubit.state.filteredEquipment, isNotEmpty);
      expect(cubit.state.isLoading, false);
    });

    test('filtered equipment equals all equipment with default filters', () {
      expect(cubit.state.filteredEquipment.length,
          cubit.state.allEquipment.length);
    });

    blocTest<EquipmentCubit, EquipmentState>(
      'setCategoryFilter filters by classification',
      build: () => EquipmentCubit(),
      act: (c) => c.setCategoryFilter('أجهزة التشخيص'),
      verify: (c) {
        for (final eq in c.state.filteredEquipment) {
          expect(eq.classification, 'أجهزة التشخيص');
        }
      },
    );

    blocTest<EquipmentCubit, EquipmentState>(
      'setStatusFilter filters by status',
      build: () => EquipmentCubit(),
      act: (c) => c.setStatusFilter('متاح'),
      verify: (c) {
        for (final eq in c.state.filteredEquipment) {
          expect(eq.status, 'متاح');
        }
      },
    );

    blocTest<EquipmentCubit, EquipmentState>(
      'setSearchQuery filters by name',
      build: () => EquipmentCubit(),
      act: (c) => c.setSearchQuery('مجهر'),
      verify: (c) {
        expect(c.state.filteredEquipment, isNotEmpty);
        for (final eq in c.state.filteredEquipment) {
          final q = 'مجهر'.toLowerCase();
          final match = eq.name.toLowerCase().contains(q) ||
              eq.manufacturer.toLowerCase().contains(q) ||
              eq.modelName.toLowerCase().contains(q) ||
              eq.id.toLowerCase().contains(q);
          expect(match, true);
        }
      },
    );

    blocTest<EquipmentCubit, EquipmentState>(
      'addEquipment increases list size',
      build: () => EquipmentCubit(),
      act: (c) {
        final initial = c.state.allEquipment.length;
        c.addEquipment(const EquipmentModel(
          id: 'EQ-TEST',
          name: 'جهاز اختبار',
          classification: 'أجهزة المختبرات',
          status: 'متاح',
          manufacturer: 'TestMaker',
          modelName: 'MODEL-X',
          salePrice: 1000.0,
          monthlyRent: 100.0,
          yearlyRent: 1000.0,
          dailyRent: 10.0,
          nextMaintenance: '2026/01/01',
          warrantyStatus: 'سارٍ',
          availableQuantity: 1,
          totalQuantity: 1,
          imagePath: '',
        ));
        return initial;
      },
      verify: (c) {
        // List has at least the default 5 + 1 new
        expect(c.state.allEquipment.length, greaterThanOrEqualTo(6));
      },
    );

    blocTest<EquipmentCubit, EquipmentState>(
      'deleteEquipment removes by id',
      build: () => EquipmentCubit(),
      act: (c) => c.deleteEquipment('EQ-001'),
      verify: (c) {
        expect(c.state.allEquipment.any((e) => e.id == 'EQ-001'), false);
      },
    );

    blocTest<EquipmentCubit, EquipmentState>(
      'updateEquipment changes equipment data',
      build: () => EquipmentCubit(),
      act: (c) {
        final existing = c.state.allEquipment.first;
        c.updateEquipment(existing.copyWith(name: 'اسم محدث'));
      },
      verify: (c) {
        expect(c.state.allEquipment.first.name, 'اسم محدث');
      },
    );

    blocTest<EquipmentCubit, EquipmentState>(
      'resetting category to الكل returns all equipment',
      build: () => EquipmentCubit(),
      act: (c) {
        c.setCategoryFilter('أجهزة الجراحة');
        c.setCategoryFilter('الكل');
      },
      verify: (c) {
        expect(c.state.filteredEquipment.length,
            c.state.allEquipment.length);
      },
    );
  });
}
