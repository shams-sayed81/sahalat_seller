import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/pharmacy/domain/entities/pharmacy_product.dart';

class ProductFormDialog extends StatefulWidget {
  final PharmacyProduct? product; // If not null, we are editing
  final Function(PharmacyProduct) onSave;

  const ProductFormDialog({
    super.key,
    this.product,
    required this.onSave,
  });

  @override
  State<ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends State<ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _scientificController;
  late final TextEditingController _ingredientController;
  late final TextEditingController _concentrationController;
  late final TextEditingController _subClassController;
  late final TextEditingController _expiryController;
  late final TextEditingController _batchController;
  late final TextEditingController _basePriceController;
  late final TextEditingController _sellingPriceController;
  late final TextEditingController _quantityController;
  late final TextEditingController _thresholdController;
  late final TextEditingController _descriptionController;

  String? _selectedClassification;
  String? _selectedDosageForm;
  DateTime? _selectedExpiryDate;
  bool _requiresPrescription = false;

  final List<String> _classifications = const ['أدوية بيطرية', 'مستلزمات طبية'];
  final List<String> _dosageForms = const ['أقراص', 'كبسولات', 'سائل حقن', 'بودرة', 'مرهم', 'سائل', 'حقن', 'شاش', 'ضمادات'];

  @override
  void initState() {
    super.initState();
    final p = widget.product;

    _nameController = TextEditingController(text: p?.name);
    _scientificController = TextEditingController(text: p?.scientificName);
    _ingredientController = TextEditingController(text: p?.activeIngredient);
    _concentrationController = TextEditingController(text: p?.concentration);
    _subClassController = TextEditingController(text: p?.subClassification);
    _batchController = TextEditingController(text: p?.batchNumber);
    _basePriceController = TextEditingController(text: p != null ? p.basePrice.toStringAsFixed(0) : '0');
    _sellingPriceController = TextEditingController(text: p != null ? p.sellingPrice.toStringAsFixed(0) : '0');
    _quantityController = TextEditingController(text: p != null ? p.availableQuantity.toString() : '0');
    _thresholdController = TextEditingController(text: p != null ? p.warningThreshold.toString() : '0');
    _descriptionController = TextEditingController(text: p?.description);

    _selectedClassification = p?.classification;
    _selectedDosageForm = p?.dosageForm;
    _requiresPrescription = p?.requiresPrescription ?? false;
    _selectedExpiryDate = p?.expiryDate;

    _expiryController = TextEditingController(
      text: p != null 
          ? '${p.expiryDate.month.toString().padLeft(2, '0')}/${p.expiryDate.day.toString().padLeft(2, '0')}/${p.expiryDate.year}' 
          : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _scientificController.dispose();
    _ingredientController.dispose();
    _concentrationController.dispose();
    _subClassController.dispose();
    _expiryController.dispose();
    _batchController.dispose();
    _basePriceController.dispose();
    _sellingPriceController.dispose();
    _quantityController.dispose();
    _thresholdController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    // Expiry date cannot be modified after creation (as shown in mockups)
    if (widget.product != null) return;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedExpiryDate ?? DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
      locale: const Locale('ar'),
    );
    if (picked != null) {
      setState(() {
        _selectedExpiryDate = picked;
        _expiryController.text = '${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedExpiryDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('يرجى اختيار تاريخ انتهاء الصلاحية')),
        );
        return;
      }
      if (_selectedClassification == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('يرجى اختيار التصنيف الرئيسي')),
        );
        return;
      }
      if (_selectedDosageForm == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('يرجى اختيار الشكل الدوائي')),
        );
        return;
      }

      final double basePrice = double.tryParse(_basePriceController.text) ?? 0.0;
      final double sellingPrice = double.tryParse(_sellingPriceController.text) ?? 0.0;

      final newProduct = PharmacyProduct(
        id: widget.product?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        scientificName: _scientificController.text.trim(),
        activeIngredient: _ingredientController.text.trim(),
        concentration: _concentrationController.text.trim(),
        dosageForm: _selectedDosageForm!,
        classification: _selectedClassification!,
        subClassification: _subClassController.text.trim(),
        expiryDate: _selectedExpiryDate!,
        batchNumber: _batchController.text.trim(),
        basePrice: basePrice,
        sellingPrice: sellingPrice > 0 ? sellingPrice : basePrice,
        availableQuantity: int.tryParse(_quantityController.text) ?? 0,
        warningThreshold: int.tryParse(_thresholdController.text) ?? 0,
        description: _descriptionController.text.trim(),
        requiresPrescription: _requiresPrescription,
      );

      widget.onSave(newProduct);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.product != null;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Dialog(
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
                          isEdit ? 'تعديل المنتج' : 'إضافة منتج جديد',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            fontFamily: 'Cairo',
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isEdit
                              ? 'قم بتعديل معلومات المنتج أدناه.'
                              : 'أدخل معلومات المنتج الجديد. تاريخ انتهاء الصلاحية لا يمكن تعديله بعد الإنشاء.',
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
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: AppColors.border),

            // Scrollable Form Fields
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Product Name
                      _buildLabel('اسم المنتج *'),
                      TextFormField(
                        controller: _nameController,
                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 14),
                        decoration: const InputDecoration(hintText: 'أدخل اسم المنتج'),
                        validator: (value) => value == null || value.trim().isEmpty ? 'يرجى إدخال اسم المنتج' : null,
                      ),
                      AppSpacing.v16,

                      // Scientific Name
                      _buildLabel('الاسم العلمي'),
                      TextFormField(
                        controller: _scientificController,
                        style: const TextStyle(fontSize: 14),
                        decoration: const InputDecoration(hintText: 'أدخل الاسم العلمي'),
                      ),
                      AppSpacing.v16,

                      // Active Ingredient and Concentration Row
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('المادة الفعالة'),
                                TextFormField(
                                  controller: _ingredientController,
                                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 14),
                                  decoration: const InputDecoration(hintText: 'أدخل المادة الفعالة'),
                                ),
                              ],
                            ),
                          ),
                          AppSpacing.h16,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('التركيز'),
                                TextFormField(
                                  controller: _concentrationController,
                                  style: const TextStyle(fontSize: 14),
                                  decoration: const InputDecoration(hintText: 'مثال: 500mg'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.v16,

                      // Classification and Dosage Form Row
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('التصنيف *'),
                                DropdownButtonFormField<String>(
                                  initialValue: _selectedClassification,
                                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, color: Colors.black87),
                                  decoration: const InputDecoration(hintText: 'اختر التصنيف'),
                                  items: _classifications.map((String c) {
                                    return DropdownMenuItem<String>(
                                      value: c,
                                      child: Text(c),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    setState(() {
                                      _selectedClassification = val;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                          AppSpacing.h16,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('الشكل الدوائي'),
                                DropdownButtonFormField<String>(
                                  initialValue: _selectedDosageForm,
                                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, color: Colors.black87),
                                  decoration: const InputDecoration(hintText: 'اختر الشكل الدوائي'),
                                  items: _dosageForms.map((String f) {
                                    return DropdownMenuItem<String>(
                                      value: f,
                                      child: Text(f),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    setState(() {
                                      _selectedDosageForm = val;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.v16,

                      // Sub Classification
                      _buildLabel('التصنيف الفرعي'),
                      TextFormField(
                        controller: _subClassController,
                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 14),
                        decoration: const InputDecoration(hintText: 'مثال: مسكنات، مضادات حيوية'),
                      ),
                      AppSpacing.v16,

                      // Expiry Date and Batch Number Row
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('تاريخ انتهاء الصلاحية *'),
                                TextFormField(
                                  controller: _expiryController,
                                  readOnly: true,
                                  style: const TextStyle(fontSize: 14),
                                  decoration: InputDecoration(
                                    hintText: 'mm/dd/yyyy',
                                    fillColor: isEdit ? const Color(0xFFF1F5F9) : Colors.white,
                                    filled: isEdit,
                                    suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
                                  ),
                                  onTap: () => _selectDate(context),
                                ),
                              ],
                            ),
                          ),
                          AppSpacing.h16,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('رقم الدفعة *'),
                                TextFormField(
                                  controller: _batchController,
                                  style: const TextStyle(fontSize: 14),
                                  decoration: const InputDecoration(hintText: 'مثال: BATCH-2024-001'),
                                  validator: (value) => value == null || value.trim().isEmpty ? 'مطلوب' : null,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (isEdit) ...[
                        AppSpacing.v8,
                        Row(
                          children: [
                            const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              'لا يمكن تعديل تاريخ الصلاحية بعد إنشاء المنتج',
                              style: TextStyle(color: Colors.orange[800], fontSize: 11, fontFamily: 'Cairo'),
                            ),
                          ],
                        ),
                      ],
                      AppSpacing.v16,

                      // Base Price and Selling Price Row
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('السعر الأساسي (ريال) *'),
                                TextFormField(
                                  controller: _basePriceController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(fontSize: 14),
                                  decoration: const InputDecoration(hintText: '0'),
                                  validator: (value) => value == null || double.tryParse(value) == null ? 'أدخل رقم' : null,
                                ),
                              ],
                            ),
                          ),
                          AppSpacing.h16,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('سعر البيع (ريال)'),
                                TextFormField(
                                  controller: _sellingPriceController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(fontSize: 14),
                                  decoration: const InputDecoration(hintText: '0'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.v16,

                      // Quantity and Warning Threshold Row
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('الكمية المتوفرة *'),
                                TextFormField(
                                  controller: _quantityController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(fontSize: 14),
                                  decoration: const InputDecoration(hintText: '0'),
                                  validator: (value) => value == null || int.tryParse(value) == null ? 'أدخل عدد' : null,
                                ),
                              ],
                            ),
                          ),
                          AppSpacing.h16,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('حد التنبيه للمخزون *'),
                                TextFormField(
                                  controller: _thresholdController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(fontSize: 14),
                                  decoration: const InputDecoration(hintText: '0'),
                                  validator: (value) => value == null || int.tryParse(value) == null ? 'أدخل عدد' : null,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.v16,

                      // Description
                      _buildLabel('الوصف'),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 3,
                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 14),
                        decoration: const InputDecoration(hintText: 'أدخل وصف المنتج'),
                      ),
                      AppSpacing.v16,

                      // Prescription required checkbox
                      Row(
                        children: [
                          Checkbox(
                            value: _requiresPrescription,
                            activeColor: AppColors.primary,
                            onChanged: (val) {
                              setState(() {
                                _requiresPrescription = val ?? false;
                              });
                            },
                          ),
                          const Text(
                            'يتطلب وصفة طبية',
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'Cairo',
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Divider(height: 1, color: AppColors.border),

            // Dialog Footer Actions
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'إلغاء',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  AppSpacing.h12,
                  ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: Icon(isEdit ? Icons.save_rounded : Icons.add_rounded, size: 18),
                    label: Text(isEdit ? 'حفظ التعديلات' : 'إضافة المنتج'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      textStyle: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 13,
          fontFamily: 'Cairo',
          color: Colors.black87,
        ),
      ),
    );
  }
}
