import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_tool.dart';

class AgriToolFormDialog extends StatefulWidget {
  final AgriTool? tool;
  final Function(AgriTool) onSave;

  const AgriToolFormDialog({
    super.key,
    this.tool,
    required this.onSave,
  });

  @override
  State<AgriToolFormDialog> createState() => _AgriToolFormDialogState();
}

class _AgriToolFormDialogState extends State<AgriToolFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _quantityCtrl;
  late final TextEditingController _optimalUsageCtrl;
  late final TextEditingController _brandCtrl;
  late final TextEditingController _originCountryCtrl;
  late final TextEditingController _weightCtrl;
  late final TextEditingController _packagingTypeCtrl;
  
  final List<String> _instructions = [];
  final _instructionInputCtrl = TextEditingController();

  String? _selectedCategory;
  String? _selectedSeason;
  String? _selectedExperienceLevel;

  final List<String> _categories = const ['أدوات الحراثة', 'أدوات الري', 'أدوات الحصاد', 'معدات القص والتقليم'];
  final List<String> _seasons = const ['صيفي', 'شتوي', 'ربيعي', 'خريفي', 'طوال العام'];
  final List<String> _experienceLevels = const ['مبتدئ', 'متوسط', 'محترف'];

  @override
  void initState() {
    super.initState();
    final t = widget.tool;

    _nameCtrl = TextEditingController(text: t?.name);
    _priceCtrl = TextEditingController(text: t != null ? t.price.toStringAsFixed(0) : '0');
    _quantityCtrl = TextEditingController(text: t != null ? t.availableQuantity.toString() : '0');
    _optimalUsageCtrl = TextEditingController(text: t?.optimalUsage);
    _brandCtrl = TextEditingController(text: t?.brand);
    _originCountryCtrl = TextEditingController(text: t?.originCountry);
    _weightCtrl = TextEditingController(text: t != null ? t.weight.toString() : '0.0');
    _packagingTypeCtrl = TextEditingController(text: t?.packagingType ?? 'فردي - كل أداة مغلفة منفصلة');

    if (t != null) {
      _instructions.addAll(t.instructions);
      _selectedCategory = t.category;
      _selectedSeason = t.season;
      _selectedExperienceLevel = t.experienceLevel;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _quantityCtrl.dispose();
    _optimalUsageCtrl.dispose();
    _brandCtrl.dispose();
    _originCountryCtrl.dispose();
    _weightCtrl.dispose();
    _packagingTypeCtrl.dispose();
    _instructionInputCtrl.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedCategory == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('يرجى اختيار التصنيف')),
        );
        return;
      }
      if (_selectedSeason == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('يرجى اختيار الموسم المناسب')),
        );
        return;
      }
      if (_selectedExperienceLevel == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('يرجى اختيار مستوى الخبرة المطلوبة')),
        );
        return;
      }

      final newTool = AgriTool(
        id: widget.tool?.id ?? 'TL-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
        name: _nameCtrl.text.trim(),
        category: _selectedCategory!,
        price: double.tryParse(_priceCtrl.text) ?? 0.0,
        availableQuantity: int.tryParse(_quantityCtrl.text) ?? 0,
        season: _selectedSeason!,
        originCountry: _originCountryCtrl.text.trim(),
        brand: _brandCtrl.text.trim(),
        packagingType: _packagingTypeCtrl.text.trim(),
        weight: double.tryParse(_weightCtrl.text) ?? 0.0,
        optimalUsage: _optimalUsageCtrl.text.trim(),
        experienceLevel: _selectedExperienceLevel!,
        instructions: List<String>.from(_instructions),
      );

      widget.onSave(newTool);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.tool != null;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          width: screenWidth > 600 ? 550 : screenWidth,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: DefaultTabController(
            length: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 20, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isEdit ? 'تعديل الأداة الزراعية' : 'إضافة أداة جديدة',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                fontFamily: 'Cairo',
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              isEdit ? 'تحديث بيانات الأداة الحالية في المتجر' : 'تسجيل أداة أو معدة زراعية جديدة في النظام',
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: 'Cairo',
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                        splashRadius: 20,
                      ),
                    ],
                  ),
                ),

                // Tab Bar
                const TabBar(
                  labelColor: AppColors.primary,
                  unselectedLabelColor: Colors.black54,
                  indicatorColor: AppColors.primary,
                  labelStyle: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
                  unselectedLabelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12),
                  tabs: [
                    Tab(text: 'معلومات أساسية'),
                    Tab(text: 'المصدر والتصنيع'),
                    Tab(text: 'التغليف والوزن'),
                    Tab(text: 'الإرشادات'),
                  ],
                ),

                // Form & Tab Body
                Expanded(
                  child: Form(
                    key: _formKey,
                    child: TabBarView(
                      children: [
                        _buildBasicInfoTab(),
                        _buildManufacturerTab(),
                        _buildPackagingTab(),
                        _buildInstructionsTab(),
                      ],
                    ),
                  ),
                ),

                const Divider(height: 1, color: AppColors.border),

                // Action Footer
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text(
                          'إلغاء',
                          style: TextStyle(fontFamily: 'Cairo', color: Colors.black54),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          isEdit ? 'حفظ التغييرات' : 'إضافة الأداة',
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Tool Name
          const Text('اسم الأداة أو المعدة *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _nameCtrl,
            decoration: _getInputDecoration('مثال: مقص تقليم فروع شجر'),
            validator: (v) => v == null || v.isEmpty ? 'اسم الأداة مطلوب' : null,
          ),
          AppSpacing.v16,

          // Category Dropdown
          const Text('التصنيف الرئيسي *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _selectedCategory,
            items: _categories.map((cat) {
              return DropdownMenuItem(value: cat, child: Text(cat, style: const TextStyle(fontFamily: 'Cairo')));
            }).toList(),
            onChanged: (val) => setState(() => _selectedCategory = val),
            decoration: _getInputDecoration('اختر التصنيف'),
          ),
          AppSpacing.v16,

          // Price & Quantity Row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('السعر (ريال) *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _priceCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: _getInputDecoration('0.00'),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'مطلوب';
                        if (double.tryParse(v) == null) return 'رقم غير صحيح';
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('الكمية المتاحة *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _quantityCtrl,
                      keyboardType: TextInputType.number,
                      decoration: _getInputDecoration('0'),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'مطلوب';
                        if (int.tryParse(v) == null) return 'رقم غير صحيح';
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppSpacing.v16,

          // Season & Experience Level
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('موسم الاستخدام *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedSeason,
                      items: _seasons.map((s) {
                        return DropdownMenuItem(value: s, child: Text(s, style: const TextStyle(fontFamily: 'Cairo')));
                      }).toList(),
                      onChanged: (val) => setState(() => _selectedSeason = val),
                      decoration: _getInputDecoration('اختر الموسم'),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('مستوى الخبرة *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedExperienceLevel,
                      items: _experienceLevels.map((lvl) {
                        return DropdownMenuItem(value: lvl, child: Text(lvl, style: const TextStyle(fontFamily: 'Cairo')));
                      }).toList(),
                      onChanged: (val) => setState(() => _selectedExperienceLevel = val),
                      decoration: _getInputDecoration('اختر المستوى'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppSpacing.v16,

          // Optimal Usage
          const Text('الاستخدام الأمثل والوصف الموصى به *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _optimalUsageCtrl,
            maxLines: 3,
            decoration: _getInputDecoration('مثال: يستخدم لقص الأفرع اليابسة وتقليم أشجار الحمضيات بشكل آمن ونظيف.'),
            validator: (v) => v == null || v.isEmpty ? 'الوصف مطلوب' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildManufacturerTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Brand
          const Text('العلامة التجارية (الشركة المصنعة) *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _brandCtrl,
            decoration: _getInputDecoration('مثال: Gardena, Tolsen, Stanley'),
            validator: (v) => v == null || v.isEmpty ? 'العلامة التجارية مطلوبة' : null,
          ),
          AppSpacing.v24,

          // Origin Country
          const Text('بلد المنشأ *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _originCountryCtrl,
            decoration: _getInputDecoration('مثال: ألمانيا، إيطاليا، اليابان'),
            validator: (v) => v == null || v.isEmpty ? 'بلد المنشأ مطلوب' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildPackagingTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Weight
          const Text('الوزن التقريبي (كجم) *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _weightCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: _getInputDecoration('مثال: 1.5'),
            validator: (v) {
              if (v == null || v.isEmpty) return 'الوزن مطلوب';
              if (double.tryParse(v) == null) return 'الوزن غير صحيح';
              return null;
            },
          ),
          AppSpacing.v24,

          // Packaging Type
          const Text('نوع التعبئة والتغليف *', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _packagingTypeCtrl,
            decoration: _getInputDecoration('مثال: فردي - كل أداة مغلفة منفصلة'),
            validator: (v) => v == null || v.isEmpty ? 'نوع التعبئة مطلوب' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('إضافة إرشادات السلامة والتشغيل', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _instructionInputCtrl,
                      decoration: _getInputDecoration('اكتب إرشاداً جديداً هنا...'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      final text = _instructionInputCtrl.text.trim();
                      if (text.isNotEmpty) {
                        setState(() {
                          _instructions.add(text);
                          _instructionInputCtrl.clear();
                        });
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    ),
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: AppColors.border),
        Expanded(
          child: _instructions.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد إرشادات مضافة بعد',
                    style: TextStyle(fontFamily: 'Cairo', color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  itemCount: _instructions.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _instructions[index],
                              style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _instructions.removeAt(index);
                              });
                            },
                            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
                            splashRadius: 20,
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  InputDecoration _getInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
    );
  }
}
