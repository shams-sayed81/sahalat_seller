import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/maintenance_cubit.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/maintenance_state.dart';
import 'package:sahalat/features/equipment_company/domain/entities/maintenance_model.dart';

void main() {
  group('MaintenanceCubit', () {
    late MaintenanceCubit cubit;

    setUp(() => cubit = MaintenanceCubit());
    tearDown(() => cubit.close());

    test('initial state has empty lists and default filters', () {
      final s = MaintenanceState.initial();
      expect(s.allTickets, isEmpty);
      expect(s.filteredTickets, isEmpty);
      expect(s.contracts, isEmpty);
      expect(s.activeFilter, 'الكل');
      expect(s.searchQuery, '');
      expect(s.isLoading, false);
    });

    test('loadData populates tickets and contracts', () {
      expect(cubit.state.allTickets, isNotEmpty);
      expect(cubit.state.contracts, isNotEmpty);
      expect(cubit.state.isLoading, false);
    });

    test('filteredTickets equals allTickets with default filter', () {
      expect(
        cubit.state.filteredTickets.length,
        cubit.state.allTickets.length,
      );
    });

    blocTest<MaintenanceCubit, MaintenanceState>(
      'setFilter filters tickets by status',
      build: () => MaintenanceCubit(),
      act: (c) => c.setFilter('جديد'),
      verify: (c) {
        for (final t in c.state.filteredTickets) {
          expect(t.status, 'جديد');
        }
      },
    );

    blocTest<MaintenanceCubit, MaintenanceState>(
      'setSearchQuery filters tickets by equipment name',
      build: () => MaintenanceCubit(),
      act: (c) => c.setSearchQuery('موجات'),
      verify: (c) {
        for (final t in c.state.filteredTickets) {
          expect(t.equipmentName.contains('موجات'), true);
        }
      },
    );

    blocTest<MaintenanceCubit, MaintenanceState>(
      'updateTicketStatus changes status of a ticket',
      build: () => MaintenanceCubit(),
      act: (c) {
        final id = c.state.allTickets.first.id;
        c.updateTicketStatus(id, 'مكتمل');
      },
      verify: (c) {
        expect(c.state.allTickets.first.status, 'مكتمل');
      },
    );

    blocTest<MaintenanceCubit, MaintenanceState>(
      'addTicket increases tickets list',
      build: () => MaintenanceCubit(),
      act: (c) => c.addTicket(const MaintenanceTicket(
        id: 'SR-999',
        equipmentName: 'جهاز جديد',
        clientName: 'عميل تجريبي',
        assignedTech: 'م. اختبار',
        priority: 'عادي',
        status: 'جديد',
        requestDate: '2026-01-01',
        description: 'وصف التجربة',
      )),
      verify: (c) {
        expect(c.state.allTickets.any((t) => t.id == 'SR-999'), true);
      },
    );

    blocTest<MaintenanceCubit, MaintenanceState>(
      'resetting filter to الكل returns all tickets',
      build: () => MaintenanceCubit(),
      act: (c) {
        c.setFilter('قيد التنفيذ');
        c.setFilter('الكل');
      },
      verify: (c) {
        expect(
          c.state.filteredTickets.length,
          c.state.allTickets.length,
        );
      },
    );
  });
}
