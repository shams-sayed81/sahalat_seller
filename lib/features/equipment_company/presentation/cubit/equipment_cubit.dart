import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/equipment_company/domain/entities/equipment_model.dart';
import 'equipment_state.dart';

class EquipmentCubit extends Cubit<EquipmentState> {
  EquipmentCubit() : super(EquipmentState.initial()) {
    loadEquipment();
  }

  void loadEquipment() {
    emit(state.copyWith(isLoading: true));

    final mockList = [
      const EquipmentModel(
        id: 'EQ-001',
        name: 'جهاز الموجات فوق الصوتية البيطري',
        classification: 'أجهزة التشخيص',
        status: 'متاح',
        manufacturer: 'EDAN',
        modelName: 'DUS 60 VET',
        salePrice: 52000.00,
        monthlyRent: 7500.00,
        yearlyRent: 75000.00,
        dailyRent: 300.00,
        nextMaintenance: '2025/4/15',
        warrantyStatus: 'منتهي',
        availableQuantity: 3,
        totalQuantity: 5,
        imagePath: 'https://images.unsplash.com/photo-1579684389782-64d84b5e901a?w=400',
        // Specs
        dimensions: '380 × 360 × 130 ملم',
        weight: '6.5 كجم',
        powerRequirements: 'متطلبات الطاقة: 100-240V AC، 50/60Hz',
        additionalSpecs: [
          {'label': 'نوع الشاشة', 'value': 'بوصة 15 LCD'},
          {'label': 'عدد المجسات', 'value': '4 مجسات قابلة للتوصيل'},
          {'label': 'عمق المسح', 'value': 'حتى 30 سم'},
          {'label': 'التردد', 'value': '2-10 ميجاهرتز'},
          {'label': 'وضوح الصورة', 'value': '1024 × 768 بكسل'},
        ],
        // Warranty
        warrantyProvider: 'الشرق الأوسط EDAN',
        warrantyStartDate: '2024/1/15',
        warrantyEndDate: '2026/1/15',
        warrantyCoverage: 'ضمان شامل للأجزاء والصيانة',
        // Maintenance
        maintenanceFrequency: 'كل 6 أشهر',
        lastMaintenance: '2024/9/15',
        // Safety
        safetyGuidelines: [
          'تأكد من توصيل الجهاز بمصدر طاقة مستقر',
          'استخدم جل الموجات فوق الصوتية المخصص فقط',
          'لا تعرض المجسات للصدمات أو السقوط',
          'قم بتنظيف المجسات بعد كل استخدام',
          'لا تستخدم الجهاز في بيئة رطبة',
        ],
      ),
      const EquipmentModel(
        id: 'EQ-002',
        name: 'جهاز التخدير البيطري',
        classification: 'أجهزة الجراحة',
        status: 'مؤجر',
        manufacturer: 'Mindray',
        modelName: 'A5 Anesthesia System',
        salePrice: 75000.00,
        monthlyRent: 12000.00,
        yearlyRent: 120000.00,
        dailyRent: 500.00,
        nextMaintenance: '2025/8/1',
        warrantyStatus: 'منتهي',
        availableQuantity: 0,
        totalQuantity: 3,
        imagePath: 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=400',
        // Specs
        dimensions: '500 × 400 × 150 ملم',
        weight: '18 كجم',
        powerRequirements: 'متطلبات الطاقة: 220V AC، 50Hz، 500W',
        additionalSpecs: [
          {'label': 'نوع الشاشة', 'value': 'بوصة 10.4 TFT'},
          {'label': 'خزانات الغاز', 'value': 'O₂ / N₂O / هواء طبي'},
          {'label': 'تدفق الغاز', 'value': '0.2 - 15 لتر/دقيقة'},
          {'label': 'حجم المانع للتبخر', 'value': 'Isoflurane / Sevoflurane'},
          {'label': 'معدل التنفس', 'value': '2-60 نفس/دقيقة'},
        ],
        // Warranty
        warrantyProvider: 'Mindray Middle East',
        warrantyStartDate: '2023/5/10',
        warrantyEndDate: '2025/5/10',
        warrantyCoverage: 'ضمان على قطع الغيار فقط',
        // Maintenance
        maintenanceFrequency: 'كل 3 أشهر',
        lastMaintenance: '2025/2/1',
        // Safety
        safetyGuidelines: [
          'تأكد من اتصال صحيح بالأسطوانات قبل التشغيل',
          'لا تستخدم الجهاز في غرفة غير جيدة التهوية',
          'راقب مستوى التخدير باستمرار خلال العملية',
          'أوقف الجهاز فورًا عند اكتشاف أي تسرب للغاز',
          'قم بمعايرة الجهاز دوريًا كل 3 أشهر',
          'احتفظ بطفاية حريق قريبة من الجهاز',
        ],
      ),
      const EquipmentModel(
        id: 'EQ-003',
        name: 'مجهر بيطري ثنائي العينين',
        classification: 'أجهزة المختبرات',
        status: 'متاح',
        manufacturer: 'Olympus',
        modelName: 'CX23 Vet',
        salePrice: 8500.00,
        monthlyRent: 1200.00,
        yearlyRent: 12000.00,
        dailyRent: 50.00,
        nextMaintenance: '2025/11/10',
        warrantyStatus: 'سارٍ',
        availableQuantity: 5,
        totalQuantity: 5,
        imagePath: 'https://images.unsplash.com/photo-1576086213369-97a306d36557?w=400',
        // Specs
        dimensions: '220 × 145 × 370 ملم',
        weight: '3.1 كجم',
        powerRequirements: 'متطلبات الطاقة: 100-240V AC، 50/60Hz، 25W',
        additionalSpecs: [
          {'label': 'نوع العدسة', 'value': 'ثنائي العينين (Binocular)'},
          {'label': 'أعداد التكبير', 'value': '40x، 100x، 400x، 1000x'},
          {'label': 'القطر الظاهر', 'value': '22 ملم'},
          {'label': 'نوع الإضاءة', 'value': 'LED 3W'},
          {'label': 'نوع المكثف', 'value': 'Abbe N.A. 1.25'},
        ],
        // Warranty
        warrantyProvider: 'Olympus KSA',
        warrantyStartDate: '2025/1/1',
        warrantyEndDate: '2027/1/1',
        warrantyCoverage: 'ضمان شامل على العدسات والجسم',
        // Maintenance
        maintenanceFrequency: 'كل سنة',
        lastMaintenance: '2025/1/10',
        // Safety
        safetyGuidelines: [
          'ضع غطاء المجهر دائماً عند عدم الاستخدام',
          'نظف العدسات بقماش خاص فقط لتجنب الخدش',
          'لا تلمس العدسات بأصابعك مباشرةً',
          'أوقف الإضاءة بعد الانتهاء لإطالة عمر المصباح',
          'احفظ الجهاز في مكان جاف بعيداً عن الرطوبة',
        ],
      ),
      const EquipmentModel(
        id: 'EQ-004',
        name: 'جهاز تحليل كيمياء الدم',
        classification: 'أجهزة المختبرات',
        status: 'تحت الصيانة',
        manufacturer: 'Idexx',
        modelName: 'Catalyst One',
        salePrice: 43000.00,
        monthlyRent: 6000.00,
        yearlyRent: 60000.00,
        dailyRent: 250.00,
        nextMaintenance: '2026/1/20',
        warrantyStatus: 'سارٍ',
        availableQuantity: 1,
        totalQuantity: 2,
        imagePath: 'https://images.unsplash.com/photo-1530026405186-ed1ea0ac7a63?w=400',
        // Specs
        dimensions: '430 × 350 × 200 ملم',
        weight: '9 كجم',
        powerRequirements: 'متطلبات الطاقة: 100-240V AC، 50/60Hz، 200W',
        additionalSpecs: [
          {'label': 'حجم عينة الدم', 'value': '10 ميكرولتر'},
          {'label': 'وقت التحليل', 'value': '8 دقائق'},
          {'label': 'عدد الفحوصات', 'value': '25+ فحص'},
          {'label': 'نوع الشاشة', 'value': 'شاشة لمس 7 بوصة'},
          {'label': 'الاتصال', 'value': 'USB / LAN / Wi-Fi'},
        ],
        // Warranty
        warrantyProvider: 'Idexx Laboratories KSA',
        warrantyStartDate: '2024/7/1',
        warrantyEndDate: '2026/7/1',
        warrantyCoverage: 'ضمان شامل مع دعم فني مجاني',
        // Maintenance
        maintenanceFrequency: 'كل 6 أشهر',
        lastMaintenance: '2024/7/20',
        // Safety
        safetyGuidelines: [
          'ارتدِ قفازات واقية عند التعامل مع عينات الدم',
          'تخلص من الكرياتات المستخدمة في الحاوية المخصصة',
          'لا تفتح الجهاز أثناء التشغيل',
          'تأكد من صلاحية الكرياتات قبل الاستخدام',
          'نظف سطح الجهاز بمعقم غير كاوي',
        ],
      ),
      const EquipmentModel(
        id: 'EQ-005',
        name: 'طاولة جراحة بيطرية كهربائية',
        classification: 'أجهزة الجراحة',
        status: 'متاح',
        manufacturer: 'SurgiVet',
        modelName: 'VET-TABLE-01',
        salePrice: 18000.00,
        monthlyRent: 2500.00,
        yearlyRent: 25000.00,
        dailyRent: 100.00,
        nextMaintenance: '2025/12/5',
        warrantyStatus: 'سارٍ',
        availableQuantity: 2,
        totalQuantity: 2,
        imagePath: 'https://images.unsplash.com/photo-1551076805-e1869033e561?w=400',
        // Specs
        dimensions: '1500 × 550 × 750-1050 ملم',
        weight: '120 كجم',
        powerRequirements: 'متطلبات الطاقة: 220V AC، 50Hz، 300W',
        additionalSpecs: [
          {'label': 'الحمل الأقصى', 'value': '200 كجم'},
          {'label': 'نطاق الارتفاع', 'value': '750-1050 ملم'},
          {'label': 'زوايا الإمالة', 'value': 'Trendelenburg ±30°'},
          {'label': 'سطح الطاولة', 'value': 'استانلس ستيل مقاوم للتآكل'},
          {'label': 'التحكم', 'value': 'لوحة تحكم جانبية'},
        ],
        // Warranty
        warrantyProvider: 'SurgiVet Middle East',
        warrantyStartDate: '2024/3/1',
        warrantyEndDate: '2026/3/1',
        warrantyCoverage: 'ضمان على المحرك الكهربائي والهيكل',
        // Maintenance
        maintenanceFrequency: 'كل سنة',
        lastMaintenance: '2024/12/5',
        // Safety
        safetyGuidelines: [
          'تأكد من تثبيت عجلات الطاولة قبل وضع الحيوان عليها',
          'لا تتجاوز الحمل الأقصى المحدد 200 كجم',
          'تحقق من سلامة الحزام الكهربائي بانتظام',
          'نظف سطح الطاولة بمعقمات مناسبة بعد كل عملية',
          'أوقف الحركة الكهربائية في حال وجود عائق تحت الطاولة',
          'لا تترك الحيوان دون إشراف على الطاولة',
        ],
      ),
    ];

    emit(state.copyWith(
      allEquipment: mockList,
      filteredEquipment: mockList,
      isLoading: false,
    ));
    _filter();
  }

