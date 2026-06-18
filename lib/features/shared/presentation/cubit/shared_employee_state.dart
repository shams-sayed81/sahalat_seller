import 'package:sahalat/features/shared/domain/entities/shared_employee.dart';

class SharedEmployeeState {
  final List<SharedEmployee> employees;
  final List<SharedEmployeeRole> availableRoles;
  final bool isLoading;

  const SharedEmployeeState({
    required this.employees,
    required this.availableRoles,
    required this.isLoading,
  });

  factory SharedEmployeeState.initial() => const SharedEmployeeState(
        employees: [],
        availableRoles: [],
        isLoading: false,
      );

  int get totalCount => employees.length;
  int get activeCount => employees.where((e) => e.isActive).length;
  int get disabledCount => employees.where((e) => !e.isActive).length;
  int get managerCount => employees.where((e) => 
      e.roleId == 'systemAdmin' || 
      e.roleId == 'clinicManager' || 
      e.roleId == 'admin' ||
      e.roleId.toLowerCase().contains('manager') ||
      e.roleId.toLowerCase().contains('admin')
  ).length;
  int get staffCount => totalCount - managerCount;

  SharedEmployeeState copyWith({
    List<SharedEmployee>? employees,
    List<SharedEmployeeRole>? availableRoles,
    bool? isLoading,
  }) =>
      SharedEmployeeState(
        employees: employees ?? this.employees,
        availableRoles: availableRoles ?? this.availableRoles,
        isLoading: isLoading ?? this.isLoading,
      );
}
