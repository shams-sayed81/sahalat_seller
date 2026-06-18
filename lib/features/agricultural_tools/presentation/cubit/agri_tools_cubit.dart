import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_tool.dart';
import 'agri_tools_state.dart';

class AgriToolsCubit extends Cubit<AgriToolsState> {
  AgriToolsCubit() : super(AgriToolsState.initial()) {
    loadTools();
  }

  void loadTools() {
    emit(state.copyWith(isLoading: true));

    final mockTools = [
      const AgriTool(
        id: 'TL-001',
        name: 'فأس تقليم أشجار - رأس مزدوج',
        category: 'أدوات الحراثة',
        price: 65.0,
        availableQuantity: 80,
        season: 'شتوي',
        originCountry: 'إيطاليا',
        brand: 'Gardena Pro',
        packagingType: 'فردي - كل أداة مغلفة منفصلة',
        weight: 2.2,
        optimalUsage: 'تقليم الأشجار وإزالة الفروع السميكة والجافة.',
        experienceLevel: 'متوسط',
        instructions: [
          'استخدم قفازات واقية مناسبة.',
          'تأكد من شحذ الشفرة قبل الاستخدام.',
          'قم بتنظيف الرأس وتجفيفه بعد الاستعمال لمنع الصدأ.'
        ],
      ),
      const AgriTool(
        id: 'TL-002',
        name: 'معول حفر - مقبض خشبي',
        category: 'أدوات الحراثة',
        price: 35.0,
        availableQuantity: 200,
        season: 'طوال العام',
        originCountry: 'المملكة العربية السعودية',
        brand: 'سعودي زراعي',
        packagingType: 'فردي - كل أداة مغلفة منفصلة',
        weight: 1.5,
        optimalUsage: 'حفر التربة الصلبة وتجهيز الأحواض الزراعية.',
        experienceLevel: 'مبتدئ',
        instructions: [
          'تأكد من إحكام تثبيت المقبض الخشبي.',
          'احرص على تثبيت قدمك جيداً عند الحفر.',
          'يُحفظ في مكان جاف بعيداً عن الرطوبة.'
        ],
      ),
      const AgriTool(
        id: 'TL-003',
        name: 'منجل حصاد قمح - شفرة فولاذية',
        category: 'أدوات الحراثة',
        price: 45.0,
        availableQuantity: 150,
        season: 'صيفي',
        originCountry: 'الصين',
        brand: 'الريادة الخضراء',
        packagingType: 'فردي - كل أداة مغلفة منفصلة',
        weight: 0.8,
        optimalUsage: 'حصاد القمح والشعير والأعشاب الطويلة يدوياً.',
        experienceLevel: 'محترف',
        instructions: [
          'الشفرة حادة جداً، يرجى التعامل معها بحذر شديد.',
          'يُستخدم بحركة دائرية موازية لسطح الأرض.',
          'يُمنع استخدامه بالقرب من الآخرين.'
        ],
      ),
      const AgriTool(
        id: 'TL-004',
        name: 'مضخة ري كهربائية - 1 حصان',
        category: 'أدوات الري',
        price: 450.0,
        availableQuantity: 25,
        season: 'طوال العام',
        originCountry: 'ألمانيا',
        brand: 'Grundfos',
        packagingType: 'جماعي - عدة أدوات في علبة',
        weight: 12.5,
        optimalUsage: 'ضخ المياه من الآبار السطحية وشبكات الري بالتنقيط.',
        experienceLevel: 'متوسط',
        instructions: [
          'تجنب تشغيل المضخة بدون وجود ماء تفادياً للاحتراق.',
          'قم بتوصيل سلك التأريض الكهربائي بشكل سليم.',
          'قم بحماية المضخة من أشعة الشمس المباشرة والأمطار.'
        ],
      ),
      const AgriTool(
        id: 'TL-005',
        name: 'رشاش ري دوار - تغطية 360 درجة',
        category: 'أدوات الري',
        price: 85.0,
        availableQuantity: 100,
        season: 'صيفي',
        originCountry: 'الإمارات العربية المتحدة',
        brand: 'Gulf Irrigation',
        packagingType: 'فردي - كل أداة مغلفة منفصلة',
        weight: 1.2,
        optimalUsage: 'توزيع المياه الدوار بالتساوي لري المساحات العشبية.',
        experienceLevel: 'مبتدئ',
        instructions: [
          'اضبط زاوية الدوران المطلوبة قبل التشغيل.',
          'تأكد من ضغط المياه المناسب لعمل الرشاش.',
          'قم بتنظيف الفوهات دورياً لضمان عدم الانسداد.'
        ],
      ),
      const AgriTool(
        id: 'TL-006',
        name: 'خرطوم ري قابل للتمدد - 30 متر',
        category: 'أدوات الري',
        price: 120.0,
        availableQuantity: 60,
        season: 'صيفي',
        originCountry: 'تركيا',
        brand: 'AquaFlex',
        packagingType: 'جماعي - عدة أدوات في علبة',
        weight: 3.5,
        optimalUsage: 'ري الحدائق والنباتات المنزلية والمساحات المتوسطة.',
        experienceLevel: 'مبتدئ',
        instructions: [
          'تجنب سحب الخرطوم فوق الأسطح الحادة.',
          'قم بتفريغ المياه تماماً بعد الاستخدام لمساعدته على الانكماش.',
          'لا تترك الخرطوم تحت أشعة الشمس المباشرة لفترات طويلة.'
        ],
      ),
    ];

    emit(state.copyWith(
      allTools: mockTools,
      isLoading: false,
    ));
    _applyFilters();
  }

  void setSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
    _applyFilters();
  }

  void setCategoryFilter(String category) {
    emit(state.copyWith(activeCategory: category));
    _applyFilters();
  }

  void setSeasonFilter(String season) {
    emit(state.copyWith(activeSeason: season));
    _applyFilters();
  }

  void addTool(AgriTool tool) {
    final updatedList = List<AgriTool>.from(state.allTools)..add(tool);
    emit(state.copyWith(allTools: updatedList));
    _applyFilters();
  }

  void updateTool(AgriTool updated) {
    final updatedList = state.allTools.map((t) {
      return t.id == updated.id ? updated : t;
    }).toList();
    emit(state.copyWith(allTools: updatedList));
    _applyFilters();
  }

  void deleteTool(String id) {
    final updatedList = state.allTools.where((t) => t.id != id).toList();
    emit(state.copyWith(allTools: updatedList));
    _applyFilters();
  }

  void _applyFilters() {
    List<AgriTool> list = state.allTools;

    if (state.activeCategory != 'الكل') {
      list = list.where((t) => t.category == state.activeCategory).toList();
    }

    if (state.activeSeason != 'جميع المواسم') {
      list = list.where((t) => t.season == state.activeSeason).toList();
    }

    if (state.searchQuery.trim().isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      list = list.where((t) {
        return t.name.toLowerCase().contains(query) ||
            t.brand.toLowerCase().contains(query) ||
            t.originCountry.toLowerCase().contains(query);
      }).toList();
    }

    emit(state.copyWith(filteredTools: list));
  }
}