  void setSearchQuery(String q) {
    emit(state.copyWith(searchQuery: q));
    _filter();
  }

  void setCategoryFilter(String cat) {
    emit(state.copyWith(activeCategory: cat));
    _filter();
  }

  void setStatusFilter(String status) {
    emit(state.copyWith(activeStatus: status));
    _filter();
  }

  void addEquipment(EquipmentModel item) {
    final updated = List<EquipmentModel>.from(state.allEquipment)..add(item);
    emit(state.copyWith(allEquipment: updated));
    _filter();
  }

  void updateEquipment(EquipmentModel item) {
    final updated = state.allEquipment.map((e) => e.id == item.id ? item : e).toList();
    emit(state.copyWith(allEquipment: updated));
    _filter();
  }

  void deleteEquipment(String id) {
    final updated = state.allEquipment.where((e) => e.id != id).toList();
    emit(state.copyWith(allEquipment: updated));
    _filter();
  }

  void _filter() {
    var list = state.allEquipment;

    if (state.activeCategory != 'الكل') {
      list = list.where((e) => e.classification == state.activeCategory).toList();
    }

    if (state.activeStatus != 'الكل') {
      list = list.where((e) => e.status == state.activeStatus).toList();
    }

    if (state.searchQuery.isNotEmpty) {
      final q = state.searchQuery.toLowerCase();
      list = list.where((e) =>
          e.name.toLowerCase().contains(q) ||
          e.manufacturer.toLowerCase().contains(q) ||
          e.modelName.toLowerCase().contains(q) ||
          e.id.toLowerCase().contains(q)).toList();
    }

    emit(state.copyWith(filteredEquipment: list));
  }
}
