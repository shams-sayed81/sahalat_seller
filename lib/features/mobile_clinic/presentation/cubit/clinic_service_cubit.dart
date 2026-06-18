import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/mobile_clinic/domain/entities/mobile_clinic_service.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_service_state.dart';

class ClinicServiceCubit extends Cubit<ClinicServiceState> {
  ClinicServiceCubit() : super(ClinicServiceState.initial()) {
    loadServices();
  }

  void loadServices() {
    emit(state.copyWith(isLoading: true));

    final mockServices = [
      const MobileClinicService(
        id: 'SRV-001',
        name: 'فحص سريري وتشخيص سونار للماشية',
        category: 'تشخيص وعلاج',
        basePrice: 350.0,
        description: 'إجراء الفحص الإكلينيكي للحيوان باستخدام جهاز السونار المتنقل لتحديد الحمل والاضطرابات المعوية.',
        requiredTools: ['جهاز السونار المتنقل', 'جل الفحص', 'قفازات طبية معقمة'],
        estimatedDurationMinutes: 45,
      ),
      const MobileClinicService(
        id: 'SRV-002',
        name: 'علاج طارئ وتدخل في حالات الولادة المتعسرة',
        category: 'عمليات جراحية',
        basePrice: 800.0,
        description: 'مساعدة الحالات الطارئة للولادة المتعسرة للجمال أو الأبقار مع تقديم الأدوية والمحاليل الوريدية اللازمة.',
        requiredTools: ['حقيبة التوليد المعقمة', 'محاليل وريدية', 'مسكنات ومضادات التهاب'],
        estimatedDurationMinutes: 120,
      ),
      const MobileClinicService(
        id: 'SRV-003',
        name: 'برنامج التحصين ضد الجدري والحمى القلاعية',
        category: 'تحصينات',
        basePrice: 15.0, // Per animal
        description: 'تطعيم القطعان باللقاحات الوقائية ضد الجدري وحمى القلاعية تحت إشراف طبي مع إصدار شهادة تحصين.',
        requiredTools: ['مبرد حفظ اللقاحات', 'سرنجات استخدام واحد', 'سجل اللقاحات الطبي'],
        estimatedDurationMinutes: 60,
      ),
      const MobileClinicService(
        id: 'SRV-004',
        name: 'جراحة حوافر وعلاج عرج للخيول والماشية',
        category: 'عمليات جراحية',
        basePrice: 500.0,
        description: 'تنظيف وتقليم الحوافر المصابة بالتعفن أو الخراجات، مع تركيب الجبائر الطبية وتقديم مضادات حيوية.',
        requiredTools: ['أدوات تقليم الحوافر', 'مضاد حيوي موضعي', 'شاش وجبائر طبية'],
        estimatedDurationMinutes: 90,
      ),
      const MobileClinicService(
        id: 'SRV-005',
        name: 'تحليل عينات الدم والبراز ميدانياً',
        category: 'تشخيص وعلاج',
        basePrice: 200.0,
        description: 'سحب العينات وإجراء التحاليل السريعة في مختبر العيادة المتنقل لكشف الطفيليات والالتهابات المعوية خلال 15 دقيقة.',
        requiredTools: ['ميكروسكوب حقلي', 'أنابيب سحب الدم', 'شرائح فحص سريعة'],
        estimatedDurationMinutes: 30,
      ),
      const MobileClinicService(
        id: 'SRV-006',
        name: 'علاج الأسنان وتقشير الجير للخيول',
        category: 'تشخيص وعلاج',
        basePrice: 600.0,
        description: 'برد وبرد الأسنان وتعديل الفك للخيول المصابة بصعوبة المضغ مع تعقيم تجويف الفم بالكامل.',
        requiredTools: ['مبرد أسنان الخيل الكهربائي', 'فاتح فم معدني', 'مطهر فموي طبي'],
        estimatedDurationMinutes: 75,
      ),
    ];

    emit(state.copyWith(
      services: mockServices,
      isLoading: false,
      filteredServices: mockServices,
    ));
    _applyFiltersAndSearch();
  }

  void searchServices(String query) {
    emit(state.copyWith(searchQuery: query));
    _applyFiltersAndSearch();
  }

  void filterByCategory(String category) {
    emit(state.copyWith(selectedCategoryFilter: category));
    _applyFiltersAndSearch();
  }

  void _applyFiltersAndSearch() {
    var list = state.services;

    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      list = list.where((srv) {
        return srv.name.toLowerCase().contains(query) ||
            srv.id.toLowerCase().contains(query) ||
            srv.description.toLowerCase().contains(query);
      }).toList();
    }

    if (state.selectedCategoryFilter != 'الكل') {
      list = list.where((srv) => srv.category == state.selectedCategoryFilter).toList();
    }

    emit(state.copyWith(filteredServices: list));
  }
}
