import 'package:sahalat/features/equipment_company/domain/entities/equipment_model.dart';

class EquipmentState {
  final List<EquipmentModel> allEquipment;
  final List<EquipmentModel> filteredEquipment;
  final String activeCategory; // الكل, أجهزة التشخيص, أجهزة الجراحة, أجهزة المختبرات
  final String activeStatus; // الكل, متاح, مؤجر, صيانة
  final String searchQuery;
  final bool isLoading;

  const EquipmentState({
    required this.allEquipment,
    required this.filteredEquipment,
    required this.activeCategory,
    required this.activeStatus,
    required this.searchQuery,
    required this.isLoading,
  });

  factory EquipmentState.initial() => const EquipmentState(
        allEquipment: [],
        filteredEquipment: [],
        activeCategory: 'الكل',
        activeStatus: 'الكل',
        searchQuery: '',
        isLoading: false,
      );

  EquipmentState copyWith({
    List<EquipmentModel>? allEquipment,
    List<EquipmentModel>? filteredEquipment,
    String? activeCategory,
    String? activeStatus,
    String? searchQuery,
    bool? isLoading,
  }) {
    return EquipmentState(
      allEquipment: allEquipment ?? this.allEquipment,
      filteredEquipment: filteredEquipment ?? this.filteredEquipment,
      activeCategory: activeCategory ?? this.activeCategory,
      activeStatus: activeStatus ?? this.activeStatus,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
