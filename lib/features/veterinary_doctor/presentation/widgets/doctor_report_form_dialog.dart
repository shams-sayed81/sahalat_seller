import 'package:flutter/material.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_report.dart';

class DoctorReportFormDialog extends StatefulWidget {
  final DoctorReport? report;
  final Function(DoctorReport) onSave;

  const DoctorReportFormDialog({super.key, this.report, required this.onSave});

  @override
  State<DoctorReportFormDialog> createState() => _DoctorReportFormDialogState();
}

class _DoctorReportFormDialogState extends State<DoctorReportFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameCtrl;
  late TextEditingController _breedCtrl;
  late TextEditingController _ageCtrl;
  late TextEditingController _symptomsCtrl;
  late TextEditingController _diagnosisCtrl;
  late TextEditingController _treatmentCtrl;

  String _selectedSpecies = 'كلب';
  final List<String> _speciesOptions = const ['كلب', 'قطة', 'خيل', 'مواشي', 'طير', 'أخرى'];

  final List<TextEditingController> _medicationCtrls = [];

  DateTime? _nextVisitDate;

  @override
  void initState() {
    super.initState();
    final r = widget.report;

    _nameCtrl = TextEditingController(text: r?.patientName ?? '');
    _breedCtrl = TextEditingController(text: r?.breed ?? '');
    _ageCtrl = TextEditingController(text: r?.age ?? '');
    _symptomsCtrl = TextEditingController(text: r?.symptoms ?? '');
    _diagnosisCtrl = TextEditingController(text: r?.diagnosis ?? '');
    _treatmentCtrl = TextEditingController(text: r?.treatment ?? '');

    if (r != null) {
      if (_speciesOptions.contains(r.species)) {
        _selectedSpecies = r.species;
      } else {
        _selectedSpecies = 'أخرى';
      }
      _nextVisitDate = r.nextVisitDate;
      for (final med in r.medications) {
        _medicationCtrls.add(TextEditingController(text: med));
      }
    }

    if (_medicationCtrls.isEmpty) {
      _medicationCtrls.add(TextEditingController());
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _breedCtrl.dispose();
    _ageCtrl.dispose();
    _symptomsCtrl.dispose();
    _diagnosisCtrl.dispose();
    _treatmentCtrl.dispose();
    for (final ctrl in _medicationCtrls) {
      ctrl.dispose();
    }
    super.dispose();
  }

  void _addMedicationField() {
    setState(() {
      _medicationCtrls.add(TextEditingController());
    });
  }

  void _removeMedicationField(int index) {
    if (_medicationCtrls.length > 1) {
      setState(() {
        _medicationCtrls[index].dispose();
        _medicationCtrls.removeAt(index);
      });
    } else {
      setState(() {
        _medicationCtrls[0].text = '';
      });
    }
  }

  Future<void> _selectNextVisitDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _nextVisitDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      locale: const Locale('ar'),
    );
    if (picked != null) {
      setState(() {
        _nextVisitDate = picked;
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final medications = _medicationCtrls
          .map((ctrl) => ctrl.text.trim())
          .where((text) => text.isNotEmpty)
          .toList();

      final report = DoctorReport(
        id: widget.report?.id ?? 'REP-${DateTime.now().year}-${100 + DateTime.now().millisecond}',
        patientName: _nameCtrl.text.trim(),
        species: _selectedSpecies,
        breed: _breedCtrl.text.trim(),
        age: _ageCtrl.text.trim(),
        symptoms: _symptomsCtrl.text.trim(),
        diagnosis: _diagnosisCtrl.text.trim(),
        treatment: _treatmentCtrl.text.trim(),
        medications: medications,
        date: widget.report?.date ?? DateTime.now(),
        nextVisitDate: _nextVisitDate,
        doctorName: widget.report?.doctorName ?? 'د. محمد البيطرية',
      );

      widget.onSave(report);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.report != null;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 600,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Form Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              decoration: const BoxDecoration(
                color: Color(0xFF0D9488),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isEdit ? 'تعديل التقرير الطبي' : 'إضافة تقرير طبي جديد',
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            // Form Fields
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Patient Info Row 1
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              label: 'اسم الحيوان المرضي',
                              controller: _nameCtrl,
                              hint: 'مثال: بوجي، فلوفي',
                              validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال اسم الحيوان' : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'نوع الحيوان',
                                  style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF475569)),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: const Color(0xFFCBD5E1)),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: _selectedSpecies,
                                      isExpanded: true,
                                      onChanged: (val) {
                                        if (val != null) {
                                          setState(() => _selectedSpecies = val);
                                        }
                                      },
                                      items: _speciesOptions.map((opt) {
                                        return DropdownMenuItem(
                                          value: opt,
                                          child: Text(opt, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Patient Info Row 2
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              label: 'السلالة / الفصيلة',
                              controller: _breedCtrl,
                              hint: 'مثال: شيرازي، هجين، عربي أصيل',
                              validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال السلالة' : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              label: 'العمر المقدر',
                              controller: _ageCtrl,
                              hint: 'مثال: سنتين، 5 أشهر',
                              validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال العمر' : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Symptoms Block
                      _buildTextField(
                        label: 'الأعراض المرضية الملاحظة',
                        controller: _symptomsCtrl,
                        hint: 'اكتب بالتفصيل الأعراض الظاهرة على الحيوان والشكوى الأساسية...',
                        maxLines: 2,
                        validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال الأعراض' : null,
                      ),
                      const SizedBox(height: 16),

                      // Diagnosis Block
                      _buildTextField(
                        label: 'التشخيص الطبي النهائي',
                        controller: _diagnosisCtrl,
                        hint: 'مثال: التواء أوتار حاد، التهاب معدة فيروسي...',
                        maxLines: 2,
                        validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال التشخيص' : null,
                      ),
                      const SizedBox(height: 16),

                      // Treatment Instructions
                      _buildTextField(
                        label: 'الخطة العلاجية والتعليمات الطبية',
                        controller: _treatmentCtrl,
                        hint: 'الجرعات اليومية، فترات الراحة، شروط العزل، وغيرها...',
                        maxLines: 3,
                        validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال التعليمات العلاجية' : null,
                      ),
                      const SizedBox(height: 16),

                      // Medications Section
                      const Text(
                        'الأدوات الطبية والأدوية الموصوفة',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF475569)),
                      ),
                      const SizedBox(height: 8),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _medicationCtrls.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _medicationCtrls[index],
                                    decoration: InputDecoration(
                                      hintText: 'اسم الدواء والتركيز (مثال: شراب فيبرامايسين 5 مل)',
                                      hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                      filled: true,
                                      fillColor: const Color(0xFFF8FAFC),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                                      ),
                                    ),
                                    style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline, color: Colors.red, size: 20),
                                  onPressed: () => _removeMedicationField(index),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      TextButton.icon(
                        onPressed: _addMedicationField,
                        icon: const Icon(Icons.add, size: 16, color: Color(0xFF0D9488)),
                        label: const Text('إضافة دواء إضافي', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0D9488))),
                      ),
                      const SizedBox(height: 16),

                      // Next Visit Date Picker
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'تاريخ المراجعة القادمة (اختياري)',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF475569)),
                          ),
                          const SizedBox(height: 6),
                          InkWell(
                            onTap: () => _selectNextVisitDate(context),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: const Color(0xFFCBD5E1)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _nextVisitDate == null
                                        ? 'حدد تاريخ المراجعة القادمة'
                                        : '${_nextVisitDate!.year}/${_nextVisitDate!.month}/${_nextVisitDate!.day}',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 12,
                                      color: _nextVisitDate == null ? Colors.grey : const Color(0xFF0F172A),
                                    ),
                                  ),
                                  const Icon(Icons.calendar_today_rounded, size: 16, color: Colors.grey),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Form Actions
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: const BoxDecoration(
                color: Color(0xFFF8FAFC),
                border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('إلغاء', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey)),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D9488),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    child: Text(
                      isEdit ? 'تعديل وحفظ' : 'إنشاء التقرير',
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold),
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

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF475569)),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF0D9488), width: 1.5),
            ),
          ),
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
          validator: validator,
        ),
      ],
    );
  }
}
