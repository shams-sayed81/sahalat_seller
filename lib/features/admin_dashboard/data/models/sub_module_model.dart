import 'package:flutter/widgets.dart';

class SubModuleModel {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final bool isEnabled;

  const SubModuleModel({
    required this.id,
    required this.title,
    this.description = '',
    this.icon = const IconData(0xe318, fontFamily: 'MaterialIcons'), // circle
    required this.isEnabled,
  });

  SubModuleModel copyWith({
    String? id,
    String? title,
    String? description,
    IconData? icon,
    bool? isEnabled,
  }) {
    return SubModuleModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}