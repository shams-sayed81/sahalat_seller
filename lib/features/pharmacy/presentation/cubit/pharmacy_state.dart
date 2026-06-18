import 'package:sahalat/features/pharmacy/domain/entities/pharmacy_product.dart';

/// State of the pharmacy product catalog and filters.
class PharmacyState {
  final List<PharmacyProduct> allProducts;
  final List<PharmacyProduct> filteredProducts;
  final String searchQuery;
  final String activeTab; // 'الكل' or 'أدوية بيطرية' or 'مستلزمات طبية'
  final bool isLoading;
  final String? errorMessage;

  const PharmacyState({
    required this.allProducts,
    required this.filteredProducts,
    required this.searchQuery,
    required this.activeTab,
    required this.isLoading,
    this.errorMessage,
  });

  factory PharmacyState.initial() {
    return const PharmacyState(
      allProducts: [],
      filteredProducts: [],
      searchQuery: '',
      activeTab: 'الكل',
      isLoading: false,
      errorMessage: null,
    );
  }

  PharmacyState copyWith({
    List<PharmacyProduct>? allProducts,
    List<PharmacyProduct>? filteredProducts,
    String? searchQuery,
    String? activeTab,
    bool? isLoading,
    String? errorMessage,
  }) {
    return PharmacyState(
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      searchQuery: searchQuery ?? this.searchQuery,
      activeTab: activeTab ?? this.activeTab,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
