import 'package:flutter/widgets.dart';
import 'sub_module_model.dart';

class ModuleModel {
  final String id;
  final String title;
  final String subtitle;
  final List<SubModuleModel> subModules;
  final bool isEnabled;
  final bool isExpanded;
  final IconData icon;
  final Color color;

  const ModuleModel({
    required this.id,
    required this.title,
    this.subtitle = '',
    required this.subModules,
    this.isEnabled = true,
    this.isExpanded = false,
    required this.icon,
    this.color = const Color(0xFF2563EB),
  });

  ModuleModel copyWith({
    String? title,
    String? subtitle,
    List<SubModuleModel>? subModules,
    bool? isEnabled,
    bool? isExpanded,
    IconData? icon,
    Color? color,
  }) {
    return ModuleModel(
      id: id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      subModules: subModules ?? this.subModules,
      isEnabled: isEnabled ?? this.isEnabled,
      isExpanded: isExpanded ?? this.isExpanded,
      icon: icon ?? this.icon,
      color: color ?? this.color,
    );
  }
}