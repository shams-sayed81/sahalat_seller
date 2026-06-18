import 'package:flutter/material.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_patient.dart';

class DoctorPatientFormDialog extends StatefulWidget {
  final ValueChanged<DoctorPatient> onSave;

  const DoctorPatientFormDialog({super.key, required this.onSave});

  @override
  State<DoctorPatientFormDialog> createState() => _DoctorPatientFormDialogState();
}

class _DoctorPatientFormDialogState extends State<DoctorPatientFormDialog> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late TabController _tabController;

  // Personal Info Controllers
  final _nameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  final _nationalIdCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _emergencyNameCtrl = TextEditingController();
  final _emergencyRelationCtrl = TextEditingController();
  final _emergencyPhoneCtrl = TextEditingController();
  String _gender = 'ذكر';

  // Medical Info Controllers
  String _bloodType = 'O+';
  final _allergiesCtrl = TextEditingController();
  final _chronicCtrl = TextEditingController();

  // Insurance Info
  bool _isInsured = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameCtrl.dispose();
    _dobCtrl.dispose();
    _nationalIdCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _cityCtrl.dispose();
    _addressCtrl.dispose();
    _emergencyNameCtrl.dispose();
    _emergencyRelationCtrl.dispose();
    _emergencyPhoneCtrl.dispose();
    _allergiesCtrl.dispose();
    _chronicCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final allergies = _allergiesCtrl.text.isEmpty
          ? <String>[]
          : _allergiesCtrl.text.split('،').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
      final chronic = _chronicCtrl.text.isEmpty
          ? <String>[]
          : _chronicCtrl.text.split('،').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();

      final newPatient = DoctorPatient(
        id: 'F-2025-0${10 + DateTime.now().second}',
        name: _nameCtrl.text.trim(),
        age: '30 سنة',
        gender: _gender,
        nationalId: _nationalIdCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        city: _cityCtrl.text.trim(),
        address: _addressCtrl.text.trim(),
        bloodType: _bloodType,
        isInsured: _isInsured,
        allergies: allergies,
        chronicDiseases: chronic,
        emergencyContactName: _emergencyNameCtrl.text.trim(),
        emergencyContactRelation: _emergencyRelationCtrl.text.trim(),
        emergencyContactPhone: _emergencyPhoneCtrl.text.trim(),
      );

      widget.onSave(newPatient);
      Navigator.of(context).pop();
    } else {
      _tabController.animateTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 550,
        height: 650,
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'إضافة مريض جديد',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'أدخل معلومات المريض الشخصية والطبية',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              TabBar(
                controller: _tabController,
                indicatorColor: const Color(0xFF0D9488),
                labelColor: const Color(0xFF0D9488),
                unselectedLabelColor: Colors.grey,
                labelStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
                tabs: const [
                  Tab(text: 'معلومات شخصية'),
                  Tab(text: 'معلومات طبية'),
                  Tab(text: 'التأمين'),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildPersonalInfoTab(),
                    _buildMedicalInfoTab(),
                    _buildInsuranceTab(),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('إلغاء', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey)),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F172A),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: const Text('إضافة المريض', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPersonalInfoTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTextField(label: 'الاسم الكامل', controller: _nameCtrl, hint: 'مثال: محمد أحمد السالم', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال الاسم' : null),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(label: 'تاريخ الميلاد', controller: _dobCtrl, hint: 'yyyy-mm-dd', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال تاريخ الميلاد' : null),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('الجنس', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      initialValue: _gender,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      onChanged: (val) {
                        if (val != null) setState(() => _gender = val);
                      },
                      items: const [
                        DropdownMenuItem(value: 'ذكر', child: Text('ذكر', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                        DropdownMenuItem(value: 'أنثى', child: Text('أنثى', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(label: 'رقم الهوية الوطنية', controller: _nationalIdCtrl, hint: '1234567890', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال الهوية' : null),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(label: 'رقم الجوال', controller: _phoneCtrl, hint: '05xxxxxxxx', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال الجوال' : null),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(label: 'المدينة', controller: _cityCtrl, hint: 'مثال: الرياض', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال المدينة' : null),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(label: 'البريد الإلكتروني (اختياري)', controller: _emailCtrl, hint: 'email@example.com'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildTextField(label: 'العنوان', controller: _addressCtrl, hint: 'حي، شارع، رقم المبنى', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال العنوان' : null),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDFA),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFCCFBF1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'جهة الاتصال في حالات الطوارئ',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0F172A)),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(label: 'الاسم', controller: _emergencyNameCtrl, hint: 'اسم جهة الاتصال', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال الاسم' : null),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildTextField(label: 'صلة القرابة', controller: _emergencyRelationCtrl, hint: 'مثال: زوجة، والد', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال صلة القرابة' : null),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildTextField(label: 'رقم الجوال', controller: _emergencyPhoneCtrl, hint: '05xxxxxxxx', validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال الجوال' : null),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicalInfoTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('فصيلة الدم', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _bloodType,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            onChanged: (val) {
              if (val != null) setState(() => _bloodType = val);
            },
            items: const ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-']
                .map((b) => DropdownMenuItem(value: b, child: Text(b, style: const TextStyle(fontSize: 12))))
                .toList(),
          ),
          const SizedBox(height: 16),
          _buildTextField(
            label: 'الحساسية (أدخل الأدوية أو الأطعمة مفصولة بـ "،")',
            controller: _allergiesCtrl,
            hint: 'مثال: البنسلين، الفول السوداني',
          ),
          const SizedBox(height: 16),
          _buildTextField(
            label: 'الأمراض المزمنة (أدخل الأمراض مفصولة بـ "،")',
            controller: _chronicCtrl,
            hint: 'مثال: ضغط الدم، السكري من النوع الثاني',
          ),
        ],
      ),
    );
  }

  Widget _buildInsuranceTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('مشمول بالتأمين الطبي', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F172A))),
                  SizedBox(height: 4),
                  Text('تفعيل اشتراك التأمين الطبي لتغطية الفحوصات', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
                ],
              ),
              Switch(
                value: _isInsured,
                activeThumbColor: const Color(0xFF0D9488),
                onChanged: (val) => setState(() => _isInsured = val),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
            border: const OutlineInputBorder(),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
          validator: validator,
        ),
      ],
    );
  }
}
