import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/feed_company/domain/entities/feed_product.dart';
import 'feed_company_state.dart';

class FeedCompanyCubit extends Cubit<FeedCompanyState> {
  FeedCompanyCubit() : super(FeedCompanyState.initial()) {
    loadProducts();
  }

  void loadProducts() {
    emit(state.copyWith(isLoading: true));

    final mockProducts = [
      FeedProduct(
        id: '1',
        name: 'أموكسيسيلين 500 مجم',
        scientificName: 'Amoxicillin 500mg',
        activeIngredient: 'أموكسيسيلين',
        concentration: '500mg',
        dosageForm: 'أقراص',
        classification: 'أدوية',
        subClassification: 'مضادات حيوية',
        expiryDate: DateTime(2026, 8, 15),
        batchNumber: 'BTH-2024-001',
        basePrice: 85.0,
        sellingPrice: 75.0,
        availableQuantity: 245,
        warningThreshold: 50,
        description: 'مضاد حيوي بيطري واسع الطيف.',
        requiresPrescription: false,
      ),
      FeedProduct(
        id: '2',
        name: 'فيتامينات متعددة للماشية',
        scientificName: 'VIT-MULTI-1L',
        activeIngredient: 'فيتامينات ومعادن',
        concentration: '1L',
        dosageForm: 'سائل',
        classification: 'مكملات غذائية',
        subClassification: 'فيتامينات',
        expiryDate: DateTime(2027, 3, 20),
        batchNumber: 'VIT-2024-002',
        basePrice: 120.0,
        sellingPrice: 120.0,
        availableQuantity: 180,
        warningThreshold: 20,
        description: 'مكمل غذائي غني بالفيتامينات والمعادن لتحسين صحة الماشية.',
        requiresPrescription: false,
      ),
      FeedProduct(
        id: '3',
        name: 'علاج الطفيليات الخارجية',
        scientificName: 'PAR-EXT-250',
        activeIngredient: 'أيفيرمكتين',
        concentration: '250ml',
        dosageForm: 'سائل',
        classification: 'أدوية',
        subClassification: 'مضادات الطفيليات',
        expiryDate: DateTime(2025, 12, 31),
        batchNumber: 'PAR-2024-003',
        basePrice: 95.0,
        sellingPrice: 85.0,
        availableQuantity: 125,
        warningThreshold: 30,
        description: 'علاج فعال للقضاء على الطفيليات الخارجية للحيوانات.',
        requiresPrescription: false,
      ),
      FeedProduct(
        id: '4',
        name: 'أعلاف مركزة للأبقار - 50 كجم',
        scientificName: 'FEED-COW-50',
        activeIngredient: 'بروتين وألياف',
        concentration: '50kg',
        dosageForm: 'أكياس',
        classification: 'أعلاف',
        subClassification: 'تغذية',
        expiryDate: DateTime(2026, 6, 10),
        batchNumber: 'FED-2024-004',
        basePrice: 185.0,
        sellingPrice: 185.0,
        availableQuantity: 85,
        warningThreshold: 10,
        description: 'أعلاف مركزة متكاملة لتغذية الأبقار وتحسين إنتاج الحليب.',
        requiresPrescription: false,
      ),
      FeedProduct(
        id: '5',
        name: 'محقنة بيطرية 5 مل',
        scientificName: 'SYR-5ML-100',
        activeIngredient: 'بلاستيك طبي',
        concentration: '5ml',
        dosageForm: 'أدوات',
        classification: 'أدوات طبية',
        subClassification: 'حقن',
        expiryDate: DateTime(2029, 10, 1),
        batchNumber: 'SYR-2024-005',
        basePrice: 2.50,
        sellingPrice: 2.50,
        availableQuantity: 850,
        warningThreshold: 100,
        description: 'محقنة بيطرية معقمة ذات استخدام واحد.',
        requiresPrescription: false,
      ),
    ];

    emit(state.copyWith(
      allProducts: mockProducts,
      isLoading: false,
    ));
    _applyFilters();
  }

  void setSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
    _applyFilters();
  }

  void setActiveTab(String tab) {
    emit(state.copyWith(activeTab: tab));
    _applyFilters();
  }

  void addProduct(FeedProduct product) {
    final updatedList = List<FeedProduct>.from(state.allProducts)..add(product);
    emit(state.copyWith(allProducts: updatedList));
    _applyFilters();
  }

  void updateProduct(FeedProduct updated) {
    final updatedList = state.allProducts.map((p) {
      return p.id == updated.id ? updated : p;
    }).toList();
    emit(state.copyWith(allProducts: updatedList));
    _applyFilters();
  }

  void _applyFilters() {
    List<FeedProduct> list = state.allProducts;

    if (state.activeTab != 'الكل') {
      if (state.activeTab == 'أدوية') {
        list = list.where((p) => p.classification == 'أدوية' || p.classification == 'مكملات غذائية').toList();
      } else if (state.activeTab == 'أعلاف') {
        list = list.where((p) => p.classification == 'أعلاف' || p.classification == 'أدوات طبية').toList();
      } else {
        list = list.where((p) => p.classification == state.activeTab).toList();
      }
    }

    if (state.searchQuery.trim().isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      list = list.where((p) {
        return p.name.toLowerCase().contains(query) ||
            p.scientificName.toLowerCase().contains(query) ||
            p.activeIngredient.toLowerCase().contains(query) ||
            p.batchNumber.toLowerCase().contains(query);
      }).toList();
    }

    emit(state.copyWith(filteredProducts: list));
  }
}
