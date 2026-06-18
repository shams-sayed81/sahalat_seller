import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/pharmacy/domain/entities/pharmacy_product.dart';
import 'pharmacy_state.dart';

class PharmacyCubit extends Cubit<PharmacyState> {
  PharmacyCubit() : super(PharmacyState.initial()) {
    loadProducts();
  }

  /// Initialize and load mock products representing the screens in the screenshots.
  void loadProducts() {
    emit(state.copyWith(isLoading: true));

    final List<PharmacyProduct> mockProducts = [
      PharmacyProduct(
        id: '1',
        name: 'باراسيتامول بيطري 500 مجم',
        scientificName: 'Acetaminophen',
        activeIngredient: 'باراسيتامول',
        concentration: '500mg',
        dosageForm: 'أقراص',
        classification: 'أدوية بيطرية',
        subClassification: 'مسكنات',
        expiryDate: DateTime.now().add(const Duration(days: 300)),
        batchNumber: 'PAR-2024-A01',
        basePrice: 25.0,
        sellingPrice: 22.0,
        availableQuantity: 580,
        warningThreshold: 50,
        description: 'مسكن وخافض للحرارة ومسكن فعال للألم البيطري.',
        requiresPrescription: false,
      ),
      PharmacyProduct(
        id: '2',
        name: 'أموكسيسيلين بيطري 500 مجم',
        scientificName: 'Amoxicillin Trihydrate',
        activeIngredient: 'أموكسيسيلين',
        concentration: '500mg',
        dosageForm: 'كبسولات',
        classification: 'أدوية بيطرية',
        subClassification: 'مضادات حيوية',
        expiryDate: DateTime(2025, 6, 30),
        batchNumber: 'AMX-2024-B02',
        basePrice: 85.0,
        sellingPrice: 75.0,
        availableQuantity: 245,
        warningThreshold: 50,
        description: 'مضاد حيوي واسع الطيف للإبل والحيوانات.',
        requiresPrescription: true,
      ),
      PharmacyProduct(
        id: '3',
        name: 'إيبوبروفين بيطري 400 مجم',
        scientificName: 'Ibuprofen',
        activeIngredient: 'إيبوبروفين',
        concentration: '400mg',
        dosageForm: 'أقراص',
        classification: 'أدوية بيطرية',
        subClassification: 'مضادات الالتهاب',
        expiryDate: DateTime.now().subtract(const Duration(days: 10)),
        batchNumber: 'IBU-2024-C03',
        basePrice: 45.0,
        sellingPrice: 45.0,
        availableQuantity: 320,
        warningThreshold: 30,
        description: 'مضاد التهاب ومسكن للألم البيطري.',
        requiresPrescription: false,
      ),
      PharmacyProduct(
        id: '4',
        name: 'حقن طبية بيطرية 10 مل',
        scientificName: 'Syringes 10ml',
        activeIngredient: 'بلاستيك طبي',
        concentration: 'N/A',
        dosageForm: 'حقن',
        classification: 'مستلزمات طبية',
        subClassification: 'حقن',
        expiryDate: DateTime.now().add(const Duration(days: 800)),
        batchNumber: 'SYR-2024-D04',
        basePrice: 15.0,
        sellingPrice: 12.0,
        availableQuantity: 1000,
        warningThreshold: 100,
        description: 'حقن طبية معقمة للاستخدام البيطري بمقاس 10 مل.',
        requiresPrescription: false,
      ),
      PharmacyProduct(
        id: '5',
        name: 'شاش طبي معقم 10سم',
        scientificName: 'Sterile Gauze 10cm',
        activeIngredient: 'قطن طبي',
        concentration: 'N/A',
        dosageForm: 'شاش',
        classification: 'مستلزمات طبية',
        subClassification: 'ضمادات',
        expiryDate: DateTime.now().add(const Duration(days: 1000)),
        batchNumber: 'GAU-2024-E05',
        basePrice: 8.0,
        sellingPrice: 8.0,
        availableQuantity: 150,
        warningThreshold: 20,
        description: 'شاش طبي معقم عالي الامتصاص للعمليات والجروح.',
        requiresPrescription: false,
      ),
      PharmacyProduct(
        id: '6',
        name: 'تيلوزين بيطري 200 مجم',
        scientificName: 'Tylosin Tartrate',
        activeIngredient: 'تيلوزين',
        concentration: '200mg',
        dosageForm: 'سائل حقن',
        classification: 'أدوية بيطرية',
        subClassification: 'مضادات حيوية',
        expiryDate: DateTime.now().add(const Duration(days: 500)),
        batchNumber: 'TYL-2024-F06',
        basePrice: 110.0,
        sellingPrice: 95.0,
        availableQuantity: 80,
        warningThreshold: 15,
        description: 'مضاد حيوي لعلاج الالتهابات التنفسية لدى المواشي.',
        requiresPrescription: true,
      ),
      PharmacyProduct(
        id: '7',
        name: 'أوكسيتيتراسايكلين 100 مجم',
        scientificName: 'Oxytetracycline',
        activeIngredient: 'أوكسيتيتراسايكلين',
        concentration: '100mg',
        dosageForm: 'بودرة',
        classification: 'أدوية بيطرية',
        subClassification: 'مضادات حيوية',
        expiryDate: DateTime.now().add(const Duration(days: 350)),
        batchNumber: 'OXY-2024-G07',
        basePrice: 60.0,
        sellingPrice: 60.0,
        availableQuantity: 190,
        warningThreshold: 25,
        description: 'بودرة قابلة للذوبان مضادة للعدوى البكتيرية.',
        requiresPrescription: false,
      ),
      PharmacyProduct(
        id: '8',
        name: 'فيتامين ج بيطري بودرة',
        scientificName: 'Vitamin C Powder',
        activeIngredient: 'حمض الأسكوربيك',
        concentration: '100%',
        dosageForm: 'بودرة',
        classification: 'أدوية بيطرية',
        subClassification: 'مكملات غذائية',
        expiryDate: DateTime.now().add(const Duration(days: 600)),
        batchNumber: 'VIT-2024-H08',
        basePrice: 40.0,
        sellingPrice: 35.0,
        availableQuantity: 410,
        warningThreshold: 40,
        description: 'مكمل غذائي لتعزيز المناعة وتخفيف الإجهاد الحراري.',
        requiresPrescription: false,
      ),
      PharmacyProduct(
        id: '9',
        name: 'مرهم الكبريت البيطري 10%',
        scientificName: 'Sulfur Ointment',
        activeIngredient: 'كبريت طبيعي',
        concentration: '10%',
        dosageForm: 'مرهم',
        classification: 'أدوية بيطرية',
        subClassification: 'علاجات جلدية',
        expiryDate: DateTime.now().add(const Duration(days: 450)),
        batchNumber: 'SUL-2024-I09',
        basePrice: 30.0,
        sellingPrice: 28.0,
        availableQuantity: 120,
        warningThreshold: 15,
        description: 'مرهم لعلاج الجرب والالتهابات الجلدية الفطرية.',
        requiresPrescription: false,
      ),
      PharmacyProduct(
        id: '10',
        name: 'منشط كبد بيطري سائل',
        scientificName: 'Liver Tonic Liquid',
        activeIngredient: 'فيتامينات ب والكرنتين',
        concentration: 'سائل',
        dosageForm: 'سائل',
        classification: 'أدوية بيطرية',
        subClassification: 'منشطات ومقويات',
        expiryDate: DateTime.now().add(const Duration(days: 700)),
        batchNumber: 'LIV-2024-J10',
        basePrice: 55.0,
        sellingPrice: 50.0,
        availableQuantity: 230,
        warningThreshold: 30,
        description: 'داعم وظائف الكبد لتحسين الهضم ومقاومة السموم.',
        requiresPrescription: false,
      ),
    ];

    emit(state.copyWith(
      allProducts: mockProducts,
      isLoading: false,
    ));
    _applyFilters();
  }

  /// Update search filter query and re-apply filters.
  void setSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
    _applyFilters();
  }

  /// Change active classification tab filter and re-apply filters.
  void setActiveTab(String tab) {
    emit(state.copyWith(activeTab: tab));
    _applyFilters();
  }

  /// Add a new product to the list.
  void addProduct(PharmacyProduct product) {
    final updatedList = List<PharmacyProduct>.from(state.allProducts)..add(product);
    emit(state.copyWith(allProducts: updatedList));
    _applyFilters();
  }

  /// Update an existing product.
  void updateProduct(PharmacyProduct updated) {
    final updatedList = state.allProducts.map((p) {
      return p.id == updated.id ? updated : p;
    }).toList();
    emit(state.copyWith(allProducts: updatedList));
    _applyFilters();
  }

  /// Apply active tab and query search parameters.
  void _applyFilters() {
    List<PharmacyProduct> list = state.allProducts;

    // Filter by tab
    if (state.activeTab != 'الكل') {
      list = list.where((p) => p.classification == state.activeTab).toList();
    }

    // Filter by query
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
