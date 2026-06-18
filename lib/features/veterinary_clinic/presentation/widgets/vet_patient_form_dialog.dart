import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_patient.dart';

class VetPatientFormDialog extends StatefulWidget {
  final Function(VetPatient) onSave;
  final VetPatient? initialPatient;

  const VetPatientFormDialog({
    super.key,
    required this.onSave,
    this.initialPatient,
  });

  @override
  State<VetPatientFormDialog> createState() => _VetPatientFormDialogState();
}

class _VetPatientFormDialogState extends State<VetPatientFormDialog> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _breedCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  final _ownerNameCtrl = TextEditingController();
  final _ownerPhoneCtrl = TextEditingController();
  final _ownerEmailCtrl = TextEditingController();
  final _ownerAddressCtrl = TextEditingController();
  final _weightCtrl = TextEditingController();
  final _colorCtrl = TextEditingController();
  final _microchipCtrl = TextEditingController();
  final _allergiesCtrl = TextEditingController();
  final _chronicCtrl = TextEditingController();
  final _medsCtrl = TextEditingController();

  String _selectedAnimalType = 'إبل';
  String _selectedGender = 'ذكر';

  final List<String> _animalTypes = const ['إبل', 'أغنام', 'أبقار', 'خيول', 'أخرى'];
  final List<String> _genders = const ['ذكر', 'أنثى'];

  @override
  void initState() {
    super.initState();
    if (widget.initialPatient != null) {
      final p = widget.initialPatient!;
      _nameCtrl.text = p.name;
      _breedCtrl.text = p.breed;
      _ageCtrl.text = p.age;
      _ownerNameCtrl.text = p.ownerName;
      _ownerPhoneCtrl.text = p.ownerPhone;
      _ownerEmailCtrl.text = p.ownerEmail;
      _ownerAddressCtrl.text = p.ownerAddress;
      _weightCtrl.text = p.weight.toString();
      _colorCtrl.text = p.color;
      _microchipCtrl.text = p.microchipNo;
      _allergiesCtrl.text = p.allergies;
      _chronicCtrl.text = p.chronicConditions;
      _medsCtrl.text = p.currentMedications;
      _selectedAnimalType = p.type;
      _selectedGender = p.gender;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _breedCtrl.dispose();
    _ageCtrl.dispose();
    _ownerNameCtrl.dispose();
    _ownerPhoneCtrl.dispose();
    _ownerEmailCtrl.dispose();
    _ownerAddressCtrl.dispose();
    _weightCtrl.dispose();
    _colorCtrl.dispose();
    _microchipCtrl.dispose();
    _allergiesCtrl.dispose();
    _chronicCtrl.dispose();
    _medsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      child: Container(
        width: 600,
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.initialPatient == null ? 'تسجيل مريض جديد' : 'تعديل بيانات المريض',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const Divider(height: 20),

                // ─── Section 1: Animal Info ───
                const Text(
                  'معلومات الحيوان',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF4F46E5)),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        label: 'اسم المريض',
                        controller: _nameCtrl,
                        hint: 'اسم الحيوان',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('نوع الحيوان', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedAnimalType,
                            onChanged: (val) {
                              if (val != null) setState(() => _selectedAnimalType = val);
                            },
                            items: _animalTypes
                                .map((t) => DropdownMenuItem(
                                      value: t,
                                      child: Text(t, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                                    ))
                                .toList(),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        label: 'السلالة / الفصيل',
                        controller: _breedCtrl,
                        hint: 'مثال: مجاهيم، نجدي',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('الجنس', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedGender,
                            onChanged: (val) {
                              if (val != null) setState(() => _selectedGender = val);
                            },
                            items: _genders
                                .map((g) => DropdownMenuItem(
                                      value: g,
                                      child: Text(g, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                                    ))
                                .toList(),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        label: 'العمر',
                        controller: _ageCtrl,
                        hint: 'مثال: 5 سنة',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        label: 'الوزن (كجم)',
                        controller: _weightCtrl,
                        hint: '450',
                        isNumber: true,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        label: 'اللون',
                        controller: _colorCtrl,
                        hint: 'بني غامق',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        label: 'رقم الشريحة',
                        controller: _microchipCtrl,
                        hint: 'RC-2020-000000',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // ─── Section 2: Owner Info ───
                const Text(
                  'معلومات المالك',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF4F46E5)),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        label: 'اسم المالك',
                        controller: _ownerNameCtrl,
                        hint: 'الاسم الكامل للمالك',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        label: 'رقم الجوال',
                        controller: _ownerPhoneCtrl,
                        hint: '+966500000000',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        label: 'البريد الإلكتروني',
                        controller: _ownerEmailCtrl,
                        hint: 'owner@example.com',
                        required: false,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        label: 'العنوان',
                        controller: _ownerAddressCtrl,
                        hint: 'العنوان بالتفصيل',
                        required: false,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // ─── Section 3: Health History ───
                const Text(
                  'التاريخ المرضي والصحي الحالي',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF4F46E5)),
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  label: 'الحساسية (إن وجدت)',
                  controller: _allergiesCtrl,
                  hint: 'توضيح أي حساسية من أدوية أو أطعمة معينة',
                  required: false,
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  label: 'الحالات المزمنة',
                  controller: _chronicCtrl,
                  hint: 'توضيح أي مشاكل صحية مستمرة',
                  required: false,
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  label: 'الأدوية والمكملات الحالية',
                  controller: _medsCtrl,
                  hint: 'مثال: مكملات المفاصل، علاجات دورية',
                  required: false,
                ),
                const SizedBox(height: 24),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.border),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('إلغاء', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.black87)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final patient = VetPatient(
                              id: widget.initialPatient?.id ??
                                  'PT-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                              name: _nameCtrl.text,
                              type: _selectedAnimalType,
                              breed: _breedCtrl.text,
                              gender: _selectedGender,
                              age: _ageCtrl.text,
                              ownerName: _ownerNameCtrl.text,
                              ownerPhone: _ownerPhoneCtrl.text,
                              ownerEmail: _ownerEmailCtrl.text.isEmpty ? 'owner@example.com' : _ownerEmailCtrl.text,
                              ownerAddress: _ownerAddressCtrl.text.isEmpty ? 'غير محدد' : _ownerAddressCtrl.text,
                              weight: double.tryParse(_weightCtrl.text) ?? 0.0,
                              color: _colorCtrl.text,
                              microchipNo: _microchipCtrl.text,
                              registrationDate: widget.initialPatient?.registrationDate ??
                                  '${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}',
                              allergies: _allergiesCtrl.text.isEmpty ? 'لا يوجد' : _allergiesCtrl.text,
                              chronicConditions: _chronicCtrl.text.isEmpty ? 'لا يوجد' : _chronicCtrl.text,
                              currentMedications: _medsCtrl.text.isEmpty ? 'لا يوجد' : _medsCtrl.text,
                            );
                            widget.onSave(patient);
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0F172A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('حفظ', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
    bool isNumber = false,
    bool required = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          validator: required ? (val) => val == null || val.trim().isEmpty ? 'مطلوب' : null : null,
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
        ),
      ],
    );
  }
}
