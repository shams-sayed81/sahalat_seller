import 'package:flutter/material.dart';

class SharedEmployeeRole {
  final String id;
  final String name; // Arabic name
  final IconData icon;
  final Color color;
  final List<String> permissions;

  const SharedEmployeeRole({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.permissions,
  });
}

class SharedEmployee {
  final String id;
  final String name;
  final String roleId;
  final String email;
  final String phone;
  final DateTime addedDate;
  final DateTime? lastLogin;
  final bool isActive;

  const SharedEmployee({
    required this.id,
    required this.name,
    required this.roleId,
    required this.email,
    required this.phone,
    required this.addedDate,
    this.lastLogin,
    required this.isActive,
  });

  SharedEmployee copyWith({
    String? name,
    String? roleId,
    String? email,
    String? phone,
    bool? isActive,
  }) =>
      SharedEmployee(
        id: id,
        name: name ?? this.name,
        roleId: roleId ?? this.roleId,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        addedDate: addedDate,
        lastLogin: lastLogin,
        isActive: isActive ?? this.isActive,
      );
}
