import 'package:sahalat/features/feed_company/domain/entities/feed_product.dart';

class FeedCompanyState {
  final List<FeedProduct> allProducts;
  final List<FeedProduct> filteredProducts;
  final String searchQuery;
  final String activeTab; // 'الكل' or 'أدوية بيطرية' or 'أعلاف'
  final bool isLoading;
  final String? errorMessage;

  const FeedCompanyState({
    required this.allProducts,
    required this.filteredProducts,
    required this.searchQuery,
    required this.activeTab,
    required this.isLoading,
    this.errorMessage,
  });

  factory FeedCompanyState.initial() {
    return const FeedCompanyState(
      allProducts: [],
      filteredProducts: [],
      searchQuery: '',
      activeTab: 'الكل',
      isLoading: false,
      errorMessage: null,
    );
  }

  FeedCompanyState copyWith({
    List<FeedProduct>? allProducts,
    List<FeedProduct>? filteredProducts,
    String? searchQuery,
    String? activeTab,
    bool? isLoading,
    String? errorMessage,
  }) {
    return FeedCompanyState(
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      searchQuery: searchQuery ?? this.searchQuery,
      activeTab: activeTab ?? this.activeTab,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
