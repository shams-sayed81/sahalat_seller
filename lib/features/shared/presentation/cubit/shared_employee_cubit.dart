import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/shared/domain/entities/shared_employee.dart';
import 'shared_employee_state.dart';

class SharedEmployeeCubit extends Cubit<SharedEmployeeState> {
  SharedEmployeeCubit({
    required List<SharedEmployee> initialEmployees,
    required List<SharedEmployeeRole> availableRoles,
  }) : super(SharedEmployeeState(
          employees: initialEmployees,
          availableRoles: availableRoles,
          isLoading: false,
        ));

  void loadEmployees(List<SharedEmployee> mockEmployees) {
    emit(state.copyWith(isLoading: true));
    emit(state.copyWith(employees: mockEmployees, isLoading: false));
  }

  void addEmployee({
    required String name,
    required String email,
    required String phone,
    required String roleId,
  }) {
    final newEmployee = SharedEmployee(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      roleId: roleId,
      email: email,
      phone: phone,
      addedDate: DateTime.now(),
      isActive: true,
    );
    final updated = [...state.employees, newEmployee];
    emit(state.copyWith(employees: updated));
  }

  void updateEmployee(SharedEmployee updated) {
    final list = state.employees.map((e) => e.id == updated.id ? updated : e).toList();
    emit(state.copyWith(employees: list));
  }

  void toggleStatus(String id) {
    final list = state.employees.map((e) {
      if (e.id == id) return e.copyWith(isActive: !e.isActive);
      return e;
    }).toList();
    emit(state.copyWith(employees: list));
  }

  void deleteEmployee(String id) {
    final list = state.employees.where((e) => e.id != id).toList();
    emit(state.copyWith(employees: list));
  }
}
