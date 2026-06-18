import 'package:sahalat/features/agricultural_tools/domain/entities/agri_tool.dart';

class AgriToolsState {
  final List<AgriTool> allTools;
  final List<AgriTool> filteredTools;
  final String searchQuery;
  final String activeCategory; // 'الكل', 'أدوات الحراثة', 'أدوات الري'
  final String activeSeason; // 'جميع المواسم', 'صيفي', 'شتوي', 'طوال العام'
  final bool isLoading;
  final String? errorMessage;

  const AgriToolsState({
    required this.allTools,
    required this.filteredTools,
    required this.searchQuery,
    required this.activeCategory,
    required this.activeSeason,
    required this.isLoading,
    this.errorMessage,
  });

  factory AgriToolsState.initial() {
    return const AgriToolsState(
      allTools: [],
      filteredTools: [],
      searchQuery: '',
      activeCategory: 'الكل',
      activeSeason: 'جميع المواسم',
      isLoading: false,
      errorMessage: null,
    );
  }

  AgriToolsState copyWith({
    List<AgriTool>? allTools,
    List<AgriTool>? filteredTools,
    String? searchQuery,
    String? activeCategory,
    String? activeSeason,
    bool? isLoading,
    String? errorMessage,
  }) {
    return AgriToolsState(
      allTools: allTools ?? this.allTools,
      filteredTools: filteredTools ?? this.filteredTools,
      searchQuery: searchQuery ?? this.searchQuery,
      activeCategory: activeCategory ?? this.activeCategory,
      activeSeason: activeSeason ?? this.activeSeason,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
